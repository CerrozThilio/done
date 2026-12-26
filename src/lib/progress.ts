import { useQuery } from '@tanstack/react-query'
import { CalendarCheck, CircleCheckBig, Flame, Sprout, Star, type LucideIcon } from 'lucide-react'
import { supabase } from './supabase'
import { useUserId } from './auth'
import { isoWeekday, startOfWeek, toDateKey, WEEKDAY_SHORT } from './schedule'
import type { Difficulty } from './xp'

// ---------- Typen (Antworten der RPCs get_progress, claim_progress, get_stats) ----------

export type MilestoneKind = 'tasks' | 'streak' | 'level' | 'active_days' | 'area'

export interface Milestone {
  code: string
  kind: MilestoneKind
  threshold: number
  achieved_at: string
  category_id: string | null
  category_name: string | null
  category_color: string | null
}

export interface StreakInfo {
  current: number
  longest: number
  active_today: boolean
  last_active: string | null
  rest_days: string[]
  rest_available: boolean
}

export interface NextMilestone {
  kind: Exclude<MilestoneKind, 'area'>
  threshold: number
  current: number
}

export interface Progress {
  streak: StreakInfo
  counters: { tasks: number; xp: number; active_days: number; level: number }
  milestones: Milestone[]
  next: NextMilestone[] | null
}

export interface ClaimResult extends Progress {
  new: Milestone[]
  today_count: number
}

export interface Stats {
  range: { from: string; to: string; days: number }
  totals: { tasks: number; xp: number; active_days: number; prev_tasks: number; prev_xp: number }
  by_weekday: { dow: number; tasks: number; xp: number; days: number }[]
  by_hour: { hour: number; tasks: number }[]
  by_category: { category_id: string; name: string; color: string; tasks: number; xp: number; prev_xp: number }[]
  by_difficulty: { difficulty: Difficulty; tasks: number }[]
  by_kind: { routine: number; once: number; personal: number; group: number }
  top_tasks: { title: string; tasks: number; xp: number }[]
  daily: { date: string; tasks: number; xp: number }[]
  weekly: { week: string; tasks: number; xp: number }[]
  records: {
    best_day: { date: string; xp: number; tasks: number } | null
    most_tasks_day: { date: string; tasks: number } | null
    best_week: { week: string; xp: number; tasks: number } | null
    longest_streak: number
  }
}

// ---------- Abfragen ----------

export const todayKey = () => toDateKey(new Date())

export function useProgress() {
  const uid = useUserId()
  return useQuery({
    // Präfix "completions": wird nach jedem Abhaken automatisch neu geladen
    queryKey: ['completions', 'progress', uid],
    queryFn: async () => {
      const { data, error } = await supabase.rpc('get_progress', { p_today: todayKey() })
      if (error) throw error
      return data as Progress
    },
  })
}

export async function claimProgress(): Promise<ClaimResult | null> {
  const { data, error } = await supabase.rpc('claim_progress', { p_today: todayKey() })
  if (error) return null // Feiern ist Kür: Abhaken darf daran nie scheitern
  return data as ClaimResult
}

export type Period = 7 | 30 | 90 | 365

export function useStats(period: Period) {
  const uid = useUserId()
  return useQuery({
    queryKey: ['completions', 'stats', uid, period],
    queryFn: async () => {
      const to = new Date()
      const from = new Date()
      from.setDate(from.getDate() - (period - 1))
      const tz = Intl.DateTimeFormat().resolvedOptions().timeZone || 'Europe/Berlin'
      const { data, error } = await supabase.rpc('get_stats', { p_from: toDateKey(from), p_to: toDateKey(to), p_tz: tz })
      if (error) throw error
      return data as Stats
    },
    placeholderData: (prev) => prev,
  })
}

// ---------- Texte & Optik der Meilensteine ----------

export const KIND_STYLE: Record<MilestoneKind, { icon: LucideIcon; color: string; label: string }> = {
  tasks: { icon: CircleCheckBig, color: '#34c759', label: 'Aufgaben' },
  streak: { icon: Flame, color: '#ff9500', label: 'Serie' },
  level: { icon: Star, color: '#007aff', label: 'Level' },
  active_days: { icon: CalendarCheck, color: '#5856d6', label: 'Aktive Tage' },
  area: { icon: Sprout, color: '#30b0c7', label: 'Lebensbereich' },
}

const TASK_LINES: Record<number, string> = {
  10: 'Du kommst in Fahrt.',
  25: 'Das wird zur Gewohnheit.',
  50: 'Fünfzigmal Wort gehalten.',
  100: 'Dreistellig. Stark.',
  250: 'Ein echtes Fundament.',
}
const STREAK_LINES: Record<number, string> = {
  3: 'Der Rhythmus entsteht.',
  7: 'Eine ganze Woche drangeblieben.',
  14: 'Zwei Wochen Momentum.',
  30: 'Ein Monat. Das gehört jetzt zu dir.',
  50: 'Fünfzig Tage, ohne den Faden zu verlieren.',
  100: 'Hundert Tage. Respekt.',
}

