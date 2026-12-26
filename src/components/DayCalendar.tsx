import { useEffect, useMemo, useRef, useState, type CSSProperties } from 'react'
import { ChevronUp, Play, Plus } from 'lucide-react'
import { useNavigate } from 'react-router-dom'
import { useUserId } from '../lib/auth'
import { useAllMembers, useCategories, useCompletionsSince, useDoneOneOffIds, useGroups, usePlaceTask, useRoutines, useTasks, useTaskSlots } from '../lib/queries'
import { canChangeDay, clampHour, DAY_END, defaultMinutes, dueDateFor, formatDuration, formatTime, layoutLanes, loadHour, planDay, saveHour, slotOn, snapStart, STEP, type TimedItem } from '../lib/dayplan'
import { addDays, formatDueDate, fromDateKey, isoWeekday, toDateKey, WEEKDAY_SHORT } from '../lib/schedule'
import { useDragPlan, type DragSource, type DropTarget } from '../lib/useDragPlan'
import { useSwipeDay } from '../lib/useSwipeDay'
import { useZoomDay } from '../lib/useZoomDay'
import { useNow, useToday } from '../lib/useToday'
import { useTaskToggle } from '../lib/useTaskToggle'
import { KIND_STYLE } from '../lib/groupStyle'
import { friendlyError } from '../lib/errors'
import { haptic } from '../lib/feedback'
import { XP_BY_DIFFICULTY } from '../lib/xp'
import type { Task } from '../lib/types'
import { useToast } from './Toast'
import { Sheet } from './Sheet'
import { CalendarConnect } from './CalendarConnect'
import { SlotSheet } from './SlotSheet'
import { TaskForm } from './TaskForm'

const DAYS = 14
const MORNING = 6
const TOP = 10
/** Niedriger wird kein Block, sonst ist er weder zu lesen noch zu treffen */
const BLOCK_MIN = 20

