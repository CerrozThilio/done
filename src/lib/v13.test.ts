import { describe, expect, it } from 'vitest'
import { applyPlan, canChangeDay, clampHour, defaultMinutes, dueDateFor, formatDuration, formatTime, layoutLanes, parseTime, planDay, slotOn, snapLength, snapStart, swipeStep } from './dayplan'
import { quickParse } from './quickParse'
import type { Task, TaskSlot } from './types'

const task = (id: string, p: Partial<Task> = {}): Task => ({
  id, created_by: 'me', group_id: null, category_id: null, assignee_id: null, title: id, note: null, difficulty: 'easy',
  recurrence: 'none', weekdays: [], due_date: null, archived_at: null, created_at: '2026-11-01T10:00:00Z', routine_id: null,
  interval_count: null, interval_unit: null, interval_from_done: true, snoozed_until: null, goal_id: null, goal_amount: 1, step_order: null, ...p,
})
const slot = (task_id: string, day: string | null, start_min: number | null, minutes = 30): TaskSlot => ({ task_id, day, start_min, minutes })
const TODAY = '2026-12-23' // Mittwoch
const plan = (tasks: Task[], slots: TaskSlot[], key: string) => {
  const p = planDay(tasks, [], new Set(), slots, key, TODAY, 'me')
  return { timed: p.timed.map((x) => `${x.task.id}@${formatTime(x.slot.start_min)}`), untimed: p.untimed.map((x) => x.task.id) }
}

describe('Uhrzeiten', () => {
  it('formatiert, liest und rastet ein', () => {
    expect(formatTime(425)).toBe('07:05')
    expect(parseTime('14:30')).toBe(870)
    expect(parseTime('24:00')).toBeNull()
    expect(snapStart(608)).toBe(615)
    expect(snapStart(-20)).toBe(0)
    expect(snapStart(1500)).toBe(1425)
    expect([30, 60, 90].map(formatDuration)).toEqual(['30 Min', '1 Std', '1 Std 30'])
    expect(defaultMinutes(task('a', { difficulty: 'hard' }))).toBe(60)
  })
  it('ein einzelner Tag geht vor „jedes Mal“', () => {
    const t = task('lesen', { recurrence: 'daily' })
    const s = [slot('lesen', null, 420), slot('lesen', '2026-12-24', 540), slot('lesen', '2026-12-25', null)]
    expect(slotOn(s, t, TODAY)?.start_min).toBe(420)
    expect(slotOn(s, t, '2026-12-24')?.start_min).toBe(540)
    expect(slotOn(s, t, '2026-12-25')).toBeNull()
  })
})

describe('Tag im Kalender', () => {
  it('trennt Geplantes und Offenes, sortiert nach Uhrzeit', () => {
    expect(plan([task('a'), task('b'), task('c')], [slot('a', TODAY, 900), slot('b', TODAY, 600)], TODAY)).toEqual({ timed: ['b@10:00', 'a@15:00'], untimed: ['c'] })
  })
  it('was gestern nicht geklappt hat, liegt heute wieder ohne Uhrzeit da', () => {
    expect(plan([task('a')], [slot('a', '2026-12-22', 900)], TODAY)).toEqual({ timed: [], untimed: ['a'] })
  })
  it('zeigt an anderen Tagen nur, was dorthin gehört', () => {
    const tasks = [
      task('undatiert'), task('ueberfaellig', { due_date: '2026-12-20' }), task('freitag', { due_date: '2026-12-25' }),
      task('fr-sport', { recurrence: 'weekly', weekdays: [5] }), task('mi-sport', { recurrence: 'weekly', weekdays: [3] }), task('fremd', { created_by: 'du' }),
    ]
    expect(plan(tasks, [], '2026-12-25').untimed).toEqual(['undatiert', 'freitag', 'fr-sport'])
    expect(plan(tasks, [slot('undatiert', '2026-12-24', 600)], '2026-12-25').untimed).toEqual(['freitag', 'fr-sport'])
    expect(plan([task('v', { recurrence: 'weekly', weekdays: [5], snoozed_until: '2026-12-26' })], [], '2026-12-25').untimed).toEqual([])
    expect(plan([task('v', { recurrence: 'weekly', weekdays: [5], snoozed_until: '2026-12-26' })], [], '2027-01-01').untimed).toEqual(['v'])
  })
  it('legt Gleichzeitiges nebeneinander und nur das', () => {
    const l = layoutLanes([{ id: 'a', start: 600, end: 660 }, { id: 'b', start: 630, end: 690 }, { id: 'c', start: 660, end: 675 }, { id: 'd', start: 690, end: 720 }])
    expect(l.get('a')).toEqual({ lane: 0, lanes: 2 })
    expect(l.get('b')).toEqual({ lane: 1, lanes: 2 })
    expect(l.get('c')).toEqual({ lane: 0, lanes: 2 })
    expect(l.get('d')).toEqual({ lane: 0, lanes: 1 })
  })
})

