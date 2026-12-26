import type { Category, Completion, Task } from './types'
import { addDays, isDueOn, missedFrom, toDateKey } from './schedule'

/** Aufgaben, die mich betreffen: eigene und Gruppenaufgaben für alle oder für mich */
export function isMine(t: Task, uid: string): boolean {
  return t.group_id ? !t.assignee_id || t.assignee_id === uid : t.created_by === uid
}

export interface DayItem {
  task: Task
  /** Erledigung an diesem Tag, von wem auch immer */
  doneToday: Completion | undefined
  /** Verpasst: Tag, von dem die Aufgabe stammt */
  missed: string | null
}

/** Schritte eines Ziels, die noch auf einen früheren Schritt warten. Ein eigenes Datum geht vor. */
export function waitingSteps(tasks: Task[], cleared: (taskId: string) => boolean): Set<string> {
  const first = new Map<string, number>()
  for (const t of tasks) if (t.goal_id && t.step_order != null && !cleared(t.id)) first.set(t.goal_id, Math.min(first.get(t.goal_id) ?? Infinity, t.step_order))
  return new Set(tasks.filter((t) => t.goal_id && t.step_order != null && !t.due_date && t.step_order > (first.get(t.goal_id) ?? Infinity)).map((t) => t.id))
}

/** Alles, was an einem Tag auf die Liste gehört: fällig, liegen geblieben oder an dem Tag erledigt */
export function dayItems(tasks: Task[], completions: Completion[], doneOneOff: Set<string>, day: Date): DayItem[] {
  const key = toDateKey(day)
  const doneToday = new Map<string, Completion>()
  const lastDone = new Map<string, string>()
  for (const c of completions) {
    if (c.completed_on === key) doneToday.set(c.task_id, c)
    if (c.completed_on <= key && c.completed_on > (lastDone.get(c.task_id) ?? '')) lastDone.set(c.task_id, c.completed_on)
  }
  // Der nächste Schritt kommt erst am Tag nach dem letzten: Heute soll fertig werden können
  const waiting = waitingSteps(tasks, (id) => doneOneOff.has(id) && !doneToday.has(id))
  const out: DayItem[] = []
  for (const task of tasks) {
    const done = doneToday.get(task.id)
    if (done) { out.push({ task, doneToday: done, missed: null }); continue }
    if ((task.recurrence === 'none' && doneOneOff.has(task.id)) || waiting.has(task.id)) continue
    const missed = missedFrom(task, day, lastDone.get(task.id))
    if (missed || isDueOn(task, day)) out.push({ task, doneToday: undefined, missed })
  }
  return out
}

/** Das eine Datum, an dem eine Aufgabe wieder auftaucht. null: heute schon da oder nach Wochentagen geplant. */
export function plannedDate(t: Task, today: string): string | null {
  const snoozed = t.snoozed_until && t.snoozed_until > today && t.recurrence !== 'daily' ? t.snoozed_until : null
  const due = t.recurrence === 'none' || t.recurrence === 'interval' ? t.due_date : null
  const date = snoozed && (!due || snoozed > due) ? snoozed : due
  return date && date > today ? date : null
}

export interface Upcoming {
  tomorrow: Task[]
  week: Task[]
  later: Task[]
  undated: Task[]
}

/**
 * Was nach heute ansteht.
 * Morgen: Aufgaben mit Datum morgen und Wöchentliches, das morgen dran ist (Tägliches nicht).
 * Woche (bis 7 Tage) und Später: Aufgaben mit Datum, Intervalle mit ihrem nächsten Termin, Verschobenes.
 * Ohne Datum: offene Einmal-Aufgaben ohne Termin.
 */
