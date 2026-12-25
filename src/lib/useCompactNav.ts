import { useEffect, useState } from 'react'

/** So weit muss man in eine Richtung scrollen, bevor sich etwas ändert: kleines Zittern zählt nicht */
const DISTANCE = 24
/** Ganz oben ist die Navigation immer groß */
const TOP = 32

export interface NavScroll { compact: boolean; turn: number; y: number }

/**
 * Nächster Zustand beim Scrollen. turn ist der Punkt, an dem die Richtung zuletzt gewechselt hat.
 * Das Nachfedern von iOS (y unter 0 oder über dem Seitenende) wird vorher abgeschnitten.
 */
export function navOnScroll(s: NavScroll, rawY: number, maxY: number): NavScroll {
  const y = Math.min(Math.max(rawY, 0), Math.max(maxY, 0))
  if (y <= TOP) return { compact: false, turn: y, y }
  // In der bisherigen Richtung weiter gewandert: Der Wendepunkt zieht mit
  const turn = s.compact ? Math.max(s.turn, y) : Math.min(s.turn, y)
  if (!s.compact && y - turn > DISTANCE) return { compact: true, turn: y, y }
  if (s.compact && turn - y > DISTANCE) return { compact: false, turn: y, y }
  return { compact: s.compact, turn, y }
}

/** true, solange nach unten gescrollt wurde. Jede neue Seite beginnt mit großer Navigation. */
export function useCompactNav(page: string): boolean {
  const [state, setState] = useState({ page, compact: false })

  useEffect(() => {
    let s: NavScroll = { compact: false, turn: window.scrollY, y: window.scrollY }
    // Springt eine Seite selbst an eine Stelle (Kalender zu „jetzt“), bleibt die Navigation groß
    let byHand = false
    const onHand = () => { byHand = true }
    const onScroll = () => {
      if (!byHand) { s = { ...s, turn: window.scrollY, y: window.scrollY }; return }
      s = navOnScroll(s, window.scrollY, document.documentElement.scrollHeight - window.innerHeight)
      setState((old) => (old.page === page && old.compact === s.compact ? old : { page, compact: s.compact }))
    }
    const passive = { passive: true }
    window.addEventListener('scroll', onScroll, passive)
    window.addEventListener('touchmove', onHand, passive)
    window.addEventListener('wheel', onHand, passive)
    window.addEventListener('keydown', onHand, passive)
    return () => {
      window.removeEventListener('scroll', onScroll)
      window.removeEventListener('touchmove', onHand)
      window.removeEventListener('wheel', onHand)
      window.removeEventListener('keydown', onHand)
    }
  }, [page])

  return state.page === page && state.compact
}
