import { useEffect, useRef } from 'react'
import { flushSync } from 'react-dom'
import { haptic } from './feedback'
import { swipeStep } from './dayplan'

/** Ab hier steht fest, ob gewischt oder gescrollt wird */
const SLOP = 8
/** Am linken und rechten Bildschirmrand gehört das Wischen dem iPhone (Zurück-Geste) */
const EDGE = 20
const OUT_MS = 130
const IN_MS = 200

/**
 * Seitlich wischen wechselt den Tag, der Inhalt folgt dem Finger. Senkrecht scrollt die Seite wie immer,
 * und wer eine Aufgabe hält und zieht (useDragPlan), wischt nicht.
 */
export function useSwipeDay({ canGo, onGo }: { canGo: (step: 1 | -1) => boolean; onGo: (step: 1 | -1) => void }) {
  const area = useRef<HTMLDivElement>(null)
  const latest = useRef({ canGo, onGo })
  useEffect(() => { latest.current = { canGo, onGo } })

  useEffect(() => {
    const el = area.current!
    let start: { x: number; y: number; at: number } | null = null
    let swiping = false
    let dx = 0
    let timer: ReturnType<typeof setTimeout> | undefined
    /** Läuft gerade ein Wechsel, den ein neues Wischen sofort abschließen soll? */
    let commit: (() => void) | null = null
    const calm = () => matchMedia('(prefers-reduced-motion: reduce)').matches

    function move(x: number, ms = 0) {
      el.style.transition = ms ? `transform ${ms}ms ease-out, opacity ${ms}ms ease-out` : 'none'
      el.style.transform = x ? `translateX(${x}px)` : ''
      el.style.opacity = x ? String(1 - Math.min(0.6, Math.abs(x) / el.clientWidth)) : ''
    }
    function go(step: 1 | -1) {
      const width = el.clientWidth
      commit = () => {
        clearTimeout(timer)
        commit = null
        flushSync(() => latest.current.onGo(step))
        if (calm()) { move(0); return }
        move(step * width * 0.35)
        void el.offsetWidth
        move(0, IN_MS)
      }
      haptic('tap')
      if (calm()) { commit(); return }
      move(-step * width, OUT_MS)
      timer = setTimeout(() => commit?.(), OUT_MS)
    }
    function reset() {
      if (swiping) move(0, IN_MS)
      start = null
      swiping = false
    }
    function onStart(e: TouchEvent) {
      commit?.()
      if (e.touches.length > 1) { reset(); return }
      const { clientX: x, clientY: y } = e.touches[0]
      dx = 0
      swiping = false
      start = x < EDGE || x > window.innerWidth - EDGE ? null : { x, y, at: e.timeStamp }
    }
    function onMove(e: TouchEvent) {
      if (!start) return
      if (document.documentElement.classList.contains('is-dragging')) { reset(); return }
      const { clientX: x, clientY: y } = e.touches[0]
      dx = x - start.x
      const dy = y - start.y
      if (!swiping) {
        if (Math.hypot(dx, dy) < SLOP) return
        if (Math.abs(dx) < Math.abs(dy) * 1.3) { start = null; return }
        swiping = true
      }
      if (e.cancelable) e.preventDefault()
      // Am ersten und letzten Tag gibt es nur ein wenig nach
      move(calm() ? 0 : latest.current.canGo(dx < 0 ? 1 : -1) ? dx : dx * 0.2)
    }
    function onEnd(e: TouchEvent) {
      if (!start || !swiping) { start = null; return }
      const step = swipeStep(dx, e.timeStamp - start.at, el.clientWidth)
      if (!step || !latest.current.canGo(step)) { reset(); return }
      start = null
      swiping = false
      go(step)
    }

    el.addEventListener('touchstart', onStart, { passive: true })
    // Nicht passiv, sonst scrollt iOS beim Wischen mit
    el.addEventListener('touchmove', onMove, { passive: false })
    el.addEventListener('touchend', onEnd)
    el.addEventListener('touchcancel', reset)
    return () => {
      clearTimeout(timer)
      el.removeEventListener('touchstart', onStart)
      el.removeEventListener('touchmove', onMove)
      el.removeEventListener('touchend', onEnd)
      el.removeEventListener('touchcancel', reset)
    }
  }, [])

  return area
}
