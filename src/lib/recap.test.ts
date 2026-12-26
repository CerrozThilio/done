import { describe, expect, it } from 'vitest'
import { areaClusters, blob, columns, heap, kindShape, type Box } from './dots'
import { buildOutlook, buildRecap, findChances, joinNames, weekKind, type RecapInput, type WeekKind } from './recap'
import type { Category, Completion, Goal, Task } from './types'

const WEEK = '2026-12-21'
const cat = (id: string, p: Partial<Category> = {}): Category => ({ id, user_id: 'u', name: id, icon: '', color: '#111111', show_in_radar: true, sort_order: 0, archived_at: null, weekly_target: null, ...p })
let nr = 0
const done = (task_id: string, day: number, p: Partial<Completion> = {}): Completion => ({
  id: `k${nr++}`, task_id, user_id: 'u', group_id: null, category_id: 'Sport', completed_on: `2026-12-${day}`, xp: 10, created_at: `2026-12-${day}T10:00:00Z`, ...p })
const task = (id: string, p: Partial<Task> = {}): Task => ({
  id, created_by: 'u', group_id: null, category_id: 'Sport', assignee_id: null, title: id, note: null, difficulty: 'easy', recurrence: 'none', weekdays: [], due_date: null,
  archived_at: null, created_at: '2026-12-01T09:00:00Z', routine_id: null, interval_count: null, interval_unit: null, interval_from_done: true, snoozed_until: null, goal_id: null, goal_amount: 1, step_order: null, ...p })
const recap = (completions: Completion[], p: Partial<RecapInput> = {}) => buildRecap({
  week: WEEK, uid: 'u', completions, categories: [cat('Sport'), cat('Finanzen')], groups: [], members: [],
  titles: new Map(completions.map((c) => [c.task_id, { id: c.task_id, title: c.task_id, difficulty: c.task_id.startsWith('schwer') ? 'hard' as const : 'easy' as const }])), ...p })

describe('Wochenrückblick', () => {
  it('zählt nur meine Sachen dieser Woche', () => {
    const r = recap([done('a', 21), done('a', 22), done('b', 22), done('b', 20), done('c', 23, { user_id: 'x', group_id: 'g' })])
    expect(r.count).toBe(3)
    expect(r.perDay).toEqual([1, 2, 0, 0, 0, 0, 0])
    expect(r.bestDay).toEqual({ index: 1, count: 2 })
    expect(r.top).toEqual([{ id: 'a', title: 'a', count: 2 }])
    expect(r.dots).toHaveLength(3)
  })
  it('erwähnt mehr als in der Vorwoche, aber nie weniger', () => {
    expect(recap([done('a', 15), done('a', 21), done('b', 21)]).more).toBe(1)
    expect(recap([done('a', 15), done('b', 15), done('a', 21)]).more).toBeNull()
    expect(recap([done('a', 21)]).more).toBeNull()
  })
  it('nennt bei Gleichstand keinen besten Tag', () => {
    expect(recap([done('a', 21), done('b', 21), done('a', 22), done('b', 22)]).bestDay).toBeNull()
  })
  it('zeigt Gemeinsames nur, wenn alle etwas beigetragen haben', () => {
    const p = { groups: [{ id: 'g', name: 'WG', kind: 'household' as const, invite_code: '', created_by: 'u' }], members: [{ group_id: 'g', user_id: 'x', role: 'member' as const, category_id: null, league: false, profiles: { id: 'x', display_name: 'Lea' } }] }
    const theirs = done('c', 23, { user_id: 'x', group_id: 'g' })
    expect(recap([theirs], p).together).toBeNull()
    const r = recap([theirs, done('d', 23, { group_id: 'g' })], p)
    expect(r.together).toMatchObject({ name: 'WG', who: ['Lea'], count: 2, mine: 1 })
    expect(r.dots.filter((d) => !d.mine)).toHaveLength(1)
  })
  it('bleibt bei einer leeren Woche ruhig', () => {
    expect(recap([])).toMatchObject({ count: 0, bestDay: null, more: null, kind: null, areas: [], dots: [] })
  })
})

describe('Bild der Woche', () => {
  const f = { count: 20, max: 4, day: 3, activeDays: 5, hard: 0, shared: 0, areas: [{ id: 'a', name: 'Sport', color: '', count: 8 }] }
  it.each<[WeekKind, Partial<typeof f>]>([
    ['spaziergang', {}], ['uhrwerk', { activeDays: 7 }], ['feuerwerk', { max: 12 }], ['berg', { hard: 8 }], ['lagerfeuer', { shared: 12 }],
    ['fundament', { areas: [{ id: 'a', name: 'Sport', color: '', count: 16 }] }],
  ])('%s', (id, p) => expect(weekKind({ ...f, ...p })?.id).toBe(id))
  it('braucht mindestens fünf Sachen', () => expect(weekKind({ ...f, count: 4 })).toBeNull())
})

