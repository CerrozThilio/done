// Schmale Hülle um Google OAuth und die Calendar API (nur fetch)
import { googleBody, type Change } from './events.ts'

/** Nur Kalender, die Done selbst angelegt hat. Alles andere im Google-Kalender bleibt für uns unsichtbar. */
export const SCOPE = 'https://www.googleapis.com/auth/calendar.app.created'
// Überschreibbar nur für Tests gegen einen nachgebauten Dienst
const OAUTH = Deno.env.get('GOOGLE_OAUTH_BASE') ?? 'https://oauth2.googleapis.com'
const API = Deno.env.get('GOOGLE_API_BASE') ?? 'https://www.googleapis.com/calendar/v3'

export type Problem = 'revoked' | 'gone'
export class GoogleProblem extends Error {
  constructor(public problem: Problem) { super(problem) }
}

export interface Client { id: string; secret: string }

export function authUrl(client: Client, redirectUri: string, state: string): string {
  return `https://accounts.google.com/o/oauth2/v2/auth?${new URLSearchParams({
    client_id: client.id, redirect_uri: redirectUri, response_type: 'code', scope: SCOPE, state,
    // consent: nur so kommt auch beim erneuten Verbinden ein dauerhafter Schlüssel mit
    access_type: 'offline', prompt: 'consent',
  })}`
}

const form = (path: string, body: Record<string, string>) =>
  fetch(`${OAUTH}/${path}`, { method: 'POST', body: new URLSearchParams(body), signal: AbortSignal.timeout(10_000) })

export async function exchangeCode(client: Client, code: string, redirectUri: string) {
  const res = await form('token', { client_id: client.id, client_secret: client.secret, code, redirect_uri: redirectUri, grant_type: 'authorization_code' })
  if (!res.ok) throw new Error(`token exchange ${res.status}: ${await res.text()}`)
  return await res.json() as { access_token: string; refresh_token?: string; scope: string }
}

export async function accessToken(client: Client, refreshToken: string): Promise<string> {
  const res = await form('token', { client_id: client.id, client_secret: client.secret, refresh_token: refreshToken, grant_type: 'refresh_token' })
  if (res.ok) return (await res.json()).access_token
  const text = await res.text()
  if (text.includes('invalid_grant')) throw new GoogleProblem('revoked')
  throw new Error(`token refresh ${res.status}: ${text}`)
}

export const revoke = (refreshToken: string) => form('revoke', { token: refreshToken })

export function api(token: string, method: string, path: string, body?: unknown): Promise<Response> {
  return fetch(`${API}${path}`, {
    method,
    headers: { Authorization: `Bearer ${token}`, ...(body ? { 'Content-Type': 'application/json' } : {}) },
    body: body ? JSON.stringify(body) : undefined,
    signal: AbortSignal.timeout(10_000),
  })
}

export async function createCalendar(token: string, timeZone: string): Promise<string> {
  const res = await api(token, 'POST', '/calendars', { summary: 'Done', description: 'Was du in Done fest eingeplant hast.', timeZone })
  if (!res.ok) throw new Error(`create calendar ${res.status}: ${await res.text()}`)
  return (await res.json()).id
}

async function expectOk(res: Response, what: string, ...fine: number[]): Promise<void> {
  if (res.ok || fine.includes(res.status)) { await res.body?.cancel(); return }
  throw new Error(`${what} ${res.status}: ${(await res.text()).slice(0, 300)}`)
}

/** Anlegen oder ändern, egal was bei Google gerade liegt (auch von Hand Gelöschtes) */
export async function writeEvent(token: string, calendarId: string, change: Change, appUrl: string): Promise<void> {
  const base = `/calendars/${encodeURIComponent(calendarId)}/events`
  const body = googleBody(change.event, appUrl)
  const update = () => api(token, 'PUT', `${base}/${change.id}`, body)
  const insert = () => api(token, 'POST', base, body)
  if (change.type === 'update') {
    const res = await update()
    if (res.status !== 404) return expectOk(res, 'update event')
    await res.body?.cancel()
  }
  const res = await insert()
  // Die Kennung gibt es schon: Termin war gelöscht oder der letzte Lauf ist mittendrin abgebrochen
  if (res.status === 409) { await res.body?.cancel(); return expectOk(await update(), 'revive event') }
  if (res.status === 404) { await res.body?.cancel(); throw new GoogleProblem('gone') }
  return expectOk(res, 'insert event')
}

export async function deleteEvent(token: string, calendarId: string, id: string): Promise<void> {
  await expectOk(await api(token, 'DELETE', `/calendars/${encodeURIComponent(calendarId)}/events/${id}`), 'delete event', 404, 410)
}
