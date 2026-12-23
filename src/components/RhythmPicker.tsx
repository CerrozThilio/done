import { Minus, Plus } from 'lucide-react'
import { WEEKDAY_SHORT, type IntervalUnit, type Recurrence } from '../lib/schedule'
import { DateField } from './DateField'

export interface Rhythm {
  recurrence: Recurrence
  weekdays: number[]
  dueDate: string
  count: number
  unit: IntervalUnit
  fromDone: boolean
}

const TABS: [Recurrence, string][] = [['none', 'Einmalig'], ['daily', 'Täglich'], ['weekly', 'Wochentage'], ['interval', 'Alle …']]
const UNITS: [IntervalUnit, string, string][] = [['day', 'Tag', 'Tage'], ['week', 'Woche', 'Wochen'], ['month', 'Monat', 'Monate']]

export function WeekdayPicker({ value, onChange }: { value: number[]; onChange: (v: number[]) => void }) {
  return (
    <div className="mt-3 flex justify-between gap-1.5">
      {WEEKDAY_SHORT.map((label, i) => {
        const d = i + 1
        const on = value.includes(d)
        return (
          <button type="button" key={d} aria-pressed={on} onClick={() => onChange(on ? value.filter((x) => x !== d) : [...value, d])}
            className={`aspect-square flex-1 rounded-full text-[13px] font-semibold transition ${on ? 'bg-accent text-white' : 'bg-fill text-fg'}`}>
            {label}
          </button>
        )
      })}
    </div>
  )
}

/** Einmalig, täglich, an Wochentagen oder alle X Tage/Wochen/Monate */
export function RhythmPicker({ value: r, onChange }: { value: Rhythm; onChange: (patch: Partial<Rhythm>) => void }) {
  return (
    <div>
      <span className="label">Wiederholung</span>
      <div className="segmented grid-cols-4">
        {TABS.map(([key, label]) => (
          <button type="button" key={key} aria-pressed={r.recurrence === key} onClick={() => onChange({ recurrence: key })} className={`segment px-1 ${r.recurrence === key ? 'segment-on' : ''}`}>{label}</button>
        ))}
      </div>

      {r.recurrence === 'weekly' && <WeekdayPicker value={r.weekdays} onChange={(weekdays) => onChange({ weekdays })} />}
      {r.recurrence === 'none' && <DateField value={r.dueDate} onChange={(dueDate) => onChange({ dueDate })} />}

      {r.recurrence === 'interval' && (
        <div className="mt-3 space-y-3">
          <div className="flex items-center gap-3">
            <div className="flex items-center gap-1.5">
              <button type="button" className="btn-icon" aria-label="Weniger" disabled={r.count <= 1} onClick={() => onChange({ count: r.count - 1 })}><Minus size={16} strokeWidth={2.5} /></button>
              <span className="w-8 text-center text-[17px] font-semibold tabular-nums" aria-live="polite">{r.count}</span>
              <button type="button" className="btn-icon" aria-label="Mehr" disabled={r.count >= 365} onClick={() => onChange({ count: r.count + 1 })}><Plus size={16} strokeWidth={2.5} /></button>
            </div>
            <div className="segmented flex-1 grid-cols-3">
              {UNITS.map(([key, one, many]) => (
                <button type="button" key={key} aria-pressed={r.unit === key} onClick={() => onChange({ unit: key })} className={`segment ${r.unit === key ? 'segment-on' : ''}`}>{r.count === 1 ? one : many}</button>
              ))}
            </div>
          </div>
          <div>
            <p className="px-1 text-[13px] text-muted">Nächstes Mal</p>
            <DateField value={r.dueDate} onChange={(dueDate) => onChange({ dueDate })} required />
          </div>
          <div className="segmented grid-cols-2">
            <button type="button" aria-pressed={r.fromDone} onClick={() => onChange({ fromDone: true })} className={`segment ${r.fromDone ? 'segment-on' : ''}`}>Ab dem letzten Mal</button>
            <button type="button" aria-pressed={!r.fromDone} onClick={() => onChange({ fromDone: false })} className={`segment ${!r.fromDone ? 'segment-on' : ''}`}>Fester Takt</button>
          </div>
          <p className="px-1 text-[13px] leading-snug text-muted">
            {r.fromDone ? 'Der Abstand zählt ab dem Tag, an dem du abhakst. Gut für Bettwäsche oder Filter.' : 'Der Termin bleibt fest, auch wenn du später abhakst. Gut für Miete oder Müllabfuhr.'}
          </p>
        </div>
      )}
    </div>
  )
}
