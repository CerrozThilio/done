import { describe, expect, it } from 'vitest'
import { finishesDay, isUndated, pickFocus, splitDay, type TodayItem } from './focus'
import type { Completion, Task } from './types'

const TODAY = '2026-12-15'
const NOW = 10 * 60
const item = (id: string, p: Partial<Task> = {}, x: { at?: number; minutes?: number; done?: boolean; missed?: string } = {}): TodayItem => ({
  task: {
    id, created_by: 'me', group_id: null, category_id: null, assignee_id: null, title: id, note: null, difficulty: 'medium',
    recurrence: 'daily', weekdays: [], due_date: null, archived_at: null, created_at: '2026-12-01T09:00:00', routine_id: null,
    interval_count: null, interval_unit: null, interval_from_done: true, snoozed_until: null, goal_id: null, goal_amount: 1, step_order: null, ...p,
  },
  doneToday: x.done ? ({ user_id: 'me' } as Completion) : undefined,
  missed: x.missed ?? null,
  slot: x.at === undefined ? null : { task_id: id, day: TODAY, start_min: x.at, minutes: x.minutes ?? 30 },
})
const undated = (id: string, p: Partial<Task> = {}) => item(id, { recurrence: 'none', ...p })
const many = ['a', 'b', 'c', 'd', 'e', 'f'].map((id) => item(id))

describe('pickFocus', () => {
  it('mischt Routine, Schnelles und den größten Brocken', () => {
    const list = [item('m'), item('hard', { difficulty: 'hard' }), item('n'), item('easy', { difficulty: 'easy' }), item('routine', { routine_id: 'r' })]
    expect(pickFocus(list, TODAY, NOW)).toEqual(['routine', 'easy', 'hard'])
  })
  it('nimmt zuerst, was laut Uhrzeit dran ist, und lässt Späteres warten', () => {
    expect(pickFocus([...many, item('abend', {}, { at: 18 * 60 }), item('jetzt', {}, { at: NOW })], TODAY, NOW)).toEqual(['jetzt', 'a', 'b'])
  })
  it('zieht Liegengebliebenes vor', () => {
    expect(pickFocus([...many, item('alt', { recurrence: 'none', due_date: '2026-12-14' })], TODAY, NOW)[0]).toBe('alt')
  })
  it('lässt keinen einzelnen Rest übrig', () => {
    expect(pickFocus(many.slice(0, 4), TODAY, NOW)).toHaveLength(4)
    expect(pickFocus(many.slice(0, 5), TODAY, NOW)).toHaveLength(3)
  })
  it('nimmt Sachen ohne Termin erst, wenn für heute nichts mehr offen ist', () => {
    expect(pickFocus([undated('u'), item('a')], TODAY, NOW)).toEqual(['a'])
    expect(pickFocus([undated('u')], TODAY, NOW)).toEqual(['u'])
  })
  it('achtet auf „Später“, solange es Alternativen gibt', () => {
    expect(pickFocus(many, TODAY, NOW, ['a'])).not.toContain('a')
    expect(pickFocus([item('a')], TODAY, NOW, ['a'])).toEqual(['a'])
  })
})

describe('isUndated', () => {
  it('zählt heute Angelegtes, Datiertes und Geplantes zu heute', () => {
    expect(isUndated(undated('u'), TODAY)).toBe(true)
    expect(isUndated(undated('u', { created_at: '2026-12-15T08:00:00' }), TODAY)).toBe(false)
    expect(isUndated(undated('u', { due_date: TODAY }), TODAY)).toBe(false)
    expect(isUndated(item('u', { recurrence: 'none' }, { at: 600 }), TODAY)).toBe(false)
  })
})

describe('splitDay', () => {
  it('hält die Auswahl beim Abhaken fest', () => {
    const list = [item('a', {}, { done: true }), ...many.slice(1), undated('u')]
    const v = splitDay(list, { ids: ['a', 'b', 'c'], later: [] }, TODAY, NOW)
    expect(v.ids).toEqual(['a', 'b', 'c'])
    expect(v.complete).toBe(false)
    expect(v.later.map((x) => x.task.id)).toEqual(['d', 'e', 'f'])
    expect(v.undated.map((x) => x.task.id)).toEqual(['u'])
  })
  it('ist geschafft, wenn alles aus der Auswahl erledigt ist', () => {
    const list = many.map((x) => ('abc'.includes(x.task.id) ? { ...x, doneToday: {} as Completion } : x))
    expect(splitDay(list, { ids: ['a', 'b', 'c'], later: [] }, TODAY, NOW).complete).toBe(true)
  })
  it('holt nach, was laut Uhrzeit dran ist, außer es wurde auf später gelegt', () => {
    const list = [...many, item('termin', {}, { at: NOW + 30 })]
    expect(splitDay(list, { ids: ['a', 'b'], later: [] }, TODAY, NOW).ids).toEqual(['a', 'b', 'termin'])
    expect(splitDay(list, { ids: ['a', 'b'], later: ['termin'] }, TODAY, NOW).ids).toEqual(['a', 'b'])
  })
  it('verliert keine Aufgabe', () => {
    const list = [...many, undated('u'), item('abend', {}, { at: 1200 })]
    const v = splitDay(list, null, TODAY, NOW)
    expect([...v.items, ...v.later, ...v.undated].map((x) => x.task.id).sort()).toEqual(list.map((x) => x.task.id).sort())
  })
})

describe('finishesDay', () => {
  it('feiert den Tag beim letzten heutigen Haken, auch wenn etwas ohne Termin offen ist', () => {
    const list = [item('a', {}, { done: true }), item('b'), undated('u')]
    expect(finishesDay(list, list[1].task, TODAY)).toBe(true)
    expect(finishesDay(list, list[2].task, TODAY)).toBe(false)
  })
})
