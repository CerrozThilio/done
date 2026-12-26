import { useState } from 'react'
import { Link } from 'react-router-dom'
import { ChevronRight, Target, X } from 'lucide-react'
import { nextStep } from '../lib/goals'
import type { Category, Goal, Task } from '../lib/types'
import { GoalBar, goalStatus } from './Goals'

const DISMISSED_KEY = 'done:goal-invite-dismissed'

/** Woran ich gerade arbeite: höchstens drei Ziele, das mit dem nächsten Termin zuerst (so sortiert der Server) */
export function GoalsToday({ goals, tasks, doneOneOff, categories, onToday }: { goals: Goal[]; tasks: Task[]; doneOneOff: Set<string>; categories: Map<string, Category>; /** Aufgaben, die oben schon in der Liste stehen */ onToday: Set<string> }) {
  const [dismissed, setDismissed] = useState(() => localStorage.getItem(DISMISSED_KEY) === '1')
  const open = goals.filter((g) => !g.achieved_at)
  if (!open.length) {
    if (goals.length || dismissed) return null
    return (
      <div className="card flex items-center gap-3 py-3.5">
        <Link to="/fortschritt?ansicht=ziele" className="flex min-w-0 flex-1 items-center gap-3">
          <Target size={22} className="shrink-0 text-accent" />
          <span className="min-w-0"><span className="block text-[16px] font-semibold">Was willst du erreichen?</span><span className="block text-[13px] text-muted">Setz dir ein Ziel, Schritt für Schritt</span></span>
        </Link>
        <button className="btn-icon h-8 w-8 shrink-0 text-muted" aria-label="Hinweis ausblenden" onClick={() => { localStorage.setItem(DISMISSED_KEY, '1'); setDismissed(true) }}><X size={15} /></button>
      </div>
    )
  }
  return (
    <section>
      <div className="mb-2 flex items-baseline justify-between gap-3 px-1">
        <h2 className="section-title">Deine Ziele</h2>
        {open.length > 3 && <Link to="/fortschritt?ansicht=ziele" className="text-[13px] font-semibold text-accent">Alle {open.length}</Link>}
      </div>
      <div className="glass divide-y divide-hairline overflow-hidden rounded-[22px]">
        {open.slice(0, 3).map((g) => {
          const next = g.by_steps ? nextStep(g.id, tasks, doneOneOff) : undefined
          return (
            <Link key={g.id} to={`/ziele/${g.id}`} className="block px-4 py-3">
              <span className="mb-2 flex items-center gap-2">
                <span className="min-w-0 flex-1 truncate text-[16px] font-semibold">{g.title}</span>
                <span className="shrink-0 text-[13px] tabular-nums text-muted">{goalStatus(g)}</span>
                <ChevronRight size={16} className="shrink-0 text-muted" />
              </span>
              <GoalBar goal={g} color={categories.get(g.category_id ?? '')?.color ?? 'var(--accent)'} />
              {next && !onToday.has(next.id) && <span className="mt-1.5 block truncate text-[13px] text-muted">Als Nächstes: {next.title}</span>}
            </Link>
          )
        })}
      </div>
    </section>
  )
}
