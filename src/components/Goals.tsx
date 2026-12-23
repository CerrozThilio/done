import { useState } from 'react'
import { Link } from 'react-router-dom'
import { ChevronRight, Check, Plus, Target } from 'lucide-react'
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

export const goalStatus = (g: Goal) => g.kind === 'sum'
  ? `${formatAmount(g.current)} von ${formatAmount(g.target_value, g.unit)}`
  : `${formatAmount(g.current, g.unit)} · Ziel ${formatAmount(g.target_value, g.unit)}`

export function GoalCard({ goal, color, context }: { goal: Goal; color: string; context?: string }) {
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
    </Link>
  )
}

/** Ziel anlegen oder bearbeiten. Was das Ziel ist, entscheidet immer die Person. */
export function GoalForm({ goal, groupId, categories, onDone }: { goal?: Goal; groupId?: string | null; categories: Category[]; onDone: (id?: string) => void }) {
  const toast = useToast()
  const { create, update } = useGoalMutations()
  const de = (n: number) => String(n).replace('.', ',')
  const [title, setTitle] = useState(goal?.title ?? '')
  const [kind, setKind] = useState<Goal['kind']>(goal?.kind ?? 'sum')
  const [unit, setUnit] = useState(goal?.unit ?? '')
  const [start, setStart] = useState(goal ? de(goal.start_value) : '')
  const [target, setTarget] = useState(goal ? de(goal.target_value) : '')
  const [dueDate, setDueDate] = useState(goal?.due_date ?? '')
  const [categoryId, setCategoryId] = useState(goal?.category_id ?? '')
  const shared = Boolean(goal ? goal.group_id : groupId)

  async function submit(e: React.FormEvent) {
    e.preventDefault()
    const to = parseAmount(target)
    const from = start.trim() ? parseAmount(start) : 0
    if (to == null || from == null) { toast('Trag bitte Zahlen ein, zum Beispiel 500 oder 7,5.', 'error'); return }
    if (kind === 'sum' ? to <= from : to === from) { toast(kind === 'sum' ? 'Das Ziel muss größer sein als der Start.' : 'Start und Ziel sind gleich.', 'error'); return }
    const input = { title: title.trim(), unit: unit.trim(), start_value: from, target_value: to, due_date: dueDate || null, category_id: shared ? null : categoryId || null }
    try {
      if (goal) { await update.mutateAsync({ id: goal.id, patch: input }); onDone() }
      else onDone((await create.mutateAsync({ ...input, kind, group_id: groupId ?? null })).id)
    } catch (err) { toast(friendlyError(err), 'error') }
  }

  return (
    <form onSubmit={submit} className="space-y-5">
      <div>
        <label className="label" htmlFor="goal-title">{shared ? 'Was wollt ihr erreichen?' : 'Was willst du erreichen?'}</label>
        <input id="goal-title" className="input" value={title} onChange={(e) => setTitle(e.target.value)} maxLength={80} required autoFocus={!goal} placeholder={kind === 'sum' ? 'z. B. 500 km laufen' : 'z. B. 5 km unter 25 Minuten'} />
      </div>
      {!goal && (
        <div>
          <span className="label">Wie misst du es?</span>
          <div className="segmented grid-cols-2">
            <button type="button" aria-pressed={kind === 'sum'} onClick={() => setKind('sum')} className={`segment py-2 ${kind === 'sum' ? 'segment-on' : ''}`}>Sammeln</button>
            <button type="button" aria-pressed={kind === 'level'} onClick={() => setKind('level')} className={`segment py-2 ${kind === 'level' ? 'segment-on' : ''}`}>Stand verbessern</button>
          </div>
          <p className="mt-2 px-1 text-[13px] leading-snug text-muted">
            {kind === 'sum' ? 'Jeder Beitrag zählt dazu: Kilometer, Bücher, gesparte Euro. Aufgaben können von selbst einzahlen.' : 'Du trägst ab und zu deinen aktuellen Wert ein. Er darf steigen oder fallen, dein Bestwert bleibt.'}
          </p>
        </div>
      )}
      <div className="grid grid-cols-3 gap-2">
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
      </div>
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
      <button className="btn-primary w-full" disabled={!title.trim() || !target.trim() || create.isPending || update.isPending}>
        {goal ? 'Speichern' : <><Plus size={18} strokeWidth={2.5} />Ziel anlegen</>}
      </button>
    </form>
  )
}
