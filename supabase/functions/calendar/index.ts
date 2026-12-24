// Done: Uhrzeiten im eigenen Kalender (Supabase Edge Function, Deno)
//
//   GET  /calendar/<schlüssel>.ics      Kalender-Link zum Abonnieren (Apple, Outlook, …)
//   POST /calendar  {action}            aus der App, mit Anmeldung: info, start, sync, disconnect
//   POST /calendar  {action: 'finish'}  Rückkehr von Google (code + state), auch ohne Anmeldung im selben Browser
//   POST /calendar  x-cron-secret       alle 5 Minuten: Google-Kalender nachziehen
//
// Secrets: CRON_SECRET (wie send-reminders). Für Google: GOOGLE_CLIENT_ID, GOOGLE_CLIENT_SECRET.
// Ohne die Google-Secrets funktioniert der Kalender-Link, die direkte Verbindung blendet die App aus.
// APP_URL nur nötig, wenn die App umzieht. Bei Google als Weiterleitung eintragen: <APP_URL>/kalender-verbinden
// JWT-Prüfung für diese Funktion AUS: Kalender-Apps können sich nicht anmelden. Geprüft wird hier.

import { createClient } from 'npm:@supabase/supabase-js@2'
import { buildIcs, diffEvents, type CalendarEvent, type Known } from './events.ts'
import { accessToken, api, authUrl, createCalendar, deleteEvent, exchangeCode, GoogleProblem, revoke, SCOPE, writeEvent, type Client } from './google.ts'

const APP_URL = (Deno.env.get('APP_URL') ?? 'https://done-app-zeta.vercel.app').replace(/\/$/, '')
const REDIRECT_URI = `${APP_URL}/kalender-verbinden`
const CORS = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Methods': 'GET, POST, OPTIONS',
  'Access-Control-Allow-Headers': 'authorization, x-client-info, apikey, content-type',
}

const db = createClient(Deno.env.get('SUPABASE_URL')!, Deno.env.get('SUPABASE_SERVICE_ROLE_KEY')!, { auth: { persistSession: false } })
const googleClient = (): Client | null => {
  const id = Deno.env.get('GOOGLE_CLIENT_ID')?.trim()
  const secret = Deno.env.get('GOOGLE_CLIENT_SECRET')?.trim()
  return id && secret ? { id, secret } : null
}

const json = (body: unknown, status = 200) => Response.json(body, { status, headers: CORS })
async function must<T>(p: PromiseLike<{ data: T; error: { message: string } | null }>): Promise<T> {
  const { data, error } = await p
  if (error) throw new Error(error.message)
  return data
}

// ---------- Kalender-Link ----------

async function feed(req: Request, token: string): Promise<Response> {
  const events = await must(db.rpc('read_calendar_feed', { p_token: token })) as CalendarEvent[] | null
  if (!events) return new Response('Diesen Kalender gibt es nicht mehr.', { status: 404 })
  const digest = await crypto.subtle.digest('SHA-256', new TextEncoder().encode(JSON.stringify(events)))
  const etag = `"${Array.from(new Uint8Array(digest).slice(0, 12), (b) => b.toString(16).padStart(2, '0')).join('')}"`
  const headers = { ETag: etag, 'Cache-Control': 'private, no-cache' }
  if (req.headers.get('if-none-match')?.includes(etag)) return new Response(null, { status: 304, headers })
  return new Response(req.method === 'HEAD' ? null : buildIcs(events, APP_URL), {
    headers: { ...headers, 'Content-Type': 'text/calendar; charset=utf-8', 'Content-Disposition': 'inline; filename="done.ics"' },
  })
}

// ---------- Google ----------

interface Claimed { user_id: string; refresh_token: string; calendar_id: string }
interface SyncState { hash: string; today: string; events: CalendarEvent[]; known: Known[] }