export function upcoming(tasks: Task[], uid: string, doneOneOff: Set<string>, now = new Date()): Upcoming {
  const today = toDateKey(now)
  const tomorrowDate = addDays(now, 1)
  const tomorrow = toDateKey(tomorrowDate)
  const weekEnd = toDateKey(addDays(now, 7))
  const out: Upcoming = { tomorrow: [], week: [], later: [], undated: [] }
  const waiting = waitingSteps(tasks, (id) => doneOneOff.has(id))
  for (const t of tasks) {
    if (!isMine(t, uid) || waiting.has(t.id)) continue
    if (t.recurrence === 'none' && doneOneOff.has(t.id)) continue
    if (t.recurrence === 'none' && !t.due_date) { out.undated.push(t); continue }
    const date = plannedDate(t, today)
    if (date) {
      if (date === tomorrow) out.tomorrow.push(t)
      else if (date <= weekEnd) out.week.push(t)
      else out.later.push(t)
    } else if (t.recurrence === 'weekly' && t.weekdays.length < 7 && isDueOn(t, tomorrowDate)) {
      // Tägliches steht jeden Tag an und wäre hier nur Rauschen
      out.tomorrow.push(t)
    }
  }
  const byDate = (a: Task, b: Task) => (plannedDate(a, today) ?? '').localeCompare(plannedDate(b, today) ?? '')
  out.week.sort(byDate)
  out.later.sort(byDate)
  return out
}

/** Wiederkehrendes: Routinen zuerst, dann Gewohnheiten und Aufgaben */
export function recurring(tasks: Task[], uid: string): { routines: Task[]; habits: Task[] } {
  const mine = tasks.filter((t) => isMine(t, uid) && t.recurrence !== 'none')
  return { routines: mine.filter((t) => t.routine_id), habits: mine.filter((t) => !t.routine_id) }
}

export interface RadarPoint { id: string; name: string; xp: number }

/** XP je sichtbarem Lebensbereich in den letzten `days` Tagen */
export function radarPoints(categories: Category[], completions: Completion[], uid: string, days = 30, now = new Date()): RadarPoint[] {
  const from = toDateKey(addDays(now, -(days - 1)))
  const sums = new Map<string, number>()
  for (const c of completions) {
    if (c.user_id !== uid || c.completed_on < from || !c.category_id) continue
    sums.set(c.category_id, (sums.get(c.category_id) ?? 0) + c.xp)
  }
  return categories.filter((c) => c.show_in_radar).map((c) => ({ id: c.id, name: c.name, xp: sums.get(c.id) ?? 0 }))
}

/** Vorher lässt sich nicht sagen, dass ein Bereich „zuletzt ruhig“ war */
const HISTORY_DAYS = 14

/** Liegt meine erste Erledigung (der letzten 30 Tage) lange genug zurück und ist seitdem etwas passiert? */
export function hasHistory(completions: Completion[], uid: string, now = new Date()): boolean {
  const from = toDateKey(addDays(now, -29)), until = toDateKey(addDays(now, -(HISTORY_DAYS - 1)))
  return completions.some((c) => c.user_id === uid && c.completed_on >= from && c.completed_on <= until)
}

/**
 * Der leiseste Bereich, sobald überhaupt etwas passiert ist. Mit Fokus zählen nur diese Bereiche,
 * und auch nur, wenn dort weniger los war als im Schnitt aller Bereiche.
 */
export function quietestArea(points: RadarPoint[], focus: { id: string }[] = []): RadarPoint | null {
  if (points.length < 3 || points.every((p) => p.xp === 0)) return null
  const least = (list: RadarPoint[]) => [...list].sort((a, b) => a.xp - b.xp)[0] ?? null
  const chosen = points.filter((p) => focus.some((f) => f.id === p.id))
  if (!chosen.length) return least(points)
  const average = points.reduce((s, p) => s + p.xp, 0) / points.length
  return least(chosen.filter((p) => p.xp < average))
}

/** Stand einer Gruppe heute: fällige Aufgaben, davon erledigt, und wer außer mir etwas geschafft hat */
export function groupToday(groupId: string, tasks: Task[], completions: Completion[], uid: string, doneOneOff: Set<string> = new Set(), now = new Date()) {
  const items = dayItems(tasks.filter((t) => t.group_id === groupId), completions, doneOneOff, now)
  const byOthers = new Map<string, number>()
  for (const { doneToday } of items) if (doneToday && doneToday.user_id !== uid) byOthers.set(doneToday.user_id, (byOthers.get(doneToday.user_id) ?? 0) + 1)
  return { due: items.length, done: items.filter((i) => i.doneToday).length, byOthers }
}
