import { useRef } from 'react'
import { CalendarDays, X } from 'lucide-react'
import { formatDueDate, toDateKey } from '../lib/schedule'

function plusDays(n: number) {
  const d = new Date(); d.setDate(d.getDate() + n); return toDateKey(d)
}

/** Nächster Samstag (oder heute, wenn Samstag ist) */
function weekend() {
  const d = new Date(); const add = (6 - d.getDay() + 7) % 7; d.setDate(d.getDate() + add); return toDateKey(d)
}

/**
 * Fälligkeitsdatum ohne „mm/dd/yyyy“: Schnellwahl plus nativer Kalender (unsichtbar),
 * angezeigt wird immer deutsch formatiert.
 */
export function DateField({ value, onChange, required }: { value: string; onChange: (v: string) => void; required?: boolean }) {
  const picker = useRef<HTMLInputElement>(null)
  const quick = [
    { label: 'Heute', key: plusDays(0) },
    { label: 'Morgen', key: plusDays(1) },
    { label: 'Wochenende', key: weekend() },
  ]
  const custom = value && !quick.some((q) => q.key === value)

  function openPicker() {
    const el = picker.current
    if (!el) return
    try { el.showPicker() } catch { el.focus(); el.click() }
  }

  return (
    <div className="mt-3">
      <div className="flex flex-wrap gap-2">
        {!required && <button type="button" aria-pressed={!value} onClick={() => onChange('')} className={`date-chip ${!value ? 'date-chip-on' : 'date-chip-off'}`}>Ohne Datum</button>}
        {quick.map((q) => (
          <button type="button" key={q.label} aria-pressed={value === q.key} onClick={() => onChange(q.key)} className={`date-chip ${value === q.key ? 'date-chip-on' : 'date-chip-off'}`}>
            {q.label}
          </button>
        ))}
        <span className="relative">
          <button type="button" aria-pressed={Boolean(custom)} onClick={openPicker} className={`date-chip ${custom ? 'date-chip-on' : 'date-chip-off'}`}>
            <CalendarDays size={14} strokeWidth={2.4} />
            {custom ? formatDueDate(value) : 'Datum …'}
          </button>
          <input
            ref={picker}
            type="date"
            tabIndex={-1}
            aria-hidden
            className="pointer-events-none absolute inset-0 h-full w-full opacity-0"
            value={value}
            min={!value || value >= plusDays(0) ? plusDays(0) : undefined}
            onChange={(e) => (e.target.value || !required) && onChange(e.target.value)}
          />
        </span>
      </div>
      {value && !required && (
        <p className="mt-2 flex items-center gap-1.5 px-1 text-[13px] text-muted">
          Fällig: <span className="font-semibold text-fg">{formatDueDate(value)}</span>
          <button type="button" className="ml-1 inline-grid h-5 w-5 place-items-center rounded-full bg-fill" onClick={() => onChange('')} aria-label="Datum entfernen"><X size={12} strokeWidth={2.5} /></button>
        </p>
      )}
    </div>
  )
}