export function milestoneCopy(m: Pick<Milestone, 'kind' | 'threshold' | 'category_name'>): { title: string; subtitle: string } {
  const t = m.threshold
  switch (m.kind) {
    case 'tasks':
      return t === 1
        ? { title: 'Erste Aufgabe erledigt', subtitle: 'Der Anfang ist gemacht.' }
        : { title: `${t.toLocaleString('de-DE')} Aufgaben erledigt`, subtitle: TASK_LINES[t] ?? 'Beeindruckend beständig.' }
    case 'streak':
      return { title: `${t} Tage in Folge`, subtitle: STREAK_LINES[t] ?? 'Bemerkenswert konstant.' }
    case 'level':
      return { title: `Level ${t} erreicht`, subtitle: t === 2 ? 'Das erste Level-up. Weiter so.' : 'Ein neues Level, ganz aus eigener Kraft.' }
    case 'active_days':
      return { title: `${t} aktive Tage`, subtitle: 'Nicht perfekt, aber immer wieder. Genau so geht es.' }
    case 'area':
      return { title: `${m.category_name ?? 'Lebensbereich'}: ${t.toLocaleString('de-DE')} XP`, subtitle: 'In diesem Lebensbereich wächst etwas.' }
  }
}

export function nextLabel(n: NextMilestone): string {
  switch (n.kind) {
    case 'tasks': return n.threshold === 1 ? 'Erste Aufgabe erledigen' : `${n.threshold.toLocaleString('de-DE')} Aufgaben erledigen`
    case 'streak': return `${n.threshold} Tage Serie`
    case 'level': return `Level ${n.threshold} erreichen`
    case 'active_days': return `${n.threshold} aktive Tage sammeln`
  }
}

/** Der Meilenstein, der am nächsten dran ist (Serie nur, wenn sie läuft) */
export function closestNext(next: NextMilestone[] | null | undefined): NextMilestone | null {
  const list = (next ?? []).filter((n) => n.kind !== 'streak' || n.current > 0)
  if (!list.length) return null
  return list.reduce((best, n) => (n.current / n.threshold > best.current / best.threshold ? n : best))
}

/** Wichtigstes zuerst: höhere Schwellen und seltene Arten zählen mehr */
export function rankMilestones(list: Milestone[]): Milestone[] {
  const weight: Record<MilestoneKind, number> = { level: 5, streak: 4, area: 3, tasks: 2, active_days: 1 }
  return [...list].sort((a, b) => weight[b.kind] - weight[a.kind] || b.threshold - a.threshold)
}

// ---------- Statistik-Auswertung ----------

export const WEEKDAY_LONG = ['Montag', 'Dienstag', 'Mittwoch', 'Donnerstag', 'Freitag', 'Samstag', 'Sonntag']

export const DAYPARTS = [
  { key: 'morning', label: 'Morgens', from: 5, to: 11 },
  { key: 'noon', label: 'Mittags', from: 11, to: 14 },
  { key: 'afternoon', label: 'Nachmittags', from: 14, to: 18 },
  { key: 'evening', label: 'Abends', from: 18, to: 22 },
  { key: 'night', label: 'Nachts', from: 22, to: 29 }, // bis 5 Uhr
] as const

export function daypartTotals(byHour: Stats['by_hour']) {
  return DAYPARTS.map((p) => ({
    ...p,
    tasks: byHour.filter((h) => {
      const hh = h.hour < 5 ? h.hour + 24 : h.hour
      return hh >= p.from && hh < p.to
    }).reduce((s, h) => s + h.tasks, 0),
  }))
}

/** Bestes Zeitfenster aus zwei aufeinanderfolgenden Stunden, z. B. 7 bis 9 Uhr */
export function bestWindow(byHour: Stats['by_hour']): { from: number; to: number; tasks: number } | null {
  let best: { from: number; to: number; tasks: number } | null = null
  for (let h = 0; h < 24; h++) {
    const n = (byHour[h]?.tasks ?? 0) + (byHour[(h + 1) % 24]?.tasks ?? 0)
    if (n > 0 && (!best || n > best.tasks)) best = { from: h, to: (h + 2) % 24, tasks: n }
  }
  return best
}

export function bestWeekday(byWeekday: Stats['by_weekday']) {
  const withAvg = byWeekday.map((d) => ({ ...d, avg: d.days ? d.tasks / d.days : 0 }))
  const best = withAvg.reduce((a, b) => (b.avg > a.avg ? b : a), withAvg[0])
  return best && best.tasks > 0 ? best : null
}

// Wie viel Verlauf es braucht, bevor Done etwas behauptet
const MIN_TASKS = 10
const MIN_DAYS_ACTIVE = 5
const MIN_BEST_DAY = 3
const MIN_BEFORE = 5
/** So weit reichen die Tageswerte von get_stats zurück */
const DAILY_REACH = 181

