import { useQuery, useQueryClient, type QueryClient } from '@tanstack/react-query'
import { supabase } from './supabase'
import { useUserId } from './auth'
import { browserTimezone } from './push'

/**
 * Done-Uhrzeiten im eigenen Kalender, nur in eine Richtung.
 * Kalender-Link (Apple, Outlook, …): der Kalender holt sich den Stand selbst. Google: Done schreibt direkt.
 */
export interface CalendarStatus {
  feed: { token: string; last_read_at: string | null } | null
  google: { synced_at: string | null; problem: 'revoked' | 'gone' | null } | null
}

const KEY = 'calendar-status'

export function useCalendarStatus() {
  const uid = useUserId()
  return useQuery({
    queryKey: [KEY, uid],
    queryFn: async () => {
      const { data, error } = await supabase.rpc('calendar_status')
      if (error) throw error
      return data as CalendarStatus
    },
    // Fehlt die Funktion noch in der Datenbank, soll deshalb kein Fehlerbanner erscheinen
    meta: { quiet: true },
  })
}

async function call<T>(action: string, body: Record<string, unknown> = {}): Promise<T> {
  const { data, error } = await supabase.functions.invoke('calendar', { body: { action, ...body } })
  if (error) throw error
  return data as T
}

/** Ist die direkte Google-Verbindung eingerichtet? Ohne sie bleibt der Weg über den Link. */
export function useGoogleAvailable(enabled: boolean) {
  return useQuery({ queryKey: ['calendar-info'], enabled, staleTime: Infinity, meta: { quiet: true }, queryFn: () => call<{ google: boolean }>('info').then((r) => r.google) })
}

export const startGoogle = () => call<{ url: string }>('start', { timezone: browserTimezone() }).then((r) => r.url)
export const finishGoogle = (code: string, state: string) => call<{ ok: true }>('finish', { code, state })
export const disconnectGoogle = () => call<{ removed: boolean }>('disconnect')

export async function createFeed(renew = false): Promise<void> {
  const { error } = await supabase.rpc('calendar_feed_link', { p_timezone: browserTimezone(), p_renew: renew })
  if (error) throw error
}
export async function removeFeed(): Promise<void> {
  const { error } = await supabase.rpc('calendar_feed_off')
  if (error) throw error
}

export function useRefreshCalendarStatus() {
  const qc = useQueryClient()
  return () => qc.invalidateQueries({ queryKey: [KEY] })
}

export interface FeedLinks { https: string; apple: string; google: string; outlook: string; outlookWork: string }

/** Dieselbe Adresse, so verpackt, wie die jeweilige App sie öffnet */
export function feedLinks(token: string, base = import.meta.env.VITE_SUPABASE_URL as string): FeedLinks {
  const https = `${base.replace(/\/$/, '')}/functions/v1/calendar/${token}.ics`
  const webcal = https.replace(/^https?:/, 'webcal:')
  const query = new URLSearchParams({ url: https, name: 'Done' })
  return {
    https,
    apple: webcal,
    google: `https://calendar.google.com/calendar/r?cid=${encodeURIComponent(webcal)}`,
    outlook: `https://outlook.live.com/calendar/0/addfromweb?${query}`,
    outlookWork: `https://outlook.office.com/calendar/0/addfromweb?${query}`,
  }
}

/**
 * Nach jeder Änderung den Google-Kalender nachziehen, kurz gebündelt. Der Server vergleicht selbst, ob es etwas zu tun gibt.
 * Klappt es hier nicht (Netz weg, App zu), holt der Cron es innerhalb von fünf Minuten nach.
 */
export function createCalendarPusher(qc: QueryClient, push = () => call('sync'), delay = 1500) {
  let timer: ReturnType<typeof setTimeout> | undefined
  return function changed() {
    const status = qc.getQueriesData<CalendarStatus>({ queryKey: [KEY] }).find(([, data]) => data)?.[1]
    if (!status?.google || status.google.problem) return
    clearTimeout(timer)
    timer = setTimeout(() => { push().then(() => qc.invalidateQueries({ queryKey: [KEY] })).catch(() => {}) }, delay)
  }
}
