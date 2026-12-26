import type { Completion, Routine, Task, TaskSlot } from './types'
import { dayItems, isMine, plannedDate, waitingSteps, type DayItem } from './plan'
import { fromDateKey, isDueOn, isoWeekday, toDateKey } from './schedule'
import { estimateMinutes } from './library'

/** Beim Ziehen rastet alles auf Viertelstunden ein */
export const STEP = 15
export const DAY_END = 24 * 60

/** 14:05 */
export function formatTime(min: number): string {
  const m = Math.min(Math.max(0, Math.round(min)), DAY_END)
  return `${String(Math.floor(m / 60)).padStart(2, '0')}:${String(m % 60).padStart(2, '0')}`
}

export function parseTime(value: string): number | null {
  const m = value.match(/^(\d{1,2}):(\d{2})/)
  if (!m || Number(m[1]) > 23 || Number(m[2]) > 59) return null
  return Number(m[1]) * 60 + Number(m[2])
}

/** „45 Min“, „1 Std“, „1 Std 30“ */
export function formatDuration(min: number): string {
  if (min < 60) return `${min} Min`
  return min % 60 ? `${Math.floor(min / 60)} Std ${min % 60}` : `${min / 60} Std`
}

/** Startzeit auf das Raster und in den Tag hinein */
export function snapStart(min: number, step = STEP): number {
  return Math.min(Math.max(0, Math.round(min / step) * step), DAY_END - step)
}

const BY_DIFFICULTY = { easy: 15, medium: 30, hard: 60 } as const

/** Wie lang der Block wird, solange niemand etwas anderes sagt */
export function defaultMinutes(task: Task, routine?: Routine): number {
  if (routine?.routine_steps.length) return Math.min(720, Math.max(STEP, Math.ceil(estimateMinutes(routine.routine_steps) / 5) * 5))
  return BY_DIFFICULTY[task.difficulty]
}

/** Die Uhrzeit einer Aufgabe an einem Tag: ein einzelner Tag geht vor „jedes Mal“ */
export function slotOn(slots: TaskSlot[], task: Task, key: string): TaskSlot | null {
  const mine = slots.filter((s) => s.task_id === task.id)
  const slot = mine.find((s) => s.day === key) ?? (task.recurrence === 'none' ? undefined : mine.find((s) => s.day === null))
  return slot && slot.start_min !== null ? slot : null
}

/** Einmal-Aufgabe ohne Datum, die schon an einem anderen kommenden Tag eine Uhrzeit hat */
export function slotElsewhere(slots: TaskSlot[], task: Task, key: string, today: string): TaskSlot | null {
  if (task.recurrence !== 'none' || task.due_date) return null
  return slots.find((s) => s.task_id === task.id && s.day !== null && s.day !== key && s.day >= today && s.start_min !== null) ?? null
}

export interface TimedItem extends DayItem { slot: TaskSlot & { start_min: number } }
export interface DayPlan { timed: TimedItem[]; untimed: DayItem[] }

/** Ein Tag im Kalender: was eine Uhrzeit hat und was noch keine hat. Heute zählt auch Liegengebliebenes mit. */
export function planDay(tasks: Task[], completions: Completion[], doneOneOff: Set<string>, slots: TaskSlot[], key: string, today: string, uid: string): DayPlan {
  let items: DayItem[]
  if (key <= today) {
    items = dayItems(tasks, completions, doneOneOff, fromDateKey(key)).filter((x) => isMine(x.task, uid) || x.doneToday?.user_id === uid)
  } else {
    const day = fromDateKey(key)
    const waiting = waitingSteps(tasks, (id) => doneOneOff.has(id))
    items = tasks.filter((t) => {
      if (!isMine(t, uid) || waiting.has(t.id) || (t.recurrence === 'none' && doneOneOff.has(t.id))) return false
      const date = plannedDate(t, today)
      if (date) {
        if (date === key) return true
        // Wöchentliches läuft nach einer Verschiebung normal weiter
        return t.recurrence === 'weekly' && date < key && t.weekdays.includes(isoWeekday(day))
      }
      if (t.recurrence === 'daily' || t.recurrence === 'weekly') return isDueOn(t, day)
      // Ohne Datum lässt sich an jedem Tag einplanen. Überfälliges gehört zu heute.
      return t.recurrence === 'none' && !t.due_date
    }).map((task) => ({ task, doneToday: undefined, missed: null }))
  }
  const plan: DayPlan = { timed: [], untimed: [] }
  for (const item of items) {
    const slot = slotOn(slots, item.task, key)
    if (slot) plan.timed.push({ ...item, slot: slot as TimedItem['slot'] })
    else if (!item.doneToday && !slotElsewhere(slots, item.task, key, today)) plan.untimed.push(item)
  }
  plan.timed.sort((a, b) => a.slot.start_min - b.slot.start_min || b.slot.minutes - a.slot.minutes)
  return plan
}

