import { useState } from 'react'
import { Link, Navigate, useNavigate, useParams } from 'react-router-dom'
import { ArrowDown, ArrowUp, ChevronLeft, Plus, Trash2 } from 'lucide-react'
import { useCategories, useRoutines, useSaveRoutine } from '../lib/queries'
import { WeekdayPicker } from '../components/RhythmPicker'
import { friendlyError } from '../lib/errors'
import { useToast } from '../components/Toast'
import type { Routine } from '../lib/types'

const MAX_STEPS = 20
interface Row { key: number; title: string; instruction: string; minutes: string; seconds: number | null }
let nextKey = 0
const emptyRow = (): Row => ({ key: nextKey++, title: '', instruction: '', minutes: '', seconds: null })
const minutesText = (sec: number | null) => sec == null ? '' : String(Math.round((sec / 60) * 100) / 100).replace('.', ',')

/** Eigene Routine anlegen (/routine/neu) oder Schritte einer bestehenden ändern */
export default function RoutineEditPage() {
  const { id } = useParams()
  const routines = useRoutines()
  if (id !== 'neu') {
    // Zwischengespeicherte Listen kennen eine frische Routine noch nicht: erst fertig laden
    if (!routines.data || (routines.isFetching && !routines.data.some((r) => r.id === id))) return <div className="glass mt-16 h-40 animate-pulse rounded-[22px]" />
    const routine = routines.data?.find((r) => r.id === id)
    if (!routine) return <Navigate to="/entdecken" replace />
    return <Editor key={routine.id} routine={routine} />
  }
  return <Editor />
}

