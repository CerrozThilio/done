import { useState } from 'react'
import { Link } from 'react-router-dom'
import { ChevronRight, Check, Plus, Target, X } from 'lucide-react'
import { formatAmount, goalPace, goalProgress, parseAmount, useGoalMutations } from '../lib/goals'
import { formatDueDate } from '../lib/schedule'
import { friendlyError } from '../lib/errors'
import type { Category, Goal } from '../lib/types'
import { DateField } from './DateField'
import { useToast } from './Toast'

export function GoalBar({ goal, color }: { goal: Goal; color: string }) {
  const p = goalProgress(goal)
  return (
    <div className="h-2.5 overflow-hidden rounded-full bg-fill-strong" role="progressbar" aria-label={goal.title} aria-valuemin={0} aria-valuemax={100} aria-valuenow={Math.round(p * 100)}>
      <div className="animate-grow-x h-full rounded-full" style={{ width: `${Math.max(p > 0 ? 3 : 0, p * 100)}%`, background: color }} />
    </div>
  )
}

export const goalStatus = (g: Goal) => g.by_steps
  ? `${formatAmount(g.current)} von ${formatAmount(g.target_value)} ${g.target_value === 1 ? 'Schritt' : 'Schritten'}`
  : g.kind === 'sum'
  ? `${formatAmount(g.current)} von ${formatAmount(g.target_value, g.unit)}`
  : `${formatAmount(g.current, g.unit)} · Ziel ${formatAmount(g.target_value, g.unit)}`

export function GoalCard({ goal, color, context, next }: { goal: Goal; color: string; context?: string; /** Titel des nächsten Schritts */ next?: string }) {
  const pace = goalPace(goal)
  return (
    <Link to={`/ziele/${goal.id}`} className="card block transition active:scale-[0.99]">
      <div className="flex items-start gap-3">
        <span className="grid h-9 w-9 shrink-0 place-items-center rounded-full text-white" style={{ background: goal.achieved_at ? 'var(--positive)' : color }}>
          {goal.achieved_at ? <Check size={18} strokeWidth={3} /> : <Target size={18} />}
        </span>
        <div className="min-w-0 flex-1">
          <p className="truncate text-[16px] font-semibold">{goal.title}</p>
          <p className="truncate text-[13px] text-muted">{[context, goal.achieved_at ? 'Geschafft' : goal.due_date ? `bis ${formatDueDate(goal.due_date)}` : null].filter(Boolean).join(' · ') || 'Ohne Termin'}</p>
        </div>
        <ChevronRight size={18} className="mt-1 shrink-0 text-muted" />
      </div>
      <div className="mt-3"><GoalBar goal={goal} color={goal.achieved_at ? 'var(--positive)' : color} /></div>
      <div className="mt-1.5 flex justify-between gap-3 text-[13px]">
        <span className="font-semibold tabular-nums">{goalStatus(goal)}</span>
        {pace != null && <span className="text-muted">noch rund {formatAmount(Number(pace.toFixed(pace < 10 ? 1 : 0)), goal.unit)} pro Woche</span>}
      </div>
      {next && !goal.achieved_at && <p className="mt-1.5 truncate text-[14px]"><span className="text-muted">Als Nächstes:</span> {next}</p>}
    </Link>
  )
}

type Way = 'steps' | Goal['kind']
const WAYS: { key: Way; label: string; hint: string }[] = [
  { key: 'steps', label: 'In Schritten', hint: 'Für alles, was man nach und nach schafft: Umzug, neuer Job, eine Reise. Auf Heute steht immer nur der nächste Schritt.' },
  { key: 'sum', label: 'Sammeln', hint: 'Jeder Beitrag zählt dazu: Kilometer, Bücher, gesparte Euro. Aufgaben können von selbst einzahlen.' },
  { key: 'level', label: 'Messwert', hint: 'Du trägst ab und zu deinen aktuellen Wert ein. Er darf steigen oder fallen, dein Bestwert bleibt.' },
]