const dayShift = (key: string, days: number) => { const d = new Date(key + 'T12:00:00'); d.setDate(d.getDate() + days); return toDateKey(d) }
const daysBetween = (from: string, to: string) => Math.round((new Date(to + 'T12:00:00').getTime() - new Date(from + 'T12:00:00').getTime()) / 864e5) + 1

export interface StatsBasis {
  /** Tage im Zeitraum, seit es losging */
  days: number
  /** Erster gezählter Tag im Zeitraum */
  from: string
  /** Der Zeitraum davor taugt als Vergleich */
  compare: boolean
  /** Die Vorwoche war schon eine ganze */
  compareWeek: boolean
  weekdays: boolean
  hours: boolean
  areas: boolean
}

/**
 * Was die Zahlen hergeben. joined: Tag, an dem das Konto angelegt wurde.
 * Verglichen wird nur mit einem Zeitraum, den die Person auch wirklich mit Done verbracht hat.
 */
export function statsBasis(s: Stats, joined: string): StatsBasis {
  const { from, to, days: len } = s.range
  const first = s.daily.find((d) => d.tasks > 0)?.date ?? to
  // Nachgetragenes kann vor dem Konto liegen
  const start = first < joined ? first : joined
  const begin = start > from ? start : from
  const prevFrom = dayShift(from, -len)
  // Konto da, aber erst mitten im Zeitraum davor richtig losgelegt: kein fairer Vergleich
  const latest = dayShift(prevFrom, Math.floor(len / 4))
  const lateStart = latest >= dayShift(to, -DAILY_REACH) && first > latest
  const enough = s.totals.tasks >= MIN_TASKS && s.totals.active_days >= MIN_DAYS_ACTIVE
  const week = s.weekly.at(-2)?.week
  const seen = first > from ? daysBetween(first, to) : len
  const best = bestWeekday(weekdayRows(s, begin))
  return {
    days: daysBetween(begin, to), from: begin,
    compare: start <= prevFrom && !lateStart && s.totals.prev_tasks >= MIN_BEFORE,
    compareWeek: Boolean(week && first <= week),
    weekdays: enough && seen >= 14 && (best?.tasks ?? 0) >= MIN_BEST_DAY,
    hours: enough && s.by_hour.reduce((n, h) => n + h.tasks, 0) >= MIN_TASKS,
    areas: enough,
  }
}

/** Wochentage, gezählt erst ab `from`: Tage vor dem Start sollen den Schnitt nicht drücken */
export function weekdayRows(s: Stats, from: string): Stats['by_weekday'] {
  const total = daysBetween(from, s.range.to)
  const count = [0, 0, 0, 0, 0, 0, 0]
  for (let i = 0; i < total; i++) count[isoWeekday(new Date(dayShift(from, i) + 'T12:00:00')) - 1]++
  return s.by_weekday.map((d) => ({ ...d, days: count[d.dow - 1] }))
}

/** Der stärkste Wochentag, aber nur wenn er sich klar vom Schnitt der übrigen abhebt */
export function standoutWeekday(rows: Stats['by_weekday']) {
  const best = bestWeekday(rows)
  if (!best) return null
  const others = rows.filter((r) => r.dow !== best.dow).map((r) => (r.days ? r.tasks / r.days : 0))
  return best.avg >= 1.25 * (others.reduce((a, b) => a + b, 0) / others.length) ? best : null
}

/** Das beste Zeitfenster, wenn dort mindestens ein Viertel aller Aufgaben liegt */
export function standoutWindow(byHour: Stats['by_hour']) {
  const best = bestWindow(byHour)
  return best && best.tasks * 4 >= byHour.reduce((n, h) => n + h.tasks, 0) ? best : null
}

export function changePercent(now: number, before: number): number | null {
  if (before <= 0) return null
  return Math.round(((now - before) / before) * 100)
}

/** Die aktuelle Woche: welche Tage gehören zur laufenden Serie, welche waren Ruhetag */
export function streakWeekDays(streak: StreakInfo, today = new Date()) {
  const chain = new Set<string>()
  const rest = new Set(streak.rest_days)
  if (streak.current > 0 && streak.last_active) {
    const end = new Date(streak.last_active + 'T12:00:00')
    const span = streak.current + streak.rest_days.filter((d) => d <= streak.last_active!).length
    for (let i = 0; i < span; i++) {
      const d = new Date(end); d.setDate(end.getDate() - i)
      const k = toDateKey(d)
      if (!rest.has(k)) chain.add(k)
    }
  }
  const monday = startOfWeek(today)
  return WEEKDAY_SHORT.map((label, i) => {
    const d = new Date(monday); d.setDate(monday.getDate() + i)
    const key = toDateKey(d)
    return { label, key, active: chain.has(key), rest: rest.has(key), isToday: i + 1 === isoWeekday(today), future: d > today }
  })
}

