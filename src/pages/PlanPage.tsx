import { useState } from 'react'
import { Link, useNavigate, useSearchParams } from 'react-router-dom'
import { ChevronLeft, ChevronRight, Play } from 'lucide-react'
import { useAuth } from '../lib/auth'
import { useAllMembers, useCategories, useDoneOneOffIds, useGroups, useRoutines, useTasks } from '../lib/queries'
import { plannedDate, recurring, upcoming } from '../lib/plan'
import { describeRecurrence, formatDueDate, toDateKey } from '../lib/schedule'
import { XP_BY_DIFFICULTY } from '../lib/xp'
import { Sheet } from '../components/Sheet'
import { TaskForm } from '../components/TaskForm'
import { DayCalendar } from '../components/DayCalendar'
import type { Task } from '../lib/types'

type View = 'kalender' | 'anstehend' | 'wiederkehrend'

/** Tage einteilen (Kalender), dazu Anstehendes und Wiederkehrendes als Listen */
export default function PlanPage() {
  const uid = useAuth().session!.user.id
  const tasks = useTasks()
  const doneOneOff = useDoneOneOffIds()
  const categories = useCategories()
  const groups = useGroups()
  const members = useAllMembers()
  const routines = useRoutines()
  const navigate = useNavigate()
  const [params, setParams] = useSearchParams()
  const asked = params.get('ansicht')
  const view: View = asked === 'anstehend' || asked === 'wiederkehrend' ? asked : 'kalender'
  const setView = (v: View) => setParams(v === 'kalender' ? {} : { ansicht: v }, { replace: true })
  const [editing, setEditing] = useState<Task | null>(null)

  const all = tasks.data ?? []
  const soon = upcoming(all, uid, doneOneOff.data ?? new Set())
  const rep = recurring(all, uid)
  const soonCount = soon.tomorrow.length + soon.week.length + soon.later.length + soon.undated.length
  const catById = new Map((categories.data ?? []).map((c) => [c.id, c]))
  const groupById = new Map((groups.data ?? []).map((g) => [g.id, g]))
  const nameById = new Map((members.data ?? []).map((m) => [m.user_id, m.profiles?.display_name ?? 'Jemand']))
  const routineIds = new Set((routines.data ?? []).map((r) => r.id))

  function meta(t: Task, when?: string) {
    const parts: string[] = []
    if (when) parts.push(when)
    const group = t.group_id ? groupById.get(t.group_id) : null
    if (group) parts.push(t.assignee_id && t.assignee_id !== uid ? `${group.name} · ${nameById.get(t.assignee_id)}` : group.name)
    else if (t.category_id && catById.get(t.category_id)) parts.push(catById.get(t.category_id)!.name)
    return parts.join(' · ')
  }

  const today = toDateKey(new Date())
  const when = (t: Task) => [formatDueDate(plannedDate(t, today)!), t.recurrence === 'none' ? null : describeRecurrence(t)].filter(Boolean).join(' · ')

  function rows(items: Task[], when?: (t: Task) => string | undefined) {
    return (
      <div className="glass divide-y divide-hairline overflow-hidden rounded-[22px]">
        {items.map((t) => {
          const cat = t.category_id ? catById.get(t.category_id) : null
          const playable = t.routine_id && routineIds.has(t.routine_id)
          return (
            <div key={t.id} className="flex items-center gap-3 px-4 py-3">
              <span className="h-2.5 w-2.5 shrink-0 rounded-full" style={{ background: cat?.color ?? 'var(--fill-strong)' }} />
              <button onClick={() => setEditing(t)} className="min-w-0 flex-1 text-left">
                <p className="truncate text-[16px]">{t.title}</p>
                <p className="truncate text-[13px] text-muted">{meta(t, when?.(t))}</p>
              </button>
              {playable ? (
                <button onClick={() => navigate(`/spielen/${t.routine_id}`)} aria-label={`${t.title} starten`} className="btn-icon h-9 w-9 text-accent"><Play size={15} fill="currentColor" /></button>
              ) : (
                <span className="text-[13px] font-semibold text-xp">+{XP_BY_DIFFICULTY[t.difficulty]}</span>
              )}
            </div>
          )
        })}
      </div>
    )
  }

  const block = (title: string, items: Task[], when?: (t: Task) => string | undefined) =>
    items.length === 0 ? null : (
      <section>
        <h2 className="label">{title}</h2>
        {rows(items, when)}
      </section>
    )

  return (
    <div className="space-y-4">
      <header className="pt-1">
        <div className="flex items-center gap-2">
          <Link to="/" aria-label="Zurück zu Heute" className="-ml-2 grid h-10 w-8 place-items-center text-accent"><ChevronLeft size={26} /></Link>
          <h1 className="large-title">Planen</h1>
        </div>
      </header>

      <div className="segmented grid-cols-3" role="tablist" aria-label="Ansicht">
        {([['kalender', 'Kalender'], ['anstehend', 'Anstehend'], ['wiederkehrend', 'Wiederkehrend']] as const).map(([key, label]) => (
          <button key={key} role="tab" aria-selected={view === key} onClick={() => setView(key)} className={`segment px-1 py-2 ${view === key ? 'segment-on' : ''}`}>{label}</button>
        ))}
      </div>

      {view === 'kalender' ? <DayCalendar /> : tasks.isLoading ? (
        <div className="glass h-40 animate-pulse rounded-[22px]" />
      ) : view === 'anstehend' ? (
        soonCount === 0 ? (
          <Empty text="Nichts geplant. Gib einer Aufgabe ein Datum, dann taucht sie hier auf." />
        ) : (
          <>
            {block('Morgen', soon.tomorrow, (t) => (t.recurrence === 'none' ? undefined : describeRecurrence(t)))}
            {block('Nächste 7 Tage', soon.week, when)}
            {block('Später', soon.later, when)}
            {block('Ohne Datum', soon.undated)}
            {soon.undated.length > 0 && <p className="-mt-3 px-4 text-[13px] text-muted">Aufgaben ohne Datum stehen auch auf Heute, bis sie erledigt sind.</p>}
          </>
        )
      ) : rep.routines.length + rep.habits.length === 0 ? (
        <Empty text="Noch nichts Wiederkehrendes. Hol dir eine Routine aus Entdecken oder gib einer Aufgabe einen Rhythmus." link />
      ) : (
        <>
          {block('Routinen', rep.routines, describeRecurrence)}
          {block('Gewohnheiten und Aufgaben', rep.habits, describeRecurrence)}
          <p className="-mt-2 px-4 text-[13px] text-muted">Tippe auf einen Eintrag, um Rhythmus, Bereich oder Aufwand zu ändern.</p>
        </>
      )}

      <Sheet open={Boolean(editing)} onClose={() => setEditing(null)} title="Aufgabe bearbeiten">
        {editing && (
          <TaskForm key={editing.id} task={editing} categories={categories.data ?? []} groups={groups.data ?? []} members={members.data ?? []} onDone={() => setEditing(null)} />
        )}
      </Sheet>
    </div>
  )
}

function Empty({ text, link }: { text: string; link?: boolean }) {
  return (
    <div className="card py-7 text-center">
      <p className="mx-auto max-w-72 text-[15px] text-muted">{text}</p>
      {link && <Link to="/entdecken" className="mt-3 inline-flex items-center text-[15px] font-semibold text-accent">Zu Entdecken<ChevronRight size={16} /></Link>}
    </div>
  )
}
