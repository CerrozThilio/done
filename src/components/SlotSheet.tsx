import { useState } from 'react'
import { BellRing, Pencil } from 'lucide-react'
import type { Task, TaskSlot } from '../lib/types'
import { formatDuration, formatTime, parseTime } from '../lib/dayplan'
import { formatDueDate } from '../lib/schedule'
import { Link } from 'react-router-dom'
import { useProfile } from '../lib/queries'
import { Switch } from './Switch'

const DURATIONS = [15, 30, 45, 60, 90, 120]

/** Uhrzeit und Dauer einer Aufgabe an einem Tag: der Weg ohne Ziehen */
export function SlotSheet({ task, slot, day, suggestedStart, minutes: initialMinutes, once, onSave, onEdit }: {
  task: Task
  slot: TaskSlot | null
  day: string
  suggestedStart: number
  minutes: number
  /** Erst einmal nur für diesen Tag vorschlagen */
  once?: boolean
  onSave: (start: number | null, minutes: number, always: boolean) => void
  onEdit: () => void
}) {
  const [time, setTime] = useState(formatTime(slot?.start_min ?? suggestedStart))
  const [minutes, setMinutes] = useState(initialMinutes)
  const repeats = task.recurrence !== 'none'
  const [always, setAlways] = useState(repeats && (slot ? slot.day === null : !once))
  const options = DURATIONS.includes(minutes) ? DURATIONS : [...DURATIONS, minutes].sort((a, b) => a - b)
  const profile = useProfile().data
  const reminds = Boolean(profile?.reminder_enabled && profile.slot_push)
  const dayName = formatDueDate(day)

  return (
    <form className="space-y-5" onSubmit={(e) => { e.preventDefault(); const start = parseTime(time); if (start !== null) onSave(start, minutes, always) }}>
      <p className="font-display text-center text-[22px] font-semibold leading-snug [overflow-wrap:anywhere]">{task.title}</p>
      <div>
        <label className="label" htmlFor="slot-time">{dayName} um</label>
        <input id="slot-time" type="time" required className="min-h-12 w-full rounded-xl bg-fill px-3.5 text-[20px] font-semibold tabular-nums outline-none ring-accent focus:ring-2" value={time} onChange={(e) => setTime(e.target.value)} />
      </div>
      <div>
        <span className="label">Dauer</span>
        <div className="flex flex-wrap gap-2">
          {options.map((m) => (
            <button type="button" key={m} aria-pressed={m === minutes} onClick={() => setMinutes(m)} className={`date-chip ${m === minutes ? 'date-chip-on' : 'date-chip-off'}`}>{formatDuration(m)}</button>
          ))}
        </div>
      </div>
      {repeats && (
        <div className="flex items-center justify-between gap-3 px-1">
          <div>
            <p className="text-[15px]">Jedes Mal</p>
            <p className="text-[13px] text-muted">{always ? 'Gilt für alle Tage, an denen sie dran ist.' : `Gilt nur für diesen Tag (${dayName}).`}</p>
          </div>
          <Switch checked={always} label="Jedes Mal um diese Zeit" onChange={setAlways} />
        </div>
      )}
      {profile && (
        <p className="flex items-center gap-1.5 px-1 text-[13px] text-muted">
          <BellRing size={14} className={reminds ? 'text-positive' : ''} />
          {reminds ? 'Done erinnert dich zu dieser Uhrzeit.' : <>Ohne Erinnerung. <Link to="/profil" className="font-semibold text-accent">Einschalten</Link></>}
        </p>
      )}
      <div className="flex gap-2">
        {slot && <button type="button" className="btn-ghost flex-1" onClick={() => onSave(null, minutes, always)}>Ohne Uhrzeit</button>}
        <button type="submit" className="btn-primary flex-1" disabled={!time}>Speichern</button>
      </div>
      <button type="button" onClick={onEdit} className="mx-auto flex items-center gap-1.5 text-[15px] font-semibold text-accent"><Pencil size={14} />Aufgabe bearbeiten</button>
    </form>
  )
}
