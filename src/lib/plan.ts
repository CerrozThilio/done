import type { Category, Completion, Task } from './types'
import { isDueOn, toDateKey } from './schedule'

/** Aufgaben, die mich betreffen: eigene und Gruppenaufgaben für alle oder für mich */
export function isMine(t: Task, uid: string): boolean {
  return t.group_id ? !t.assignee_id || t.assignee_id === uid : t.created_by === uid
}

function addDays(d: Date, n: number): Date {
  const r = new Date(d.getFullYear(), d.getMonth(), d.getDate())
  r.setDate(r.getDate() + n)
  return r
}

export interface Upcoming {
  tomorrow: Task[]
  week: Task[]
  later: Task[]
  undated: Task[]
}

/**
 * Was nach heute ansteht.
 * Morgen: Einmal-Aufgaben mit Datum morgen und Wöchentliches, das morgen dran ist (Tägliches nicht). Woche (bis 7 Tage) und Später: Einmal-Aufgaben mit Datum.
 * Ohne Datum: offene Einmal-Aufgaben ohne Termin.
 */
export function upcoming(tasks: Task[], uid: string, doneOneOff: Set<string>, now = new Date()): Upcoming {
  const today = toDateKey(now)
  const tomorrowDate = addDays(now, 1)
  const tomorrow = toDateKey(tomorrowDate)
  const weekEnd = toDateKey(addDays(now, 7))
  const out: Upcoming = { tomorrow: [], week: [], later: [], undated: [] }
  for (const t of tasks) {
    if (!isMine(t, uid)) continue
    if (t.recurrence === 'none') {
      if (doneOneOff.has(t.id)) continue
      if (!t.due_date) { out.undated.push(t); continue }
      if (t.due_date <= today) continue
      if (t.due_date === tomorrow) out.tomorrow.push(t)
      else if (t.due_date <= weekEnd) out.week.push(t)
      else out.later.push(t)
    } else if (t.recurrence === 'weekly' && t.weekdays.length < 7 && isDueOn(t, tomorrowDate)) {
      // Tägliches steht jeden Tag an und wäre hier nur Rauschen
      out.tomorrow.push(t)
    }
  }
  const byDate = (a: Task, b: Task) => (a.due_date ?? '').localeCompare(b.due_date ?? '')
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

/** Der leiseste Bereich, sobald überhaupt etwas passiert ist */
export function quietestArea(points: RadarPoint[]): RadarPoint | null {
  if (points.length < 3 || points.every((p) => p.xp === 0)) return null
  return [...points].sort((a, b) => a.xp - b.xp)[0]
}

/** Stand einer Gruppe heute: fällige Aufgaben, davon erledigt, und wer außer mir etwas geschafft hat */
export function groupToday(groupId: string, tasks: Task[], completions: Completion[], uid: string, doneOneOff: Set<string> = new Set(), now = new Date()) {
  const key = toDateKey(now)
  const todays = completions.filter((c) => c.group_id === groupId && c.completed_on === key)
  const doneIds = new Set(todays.map((c) => c.task_id))
  const due = tasks.filter((t) => t.group_id === groupId && isDueOn(t, now) && !(t.recurrence === 'none' && doneOneOff.has(t.id) && !doneIds.has(t.id)))
  const byOthers = new Map<string, number>()
  for (const c of todays) if (c.user_id !== uid) byOthers.set(c.user_id, (byOthers.get(c.user_id) ?? 0) + 1)
  return { due: due.length, done: due.filter((t) => doneIds.has(t.id)).length, byOthers }
}
