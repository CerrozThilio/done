import { useMemo, useState } from 'react'
import { CalendarClock, Lightbulb, ListChecks, Trash2, Wand2 } from 'lucide-react'
import { Link } from 'react-router-dom'
import type { Category, Group, GroupMember, Task } from '../lib/types'
import { DIFFICULTY_LABEL, XP_BY_DIFFICULTY, type Difficulty } from '../lib/xp'
import { formatDueDate, isDueOn, snoozeOptions, toDateKey } from '../lib/schedule'
import { formatAmount, parseAmount, useGoals } from '../lib/goals'
import { quickParse } from '../lib/quickParse'
import { useTaskToggle } from '../lib/useTaskToggle'
import { suggestDifficulty } from '../lib/effort'
import { useArchiveTask, usePlaceTask, useRoutines, useSaveTask, useSnoozeTask, useTaskSlots, type TaskInput } from '../lib/queries'
import { useToast } from './Toast'
import { RhythmPicker, type Rhythm } from './RhythmPicker'
import { TimeField } from './TimeField'
import { Switch } from './Switch'
import { defaultMinutes, formatTime, parseTime } from '../lib/dayplan'
import { friendlyError } from '../lib/errors'

interface Props {
  task?: Task
  categories: Category[]
  groups: Group[]
  members?: GroupMember[]
  defaultGroupId?: string | null
  defaultCategoryId?: string
  /** Aus dem Kalender: Tag und Uhrzeit (Minuten) der angetippten Stelle */
  defaultDate?: string
  defaultTime?: number
  /** Heute offen, obwohl der Wochentag schon vorbei ist */
  missed?: boolean
  onDone: () => void
}

const DIFFS: Difficulty[] = ['easy', 'medium', 'hard']