/** Ein Tag als Zeitleiste. Oben liegt, was noch keine Uhrzeit hat; halten und ziehen verteilt es über den Tag. */
export function DayCalendar() {
  const uid = useUserId()
  const { today, todayKey } = useToday()
  const now = useNow()
  const [picked, setPicked] = useState<string | null>(null)
  // Nach Mitternacht nicht auf einem vergangenen Tag stehen bleiben
  const day = picked && picked >= todayKey ? picked : todayKey
  const isToday = day === todayKey
  // Wie auf Heute: 30 Tage zurück, damit auch Liegengebliebenes erkannt wird (und dieselbe Abfrage reicht)
  const from = useMemo(() => toDateKey(addDays(today, -30)), [today])

  const tasks = useTasks()
  const completions = useCompletionsSince(from)
  const doneOneOff = useDoneOneOffIds()
  const slotsQuery = useTaskSlots()
  const categories = useCategories()
  const groups = useGroups()
  const members = useAllMembers()
  const routines = useRoutines()
  const place = usePlaceTask()
  const toggler = useTaskToggle()
  const toast = useToast()
  const navigate = useNavigate()

  // Erst wenn die Leiste oben klebt, bekommt sie einen Hintergrund
  const sentinel = useRef<HTMLDivElement>(null)
  const [stuck, setStuck] = useState(false)
  useEffect(() => {
    const watch = new IntersectionObserver(([e]) => setStuck(!e.isIntersecting))
    watch.observe(sentinel.current!)
    return () => watch.disconnect()
  }, [])

  const [early, setEarly] = useState(false)
  const [planning, setPlanning] = useState<Task | null>(null)
  const [editing, setEditing] = useState<Task | null>(null)
  const [creatingAt, setCreatingAt] = useState<number | null>(null)

  const all = tasks.data ?? []
  const slots = slotsQuery.data ?? []
  const doneIds = doneOneOff.data ?? new Set<string>()
  const taskById = new Map(all.map((t) => [t.id, t]))
  const catById = new Map((categories.data ?? []).map((c) => [c.id, c]))
  const groupById = new Map((groups.data ?? []).map((g) => [g.id, g]))
  const routineById = new Map((routines.data ?? []).map((r) => [r.id, r]))
  const planFor = (key: string) => planDay(all, completions.data ?? [], doneIds, slots, key, todayKey, uid)
  const plan = planFor(day)
  const strip = Array.from({ length: DAYS }, (_, i) => { const d = addDays(today, i); const key = toDateKey(d); return { key, date: d, busy: planFor(key).timed.some(({ task: t }) => t.recurrence !== 'daily' && t.weekdays.length < 7) } })
  const loading = tasks.isPending || slotsQuery.isPending || completions.isPending || doneOneOff.isPending

  // Morgens beginnen, heute kurz vor jetzt. Früheres bleibt sichtbar, sobald dort etwas liegt.
  const firstTimed = plan.timed.length ? Math.floor(plan.timed[0].slot.start_min / 60) : 24
  const firstHour = early ? 0 : Math.min(firstTimed, isToday ? Math.max(0, Math.floor(now / 60) - 1) : MORNING)
  const first = firstHour * 60
  const [zoom, setZoom] = useState(loadHour)
  const clamp = (h: number) => clampHour(h, 24 - firstHour)
  const hour = clamp(zoom)
  const px = hour / 60
  // Alles in der Zeitleiste rechnet mit --min, damit Zoomen ohne Neuzeichnen auskommt (useZoomDay)
  const yOf = (min: number, shift = 0) => `calc(${min - first} * var(--min) + ${TOP + shift}px)`
  const tall = (minutes: number) => `max(${BLOCK_MIN}px, calc(${minutes} * var(--min) - 2px))`

  const colorOf = (t: Task) => (t.category_id && catById.get(t.category_id)?.color) || (t.group_id && groupById.has(t.group_id) ? KIND_STYLE[groupById.get(t.group_id)!.kind].color : 'var(--accent)')
  const contextOf = (t: Task) => (t.group_id ? groupById.get(t.group_id)?.name : t.category_id ? catById.get(t.category_id)?.name : undefined)
  const minutesOf = (t: Task) => slotOn(slots, t, day)?.minutes ?? defaultMinutes(t, t.routine_id ? routineById.get(t.routine_id) : undefined)

  async function save(input: Parameters<typeof place.mutateAsync>[0], message?: string) {
    try {
      await place.mutateAsync(input)
      if (message) toast(message)
    } catch (err) { toast(friendlyError(err), 'error') }
  }

  // Liegengebliebenes holt man einmal nach, das ist keine neue Gewohnheit
  const isMissed = (task: Task) => plan.untimed.some((x) => x.task.id === task.id && x.missed)

  /** Beim ersten Mal gilt die Uhrzeit für jedes Mal, danach verschiebt Ziehen nur den einen Tag */
  function setTime(task: Task, start: number, minutes = minutesOf(task)) {
    const always = task.recurrence !== 'none' && !isMissed(task) && !slots.some((s) => s.task_id === task.id && s.day === null)
    void save({ task, day, start, minutes, always, dueDate: dueDateFor(task, day, todayKey) }, always ? `Jedes Mal um ${formatTime(start)}` : undefined)
  }

  function drop(source: DragSource, target: DropTarget) {
    const task = taskById.get(source.id)
    if (!task) return
    if (target.type === 'length') {
      if (source.start !== null && target.minutes !== source.minutes) setTime(task, source.start, target.minutes)
    } else if (target.type === 'time') {
      if (target.start !== source.start) setTime(task, target.start, source.minutes)
    } else if (target.type === 'tray') {
      if (source.start !== null) void save({ task, day, start: null, minutes: source.minutes })
    } else if (target.key !== day) {
      const start = source.start ?? undefined
      void save({ task, day: target.key, start, minutes: source.minutes, dueDate: dueDateFor(task, target.key, todayKey) },
        `Verschoben: ${formatDueDate(target.key)}${start !== undefined ? `, ${formatTime(start)}` : ''}`)
    }
  }

  const { timeline, header, drag, press, clicked } = useDragPlan({
    pxPerMin: px,
    from: first - TOP / px,
    canDropOnDay: (id, key) => { const t = taskById.get(id); return Boolean(t && key !== day && canChangeDay(t, slotOn(slots, t, day))) },
    onDrop: drop,
  })
  const dragged = drag ? taskById.get(drag.source.id) : undefined
  /** Wo der Block beim Loslassen liegt, beim Verschieben wie beim Ändern der Dauer */
  const preview = drag?.target?.type === 'time' ? { start: drag.target.start, minutes: drag.source.minutes }
    : drag?.target?.type === 'length' && drag.source.start !== null ? { start: drag.source.start, minutes: drag.target.minutes } : null

  const zooming = useRef({ hour, clamp, top: TOP, onZoom: (h: number) => { setZoom(h); saveHour(h) } })
  useEffect(() => { Object.assign(zooming.current, { hour, clamp }) })
  useZoomDay(timeline, zooming)

  const showDay = (key: string) => { setPicked(key); setEarly(false) }
  const index = strip.findIndex((d) => d.key === day)
  const swipe = useSwipeDay({
    canGo: (step) => Boolean(strip[index + step]),
    onGo: (step) => showDay(strip[index + step].key),
  })
  // Der gewählte Tag bleibt in der Leiste sichtbar, auch wenn man weit wischt
  const days = useRef<HTMLDivElement>(null)
  useEffect(() => {
    const bar = days.current
    const button = bar?.querySelector<HTMLElement>(`[data-day="${day}"]`)
    if (!bar || !button) return
    const b = button.getBoundingClientRect(), box = bar.getBoundingClientRect()
    if (b.left < box.left + 16 || b.right > box.right - 16) bar.scrollBy({ left: b.left + b.width / 2 - box.left - box.width / 2, behavior: 'smooth' })
  }, [day])

  // Heute direkt bei jetzt einsteigen, falls der Morgen darüber liegt
  const scrolled = useRef(false)
  useEffect(() => {
    if (loading || scrolled.current) return
    scrolled.current = true
    const line = isToday && timeline.current ? timeline.current.getBoundingClientRect().top + (now - first) * px + TOP : 0
    if (line > window.innerHeight - 140) window.scrollTo({ top: window.scrollY + line - window.innerHeight * 0.45 })
  })

  function complete(item: TimedItem) {
    const { task, doneToday } = item
    const mine = doneToday?.user_id === uid
    if (!doneToday) haptic('tap')
    const items = [...plan.timed, ...plan.untimed]
    const doneByMe = (completions.data ?? []).filter((c) => c.user_id === uid && c.completed_on === todayKey)
    const last = !doneToday && items.filter((x) => !x.doneToday).length === 1 && doneByMe.length > 0
    void toggler.toggle(task, todayKey, mine, last ? { completesDay: { tasks: doneByMe.length + 1, xp: doneByMe.reduce((s, c) => s + c.xp, 0) + XP_BY_DIFFICULTY[task.difficulty] } } : {})
  }

  const lanes = layoutLanes(plan.timed.map((x) => ({ id: x.task.id, start: x.slot.start_min, end: x.slot.start_min + Math.max(STEP, x.slot.minutes, Math.floor((BLOCK_MIN + 2) / px)) })))
  const hours = Array.from({ length: 25 - firstHour }, (_, i) => firstHour + i)
  const nextFree = snapStart(isToday ? Math.min(now + STEP, 23 * 60) : 9 * 60)

  return (
    <div>
      <div ref={sentinel} aria-hidden className="h-px" />
      <div ref={header} className={`sticky top-0 z-30 -mx-4 px-4 pb-2 pt-[calc(env(safe-area-inset-top)+0.25rem)] ${stuck ? 'bg-bg/90 shadow-[0_8px_16px_-14px_rgb(0_0_0/0.5)] backdrop-blur-xl' : ''}`}>
        <div ref={days} className="-mx-4 flex gap-1.5 overflow-x-auto px-4 pb-2 [scrollbar-width:none]" role="group" aria-label="Tag wählen">
          {strip.map(({ key, date, busy }) => {
            const on = key === day
            const over = drag?.target?.type === 'day' && drag.target.key === key
            const locked = dragged && key !== day && !canChangeDay(dragged, slotOn(slots, dragged, day))
            return (
              <button key={key} data-day={key} aria-pressed={on} aria-label={date.toLocaleDateString('de-DE', { weekday: 'long', day: 'numeric', month: 'long' })}
                onClick={() => showDay(key)}
                className={`relative flex h-[54px] w-[44px] shrink-0 flex-col items-center justify-center rounded-2xl transition ${over ? 'scale-110 bg-positive text-white' : on ? 'bg-accent text-white' : 'bg-fill'} ${locked ? 'opacity-35' : ''}`}>
                <span className={`text-[11px] font-semibold ${on || over ? '' : 'text-muted'}`}>{WEEKDAY_SHORT[isoWeekday(date) - 1]}</span>
                <span className="text-[17px] font-semibold leading-tight tabular-nums">{date.getDate()}</span>
                {busy && <span className={`absolute bottom-1 h-1 w-1 rounded-full ${on || over ? 'bg-white' : 'bg-accent'}`} />}
              </button>
            )
          })}
        </div>

        <div data-tray className={`rounded-2xl px-3 py-2 transition ${drag?.target?.type === 'tray' && drag.source.start !== null ? 'bg-accent/20 ring-2 ring-accent' : 'bg-fill'}`}>
          <p className="flex justify-between gap-2 text-[12px] font-medium text-muted">
            <span>{drag && drag.source.start !== null && drag.target?.type !== 'length' ? 'Hier ablegen: ohne Uhrzeit' : 'Ohne Uhrzeit'}</span>
            {!drag && plan.untimed.length > 0 && <span>Halten und ziehen</span>}
          </p>
          {plan.untimed.length === 0 ? (
            <p className="py-1.5 text-[14px] text-muted">{loading ? 'Lädt …' : plan.timed.length ? 'Alles hat seinen Platz.' : `${isToday ? 'Heute' : formatDueDate(day)} ist noch frei. Tippe auf eine Uhrzeit.`}</p>
          ) : (
            <div className="-mx-3 mt-1.5 flex gap-2 overflow-x-auto px-3 [scrollbar-width:none]">
              {plan.untimed.map(({ task }) => (
                <button key={task.id} onPointerDown={(e) => press(e, { id: task.id, minutes: minutesOf(task), start: null })} onClick={clicked(() => setPlanning(task))}
                  aria-label={`${task.title} einplanen`}
                  className={`grab flex h-9 max-w-52 shrink-0 items-center gap-1.5 rounded-full bg-[var(--paper)] px-3 text-[14px] font-medium shadow-[0_1px_3px_rgb(0_0_0/0.12)] ${drag?.source.id === task.id ? 'opacity-30' : ''}`}>
                  <span className="h-2 w-2 shrink-0 rounded-full" style={{ background: colorOf(task) }} />
                  <span className="truncate">{task.title}</span>
                </button>
              ))}
            </div>
          )}
        </div>
      </div>

      <div className="-mx-4 overflow-x-clip px-4">
        <div ref={swipe} className="touch-pan-y">
          {firstHour > 0 && (
            <button onClick={() => setEarly(true)} className="mt-1 flex w-full items-center justify-center gap-1 py-1.5 text-[13px] font-medium text-muted"><ChevronUp size={15} />Früher</button>
          )}

          <div ref={timeline} className="relative mt-1 select-none [overflow-anchor:none]" style={{ '--min': `${px}px`, height: yOf(DAY_END, TOP) } as CSSProperties}
            onClick={(e) => {
              if (loading || e.target !== e.currentTarget) return
              const min = first + (e.clientY - e.currentTarget.getBoundingClientRect().top - TOP) / px
              setCreatingAt(Math.max(0, Math.min(DAY_END - 30, Math.floor(min / 30) * 30)))
            }}>
            {hours.map((h) => (
              <div key={h} className="pointer-events-none absolute inset-x-0 flex items-center gap-2" style={{ top: yOf(h * 60, -8), height: 16 }}>
                <span className={`w-10 shrink-0 text-right text-[12px] tabular-nums text-muted ${isToday && Math.abs(h * 60 - now) * px < 13 ? 'opacity-0' : ''}`}>{formatTime(h * 60)}</span>
                <span className="h-px flex-1 bg-hairline" />
              </div>
            ))}
            {hour >= 150 && hours.slice(0, -1).map((h) => (
              <div key={h} className="pointer-events-none absolute inset-x-0 flex items-center gap-2" style={{ top: yOf(h * 60 + 30, -8), height: 16 }}>
                <span className={`w-10 shrink-0 text-right text-[11px] tabular-nums text-muted/70 ${isToday && Math.abs(h * 60 + 30 - now) * px < 13 ? 'opacity-0' : ''}`}>{formatTime(h * 60 + 30)}</span>
                <span className="flex-1 border-t border-dashed border-hairline" />
              </div>
            ))}

            <div className="pointer-events-none absolute inset-y-0 left-12 right-0">
              {plan.timed.map((item) => {
                const { task, slot, doneToday } = item
                const { lane, lanes: count } = lanes.get(task.id)!
                const minutes = Math.min(Math.max(STEP, slot.minutes), DAY_END - slot.start_min)
                const height = Math.max(BLOCK_MIN, minutes * px - 2)
                const color = colorOf(task)
                const small = height < 40
                // Ab drei nebeneinander ist es zu schmal für Titel und Haken in einer Reihe
                const narrow = count > 2 && !small
                const routine = task.routine_id && routineById.has(task.routine_id)
                const byOther = doneToday && doneToday.user_id !== uid
                return (
                  <div key={task.id} onPointerDown={doneToday ? undefined : (e) => press(e, { id: task.id, minutes: slot.minutes, start: slot.start_min })}
                    className={`pointer-events-auto absolute flex overflow-hidden rounded-[10px] ${narrow ? 'flex-col' : 'gap-1'} ${doneToday ? 'opacity-55' : 'grab'} ${drag?.source.id === task.id ? 'opacity-30' : ''}`}
                    style={{ top: yOf(slot.start_min, 1), height: tall(minutes), left: `${(lane / count) * 100}%`, width: `calc(${100 / count}% - 3px)`, background: `color-mix(in srgb, ${color} 20%, var(--paper))`, borderLeft: `4px solid ${color}` }}>
                    <button onClick={clicked(() => (doneToday ? setEditing(task) : setPlanning(task)))} aria-label={`${task.title}, ${formatTime(slot.start_min)} bis ${formatTime(slot.start_min + slot.minutes)}`}
                      className={`min-h-0 min-w-0 flex-1 text-left ${narrow ? 'px-1' : 'px-2'} ${small ? 'flex items-center gap-1.5' : 'flex flex-col justify-start py-1'}`}>
                      <span className={`font-semibold leading-tight ${narrow ? 'line-clamp-3 w-full break-words text-[11px]' : small ? 'truncate text-[13px]' : 'w-full truncate text-[15px]'} ${doneToday ? 'line-through' : ''}`}>{task.title}</span>
                      <span className={`truncate text-[12px] leading-tight tabular-nums text-muted ${small ? 'shrink-0' : 'mt-0.5 w-full'} ${(small && count > 1) || narrow ? 'hidden' : ''}`}>
                        {small ? formatTime(slot.start_min) : count > 1 ? [formatTime(slot.start_min)] : [`${formatTime(slot.start_min)} bis ${formatTime(slot.start_min + slot.minutes)}`, contextOf(task)].filter(Boolean).join(' · ')}
                      </span>
                    </button>
                    {isToday && (!narrow || height > 60) && (routine && !doneToday ? (
                      <button data-nodrag onClick={() => navigate(`/spielen/${task.routine_id}`)} aria-label={`${task.title} starten`} className={`grid shrink-0 place-items-center ${narrow ? 'h-8 w-full' : small ? `w-10 ${count > 2 ? 'hidden' : ''}` : 'h-10 w-10'}`}>
                        <span className="grid h-[22px] w-[22px] place-items-center rounded-full text-white" style={{ background: color }}><Play size={10} fill="currentColor" strokeWidth={0} className="ml-px" /></span>
                      </button>
                    ) : (
                      <button data-nodrag disabled={toggler.pending || Boolean(byOther)} onClick={() => complete(item)} aria-pressed={Boolean(doneToday)} aria-label={doneToday ? `${task.title} wieder öffnen` : `${task.title} erledigen`} className={`grid shrink-0 place-items-center ${narrow ? 'h-8 w-full' : small ? `w-10 ${count > 2 ? 'hidden' : ''}` : 'h-10 w-10'}`}>
                        <span className={`grid h-5 w-5 place-items-center rounded-full ${doneToday ? 'animate-pop bg-positive' : 'border-[1.5px] border-muted/60'}`}>
                          {doneToday && <svg viewBox="0 0 24 24" className="h-3.5 w-3.5" fill="none" stroke="white" strokeWidth={3.4} strokeLinecap="round" strokeLinejoin="round" aria-hidden><path d="M5 12.5l4.5 4.5L19 7.5" /></svg>}
                        </span>
                      </button>
                    ))}
                  </div>
                )
              })}

              {plan.timed.filter((x) => !x.doneToday && Math.max(STEP, x.slot.minutes) * px >= BLOCK_MIN).map(({ task, slot }) => {
                const { lane, lanes: count } = lanes.get(task.id)!
                const end = Math.min(DAY_END, slot.start_min + Math.max(STEP, slot.minutes))
                return (
                  <div key={task.id} data-resize={task.id} aria-hidden onPointerDown={(e) => press(e, { id: task.id, minutes: slot.minutes, start: slot.start_min }, true)} onClick={clicked(() => setPlanning(task))}
                    className={`grab pointer-events-auto absolute flex h-4 w-11 -translate-x-1/2 items-center justify-center ${drag ? 'opacity-0' : ''}`}
                    style={{ top: yOf(end, -11), left: `${((lane + (count > 2 ? 0.5 : 0.7)) / count) * 100}%`, maxWidth: `${60 / count}%` }}>
                    <span className="h-[3px] w-5 max-w-full rounded-full" style={{ background: `color-mix(in srgb, ${colorOf(task)} 65%, transparent)` }} />
                  </div>
                )
              })}

              {preview && dragged && (
                <div className="absolute inset-x-0 z-10 rounded-[10px] border-2 border-dashed" style={{ top: yOf(preview.start, 1), height: tall(Math.max(STEP, Math.min(preview.minutes, DAY_END - preview.start))), borderColor: colorOf(dragged), background: `color-mix(in srgb, ${colorOf(dragged)} 14%, transparent)` }} />
              )}
            </div>

            {isToday && (
              <div className="pointer-events-none absolute inset-x-0 z-20 flex items-center gap-1" style={{ top: yOf(now, -8), height: 16 }}>
                <span className="w-11 shrink-0 rounded-full bg-danger text-center text-[11px] font-bold leading-4 tabular-nums text-white">{formatTime(now)}</span>
                <span className="h-[1.5px] flex-1 bg-danger" />
              </div>
            )}
          </div>

        </div>
      </div>

      <button onClick={() => setCreatingAt(nextFree)} className="mx-auto mt-3 flex items-center gap-1.5 text-[15px] font-semibold text-accent"><Plus size={16} strokeWidth={2.5} />Aufgabe mit Uhrzeit</button>
      <CalendarConnect compact />

      {drag && dragged && (
        <div aria-hidden className="pointer-events-none fixed z-50 max-w-60 -translate-x-1/2 rounded-2xl bg-[var(--paper)] px-3.5 py-2 text-center shadow-[0_12px_32px_-8px_rgb(0_0_0/0.4)]"
          style={{ left: Math.min(Math.max(drag.x, 130), window.innerWidth - 130), top: preview ? drag.y - 34 : drag.y + 44, transform: preview ? 'translateY(-100%)' : undefined }}>
          <p className="truncate text-[14px] font-semibold">{dragged.title}</p>
          <p className="text-[13px] font-semibold tabular-nums text-accent">
            {preview ? `${formatTime(preview.start)} bis ${formatTime(preview.start + preview.minutes)}${drag.target?.type === 'length' ? `, ${formatDuration(preview.minutes)}` : ''}`
              : drag.target?.type === 'day' ? formatDueDate(drag.target.key)
              : drag.target?.type === 'tray' ? 'Ohne Uhrzeit'
              : formatDuration(drag.source.minutes)}
          </p>
        </div>
      )}

      <Sheet open={Boolean(planning)} onClose={() => setPlanning(null)} title="Uhrzeit">
        {planning && (
          <SlotSheet key={planning.id} task={planning} slot={slotOn(slots, planning, day)} day={day} suggestedStart={nextFree} minutes={minutesOf(planning)} once={isMissed(planning)}
            onEdit={() => { setEditing(planning); setPlanning(null) }}
            onSave={(start, minutes, always) => {
              void save({ task: planning, day, start, minutes, always, dueDate: start === null ? undefined : dueDateFor(planning, day, todayKey) })
              setPlanning(null)
            }} />
        )}
      </Sheet>
      <Sheet open={Boolean(editing) || creatingAt !== null} onClose={() => { setEditing(null); setCreatingAt(null) }} title={editing ? 'Aufgabe bearbeiten' : `${formatDueDate(day, fromDateKey(todayKey))}, ${formatTime(creatingAt ?? 0)}`}>
        <TaskForm key={editing?.id ?? `neu-${creatingAt}`} task={editing ?? undefined} defaultDate={day} defaultTime={creatingAt ?? undefined}
          categories={categories.data ?? []} groups={groups.data ?? []} members={members.data ?? []} onDone={() => { setEditing(null); setCreatingAt(null) }} />
      </Sheet>
    </div>
  )
}
