import { useState } from 'react'
import { Link, Navigate, useNavigate, useParams } from 'react-router-dom'
import { Check, ChevronLeft, ChevronRight, Pencil, Plus, Repeat, Trash2 } from 'lucide-react'
import { useAuth } from '../lib/auth'
import { useAllMembers, useCategories, useCompletionsSince, useDoneOneOffIds, useGroups, useRoutineTemplates, useSaveTask, useTasks } from '../lib/queries'
import { formatAmount, goalPace, parseAmount, useGoalMutations, useGoals } from '../lib/goals'
import { describeRecurrence, formatDueDate, fromDateKey, toDateKey } from '../lib/schedule'
import { friendlyError } from '../lib/errors'
import { GoalBar, GoalForm, goalStatus } from '../components/Goals'
import { Sheet } from '../components/Sheet'
import { TaskForm } from '../components/TaskForm'
import { useToast } from '../components/Toast'
import { areaColor, formatMinutes, iconFor, routinesForGoal } from '../lib/library'
import { useTaskToggle } from '../lib/useTaskToggle'
import type { Category, Goal, Group, GroupMember, Task } from '../lib/types'

export default function GoalPage() {
  const { id } = useParams()
  const uid = useAuth().session!.user.id
  const goals = useGoals()
  const tasks = useTasks()
  const categories = useCategories()
  const groups = useGroups()
  const members = useAllMembers()
  const { addEntry, removeEntry, update } = useGoalMutations()
  const toast = useToast()
  const navigate = useNavigate()
  const [value, setValue] = useState('')
  const [note, setNote] = useState('')
  const [editing, setEditing] = useState(false)

  const goal = goals.data?.find((g) => g.id === id)
  if (goals.isPending || (!goal && goals.isFetching)) return <div className="glass mt-16 h-40 animate-pulse rounded-[22px]" />
  if (!goal) return <Navigate to="/fortschritt?ansicht=ziele" replace />

  const cat = categories.data?.find((c) => c.id === goal.category_id)
  const group = groups.data?.find((g) => g.id === goal.group_id)
  const color = goal.achieved_at ? 'var(--positive)' : cat?.color ?? 'var(--accent)'
  const nameOf = (userId: string) => userId === uid ? 'Du' : members.data?.find((m) => m.user_id === userId)?.profiles?.display_name ?? 'Jemand'
  const linked = (tasks.data ?? []).filter((t) => t.goal_id === goal.id)
  const pace = goalPace(goal)

  async function add(e: React.FormEvent) {
    e.preventDefault()
    const n = parseAmount(value)
    if (n == null) { toast('Trag bitte eine Zahl ein.', 'error'); return }
    try { await addEntry.mutateAsync({ goalId: goal!.id, value: n, note }); setValue(''); setNote('') } catch (err) { toast(friendlyError(err), 'error') }
  }

  async function archive() {
    if (!window.confirm(goal!.group_id ? `„${goal!.title}“ für alle in der Gruppe beenden?` : `„${goal!.title}“ beenden? Es verschwindet aus deinen Zielen.`)) return
    try { await update.mutateAsync({ id: goal!.id, patch: { archived_at: new Date().toISOString() } }); navigate(group ? `/gruppen/${group.id}` : '/fortschritt?ansicht=ziele') } catch (err) { toast(friendlyError(err), 'error') }
  }

  return (
    <div className="space-y-5">
      <header className="pt-2">
        <Link to={group ? `/gruppen/${group.id}` : '/fortschritt?ansicht=ziele'} className="-ml-1.5 inline-flex items-center gap-0.5 text-[17px] text-accent"><ChevronLeft size={24} />{group?.name ?? 'Ziele'}</Link>
        <div className="mt-2 flex items-start justify-between gap-3">
          <h1 className="large-title min-w-0 [overflow-wrap:anywhere]">{goal.title}</h1>
          <button className="btn-icon mt-1 shrink-0" onClick={() => setEditing(true)} aria-label="Ziel bearbeiten"><Pencil size={16} /></button>
        </div>
        <p className="mt-1 text-[15px] text-muted">{[group ? 'Gemeinsames Ziel' : cat?.name, goal.due_date && `bis ${formatDueDate(goal.due_date)}`].filter(Boolean).join(' · ')}</p>
      </header>

      <section className="card">
        <p className="font-display text-[34px] font-semibold leading-none tracking-[-0.02em] tabular-nums">{goal.by_steps ? `${formatAmount(goal.current)} von ${formatAmount(goal.target_value)}` : formatAmount(goal.current, goal.unit)}</p>
        <p className="mb-3 mt-1.5 text-[14px] text-muted">{goal.achieved_at ? `Geschafft am ${new Date(goal.achieved_at).toLocaleDateString('de-DE', { day: 'numeric', month: 'long' })}` : goal.by_steps ? 'Schritten geschafft' : goalStatus(goal)}</p>
        <GoalBar goal={goal} color={color} />
        {pace != null && <p className="mt-2 text-[14px] text-muted">Noch rund {formatAmount(Number(pace.toFixed(pace < 10 ? 1 : 0)), goal.unit)} pro Woche bis zu deinem Termin.</p>}
        {goal.best != null && <p className="mt-2 text-[14px]">Bestwert: <span className="font-semibold">{formatAmount(goal.best, goal.unit)}</span></p>}
      </section>

      {goal.by_steps && <GoalSteps goal={goal} tasks={linked} color={color} categories={categories.data ?? []} groups={groups.data ?? []} members={members.data ?? []} />}

      {!goal.by_steps && <form onSubmit={add} className="card space-y-2.5">
        <h2 className="text-[17px] font-semibold">{goal.kind === 'sum' ? 'Beitrag eintragen' : 'Aktuellen Wert eintragen'}</h2>
        <div className="flex gap-2">
          <input className="input w-28" inputMode="decimal" value={value} onChange={(e) => setValue(e.target.value)} placeholder={goal.unit || 'Zahl'} aria-label={goal.kind === 'sum' ? 'Beitrag' : 'Wert'} />
          <input className="input min-w-0 flex-1" value={note} onChange={(e) => setNote(e.target.value)} placeholder="Notiz (optional)" aria-label="Notiz" maxLength={200} />
        </div>
        <button className="btn-primary w-full" disabled={!value.trim() || addEntry.isPending}>Eintragen</button>
      </form>}

      {group && goal.kind === 'sum' && goal.by_user.length > 0 && (
        <section className="card">
          <h2 className="mb-3 text-[17px] font-semibold">Wer was beigetragen hat</h2>
          <div className="space-y-2">
            {[...goal.by_user].sort((a, b) => nameOf(a.user_id).localeCompare(nameOf(b.user_id), 'de')).map((b) => (
              <p key={b.user_id} className="flex justify-between text-[15px]"><span>{nameOf(b.user_id)}</span><span className="font-semibold tabular-nums">{formatAmount(b.value, goal.unit)}</span></p>
            ))}
          </div>
        </section>
      )}

      {goal.kind === 'sum' && !goal.by_steps && (
        <section>
          <h2 className="label">Zahlt von selbst ein</h2>
          {linked.length === 0 ? (
            <p className="card text-[15px] leading-snug text-muted">Noch keine Aufgabe. Wähle beim Anlegen oder Bearbeiten einer Aufgabe unter „Zahlt ein auf“ dieses Ziel, dann zählt jeder Haken mit.</p>
          ) : (
            <div className="glass divide-y divide-hairline overflow-hidden rounded-[22px]">
              {linked.map((t) => (
                <div key={t.id} className="flex items-center gap-3 px-4 py-3">
                  <Repeat size={16} className="shrink-0 text-muted" />
                  <span className="min-w-0 flex-1"><span className="block truncate text-[16px]">{t.title}</span><span className="text-[13px] text-muted">{describeRecurrence(t)}</span></span>
                  <span className="text-[13px] font-semibold tabular-nums">+{formatAmount(t.goal_amount, goal.unit)}</span>
                </div>
              ))}
            </div>
          )}
        </section>
      )}

      {!goal.achieved_at && <HelpfulRoutines title={goal.title} area={cat?.name} steps={linked.map((t) => t.title)} />}

      {!goal.by_steps && goal.entries.length > 0 && (
        <section>
          <h2 className="label">Verlauf</h2>
          <div className="glass divide-y divide-hairline overflow-hidden rounded-[22px]">
            {goal.entries.map((e) => (
              <div key={e.id} className="flex min-h-[52px] items-center gap-3 px-4 py-2">
                <div className="min-w-0 flex-1">
                  <p className="text-[15px] font-semibold tabular-nums">{goal.kind === 'sum' && e.value > 0 ? '+' : ''}{formatAmount(e.value, goal.unit)}</p>
                  <p className="truncate text-[13px] text-muted">{[fromDateKey(e.entry_date).toLocaleDateString('de-DE', { day: 'numeric', month: 'long' }), group && nameOf(e.user_id), e.completion_id ? 'über eine Aufgabe' : e.note].filter(Boolean).join(' · ')}</p>
                </div>
                {e.user_id === uid && !e.completion_id && (
                  <button className="btn-icon h-8 w-8 text-muted" aria-label="Eintrag löschen" disabled={removeEntry.isPending}
                    onClick={() => removeEntry.mutate(e.id, { onError: (err) => toast(friendlyError(err), 'error') })}><Trash2 size={15} /></button>
                )}
              </div>
            ))}
          </div>
        </section>
      )}

      <button className="w-full py-2 text-[15px] text-muted" onClick={archive}>Ziel beenden</button>

      <Sheet open={editing} onClose={() => setEditing(false)} title="Ziel bearbeiten">
        {editing && <GoalForm goal={goal} categories={categories.data ?? []} onDone={() => setEditing(false)} />}
      </Sheet>
    </div>
  )
}

