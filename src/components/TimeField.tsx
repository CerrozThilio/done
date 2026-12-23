import { Clock, X } from 'lucide-react'
import { formatTime, minutesNow } from '../lib/dayplan'

/** Freiwillige Uhrzeit: erst ein Knopf, dann das Zeitrad des Geräts */
export function TimeField({ value, onChange }: { value: string; onChange: (v: string) => void }) {
  if (!value) {
    return (
      <button type="button" className="date-chip date-chip-off" onClick={() => onChange(formatTime(Math.min(23, Math.floor(minutesNow() / 60) + 1) * 60))}>
        <Clock size={14} strokeWidth={2.4} />Uhrzeit …
      </button>
    )
  }
  return (
    <div className="flex items-center gap-2">
      <input type="time" aria-label="Uhrzeit" className="min-h-11 min-w-28 rounded-xl bg-fill px-3.5 text-[17px] font-semibold tabular-nums outline-none ring-accent focus:ring-2" value={value} onChange={(e) => e.target.value && onChange(e.target.value)} />
      <button type="button" className="btn-icon" onClick={() => onChange('')} aria-label="Uhrzeit entfernen"><X size={15} strokeWidth={2.5} /></button>
    </div>
  )
}
