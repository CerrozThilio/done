import { useEffect, useState } from 'react'

const read = () => {
  const s = getComputedStyle(document.documentElement)
  const v = (n: string) => s.getPropertyValue(n).trim()
  return { accent: v('--accent'), muted: v('--muted'), hairline: v('--hairline'), fg: v('--fg') }
}

/** Liefert die aktuellen Systemfarben als Werte (für SVG-Bibliotheken ohne CSS-Variablen) */
export function useThemeColors() {
  const [colors, setColors] = useState(read)
  useEffect(() => {
    const mq = window.matchMedia('(prefers-color-scheme: dark)')
    const onChange = () => setColors(read())
    mq.addEventListener('change', onChange)
    return () => mq.removeEventListener('change', onChange)
  }, [])
  return colors
}
