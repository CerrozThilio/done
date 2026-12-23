import { describe, expect, it } from 'vitest'
import { dayItems, upcoming } from './plan'
import { quickParse } from './quickParse'
import { describeRecurrence, isDueOn, missedFrom, snoozeOptions } from './schedule'
import { goalPace, goalProgress, parseAmount } from './goals'
import type { Completion, Goal, Task } from './types'

const task = (p: Partial<Task>): Task => ({
  id: 't', created_by: 'me', group_id: null, category_id: null, assignee_id: null, title: 'x', note: null, difficulty: 'easy',
  recurrence: 'none', weekdays: [], due_date: null, archived_at: null, created_at: '2026-11-01T10:00:00Z', routine_id: null,
  interval_count: null, interval_unit: null, interval_from_done: true, snoozed_until: null, goal_id: null, goal_amount: 1, step_order: null, ...p,
})
const done = (task_id: string, completed_on: string): Completion => ({ id: task_id + completed_on, task_id, user_id: 'me', group_id: null, category_id: null, completed_on, xp: 10, created_at: '' })
const SUN = new Date(2026, 11, 20) // Sonntag
const WED = new Date(2026, 11, 23)

describe('Verpasstes', () => {
  const bad = task({ recurrence: 'weekly', weekdays: [6] })
  it('bleibt nach dem Termin offen, mit Herkunftstag', () => {
    expect(missedFrom(bad, SUN, null)).toBe('2026-12-19')
    expect(missedFrom(bad, WED, '2026-12-12')).toBe('2026-12-19')
  })
  it('ist weg, sobald erledigt oder verschoben', () => {
    expect(missedFrom(bad, WED, '2026-12-19')).toBeNull()
    expect(missedFrom(bad, WED, '2026-12-22')).toBeNull()
    expect(missedFrom({ ...bad, snoozed_until: '2026-12-24' }, WED, null)).toBeNull()
  })
  it('gilt nicht für neue Aufgaben und nicht für Gewohnheiten ab 4 Tagen', () => {
    expect(missedFrom({ ...bad, created_at: '2026-12-20T09:00:00Z' }, SUN, null)).toBeNull()
    expect(missedFrom({ ...bad, weekdays: [1, 2, 3, 4, 5] }, SUN, null)).toBeNull()
  })
})

describe('Tagesliste', () => {
  it('zeigt ein erledigtes Intervall heute weiter an, obwohl der Termin weitergerückt ist', () => {
    const bett = task({ recurrence: 'interval', interval_count: 2, interval_unit: 'week', due_date: '2027-01-06' })
    expect(dayItems([bett], [done('t', '2026-12-23')], new Set(), WED)).toHaveLength(1)
    expect(dayItems([bett], [], new Set(), WED)).toHaveLength(0)
    expect(upcoming([bett], 'me', new Set(), WED).later).toHaveLength(1)
  })
  it('blendet Verschobenes aus und zeigt es unter Demnächst', () => {
    const t = task({ recurrence: 'interval', interval_count: 1, interval_unit: 'month', due_date: '2026-12-20', snoozed_until: '2026-12-24' })
    expect(isDueOn(t, WED)).toBe(false)
    expect(upcoming([t], 'me', new Set(), WED).tomorrow).toHaveLength(1)
  })
})

describe('Verschieben', () => {
  it('einmalig bekommt ein Datum, Wöchentliches nur Tage vor dem nächsten Termin', () => {
    expect(snoozeOptions(task({}), WED).map((o) => o.label)).toEqual(['Morgen', 'Wochenende', 'Nächste Woche'])
    expect(snoozeOptions(task({ recurrence: 'weekly', weekdays: [5] }), WED)).toEqual([
      { label: 'Morgen', patch: { snoozed_until: '2026-12-24' } }, { label: 'Diesmal auslassen', patch: { snoozed_until: '2026-12-25' } }])
    expect(snoozeOptions(task({ recurrence: 'daily' }), WED)).toHaveLength(1)
  })
})

describe('Rhythmus beschreiben', () => {
  it.each([[1, 'month', 'Monatlich'], [2, 'week', 'Alle 2 Wochen'], [12, 'month', 'Jährlich'], [10, 'day', 'Alle 10 Tage']] as const)('%s %s', (n, unit, text) => {
    expect(describeRecurrence({ recurrence: 'interval', weekdays: [], interval_count: n, interval_unit: unit })).toBe(text)
  })
})

describe('Schnell-Erfassen', () => {
  const p = (s: string) => quickParse(s, WED)
  it('erkennt Tage und Rhythmen', () => {
    expect(p('müll rausbringen morgen')).toMatchObject({ title: 'Müll rausbringen', due_date: '2026-12-24', recurrence: 'none' })
    expect(p('Oma anrufen am Freitag')).toMatchObject({ title: 'Oma anrufen', due_date: '2026-12-25' })
    expect(p('Bericht bis Mittwoch')).toMatchObject({ due_date: '2026-12-30' })
    expect(p('Bettwäsche wechseln alle zwei Wochen')).toMatchObject({ title: 'Bettwäsche wechseln', interval_count: 2, interval_unit: 'week' })
    expect(p('Jeden Dienstag und Freitag Training')).toMatchObject({ title: 'Training', weekdays: [2, 5] })
    expect(p('Steuer am 31.7.')).toMatchObject({ title: 'Steuer', due_date: '2027-07-31' })
    expect(p('Rechnung übermorgen zahlen')).toMatchObject({ title: 'Rechnung zahlen', due_date: '2026-12-25' })
  })
  it('lässt normale Titel in Ruhe', () => {
    for (const t of ['Bad putzen', 'Morgenroutine', 'Guten Morgen sagen', 'Am Morgen lüften', 'Version 2.31.5 testen', 'morgen', 'Termin am 31.2.']) expect(p(t)).toBeNull()
  })
})

describe('Ziele', () => {
  const goal = (g: Partial<Goal>): Goal => ({ id: 'g', created_by: 'me', group_id: null, category_id: null, title: '', kind: 'sum', by_steps: false, unit: 'km', start_value: 0, target_value: 100, due_date: null, achieved_at: null, created_at: '2026-12-01T00:00:00Z', current: 0, best: null, by_user: [], entries: [], ...g })
  it('rechnet Fortschritt auch nach unten', () => {
    expect(goalProgress(goal({ current: 25 }))).toBe(0.25)
    expect(goalProgress(goal({ kind: 'level', start_value: 30, target_value: 25, current: 27 }))).toBeCloseTo(0.6)
    expect(goalProgress(goal({ kind: 'level', start_value: 30, target_value: 25, current: 32 }))).toBe(0)
  })
  it('nennt den Rest pro Woche nur mit Termin', () => {
    expect(goalPace(goal({ current: 60 }), WED)).toBeNull()
    expect(goalPace(goal({ current: 60, due_date: '2027-01-20' }), WED)).toBe(10)
    expect(goalPace(goal({ current: 60, due_date: '2026-12-01' }), WED)).toBeNull()
  })
  it('liest deutsche Zahlen', () => {
    expect(parseAmount('5,5')).toBe(5.5)
    expect(parseAmount('1.500')).toBe(1500)
    expect(parseAmount('1.5')).toBe(1.5)
    expect(parseAmount('abc')).toBeNull()
    expect(parseAmount('')).toBeNull()
  })
})
