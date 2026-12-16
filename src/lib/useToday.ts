import { useEffect, useState } from 'react'
import { toDateKey } from './schedule'

const keyToDate = (key: string) => {
  const [y, m, d] = key.split('-').map(Number)
  return new Date(y, m - 1, d)
}

/**
 * Aktuelles lokales Datum (YYYY-MM-DD). Aktualisiert sich nach Mitternacht,
 * beim Zurückkehren in die App und über einen Timer zum nächsten Tageswechsel.
 */
export function useToday() {
  const [key, setKey] = useState(() => toDateKey(new Date()))

  useEffect(() => {
    let timer: ReturnType<typeof setTimeout>
    const sync = () => setKey((k) => { const n = toDateKey(new Date()); return n === k ? k : n })
    const schedule = () => {
      const now = new Date()
      const next = new Date(now.getFullYear(), now.getMonth(), now.getDate() + 1, 0, 0, 1)
      timer = setTimeout(() => { sync(); schedule() }, next.getTime() - now.getTime())
    }
    const onVisible = () => { if (document.visibilityState === 'visible') sync() }
    schedule()
    document.addEventListener('visibilitychange', onVisible)
    window.addEventListener('focus', sync)
    return () => {
      clearTimeout(timer)
      document.removeEventListener('visibilitychange', onVisible)
      window.removeEventListener('focus', sync)
    }
  }, [])

  return { todayKey: key, today: keyToDate(key) }
}
