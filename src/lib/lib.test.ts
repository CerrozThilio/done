import { describe, expect, it } from 'vitest'
import { levelFromXP, xpAtLevelStart, xpForNextLevel } from './xp'
import { isDueOn, isoWeekday, startOfWeek, toDateKey } from './schedule'
import { suggestDifficulty } from './effort'

describe('xp', () => {
  it('startet bei Level 1', () => {
    expect(levelFromXP(0)).toMatchObject({ level: 1, xpIntoLevel: 0, xpNeeded: 100 })
  })
  it('steigt bei exakt 100 XP auf Level 2', () => {
    expect(levelFromXP(99).level).toBe(1)
    expect(levelFromXP(100).level).toBe(2)
  })
  it('wächst sanft statt exponentiell', () => {
    expect(xpForNextLevel(10)).toBe(325)
    expect(xpAtLevelStart(20)).toBe(6175)
    expect(levelFromXP(6175).level).toBe(20)
  })
  it('ignoriert negative XP', () => {
    expect(levelFromXP(-50).level).toBe(1)
  })
})

describe('schedule', () => {
  const base = { weekdays: [] as number[], due_date: null, created_at: '2026-01-01' }
  const monday = new Date(2026, 11, 7) // 7.12.2026 ist ein Montag
  it('kennt ISO-Wochentage', () => {
    expect(isoWeekday(monday)).toBe(1)
    expect(isoWeekday(new Date(2026, 11, 13))).toBe(7)
  })
  it('zeigt Wochenaufgaben nur an ihren Tagen', () => {
    const t = { ...base, recurrence: 'weekly' as const, weekdays: [1, 4] }
    expect(isDueOn(t, monday)).toBe(true)
    expect(isDueOn(t, new Date(2026, 11, 8))).toBe(false)
  })
  it('nimmt überfällige Einmal-Aufgaben mit, zukünftige nicht', () => {
    expect(isDueOn({ ...base, recurrence: 'none', due_date: '2026-12-01' }, monday)).toBe(true)
    expect(isDueOn({ ...base, recurrence: 'none', due_date: '2026-12-09' }, monday)).toBe(false)
  })
  it('rechnet Wochenstart ab Montag', () => {
    expect(toDateKey(startOfWeek(new Date(2026, 11, 13)))).toBe('2026-12-07')
  })
})

describe('effort', () => {
  it('schlägt passende Stufen vor', () => {
    expect(suggestDifficulty('Müll rausbringen')?.difficulty).toBe('easy')
    expect(suggestDifficulty('Bad putzen')?.difficulty).toBe('medium')
    expect(suggestDifficulty('Steuererklärung machen')?.difficulty).toBe('hard')
  })
  it('hält sich bei Unbekanntem zurück', () => {
    expect(suggestDifficulty('xyz')).toBeNull()
  })
})

import { bestWindow, closestNext, daypartTotals, rankMilestones, streakWeekDays, type Milestone } from './progress'

describe('progress', () => {
  const hours = (m: Record<number, number>) => Array.from({ length: 24 }, (_, hour) => ({ hour, tasks: m[hour] ?? 0 }))

  it('findet das stärkste Zwei-Stunden-Fenster', () => {
    expect(bestWindow(hours({ 7: 3, 8: 4, 20: 5 }))).toEqual({ from: 7, to: 9, tasks: 7 })
    expect(bestWindow(hours({}))).toBeNull()
  })
  it('ordnet Nachtstunden dem Nachts-Block zu', () => {
    const parts = daypartTotals(hours({ 2: 1, 23: 2, 8: 1 }))
    expect(parts.find((p) => p.key === 'night')?.tasks).toBe(3)
    expect(parts.find((p) => p.key === 'morning')?.tasks).toBe(1)
  })
  it('wählt den nächstgelegenen Meilenstein, Serie nur wenn sie läuft', () => {
    expect(closestNext([
      { kind: 'tasks', threshold: 25, current: 20 },
      { kind: 'streak', threshold: 3, current: 0 },
    ])?.kind).toBe('tasks')
    expect(closestNext(null)).toBeNull()
  })
  it('zeigt Level-Ziele vor Aufgaben-Zielen', () => {
    const m = (kind: Milestone['kind'], threshold: number) => ({ code: kind + threshold, kind, threshold } as Milestone)
    expect(rankMilestones([m('tasks', 50), m('level', 5)])[0].kind).toBe('level')
  })
  it('markiert Serientage und Ruhetage in der Woche', () => {
    // Mittwoch, 9.12.2026; Serie Mo, (Di Ruhetag), Mi
    const days = streakWeekDays(
      { current: 2, longest: 2, active_today: true, last_active: '2026-12-09', rest_days: ['2026-12-08'], rest_available: false },
      new Date('2026-12-09T15:00:00'),
    )
    expect(days.map((d) => (d.active ? 'x' : d.rest ? 'r' : '.')).join('')).toBe('xrx....')
  })
})
