import { createElement, useEffect, useMemo, useRef, useState } from 'react'
import { CalendarDays, ChevronDown, ChevronRight, Play, Plus } from 'lucide-react'
import { Link, useNavigate } from 'react-router-dom'
import { useAuth } from '../lib/auth'
import { useAllMembers, useCategories, useCompletionsSince, useDoneOneOffIds, useGroups, useProfile, useRoutines, useTasks, useTaskSlots, useTotalXP, useWeekReviews } from '../lib/queries'
import { areaColor, estimateMinutes, formatMinutes, iconFor, routineXP } from '../lib/library'
import { addDays, formatDueDate, fromDateKey, toDateKey } from '../lib/schedule'
import { StatusStrip } from '../components/StatusStrip'
import { TaskList, TaskRow } from '../components/TaskRow'
import { Sheet } from '../components/Sheet'
import { TaskForm } from '../components/TaskForm'
import { useTaskToggle } from '../lib/useTaskToggle'
import { useProgress } from '../lib/progress'
import { useNow, useToday } from '../lib/useToday'
import { formatTime, slotElsewhere, slotOn } from '../lib/dayplan'
import { NextMilestoneCard } from '../components/StreakCard'
import { ReminderNudge, reminderNudgePending } from '../components/ReminderNudge'
import { closestNext } from '../lib/progress'
import { focusFirst, useFocusAreas } from '../lib/focusAreas'
import { dayItems, hasHistory, isMine, quietestArea, radarPoints, upcoming } from '../lib/plan'
import type { Category, Completion, Routine, Task } from '../lib/types'
import { XP_BY_DIFFICULTY } from '../lib/xp'
import { contentFor, feelingHintDismissed, isNearLevelUp, LIBRARY_AREAS, quietArea, quietHintDismissed, useAreaContent, useAreaLevels, useFeelings } from '../lib/areas'
import { BackfillSheet } from '../components/BackfillSheet'
import { ReviewCard, ThanksCard } from '../components/TodayCards'
import { reviewDismissed, reviewWeek } from '../lib/week'
import { GoalsToday } from '../components/GoalsToday'
import { useGoals } from '../lib/goals'
import { FULL_DAY, finishesDay, isUndated, pickFocus, splitDay, useFocus } from '../lib/focus'
import { Fold, FocusDots, FocusDone, SortDaySheet } from '../components/FullDay'
import { AreaHint, type AreaHintKind } from '../components/AreaHint'

function greeting() {
  const h = new Date().getHours()
  if (h < 5) return 'Gute Nacht'
  if (h < 11) return 'Guten Morgen'
  if (h < 18) return 'Hallo'
  return 'Guten Abend'
}

