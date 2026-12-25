import { describe, expect, it } from 'vitest'
import { groupDays, levelDates, monthWeeks, shiftMonth, streakChains } from './history'

describe('Serien im Kalender', () => {
  it('überbrückt einen freien Tag', () => {
    const { chain, rest } = streakChains(['2026-12-01', '2026-12-02', '2026-12-04'], '2026-12-04')
    expect([...rest]).toEqual(['2026-12-03'])
    expect(new Set(chain.values()).size).toBe(1)
  })
  it('überbrückt nur einen freien Tag je 7 Tage', () => {
    const { chain, rest } = streakChains(['2026-12-01', '2026-12-03', '2026-12-05'], '2026-12-05')
    expect([...rest]).toEqual(['2026-12-02'])
    expect(chain.get('2026-12-05')).not.toBe(chain.get('2026-12-03'))
    expect(chain.has('2026-12-04')).toBe(false)
  })
  it('zwei freie Tage trennen Serien', () => {
    const { chain, rest } = streakChains(['2026-12-01', '2026-12-04'], '2026-12-04')
    expect(rest.size).toBe(0)
    expect(chain.get('2026-12-01')).not.toBe(chain.get('2026-12-04'))
  })
  it('gestern frei gilt als Ruhetag, solange heute offen ist', () => {
    expect([...streakChains(['2026-12-08'], '2026-12-10').rest]).toEqual(['2026-12-09'])
    expect(streakChains(['2026-12-08'], '2026-12-11').rest.size).toBe(0)
  })
  it('rechnet über die Zeitumstellung', () => {
    expect(new Set(streakChains(['2026-03-28', '2026-03-29', '2026-03-30'], '2026-03-30').chain.values()).size).toBe(1)
  })
})

describe('Kalenderblatt', () => {
  it('beginnt am Montag und enthält jeden Tag genau einmal', () => {
    const weeks = monthWeeks('2026-12')
    expect(weeks[0]).toEqual([null, '2026-12-01', '2026-12-02', '2026-12-03', '2026-12-04', '2026-12-05', '2026-12-06'])
    expect(weeks.flat().filter(Boolean)).toHaveLength(31)
    expect(weeks).toHaveLength(5)
  })
  it('blättert über den Jahreswechsel', () => {
    expect(shiftMonth('2027-01', -1)).toBe('2026-12')
    expect(shiftMonth('2026-12', 1)).toBe('2027-01')
  })
})

it('findet den Tag jedes Levels', () => {
  const days = groupDays([{ completed_on: '2026-12-01', xp: 50 }, { completed_on: '2026-12-01', xp: 50 }, { completed_on: '2026-12-05', xp: 300 }])
  expect(days).toEqual([{ day: '2026-12-01', xp: 100, count: 2 }, { day: '2026-12-05', xp: 300, count: 1 }])
  expect(levelDates(days)).toEqual([{ level: 4, day: '2026-12-05' }, { level: 3, day: '2026-12-05' }, { level: 2, day: '2026-12-01' }])
})
