import { useEffect, type RefObject } from 'react'

interface Options {
  /** Aktuelle Höhe einer Stunde in Pixeln */
  hour: number
  /** Hält eine gewünschte Höhe in den erlaubten Grenzen */
  clamp: (hour: number) => number
  onZoom: (hour: number) => void
  /** Leerraum über der ersten Stunde, wächst nicht mit */
  top: number
}

/**
 * Mit zwei Fingern auf- und zuziehen macht die Stunden höher oder niedriger, am Rechner Strg + Mausrad oder das Trackpad.
 * Die Uhrzeit zwischen den Fingern bleibt dort liegen. Während der Geste ändert sich nur die CSS-Variable --min
 * (Pixel je Minute), React zeichnet erst am Ende neu: So bleibt es auch auf dem Handy flüssig.
 */
export function useZoomDay(timeline: RefObject<HTMLDivElement | null>, latest: RefObject<Options>) {
  useEffect(() => {
    const el = timeline.current!
    let pinch: { distance: number; hour: number; minute: number } | null = null
    let hour = 0
    let next: { hour: number; minute: number; y: number } | null = null
    let frame = 0
    let wheelEnd: ReturnType<typeof setTimeout> | undefined

    const minuteAt = (y: number, h: number) => (y - el.getBoundingClientRect().top - latest.current.top) / (h / 60)
    function draw() {
      cancelAnimationFrame(frame)
      frame = 0
      if (!next) return
      const { minute, y } = next
      hour = next.hour
      next = null
      el.style.setProperty('--min', `${hour / 60}px`)
      const off = el.getBoundingClientRect().top + latest.current.top + minute * (hour / 60) - y
      if (Math.abs(off) >= 0.5) window.scrollBy(0, off)
    }
    function zoom(h: number, minute: number, y: number) {
      next = { hour: latest.current.clamp(h), minute, y }
      if (!frame) frame = requestAnimationFrame(draw)
    }
    function finish() {
      draw()
      pinch = null
      latest.current.onZoom(hour)
    }
    const spread = ([a, b]: TouchList | Touch[]) => ({
      // Fast aufeinanderliegende Finger würden riesige Sprünge auslösen
      distance: Math.max(24, Math.hypot(a.clientX - b.clientX, a.clientY - b.clientY)),
      y: (a.clientY + b.clientY) / 2,
    })

    function onStart(e: TouchEvent) {
      if (e.touches.length !== 2 || document.documentElement.classList.contains('is-dragging')) { if (pinch) finish(); return }
      const { distance, y } = spread([...e.touches])
      hour = latest.current.hour
      pinch = { distance, hour, minute: minuteAt(y, hour) }
    }
    function onMove(e: TouchEvent) {
      if (!pinch || e.touches.length !== 2) return
      if (e.cancelable) e.preventDefault()
      const { distance, y } = spread([...e.touches])
      zoom(pinch.hour * distance / pinch.distance, pinch.minute, y)
    }
    const onEnd = () => { if (pinch) finish() }
    function onWheel(e: WheelEvent) {
      if (!e.ctrlKey) return
      e.preventDefault()
      if (!wheelEnd) hour = latest.current.hour
      const from = next?.hour ?? hour
      zoom(from * Math.exp(-Math.max(-40, Math.min(40, e.deltaY)) / 120), next?.minute ?? minuteAt(e.clientY, hour), e.clientY)
      clearTimeout(wheelEnd)
      wheelEnd = setTimeout(() => { wheelEnd = undefined; finish() }, 160)
    }
    // Safari vergrößert sonst die ganze Seite
    const block = (e: Event) => e.preventDefault()

    el.addEventListener('touchstart', onStart, { passive: true })
    el.addEventListener('touchmove', onMove, { passive: false })
    el.addEventListener('touchend', onEnd)
    el.addEventListener('touchcancel', onEnd)
    el.addEventListener('wheel', onWheel, { passive: false })
    el.addEventListener('gesturestart', block)
    return () => {
      cancelAnimationFrame(frame)
      clearTimeout(wheelEnd)
      el.removeEventListener('touchstart', onStart)
      el.removeEventListener('touchmove', onMove)
      el.removeEventListener('touchend', onEnd)
      el.removeEventListener('touchcancel', onEnd)
      el.removeEventListener('wheel', onWheel)
      el.removeEventListener('gesturestart', block)
    }
  }, [timeline, latest])
}
