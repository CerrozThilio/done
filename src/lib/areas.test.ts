import { describe, expect, it } from 'vitest'
import { feelingFromScore, groupAreas, isNearLevelUp, isoWeekKey, levelName, nextStep, quietArea, scoreFromFeeling, type AreaContent, type AreaState } from './areas'
import type { Category, Completion } from './types'

const content: AreaContent[] = [1, 2, 3, 4, 5].map((level) => ({
  area: 'Sport', level, description: `L${level}`, criteria: level === 1 ? [] : ['a', 'b'],
}))
const base: AreaState = {
  category_id: 'c1', area: 'Sport', level: 2, provisional: false, level_since: '2026-12-01',
  weekly_target: 3, week_count: 1, full_weeks: 12, weeks_for_next: 13, checks: [],
}

describe('Stufen pro Bereich', () => {
  it('hat fünf einheitliche Stufen-Namen', () => {
    expect(levelName(1)).toBe('Startpunkt')
    expect(levelName(5)).toBe('Meisterhaft')
    expect(levelName(9)).toBe('Meisterhaft')
  })

  it('zeigt das alte Gefühl 1 … 10 auf der Skala 1 … 5 und speichert Gesichter verlustfrei', () => {
    expect([1, 2, 3, 4, 5, 6, 7, 8, 9, 10].map(feelingFromScore)).toEqual([1, 1, 2, 2, 3, 3, 4, 4, 5, 5])
    for (const f of [1, 2, 3, 4, 5]) expect(feelingFromScore(scoreFromFeeling(f))).toBe(f)
  })

  it('braucht für den Aufstieg Wochen in Folge und alle Häkchen', () => {
    expect(nextStep(base, content)).toEqual({ weeksLeft: 1, weeksNeeded: 13, openCriteria: 2, totalCriteria: 2 })
    expect(isNearLevelUp(base, content)).toBe(false)
    const checked = { ...base, checks: [{ level: 3, idx: 1 }, { level: 3, idx: 2 }] }
    expect(isNearLevelUp(checked, content)).toBe(true)
    expect(isNearLevelUp({ ...checked, full_weeks: 5 }, content)).toBe(false)
  })

  it('schlägt kein Wochenziel vor: ohne eigenes Ziel gibt es keinen nächsten Schritt', () => {
    expect(nextStep({ ...base, weekly_target: null }, content)).toBeNull()
  })

  it('bestätigt vorläufige Einstufungen nach 4 Wochen', () => {
    expect(nextStep({ ...base, provisional: true, full_weeks: 1 }, content)?.weeksLeft).toBe(3)
    expect(isNearLevelUp({ ...base, provisional: true, full_weeks: 3 }, content)).toBe(false)
  })

  it('kennt ISO-Wochen über den Jahreswechsel', () => {
    expect(isoWeekKey(new Date(2026, 11, 15))).toBe('2026-W51')
    expect(isoWeekKey(new Date(2027, 0, 1))).toBe('2026-W53')
    expect(isoWeekKey(new Date(2027, 0, 4))).toBe('2027-W01')
  })

  it('lädt nur ein, wenn sonst etwas passiert ist, und nur in Standardbereichen', () => {
    const cats = [{ id: 'a', name: 'Sport' }, { id: 'b', name: 'Freunde & Familie' }, { id: 'c', name: 'Eigenes' }] as Category[]
    const done = (category_id: string, completed_on: string) => ({ user_id: 'u', category_id, completed_on }) as Completion
    const today = new Date(2026, 11, 15)
    const early = done('a', '2026-12-01')
    expect(quietArea(cats, [], 'u', [], today)).toBeUndefined()
    expect(quietArea(cats, [early], 'u', [], today)?.id).toBe('b')
    expect(quietArea(cats, [early, done('b', '2026-11-01')], 'u', [], today)?.id).toBe('b')
    expect(quietArea(cats, [early, done('b', '2026-12-01')], 'u', [], today)).toBeUndefined()
  })

  it('nennt in den ersten zwei Wochen keinen Bereich ruhig', () => {
    const done = (completed_on: string) => ({ user_id: 'u', category_id: 'a', completed_on }) as Completion
    const cats = [{ id: 'a', name: 'Sport' }, { id: 'b', name: 'Finanzen' }] as Category[]
    const today = new Date(2026, 11, 15)
    expect(quietArea(cats, [done('2026-12-15')], 'u', [], today)).toBeUndefined()
    expect(quietArea(cats, [done('2026-12-03')], 'u', [], today)).toBeUndefined()
    expect(quietArea(cats, [done('2026-12-02')], 'u', [], today)?.id).toBe('b')
  })

  it('weist mit Fokus nur auf Fokus-Bereiche hin', () => {
    const cats = [{ id: 'a', name: 'Sport' }, { id: 'b', name: 'Finanzen' }, { id: 'c', name: 'Gesundheit' }] as Category[]
    const comps = [{ user_id: 'u', category_id: 'b', completed_on: '2026-12-01' }] as Completion[]
    const today = new Date(2026, 11, 15)
    expect(quietArea(cats, comps, 'u', [], today)?.id).toBe('a')
    expect(quietArea(cats, comps, 'u', [cats[2]], today)?.id).toBe('c')
    expect(quietArea(cats, comps, 'u', [cats[1]], today)).toBeUndefined()
  })
})

describe('Bereiche in Fortschritt', () => {
  const cat = (id: string, weekly_target: number | null = null) => ({ id, name: id, weekly_target }) as Category
  const cats = [cat('a'), cat('b', 3), cat('c'), cat('d', 2), cat('e')]
  const xp = new Map([['c', 50], ['d', 80], ['b', 20]])

  it('stellt Bereiche mit Wochenziel voran und sortiert nach Aktivität, sonst nach eigener Reihenfolge', () => {
    const levels = [{ ...base, category_id: 'b', week_count: 1 }, { ...base, category_id: 'd', weekly_target: 2, week_count: 4 }]
    const { goals, others } = groupAreas(cats, levels, xp)
    expect(goals.map((g) => [g.cat.id, g.count, g.target])).toEqual([['d', 4, 2], ['b', 1, 3]])
    expect(others.map((c) => c.id)).toEqual(['c', 'a', 'e'])
  })

  it('gruppiert schon richtig, während die Stufen noch laden', () => {
    expect(groupAreas(cats, [], xp).goals.map((g) => g.cat.id)).toEqual(['d', 'b'])
  })

  it('nimmt ein gerade gelöschtes Wochenziel ernst', () => {
    expect(groupAreas([cat('b', 3)], [{ ...base, category_id: 'b', weekly_target: null }], xp).goals).toEqual([])
  })
})
