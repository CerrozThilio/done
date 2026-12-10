import { describe, expect, it } from 'vitest'
import { startersFor, suggestFocus, timeSlots } from './starters'
import { formatDueDate } from './schedule'
import { urlBase64ToUint8Array } from './push'

describe('Onboarding-Vorschläge', () => {
  it('schlägt die Bereiche mit der niedrigsten Zufriedenheit vor, bei Gleichstand in Reihenfolge', () => {
    expect(suggestFocus([{ id: 'a', score: 5 }, { id: 'b', score: 2 }, { id: 'c', score: 5 }, { id: 'd', score: 2 }])).toEqual(['b', 'd'])
    expect(suggestFocus([{ id: 'a', score: 7 }], 2)).toEqual(['a'])
  })

  it('hat für jeden Standardbereich einen kleinen ersten Schritt', () => {
    for (const name of ['Gesundheit', 'Sport', 'Arbeit', 'Finanzen', 'Partner', 'Freunde & Familie', 'Hobbys', 'Self-Care', 'Zuhause']) {
      const s = startersFor(name)
      expect(s.length).toBeGreaterThanOrEqual(3)
      expect(s[0].difficulty).toBe('easy')
      for (const x of s) if (x.recurrence === 'weekly') expect(x.weekdays?.length).toBeGreaterThan(0)
    }
  })

  it('hat auch für eigene Bereiche Vorschläge', () => {
    expect(startersFor('Lernen')[0].title).toContain('Lernen')
  })
})

describe('Erinnerungszeiten', () => {
  it('liefert halbstündliche Slots im 24-Stunden-Format', () => {
    expect(timeSlots(7, 9)).toEqual(['07:00', '07:30', '08:00', '08:30', '09:00'])
  })
})

describe('Datum auf Deutsch', () => {
  const now = new Date(2026, 11, 10, 12) // Do., 10. Dez. 2026
  it('nennt heute und morgen beim Namen', () => {
    expect(formatDueDate('2026-12-10', now)).toBe('Heute')
    expect(formatDueDate('2026-12-11', now)).toBe('Morgen')
  })
  it('formatiert andere Tage deutsch, ohne mm/dd/yyyy', () => {
    expect(formatDueDate('2026-12-12', now)).toBe('Sa., 12. Dez.')
    expect(formatDueDate('2027-01-04', now)).toMatch(/4\. Jan\. 2027/)
  })
})

describe('VAPID-Schlüssel', () => {
  it('wandelt base64url in Bytes', () => {
    expect([...urlBase64ToUint8Array('AQID-_8')]).toEqual([1, 2, 3, 251, 255])
  })
})
