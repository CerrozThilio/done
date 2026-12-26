import type { TouchEvent } from 'react'

/** So weit darf der Finger beim Tippen verrutschen (px) */
const SLIP = 24

let start: { id: number; x: number; y: number } | null = null

/**
 * Löst einen Tipp beim Loslassen selbst aus, statt auf den Klick des Browsers zu warten. Den verschluckt
 * iOS, wenn der Finger leicht verrutscht, die Seite noch ausrollt oder sich der Knopf währenddessen bewegt.
 * Maus, Tastatur und Vorlesehilfen klicken wie gewohnt.
 */
export const directTap = {
  onTouchStart(e: TouchEvent<HTMLElement>) {
    const t = e.changedTouches[0]
    start = e.touches.length === 1 ? { id: t.identifier, x: t.clientX, y: t.clientY } : null
  },
  onTouchEnd(e: TouchEvent<HTMLElement>) {
    const t = e.changedTouches[0], from = start
    start = null
    if (!from || t.identifier !== from.id || Math.hypot(t.clientX - from.x, t.clientY - from.y) > SLIP) return
    // Sonst käme der Klick des Browsers noch hinterher
    if (e.cancelable) e.preventDefault()
    e.currentTarget.click()
  },
  onTouchCancel() { start = null },
}