export function TaskForm({ task, categories, groups, members, defaultGroupId, defaultCategoryId, defaultDate, defaultTime, missed, onDone }: Props) {
  const toast = useToast()
  const save = useSaveTask()
  const archive = useArchiveTask()
  const [title, setTitle] = useState(task?.title ?? '')
  const [note, setNote] = useState(task?.note ?? '')
  const [difficulty, setDifficulty] = useState<Difficulty>(task?.difficulty ?? 'medium')
  const [touchedDifficulty, setTouchedDifficulty] = useState(Boolean(task))
  const snooze = useSnoozeTask()
  const toggler = useTaskToggle()
  const goals = useGoals()
  const [rhythm, setRhythm] = useState<Rhythm>({
    recurrence: task?.recurrence ?? 'none',
    weekdays: task?.weekdays ?? [],
    dueDate: (task ? task.due_date : defaultDate) ?? '',
    count: task?.interval_count ?? 2,
    unit: task?.interval_unit ?? 'week',
    fromDone: task?.interval_from_done ?? true,
  })
  const slots = useTaskSlots()
  const routines = useRoutines()
  const place = usePlaceTask()
  // Wiederkehrendes zeigt hier die Uhrzeit, die jedes Mal gilt. Einzelne Tage verschiebt der Kalender.
  const slot = task ? slots.data?.find((s) => s.task_id === task.id && s.start_min !== null && (task.recurrence === 'none' || s.day === null)) : undefined
  const savedTime = slot ? formatTime(slot.start_min!) : ''
  // null: hier nicht angefasst, es gilt der gespeicherte Stand
  const [timeInput, setTime] = useState<string | null>(defaultTime !== undefined ? formatTime(defaultTime) : null)
  const time = timeInput ?? savedTime
  const [goalId, setGoalId] = useState(task?.goal_id ?? '')
  const [goalAmount, setGoalAmount] = useState(String(task?.goal_amount ?? 1).replace('.', ','))
  const [alreadyDone, setAlreadyDone] = useState(false)
  const [groupId, setGroupId] = useState<string>(task?.group_id ?? defaultGroupId ?? '')
  // Neue Aufgabe: zuletzt gewählten Bereich vorschlagen statt still den ersten Bereich (sonst landet alles in "Gesundheit")
  const [categoryId, setCategoryId] = useState<string>(() => {
    if (task) return task.category_id ?? categories[0]?.id ?? ''
    const last = defaultCategoryId ?? readLastCategory()
    return categories.some((c) => c.id === last) ? last! : categories[0]?.id ?? ''
  })
  const [assigneeId, setAssigneeId] = useState<string>(task?.assignee_id ?? '')

  const suggestion = useMemo(() => suggestDifficulty(title), [title])
  const effectiveDifficulty = !touchedDifficulty && suggestion ? suggestion.difficulty : difficulty
  const groupMembers = members?.filter((m) => m.group_id === groupId) ?? []

  const { recurrence, weekdays } = rhythm

  function changeRhythm(patch: Partial<Rhythm>) {
    setRhythm((r) => {
      const next = { ...r, ...patch }
      // Ein Intervall braucht immer einen nächsten Termin
      if (next.recurrence === 'interval' && !next.dueDate) next.dueDate = toDateKey(new Date())
      return next
    })
  }

  // Zeitangabe im Titel, z. B. „jeden Dienstag“: nur als Angebot, nichts passiert von selbst
  const quick = useMemo(() => (task ? null : quickParse(title)), [title, task])
  function applyQuick() {
    if (!quick) return
    setTitle(quick.title)
    if (quick.time !== undefined) setTime(formatTime(quick.time))
    if (quick.recurrence) changeRhythm({
      recurrence: quick.recurrence, weekdays: quick.weekdays ?? [], dueDate: quick.due_date ?? '',
      ...(quick.interval_count && quick.interval_unit ? { count: quick.interval_count, unit: quick.interval_unit } : {}),
    })
  }

  // Nur Ziele, die Beiträge sammeln und zum Ort der Aufgabe passen
  const fittingGoals = (goals.data ?? []).filter((g) => g.kind === 'sum' && (g.group_id ?? '') === groupId && (!g.achieved_at || g.id === task?.goal_id) && (!g.by_steps || recurrence === 'none'))
  const goal = fittingGoals.find((g) => g.id === goalId)

  const today = new Date()
  const snoozed = task?.snoozed_until && task.snoozed_until > toDateKey(today) ? task.snoozed_until : null
  const canSnooze = task && !snoozed && (missed || isDueOn(task, today))

  async function moveTo(patch: Parameters<typeof snooze.mutateAsync>[0]['patch']) {
    try {
      await snooze.mutateAsync({ id: task!.id, patch })
      const key = 'due_date' in patch ? patch.due_date : patch.snoozed_until
      toast(key ? `Kommt wieder: ${formatDueDate(key)}` : 'Wieder auf Heute')
      onDone()
    } catch (err) { toast(friendlyError(err), 'error') }
  }

  async function saveTime(saved: Task) {
    const once = saved.recurrence === 'none'
    const start = time ? parseTime(time) : null
    const switched = task && once !== (task.recurrence === 'none')
    const undated = task?.due_date && once && !saved.due_date
    if (time === savedTime && !(time && (switched || undated))) return
    const todayKey = toDateKey(new Date())
    const planned = !undated && slot?.day && slot.day > todayKey ? slot.day : todayKey
    const day = once ? (saved.due_date && saved.due_date > todayKey ? saved.due_date : saved.due_date ? todayKey : planned) : todayKey
    const routine = routines.data?.find((r) => r.id === saved.routine_id)
    // Die Aufgabe selbst ist schon gespeichert: scheitert nur die Uhrzeit, bleibt das Formular nicht hängen
    try { await place.mutateAsync({ task: saved, day, start, minutes: slot?.minutes ?? defaultMinutes(saved, routine), always: !once }) }
    catch { toast('Gespeichert, aber ohne die Uhrzeit. Versuch es im Kalender noch mal.', 'error') }
  }

  async function submit(e: React.FormEvent) {
    e.preventDefault()
    if (!title.trim()) return
    if (recurrence === 'weekly' && weekdays.length === 0) {
      toast('Wähle mindestens einen Wochentag.', 'error')
      return
    }
    const amount = goal && !goal.by_steps ? parseAmount(goalAmount) : 1
    if (!amount || amount <= 0) {
      toast('Trag ein, wie viel ein Haken zum Ziel beiträgt.', 'error')
      return
    }
    const done = alreadyDone && recurrence === 'none' && !task
    const input: TaskInput = {
      title: title.trim(),
      note: note.trim() || null,
      difficulty: effectiveDifficulty,
      recurrence,
      weekdays,
      due_date: (recurrence === 'none' && !done) || recurrence === 'interval' ? rhythm.dueDate || null : null,
      ...(recurrence === 'interval' ? { interval_count: rhythm.count, interval_unit: rhythm.unit, interval_from_done: rhythm.fromDone } : {}),
      // Ziele noch nicht geladen: Verknüpfung nicht versehentlich lösen
      ...(goals.data ? { goal_id: goal?.id ?? null, goal_amount: amount } : {}),
      // Neuer Rhythmus oder Termin: eine alte Verschiebung gilt nicht mehr
      ...(task && (recurrence !== task.recurrence || rhythm.dueDate !== (task.due_date ?? '') || weekdays.join() !== task.weekdays.join()) ? { snoozed_until: null } : {}),
      group_id: groupId || null,
      category_id: groupId ? null : categoryId || null,
      assignee_id: groupId && assigneeId ? assigneeId : null,
    }
    try {
      const saved = await save.mutateAsync({ id: task?.id, input })
      if (!done) await saveTime(saved)
      // Feier und Punkte laufen über denselben Weg wie jedes Abhaken
      if (done) await toggler.toggle(saved, toDateKey(new Date()), false)
      if (!groupId && categoryId) writeLastCategory(categoryId)
      onDone()
    } catch (err) {
      toast(friendlyError(err), 'error')
    }
  }

  async function remove() {
    if (!task) return
    const msg = task.group_id
      ? `„${task.title}“ löschen? Die Aufgabe verschwindet für alle in der Gruppe.`
      : `„${task.title}“ löschen?`
    if (!window.confirm(msg)) return
    try {
      await archive.mutateAsync(task.id)
      onDone()
    } catch (err) {
      toast(friendlyError(err), 'error')
    }
  }

  return (
    <form onSubmit={submit} className="space-y-5">
      {(canSnooze || snoozed) && (
        <div className="rounded-2xl bg-fill p-3">
          <p className="mb-2 flex items-center gap-1.5 px-1 text-[13px] font-medium text-muted"><CalendarClock size={15} />{snoozed ? `Verschoben auf ${formatDueDate(snoozed)}` : 'Heute nicht?'}</p>
          <div className="flex flex-wrap gap-2">
            {snoozed
              ? <button type="button" className="date-chip date-chip-off" disabled={snooze.isPending} onClick={() => moveTo({ snoozed_until: null })}>Zurückholen</button>
              : snoozeOptions(task!, today).map((o) => (
                <button type="button" key={o.label} className="date-chip date-chip-off" disabled={snooze.isPending} onClick={() => moveTo(o.patch)}>{o.label}</button>
              ))}
          </div>
        </div>
      )}
      <div>
        <label className="label" htmlFor="title">Was steht an?</label>
        <input id="title" className="input" autoFocus={!task} value={title} onChange={(e) => setTitle(e.target.value)} placeholder="z. B. Bad putzen jeden Samstag" maxLength={120} required />
        {quick && (
          <button type="button" onClick={applyQuick} className="mt-2 inline-flex items-center gap-1.5 rounded-full bg-accent/12 px-3 py-1.5 text-[14px] font-semibold text-accent">
            <Wand2 size={14} />{quick.label} übernehmen
          </button>
        )}
      </div>

      <div>
        <span className="label">Aufwand</span>
        <div className="segmented grid-cols-3">
          {DIFFS.map((d) => (
            <button
              type="button"
              key={d}
              onClick={() => { setDifficulty(d); setTouchedDifficulty(true) }}
              className={`segment py-2 ${effectiveDifficulty === d ? 'segment-on' : ''}`}
            >
              {DIFFICULTY_LABEL[d]}
              <span className="block text-[11px] font-semibold text-xp">{XP_BY_DIFFICULTY[d]} XP</span>
            </button>
          ))}
        </div>
        {suggestion && (
          <p className="mt-2 flex items-start gap-1.5 px-1 text-[13px] leading-snug text-muted">
            <Lightbulb size={14} className="mt-0.5 shrink-0 text-accent" />
            <span>
              Vorschlag: <span className="font-semibold text-fg">{DIFFICULTY_LABEL[suggestion.difficulty]}</span>, {suggestion.reason}.
              {touchedDifficulty && suggestion.difficulty !== difficulty && (
                <button type="button" className="ml-1 font-semibold text-accent" onClick={() => setDifficulty(suggestion.difficulty)}>übernehmen</button>
              )}
            </span>
          </p>
        )}
      </div>

      <div>
        <label className="label" htmlFor="where">Für wen?</label>
        <select id="where" className="input" value={groupId} onChange={(e) => { setGroupId(e.target.value); setAssigneeId(''); setGoalId('') }}>
          <option value="">Nur für mich</option>
          {groups.map((g) => <option key={g.id} value={g.id}>Gruppe: {g.name}</option>)}
        </select>
      </div>

      {groupId ? (
        <div>
          <label className="label" htmlFor="assignee">Wer macht's?</label>
          <select id="assignee" className="input" value={assigneeId} onChange={(e) => setAssigneeId(e.target.value)}>
            <option value="">Wer zuerst kommt</option>
            {groupMembers.map((m) => <option key={m.user_id} value={m.user_id}>{m.profiles?.display_name ?? 'Mitglied'}</option>)}
          </select>
        </div>
      ) : (
        <div>
          <label className="label" htmlFor="category">Lebensbereich</label>
          <select id="category" className="input" value={categoryId} onChange={(e) => setCategoryId(e.target.value)}>
            {categories.map((c) => <option key={c.id} value={c.id}>{c.name}</option>)}
          </select>
        </div>
      )}

      <RhythmPicker value={rhythm} onChange={changeRhythm} />

      {!(alreadyDone && recurrence === 'none' && !task) && (
        <div>
          <span className="label">Uhrzeit (optional)</span>
          <TimeField value={time} onChange={setTime} />
          {time && (
            <p className="mt-2 px-1 text-[13px] text-muted">
              {recurrence !== 'none' ? 'Gilt jedes Mal. Einzelne Tage kannst du im Kalender verschieben.' : rhythm.dueDate || slot ? null : 'Ohne Datum gilt sie für heute.'}
              {groupId ? ' Die Uhrzeit siehst nur du.' : ''}
            </p>
          )}
        </div>
      )}

      {!task && recurrence === 'none' && (
        <div className="flex items-center justify-between gap-3 px-1">
          <span className="text-[15px]">Schon erledigt</span>
          <Switch checked={alreadyDone} label="Schon erledigt" onChange={setAlreadyDone} />
        </div>
      )}

      {fittingGoals.length > 0 && (
        <div>
          <label className="label" htmlFor="goal">Zahlt ein auf</label>
          <select id="goal" className="input" value={goal ? goalId : ''} onChange={(e) => setGoalId(e.target.value)}>
            <option value="">Kein Ziel</option>
            {fittingGoals.map((g) => <option key={g.id} value={g.id}>{g.title}</option>)}
          </select>
          {goal?.by_steps && !task?.step_order && <p className="mt-2 px-1 text-[13px] text-muted">Wird der letzte Schritt dieses Ziels.</p>}
          {goal && !goal.by_steps && (
            <label className="mt-2 flex items-center gap-2 px-1 text-[15px]">
              <span className="text-muted">Jeder Haken zählt</span>
              <input className="w-20 rounded-lg bg-fill px-3 py-1.5 text-right text-[16px] outline-none ring-accent focus:ring-2" inputMode="decimal" value={goalAmount} onChange={(e) => setGoalAmount(e.target.value)} aria-label="Beitrag pro Haken" />
              <span>{goal.unit || 'Mal'}</span>
              <span className="ml-auto text-[13px] text-muted">{formatAmount(goal.current)} / {formatAmount(goal.target_value)}</span>
            </label>
          )}
        </div>
      )}

      {task?.routine_id && (
        <Link to={`/routine/${task.routine_id}`} className="btn-ghost w-full"><ListChecks size={18} />Schritte bearbeiten</Link>
      )}

      <div>
        <label className="label" htmlFor="note">Notiz (optional)</label>
        <textarea id="note" className="input min-h-20" value={note} onChange={(e) => setNote(e.target.value)} maxLength={1000} />
      </div>

      <div className="flex gap-2 pt-1">
        {task && (
          <button type="button" onClick={remove} className="btn-ghost px-4 text-danger" aria-label="Aufgabe löschen"><Trash2 size={18} /></button>
        )}
        <button type="submit" className="btn-primary flex-1" disabled={save.isPending || place.isPending || toggler.pending || !title.trim()}>
          {task ? 'Speichern' : alreadyDone && recurrence === 'none' ? 'Eintragen' : 'Hinzufügen'}
        </button>
      </div>
    </form>
  )
}

const LAST_CATEGORY_KEY = 'done.lastCategory'
function readLastCategory(): string | null {
  try { return localStorage.getItem(LAST_CATEGORY_KEY) } catch { return null }
}
function writeLastCategory(id: string) {
  try { localStorage.setItem(LAST_CATEGORY_KEY, id) } catch { /* privater Modus: egal */ }
}
