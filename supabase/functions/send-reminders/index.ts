// Done: Erinnerungen versenden (Supabase Edge Function, Deno)
//
// Wird alle 15 Minuten per Cron aufgerufen. claim_due_reminders() entscheidet serverseitig,
// wer jetzt eine Erinnerung bekommt, und trägt sie vorher ins Log ein (keine Doppelten).
//
// Secrets (Edge Functions → Secrets):
//   VAPID_PUBLIC_KEY, VAPID_PRIVATE_KEY (beide base64url), VAPID_SUBJECT (z. B. mailto:du@example.com), CRON_SECRET
// SUPABASE_URL und SUPABASE_SERVICE_ROLE_KEY stellt Supabase automatisch bereit.
// JWT-Prüfung für diese Funktion AUS; geschützt wird sie über den Header x-cron-secret.

import { createClient } from 'npm:@supabase/supabase-js@2'
import { buildPushRequest, type Vapid } from './webpush.ts'

interface Due { user_id: string; kind: 'morning' | 'evening'; open_count: number; display_name: string }
interface Sub { id: string; user_id: string; endpoint: string; p256dh: string; auth: string }

function message(d: Due) {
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
      ? 'Heute steht eine Aufgabe an. Du schaffst das.'
      : `Heute stehen ${d.open_count} Aufgaben an. Fang mit der kleinsten an.`,
  }
}

Deno.serve(async (req) => {
  const secret = Deno.env.get('CRON_SECRET')
  if (!secret || req.headers.get('x-cron-secret') !== secret) {
    return new Response('unauthorized', { status: 401 })
  }

  const vapid: Vapid = {
    publicKey: Deno.env.get('VAPID_PUBLIC_KEY')!,
    privateKey: Deno.env.get('VAPID_PRIVATE_KEY')!,
    subject: Deno.env.get('VAPID_SUBJECT') ?? 'mailto:hallo@example.com',
  }
  const db = createClient(Deno.env.get('SUPABASE_URL')!, Deno.env.get('SUPABASE_SERVICE_ROLE_KEY')!, {
    auth: { persistSession: false },
  })

  const { data: due, error } = await db.rpc('claim_due_reminders')
  if (error) return new Response(JSON.stringify({ error: error.message }), { status: 500 })
  if (!due?.length) return Response.json({ sent: 0 })

  const ids = [...new Set((due as Due[]).map((d) => d.user_id))]
  const { data: subs, error: subErr } = await db.from('push_subscriptions').select('id, user_id, endpoint, p256dh, auth').in('user_id', ids)
  if (subErr) return new Response(JSON.stringify({ error: subErr.message }), { status: 500 })

  let sent = 0
  const gone: string[] = []
  const delivered: string[] = []
  await Promise.all((due as Due[]).flatMap((d) =>
    (subs as Sub[]).filter((s) => s.user_id === d.user_id).map(async (s) => {
      const payload = { ...message(d), url: '/', tag: `done-${d.kind}` }
      try {
        const { url, init } = await buildPushRequest(s, payload, vapid, { ttl: 2 * 3600, topic: `done-${d.kind}` })
        const res = await fetch(url, init)
        if (res.ok) { sent++; delivered.push(s.id) }
        // 404/410: Abo existiert nicht mehr (App gelöscht, Erlaubnis entzogen)
        else if (res.status === 404 || res.status === 410) gone.push(s.id)
        else console.error('push failed', res.status, await res.text())
      } catch (e) {
        console.error('push error', (e as Error).message)
      }
    })))

  if (gone.length) await db.from('push_subscriptions').delete().in('id', gone)
  if (delivered.length) await db.from('push_subscriptions').update({ last_sent_at: new Date().toISOString() }).in('id', delivered)
  return Response.json({ due: due.length, sent, removed: gone.length })
})
