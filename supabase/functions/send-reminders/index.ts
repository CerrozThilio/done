// Done: Erinnerungen versenden (Supabase Edge Function, Deno)
//
// Wird alle 5 Minuten per Cron aufgerufen. claim_due_reminders() entscheidet serverseitig,
// wer jetzt eine Erinnerung bekommt, und trägt sie vorher ins Log ein (keine Doppelten).
// claim_due_slots() liefert Aufgaben, deren geplante Uhrzeit gerade ist.
// claim_push_outbox() liefert Nachrichten aus Gruppen (zugewiesen, Danke, …), schon gebündelt und getextet.
//
// Secrets (Edge Functions → Secrets):
//   VAPID_PUBLIC_KEY, VAPID_PRIVATE_KEY (beide base64url), VAPID_SUBJECT (z. B. mailto:du@example.com), CRON_SECRET
// SUPABASE_URL und SUPABASE_SERVICE_ROLE_KEY stellt Supabase automatisch bereit.
// JWT-Prüfung für diese Funktion AUS; geschützt wird sie über den Header x-cron-secret.

import { createClient } from 'npm:@supabase/supabase-js@2'
import { buildPushRequest, normalizeSubject, vapidProblem, type Vapid } from './webpush.ts'

interface Due { user_id: string; kind: 'morning' | 'evening' | 'week'; open_count: number; display_name: string }
interface GroupMessage { ids: string[]; user_id: string; title: string; body: string; url: string; tag: string }
interface SlotMessage { user_id: string; task_ids: string[]; day: string; start_min: number; title: string; body: string; url: string; tag: string }
interface Sub { id: string; user_id: string; endpoint: string; p256dh: string; auth: string }

function message(d: Due) {
  if (d.kind === 'week') {
    return { title: 'Deine Woche auf einen Blick', body: 'Zwei Minuten zurückschauen, was du geschafft hast?' }
  }
  if (d.kind === 'evening') {
    return {
      title: 'Noch Zeit für eine Kleinigkeit?',
      body: d.open_count === 1
        ? 'Eine Aufgabe wartet noch. Eine reicht, damit der Tag zählt.'
        : `${d.open_count} Aufgaben warten noch. Eine reicht, damit der Tag zählt.`,
    }
  }
  const name = d.display_name ? `, ${d.display_name}` : ''
  if (d.open_count === 0) {
    return { title: `Guten Morgen${name}`, body: 'Heute ist noch nichts geplant. Magst du dir eine Sache vornehmen?' }
  }
  return {
    title: `Guten Morgen${name}`,
    body: d.open_count === 1
      ? 'Heute steht eine Aufgabe an.'
      : `Heute stehen ${d.open_count} Aufgaben an.`,
  }
}