describe('Ausblick', () => {
  const base = { week: WEEK, uid: 'u', today: '2026-12-27', completions: [], slots: [], categories: [cat('Sport')], doneOneOff: new Set<string>() }
  const tasks = [
    task('täglich', { recurrence: 'daily' }), task('laufen', { recurrence: 'weekly', weekdays: [1, 3] }),
    task('zahnarzt', { due_date: '2026-12-29' }), task('keller'), task('später', { due_date: '2027-01-20' }), task('fremd', { group_id: 'g', assignee_id: 'x', due_date: '2026-12-29' }),
  ]
  it('zählt, was an welchem Tag ansteht, ohne Undatiertes', () => {
    const o = buildOutlook({ ...base, tasks, slots: [{ task_id: 'zahnarzt', day: '2026-12-29', start_min: 840, minutes: 30 }] })
    expect(o.week).toBe('2026-12-28')
    expect(o.perDay).toEqual([2, 2, 2, 1, 1, 1, 1])
    expect(o.highlights.map((h) => [h.title, h.day, h.time])).toEqual([['laufen', 0, null], ['zahnarzt', 1, '14:00']])
    expect(o).toMatchObject({ daily: 1, more: 0, openDay: 5 })
  })
  it('beginnt in der laufenden Woche erst heute', () => {
    expect(buildOutlook({ ...base, today: '2026-12-30', tasks }).perDay).toEqual([0, 0, 3, 1, 1, 1, 1])
  })
  it('nennt keinen offenen Tag, wenn gar nichts geplant ist', () => {
    expect(buildOutlook({ ...base, tasks: [tasks[0]] }).openDay).toBeNull()
  })
  it('lädt ein: eigenes Wochenziel zuerst, höchstens drei', () => {
    const categories = [cat('Sport', { weekly_target: 3 }), cat('Finanzen')]
    const r = recap([done('a', 21), done('b', 22)], { categories })
    const o = buildOutlook({ ...base, tasks, categories })
    const goal = { id: 'z', title: 'Umzug', by_steps: true, achieved_at: null, due_date: null, category_id: null } as Goal
    const steps = [task('kartons', { goal_id: 'z', step_order: 1 }), task('packen', { goal_id: 'z', step_order: 2 })]
    const opts = { uid: 'u', doneOneOff: new Set<string>(), categories, libraryAreas: new Set(['Sport', 'Finanzen']), running: false }
    const c = findChances(r, o, { ...opts, tasks: [...tasks, ...steps], goals: [goal] })
    expect(c.map((x) => x.title)).toEqual(['Sport: 2 von 3', 'kartons', 'Finanzen war eher ruhig'])
    expect(findChances(r, o, { ...opts, tasks, goals: [], libraryAreas: new Set() }).map((x) => x.key)).toEqual(['target', 'undated', 'open'])
  })
  it('kürzt Namen', () => {
    expect(joinNames(['Lea', 'Tom'])).toBe('Lea und Tom')
    expect(joinNames(['Lea', 'Tom', 'Mia'])).toBe('Lea und 2 weitere')
  })
})

describe('Punkte', () => {
  const box: Box = { x: 24, y: 300, w: 342, h: 360 }
  const kinds: WeekKind[] = ['uhrwerk', 'feuerwerk', 'berg', 'lagerfeuer', 'mosaik', 'fundament', 'spaziergang']
  const sizes = [1, 2, 5, 13, 34, 90, 150]
  const dot = (i: number) => ({ id: String(i), task: '', day: i % 7, area: i % 3 ? 'a' : 'b', color: '', hard: false, mine: true, group: null })
  const inside = (spots: { x: number; y: number; s: number }[]) => spots.every((p) =>
    p.s > 0 && p.x - p.s / 2 >= box.x - 1 && p.x + p.s / 2 <= box.x + box.w + 1 && p.y - p.s / 2 >= box.y - 1 && p.y + p.s / 2 <= box.y + box.h + 1)
  it.each(sizes)('%i Punkte haben in jeder Szene Platz', (n) => {
    const dots = Array.from({ length: n }, (_, i) => dot(i))
    const scenes = { heap: heap(n, box), blob: blob(n, box), columns: columns(dots.map((d) => d.day), box), ...(n > 1 && { areas: areaClusters(dots, ['a', 'b'], box) }), ...Object.fromEntries(kinds.map((k) => [k, kindShape(k, n, box)])) }
    for (const [name, spots] of Object.entries(scenes)) {
      expect(spots, name).toHaveLength(n)
      expect(inside(spots), name).toBe(true)
    }
  })
})