/** Schritte abhaken, ergänzen, bearbeiten. Die Reihenfolge ist ein Vorschlag, abhaken geht immer. */
function GoalSteps({ goal, tasks, color, categories, groups, members }: { goal: Goal; tasks: Task[]; color: string; categories: Category[]; groups: Group[]; members: GroupMember[] }) {
  const uid = useAuth().session!.user.id
  const toast = useToast()
  const save = useSaveTask()
  const toggler = useTaskToggle()
  const todayKey = toDateKey(new Date())
  const doneIds = useDoneOneOffIds()
  const todays = useCompletionsSince(todayKey)
  const [title, setTitle] = useState('')
  const [editing, setEditing] = useState<Task | null>(null)
  const steps = tasks.filter((t) => t.step_order != null).sort((a, b) => a.step_order! - b.step_order!)
  const next = steps.find((t) => !doneIds.data?.has(t.id))

  async function add(e: React.FormEvent) {
    e.preventDefault()
    if (!title.trim()) return
    try {
      await save.mutateAsync({ input: {
        title: title.trim(), difficulty: 'medium', recurrence: 'none', weekdays: [], due_date: null,
        category_id: goal.category_id, group_id: goal.group_id, assignee_id: null, goal_id: goal.id,
      } })
      setTitle('')
    } catch (err) { toast(friendlyError(err), 'error') }
  }

  return (
    <section>
      <h2 className="label">Schritte</h2>
      <div className="glass divide-y divide-hairline overflow-hidden rounded-[22px]">
        {steps.map((t) => {
          const done = Boolean(doneIds.data?.has(t.id))
          const mineToday = todays.data?.some((c) => c.task_id === t.id && c.user_id === uid && c.completed_on === todayKey)
          return (
            <div key={t.id} className="flex items-center gap-1 pr-4">
              <button className="grid h-[52px] w-14 shrink-0 place-items-center" aria-label={`${t.title} ${done ? 'wieder öffnen' : 'abhaken'}`} aria-pressed={done}
                disabled={!doneIds.data || toggler.pending || (done && !mineToday)} onClick={() => toggler.toggle(t, todayKey, done)}>
                <span className={`grid h-[26px] w-[26px] place-items-center rounded-full border-2 transition ${done ? 'border-transparent text-white' : ''}`}
                  style={done ? { background: color } : { borderColor: t === next ? color : 'var(--fill-strong)' }}>{done && <Check size={15} strokeWidth={3} />}</span>
              </button>
              <button className="min-w-0 flex-1 py-3 text-left" onClick={() => setEditing(t)}>
                <span className={`block text-[16px] leading-snug [overflow-wrap:anywhere] ${done ? 'text-muted line-through' : t === next ? 'font-semibold' : ''}`}>{t.title}</span>
                {(t === next || (!done && t.due_date)) && <span className="text-[13px] text-muted">{[t === next && 'Als Nächstes', t.due_date && formatDueDate(t.due_date)].filter(Boolean).join(' · ')}</span>}
                {t === next && t.note && <span className="mt-1 block text-[14px] leading-snug text-muted [overflow-wrap:anywhere]">{t.note}</span>}
              </button>
            </div>
          )
        })}
        <form onSubmit={add} className="flex items-center gap-1 pr-3">
          <span className="grid h-[52px] w-14 shrink-0 place-items-center text-muted"><Plus size={20} /></span>
          <input className="min-w-0 flex-1 bg-transparent py-3 text-[16px] outline-none placeholder:text-muted" value={title} onChange={(e) => setTitle(e.target.value)} placeholder="Schritt hinzufügen" aria-label="Schritt hinzufügen" maxLength={120} enterKeyHint="done" />
          {title.trim() && <button className="text-[15px] font-semibold text-accent" disabled={save.isPending}>Hinzufügen</button>}
        </form>
      </div>
      <p className="mt-2 px-1 text-[13px] text-muted">Auf Heute steht immer nur der nächste Schritt.</p>
      <Sheet open={Boolean(editing)} onClose={() => setEditing(null)} title="Schritt bearbeiten">
        {editing && <TaskForm key={editing.id} task={editing} categories={categories} groups={groups} members={members} onDone={() => setEditing(null)} />}
      </Sheet>
    </section>
  )
}

