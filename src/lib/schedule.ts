export type Recurrence = 'none' | 'daily' | 'weekly' | 'interval'
export type IntervalUnit = 'day' | 'week' | 'month'

export interface Schedulable {
  recurrence: Recurrence
  weekdays: number[]
  /** Einmalig: fällig am. Intervall: nächster Termin. */
  due_date: string | null
  created_at: string
  interval_count?: number | null
  interval_unit?: IntervalUnit | null
  /** Bis zu diesem Tag ausgeblendet */
  snoozed_until?: string | null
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

export function addDays(d: Date, n: number): Date {
  return new Date(d.getFullYear(), d.getMonth(), d.getDate() + n)
}

export function fromDateKey(key: string): Date {
  const [y, m, d] = key.split('-').map(Number)
  return new Date(y, m - 1, d)
}

/**
 * Gehört die Aufgabe auf die Liste dieses Tages?
 * Einmalige Aufgaben ohne Datum bleiben sichtbar, bis sie erledigt sind (Abhaken prüft der Aufrufer).
 * Überfälliges mit Datum (einmalig oder Intervall) rutscht auf heute mit.
 */
export function isDueOn(task: Schedulable, day: Date): boolean {
  const key = toDateKey(day)
  if (task.snoozed_until && task.snoozed_until > key) return false
  if (task.recurrence === 'daily') return true
  if (task.recurrence === 'weekly') return task.weekdays.includes(isoWeekday(day))
  if (!task.due_date) return true
  return task.due_date <= key
}

/** Mehr feste Tage pro Woche gelten als Gewohnheit: ein ausgelassener Tag ist dann keine Schuld. */
const MAX_DAYS_TO_CARRY = 3

/**
 * Verpasst: Der letzte Termin einer wöchentlichen Aufgabe ist vorbei und nichts wurde erledigt.
 * Liefert den Tag, von dem sie stammt. Gleiche Regel wie _open_tasks_on in der Datenbank.
 */
export function missedFrom(task: Schedulable, day: Date, lastDone: string | null | undefined): string | null {
  if (task.recurrence !== 'weekly' || task.weekdays.length > MAX_DAYS_TO_CARRY || isDueOn(task, day)) return null
  if (task.snoozed_until && task.snoozed_until > toDateKey(day)) return null
  for (let i = 1; i <= 6; i++) {
    const slot = addDays(day, -i)
    if (!task.weekdays.includes(isoWeekday(slot))) continue
    const key = toDateKey(slot)
    if (toDateKey(new Date(task.created_at)) > key || (lastDone && lastDone >= key)) return null
    return key
  }
  return null
}

/** Nächster fester Wochentag nach diesem Tag */
export function nextSlot(weekdays: number[], day: Date): string | null {
  for (let i = 1; i <= 7; i++) {
    const d = addDays(day, i)
    if (weekdays.includes(isoWeekday(d))) return toDateKey(d)
  }
  return null
}

export interface SnoozeOption { label: string; patch: { due_date: string } | { snoozed_until: string } }

/** Wohin sich eine heute offene Aufgabe verschieben lässt */
export function snoozeOptions(task: Schedulable, day: Date): SnoozeOption[] {
  const tomorrow = toDateKey(addDays(day, 1))
  if (task.recurrence === 'daily') return [{ label: 'Heute auslassen', patch: { snoozed_until: tomorrow } }]
  const wd = isoWeekday(day)
  const dates = [
    { label: 'Morgen', key: tomorrow },
    ...(wd < 5 ? [{ label: 'Wochenende', key: toDateKey(addDays(day, 6 - wd)) }] : []),
    ...(wd < 7 ? [{ label: 'Nächste Woche', key: toDateKey(addDays(day, 8 - wd)) }] : []),
  ]
  if (task.recurrence === 'none') return dates.map((d) => ({ label: d.label, patch: { due_date: d.key } }))
  // Der Rhythmus bleibt, nur dieses eine Mal wandert
  if (task.recurrence === 'interval') return dates.map((d) => ({ label: d.label, patch: { snoozed_until: d.key } }))
  const next = nextSlot(task.weekdays, day)
  return [
    ...dates.filter((d) => !next || d.key < next).map((d) => ({ label: d.label, patch: { snoozed_until: d.key } })),
    ...(next ? [{ label: 'Diesmal auslassen', patch: { snoozed_until: next } }] : []),
  ]
}

/** Sinnvoll verteilte Wochentage für „so oft pro Woche“, zwischen den Terminen möglichst ein freier Tag */
const SPREAD: Record<number, number[]> = { 1: [3], 2: [2, 5], 3: [1, 3, 5], 4: [1, 3, 5, 7], 5: [1, 2, 3, 4, 5], 6: [1, 2, 3, 4, 5, 6] }

/** Tage für eine neue Häufigkeit. Passt der Vorschlag der Vorlage schon, bleibt er stehen. */
export function daysForFrequency(n: number, suggested: number[]): number[] {
  return suggested.length === n ? suggested : SPREAD[n] ?? [1, 2, 3, 4, 5, 6, 7]
}

export const WEEKDAY_SHORT = ['Mo', 'Di', 'Mi', 'Do', 'Fr', 'Sa', 'So']

const UNIT_LABEL: Record<IntervalUnit, [string, string]> = {
  day: ['Täglich', 'Tage'], week: ['Wöchentlich', 'Wochen'], month: ['Monatlich', 'Monate'],
}

export function describeRecurrence(t: Pick<Schedulable, 'recurrence' | 'weekdays' | 'interval_count' | 'interval_unit'>): string {
  if (t.recurrence === 'interval' && t.interval_unit) {
    const n = t.interval_count ?? 1
    if (t.interval_unit === 'month' && n === 12) return 'Jährlich'
    return n === 1 ? UNIT_LABEL[t.interval_unit][0] : `Alle ${n} ${UNIT_LABEL[t.interval_unit][1]}`
  }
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