export default function TodayPage() {
  const uid = useAuth().session!.user.id
  const { today, todayKey } = useToday()
  const radarFrom = useMemo(() => { const d = new Date(today); d.setDate(d.getDate() - 30); return toDateKey(d) }, [today])

  const profile = useProfile()
  const categories = useCategories()
  const tasks = useTasks()
  const groups = useGroups()
  const members = useAllMembers()
  const completions = useCompletionsSince(radarFrom)
  const doneOneOff = useDoneOneOffIds()
  const slotQuery = useTaskSlots()
  const slots = slotQuery.data ?? []
  const now = useNow()
  const totalXP = useTotalXP()
  const toggler = useTaskToggle()
  const progress = useProgress()
  const routines = useRoutines()
  const goals = useGoals()
  const goalById = new Map((goals.data ?? []).map((g) => [g.id, g]))
  const areaLevels = useAreaLevels()
  const areaContent = useAreaContent()
  const feelings = useFeelings()
  const reviews = useWeekReviews()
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

  // Die Sache auf der Karte „Als Nächstes“ bleibt dort, bis ihr Haken gelandet ist
  const [held, setHeld] = useState<string | null>(null)

  const [editing, setEditing] = useState<Task | null>(null)
  const [creating, setCreating] = useState(false)
  const [backfill, setBackfill] = useState(false)
  const [sorting, setSorting] = useState(false)

  const focusAreas = useFocusAreas()
  const inFocusArea = (t: Task) => focusAreas.some((c) => c.id === t.category_id)

  const catById = new Map((categories.data ?? []).map((c) => [c.id, c]))
  const nameById = new Map((members.data ?? []).map((m) => [m.user_id, m.profiles?.display_name ?? 'Jemand']))

  const todayCompletions = (completions.data ?? []).filter((c) => c.completed_on === todayKey)

  const doneIds = doneOneOff.data ?? new Set<string>()
  // Was ich für andere übernommen habe, zählt heute auch zu meinem Tag
  const items = dayItems(tasks.data ?? [], completions.data ?? [], doneIds, today)
    .filter((x) => isMine(x.task, uid) || x.doneToday?.user_id === uid)
    .map((x) => ({ ...x, slot: slotOn(slots, x.task, todayKey) }))
  // Fokus-Bereiche zuerst. Das entscheidet auch mit, was „Jetzt dran“ und „Als Nächstes“ ist.
  const list = focusFirst(items, (x) => inFocusArea(x.task))
    // Was eine Uhrzeit hat, steht in dieser Reihenfolge oben
    .sort((a, b) => (a.slot?.start_min ?? 1440) - (b.slot?.start_min ?? 1440))
    .sort((a, b) => Number(Boolean(a.doneToday) && !settling.has(a.task.id)) - Number(Boolean(b.doneToday) && !settling.has(b.task.id)))

  const open = list.filter((x) => !x.doneToday).length
  const xpToday = todayCompletions.filter((c) => c.user_id === uid).reduce((s, c) => s + c.xp, 0)
  const doneByMeToday = list.filter((x) => x.doneToday?.user_id === uid).length

  const loading = tasks.isPending || categories.isPending || profile.isPending
    || completions.isPending || doneOneOff.isPending || slotQuery.isPending || routines.isPending

  // Voller Tag: erst ein paar Sachen, der Rest liegt eingeklappt bereit. Die Auswahl bleibt beim Abhaken stehen.
  const { focus, save: saveFocus } = useFocus(uid, todayKey)
  const full = !loading && list.length >= FULL_DAY && (open > 0 || settling.size > 0) ? splitDay(list, focus, todayKey, now) : null
  const focusIds = full?.ids.join()
  const storedIds = focus?.ids.join()
  useEffect(() => {
    if (focusIds && focusIds !== storedIds) saveFocus(focusIds.split(','), focus?.later)
  }, [focusIds, storedIds, focus, saveFocus])

  // Als Nächstes: was laut Uhrzeit dran ist, dann eine fällige Routine, sonst der größte offene Brocken.
  // Was erst später am Tag geplant ist, wartet.
  const openItems = (full?.items ?? list).filter((x) => !x.doneToday && (full || !x.slot || x.slot.start_min! <= now + 60))
  const timedNow = openItems.find((x) => x.slot && x.slot.start_min! + x.slot.minutes > now)
  const isRoutine = (x: (typeof list)[number] | undefined) => Boolean(x?.task.routine_id && routineById.has(x.task.routine_id))
  const nextRoutine = timedNow ? (isRoutine(timedNow) ? timedNow : undefined) : openItems.find(isRoutine)
  const RANK = { hard: 0, medium: 1, easy: 2 } as const
  const bigRock = timedNow ?? [...openItems].filter((x) => !x.task.routine_id).sort((a, b) => RANK[a.task.difficulty] - RANK[b.task.difficulty])[0]

  // Kurzer Tag: Was groß auf der Karte steht, steht nicht noch einmal in der Liste darunter
  const heldRow = held && settling.has(held) ? list.find((x) => x.task.id === held) : undefined
  const heroRow = loading || full ? undefined : heldRow ?? (!nextRoutine && bigRock && (timedNow || bigRock.task.difficulty !== 'easy') && open > 1 ? bigRock : undefined)
  const showRoutine = Boolean(nextRoutine && !heldRow)
  const heroId = full ? undefined : heroRow?.task.id ?? (showRoutine ? nextRoutine?.task.id : undefined)

  const subline = list.length === 0 ? 'Was willst du heute schaffen?'
    : open === 0 ? (doneByMeToday > 0 ? `${doneByMeToday} ${doneByMeToday === 1 ? 'Sache' : 'Sachen'} geschafft.` : 'Heute ist nichts mehr offen.')
    : full && doneByMeToday === 0 ? 'Eins nach dem anderen.'
    : doneByMeToday === 0 ? `${open} ${open === 1 ? 'Sache steht' : 'Sachen stehen'} heute an.`
    : doneByMeToday === 1 ? 'Der erste Haken sitzt. Weiter so.'
    : `${doneByMeToday} erledigt. Läuft bei dir.`

  const [showDone, setShowDone] = useState(false)
  const openList = list.filter((x) => !x.doneToday || settling.has(x.task.id))
  // Solange die Auswahl läuft, bleiben ihre Haken an Ort und Stelle stehen
  const focusDone = Boolean(full?.complete && !full.items.some((x) => settling.has(x.task.id)))
  const inFocus = new Set(full && !focusDone ? full.ids : [])
  const doneList = list.filter((x) => x.doneToday && !settling.has(x.task.id) && !inFocus.has(x.task.id))
  // Frisch Abgehaktes aus den eingeklappten Teilen bleibt kurz dort
  const fresh = full ? openList.filter((x) => x.doneToday && !inFocus.has(x.task.id)) : []
  const dayRows = full ? [...full.later, ...fresh.filter((x) => !isUndated(x, todayKey))] : openList.filter((x) => x.task.id !== heroId)
  const undatedRows = full ? [...full.undated, ...fresh.filter((x) => isUndated(x, todayKey))] : []
  const personal = dayRows.filter((x) => !x.task.group_id)
  const groupSections = (groups.data ?? [])
    .map((g) => ({ group: g, items: dayRows.filter((x) => x.task.group_id === g.id) }))
    .filter((s) => s.items.length > 0)

  const radar = radarPoints(categories.data ?? [], completions.data ?? [], uid)
  const quiet = hasHistory(completions.data ?? [], uid, today) ? quietestArea(radar, focusAreas) : null
  const soon = upcoming(tasks.data ?? [], uid, doneIds, today)
  const soonWeek = soon.tomorrow.length + soon.week.length

  // Ein Hinweis-Platz: erst Erinnerungen, sonst ein fast erreichter Meilenstein
  const near = closestNext(progress.data?.next)
  const nearArea = (areaLevels.data ?? []).find((s) => isNearLevelUp(s, contentFor(areaContent.data, s.area)))
  const nearCat = nearArea ? catById.get(nearArea.category_id) : undefined
  const recentFrom = new Date(today); recentFrom.setDate(recentFrom.getDate() - 14)
  const recentKey = toDateKey(recentFrom)
  const feelingDue = feelings.data != null && ![...feelings.data.values()].some((f) => f.rated_on >= recentKey) && !feelingHintDismissed()
  const quietCat = quietHintDismissed() ? undefined : quietArea((categories.data ?? []).filter((c) => c.show_in_radar), completions.data ?? [], uid, focusAreas, today)
  const emptyFocus = quietHintDismissed() || loading ? undefined : focusAreas.find((c) => LIBRARY_AREAS.has(c.name) && !(tasks.data ?? []).some((t) => t.category_id === c.id && !doneIds.has(t.id)) && !(completions.data ?? []).some((x) => x.user_id === uid && x.category_id === c.id))
  const areaHint: AreaHintKind | null = nearCat && nearArea?.level ? { kind: 'near', cat: nearCat, level: nearArea.level + 1, left: Math.max(0, (nearArea.weekly_target ?? 0) - nearArea.week_count) }
    : feelingDue ? { kind: 'feeling' }
    : emptyFocus ? { kind: 'focus', cat: emptyFocus }
    : quietCat ? { kind: 'quiet', cat: quietCat } : null
  // Ein Hinweis-Platz: Erinnerungen, naher Stufen-Aufstieg, fast erreichter Meilenstein, dann Gefühls-Check oder Einladung
  const hint = reminderNudgePending(profile.data?.reminder_enabled) ? 'reminder'
    : areaHint?.kind === 'near' ? 'area'
    : near && near.current / near.threshold >= 0.8 ? 'milestone'
    : areaHint ? 'area' : null

  // Sonntags und montags: Einladung zum Rückblick, solange es keinen gibt
  const week = reviewWeek(today)
  const weekCount = week ? (completions.data ?? []).filter((c) => c.user_id === uid && c.completed_on >= week && c.completed_on <= toDateKey(addDays(fromDateKey(week), 6))).length : 0
  const showReview = Boolean(week && weekCount && reviews.data && !reviews.data.some((r) => r.week === week) && !reviewDismissed(week))

  /** place: außerhalb des Gruppen-Abschnitts steht die Gruppe in der Zeile */
  function renderRow({ task, doneToday, missed, slot }: (typeof list)[number], place = false, big = false) {
    const cat = task.category_id ? catById.get(task.category_id) : null
    const groupName = place && task.group_id ? (groups.data ?? []).find((g) => g.id === task.group_id)?.name : undefined
    const doneByMe = doneToday?.user_id === uid
    const elsewhere = doneToday ? null : slotElsewhere(slots, task, todayKey, todayKey)
    const routine = task.routine_id ? routineById.get(task.routine_id) : undefined
    return (
      <TaskRow
        onPlay={routine ? () => navigate(`/spielen/${routine.id}`) : undefined}
        xpLabel={routine ? (doneToday ? `+${doneToday.xp}` : `bis ${routineXP(routine.routine_steps.length, routine.routine_steps.length)}`) : undefined}
        key={task.id}
        big={big}
        task={task}
        done={Boolean(doneToday)}
        missed={missed}
        time={slot ? formatTime(slot.start_min!) : elsewhere ? `${formatDueDate(elsewhere.day!)}, ${formatTime(elsewhere.start_min!)}` : null}
        doneBy={doneToday && !doneByMe ? nameById.get(doneToday.user_id) : null}
        context={task.step_order != null && goalById.has(task.goal_id!) ? { label: `Ziel: ${goalById.get(task.goal_id!)!.title}`, color: cat?.color ?? 'var(--accent)' } : groupName ? { label: groupName, color: cat?.color } : cat ? { label: cat.name, color: cat.color } : null}
        disabled={toggler.pending || (Boolean(doneToday) && !doneByMe)}
        onToggle={async () => {
          if (!doneByMe) { settle(task.id); if (big) setHeld(task.id) }
          const lastOne = !doneToday && (full ? finishesDay(list, task, todayKey) : open === 1 && list.length > 1)
          return toggler.toggle(task, todayKey, doneByMe, lastOne ? {
            completesDay: { tasks: list.filter((x) => x.doneToday?.user_id === uid).length + 1, xp: xpToday + XP_BY_DIFFICULTY[task.difficulty] },
          } : {})
        }}
        onOpen={() => setEditing(task)}
      />
    )
  }

  // Die Routine auf der großen Karte steht nicht noch einmal darunter
  const focusRows = (full?.items ?? []).filter((x) => x.task.id !== nextRoutine?.task.id)

  const routineCard = nextRoutine?.task.routine_id ? (
    <NextRoutineCard
      routine={routineById.get(nextRoutine.task.routine_id)!}
      note={nextRoutine.slot ? `Um ${formatTime(nextRoutine.slot.start_min!)} geplant` : nextRoutine.missed ? `Noch von ${fromDateKey(nextRoutine.missed).toLocaleDateString('de-DE', { weekday: 'long' })}` : undefined}
      category={nextRoutine.task.category_id ? catById.get(nextRoutine.task.category_id) : undefined}
      onStart={() => navigate(`/spielen/${nextRoutine.task.routine_id}`)}
    />
  ) : null

  const dayLists = (
    <>
      {personal.length > 0 && (
        <Section small={Boolean(full)} title={full && !groupSections.length ? null : 'Für dich'} aside={full ? undefined : `${personal.filter((x) => !x.doneToday).length} offen`}>
          <TaskList>{personal.map((x) => renderRow(x))}</TaskList>
        </Section>
      )}
      {groupSections.map(({ group, items }) => (
        <Section
          key={group.id}
          small={Boolean(full)}
          title={<Link to={`/gruppen/${group.id}`} className="inline-flex items-center gap-0.5">{group.name}<ChevronRight size={18} className="text-muted" /></Link>}
          aside={othersLine(todayCompletions, group.id, uid, nameById) ?? (full ? undefined : `${items.filter((x) => !x.doneToday).length} offen`)}
        >
          <TaskList>{items.map((x) => renderRow(x))}</TaskList>
        </Section>
      ))}
    </>
  )

  const dateLabel = today.toLocaleDateString('de-DE', { weekday: 'long', day: 'numeric', month: 'long' })

  return (
    <div className="space-y-5">
      <header className="flex items-start justify-between gap-3 pt-3">
        <div className="min-w-0">
          <p className="text-[13px] font-semibold uppercase tracking-wide text-muted">{dateLabel}</p>
          <h1 className="large-title">{greeting()}{profile.data ? `, ${profile.data.display_name}` : ''}</h1>
          {!loading && <p className="mt-1.5 text-[15px] text-muted">{subline}</p>}
        </div>
        <div className="mt-1 flex shrink-0 items-center gap-2">
        <Link to="/planen" aria-label="Kalender" className="grid h-10 w-10 place-items-center rounded-full bg-fill text-accent"><CalendarDays size={20} /></Link>
        <Link to="/profil" aria-label="Profil und Einstellungen" className="grid h-10 w-10 shrink-0 place-items-center rounded-full bg-gradient-to-b from-[#a1a1aa] to-[#71717a] text-[17px] font-semibold text-white">
          {(profile.data?.display_name ?? '?').slice(0, 1).toUpperCase()}
        </Link>
        </div>
      </header>

      <StatusStrip totalXP={totalXP.data ?? 0} xpToday={xpToday} progress={progress.data} radar={radar} quiet={quiet} />

      <ThanksCard />
      {showReview && week && <ReviewCard week={week} count={weekCount} />}

      {!loading && !full && showRoutine && routineCard}
      {heroRow && (
        <div className="overflow-hidden rounded-[22px] bg-[var(--paper)] pt-3.5 shadow-[0_1px_2px_rgb(0_0_0/0.05),0_8px_24px_-14px_rgb(0_0_0/0.2)]">
          <h2 className="px-4 text-[12px] font-bold uppercase tracking-[0.1em] text-xp">Als Nächstes</h2>
          {renderRow(heroRow, true, true)}
        </div>
      )}

      <section>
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
          <div className="space-y-5">
            {full ? (
              <>
                {focusDone ? open > 0 && (
                  <FocusDone count={full.items.length} later={full.later} undated={full.undated.length} now={now}
                    next={pickFocus([...full.later, ...full.undated], todayKey, now).length}
                    onNext={() => saveFocus(pickFocus([...full.later, ...full.undated], todayKey, now))} />
                ) : (
                  <section>
                    <div className="mb-2 flex items-center gap-3 px-1">
                      <h2 className="section-title">Jetzt dran</h2>
                      <FocusDots total={full.items.length} done={full.items.filter((x) => x.doneToday).length} />
                      <button className="-my-2 ml-auto shrink-0 py-2 text-[15px] font-semibold text-accent" onClick={() => setSorting(true)}>Anpassen</button>
                    </div>
                    <div className="space-y-3">
                      {routineCard}
                      {focusRows.length > 0 && <TaskList>{focusRows.map((x) => renderRow(x, true))}</TaskList>}
                    </div>
                  </section>
                )}
                {dayRows.length > 0 && <Fold title="Später heute" items={dayRows}><div className="space-y-5">{dayLists}</div></Fold>}
                {undatedRows.length > 0 && <Fold title="Ohne Termin" items={undatedRows}><TaskList>{undatedRows.map((x) => renderRow(x, true))}</TaskList></Fold>}
              </>
            ) : dayLists}
            {open === 0 && (
              <div className="card py-5 text-center">
                <p className="font-display text-[20px] font-semibold">Alles erledigt.</p>
                <p className="mt-0.5 text-[14px] text-muted">Der Rest des Tages gehört dir.</p>
              </div>
            )}
            {doneList.length > 0 && (
              <div>
                <button onClick={() => setShowDone((v) => !v)} aria-expanded={showDone} className="flex w-full items-center gap-1.5 px-1 py-1 text-[15px] font-semibold text-muted">
                  <ChevronDown size={18} className={`transition ${showDone ? '' : '-rotate-90'}`} />{doneList.length} erledigt
                </button>
                {showDone && <div className="mt-2"><TaskList>{doneList.map((x) => renderRow(x, Boolean(full)))}</TaskList></div>}
              </div>
            )}
          </div>
        )}
        {!loading && (tasks.data ?? []).some((t) => toDateKey(new Date(t.created_at)) < todayKey) && (
          <button className="mt-3 w-full py-1 text-center text-[14px] font-medium text-muted" onClick={() => setBackfill(true)}>Gestern etwas vergessen abzuhaken?</button>
        )}
      </section>

      {!loading && goals.data && <GoalsToday goals={goals.data} tasks={tasks.data ?? []} doneOneOff={doneIds} categories={catById} onToday={new Set(list.map((x) => x.task.id))} />}

      {!loading && (
        <Link to="/planen?ansicht=anstehend" className="card flex items-center gap-3 py-3.5 transition active:scale-[0.99]">
          <CalendarDays size={22} className="shrink-0 text-accent" />
          <div className="min-w-0 flex-1">
            <p className="text-[16px] font-semibold">Demnächst</p>
            <p className="truncate text-[13px] text-muted">
              {soonWeek === 0 ? 'Diese Woche ist noch frei.' : `Morgen ${soon.tomorrow.length} · nächste 7 Tage ${soonWeek}`}
            </p>
          </div>
          <ChevronRight size={18} className="shrink-0 text-muted" />
        </Link>
      )}

      {hint === 'reminder' && <ReminderNudge />}
      {hint === 'milestone' && <NextMilestoneCard progress={progress.data} />}
      {hint === 'area' && areaHint && <AreaHint hint={areaHint} />}

      <Sheet open={creating || Boolean(editing)} onClose={() => { setCreating(false); setEditing(null) }} title={editing ? 'Aufgabe bearbeiten' : 'Neue Aufgabe'}>
        <TaskForm
          key={editing?.id ?? 'new'}
          task={editing ?? undefined}
          missed={list.some((x) => x.task.id === editing?.id && x.missed)}
          categories={categories.data ?? []}
          groups={groups.data ?? []}
          members={members.data ?? []}
          onDone={() => { setCreating(false); setEditing(null) }}
        />
      </Sheet>
      {full && (
        <Sheet open={sorting} onClose={() => setSorting(false)} title="Dein Tag">
          <SortDaySheet items={[...full.items, ...full.later, ...full.undated].filter((x) => !x.doneToday)} focusIds={full.ids} today={today}
            groupName={(id) => (groups.data ?? []).find((g) => g.id === id)?.name}
            onSave={(ids, later) => { saveFocus([...full.items.filter((x) => x.doneToday).map((x) => x.task.id), ...ids], later); setSorting(false) }} />
        </Sheet>
      )}
      <BackfillSheet open={backfill} onClose={() => setBackfill(false)} today={today} uid={uid} tasks={tasks.data ?? []} completions={completions.data ?? []}
        doneOneOff={doneIds} categories={catById} groups={groups.data ?? []} />
    </div>
  )
}