/** Routinen aus der Bibliothek, die zum Ziel passen: ein Angebot, keine Empfehlung */
function HelpfulRoutines({ title, area, steps }: { title: string; area?: string; steps: string[] }) {
  const templates = useRoutineTemplates()
  const list = routinesForGoal(templates.data ?? [], title, area, steps)
  if (!list.length) return null
  return (
    <section>
      <h2 className="label">Routinen, die dazu passen</h2>
      <div className="glass divide-y divide-hairline overflow-hidden rounded-[22px]">
        {list.map((t) => {
          const Icon = iconFor(t.icon)
          const c = areaColor(t.suggested_category)
          return (
            <Link key={t.id} to={`/entdecken?vorlage=${t.slug}`} className="flex items-center gap-3 px-4 py-3">
              <span className="grid h-10 w-10 shrink-0 place-items-center rounded-[13px]" style={{ background: `${c}1c`, color: c }}><Icon size={20} /></span>
              <span className="min-w-0 flex-1"><span className="block truncate text-[16px] font-medium">{t.title}</span><span className="text-[13px] text-muted">{[formatMinutes(t.duration_min ?? 5), describeRecurrence(t)].join(' · ')}</span></span>
              <ChevronRight size={18} className="shrink-0 text-muted" />
            </Link>
          )
        })}
      </div>
    </section>
  )
}
