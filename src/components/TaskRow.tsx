import { Check, Repeat, UserRound } from 'lucide-react'
import type { Task } from '../lib/types'
import { describeRecurrence } from '../lib/schedule'
import { XP_BY_DIFFICULTY } from '../lib/xp'

interface Props {
  task: Task
  done: boolean
  doneBy?: string | null
  context?: { label: string; color?: string } | null
  assigneeName?: string | null
  disabled?: boolean
  onToggle: () => void
  onOpen: () => void
}

export function TaskRow({ task, done, doneBy, context, assigneeName, disabled, onToggle, onOpen }: Props) {
  return (
    <div className="flex items-center gap-3 px-4 py-3">
      <button
        onClick={onToggle}
        disabled={disabled}
        aria-label={done ? `${task.title} wieder öffnen` : `${task.title} erledigen`}
        className={`grid h-[26px] w-[26px] shrink-0 place-items-center rounded-full transition ${
          done ? 'animate-pop bg-positive text-white' : 'border-[1.5px] border-muted/50 active:scale-90'
        } disabled:cursor-not-allowed`}
      >
        {done && <Check size={16} strokeWidth={3} />}
      </button>
      <button onClick={onOpen} className="min-w-0 flex-1 text-left">
        <p className={`truncate text-[16px] ${done ? 'text-muted line-through decoration-muted/60' : ''}`}>{task.title}</p>
        <div className="mt-0.5 flex flex-wrap items-center gap-x-2.5 gap-y-0.5 text-[12px] text-muted">
          {context && (
            <span className="inline-flex items-center gap-1">
              {context.color && <span className="h-2 w-2 rounded-full" style={{ background: context.color }} />}
              {context.label}
            </span>
          )}
          {task.recurrence !== 'none' && (
            <span className="inline-flex items-center gap-1"><Repeat size={11} />{describeRecurrence(task)}</span>
          )}
          {assigneeName && !(done && doneBy) && <span className="inline-flex items-center gap-1"><UserRound size={11} />{assigneeName}</span>}
          {done && doneBy && <span className="text-positive">Erledigt von {doneBy}</span>}
        </div>
      </button>
      <span className={`text-[13px] font-semibold tabular-nums ${done ? 'text-muted' : 'text-xp'}`}>+{XP_BY_DIFFICULTY[task.difficulty]}</span>
    </div>
  )
}

/** Gruppierte Liste im iOS-Stil: eine Glasfläche, Trennlinien zwischen den Zeilen */
export function TaskList({ children }: { children: React.ReactNode }) {
  return <div className="glass divide-y divide-hairline overflow-hidden rounded-[22px]">{children}</div>
}
