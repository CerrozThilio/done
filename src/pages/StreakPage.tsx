import type { CSSProperties } from 'react'
import { Link } from 'react-router-dom'
import { Check, Flame, Star } from 'lucide-react'
import { BackLink } from '../components/BackLink'
import { Shared } from '../components/Morph'
import { StreakCalendar } from '../components/StreakCalendar'
import { streakLine } from '../components/StreakCard'
import { perfectWeeks, useActiveDays } from '../lib/history'
import { useProgress } from '../lib/progress'
import { useToday } from '../lib/useToday'

/** Wie public.milestone_thresholds('streak') */
const STEPS = [3, 7, 14, 30, 50, 100, 200, 365]

/** Funken über der Flamme: Abstand rechts, Flug in x und y, Start in Sekunden */
const EMBERS = [[44, 16, -34, .06], [62, -8, -44, .14], [78, -24, -30, .1], [54, 6, -40, .34], [88, -14, -36, .28]] as const

/** Hinter der Flamme: die Serie als Kalender, Rekord und der Weg zum nächsten Meilenstein */
export default function StreakPage() {
  const progress = useProgress()
  const days = useActiveDays()
  const { todayKey } = useToday()

  const s = progress.data?.streak
  const current = s?.current ?? 0
  const longest = s?.longest ?? 0
  const perfect = perfectWeeks((days.data ?? []).map((d) => d.day)).size
  const next = STEPS.find((t) => t > Math.max(current, longest))

  return (
    <div className="landing space-y-5 pb-4">
      <header className="pt-2">
        <BackLink />
        <h1 className="large-title mt-2">Deine Serie</h1>
      </header>

      <section className="card relative overflow-hidden px-5 py-6">
        <div aria-hidden className="pointer-events-none absolute -right-12 -top-12 h-52 w-52 rounded-full bg-xp/15" />
        <Shared name="flame">
          <span aria-hidden className={`absolute right-5 top-6 ${current > 0 ? 'text-[var(--xp)]' : 'text-muted'}`}>
            <Flame size={92} strokeWidth={1.6} fill={current > 0 ? 'currentColor' : 'none'} className={current > 0 ? 'flame-land' : undefined} />
          </span>
        </Shared>
        {current > 0 && EMBERS.map(([x, dx, dy, delay]) => (
          <span key={x} aria-hidden className="ember absolute top-12 h-1.5 w-1.5 rounded-full bg-xp"
            style={{ right: x, '--dx': `${dx}px`, '--dy': `${dy}px`, animationDelay: `${delay}s` } as CSSProperties} />
        ))}
        <p className="font-display text-[68px] font-semibold leading-none tracking-tight tabular-nums"><Shared name="streak"><span className="inline-block">{current}</span></Shared></p>
        <p className="mt-1 text-[17px] font-semibold">{current === 1 ? 'Tag' : 'Tage'} in Folge</p>
        <p className="mt-2 pr-24 text-[15px] text-muted">{streakLine(s)}</p>
        {s && !s.active_today && <Link to="/" className="btn-primary mt-4">Zu den Aufgaben von heute</Link>}
      </section>

      {days.isError && !days.data ? <p className="card text-[15px] text-muted">Dein Kalender ist gerade nicht erreichbar.</p>
        : days.data ? <StreakCalendar days={days.data} todayKey={todayKey} />
        : <div className="glass h-96 animate-pulse rounded-[22px]" />}

      <section className="grid grid-cols-3 gap-3">
        <Fact label="Rekord" value={longest} />
        <Fact label="Perfekt" value={perfect} unit={perfect === 1 ? 'Woche' : 'Wochen'} gold={perfect > 0} />
        <Fact label="Aktiv" value={progress.data?.counters.active_days ?? 0} />
      </section>

      <section className="card">
        <h2 className="section-title">Meilensteine</h2>
        {next && <p className="mt-0.5 text-[15px] text-muted">Als Nächstes: {next} Tage in Folge. Noch {next - current}.</p>}
        {next && (
          <div className="mt-3 h-2 overflow-hidden rounded-full bg-fill">
            <div className="animate-grow-x h-full rounded-full bg-xp" style={{ width: `${Math.max(3, (current / next) * 100)}%` }} />
          </div>
        )}
        <ul className="mt-4 grid grid-cols-4 gap-y-3">
          {STEPS.map((t) => {
            const done = longest >= t
            return (
              <li key={t} className="flex flex-col items-center gap-1" aria-label={`${t} Tage${done ? ', erreicht' : ''}`}>
                <span className={`relative grid h-14 w-14 place-items-center rounded-full text-[17px] font-bold tabular-nums ${done ? 'bg-xp text-[#1c1b19]' : t === next ? 'border-2 border-dashed border-xp' : 'bg-fill text-muted'}`}>
                  {t}
                  {done && <span className="absolute -bottom-0.5 -right-0.5 grid h-5 w-5 place-items-center rounded-full bg-[var(--paper)] text-[var(--xp)]"><Check size={13} strokeWidth={3.5} /></span>}
                </span>
                <span className="text-[12px] text-muted">Tage</span>
              </li>
            )
          })}
        </ul>
      </section>
    </div>
  )
}

function Fact({ label, value, unit = value === 1 ? 'Tag' : 'Tage', gold }: { label: string; value: number; unit?: string; gold?: boolean }) {
  return (
    <div className="card px-3.5">
      <p className="flex items-center gap-1 text-[13px] font-medium text-muted">{gold && <Star aria-hidden size={13} fill="currentColor" className="text-[#e0a100]" />}{label}</p>
      <p className="font-display mt-0.5 text-[28px] font-semibold leading-tight tabular-nums">{value.toLocaleString('de-DE')}</p>
      <p className="text-[13px]">{unit}</p>
    </div>
  )
}
