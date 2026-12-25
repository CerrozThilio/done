import { Link } from 'react-router-dom'
import { Check, ChevronRight, Flame, Moon } from 'lucide-react'
import { closestNext, KIND_STYLE, nextLabel, streakWeekDays, type Progress, type StreakInfo } from '../lib/progress'
import { weekRuns } from '../lib/history'
import { GoldStar, StreakBand } from './StreakBand'
import { addDays, toDateKey } from '../lib/schedule'

/** Ein Satz zum Stand der Serie. Ohne Druck: kein Countdown, kein "verloren". */
export function streakLine(s: StreakInfo | undefined): string {
  if (!s) return '\u00a0'
  const yesterday = toDateKey(addDays(new Date(), -1))
  if (s.current === 0) return 'Mit der ersten Aufgabe heute startet eine neue Serie.'
  if (s.rest_days.includes(yesterday) && !s.active_today) return 'Gestern war Ruhetag. Deine Serie läuft weiter.'
  if (!s.active_today) return 'Eine Aufgabe heute, und sie wächst weiter.'
  if (s.current >= s.longest && s.current > 2) return 'Persönlicher Rekord. Schön drangeblieben.'
  return `Rekord: ${s.longest} ${s.longest === 1 ? 'Tag' : 'Tage'}`
}

/** Serie + Woche auf einen Blick. Ohne Druck: kein Countdown, kein "verloren". */
export function StreakCard({ progress }: { progress: Progress | undefined }) {
  const s = progress?.streak
  const days = s ? streakWeekDays(s) : []
  const current = s?.current ?? 0
  // Alles in dieser Zeile gehört zur laufenden Serie
  const runs = weekRuns(days.map((d) => d.key), new Map(days.filter((d) => d.active || d.rest).map((d) => [d.key, 0])))
  const gold = days.length > 0 && days.every((d) => d.active)

  return (
    <Link to="/fortschritt/serie" aria-label="Serie mit Kalender öffnen" className="card block transition active:scale-[0.99]">
      <div className="flex items-center gap-3">
        <span
          className="grid h-11 w-11 shrink-0 place-items-center rounded-full text-white transition-colors"
          style={{ background: current > 0 ? KIND_STYLE.streak.color : 'var(--fill-strong)' }}
        >
          <Flame size={24} strokeWidth={2.2} />
        </span>
        <div className="min-w-0 flex-1">
          <p className="text-[17px] font-semibold leading-tight">
            <span className="tabular-nums">{current}</span> {current === 1 ? 'Tag' : 'Tage'} Serie
          </p>
          <p className="mt-0.5 text-[13px] text-muted">{streakLine(s)}</p>
        </div>
        <ChevronRight size={18} className="shrink-0 text-muted" />
      </div>
      <div className="mt-4" aria-label="Diese Woche">
        <div className="relative grid grid-cols-7">
          {runs.map((r) => <StreakBand key={r.from} from={r.from} to={r.to} gold={gold} />)}
          {days.map((d, i) => (
            <span key={d.key} title={d.rest ? 'Ruhetag' : undefined} style={{ gridColumn: i + 1, gridRow: 1 }} className="relative grid h-10 place-items-center text-[#1c1b19]">
              {d.active ? <Check size={16} strokeWidth={3} /> : d.rest ? <Moon size={15} fill="currentColor" className="opacity-60" />
                : <span className={`h-7 w-7 rounded-full ${d.isToday ? 'border-2 border-dashed border-xp' : 'bg-fill'}`} />}
            </span>
          ))}
          {gold && <GoldStar />}
        </div>
        <div className="mt-1 grid grid-cols-7 text-center text-[11px] font-semibold">
          {days.map((d) => <span key={d.key} className={d.isToday ? 'text-accent' : 'text-muted'}>{d.label}</span>)}
        </div>
      </div>
      <p className="mt-3 text-[12px] text-muted">Ein Ruhetag innerhalb von 7 Tagen unterbricht deine Serie nicht.</p>
    </Link>
  )
}

/** Der nächste Meilenstein als ruhiger Fortschrittsbalken */
export function NextMilestoneCard({ progress }: { progress: Progress | undefined }) {
  const next = closestNext(progress?.next)
  if (!next) return null
  const style = KIND_STYLE[next.kind]
  const Icon = style.icon
  const ratio = Math.min(1, next.current / next.threshold)
  const left = next.threshold - next.current
  const unit = next.kind === 'tasks' ? (left === 1 ? 'Aufgabe' : 'Aufgaben') : next.kind === 'level' ? 'Level' : left === 1 ? 'Tag' : 'Tage'
  return (
    <Link to="/fortschritt#meilensteine" className="card flex items-center gap-3 transition active:scale-[0.99]">
      <span className="grid h-11 w-11 shrink-0 place-items-center rounded-full text-white" style={{ background: style.color }}>
        <Icon size={22} strokeWidth={2.2} />
      </span>
      <div className="min-w-0 flex-1">
        <p className="text-[13px] font-medium text-muted">Nächster Meilenstein</p>
        <p className="truncate text-[15px] font-semibold">{nextLabel(next)}</p>
        <div className="mt-2 h-1.5 overflow-hidden rounded-full bg-fill">
          <div className="animate-grow-x h-full rounded-full" style={{ width: `${Math.max(4, ratio * 100)}%`, background: style.color }} />
        </div>
        <p className="mt-1 text-[12px] text-muted">Noch {left} {unit}</p>
      </div>
      <ChevronRight size={18} className="shrink-0 text-muted" />
    </Link>
  )
}