/** small: Unterabschnitt in einem aufgeklappten Teil des Tages */
function Section({ title, aside, small, children }: { title: React.ReactNode; aside?: string; small?: boolean; children: React.ReactNode }) {
  return (
    <section>
      {title && (
        <div className="mb-2 flex items-baseline justify-between gap-3 px-1">
          {small ? <h3 className="min-w-0 truncate text-[15px] font-semibold text-muted">{title}</h3> : <h2 className="section-title min-w-0 truncate">{title}</h2>}
          {aside && <p className="shrink-0 text-[13px] text-muted">{aside}</p>}
        </div>
      )}
      {children}
    </section>
  )
}

/** „Lea hat 2 erledigt“: was andere in der Gruppe heute geschafft haben */
function othersLine(todays: Completion[], groupId: string, uid: string, names: Map<string, string>): string | null {
  const counts = new Map<string, number>()
  for (const c of todays) if (c.group_id === groupId && c.user_id !== uid) counts.set(c.user_id, (counts.get(c.user_id) ?? 0) + 1)
  const top = [...counts.entries()].sort((a, b) => b[1] - a[1])[0]
  if (!top) return null
  const name = names.get(top[0]) ?? 'Jemand'
  return counts.size > 1 ? `${name} und ${counts.size - 1} weitere aktiv` : `${name} hat ${top[1]} erledigt`
}