function Editor({ routine }: { routine?: Routine }) {
  const navigate = useNavigate()
  const categories = useCategories()
  const save = useSaveRoutine()
  const toast = useToast()
  const [title, setTitle] = useState(routine?.title ?? '')
  const [rows, setRows] = useState<Row[]>(() => routine?.routine_steps.length
    ? routine.routine_steps.map((s) => ({ key: nextKey++, title: s.title, instruction: s.instruction ?? '', minutes: minutesText(s.duration_sec), seconds: s.duration_sec }))
    : [emptyRow(), emptyRow(), emptyRow()])
  const [picked, setCategoryId] = useState('')
  const [weekly, setWeekly] = useState(false)
  const [weekdays, setWeekdays] = useState<number[]>([])
  const categoryId = picked || categories.data?.[0]?.id || ''
  const filled = rows.filter((r) => r.title.trim())

  const patch = (key: number, p: Partial<Row>) => setRows((rs) => rs.map((r) => (r.key === key ? { ...r, ...p } : r)))
  const move = (i: number, by: number) => setRows((rs) => { const n = [...rs]; [n[i], n[i + by]] = [n[i + by], n[i]]; return n })

  async function submit(e: React.FormEvent) {
    e.preventDefault()
    if (weekly && !weekdays.length) { toast('Wähle mindestens einen Wochentag.', 'error'); return }
    const steps = []
    for (const r of filled) {
      // Unveränderte Zeiten bleiben auf die Sekunde genau
      const min = Number(r.minutes.replace(',', '.'))
      const sec = r.minutes === minutesText(r.seconds) ? r.seconds : r.minutes.trim() ? Math.round(min * 60) : null
      if (sec != null && !(sec >= 1 && sec <= 7200)) { toast(`„${r.title.trim()}“: Trag Minuten zwischen 0,1 und 120 ein.`, 'error'); return }
      steps.push({ title: r.title.trim(), instruction: r.instruction.trim() || null, duration_sec: sec })
    }
    try {
      await save.mutateAsync({ id: routine?.id ?? null, title: title.trim(), steps, categoryId, recurrence: weekly ? 'weekly' : 'daily', weekdays })
      toast(routine ? 'Gespeichert' : 'Deine Routine steht ab jetzt in deinem Tag.')
      if (routine) navigate(-1); else navigate('/')
    } catch (err) { toast(friendlyError(err), 'error') }
  }

  return (
    <form onSubmit={submit} className="space-y-5">
      <header className="pt-2">
        <Link to={routine ? '/planen?ansicht=wiederkehrend' : '/entdecken'} className="-ml-1.5 inline-flex items-center gap-0.5 text-[17px] text-accent"><ChevronLeft size={24} />{routine ? 'Planen' : 'Entdecken'}</Link>
        <h1 className="large-title mt-2">{routine ? 'Routine bearbeiten' : 'Eigene Routine'}</h1>
      </header>
      <div>
        <label className="label" htmlFor="rt">Name</label>
        <input id="rt" className="input" value={title} onChange={(e) => setTitle(e.target.value)} maxLength={80} placeholder="z. B. Mein Morgen" required />
      </div>

      <section>
        <h2 className="label">Schritte</h2>
        <div className="space-y-2.5">
          {rows.map((r, i) => (
            <div key={r.key} className="card space-y-2 p-3">
              <div className="flex items-center gap-2">
                <span className="font-display w-6 shrink-0 text-center text-[17px] font-semibold text-muted">{i + 1}</span>
                <input className="input min-w-0 flex-1" value={r.title} onChange={(e) => patch(r.key, { title: e.target.value })} maxLength={80} placeholder="Was machst du?" aria-label={`Schritt ${i + 1}`} />
              </div>
              <div className="flex items-center gap-2 pl-8">
                <input className="input min-w-0 flex-1 py-2 text-[15px]" value={r.instruction} onChange={(e) => patch(r.key, { instruction: e.target.value })} maxLength={300} placeholder="Hinweis (optional)" aria-label={`Hinweis zu Schritt ${i + 1}`} />
                <input className="input w-20 py-2 text-right text-[15px]" inputMode="decimal" value={r.minutes} onChange={(e) => patch(r.key, { minutes: e.target.value })} placeholder="Min" aria-label={`Minuten für Schritt ${i + 1}`} />
              </div>
              <div className="flex justify-end gap-1.5">
                <button type="button" className="btn-icon h-8 w-8" disabled={i === 0} style={{ opacity: i === 0 ? 0.35 : 1 }} onClick={() => move(i, -1)} aria-label={`Schritt ${i + 1} nach oben`}><ArrowUp size={15} /></button>
                <button type="button" className="btn-icon h-8 w-8" disabled={i === rows.length - 1} style={{ opacity: i === rows.length - 1 ? 0.35 : 1 }} onClick={() => move(i, 1)} aria-label={`Schritt ${i + 1} nach unten`}><ArrowDown size={15} /></button>
                <button type="button" className="btn-icon h-8 w-8 text-danger" disabled={rows.length === 1} onClick={() => setRows((rs) => rs.filter((x) => x.key !== r.key))} aria-label={`Schritt ${i + 1} löschen`}><Trash2 size={15} /></button>
              </div>
            </div>
          ))}
        </div>
        {rows.length < MAX_STEPS && <button type="button" className="btn-ghost mt-2.5 w-full" onClick={() => setRows((rs) => [...rs, emptyRow()])}><Plus size={18} strokeWidth={2.5} />Schritt hinzufügen</button>}
      </section>

      {!routine && (
        <>
          <div>
            <span className="label">Wie oft?</span>
            <div className="segmented grid-cols-2">
              <button type="button" aria-pressed={!weekly} onClick={() => setWeekly(false)} className={`segment py-2 ${!weekly ? 'segment-on' : ''}`}>Täglich</button>
              <button type="button" aria-pressed={weekly} onClick={() => setWeekly(true)} className={`segment py-2 ${weekly ? 'segment-on' : ''}`}>Wochentage</button>
            </div>
            {weekly && <WeekdayPicker value={weekdays} onChange={setWeekdays} />}
          </div>
          <div>
            <label className="label" htmlFor="rcat2">Zählt für</label>
            <select id="rcat2" className="input" value={categoryId} onChange={(e) => setCategoryId(e.target.value)}>
              {(categories.data ?? []).map((c) => <option key={c.id} value={c.id}>{c.name}</option>)}
            </select>
          </div>
        </>
      )}
      <button className="btn-primary w-full" disabled={!title.trim() || !filled.length || save.isPending}>{routine ? 'Speichern' : 'Routine anlegen'}</button>
    </form>
  )
}
