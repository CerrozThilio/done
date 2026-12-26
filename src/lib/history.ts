import { queryOptions, useQuery, type QueryClient } from '@tanstack/react-query'
import { supabase } from './supabase'
import { useUserId } from './auth'
import { fetchAll } from './queries'
import { addDays, fromDateKey, startOfWeek, toDateKey } from './schedule'
import { xpAtLevelStart } from './xp'

/** Ein Tag, an dem ich etwas erledigt habe */
export interface ActiveDay { day: string; xp: number; count: number }

export interface DayEntry { id: string; xp: number; title: string }

const activeDaysQuery = (uid: string) =>
  queryOptions({
    // Präfix "completions": wird nach jedem Abhaken automatisch neu geladen
    queryKey: ['completions', 'days', uid],
    queryFn: async () => groupDays(await fetchAll<{ completed_on: string; xp: number }>((from, to) =>
      supabase.from('task_completions').select('completed_on, xp').eq('user_id', uid).order('completed_on').order('id').range(from, to))),
  })

const dayEntriesQuery = (uid: string, day: string) =>
  queryOptions({
    queryKey: ['completions', 'day', uid, day],
    queryFn: async () => {
      const { data, error } = await supabase.from('task_completions').select('id, xp, tasks(title)')
        .eq('user_id', uid).eq('completed_on', day).order('created_at')
      if (error) throw error
      return (data as unknown as { id: string; xp: number; tasks: { title: string } | null }[])
        .map((r): DayEntry => ({ id: r.id, xp: r.xp, title: r.tasks?.title ?? 'Aufgabe' }))
    },
  })

/** Meine aktiven Tage von Anfang an, der früheste zuerst */
export const useActiveDays = () => useQuery(activeDaysQuery(useUserId()))

/** Was ich an einem Tag erledigt habe, mit Titeln (auch von inzwischen gelöschten Aufgaben) */
export const useDayEntries = (day: string) => useQuery(dayEntriesQuery(useUserId(), day))

/**
 * Daten für Level und Serie vorab holen. Während eines Übergangs lädt React nichts nach:
 * Ohne Vorrat stünden dort erst Platzhalter und der Kalender käme spürbar später.
 */
export function prefetchHistory(client: QueryClient, uid: string, today: string) {
  const quiet = { meta: { quiet: true }, staleTime: 30_000 }
  void client.prefetchQuery({ ...activeDaysQuery(uid), ...quiet })
  void client.prefetchQuery({ ...dayEntriesQuery(uid, today), ...quiet })
}

export function groupDays(rows: { completed_on: string; xp: number }[]): ActiveDay[] {
  const out: ActiveDay[] = []
  for (const r of rows) {
    const last = out.at(-1)
    if (last?.day === r.completed_on) { last.xp += r.xp; last.count++ }
    else out.push({ day: r.completed_on, xp: r.xp, count: 1 })
  }
  return out
}

const gap = (a: string, b: string) => Math.round((Date.parse(b) - Date.parse(a)) / 864e5)
export const shiftDay = (key: string, n: number) => toDateKey(addDays(fromDateKey(key), n))

/**
 * Alle Serien im Rückblick: Tag -> Nummer der Serie, dazu die überbrückten Ruhetage.
 * Gleiche Regel wie public._streak(): ein freier Tag je 7 Tage unterbricht nichts.
 */
export function streakChains(days: string[], today: string) {
  const chain = new Map<string, number>()
  const rest = new Set<string>()
  let prev: string | null = null, lastRest: string | null = null, n = 0
  const restFree = (day: string) => !lastRest || gap(lastRest, day) >= 7
  for (const day of days) {
    if (day > today) break
    if (prev) {
      const between = shiftDay(prev, 1)
      if (gap(prev, day) === 2 && restFree(between)) {
        rest.add(between); chain.set(between, n); lastRest = between
      } else if (gap(prev, day) > 1) { n++; lastRest = null }
    }
    chain.set(day, n)
    prev = day
  }
  // Gestern frei: gilt als Ruhetag, solange heute noch etwas kommen kann
  if (prev && gap(prev, today) === 2 && restFree(shiftDay(prev, 1))) { rest.add(shiftDay(prev, 1)); chain.set(shiftDay(prev, 1), n) }
  return { chain, rest }
}

/** Monatsblatt ab Montag, null für Felder außerhalb des Monats. month: 'YYYY-MM' */
export function monthWeeks(month: string): (string | null)[][] {
  const first = fromDateKey(`${month}-01`)
  const weeks: (string | null)[][] = []
  for (let monday = startOfWeek(first); toDateKey(monday).slice(0, 7) <= month; monday = addDays(monday, 7)) {
    weeks.push(Array.from({ length: 7 }, (_, i) => { const k = toDateKey(addDays(monday, i)); return k.startsWith(month) ? k : null }))
  }
  return weeks
}

/** Zusammenhängende Stücke einer Kalenderzeile als Band: erste und letzte Spalte, ab 0 */
export function weekRuns(week: (string | null)[], chain: Map<string, number>): { from: number; to: number }[] {
  const runs: { from: number; to: number }[] = []
  week.forEach((key, i) => {
    const n = key ? chain.get(key) : undefined
    if (n === undefined) return
    const before = i > 0 ? week[i - 1] : null
    if (before && chain.get(before) === n) runs.at(-1)!.to = i
    else runs.push({ from: i, to: i })
  })
  return runs
}

const mondayKey = (day: string) => toDateKey(startOfWeek(fromDateKey(day)))

/** Perfekte Wochen: von Montag bis Sonntag jeden Tag aktiv, ohne Ruhetag. Enthält die Montage. */
export function perfectWeeks(days: string[]): Set<string> {
  const count = new Map<string, number>()
  for (const d of new Set(days)) count.set(mondayKey(d), (count.get(mondayKey(d)) ?? 0) + 1)
  return new Set([...count].filter(([, n]) => n === 7).map(([monday]) => monday))
}

export const isPerfectWeek = (week: (string | null)[], perfect: Set<string>) => {
  const day = week.find(Boolean)
  return Boolean(day && perfect.has(mondayKey(day)))
}

export function shiftMonth(month: string, n: number): string {
  const [y, m] = month.split('-').map(Number)
  return toDateKey(new Date(y, m - 1 + n, 1)).slice(0, 7)
}

/** An welchem Tag welches Level erreicht wurde, das neueste zuerst */
export function levelDates(days: ActiveDay[]): { level: number; day: string }[] {
  const out: { level: number; day: string }[] = []
  let xp = 0, level = 1
  for (const d of days) {
    xp += d.xp
    while (xpAtLevelStart(level + 1) <= xp) out.unshift({ level: ++level, day: d.day })
  }
  return out
}
