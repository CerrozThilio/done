import { describe, expect, it } from 'vitest'
import { groupToday, quietestArea, radarPoints, recurring, upcoming } from './plan'
import type { Category, Completion, Task } from './types'

const NOW = new Date(2026, 11, 15, 10) // Di, 15.12.2026
const task = (p: Partial<Task>): Task => ({
  id: Math.random().toString(36), created_by: 'me', group_id: null, category_id: null, assignee_id: null,
  title: 't', note: null, difficulty: 'medium', recurrence: 'none', weekdays: [], due_date: null,
  archived_at: null, created_at: '2026-12-01', routine_id: null, interval_count: null, interval_unit: null,
  interval_from_done: true, snoozed_until: null, goal_id: null, goal_amount: 1, step_order: null, ...p,
})

describe('upcoming', () => {
  it('sortiert nach morgen, Woche, später und ohne Datum', () => {
    const a = task({ due_date: '2026-12-16' })
    const b = task({ due_date: '2026-12-20' })
    const c = task({ due_date: '2027-01-10' })
    const d = task({})
    const e = task({ due_date: '2026-12-15' })
    const f = task({ recurrence: 'weekly', weekdays: [3] }) // Mittwoch
    const g = task({ recurrence: 'weekly', weekdays: [5] })
    const h = task({ recurrence: 'daily' })
    const u = upcoming([a, b, c, d, e, f, g, h], 'me', new Set(), NOW)
    expect(u.tomorrow).toEqual([a, f])
    expect(u.week).toEqual([b])
    expect(u.later).toEqual([c])
    expect(u.undated).toEqual([d])
  })
  it('lässt Erledigtes und fremde Zuweisungen weg', () => {
    const done = task({ due_date: '2026-12-16' })
    const other = task({ group_id: 'g', created_by: 'x', assignee_id: 'x', due_date: '2026-12-16' })
    const all = task({ group_id: 'g', created_by: 'x', due_date: '2026-12-16' })
    const u = upcoming([done, other, all], 'me', new Set([done.id]), NOW)
    expect(u.tomorrow).toEqual([all])
  })
})

describe('recurring', () => {
  it('trennt Routinen und Gewohnheiten', () => {
    const r = task({ recurrence: 'daily', routine_id: 'r1' })
    const h = task({ recurrence: 'daily' })
    expect(recurring([r, h, task({})], 'me')).toEqual({ routines: [r], habits: [h] })
  })
})

describe('radar', () => {
  const cats: Category[] = ['A', 'B', 'C', 'D'].map((n, i) => ({ id: n, user_id: 'me', name: n, icon: '', color: '#000', show_in_radar: n !== 'D', sort_order: i, archived_at: null }))
  const comp = (category_id: string, xp: number, completed_on = '2026-12-14', user_id = 'me'): Completion =>
    ({ id: Math.random().toString(), task_id: 't', user_id, group_id: null, category_id, completed_on, xp, created_at: '' })
  it('zählt nur sichtbare Bereiche, eigene XP und den Zeitraum', () => {
    const pts = radarPoints(cats, [comp('A', 25), comp('B', 10), comp('A', 50, '2026-10-01'), comp('C', 10, '2026-12-14', 'x')], 'me', 30, NOW)
    expect(pts.map((p) => p.xp)).toEqual([25, 10, 0])
    expect(quietestArea(pts)?.name).toBe('C')
  })
  it('nennt mit Fokus nur Fokus-Bereiche, und nur wenn dort wirklich weniger los war', () => {
    const pts = radarPoints(cats, [comp('A', 25), comp('B', 10)], 'me', 30, NOW)
    expect(quietestArea(pts, [{ id: 'B' }])?.name).toBe('B')
    expect(quietestArea(pts, [{ id: 'A' }])).toBeNull()
  })
  it('ohne jede XP gibt es keinen leisesten Bereich', () => {
    expect(quietestArea(radarPoints(cats, [], 'me', 30, NOW))).toBeNull()
  })
})

describe('groupToday', () => {
  it('zählt Fälliges, Erledigtes und andere', () => {
    const t1 = task({ id: 't1', group_id: 'g', recurrence: 'daily' })
    const t2 = task({ id: 't2', group_id: 'g', recurrence: 'weekly', weekdays: [5] })
    const t3 = task({ id: 't3', group_id: 'g' })
    const c: Completion = { id: 'c', task_id: 't1', user_id: 'lea', group_id: 'g', category_id: null, completed_on: '2026-12-15', xp: 10, created_at: '' }
    const t4 = task({ id: 't4', group_id: 'g' })
    const s = groupToday('g', [t1, t2, t3, t4], [c], 'me', new Set(['t4']), NOW)
    // t2 ist von Freitag liegen geblieben und zählt mit
    expect(s.due).toBe(3)
    expect(s.done).toBe(1)
    expect(s.byOthers.get('lea')).toBe(1)
  })
})
