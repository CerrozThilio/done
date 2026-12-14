import { useMemo, useRef, useState } from 'react'
import { Play, Plus } from 'lucide-react'
import { useNavigate } from 'react-router-dom'
import { useAuth } from '../lib/auth'
import { useAllMembers, useCategories, useCompletionsSince, useDoneOneOffIds, useGroups, useProfile, useRoutines, useTasks, useTotalXP } from '../lib/queries'
import { areaColor, estimateMinutes, iconFor, routineXP } from '../lib/library'
import { isDueOn, toDateKey } from '../lib/schedule'
import { LevelCard } from '../components/LevelCard'
import { LifeRadar } from '../components/LifeRadar'
import { TaskList, TaskRow } from '../components/TaskRow'
import { Sheet } from '../components/Sheet'
import { TaskForm } from '../components/TaskForm'
import { useTaskToggle } from '../lib/useTaskToggle'
import { useProgress } from '../lib/progress'
import { NextMilestoneCard, StreakCard } from '../components/StreakCard'
import { ReminderNudge } from '../components/ReminderNudge'
import type { Category, Routine, Task } from '../lib/types'
import { XP_BY_DIFFICULTY } from '../lib/xp'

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
  const progress = useProgress()
  const routines = useRoutines()
  const navigate = useNavigate()
  const routineById = new Map((routines.data ?? []).map((r) => [r.id, r]))

  // Frisch abgehakte Aufgaben bleiben kurz an ihrem Platz, damit die Animation sichtbar ist
  const [settling, setSettling] = useState<Set<string>>(new Set())
  const timers = useRef(new Map<string, ReturnType<typeof setTimeout>>())
  function settle(id: string) {
    setSettling((s) => new Set(s).add(id))
    clearTimeout(timers.current.get(id))
    timers.current.set(id, setTimeout(() => setSettling((s) => { const n = new Set(s); n.delete(id); return n }), 1100))
  }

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
    .sort((a, b) => Number(Boolean(a.doneToday) && !settling.has(a.task.id)) - Number(Boolean(b.doneToday) && !settling.has(b.task.id)))

  const open = list.filter((x) => !x.doneToday).length
  const xpToday = todayCompletions.filter((c) => c.user_id === uid).reduce((s, c) => s + c.xp, 0)
  const doneByMeToday = list.filter((x) => x.doneToday?.user_id === uid).length

  // Als Nächstes: erst eine fällige Routine, sonst der größte offene Brocken
  const openItems = list.filter((x) => !x.doneToday)
  const nextRoutine = openItems.find((x) => x.task.routine_id && routineById.has(x.task.routine_id))
  const RANK = { hard: 0, medium: 1, easy: 2 } as const
  const bigRock = [...openItems].filter((x) => !x.task.routine_id).sort((a, b) => RANK[a.task.difficulty] - RANK[b.task.difficulty])[0]

  const subline = list.length === 0 ? 'Was willst du heute schaffen?'
    : open === 0 ? 'Alles erledigt. Der Rest des Tages gehört dir.'
    : doneByMeToday === 0 ? `${open} ${open === 1 ? 'Sache wartet' : 'Sachen warten'} auf dich. Fang klein an.`
    : doneByMeToday === 1 ? 'Der erste Haken sitzt. Weiter so.'
    : `${doneByMeToday} erledigt. Läuft bei dir.`

  const loading = tasks.isLoading || categories.isLoading || profile.isLoading

  const dateLabel = today.toLocaleDateString('de-DE', { weekday: 'long', day: 'numeric', month: 'long' })

  return (
    <div className="space-y-5">
      <header className="pt-3">
        <p className="text-[13px] font-semibold uppercase tracking-wide text-muted">{dateLabel}</p>
        <h1 className="large-title">{greeting()}{profile.data ? `, ${profile.data.display_name}` : ''}</h1>
        {!loading && <p className="mt-1.5 text-[15px] text-muted">{subline}</p>}
      </header>

      {!loading && nextRoutine?.task.routine_id && (
        <NextRoutineCard
          routine={routineById.get(nextRoutine.task.routine_id)!}
          category={nextRoutine.task.category_id ? catById.get(nextRoutine.task.category_id) : undefined}
          onStart={() => navigate(`/spielen/${nextRoutine.task.routine_id}`)}
        />
      )}
      {!loading && !nextRoutine && bigRock && open > 1 && (
        <div className="rounded-[22px] bg-[var(--paper)] px-4 py-3.5 shadow-[0_1px_2px_rgb(0_0_0/0.05),0_8px_24px_-14px_rgb(0_0_0/0.2)]">
          <p className="text-[12px] font-bold uppercase tracking-[0.1em] text-xp">Als Nächstes</p>
          <p className="font-display mt-0.5 text-[21px] font-semibold leading-snug">{bigRock.task.title}</p>
          <p className="mt-0.5 text-[13px] text-muted">Der größte Brocken zuerst. Danach fühlt sich alles leichter an.</p>
        </div>
      )}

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
            <p className="mx-auto mt-1 max-w-64 text-[15px] text-muted">Leg deine erste Aufgabe an oder hol dir eine Routine aus Entdecken.</p>
            <div className="mt-4 flex justify-center gap-2">
              <button className="btn-primary" onClick={() => setCreating(true)}><Plus size={18} strokeWidth={2.5} />Aufgabe</button>
              <button className="btn-ghost" onClick={() => navigate('/entdecken')}>Entdecken</button>
            </div>
          </div>
        ) : (
          <TaskList>
            {list.map(({ task, doneToday }) => {
              const cat = task.category_id ? catById.get(task.category_id) : null
              const group = task.group_id ? groupById.get(task.group_id) : null
              const doneByMe = doneToday?.user_id === uid
              const routine = task.routine_id ? routineById.get(task.routine_id) : undefined
              return (
                <TaskRow
                  onPlay={routine ? () => navigate(`/spielen/${routine.id}`) : undefined}
                  xpLabel={routine ? (doneToday ? `+${doneToday.xp}` : `bis ${routineXP(routine.routine_steps.length, routine.routine_steps.length)}`) : undefined}
                  key={task.id}
                  task={task}
                  done={Boolean(doneToday)}
                  doneBy={doneToday && !doneByMe ? nameById.get(doneToday.user_id) : null}
                  context={group ? { label: group.name } : cat ? { label: cat.name, color: cat.color } : null}
                  disabled={toggler.pending || (Boolean(doneToday) && !doneByMe)}
                  onToggle={async () => {
                    if (!doneByMe) settle(task.id)
                    const lastOne = !doneToday && open === 1 && list.length > 1
                    return toggler.toggle(task, todayKey, doneByMe, lastOne ? {
                      completesDay: { tasks: list.filter((x) => x.doneToday?.user_id === uid).length + 1, xp: xpToday + XP_BY_DIFFICULTY[task.difficulty] },
                    } : {})
                  }}
                  onOpen={() => setEditing(task)}
                />
              )
            })}
          </TaskList>
        )}
      </section>

      <ReminderNudge />

      <StreakCard progress={progress.data} />

      <NextMilestoneCard progress={progress.data} />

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

