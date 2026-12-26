import { useEffect, useRef, useState } from 'react'
import { haptic } from './feedback'
import { snapLength, snapStart, STEP } from './dayplan'

export type DropTarget = { type: 'time'; start: number } | { type: 'length'; minutes: number } | { type: 'day'; key: string } | { type: 'tray' }
export interface DragSource { id: string; minutes: number; start: number | null }
export interface DragState { source: DragSource; x: number; y: number; target: DropTarget | null }

const HOLD_MS = 240
const SLOP = 8

const same = (a: DropTarget | null, b: DropTarget | null) =>
  a?.type === b?.type && (a?.type !== 'time' || a.start === (b as { start: number }).start) && (a?.type !== 'length' || a.minutes === (b as { minutes: number }).minutes) && (a?.type !== 'day' || a.key === (b as { key: string }).key)

/**
 * Ziehen im Kalender. Mit dem Finger erst kurz halten, damit Wischen weiter scrollt; mit der Maus sofort.
 * Ziele erkennt es an data-day (Tagesleiste), data-tray (Ohne Uhrzeit) und der Zeitleiste selbst.
 */
export function useDragPlan({ pxPerMin, from, canDropOnDay, onDrop }: {
  pxPerMin: number
  /** Erste sichtbare Minute der Zeitleiste */
  from: number
  canDropOnDay: (id: string, key: string) => boolean
  onDrop: (source: DragSource, target: DropTarget) => void
}) {
  const timeline = useRef<HTMLDivElement>(null)
  const header = useRef<HTMLDivElement>(null)
  const [drag, setDrag] = useState<DragState | null>(null)
  const active = useRef(false)
  const suppressClick = useRef(false)
  const cleanup = useRef<(() => void) | null>(null)
  const latest = useRef({ pxPerMin, from, canDropOnDay, onDrop })
  useEffect(() => { latest.current = { pxPerMin, from, canDropOnDay, onDrop } })

  // iOS beachtet preventDefault nur bei Listenern, die schon vor der Berührung da waren
  useEffect(() => {
    const block = (e: TouchEvent) => { if (active.current && e.cancelable) e.preventDefault() }
    // Ein zweiter Finger heißt zoomen: dann wird aus dem Halten kein Ziehen mehr
    const second = (e: TouchEvent) => { if (e.touches.length > 1 && !active.current) cleanup.current?.() }
    window.addEventListener('touchmove', block, { passive: false })
    window.addEventListener('touchstart', second, { passive: true })
    return () => { window.removeEventListener('touchmove', block); window.removeEventListener('touchstart', second); cleanup.current?.() }
  }, [])

  /** resize: an der Unterkante gezogen ändert sich die Dauer, der Beginn bleibt stehen */
  function press(e: React.PointerEvent, source: DragSource, resize = false) {
    if (e.button !== 0 || !e.isPrimary || (e.target as HTMLElement).closest('[data-nodrag]')) return
    cleanup.current?.()
    suppressClick.current = false
    const { pointerId, pointerType, clientX: x0, clientY: y0 } = e
    const box = e.currentTarget.getBoundingClientRect()
    // Aus der Zeitleiste: der Block bleibt unter dem Finger, wo er angefasst wurde. Sonst liegt er knapp darüber.
    const grabY = source.start !== null ? y0 - (resize ? box.top + box.height / 2 : box.top) : 20
    let x = x0, y = y0, frame = 0
    let target: DropTarget | null = null
    // Wer von oben kommt, soll beim Vorbeiziehen nicht schon scrollen
    let armed = source.start !== null

    function locate(): DropTarget | null {
      const { pxPerMin: px, from: first, canDropOnDay: ok } = latest.current
      if (resize && source.start !== null) {
        const area = timeline.current?.getBoundingClientRect()
        return area ? { type: 'length', minutes: snapLength(source.start, first + (y - grabY - area.top) / px) } : null
      }
      const el = document.elementFromPoint(x, y)
      const key = el?.closest<HTMLElement>('[data-day]')?.dataset.day
      if (key) return ok(source.id, key) ? { type: 'day', key } : null
      if (el?.closest('[data-tray]')) return { type: 'tray' }
      if (header.current?.contains(el)) return null
      const area = timeline.current?.getBoundingClientRect()
      if (!area) return null
      return { type: 'time', start: Math.max(Math.ceil(first / STEP) * STEP, snapStart(first + (y - grabY - area.top) / px)) }
    }
    function update() {
      const next = locate()
      if (!same(next, target)) { if (next) haptic('tap'); target = next }
      setDrag({ source, x, y, target })
    }
    function begin() {
      active.current = true
      suppressClick.current = true
      document.documentElement.classList.add('is-dragging')
      haptic('success')
      update()
      frame = requestAnimationFrame(scroll)
    }
    /** Am Rand der Zeitleiste scrollt die Seite mit */
    function scroll() {
      const top = header.current?.getBoundingClientRect().bottom ?? 0
      const bottom = window.innerHeight - 72
      if (y > top + 64) armed = true
      const by = armed && y > top && y < top + 48 ? -(top + 48 - y) / 5 : y > bottom ? Math.min(12, (y - bottom) / 5) : 0
      if (by) {
        const before = window.scrollY
        window.scrollBy(0, by)
        if (window.scrollY !== before) update()
      }
      frame = requestAnimationFrame(scroll)
    }
    function move(ev: PointerEvent) {
      if (ev.pointerId !== pointerId) return
      x = ev.clientX; y = ev.clientY
      if (active.current) { update(); return }
      if (Math.hypot(x - x0, y - y0) < SLOP) return
      if (pointerType === 'mouse') begin()
      else end()
    }
    function up(ev: PointerEvent) {
      if (ev.pointerId !== pointerId) return
      const dropped = active.current ? target : null
      end()
      if (dropped) latest.current.onDrop(source, dropped)
    }
    function cancel(ev: Event) {
      if (ev instanceof PointerEvent && ev.pointerId !== pointerId) return
      if (ev instanceof KeyboardEvent && ev.key !== 'Escape') return
      end()
    }
    function end() {
      clearTimeout(timer)
      cancelAnimationFrame(frame)
      window.removeEventListener('pointermove', move)
      window.removeEventListener('pointerup', up)
      window.removeEventListener('pointercancel', cancel)
      window.removeEventListener('keydown', cancel)
      document.documentElement.classList.remove('is-dragging')
      active.current = false
      cleanup.current = null
      setDrag(null)
    }
    const timer = pointerType === 'mouse' ? undefined : setTimeout(begin, HOLD_MS)
    window.addEventListener('pointermove', move)
    window.addEventListener('pointerup', up)
    window.addEventListener('pointercancel', cancel)
    window.addEventListener('keydown', cancel)
    cleanup.current = end
  }

  /** Nach dem Loslassen kommt noch ein Klick: der soll nichts öffnen */
  const clicked = (run: () => void) => () => { if (suppressClick.current) { suppressClick.current = false; return } run() }

  return { timeline, header, drag, press, clicked }
}