function NextRoutineCard({ routine, category, note, onStart }: { routine: Routine; category?: Category; note?: string; onStart: () => void }) {
  const color = areaColor(category?.name)
  const steps = routine.routine_steps
  return (
    <div className="relative overflow-hidden rounded-[26px] bg-[var(--paper)] p-5 shadow-[0_1px_2px_rgb(0_0_0/0.05),0_14px_34px_-16px_rgb(0_0_0/0.28)]">
      <div aria-hidden className="pointer-events-none absolute -right-10 -top-10 h-44 w-44 rounded-full" style={{ background: `${color}1f` }} />
      {createElement(iconFor(routine.icon), { 'aria-hidden': true, className: 'pointer-events-none absolute right-5 top-5', size: 30, strokeWidth: 1.8, style: { color } })}
      <p className="relative text-[12px] font-bold uppercase tracking-[0.12em]" style={{ color }}>Als Nächstes</p>
      <h2 className="font-display relative mt-1 min-w-0 pr-10 text-[28px] [overflow-wrap:anywhere] font-semibold leading-[1.1] tracking-[-0.01em]">{routine.title}</h2>
      <p className="relative mt-1 text-[14px] text-muted">
        {note && `${note} · `}{steps.length} Schritte · ca. {formatMinutes(estimateMinutes(steps))} · bis zu <span className="font-semibold text-xp">{routineXP(steps.length, steps.length)} XP</span>
      </p>
      <button onClick={onStart} className="btn relative mt-4 w-full py-3.5 text-[17px] text-white shadow-[0_10px_22px_-10px_var(--c)]" style={{ background: color, ['--c' as string]: color }}>
        <Play size={17} fill="currentColor" />Starten
      </button>
    </div>
  )
}