function NextRoutineCard({ routine, category, onStart }: { routine: Routine; category?: Category; onStart: () => void }) {
  const color = areaColor(category?.name)
  const Icon = iconFor(routine.icon)
  const steps = routine.routine_steps
  return (
    <div className="relative overflow-hidden rounded-[26px] bg-[var(--paper)] p-5 shadow-[0_1px_2px_rgb(0_0_0/0.05),0_14px_34px_-16px_rgb(0_0_0/0.28)]">
      <div aria-hidden className="pointer-events-none absolute -right-10 -top-10 h-44 w-44 rounded-full" style={{ background: `${color}1f` }} />
      <Icon aria-hidden className="pointer-events-none absolute right-5 top-5" size={30} strokeWidth={1.8} style={{ color }} />
      <p className="relative text-[12px] font-bold uppercase tracking-[0.12em]" style={{ color }}>Als Nächstes</p>
      <h2 className="font-display relative mt-1 pr-10 text-[28px] font-semibold leading-[1.1] tracking-[-0.01em]">{routine.title}</h2>
      <p className="relative mt-1 text-[14px] text-muted">
        {steps.length} Schritte · ca. {estimateMinutes(steps)} Min · bis zu <span className="font-semibold text-xp">{routineXP(steps.length, steps.length)} XP</span>
      </p>
      <button onClick={onStart} className="btn relative mt-4 w-full py-3.5 text-[17px] text-white shadow-[0_10px_22px_-10px_var(--c)]" style={{ background: color, ['--c' as string]: color }}>
        <Play size={17} fill="currentColor" />Starten
      </button>
    </div>
  )
}
