import { describe, expect, it } from 'vitest'
import { daysForFrequency } from './schedule'

describe('Wie oft pro Woche', () => {
  it('lässt den Vorschlag der Vorlage stehen, wenn die Anzahl passt', () => expect(daysForFrequency(2, [1, 4])).toEqual([1, 4]))
  it('verteilt sonst über die Woche', () => {
    expect(daysForFrequency(1, [2, 5])).toEqual([3])
    expect(daysForFrequency(3, [2, 5])).toEqual([1, 3, 5])
    expect(daysForFrequency(7, [2, 5])).toHaveLength(7)
  })
  it('liefert immer genau so viele verschiedene Tage wie gewünscht', () => {
    for (let n = 1; n <= 7; n++) expect(new Set(daysForFrequency(n, [])).size).toBe(n)
  })
})
