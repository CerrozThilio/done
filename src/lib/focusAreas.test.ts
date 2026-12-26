import { describe, expect, it } from 'vitest'
import { focusFirst, pickFocusAreas, toggleFocus } from './focusAreas'
import type { Category } from './types'

describe('Fokus-Bereiche', () => {
  const cats = [{ id: 'a', show_in_radar: true }, { id: 'b', show_in_radar: true }, { id: 'c', show_in_radar: false }] as Category[]
  it('behält die gewählte Reihenfolge und lässt Entferntes und Ausgeblendetes weg', () => {
    expect(pickFocusAreas(cats, ['b', 'weg', 'c', 'a']).map((c) => c.id)).toEqual(['b', 'a'])
  })
  it('stellt den Fokus voran, ohne den Rest umzusortieren', () => {
    expect(focusFirst(['x', 'a', 'y', 'b'], (v) => v === 'a' || v === 'b')).toEqual(['a', 'b', 'x', 'y'])
  })
  it('hält höchstens drei, der älteste macht Platz', () => {
    expect(toggleFocus(['a', 'b', 'c'], 'd')).toEqual(['b', 'c', 'd'])
    expect(toggleFocus(['a', 'b'], 'a')).toEqual(['b'])
  })
})
