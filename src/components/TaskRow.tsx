import { Check, Repeat, User } from 'lucide-react'
import type { Task } from '../lib/types'
import { describeRecurrence } from '../lib/schedule'
import { XP_BY_DIFFICULTY } from '../lib/xp'

interface Props {
  task: Task
  done: boolean
  doneBy?: string | null
  context?: string | null
  assigneeName?: string | null
  disabled?: boolean
  onToggle: () => void
  onOpen: () => void
}

export function TaskRow({ task, done, doneBy, context, assigneeName, disabled, onToggle, onOpen }: Props) {
  return (
    <div className={`flex items-center gap-3 rounded-2xl border border-line bg-panel p-3 transition ${done ? 'opacity-60' : ''}`}>
      <button
        onClick={onToggle}
        disabled={disabled}
        aria-label={done ? `${task.title} wieder öffnen` : `${task.title} erledigen`}
        className={`grid h-8 w-8 shrink-0 place-items-center rounded-full border-2 transition ${
          done ? 'border-emerald-400 bg-emerald-400 text-ink' : 'border-line hover:border-brand'
        } disabled:cursor-not-allowed`}
      >
        {done && <Check size={18} strokeWidth={3} />}
      </button>
      <button onClick={onOpen} className="min-w-0 flex-1 text-left">
        <p className={`truncate font-medium ${done ? 'line-through' : ''}`}>{task.title}</p>
        <div className="mt-0.5 flex flex-wrap items-center gap-x-2 gap-y-0.5 text-xs text-muted">
          {context && <span>{context}</span>}
          {task.recurrence !== 'none' && (
            <span className="inline-flex items-center gap-0.5"><Repeat size={11} />{describeRecurrence(task)}</span>
          )}
          {assigneeName && !(done && doneBy) && <span className="inline-flex items-center gap-0.5"><User size={11} />{assigneeName}</span>}
          {done && doneBy && <span className="text-emerald-400">✓ {doneBy}</span>}
        </div>
      </button>
      <span className="chip bg-xp/15 text-xp">+{XP_BY_DIFFICULTY[task.difficulty]} XP</span>
    </div>
  )
}
