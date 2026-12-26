import { useEffect, useRef } from 'react'
import { startLiquidGlass } from '../lib/liquidGlass'

const SOLID = '(prefers-reduced-transparency: reduce), (prefers-contrast: more)'

/** Der gläserne Hintergrund der Navigation. Bricht den Inhalt von #main, der gerade darunter liegt. */
export function LiquidGlass() {
  const ref = useRef<HTMLDivElement>(null)
  useEffect(() => {
    const page = document.getElementById('main')
    // Wer weniger Transparenz will, bekommt eine deckende Leiste (index.css)
    if (!ref.current || !page || window.matchMedia(SOLID).matches) return
    return startLiquidGlass(ref.current, page)
  }, [])
  return <div ref={ref} className="liquid-glass" aria-hidden inert />
}
