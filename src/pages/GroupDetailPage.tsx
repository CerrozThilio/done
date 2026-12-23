import { useState } from 'react'
import { Link, useNavigate, useParams } from 'react-router-dom'
import { ChevronLeft, Copy, Share } from 'lucide-react'
import { IconTile } from '../components/IconTile'
import { KIND_STYLE } from '../lib/groupStyle'
import { useAuth } from '../lib/auth'
import { useCategories, useCompletionsSince, useDoneOneOffIds, useGroupMembers, useGroups, useLeaveGroup, useSetGroupCategory, useTasks } from '../lib/queries'
import { isDueOn, startOfWeek, toDateKey } from '../lib/schedule'
import { TaskList, TaskRow } from '../components/TaskRow'
import { Sheet } from '../components/Sheet'
import { TaskForm } from '../components/TaskForm'
import { useToast } from '../components/Toast'
import { useTaskToggle } from '../lib/useTaskToggle'
import { GROUP_KIND_LABEL, type Task } from '../lib/types'
import { friendlyError } from '../lib/errors'

const UUID_RE = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i

export default function GroupDetailPage() {
  const { id } = useParams<{ id: string }>()
  const uid = useAuth().session!.user.id
  const navigate = useNavigate()
  const toast = useToast()
  const today = new Date()
  const todayKey = toDateKey(today)
  const weekKey = toDateKey(startOfWeek(today))

  const groups = useGroups()
  const members = useGroupMembers(id && UUID_RE.test(id) ? id : undefined)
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
  if (groups.isLoading) return <div className="glass mt-16 h-40 animate-pulse rounded-[22px]" />
  if (!group) return <div className="card">Gruppe nicht gefunden. <Link to="/gruppen" className="text-accent">Zurück</Link></div>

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
    // Feste Reihenfolge nach Name, nicht nach Anzahl: Überblick, keine Rangliste
    .sort((a, b) => (a.member.profiles?.display_name ?? '').localeCompare(b.member.profiles?.display_name ?? '', 'de'))
  const maxCount = Math.max(1, ...board.map((b) => b.count))

  async function share() {
    const text = `Komm in unsere Gruppe „${group!.name}“ bei Done. Einladungscode: ${group!.invite_code}`
    try {
      if (navigator.share) await navigator.share({ text })
      else await copyCode()
    } catch (err) {
      if (err instanceof DOMException && err.name === 'AbortError') return // Teilen abgebrochen
      toastCopyFailed()
    }
  }

  async function copyCode() {
    try {
      await navigator.clipboard.writeText(group!.invite_code)
      toast('Code kopiert')
    } catch { toastCopyFailed() }
  }

  function toastCopyFailed() { toast(`Kopieren ging nicht. Code: ${group!.invite_code}`, 'error') }

  async function onLeave() {
    if (!window.confirm(`„${group!.name}“ wirklich verlassen?`)) return
    try { await leave.mutateAsync(group!.id); navigate('/gruppen') } catch (err) { toast(friendlyError(err), 'error') }
  }

  const style = KIND_STYLE[group.kind]

  return (
    <div className="space-y-5">
      <header className="pt-2">
        <Link to="/gruppen" className="-ml-1.5 inline-flex items-center gap-0.5 text-[17px] text-accent"><ChevronLeft size={24} />Gemeinsam</Link>
        <div className="mt-2 flex items-center gap-3">
          <IconTile icon={style.icon} color={style.color} size={44} />
          <div className="min-w-0">
            <h1 className="large-title truncate">{group.name}</h1>
          </div>
        </div>
        <p className="mt-1 text-[15px] text-muted">{GROUP_KIND_LABEL[group.kind]} · {members.data?.length ?? 0} {members.data?.length === 1 ? 'Mitglied' : 'Mitglieder'}</p>
      </header>

      <section className="card flex items-center justify-between gap-3">
        <div>
          <p className="text-[13px] text-muted">Einladungscode</p>
          <p className="font-mono text-[22px] font-semibold tracking-[0.2em]">{group.invite_code}</p>
        </div>
        <div className="flex gap-2">
          <button className="btn-icon h-10 w-10 text-accent" onClick={copyCode} aria-label="Code kopieren"><Copy size={18} /></button>
          <button className="btn-primary h-10 px-4 py-0 text-[15px]" onClick={share}><Share size={16} />Einladen</button>
        </div>
      </section>

      <section>
        <div className="mb-2 flex items-baseline justify-between px-1">
          <h2 className="section-title">Heute fällig</h2>
          <button className="text-[15px] font-semibold text-accent" onClick={() => setCreating(true)}>Hinzufügen</button>
        </div>
        {todays.length === 0 ? (
          <p className="card text-[15px] text-muted">Heute steht hier nichts an.</p>
        ) : (
          <TaskList>
            {todays.map(({ task, doneToday }) => {
              const doneByMe = doneToday?.user_id === uid
              const blocked = Boolean(task.assignee_id && task.assignee_id !== uid)
              return (
                <TaskRow
                  key={task.id}
                  task={task}
                  done={Boolean(doneToday)}
                  doneBy={doneToday ? (doneByMe ? 'dir' : nameOf(doneToday.user_id)) : null}
                  assigneeName={task.assignee_id ? nameOf(task.assignee_id) : 'Alle'}
                  disabled={toggler.pending || blocked || (Boolean(doneToday) && !doneByMe)}
                  onToggle={() => toggler.toggle(task, todayKey, doneByMe)}
                  onOpen={() => setEditing(task)}
                />
              )
            })}
          </TaskList>
        )}
      </section>

      {others.length > 0 && (
        <section>
          <h2 className="section-title px-1">Nicht heute dran</h2>
          <p className="mb-2 px-1 text-[13px] text-muted">Abhaken geht, sobald sie fällig sind. Tippen zum Bearbeiten.</p>
          <TaskList>
            {others.map((task) => (
              <TaskRow key={task.id} task={task} done={false} assigneeName={task.assignee_id ? nameOf(task.assignee_id) : 'Alle'} disabled onToggle={() => {}} onOpen={() => setEditing(task)} />
            ))}
          </TaskList>
        </section>
      )}

      <section className="card">
        <h2 className="text-[15px] font-semibold">Diese Woche erledigt</h2>
        <p className="mb-4 text-[13px] text-muted">Überblick, kein Wettbewerb.</p>
        <div className="space-y-3.5">
          {board.map(({ member, count, xp }) => (
            <div key={member.user_id}>
              <div className="mb-1.5 flex justify-between text-[15px]">
                <span className="font-medium">{member.profiles?.display_name ?? 'Mitglied'}{member.user_id === uid && <span className="text-muted"> (du)</span>}</span>
                <span className="text-muted tabular-nums">{count} · <span className="text-xp">{xp} XP</span></span>
              </div>
              <div className="h-1.5 overflow-hidden rounded-full bg-fill">
                <div className="h-full rounded-full bg-accent transition-all duration-700" style={{ width: `${(count / maxCount) * 100}%` }} />
              </div>
            </div>
          ))}
        </div>
      </section>

      <section>
        <h2 className="label">Deine Einstellungen</h2>
        <div className="glass divide-y divide-hairline overflow-hidden rounded-[22px]">
          <label className="flex items-center justify-between gap-3 px-4 py-3" htmlFor="gcat">
            <span className="text-[16px]">XP zählen für</span>
            <select
              id="gcat"
              className="max-w-[55%] appearance-none bg-transparent text-right text-[16px] text-muted outline-none"
              value={me?.category_id ?? ''}
              onChange={(e) => setCategory.mutate({ groupId: group.id, categoryId: e.target.value || null })}
            >
              <option value="">Keinen Bereich</option>
              {(categories.data ?? []).map((c) => <option key={c.id} value={c.id}>{c.name}</option>)}
            </select>
          </label>
          <button className="w-full px-4 py-3 text-left text-[16px] text-danger" onClick={onLeave}>Gruppe verlassen</button>
        </div>
        <p className="mt-2 px-4 text-[13px] text-muted">Nur du siehst, in welchen Lebensbereich deine Gruppen-XP fließen.</p>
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
