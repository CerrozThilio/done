export type Recurrence = 'none' | 'daily' | 'weekly'

export interface Schedulable {
  recurrence: Recurrence
  weekdays: number[]
  due_date: string | null
  created_at: string
}

/** ISO-Wochentag: 1 = Montag … 7 = Sonntag */
export function isoWeekday(d: Date): number {
  return d.getDay() === 0 ? 7 : d.getDay()
}

/** Lokales Datum als YYYY-MM-DD (nicht UTC, sonst springt der Tag um Mitternacht falsch) */
export function toDateKey(d: Date): string {
  const y = d.getFullYear()
  const m = String(d.getMonth() + 1).padStart(2, '0')
  const day = String(d.getDate()).padStart(2, '0')
  return `${y}-${m}-${day}`
}

export function startOfWeek(d: Date): Date {
  const r = new Date(d.getFullYear(), d.getMonth(), d.getDate())
  r.setDate(r.getDate() - (isoWeekday(r) - 1))
  return r
}

/**
 * Gehört die Aufgabe auf die Liste dieses Tages?
 * Einmalige Aufgaben ohne Datum bleiben sichtbar, bis sie erledigt sind (Abhaken prüft der Aufrufer).
 * Überfällige einmalige Aufgaben rutschen auf heute mit.
 */
export function isDueOn(task: Schedulable, day: Date): boolean {
  const key = toDateKey(day)
  if (task.recurrence === 'daily') return true
  if (task.recurrence === 'weekly') return task.weekdays.includes(isoWeekday(day))
  if (!task.due_date) return true
  return task.due_date <= key
}

export const WEEKDAY_SHORT = ['Mo', 'Di', 'Mi', 'Do', 'Fr', 'Sa', 'So']

export function describeRecurrence(t: Pick<Schedulable, 'recurrence' | 'weekdays'>): string {
  if (t.recurrence === 'daily') return 'Täglich'
  if (t.recurrence === 'weekly') {
    if (t.weekdays.length === 7) return 'Täglich'
    return [...t.weekdays].sort().map((d) => WEEKDAY_SHORT[d - 1]).join(', ')
  }
  return 'Einmalig'
}

/** Deutsches Datumslabel, z. B. „Fr., 12. Dez.“; heute/morgen als Wort */
export function formatDueDate(key: string, now = new Date()): string {
  const today = toDateKey(now)
  const tomorrow = new Date(now); tomorrow.setDate(now.getDate() + 1)
  if (key === today) return 'Heute'
  if (key === toDateKey(tomorrow)) return 'Morgen'
  const [y, m, d] = key.split('-').map(Number)
  const date = new Date(y, m - 1, d)
  const sameYear = y === now.getFullYear()
  return date.toLocaleDateString('de-DE', { weekday: 'short', day: 'numeric', month: 'short', ...(sameYear ? {} : { year: 'numeric' }) })
}
