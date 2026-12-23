import { describe, expect, it } from 'vitest'
import { dayItems, upcoming } from './plan'
import { estimateMinutes, formatMinutes, isPlan, routinesForGoal, searchTemplates } from './library'
import type { Completion, RoutineTemplate, Task } from './types'

const step = (n: number, p: Partial<Task> = {}): Task => ({
  id: `s${n}`, created_by: 'me', group_id: null, category_id: null, assignee_id: null, title: `Schritt ${n}`, note: null, difficulty: 'easy',
  recurrence: 'none', weekdays: [], due_date: null, archived_at: null, created_at: '2026-11-01T10:00:00Z', routine_id: null,
  interval_count: null, interval_unit: null, interval_from_done: true, snoozed_until: null, goal_id: 'g', goal_amount: 1, step_order: n, ...p,
})
const done = (task_id: string, completed_on: string): Completion => ({ id: task_id, task_id, user_id: 'me', group_id: null, category_id: null, completed_on, xp: 10, created_at: '' })
const WED = new Date(2026, 11, 23)
const ids = (tasks: Task[], c: Completion[], one: string[]) => dayItems(tasks, c, new Set(one), WED).map((x) => x.task.id)

describe('Ziele in Schritten', () => {
  const three = [step(1), step(2), step(3)]
  it('zeigt auf Heute nur den nächsten Schritt', () => {
    expect(ids(three, [], [])).toEqual(['s1'])
    expect(ids(three, [done('s1', '2026-12-22')], ['s1'])).toEqual(['s2'])
  })
  it('schiebt nach dem Abhaken nicht am selben Tag nach', () => {
    expect(ids(three, [done('s1', '2026-12-23')], ['s1'])).toEqual(['s1'])
  })
  it('kommt mit übersprungener Reihenfolge und altem Verlauf klar', () => {
    expect(ids(three, [], ['s1', 's3'])).toEqual(['s2'])
  })
  it('lässt ein eigenes Datum vorgehen', () => {
    const t = [step(1), step(2, { due_date: '2026-12-23' }), step(3, { due_date: '2026-12-24' })]
    expect(ids(t, [], [])).toEqual(['s1', 's2'])
    expect(upcoming(t, 'me', new Set(), WED).tomorrow.map((x) => x.id)).toEqual(['s3'])
    expect(upcoming(three, 'me', new Set(), WED).undated.map((x) => x.id)).toEqual(['s1'])
  })
})

describe('Entdecken', () => {
  const tpl = (slug: string, title: string, goal: string, area: string, steps: string[] = [], kind: 'routine' | 'pack' = 'routine') => ({
    id: slug, slug, kind, title, goal, description: '', icon: 'sun', suggested_category: area, recurrence: 'daily', weekdays: [], difficulty: 'easy', duration_min: 5,
    routine_template_items: steps.map((s, i) => ({ id: slug + i, title: s, instruction: null, duration_sec: null, difficulty: 'easy', recurrence: 'none', weekdays: [], sort_order: i })),
  }) as unknown as RoutineTemplate
  const lib = [
    tpl('abend', 'Abends runterfahren', 'Besser schlafen', 'Gesundheit'),
    tpl('lauf', 'Lauf-Ritual', 'Ausdauer', 'Sport'),
    tpl('kraft', 'Kraft-Zirkel', 'Kraft aufbauen', 'Sport'),
    tpl('umzug', 'Umzug ohne Chaos', 'Neuer Abschnitt', 'Zuhause', ['Kartons besorgen'], 'pack'),
  ]
  const slugs = (l: RoutineTemplate[]) => l.map((t) => t.slug)
  it('findet über den Wunsch statt über den genauen Titel', () => {
    expect(slugs(searchTemplates(lib, 'ich will besser schlafen'))).toEqual(['abend'])
    expect(slugs(searchTemplates(lib, 'laufen'))).toEqual(['lauf'])
    expect(slugs(searchTemplates(lib, 'Kartons'))).toEqual(['umzug'])
    expect(searchTemplates(lib, 'quantenphysik')).toEqual([])
  })
  it('schlägt zu einem Ziel erst Passendes, dann den Bereich vor', () => {
    expect(slugs(routinesForGoal(lib, '500 km laufen', 'Sport'))).toEqual(['lauf', 'kraft'])
    expect(slugs(routinesForGoal(lib, 'Von null auf 5 Kilometer', 'Sport', ['Zweimal 15 Minuten laufen']))).toEqual(['lauf', 'kraft'])
    expect(routinesForGoal(lib, 'Irgendwas', null)).toEqual([])
  })
  it('erkennt Zielpläne und nennt ehrliche Zeiten', () => {
    expect(isPlan(lib[3])).toBe(true)
    expect(isPlan(lib[0])).toBe(false)
    expect(estimateMinutes([{ duration_sec: null, estimate_sec: 1500 }, { duration_sec: 300 }])).toBe(30)
    expect([formatMinutes(8), formatMinutes(23), formatMinutes(156)]).toEqual(['8 Min', '25 Min', '2,5 Std'])
  })
})