/** Arbeitet eine Liste mit wenigen gleichzeitigen Anfragen ab. Beim ersten Fehler kommt nichts Neues mehr dazu. */
async function pool<T>(items: T[], run: (item: T) => Promise<void>): Promise<void> {
  const queue = [...items]
  let failed = false
  const results = await Promise.allSettled(Array.from({ length: Math.min(5, queue.length) }, async () => {
    while (queue.length && !failed) {
      try { await run(queue.shift()!) } catch (e) { failed = true; throw e }
    }
  }))
  const reasons = results.flatMap((r) => (r.status === 'rejected' ? [r.reason] : []))
  if (reasons.length) throw reasons.find((r) => r instanceof GoogleProblem) ?? reasons[0]
}

/** Überträgt alle Änderungen einer Person. Was geschafft ist, wird sofort vermerkt: ein Abbruch kostet nichts. */
async function syncOne(client: Client, c: Claimed): Promise<void> {
  const mine = () => db.from('google_calendars')
  try {
    const token = await accessToken(client, c.refresh_token)
    // Wer währenddessen weiterplant, ist im nächsten Durchgang dabei
    for (let round = 0, last = ''; round < 3; round++) {
      const state = await must(db.rpc('google_sync_state', { p_user: c.user_id })) as SyncState
      if (state.hash === last) break
      last = state.hash
      const { write, remove, forget } = diffEvents(state.events, state.known, state.today)
      const drop = (ids: string[]) => must(db.from('google_events').delete().eq('user_id', c.user_id).in('event_id', ids))
      if (forget.length) await drop(forget)
      await pool(remove, async (id) => { await deleteEvent(token, c.calendar_id, id); await drop([id]) })
      await pool(write, async (w) => {
        await writeEvent(token, c.calendar_id, w, APP_URL)
        await must(db.from('google_events').upsert({ user_id: c.user_id, event_id: w.id, day: w.event.day, sig: w.sig }))
      })
      await must(mine().update({ synced_hash: state.hash, synced_at: new Date().toISOString() }).eq('user_id', c.user_id))
    }
    await must(mine().update({ locked_until: null }).eq('user_id', c.user_id))
  } catch (e) {
    console.error('google sync failed', (e as Error).message)
    // Sonstige Fehler (Netz, zu viele Anfragen): die Sperre läuft ab, dann versucht es der nächste Lauf
    if (e instanceof GoogleProblem) await must(mine().update({ problem: e.problem, locked_until: null }).eq('user_id', c.user_id))
    throw e
  }
}

async function syncGoogle(client: Client, userId?: string): Promise<{ synced: number; failed: number }> {
  const claimed = await must(db.rpc('claim_google_sync', { p_user: userId ?? null })) as Claimed[]
  const results = await Promise.allSettled(claimed.map((c) => syncOne(client, c)))
  const failed = results.filter((r) => r.status === 'rejected').length
  return { synced: claimed.length - failed, failed }
}

async function start(client: Client, userId: string, timezone: unknown): Promise<Response> {
  // Eine ungültige Zeitzone lehnt die Datenbank ab, dann bleibt die alte
  if (typeof timezone === 'string') await db.from('profiles').update({ timezone }).eq('id', userId)
  await must(db.from('google_oauth_states').delete().eq('user_id', userId))
  const row = await must(db.from('google_oauth_states').insert({ user_id: userId }).select('state').single()) as { state: string }
  return json({ url: authUrl(client, REDIRECT_URI, row.state) })
}

