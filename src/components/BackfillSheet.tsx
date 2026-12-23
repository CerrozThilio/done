import { useState } from 'react'
import { addDays, toDateKey } from '../lib/schedule'
import { dayItems, isMine } from '../lib/plan'
import type { Category, Completion, Group, Task } from '../lib/types'
import { useTaskToggle } from '../lib/useTaskToggle'
import { Sheet } from './Sheet'
import { TaskList, TaskRow } from './TaskRow'

const DAYS_BACK = 6

/** Vergessen abzuhaken? Bis zu sechs Tage zurück, gezählt wird für den richtigen Tag. */
export function BackfillSheet({ open, onClose, today, uid, tasks, completions, doneOneOff, categories, groups }: {
  open: boolean; onClose: () => void; today: Date; uid: string
  tasks: Task[]; completions: Completion[]; doneOneOff: Set<string>; categories: Map<string, Category>; groups: Group[]
}) {
  const [back, setBack] = useState(1)
  const toggler = useTaskToggle()
  const day = addDays(today, -back)
  const key = toDateKey(day)
  // Frühere Verschiebungen spielen beim Nachtragen keine Rolle, und Wiederkehrendes gab es erst ab dem Anlegen.
  // Routinen lassen sich hier als Ganzes eintragen, ohne den Player.
  const items = dayItems(tasks.filter((t) => isMine(t, uid) && (t.recurrence === 'none' || toDateKey(new Date(t.created_at)) <= key)).map((t) => ({ ...t, snoozed_until: null })), completions, doneOneOff, day).filter((i) => !i.missed)

  return (
    <Sheet open={open} onClose={onClose} title="Nachtragen">
      <div className="-mx-5 mb-4 flex gap-2 overflow-x-auto px-5 [scrollbar-width:none]">
        {Array.from({ length: DAYS_BACK }, (_, i) => i + 1).map((n) => (
          <button key={n} aria-pressed={back === n} onClick={() => setBack(n)} className={`date-chip shrink-0 ${back === n ? 'date-chip-on' : 'date-chip-off'}`}>
            {n === 1 ? 'Gestern' : addDays(today, -n).toLocaleDateString('de-DE', { weekday: 'long' })}
          </button>
        ))}
      </div>
      {items.length === 0 ? <p className="py-6 text-center text-[15px] text-muted">An diesem Tag stand nichts an.</p> : (
        <TaskList>
          {items.map(({ task, doneToday }) => {
            const cat = task.category_id ? categories.get(task.category_id) : null
            const mine = doneToday?.user_id === uid
            const group = groups.find((g) => g.id === task.group_id)
            return (
              <TaskRow key={`${key}${task.id}`} task={task} done={Boolean(doneToday)}
                context={cat ? { label: cat.name, color: cat.color } : group ? { label: group.name } : null}
                disabled={toggler.pending || (Boolean(doneToday) && !mine)}
                onToggle={() => toggler.toggle(task, key, mine)} />
            )
          })}
        </TaskList>
      )}
      <p className="mt-3 px-1 text-[13px] leading-snug text-muted">Zählt für den Tag, an dem du es gemacht hast, auch für deine Serie.</p>
    </Sheet>
  )
}
