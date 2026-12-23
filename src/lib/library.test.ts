import { describe, expect, it } from 'vitest'
import { areaColor, estimateMinutes, formatClock, iconFor, matchScore, newTitleAt, routineXP, titleForLevel } from './library'
import { Sparkles } from 'lucide-react'
import type { RoutineTemplate } from './types'

describe('Routinen-XP (identisch zu public.routine_xp)', () => {
  it('5 pro Schritt plus 10 Bonus, wenn alle geschafft', () => {
    expect(routineXP(7, 7)).toBe(45)
    expect(routineXP(3, 7)).toBe(15)
    expect(routineXP(0, 7)).toBe(0)
  })
  it('kappt zu viele Schritte', () => {
    expect(routineXP(99, 7)).toBe(45)
  })
})

describe('Bibliothek-Helfer', () => {
  it('schätzt Minuten, ungetimte Schritte mit 40 Sekunden', () => {
    expect(estimateMinutes([{ duration_sec: 60 }, { duration_sec: null }, { duration_sec: 20 }])).toBe(2)
    expect(estimateMinutes([])).toBe(1)
  })
  it('formatiert Timer', () => {
    expect(formatClock(65)).toBe('1:05')
    expect(formatClock(0)).toBe('0:00')
  })
  it('fällt bei unbekannten Icons und Bereichen sauber zurück', () => {
    expect(iconFor('gibt-es-nicht')).toBe(Sparkles)
    expect(areaColor('Unbekannt')).toMatch(/^#/)
  })
  it('vergibt Titel nach Level', () => {
    expect(titleForLevel(1)).toBe('Neu dabei')
    expect(titleForLevel(9)).toBe('Fokus-Held*in')
    expect(newTitleAt(8)).toBe('Fokus-Held*in')
    expect(newTitleAt(9)).toBeNull()
  })
})

describe('Suche', () => {
  const t = (title: string) => ({ title, goal: null, suggested_category: '', description: '', routine_template_items: [] }) as unknown as RoutineTemplate
  it('findet zusammengesetzte Wörter', () => expect(matchScore(t('Kindergeburtstag feiern'), 'Geburtstag')).toBeGreaterThan(0))
  it('verwechselt Feiern nicht mit Feierabend', () => expect(matchScore(t('Feierabend mit Plan'), 'Kindergeburtstag feiern')).toBe(0))
})