async function finish(client: Client, code: unknown, state: unknown, userId: string | null): Promise<Response> {
  if (typeof code !== 'string' || typeof state !== 'string') return json({ error: 'expired' }, 400)
  const rows = await must(db.from('google_oauth_states').delete().eq('state', state)
    .gte('created_at', new Date(Date.now() - 15 * 60_000).toISOString()).select('user_id')) as { user_id: string }[]
  const owner = rows[0]?.user_id
  // Ist hier jemand anderes angemeldet, landen fremde Aufgaben sonst im falschen Kalender
  if (!owner || (userId && userId !== owner)) return json({ error: 'expired' }, 400)

  const tokens = await exchangeCode(client, code, REDIRECT_URI)
  // Bei Google lässt sich das Häkchen für den Kalender einzeln weglassen
  if (!tokens.scope.split(' ').includes(SCOPE) || !tokens.refresh_token) return json({ error: 'scope' }, 400)

  const old = await must(db.from('google_calendars').select('calendar_id').eq('user_id', owner).maybeSingle()) as { calendar_id: string } | null
  const still = old ? await api(tokens.access_token, 'GET', `/calendars/${encodeURIComponent(old.calendar_id)}`) : null
  await still?.body?.cancel()
  let calendarId = old?.calendar_id
  if (!calendarId || !still?.ok) {
    const profile = await must(db.from('profiles').select('timezone').eq('id', owner).single()) as { timezone: string }
    calendarId = await createCalendar(tokens.access_token, profile.timezone)
    await must(db.from('google_events').delete().eq('user_id', owner))
  }
  await must(db.from('google_calendars').upsert({
    user_id: owner, refresh_token: tokens.refresh_token, calendar_id: calendarId, problem: null, synced_hash: null, locked_until: null,
  }))
  // Die ersten Termine dürfen dauern, die Bestätigung nicht
  background(syncGoogle(client, owner))
  return json({ ok: true })
}

async function disconnect(client: Client | null, userId: string): Promise<Response> {
  const row = await must(db.from('google_calendars').select('refresh_token, calendar_id').eq('user_id', userId).maybeSingle()) as Omit<Claimed, 'user_id'> | null
  if (!row) return json({ removed: true })
  let removed = false
  if (client) {
    try {
      const token = await accessToken(client, row.refresh_token)
      const res = await api(token, 'DELETE', `/calendars/${encodeURIComponent(row.calendar_id)}`)
      removed = res.ok || res.status === 404 || res.status === 410
      await res.body?.cancel()
      await (await revoke(row.refresh_token)).body?.cancel()
    } catch (e) { console.error('google disconnect', (e as Error).message) }
  }
  // Trennen klappt immer, auch wenn Google nicht antwortet
  await must(db.from('google_calendars').delete().eq('user_id', userId))
  return json({ removed })
}

function background(work: Promise<unknown>) {
  const done = work.catch((e) => console.error('background', (e as Error).message))
  const runtime = (globalThis as { EdgeRuntime?: { waitUntil(p: Promise<unknown>): void } }).EdgeRuntime
  runtime?.waitUntil(done)
}

// ---------- Eingang ----------

async function currentUser(req: Request): Promise<string | null> {
  const jwt = req.headers.get('authorization')?.replace(/^Bearer /i, '')
  if (!jwt) return null
  const { data } = await db.auth.getUser(jwt)
  return data.user?.id ?? null
}

Deno.serve(async (req) => {
  try {
    if (req.method === 'OPTIONS') return new Response(null, { headers: CORS })
    if (req.method === 'GET' || req.method === 'HEAD') {
      const token = new URL(req.url).pathname.match(/\/([0-9a-f]{64})\.ics$/)?.[1]
      return token ? await feed(req, token) : new Response('not found', { status: 404 })
    }
    if (req.method !== 'POST') return new Response('method not allowed', { status: 405 })

    const client = googleClient()
    const cron = req.headers.get('x-cron-secret')
    if (cron !== null) {
      const secret = Deno.env.get('CRON_SECRET')
      if (!secret || cron !== secret) return new Response('unauthorized', { status: 401 })
      return json(client ? await syncGoogle(client) : { synced: 0, failed: 0 })
    }

    const body = await req.json().catch(() => ({})) as { action?: string; code?: unknown; state?: unknown; timezone?: unknown }
    const userId = await currentUser(req)
    if (body.action === 'finish') return client ? await finish(client, body.code, body.state, userId) : json({ error: 'unavailable' }, 503)
    if (!userId) return json({ error: 'unauthorized' }, 401)
    if (body.action === 'info') return json({ google: Boolean(client) })
    if (body.action === 'disconnect') return await disconnect(client, userId)
    if (!client) return json({ error: 'unavailable' }, 503)
    if (body.action === 'start') return await start(client, userId, body.timezone)
    if (body.action === 'sync') return json(await syncGoogle(client, userId))
    return json({ error: 'unknown action' }, 400)
  } catch (e) {
    console.error('calendar', (e as Error).message)
    return json({ error: 'internal' }, 500)
  }
})
