import { useMemo, useState } from 'react'
import { Plus } from 'lucide-react'
import { useAuth } from '../lib/auth'
import { useAllMembers, useCategories, useCompletionsSince, useDoneOneOffIds, useGroups, useProfile, useTasks, useTotalXP } from '../lib/queries'
import { isDueOn, isoWeekday, startOfWeek, toDateKey, WEEKDAY_SHORT } from '../lib/schedule'
import { LevelCard } from '../components/LevelCard'
import { LifeRadar } from '../components/LifeRadar'
import { TaskRow } from '../components/TaskRow'
import { Sheet } from '../components/Sheet'
import { TaskForm } from '../components/TaskForm'
import { useTaskToggle } from '../lib/useTaskToggle'
import type { Task } from '../lib/types'

function greeting() {
  const h = new Date().getHours()
  if (h < 11) return 'Guten Morgen'
  if (h < 17) return 'Hey'
  return 'Guten Abend'
}

export default function TodayPage() {
  const uid = useAuth().session!.user.id
  const today = new Date()
  const todayKey = toDateKey(today)
  const radarFrom = useMemo(() => { const d = new Date(); d.setDate(d.getDate() - 30); return toDateKey(d) }, [])

  const profile = useProfile()
  const categories = useCategories()
  const tasks = useTasks()
  const groups = useGroups()
  const members = useAllMembers()
  const completions = useCompletionsSince(radarFrom)
  const doneOneOff = useDoneOneOffIds()
  const totalXP = useTotalXP()
  const toggler = useTaskToggle()

  const [editing, setEditing] = useState<Task | null>(null)
  const [creating, setCreating] = useState(false)

  const catById = new Map((categories.data ?? []).map((c) => [c.id, c]))
  const groupById = new Map((groups.data ?? []).map((g) => [g.id, g]))
  const nameById = new Map((members.data ?? []).map((m) => [m.user_id, m.profiles?.display_name ?? 'Jemand']))

  const todayCompletions = (completions.data ?? []).filter((c) => c.completed_on === todayKey)

  const list = (tasks.data ?? [])
    .filter((t) => (t.group_id ? !t.assignee_id || t.assignee_id === uid : t.created_by === uid))
    .filter((t) => isDueOn(t, today))
    .map((t) => {
      const doneToday = todayCompletions.find((c) => c.task_id === t.id)
      const doneEarlier = t.recurrence === 'none' && !doneToday && doneOneOff.data?.has(t.id)
      return { task: t, doneToday, hidden: doneEarlier }
    })
    .filter((x) => !x.hidden)
    .sort((a, b) => Number(Boolean(a.doneToday)) - Number(Boolean(b.doneToday)))

  const open = list.filter((x) => !x.doneToday).length
  const xpToday = todayCompletions.filter((c) => c.user_id === uid).reduce((s, c) => s + c.xp, 0)

  const weekStart = startOfWeek(today)
  const activeDays = new Set(
    (completions.data ?? []).filter((c) => c.user_id === uid && c.completed_on >= toDateKey(weekStart)).map((c) => c.completed_on),
  )

  const loading = tasks.isLoading || categories.isLoading || profile.isLoading

  return (
    <div className="space-y-4">
      <header className="pt-2">
        <p className="text-muted">{greeting()},</p>
        <h1 className="text-2xl font-black">{profile.data?.display_name ?? '…'} 👋</h1>
      </header>

      <LevelCard totalXP={totalXP.data ?? 0} name={profile.data?.display_name ?? ''} />

      <div className="card flex items-center justify-between">
        <div>
          <p className="text-sm text-muted">Diese Woche</p>
          <p className="font-semibold">{activeDays.size === 0 ? 'Neue Woche, neue XP' : `An ${activeDays.size} ${activeDays.size === 1 ? 'Tag' : 'Tagen'} aktiv`}</p>
        </div>
        <div className="flex gap-1.5" aria-label="Aktive Tage dieser Woche">
          {WEEKDAY_SHORT.map((label, i) => {
            const d = new Date(weekStart); d.setDate(d.getDate() + i)
            const key = toDateKey(d)
            const active = activeDays.has(key)
            const isToday = i + 1 === isoWeekday(today)
            return (
              <div key={label} className="flex flex-col items-center gap-1">
                <div className={`h-6 w-6 rounded-full ${active ? 'bg-gradient-to-br from-brand to-brand-2' : 'bg-panel-2'} ${isToday ? 'ring-2 ring-white/40' : ''}`} />
                <span className="text-[10px] text-muted">{label}</span>
              </div>
            )
          })}
        </div>
      </div>

      <section>
        <div className="mb-2 flex items-end justify-between">
          <h2 className="text-lg font-bold">Heute</h2>
          <p className="text-sm text-muted">{open} offen · <span className="text-xp">{xpToday} XP</span> heute</p>
        </div>
        {loading ? (
          <div className="space-y-2">{[0, 1, 2].map((i) => <div key={i} className="h-16 animate-pulse rounded-2xl bg-panel" />)}</div>
        ) : list.length === 0 ? (
          <div className="card text-center">
            <p className="font-semibold">Nichts geplant für heute.</p>
            <p className="mt-1 text-sm text-muted">Leg deine erste Aufgabe an oder hol dir eine Routine-Vorlage.</p>
            <button className="btn-primary mt-3" onClick={() => setCreating(true)}><Plus size={18} />Aufgabe anlegen</button>
          </div>
        ) : (
          <div className="space-y-2">
            {list.map(({ task, doneToday }) => {
              const cat = task.category_id ? catById.get(task.category_id) : null
              const group = task.group_id ? groupById.get(task.group_id) : null
              const doneByMe = doneToday?.user_id === uid
              return (
                <TaskRow
                  key={task.id}
                  task={task}
                  done={Boolean(doneToday)}
                  doneBy={doneToday && !doneByMe ? nameById.get(doneToday.user_id) : null}
                  context={group ? `👥 ${group.name}` : cat ? `${cat.icon} ${cat.name}` : null}
                  disabled={toggler.pending || (Boolean(doneToday) && !doneByMe)}
                  onToggle={() => toggler.toggle(task, todayKey, doneByMe)}
                  onOpen={() => setEditing(task)}
                />
              )
            })}
          </div>
        )}
      </section>

      <LifeRadar categories={categories.data ?? []} completions={completions.data ?? []} userId={uid} />

      <button
        onClick={() => setCreating(true)}
        className="fixed bottom-[calc(5.5rem+env(safe-area-inset-bottom))] right-5 z-40 grid h-14 w-14 place-items-center rounded-full bg-gradient-to-br from-brand to-brand-2 shadow-xl shadow-violet-900/50 active:scale-95"
        aria-label="Neue Aufgabe"
      >
        <Plus size={28} />
      </button>

      <Sheet open={creating || Boolean(editing)} onClose={() => { setCreating(false); setEditing(null) }} title={editing ? 'Aufgabe bearbeiten' : 'Neue Aufgabe'}>
        <TaskForm
          key={editing?.id ?? 'new'}
          task={editing ?? undefined}
          categories={categories.data ?? []}
          groups={groups.data ?? []}
          members={members.data ?? []}
          onDone={() => { setCreating(false); setEditing(null) }}
        />
      </Sheet>
    </div>
  )
}
