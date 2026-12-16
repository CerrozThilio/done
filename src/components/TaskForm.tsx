import { useMemo, useState } from 'react'
import { Lightbulb, Trash2 } from 'lucide-react'
import type { Category, Group, GroupMember, Task } from '../lib/types'
import { DIFFICULTY_LABEL, XP_BY_DIFFICULTY, type Difficulty } from '../lib/xp'
import { WEEKDAY_SHORT, type Recurrence } from '../lib/schedule'
import { suggestDifficulty } from '../lib/effort'
import { useArchiveTask, useSaveTask, type TaskInput } from '../lib/queries'
import { useToast } from './Toast'
import { DateField } from './DateField'
import { friendlyError } from '../lib/errors'

interface Props {
  task?: Task
  categories: Category[]
  groups: Group[]
  members?: GroupMember[]
  defaultGroupId?: string | null
  onDone: () => void
}

const DIFFS: Difficulty[] = ['easy', 'medium', 'hard']

export function TaskForm({ task, categories, groups, members, defaultGroupId, onDone }: Props) {
  const toast = useToast()
  const save = useSaveTask()
  const archive = useArchiveTask()
  const [title, setTitle] = useState(task?.title ?? '')
  const [note, setNote] = useState(task?.note ?? '')
  const [difficulty, setDifficulty] = useState<Difficulty>(task?.difficulty ?? 'medium')
  const [touchedDifficulty, setTouchedDifficulty] = useState(Boolean(task))
  const [recurrence, setRecurrence] = useState<Recurrence>(task?.recurrence ?? 'none')
  const [weekdays, setWeekdays] = useState<number[]>(task?.weekdays ?? [])
  const [dueDate, setDueDate] = useState(task?.due_date ?? '')
  const [groupId, setGroupId] = useState<string>(task?.group_id ?? defaultGroupId ?? '')
  // Neue Aufgabe: zuletzt gewählten Bereich vorschlagen statt still den ersten Bereich (sonst landet alles in "Gesundheit")
  const [categoryId, setCategoryId] = useState<string>(() => {
    if (task) return task.category_id ?? categories[0]?.id ?? ''
    const last = readLastCategory()
    return categories.some((c) => c.id === last) ? last! : categories[0]?.id ?? ''
  })
  const [assigneeId, setAssigneeId] = useState<string>(task?.assignee_id ?? '')

  const suggestion = useMemo(() => suggestDifficulty(title), [title])
  const effectiveDifficulty = !touchedDifficulty && suggestion ? suggestion.difficulty : difficulty
  const groupMembers = members?.filter((m) => m.group_id === groupId) ?? []

  async function submit(e: React.FormEvent) {
    e.preventDefault()
    if (!title.trim()) return
    if (recurrence === 'weekly' && weekdays.length === 0) {
      toast('Wähle mindestens einen Wochentag.', 'error')
      return
    }
    const input: TaskInput = {
      title: title.trim(),
      note: note.trim() || null,
      difficulty: effectiveDifficulty,
      recurrence,
      weekdays,
      due_date: recurrence === 'none' && dueDate ? dueDate : null,
      group_id: groupId || null,
      category_id: groupId ? null : categoryId || null,
      assignee_id: groupId && assigneeId ? assigneeId : null,
    }
    try {
      await save.mutateAsync({ id: task?.id, input })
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
      <div>
        <label className="label" htmlFor="title">Was steht an?</label>
        <input id="title" className="input" autoFocus value={title} onChange={(e) => setTitle(e.target.value)} placeholder="z. B. Bad putzen" maxLength={120} required />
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
        <select id="where" className="input" value={groupId} onChange={(e) => { setGroupId(e.target.value); setAssigneeId('') }}>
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

      <div>
        <span className="label">Wiederholung</span>
        <div className="segmented grid-cols-3">
          {(['none', 'daily', 'weekly'] as Recurrence[]).map((r) => (
            <button type="button" key={r} onClick={() => setRecurrence(r)} className={`segment ${recurrence === r ? 'segment-on' : ''}`}>
              {r === 'none' ? 'Einmalig' : r === 'daily' ? 'Täglich' : 'Wöchentlich'}
            </button>
          ))}
        </div>
        {recurrence === 'weekly' && (
          <div className="mt-3 flex justify-between gap-1.5">
            {WEEKDAY_SHORT.map((label, i) => {
              const d = i + 1
              const on = weekdays.includes(d)
              return (
                <button type="button" key={d} aria-pressed={on} onClick={() => setWeekdays(on ? weekdays.filter((x) => x !== d) : [...weekdays, d])} className={`aspect-square flex-1 rounded-full text-[13px] font-semibold transition ${on ? 'bg-accent text-white' : 'bg-fill text-fg'}`}>
                  {label}
                </button>
              )
            })}
          </div>
        )}
        {recurrence === 'none' && (
          <DateField value={dueDate} onChange={setDueDate} />
        )}
      </div>

      <div>
        <label className="label" htmlFor="note">Notiz (optional)</label>
        <textarea id="note" className="input min-h-20" value={note} onChange={(e) => setNote(e.target.value)} maxLength={1000} />
      </div>

      <div className="flex gap-2 pt-1">
        {task && (
          <button type="button" onClick={remove} className="btn-ghost px-4 text-danger" aria-label="Aufgabe löschen"><Trash2 size={18} /></button>
        )}
        <button type="submit" className="btn-primary flex-1" disabled={save.isPending || !title.trim()}>
          {task ? 'Speichern' : 'Hinzufügen'}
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