describe('Verschieben', () => {
  const daily = task('d', { recurrence: 'daily' })
  it('rechnet wie plan_task() in der Datenbank', () => {
    const always = applyPlan([], daily, { day: TODAY, start: 420, minutes: 30, always: true })
    expect(always).toEqual([slot('d', null, 420)])
    const once = applyPlan(always, daily, { day: TODAY, start: 480, minutes: 30, always: false })
    expect(once).toEqual([slot('d', null, 420), slot('d', TODAY, 480)])
    expect(applyPlan(once, daily, { day: TODAY, start: null, minutes: 30, always: false })).toEqual([slot('d', null, 420), slot('d', TODAY, null)])
    expect(applyPlan([slot('d', TODAY, 480)], daily, { day: TODAY, start: null, minutes: 30, always: false })).toEqual([])
    expect(applyPlan([slot('x', TODAY, 480)], task('x'), { day: '2026-12-24', start: 60, minutes: 15, always: false })).toEqual([slot('x', '2026-12-24', 60, 15)])
  })
  it('setzt ein Datum nur, wenn es nötig ist', () => {
    expect(dueDateFor(task('a'), TODAY, TODAY)).toBeUndefined()
    expect(dueDateFor(task('a'), '2026-12-25', TODAY)).toBe('2026-12-25')
    expect(dueDateFor(task('a', { group_id: 'g' }), '2026-12-25', TODAY)).toBeUndefined()
    expect(dueDateFor(task('a', { due_date: '2026-12-20' }), TODAY, TODAY)).toBeUndefined()
    expect(dueDateFor(task('a', { due_date: '2026-12-25' }), TODAY, TODAY)).toBe(TODAY)
    expect(dueDateFor(daily, '2026-12-25', TODAY)).toBeUndefined()
  })
  it('Wiederkehrendes wechselt den Tag nicht', () => {
    expect(canChangeDay(daily, null)).toBe(false)
    expect(canChangeDay(task('a'), null)).toBe(true)
    expect(canChangeDay(task('a', { group_id: 'g' }), null)).toBe(false)
  })
})

describe('Uhrzeit im Titel', () => {
  const now = new Date(2026, 11, 23)
  it.each([
    ['Zahnarzt morgen um 14 Uhr', 'Zahnarzt', 840, '2026-12-24'],
    ['Zahnarzt am 5.1. 9:30', 'Zahnarzt', 570, '2027-01-05'],
    ['14.30 Uhr Paket abholen', 'Paket abholen', 870, undefined],
    ['Mama anrufen um 18', 'Mama anrufen', 1080, undefined],
  ])('%s', (input, title, time, due) => {
    expect(quickParse(input, now)).toMatchObject({ title, time })
    expect(quickParse(input, now)?.due_date).toBe(due)
  })
  it('verbindet Rhythmus und Uhrzeit', () => {
    expect(quickParse('Yoga jeden Montag um 7:15', now)).toMatchObject({ title: 'Yoga', recurrence: 'weekly', weekdays: [1], time: 435 })
  })
  it('hält Zahlen nicht für Uhrzeiten', () => {
    for (const t of ['3 Bücher aussortieren', 'Abo um 10 Euro kündigen', 'Um 25 Uhr', 'Rezept für 4 Personen']) expect(quickParse(t, now)).toBeNull()
    expect(quickParse('Steuer am 3.12.', now)?.time).toBeUndefined()
  })
})

describe('Dauer an der Unterkante ziehen', () => {
  it('rastet das Ende auf 15 Minuten ein, auch bei krummem Beginn', () => {
    expect(snapLength(600, 668)).toBe(75)
    expect(snapLength(607, 652)).toBe(38)
  })
  it('bleibt mindestens 15 Minuten lang und endet spätestens um Mitternacht', () => {
    expect(snapLength(600, 500)).toBe(15)
    expect(snapLength(1380, 1600)).toBe(60)
  })
})

describe('Tag wechseln durch Wischen', () => {
  it('nimmt ein Viertel der Breite oder einen kurzen Schwung, links ist der nächste Tag', () => {
    expect(swipeStep(-120, 900, 390)).toBe(1)
    expect(swipeStep(120, 900, 390)).toBe(-1)
    expect(swipeStep(-50, 90, 390)).toBe(1)
  })
  it('lässt kleine und zögerliche Bewegungen liegen', () => {
    expect(swipeStep(-60, 900, 390)).toBeNull()
    expect(swipeStep(20, 20, 390)).toBeNull()
  })
})

describe('Kalender zoomen', () => {
  it('bleibt zwischen Tagesüberblick und Viertelstunden', () => {
    expect(clampHour(100, 18)).toBe(100)
    expect(clampHour(5, 18)).toBe(28)
    expect(clampHour(999, 18)).toBe(240)
  })
  it('lässt spät am Abend genug Platz für zwei Finger, ohne die Normalgröße zu überschreiten', () => {
    expect(clampHour(28, 4)).toBe(66)
    expect(clampHour(28, 2)).toBe(88)
  })
})
