import { useState } from 'react'
import { Link, useNavigate, useParams } from 'react-router-dom'
import { ChevronLeft, ChevronRight, Copy, RefreshCw, Share, Sofa, UserMinus } from 'lucide-react'
import { IconTile } from '../components/IconTile'
import { KIND_STYLE } from '../lib/groupStyle'
import { useAuth } from '../lib/auth'
import { useCategories, useCompletionsSince, useDoneOneOffIds, useGroupAdmin, useGroupMembers, useGroups, useLeague, useLeaveGroup, useSetGroupCategory, useSetLeague, useTasks, useTaskTitles, useThanks } from '../lib/queries'
import { addDays, fromDateKey, startOfWeek, toDateKey } from '../lib/schedule'
import { dayItems } from '../lib/plan'
import { inviteUrl } from '../lib/invite'
import { useGoals } from '../lib/goals'
import { GoalCard, GoalForm } from '../components/Goals'
import { ThanksButton } from '../components/ThanksButton'
import { Switch } from '../components/Switch'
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
  const recentKey = toDateKey(addDays(today, -7))
  const completions = useCompletionsSince(recentKey)
  const doneOneOff = useDoneOneOffIds()
  const setCategory = useSetGroupCategory()
  const leave = useLeaveGroup()
  const toggler = useTaskToggle()
  const [editing, setEditing] = useState<Task | null>(null)
  const [creating, setCreating] = useState(false)
  const [addingGoal, setAddingGoal] = useState(false)
  const [managing, setManaging] = useState(false)
  const [allRecent, setAllRecent] = useState(false)
  const goals = useGoals()
  const thanks = useThanks(id && UUID_RE.test(id) ? id : undefined)
  const admin = useGroupAdmin()
  const setLeague = useSetLeague()
  const inLeague = Boolean(members.data?.find((m) => m.user_id === uid)?.league)
  const league = useLeague(id ?? '', inLeague, todayKey)
  const recent = (completions.data ?? []).filter((c) => c.group_id === id).sort((a, b) => b.created_at.localeCompare(a.created_at)).slice(0, allRecent ? 40 : 5)
  const titles = useTaskTitles(recent.map((c) => c.task_id))

  const group = groups.data?.find((g) => g.id === id)
  if (groups.isLoading) return <div className="glass mt-16 h-40 animate-pulse rounded-[22px]" />
  if (!group) return <div className="card">Gruppe nicht gefunden. <Link to="/gruppen" className="text-accent">Zurück</Link></div>

  const nameOf = (userId: string | null) => members.data?.find((m) => m.user_id === userId)?.profiles?.display_name ?? 'Jemand'
  const me = members.data?.find((m) => m.user_id === uid)
  const groupTasks = (tasks.data ?? []).filter((t) => t.group_id === group.id)
  const groupCompletions = (completions.data ?? []).filter((c) => c.group_id === group.id)
  const weekCompletions = groupCompletions.filter((c) => c.completed_on >= weekKey)
  const thanked = new Set((thanks.data ?? []).filter((t) => t.from_user === uid).map((t) => t.completion_id))
  const groupGoals = (goals.data ?? []).filter((g) => g.group_id === group.id)
  const isOwner = group.created_by === uid
  const link = inviteUrl(group.invite_code)

  const todays = dayItems(groupTasks, groupCompletions, doneOneOff.data ?? new Set(), today)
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
    try {
      if (navigator.share) await navigator.share({ text: `Komm in „${group!.name}“ bei Done:`, url: link })
      else await copyLink()
    } catch (err) {
      if (err instanceof DOMException && err.name === 'AbortError') return // Teilen abgebrochen
      toastCopyFailed()
    }
  }

  async function copyLink() {
    try {
      await navigator.clipboard.writeText(link)
      toast('Einladungslink kopiert')
    } catch { toastCopyFailed() }
  }

  function toastCopyFailed() { toast(`Kopieren ging nicht. Code: ${group!.invite_code}`, 'error') }

  async function onRotate() {
    if (!window.confirm('Neuen Einladungslink erstellen? Der bisherige Link und Code gelten dann nicht mehr.')) return
    try { await admin.rotate.mutateAsync(group!.id); toast('Neuer Einladungslink ist da') } catch (err) { toast(friendlyError(err), 'error') }
  }

  async function onRemove(userId: string) {
    if (!window.confirm(`${nameOf(userId)} aus „${group!.name}“ entfernen? Der Einladungslink wird dabei erneuert.`)) return
    try { await admin.remove.mutateAsync({ groupId: group!.id, userId }); toast(`${nameOf(userId)} ist nicht mehr dabei`) } catch (err) { toast(friendlyError(err), 'error') }
  }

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
          <button className="btn-icon h-10 w-10 text-accent" onClick={copyLink} aria-label="Einladungslink kopieren"><Copy size={18} /></button>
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
            {todays.map(({ task, doneToday, missed }) => {
              const doneByMe = doneToday?.user_id === uid
              const forOther = task.assignee_id && task.assignee_id !== uid ? nameOf(task.assignee_id) : null
              return (
                <TaskRow
                  key={task.id}
                  task={task}
                  done={Boolean(doneToday)}
                  doneBy={doneToday ? (doneByMe ? 'dir' : nameOf(doneToday.user_id)) : null}
                  assigneeName={task.assignee_id ? nameOf(task.assignee_id) : 'Alle'}
                  disabled={toggler.pending || (Boolean(doneToday) && !doneByMe)}
                  missed={missed}
                  onToggle={async () => {
                    const ok = await toggler.toggle(task, todayKey, doneByMe)
                    if (ok && forOther && !doneByMe) toast(`Für ${forOther} übernommen`)
                    return ok
                  }}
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

      <section>
        <div className="mb-2 flex items-baseline justify-between px-1">
          <h2 className="section-title">Gemeinsame Ziele</h2>
          <button className="text-[15px] font-semibold text-accent" onClick={() => setAddingGoal(true)}>Hinzufügen</button>
        </div>
        {groupGoals.length === 0 ? <p className="card text-[15px] text-muted">Worauf arbeitet ihr zusammen hin? Alle können beitragen.</p>
          : <div className="space-y-3">{groupGoals.map((g) => <GoalCard key={g.id} goal={g} color={style.color} />)}</div>}
      </section>

      {recent.length > 0 && (
        <section>
          <h2 className="section-title mb-2 px-1">Zuletzt erledigt</h2>
          <div className="glass divide-y divide-hairline overflow-hidden rounded-[22px]">
            {recent.map((c) => (
              <div key={c.id} className="flex items-center gap-3 px-4 py-2.5">
                <div className="min-w-0 flex-1">
                  <p className="truncate text-[16px]">{titles.data?.get(c.task_id)?.title ?? '…'}</p>
                  <p className="text-[13px] text-muted">{c.user_id === uid ? 'Du' : nameOf(c.user_id)} · {dayName(c.completed_on, today)}</p>
                </div>
                {c.user_id !== uid
                  ? <ThanksButton completionId={c.id} on={thanked.has(c.id)} name={nameOf(c.user_id)} />
                  : (thanks.data ?? []).some((t) => t.completion_id === c.id) && <span className="text-[13px] text-[#ff2d55]">Danke von {(thanks.data ?? []).filter((t) => t.completion_id === c.id).map((t) => nameOf(t.from_user)).join(', ')}</span>}
              </div>
            ))}
          </div>
          {!allRecent && groupCompletions.length > 5 && <button className="mt-2 w-full py-1 text-[14px] font-medium text-muted" onClick={() => setAllRecent(true)}>Mehr zeigen</button>}
        </section>
      )}

      <Link to={`/rueckblick?gruppe=${group.id}`} className="card flex items-center gap-3 py-3.5 transition active:scale-[0.99]">
        <Sofa size={22} className="shrink-0 text-accent" />
        <div className="min-w-0 flex-1"><p className="text-[16px] font-semibold">Unsere Woche</p><p className="text-[13px] text-muted">Zusammen zurückschauen und die nächste verteilen</p></div>
        <ChevronRight size={18} className="shrink-0 text-muted" />
      </Link>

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

      {(members.data?.length ?? 0) > 1 && (
        <section className="card">
          <div className="flex items-center gap-3">
            <div className="min-w-0 flex-1">
              <h2 className="text-[15px] font-semibold">Aktive Tage vergleichen</h2>
              <p className="text-[13px] leading-snug text-muted">Freiwillig. Wer mitmacht, sieht von den anderen, an wie vielen der letzten 28 Tage sie etwas erledigt haben. Alle deine Tage zählen, auch außerhalb dieser Gruppe. Was du machst, bleibt privat.</p>
            </div>
            <Switch checked={inLeague} label="Aktive Tage vergleichen" onChange={(on) => { if (!setLeague.isPending) setLeague.mutate({ groupId: group.id, on }, { onError: (e) => toast(friendlyError(e), 'error') }) }} />
          </div>
          {inLeague && league.data && (
            <div className="mt-4 space-y-2.5">
              {league.data.map((l) => (
                <div key={l.user_id} className="flex justify-between text-[16px]"><span>{l.user_id === uid ? 'Du' : nameOf(l.user_id)}</span><span className="font-semibold tabular-nums">{l.days} {l.days === 1 ? 'Tag' : 'Tage'}</span></div>
              ))}
              {league.data.length === 1 && <p className="text-[13px] text-muted">Noch macht sonst niemand mit.</p>}
            </div>
          )}
        </section>
      )}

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
          {isOwner && <button className="w-full px-4 py-3 text-left text-[16px]" onClick={() => setManaging(true)}>Mitglieder und Einladung verwalten</button>}
          <button className="w-full px-4 py-3 text-left text-[16px] text-danger" onClick={onLeave}>Gruppe verlassen</button>
        </div>
        <p className="mt-2 px-4 text-[13px] text-muted">Nur du siehst, in welchen Lebensbereich deine Gruppen-XP fließen.</p>
      </section>

      <Sheet open={addingGoal} onClose={() => setAddingGoal(false)} title="Gemeinsames Ziel">
        <GoalForm groupId={group.id} categories={categories.data ?? []} onDone={() => setAddingGoal(false)} />
      </Sheet>

      <Sheet open={managing} onClose={() => setManaging(false)} title="Verwalten">
        <div className="glass divide-y divide-hairline overflow-hidden rounded-[18px]">
          {board.map(({ member }) => (
            <div key={member.user_id} className="flex min-h-[52px] items-center gap-3 px-4 py-2">
              <span className="min-w-0 flex-1 truncate text-[16px]">{member.profiles?.display_name ?? 'Mitglied'}{member.user_id === uid && <span className="text-muted"> (du)</span>}</span>
              {member.user_id !== uid && <button className="btn-icon h-9 w-9 text-danger" aria-label={`${member.profiles?.display_name ?? 'Mitglied'} entfernen`} disabled={admin.remove.isPending} onClick={() => onRemove(member.user_id)}><UserMinus size={16} /></button>}
            </div>
          ))}
        </div>
        <button className="btn-ghost mt-4 w-full" onClick={onRotate} disabled={admin.rotate.isPending}><RefreshCw size={17} />Einladungslink erneuern</button>
      </Sheet>

      <Sheet open={creating || Boolean(editing)} onClose={() => { setCreating(false); setEditing(null) }} title={editing ? 'Aufgabe bearbeiten' : 'Neue Gruppenaufgabe'}>
        <TaskForm
          key={editing?.id ?? 'new'}
          task={editing ?? undefined}
          categories={categories.data ?? []}
          groups={groups.data ?? []}
          members={members.data ?? []}
          defaultGroupId={group.id}
          missed={todays.some((x) => x.task.id === editing?.id && x.missed)}
          onDone={() => { setCreating(false); setEditing(null) }}
        />
      </Sheet>
    </div>
  )
}

function dayName(key: string, today: Date): string {
  if (key === toDateKey(today)) return 'heute'
  if (key === toDateKey(addDays(today, -1))) return 'gestern'
  return fromDateKey(key).toLocaleDateString('de-DE', { weekday: 'long' })
}
