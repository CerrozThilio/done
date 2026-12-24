import { describe, expect, it } from 'vitest'
import { areaColor, estimateMinutes, formatClock, iconFor, matchScore, mix, newTitleAt, routineXP, searchTemplates, titleForLevel } from './library'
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

describe('Auswahl für die Übersicht', () => {
  const t = (slug: string, goal: string) => ({ slug, goal }) as unknown as RoutineTemplate
  const list = [t('a1', 'A'), t('a2', 'A'), t('a3', 'A'), t('b1', 'B')]
  const slugs = (l: RoutineTemplate[]) => l.map((x) => x.slug)
  it('nimmt reihum aus jedem Anliegen', () => expect(slugs(mix(list, 'goal', 3))).toEqual(['a1', 'b1', 'a2']))
  it('beginnt jede Woche anders und zeigt nichts doppelt', () => {
    expect(slugs(mix(list, 'goal', 2, 1))).toEqual(['a2', 'b1'])
    expect(slugs(mix(list, 'goal', 9, 5)).sort()).toEqual(['a1', 'a2', 'a3', 'b1'])
    expect(mix([], 'goal', 5)).toEqual([])
  })
})

describe('Suche', () => {
  const t = (title: string) => ({ title, goal: null, suggested_category: '', description: '', routine_template_items: [] }) as unknown as RoutineTemplate
  it('findet zusammengesetzte Wörter', () => expect(matchScore(t('Kindergeburtstag feiern'), 'Geburtstag')).toBeGreaterThan(0))
  it('findet Wandern in der Tageswanderung, aber nicht an der Wand', () => {
    expect(matchScore(t('Die erste Tageswanderung'), 'wandern')).toBeGreaterThan(0)
    expect(matchScore(t('Pilates an der Wand'), 'wandern')).toBe(0)
  })
  it('kennt Mehrzahl kurzer Wörter und übliche Suchwörter', () => {
    expect(matchScore(t('Mit ETFs anfangen'), 'ETF')).toBeGreaterThan(0)
    expect(matchScore(t('Studio: Beine'), 'Gym')).toBeGreaterThan(0)
  })
  it('lässt Nebenbei-Erwähnungen weg, wenn es klare Treffer gibt', () => {
    const cat = t('Katze versorgen')
    const yoga = { ...t('Yoga'), routine_template_items: [{ title: 'Katze und Kuh' }] } as RoutineTemplate
    expect(searchTemplates([yoga, cat], 'Katze')).toEqual([cat])
    expect(searchTemplates([yoga], 'Katze')).toEqual([yoga])
  })
  it('verwechselt Feiern nicht mit Feierabend', () => expect(matchScore(t('Feierabend mit Plan'), 'Kindergeburtstag feiern')).toBe(0))
})