export interface Lane { lane: number; lanes: number }

/** Gleichzeitiges nebeneinander: jede Gruppe überlappender Blöcke teilt sich die Breite */
export function layoutLanes(blocks: { id: string; start: number; end: number }[]): Map<string, Lane> {
  const out = new Map<string, Lane>()
  let cluster: string[] = []
  let ends: number[] = []
  let clusterEnd = -1
  const close = () => { for (const id of cluster) out.get(id)!.lanes = ends.length; cluster = []; ends = [] }
  for (const b of [...blocks].sort((a, c) => a.start - c.start || c.end - a.end)) {
    if (b.start >= clusterEnd) close()
    let lane = ends.findIndex((e) => e <= b.start)
    if (lane < 0) lane = ends.length
    ends[lane] = b.end
    clusterEnd = Math.max(cluster.length ? clusterEnd : -1, b.end)
    cluster.push(b.id)
    out.set(b.id, { lane, lanes: 1 })
  }
  close()
  return out
}

/** Neue Dauer, wenn die Unterkante eines Blocks auf dieser Minute landet: das Ende rastet auf 15 Minuten ein */
export const snapLength = (start: number, end: number) =>
  Math.max(STEP, Math.min(DAY_END, Math.round(end / STEP) * STEP) - start)

export interface PlanChange { day: string; start: number | null; minutes: number; always: boolean }

/** Dieselbe Regel wie plan_task() in der Datenbank, damit der Block sofort am neuen Platz steht */
export function applyPlan(slots: TaskSlot[], task: Task, c: PlanChange): TaskSlot[] {
  const row = (day: string | null): TaskSlot => ({ task_id: task.id, day, start_min: c.start, minutes: c.minutes })
  const others = slots.filter((s) => s.task_id !== task.id)
  if (task.recurrence === 'none') return c.start === null ? others : [...others, row(c.day)]
  if (c.always) return c.start === null ? others : [...others, row(null)]
  const mine = slots.filter((s) => s.task_id === task.id && s.day !== c.day)
  if (c.start === null && !mine.some((s) => s.day === null)) return [...others, ...mine]
  return [...others, ...mine, row(c.day)]
}

/** Lässt sich die Aufgabe auf einen anderen Tag ziehen? Wiederkehrendes behält seinen Rhythmus. */
export const canChangeDay = (task: Task, slot: TaskSlot | null) => task.recurrence === 'none' && Boolean(task.due_date || !task.group_id || slot)

/** Das neue Datum, wenn eine Einmal-Aufgabe auf diesen Tag kommt. undefined: das Datum bleibt, wie es ist. */
export function dueDateFor(task: Task, key: string, today: string): string | undefined {
  if (task.recurrence !== 'none' || task.due_date === key) return undefined
  // Ohne Datum bleibt ohne Datum: in Gruppen immer (die anderen sollen sie weiter sehen), allein nur für heute
  if (!task.due_date) return task.group_id || key === today ? undefined : key
  // Überfälliges steht ohnehin auf heute
  return key === today && task.due_date < today ? undefined : key
}

export const minutesNow = (d = new Date()) => d.getHours() * 60 + d.getMinutes()
export const keyToday = () => toDateKey(new Date())

/** Reicht das Wischen für einen Tageswechsel? Ein Viertel der Breite oder ein kurzer Schwung. Nach links kommt der nächste Tag. */
export function swipeStep(dx: number, ms: number, width: number): 1 | -1 | null {
  const far = Math.abs(dx) > width * 0.25
  const quick = Math.abs(dx) > 30 && Math.abs(dx) / Math.max(1, ms) > 0.4
  return far || quick ? (dx < 0 ? 1 : -1) : null
}

/** Höhe einer Stunde im Kalender, in Pixeln */
export const HOUR = 88
const HOUR_MIN = 28
const HOUR_MAX = 240
/** Weniger Höhe darf die Zeitleiste nicht haben, sonst passen abends keine zwei Finger mehr darauf */
const TIMELINE_MIN = 264

export function clampHour(px: number, hoursShown: number): number {
  const min = Math.min(HOUR, Math.max(HOUR_MIN, TIMELINE_MIN / hoursShown))
  return Math.min(HOUR_MAX, Math.max(min, px))
}

const ZOOM_KEY = 'done-kalender-zoom'
/** Der Zoom gilt für alle Tage und bleibt auf dem Gerät */
export function loadHour(): number {
  try { return Number(localStorage.getItem(ZOOM_KEY)) || HOUR } catch { return HOUR }
}
export function saveHour(px: number) {
  try { localStorage.setItem(ZOOM_KEY, String(Math.round(px))) } catch { /* gesperrt: gilt dann bis zum Schließen */ }
}