/** Ziel anlegen oder bearbeiten. Was das Ziel ist, entscheidet immer die Person. */
export function GoalForm({ goal, groupId, categories, onDone }: { goal?: Goal; groupId?: string | null; categories: Category[]; onDone: (id?: string) => void }) {
  const toast = useToast()
  const { create, createSteps, update } = useGoalMutations()
  const de = (n: number) => String(n).replace('.', ',')
  const [title, setTitle] = useState(goal?.title ?? '')
  const [way, setWay] = useState<Way>(goal ? (goal.by_steps ? 'steps' : goal.kind) : 'steps')
  const kind: Goal['kind'] = way === 'level' ? 'level' : 'sum'
  const [steps, setSteps] = useState<string[]>(['', '', ''])
  const [unit, setUnit] = useState(goal?.unit ?? '')
  const [start, setStart] = useState(goal ? de(goal.start_value) : '')
  const [target, setTarget] = useState(goal ? de(goal.target_value) : '')
  const [dueDate, setDueDate] = useState(goal?.due_date ?? '')
  const [categoryId, setCategoryId] = useState(goal?.category_id ?? '')
  const shared = Boolean(goal ? goal.group_id : groupId)

  async function submit(e: React.FormEvent) {
    e.preventDefault()
    const common = { title: title.trim(), due_date: dueDate || null, category_id: shared ? null : categoryId || null }
    if (way === 'steps') {
      const list = steps.map((s) => s.trim()).filter(Boolean)
      if (!goal && !list.length) { toast('Schreib wenigstens den ersten Schritt auf.', 'error'); return }
      try {
        if (goal) { await update.mutateAsync({ id: goal.id, patch: common }); onDone() }
        else onDone(await createSteps.mutateAsync({ title: common.title, steps: list, dueDate: common.due_date, categoryId: common.category_id, groupId }))
      } catch (err) { toast(friendlyError(err), 'error') }
      return
    }
    const to = parseAmount(target)
    const from = start.trim() ? parseAmount(start) : 0
    if (to == null || from == null) { toast('Trag bitte Zahlen ein, zum Beispiel 500 oder 7,5.', 'error'); return }
    if (kind === 'sum' ? to <= from : to === from) { toast(kind === 'sum' ? 'Das Ziel muss größer sein als der Start.' : 'Start und Ziel sind gleich.', 'error'); return }
    const input = { ...common, unit: unit.trim(), start_value: from, target_value: to }
    try {
      if (goal) { await update.mutateAsync({ id: goal.id, patch: input }); onDone() }
      else onDone((await create.mutateAsync({ ...input, kind, group_id: groupId ?? null })).id)
    } catch (err) { toast(friendlyError(err), 'error') }
  }

  return (
    <form onSubmit={submit} className="space-y-5">
      <div>
        <label className="label" htmlFor="goal-title">{shared ? 'Was wollt ihr erreichen?' : 'Was willst du erreichen?'}</label>
        <input id="goal-title" className="input" value={title} onChange={(e) => setTitle(e.target.value)} maxLength={80} required autoFocus={!goal} placeholder={way === 'steps' ? 'z. B. Einen neuen Job finden' : way === 'sum' ? 'z. B. 500 km laufen' : 'z. B. 5 km unter 25 Minuten'} />
      </div>
      {!goal && (
        <div>
          <span className="label">Wie kommst du hin?</span>
          <div className="segmented grid-cols-3">
            {WAYS.map((w) => (
              <button key={w.key} type="button" aria-pressed={way === w.key} onClick={() => setWay(w.key)} className={`segment py-2 ${way === w.key ? 'segment-on' : ''}`}>{w.label}</button>
            ))}
          </div>
          <p className="mt-2 px-1 text-[13px] leading-snug text-muted">{WAYS.find((w) => w.key === way)!.hint}</p>
        </div>
      )}
      {!goal && way === 'steps' && (
        <div>
          <span className="label">Schritte</span>
          <div className="space-y-2">
            {steps.map((s, i) => (
              <div key={i} className="flex items-center gap-2">
                <input className="input min-w-0 flex-1" value={s} maxLength={120} aria-label={`Schritt ${i + 1}`} placeholder={i === 0 ? 'Der kleinste erste Schritt' : 'Und dann?'}
                  onChange={(e) => setSteps(steps.map((x, j) => (j === i ? e.target.value : x)))} />
                {steps.length > 1 && <button type="button" className="btn-icon shrink-0 text-muted" aria-label={`Schritt ${i + 1} entfernen`} onClick={() => setSteps(steps.filter((_, j) => j !== i))}><X size={16} /></button>}
              </div>
            ))}
          </div>
          {steps.length < 40 && <button type="button" className="mt-2 inline-flex items-center gap-1 px-1 text-[15px] font-semibold text-accent" onClick={() => setSteps([...steps, ''])}><Plus size={16} />Schritt</button>}
          <p className="mt-1 px-1 text-[13px] text-muted">Du musst noch nicht alle kennen. Weitere kommen später dazu.</p>
        </div>
      )}
      {way !== 'steps' && <div className="grid grid-cols-3 gap-2">
        <div>
          <label className="label" htmlFor="goal-start">Start</label>
          <input id="goal-start" className="input" inputMode="decimal" value={start} onChange={(e) => setStart(e.target.value)} placeholder="0" />
        </div>
        <div>
          <label className="label" htmlFor="goal-target">Ziel</label>
          <input id="goal-target" className="input" inputMode="decimal" value={target} onChange={(e) => setTarget(e.target.value)} placeholder={kind === 'sum' ? '500' : '25'} required />
        </div>
        <div>
          <label className="label" htmlFor="goal-unit">Einheit</label>
          <input id="goal-unit" className="input" value={unit} onChange={(e) => setUnit(e.target.value)} placeholder={kind === 'sum' ? 'km' : 'Min'} maxLength={16} />
        </div>
      </div>}
      <div>
        <span className="label">Bis wann?</span>
        <DateField value={dueDate} onChange={setDueDate} />
      </div>
      {!shared && (
        <div>
          <label className="label" htmlFor="goal-cat">Lebensbereich</label>
          <select id="goal-cat" className="input" value={categoryId} onChange={(e) => setCategoryId(e.target.value)}>
            <option value="">Keiner</option>
            {categories.map((c) => <option key={c.id} value={c.id}>{c.name}</option>)}
          </select>
        </div>
      )}
      <button className="btn-primary w-full" disabled={!title.trim() || (way !== 'steps' && !target.trim()) || create.isPending || createSteps.isPending || update.isPending}>
        {goal ? 'Speichern' : <><Plus size={18} strokeWidth={2.5} />Ziel anlegen</>}
      </button>
    </form>
  )
}