Deno.serve(async (req) => {
  const secret = Deno.env.get('CRON_SECRET')
  if (!secret || req.headers.get('x-cron-secret') !== secret) {
    return new Response('unauthorized', { status: 401 })
  }

  // Vor dem Claimen prüfen: sonst wären Erinnerungen im Log, könnten aber nie verschickt werden
  // In Prod wurde das Secret als „APID_PUBLIC_KEY“ angelegt: beide Namen akzeptieren
  const publicKey = (Deno.env.get('VAPID_PUBLIC_KEY') ?? Deno.env.get('APID_PUBLIC_KEY'))?.trim()
  const privateKey = Deno.env.get('VAPID_PRIVATE_KEY')?.trim()
  const subject = Deno.env.get('VAPID_SUBJECT')
  if (!publicKey || !privateKey || !subject) {
    const missing = [['VAPID_PUBLIC_KEY', publicKey], ['VAPID_PRIVATE_KEY', privateKey], ['VAPID_SUBJECT', subject]].filter(([, v]) => !v).map(([k]) => k)
    console.error('send-reminders: fehlende Secrets:', missing.join(', '))
    return new Response(JSON.stringify({ error: `missing env: ${missing.join(', ')}` }), { status: 500 })
  }
  const vapid: Vapid = { publicKey, privateKey, subject: normalizeSubject(subject) }
  const problem = await vapidProblem(vapid)
  if (problem) {
    console.error('send-reminders:', problem)
    return Response.json({ error: problem }, { status: 500 })
  }
  const db = createClient(Deno.env.get('SUPABASE_URL')!, Deno.env.get('SUPABASE_SERVICE_ROLE_KEY')!, {
    auth: { persistSession: false },
  })

  // Zeitpunkt vor dem Claimen: so erkennen wir die Log-Zeilen, die dieser Lauf angelegt hat
  const claimStart = new Date(Date.now() - 5000).toISOString()
  // Nicht zugestellte Erinnerung wieder freigeben, damit der nächste Lauf es erneut versucht
  async function release(list: Due[]) {
    for (const d of list) {
      const { error: delErr } = await db.from('reminder_log').delete()
        .eq('user_id', d.user_id).eq('kind', d.kind).gte('created_at', claimStart)
      if (delErr) console.error('reminder_log release failed', d.user_id, d.kind, delErr.message)
    }
  }

  // Unabhängig voneinander: ein Fehler hier darf die anderen Sorten nicht aufhalten
  const [reminders, group, timed] = await Promise.all([db.rpc('claim_due_reminders'), db.rpc('claim_push_outbox'), db.rpc('claim_due_slots')])
  const errors = [reminders.error, group.error, timed.error].filter(Boolean).map((e) => e!.message)
  errors.forEach((e) => console.error('claim failed', e))
  const due = (reminders.data ?? []) as Due[]
  const messages = (group.data ?? []) as GroupMessage[]
  const slots = (timed.data ?? []) as SlotMessage[]
  const status = errors.length ? 500 : 200
  if (!due.length && !messages.length && !slots.length) return Response.json({ sent: 0, errors }, { status })

  const undo = async (d: Due[], m: GroupMessage[], t: SlotMessage[]) => {
    if (d.length) await release(d)
    if (m.length) {
      const { error } = await db.rpc('release_push_outbox', { p_ids: m.flatMap((x) => x.ids) })
      if (error) console.error('outbox release failed', error.message)
    }
    for (const x of t) {
      const { error } = await db.rpc('release_due_slot', { p_user: x.user_id, p_tasks: x.task_ids, p_day: x.day, p_start: x.start_min })
      if (error) console.error('slot release failed', error.message)
    }
  }

  const ids = [...new Set([...due, ...messages, ...slots].map((d) => d.user_id))]
  const { data: subs, error: subErr } = await db.from('push_subscriptions').select('id, user_id, endpoint, p256dh, auth').in('user_id', ids)
  if (subErr) {
    await undo(due, messages, slots)
    return Response.json({ error: subErr.message }, { status: 500 })
  }

  let sent = 0
  const gone = new Set<string>()
  const delivered = new Set<string>()
  /** Schickt an alle Geräte einer Person. true, wenn mindestens eins erreicht wurde. */
  async function push(userId: string, payload: { title: string; body: string; url: string; tag: string }, ttl: number): Promise<boolean> {
    const results = await Promise.all((subs as Sub[]).filter((s) => s.user_id === userId).map(async (s) => {
      try {
        // Topic: höchstens 32 Zeichen (RFC 8030), ersetzt nur gleiche noch nicht zugestellte Nachrichten
        const { url, init } = await buildPushRequest(s, payload, vapid, { ttl, topic: payload.tag.replaceAll('-', '').slice(0, 32) })
        const res = await fetch(url, { ...init, signal: AbortSignal.timeout(8000) })
        if (res.ok) { sent++; delivered.add(s.id); return true }
        // 404/410: Abo existiert nicht mehr (App gelöscht, Erlaubnis entzogen)
        if (res.status === 404 || res.status === 410) gone.add(s.id)
        else console.error('push failed', res.status, await res.text())
      } catch (e) {
        console.error('push error', (e as Error).message)
      }
      return false
    }))
    return results.some(Boolean)
  }

  const missedDue: Due[] = []
  const missedMessages: GroupMessage[] = []
  const missedSlots: SlotMessage[] = []
  await Promise.all([
    ...due.map(async (d) => {
      const url = d.kind === 'week' ? '/rueckblick' : '/'
      if (!await push(d.user_id, { ...message(d), url, tag: `done-${d.kind}` }, 2 * 3600)) missedDue.push(d)
    }),
    ...messages.map(async (m) => {
      if (!await push(m.user_id, { title: m.title, body: m.body, url: m.url, tag: m.tag }, 12 * 3600)) missedMessages.push(m)
    }),
    // Eine halbe Stunde später hilft sie nicht mehr
    ...slots.map(async (t) => {
      if (!await push(t.user_id, { title: t.title, body: t.body, url: t.url, tag: t.tag }, 1800)) missedSlots.push(t)
    }),
  ])

  if (gone.size) await db.from('push_subscriptions').delete().in('id', [...gone])
  await undo(missedDue, missedMessages, missedSlots)
  if (delivered.size) await db.from('push_subscriptions').update({ last_sent_at: new Date().toISOString() }).in('id', [...delivered])
  return Response.json({ due: due.length, group: messages.length, slots: slots.length, sent, removed: gone.size, released: missedDue.length + missedMessages.length + missedSlots.length, errors }, { status })
})
