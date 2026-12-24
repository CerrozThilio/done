import { useEffect, useState } from 'react'
import { toDateKey } from './schedule'
import { minutesNow } from './dayplan'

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

/** Minuten seit Mitternacht, tickt mit der Uhr */
export function useNow(): number {
  const [now, setNow] = useState(() => minutesNow())
  useEffect(() => {
    const sync = () => setNow(minutesNow())
    const timer = setInterval(sync, 15_000)
    document.addEventListener('visibilitychange', sync)
    return () => { clearInterval(timer); document.removeEventListener('visibilitychange', sync) }
  }, [])
  return now
}
