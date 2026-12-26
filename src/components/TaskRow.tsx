import { useState } from 'react'
import { Clock, Play, Repeat, UserRound } from 'lucide-react'
import type { Task } from '../lib/types'
import { describeRecurrence, fromDateKey } from '../lib/schedule'
import { XP_BY_DIFFICULTY } from '../lib/xp'
import { haptic } from '../lib/feedback'

interface Props {
  task: Task
  done: boolean
  doneBy?: string | null
  context?: { label: string; color?: string } | null
  assigneeName?: string | null
  disabled?: boolean
  /** Liefert true, wenn der Server das Abhaken bestätigt hat */
  onToggle: () => Promise<boolean> | void
  /** Ohne onOpen ist der Titel reiner Text */
  onOpen?: () => void
  /** Routine: statt Abhaken öffnet sich der Player */
  onPlay?: () => void
  /** Abweichende XP-Anzeige, z. B. „bis 45“ bei Routinen */
  xpLabel?: string
  /** Liegen geblieben: Tag, von dem die Aufgabe stammt */
  missed?: string | null
  /** Uhrzeit, z. B. „14:00“ */
  time?: string | null
  /** Große Darstellung für die eine Sache, die als Nächstes dran ist */
  big?: boolean
}

// Funken rund um den Haken: 8 Richtungen, leicht versetzt
const SPARKS = Array.from({ length: 8 }, (_, i) => {
  const a = (i / 8) * Math.PI * 2 + 0.2
  const r = 22 + (i % 2) * 6
  return { dx: `${Math.cos(a) * r}px`, dy: `${Math.sin(a) * r}px`, size: i % 2 ? 4 : 5 }
})

export function TaskRow({ task, done, doneBy, context, assigneeName, disabled, onToggle, onOpen, onPlay, xpLabel, missed, time, big }: Props) {
  // Optimistisch: der Haken erscheint sofort, nicht erst nach der Server-Antwort
  const [optimistic, setOptimistic] = useState<boolean | null>(null)
  const [burst, setBurst] = useState(0)
  const shown = optimistic ?? done
  const xp = XP_BY_DIFFICULTY[task.difficulty]
  const accent = context?.color ?? 'var(--positive)'

  async function handle() {
    const next = !shown
    setOptimistic(next)
    if (next) { setBurst((b) => b + 1); haptic('tap') }
    try {
      const ok = await onToggle()
      if (ok === false) setBurst(0)
    } finally {
      setOptimistic(null)
    }
  }

  const interactive = Boolean((onPlay && !shown) || onOpen)
  const Tag = interactive ? 'button' : 'div'
  return (
    <div key={burst} className={`flex items-center gap-3 px-4 py-3 ${burst ? 'animate-row-flash' : ''}`}>
      {onPlay && !shown ? (
        <button onClick={onPlay} aria-label={`${task.title} starten`}
          className="grid h-[26px] w-[26px] shrink-0 place-items-center rounded-full text-white transition active:scale-90"
          style={{ background: context?.color ?? 'var(--accent)' }}>
          <Play size={12} fill="currentColor" strokeWidth={0} className="ml-[1px]" />
        </button>
      ) : (
      <button
        onClick={handle}
        disabled={disabled || optimistic !== null}
        aria-label={shown ? `${task.title} wieder öffnen` : `${task.title} erledigen`}
        aria-pressed={shown}
        className={`relative grid h-[26px] w-[26px] shrink-0 place-items-center rounded-full transition ${
          shown ? '' : 'border-[1.5px] border-muted/50 active:scale-90'
        } disabled:cursor-not-allowed`}
      >
        {shown && (
          <>
            {burst > 0 && <span className="animate-ripple absolute inset-0 rounded-full bg-positive" aria-hidden />}
            {burst > 0 && SPARKS.map((p, i) => (
              <span
                key={i}
                aria-hidden
                className="animate-spark absolute left-1/2 top-1/2 rounded-full"
                style={{ width: p.size, height: p.size, marginLeft: -p.size / 2, marginTop: -p.size / 2, background: i % 2 ? accent : 'var(--positive)', ['--dx' as string]: p.dx, ['--dy' as string]: p.dy }}
              />
            ))}
            <span className={`absolute inset-0 rounded-full bg-positive ${burst ? 'animate-check-fill' : ''}`} />
            <svg viewBox="0 0 24 24" className="relative h-4 w-4" fill="none" stroke="white" strokeWidth={3.2} strokeLinecap="round" strokeLinejoin="round" aria-hidden>
              <path d="M5 12.5l4.5 4.5L19 7.5" className={`check-path ${burst ? 'animate-check-draw' : ''}`} />
            </svg>
          </>
        )}
      </button>
      )}
      <Tag onClick={onPlay && !shown ? onPlay : onOpen} className="min-w-0 flex-1 text-left">
        <p className={`[overflow-wrap:anywhere] ${big ? 'font-display text-[21px] font-semibold leading-snug' : 'truncate text-[16px]'}`}>
          <span className={`strike ${shown ? 'strike-on text-muted' : ''}`}>{task.title}</span>
        </p>
        <div className="mt-0.5 flex flex-wrap items-center gap-x-2.5 gap-y-0.5 text-[12px] text-muted">
          {time && <span className="inline-flex items-center gap-1 font-semibold tabular-nums text-fg"><Clock size={11} strokeWidth={2.5} />{time}</span>}
          {context && (
            <span className="inline-flex items-center gap-1">
              {context.color && <span className="h-2 w-2 rounded-full" style={{ background: context.color }} />}
              {context.label}
            </span>
          )}
          {task.routine_id && <span className="inline-flex items-center gap-1 font-medium">Routine</span>}
          {task.recurrence !== 'none' && (
            <span className="inline-flex items-center gap-1"><Repeat size={11} />{describeRecurrence(task)}</span>
          )}
          {missed && !done && <span>noch von {fromDateKey(missed).toLocaleDateString('de-DE', { weekday: 'long' })}</span>}
          {assigneeName && !(done && doneBy) && <span className="inline-flex items-center gap-1"><UserRound size={11} />{assigneeName}</span>}
          {done && doneBy && <span className="text-positive">Erledigt von {doneBy}</span>}
        </div>
      </Tag>
      <span className="relative">
        <span className={`text-[13px] font-semibold tabular-nums transition-colors ${shown ? 'text-muted' : 'text-xp'}`}>{xpLabel ?? `+${xp}`}</span>
        {burst > 0 && shown && (
          <span aria-hidden className="animate-xp-float pointer-events-none absolute -top-1 right-0 whitespace-nowrap text-[15px] font-bold text-xp">+{xp} XP</span>
        )}
      </span>
    </div>
  )
}

/** Gruppierte Liste im iOS-Stil: eine Glasfläche, Trennlinien zwischen den Zeilen */
export function TaskList({ children }: { children: React.ReactNode }) {
  return <div className="glass divide-y divide-hairline overflow-hidden rounded-[22px]">{children}</div>
}
