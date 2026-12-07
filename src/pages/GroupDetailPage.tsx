import { useState } from 'react'
import { Link, useNavigate, useParams } from 'react-router-dom'
import { ArrowLeft, Copy, LogOut, Plus, Share2 } from 'lucide-react'
import { useAuth } from '../lib/auth'
import { useCategories, useCompletionsSince, useDoneOneOffIds, useGroupMembers, useGroups, useLeaveGroup, useSetGroupCategory, useTasks } from '../lib/queries'
import { isDueOn, startOfWeek, toDateKey } from '../lib/schedule'
import { TaskRow } from '../components/TaskRow'
import { Sheet } from '../components/Sheet'
import { TaskForm } from '../components/TaskForm'
import { useToast } from '../components/Toast'
import { useTaskToggle } from '../lib/useTaskToggle'
import { GROUP_KIND_LABEL, type Task } from '../lib/types'
import { friendlyError } from '../lib/errors'

export default function GroupDetailPage() {
  const { id } = useParams<{ id: string }>()
  const uid = useAuth().session!.user.id
  const navigate = useNavigate()
  const toast = useToast()
  const today = new Date()
  const todayKey = toDateKey(today)
  const weekKey = toDateKey(startOfWeek(today))

  const groups = useGroups()
  const members = useGroupMembers(id)
  const tasks = useTasks()
  const categories = useCategories()
  const completions = useCompletionsSince(weekKey)
  const doneOneOff = useDoneOneOffIds()
  const setCategory = useSetGroupCategory()
  const leave = useLeaveGroup()
  const toggler = useTaskToggle()
  const [editing, setEditing] = useState<Task | null>(null)
  const [creating, setCreating] = useState(false)

  const group = groups.data?.find((g) => g.id === id)
  if (groups.isLoading) return <div className="h-40 animate-pulse rounded-2xl bg-panel" />
  if (!group) return <div className="card">Gruppe nicht gefunden. <Link to="/gruppen" className="text-brand underline">Zurück</Link></div>

  const nameOf = (userId: string | null) => members.data?.find((m) => m.user_id === userId)?.profiles?.display_name ?? 'Jemand'
  const me = members.data?.find((m) => m.user_id === uid)
  const groupTasks = (tasks.data ?? []).filter((t) => t.group_id === group.id)
  const weekCompletions = (completions.data ?? []).filter((c) => c.group_id === group.id)

  const todays = groupTasks
    .filter((t) => isDueOn(t, today))
    .map((t) => ({ task: t, doneToday: weekCompletions.find((c) => c.task_id === t.id && c.completed_on === todayKey) }))
    .filter((x) => !(x.task.recurrence === 'none' && !x.doneToday && doneOneOff.data?.has(x.task.id)))
    .sort((a, b) => Number(Boolean(a.doneToday)) - Number(Boolean(b.doneToday)))
  const others = groupTasks.filter((t) => !todays.some((x) => x.task.id === t.id) && !(t.recurrence === 'none' && doneOneOff.data?.has(t.id)))

  const board = (members.data ?? [])
    .map((m) => {
      const mine = weekCompletions.filter((c) => c.user_id === m.user_id)
      return { member: m, count: mine.length, xp: mine.reduce((s, c) => s + c.xp, 0) }
    })
    .sort((a, b) => b.count - a.count)
  const maxCount = Math.max(1, ...board.map((b) => b.count))

  async function share() {
    const text = `Komm in unsere Gruppe „${group!.name}“ bei Done. Einladungscode: ${group!.invite_code}`
    try {
      if (navigator.share) await navigator.share({ text })
      else { await navigator.clipboard.writeText(group!.invite_code); toast('Code kopiert') }
    } catch { /* Teilen abgebrochen */ }
  }

  async function onLeave() {
    if (!window.confirm(`„${group!.name}“ wirklich verlassen?`)) return
    try { await leave.mutateAsync(group!.id); navigate('/gruppen') } catch (err) { toast(friendlyError(err), 'error') }
  }

  return (
    <div className="space-y-4">
      <header className="flex items-center gap-2 pt-2">
        <Link to="/gruppen" className="rounded-lg p-1.5 hover:bg-panel" aria-label="Zurück"><ArrowLeft /></Link>
        <div>
          <h1 className="text-2xl font-black leading-tight">{group.name}</h1>
          <p className="text-sm text-muted">{GROUP_KIND_LABEL[group.kind]}</p>
        </div>
      </header>

      <div className="card flex items-center justify-between gap-3">
        <div>
          <p className="text-xs text-muted">Einladungscode</p>
          <p className="font-mono text-xl font-bold tracking-widest">{group.invite_code}</p>
        </div>
        <div className="flex gap-2">
          <button className="btn-ghost px-3" onClick={() => navigator.clipboard.writeText(group.invite_code).then(() => toast('Code kopiert'))} aria-label="Code kopieren"><Copy size={18} /></button>
          <button className="btn-primary px-3" onClick={share} aria-label="Einladen"><Share2 size={18} /></button>
        </div>
      </div>

      <section className="card">
        <h2 className="mb-3 font-bold">Diese Woche erledigt</h2>
        <div className="space-y-2.5">
          {board.map(({ member, count, xp }) => (
            <div key={member.user_id}>
              <div className="mb-1 flex justify-between text-sm">
                <span>{member.profiles?.display_name ?? 'Mitglied'}{member.user_id === uid && ' (du)'}</span>
                <span className="text-muted">{count} {count === 1 ? 'Aufgabe' : 'Aufgaben'} · {xp} XP</span>
              </div>
              <div className="h-2 overflow-hidden rounded-full bg-ink">
                <div className="h-full rounded-full bg-gradient-to-r from-brand to-brand-2" style={{ width: `${(count / maxCount) * 100}%` }} />
              </div>
            </div>
          ))}
        </div>
        <p className="mt-3 text-xs text-muted">Hier geht's um Überblick, nicht um Wettbewerb. Eure persönlichen Lebensbereiche bleiben privat.</p>
      </section>

      <section>
        <div className="mb-2 flex items-center justify-between">
          <h2 className="text-lg font-bold">Heute fällig</h2>
          <button className="btn-ghost px-3 py-1.5 text-sm" onClick={() => setCreating(true)}><Plus size={16} />Aufgabe</button>
        </div>
        {todays.length === 0 ? (
          <p className="card text-sm text-muted">Heute steht in dieser Gruppe nichts an.</p>
        ) : (
          <div className="space-y-2">
            {todays.map(({ task, doneToday }) => {
              const doneByMe = doneToday?.user_id === uid
              const blocked = Boolean(task.assignee_id && task.assignee_id !== uid)
              return (
                <TaskRow
                  key={task.id}
                  task={task}
                  done={Boolean(doneToday)}
                  doneBy={doneToday ? (doneByMe ? 'du' : nameOf(doneToday.user_id)) : null}
                  assigneeName={task.assignee_id ? nameOf(task.assignee_id) : null}
                  disabled={toggler.pending || blocked || (Boolean(doneToday) && !doneByMe)}
                  onToggle={() => toggler.toggle(task, todayKey, doneByMe)}
                  onOpen={() => setEditing(task)}
                />
              )
            })}
          </div>
        )}
      </section>

      {others.length > 0 && (
        <section>
          <h2 className="mb-2 text-lg font-bold">Weitere Aufgaben</h2>
          <div className="space-y-2">
            {others.map((task) => (
              <TaskRow key={task.id} task={task} done={false} assigneeName={task.assignee_id ? nameOf(task.assignee_id) : null} disabled onToggle={() => {}} onOpen={() => setEditing(task)} />
            ))}
          </div>
        </section>
      )}

      <section className="card space-y-3">
        <div>
          <label className="label" htmlFor="gcat">Meine XP aus dieser Gruppe zählen für</label>
          <select
            id="gcat"
            className="input"
            value={me?.category_id ?? ''}
            onChange={(e) => setCategory.mutate({ groupId: group.id, categoryId: e.target.value || null })}
          >
            <option value="">Keinen Bereich</option>
            {(categories.data ?? []).map((c) => <option key={c.id} value={c.id}>{c.icon} {c.name}</option>)}
          </select>
          <p className="mt-1 text-xs text-muted">Nur du siehst diese Zuordnung.</p>
        </div>
        <button className="btn-ghost w-full text-red-400" onClick={onLeave}><LogOut size={16} />Gruppe verlassen</button>
      </section>

      <Sheet open={creating || Boolean(editing)} onClose={() => { setCreating(false); setEditing(null) }} title={editing ? 'Aufgabe bearbeiten' : 'Neue Gruppenaufgabe'}>
        <TaskForm
          key={editing?.id ?? 'new'}
          task={editing ?? undefined}
          categories={categories.data ?? []}
          groups={groups.data ?? []}
          members={members.data ?? []}
          defaultGroupId={group.id}
          onDone={() => { setCreating(false); setEditing(null) }}
        />
      </Sheet>
    </div>
  )
}
