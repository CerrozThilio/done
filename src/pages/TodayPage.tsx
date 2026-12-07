import { useMemo, useState } from 'react'
import { Plus } from 'lucide-react'
import { useAuth } from '../lib/auth'
import { useAllMembers, useCategories, useCompletionsSince, useDoneOneOffIds, useGroups, useProfile, useTasks, useTotalXP } from '../lib/queries'
import { isDueOn, isoWeekday, startOfWeek, toDateKey, WEEKDAY_SHORT } from '../lib/schedule'
import { LevelCard } from '../components/LevelCard'
import { LifeRadar } from '../components/LifeRadar'
import { TaskList, TaskRow } from '../components/TaskRow'
import { Sheet } from '../components/Sheet'
import { TaskForm } from '../components/TaskForm'
import { useTaskToggle } from '../lib/useTaskToggle'
import type { Task } from '../lib/types'

function greeting() {
  const h = new Date().getHours()
  if (h < 5) return 'Gute Nacht'
  if (h < 11) return 'Guten Morgen'
  if (h < 18) return 'Hallo'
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

  const dateLabel = today.toLocaleDateString('de-DE', { weekday: 'long', day: 'numeric', month: 'long' })

  return (
    <div className="space-y-5">
      <header className="pt-3">
        <p className="text-[13px] font-semibold uppercase tracking-wide text-muted">{dateLabel}</p>
        <h1 className="large-title">{greeting()}{profile.data ? `, ${profile.data.display_name}` : ''}</h1>
      </header>

      <LevelCard totalXP={totalXP.data ?? 0} xpToday={xpToday} />

      <section>
        <div className="mb-2 flex items-baseline justify-between px-1">
          <h2 className="section-title">Heute</h2>
          <p className="text-[13px] text-muted">{open === 0 && list.length > 0 ? 'Alles erledigt' : `${open} offen`}</p>
        </div>
        {loading ? (
          <div className="glass h-40 animate-pulse rounded-[22px]" />
        ) : list.length === 0 ? (
          <div className="card py-8 text-center">
            <p className="text-[17px] font-semibold">Noch nichts geplant</p>
            <p className="mx-auto mt-1 max-w-64 text-[15px] text-muted">Leg deine erste Aufgabe an oder starte mit einer Routine.</p>
            <button className="btn-primary mt-4" onClick={() => setCreating(true)}><Plus size={18} strokeWidth={2.5} />Aufgabe</button>
          </div>
        ) : (
          <TaskList>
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
                  context={group ? { label: group.name } : cat ? { label: cat.name, color: cat.color } : null}
                  disabled={toggler.pending || (Boolean(doneToday) && !doneByMe)}
                  onToggle={() => toggler.toggle(task, todayKey, doneByMe)}
                  onOpen={() => setEditing(task)}
                />
              )
            })}
          </TaskList>
        )}
      </section>

      <section className="card">
        <div className="flex items-center justify-between">
          <div>
            <h2 className="text-[15px] font-semibold">Diese Woche</h2>
            <p className="text-[13px] text-muted">{activeDays.size === 0 ? 'Jeder Tag zählt für sich.' : `An ${activeDays.size} ${activeDays.size === 1 ? 'Tag' : 'Tagen'} aktiv`}</p>
          </div>
          <div className="flex gap-1.5" aria-label="Aktive Tage dieser Woche">
            {WEEKDAY_SHORT.map((label, i) => {
              const d = new Date(weekStart); d.setDate(d.getDate() + i)
              const active = activeDays.has(toDateKey(d))
              const isToday = i + 1 === isoWeekday(today)
              return (
                <div key={label} className="flex flex-col items-center gap-1">
                  <span className={`text-[10px] font-semibold ${isToday ? 'text-accent' : 'text-muted'}`}>{label}</span>
                  <div className={`h-[22px] w-[22px] rounded-full transition ${active ? 'bg-accent' : 'bg-fill'}`} />
                </div>
              )
            })}
          </div>
        </div>
      </section>

      <LifeRadar categories={categories.data ?? []} completions={completions.data ?? []} userId={uid} />

      <button
        onClick={() => setCreating(true)}
        className="fixed bottom-[calc(env(safe-area-inset-bottom)+5.75rem)] right-[max(1.25rem,calc(50%-15rem))] z-40 grid h-14 w-14 place-items-center rounded-full bg-accent text-white shadow-[0_8px_24px_rgb(0_122_255/0.35)] transition active:scale-95"
        aria-label="Neue Aufgabe"
      >
        <Plus size={26} strokeWidth={2.5} />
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
