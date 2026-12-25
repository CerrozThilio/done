import { useCallback, useState } from 'react'
import type { Task, TaskSlot } from './types'
import type { DayItem } from './plan'
import { toDateKey } from './schedule'

/** Ab so vielen Sachen am Tag zeigt Heute erst ein paar und klappt den Rest ein */
export const FULL_DAY = 6
const SIZE = 3

export interface TodayItem extends DayItem { slot: TaskSlot | null }

/**
 * Ohne Termin: einmalig, ohne Datum und ohne Uhrzeit für heute. Liegt bereit, gehört aber nicht zum heutigen Pensum.
 * Was erst heute dazukam, zählt zu heute.
 */
export const isUndated = ({ task, slot }: Pick<TodayItem, 'task' | 'slot'>, todayKey: string) =>
  task.recurrence === 'none' && !task.due_date && !slot && toDateKey(new Date(task.created_at)) < todayKey

/** Läuft gerade oder beginnt in der nächsten Stunde */
export const isOnNow = ({ slot }: Pick<TodayItem, 'slot'>, now: number) =>
  Boolean(slot && slot.start_min !== null && slot.start_min <= now + 60 && slot.start_min + slot.minutes > now)

const RANK = { easy: 0, medium: 1, hard: 2 } as const
/** Liegengebliebenes und Überfälliges zuerst */
const waited = (x: TodayItem, todayKey: string) => Boolean(x.missed || (x.task.due_date && x.task.due_date < todayKey))

/**
 * Die nächsten drei Sachen: was laut Uhrzeit dran ist, sonst eine Mischung aus Routine, etwas Schnellem und dem größten Brocken.
 * Was erst später am Tag geplant ist, wartet. Bleibt danach nur eine Sache übrig, kommt sie gleich mit.
 */
export function pickFocus(open: TodayItem[], todayKey: string, now: number, later: string[] = []): string[] {
  const dated = open.filter((x) => !isUndated(x, todayKey))
  const pool = dated.length ? dated : open
  const waits = (x: TodayItem) => Boolean(x.slot && x.slot.start_min! > now + 60)
  const ready = pool.filter((x) => !waits(x))
  const chosen = ready.filter((x) => !later.includes(x.task.id))
  const all = chosen.length ? chosen : ready.length ? ready : pool
  if (all.length <= SIZE + 1) return all.map((x) => x.task.id)

  const rest = [...all].sort((a, b) => Number(waited(b, todayKey)) - Number(waited(a, todayKey)))
  const out: string[] = []
  const take = (x: TodayItem | undefined) => {
    if (!x || out.length >= SIZE) return
    out.push(x.task.id)
    rest.splice(rest.indexOf(x), 1)
  }
  for (const x of rest.filter((r) => r.slot).sort((a, b) => a.slot!.start_min! - b.slot!.start_min!)) take(x)
  const byEffort = (dir: 1 | -1) => [...rest].filter((x) => !x.task.routine_id).sort((a, b) => dir * (RANK[a.task.difficulty] - RANK[b.task.difficulty]))[0]
  take(rest.find((x) => x.task.routine_id))
  take(byEffort(1))
  take(byEffort(-1))
  while (out.length < SIZE && rest.length) take(rest[0])
  return out
}

export type Place = 'now' | 'later' | 'off'

interface Stored { user: string; day: string; ids: string[]; later: string[] }
const KEY = 'done:focus'

function read(user: string, day: string): Stored | null {
  try {
    const s = JSON.parse(localStorage.getItem(KEY) ?? 'null') as Stored | null
    return s?.user === user && s.day === day && Array.isArray(s.ids) && Array.isArray(s.later) ? s : null
  } catch { return null }
}

/** Was gerade dran ist, gemerkt für diesen Tag auf diesem Gerät: die Auswahl soll beim Abhaken nicht springen */
export function useFocus(user: string, day: string) {
  const [state, setState] = useState(() => read(user, day))
  const current = state?.user === user && state.day === day ? state : null
  const save = useCallback((ids: string[], later: string[] = []) => {
    const next = { user, day, ids, later }
    try { localStorage.setItem(KEY, JSON.stringify(next)) } catch { /* gesperrt: gilt dann bis zum Schließen */ }
    setState(next)
  }, [user, day])
  return { focus: current, save }
}

export type FocusView<T extends TodayItem> = { items: T[]; later: T[]; undated: T[]; complete: boolean; ids: string[] }

/** Teilt einen vollen Tag auf: jetzt dran, später heute, ohne Termin */
export function splitDay<T extends TodayItem>(list: T[], stored: Pick<Stored, 'ids' | 'later'> | null, todayKey: string, now: number): FocusView<T> {
  const open = list.filter((x) => !x.doneToday)
  const byId = new Map(list.map((x) => [x.task.id, x]))
  let ids = (stored?.ids ?? []).filter((id) => byId.has(id))
  if (!ids.length) ids = pickFocus(open, todayKey, now, stored?.later)
  // Was laut Uhrzeit gerade dran ist, rückt von selbst nach
  const due = open.filter((x) => isOnNow(x, now) && !ids.includes(x.task.id) && !stored?.later.includes(x.task.id)).map((x) => x.task.id)
  if (due.length) ids = ids.some((id) => !byId.get(id)!.doneToday) ? [...ids, ...due] : due
  const items = ids.map((id) => byId.get(id)!)
  const rest = open.filter((x) => !ids.includes(x.task.id))
  return {
    ids, items,
    later: rest.filter((x) => !isUndated(x, todayKey)),
    undated: rest.filter((x) => isUndated(x, todayKey)),
    complete: items.every((x) => x.doneToday),
  }
}

/** Gehört das zum heutigen Pensum? Der Tag ist geschafft, wenn davon nichts mehr offen ist. */
export const finishesDay = (list: TodayItem[], task: Task, todayKey: string) => {
  const dated = list.filter((x) => !isUndated(x, todayKey))
  const scope = dated.length ? dated : list
  const open = scope.filter((x) => !x.doneToday)
  return scope.length > 1 && open.length === 1 && open[0].task.id === task.id
}
