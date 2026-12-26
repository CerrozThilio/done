import { useMemo, useRef, useState } from 'react'
import { ChevronLeft, ChevronRight, Moon, Star } from 'lucide-react'
import { isPerfectWeek, monthWeeks, perfectWeeks, shiftMonth, streakChains, useDayEntries, weekRuns, type ActiveDay } from '../lib/history'
import { GoldStar, StreakBand } from './StreakBand'
import { fromDateKey, WEEKDAY_SHORT } from '../lib/schedule'

const longDate = (key: string) => fromDateKey(key).toLocaleDateString('de-DE', { weekday: 'long', day: 'numeric', month: 'long' })

/** Monatskalender der Serie: die Serie als durchgehendes Band, perfekte Wochen in Gold */
export function StreakCalendar({ days, todayKey }: { days: ActiveDay[]; todayKey: string }) {
  const thisMonth = todayKey.slice(0, 7)
  const firstMonth = days[0]?.day.slice(0, 7) ?? thisMonth
  const [month, setMonth] = useState(thisMonth)
  const [picked, setPicked] = useState<string | null>(null)
  const touch = useRef<{ x: number; y: number } | null>(null)
  const byDay = useMemo(() => new Map(days.map((d) => [d.day, d])), [days])
  const { chain, rest } = useMemo(() => streakChains(days.map((d) => d.day), todayKey), [days, todayKey])
  const perfect = useMemo(() => perfectWeeks(days.map((d) => d.day)), [days])

  const go = (n: number) => {
    const next = shiftMonth(month, n)
    if (next < firstMonth || next > thisMonth) return
    setMonth(next); setPicked(null)
  }
  const inMonth = days.filter((d) => d.day.startsWith(month)).length
  const label = fromDateKey(`${month}-01`).toLocaleDateString('de-DE', { month: 'long', year: 'numeric' })

  return (
    <section
      className="card touch-pan-y"
      onTouchStart={(e) => { touch.current = { x: e.touches[0].clientX, y: e.touches[0].clientY } }}
      onTouchEnd={(e) => {
        const from = touch.current; touch.current = null
        if (!from) return
        const dx = e.changedTouches[0].clientX - from.x, dy = e.changedTouches[0].clientY - from.y
        if (Math.abs(dx) > 50 && Math.abs(dx) > 1.5 * Math.abs(dy)) go(dx < 0 ? 1 : -1)
      }}
    >
      <div className="flex items-center justify-between gap-2">
        <button className="btn-icon disabled:opacity-30" aria-label="Voriger Monat" disabled={month <= firstMonth} onClick={() => go(-1)}><ChevronLeft size={18} /></button>
        <div className="text-center" aria-live="polite">
          <h2 className="text-[17px] font-semibold">{label}</h2>
          <p className="text-[13px] text-muted">{inMonth} {inMonth === 1 ? 'aktiver Tag' : 'aktive Tage'}</p>
        </div>
        <button className="btn-icon disabled:opacity-30" aria-label="Nächster Monat" disabled={month >= thisMonth} onClick={() => go(1)}><ChevronRight size={18} /></button>
      </div>

      <div className="mt-4 grid grid-cols-7 text-center text-[12px] font-semibold text-muted" aria-hidden>
        {WEEKDAY_SHORT.map((d) => <span key={d}>{d}</span>)}
      </div>
      <div key={month} className="animate-fade mt-1.5 space-y-1.5">
        {monthWeeks(month).map((week, w) => {
          const gold = isPerfectWeek(week, perfect)
          return (
            <div key={w} className="relative grid grid-cols-7">
              {weekRuns(week, chain).map((r) => <StreakBand key={r.from} from={r.from} to={r.to} gold={gold} delay={w * 0.06} />)}
              {week.map((key, i) => {
                if (!key) return <span key={i} />
                const active = byDay.has(key), resting = rest.has(key), isToday = key === todayKey
                return (
                  <button
                    key={key}
                    disabled={!active}
                    aria-pressed={active ? picked === key : undefined}
                    aria-label={`${longDate(key)}${active ? `, ${byDay.get(key)!.count} erledigt` : resting ? ', Ruhetag' : ''}${isToday ? ', heute' : ''}${gold ? ', perfekte Woche' : ''}`}
                    onClick={() => setPicked(picked === key ? null : key)}
                    style={{ gridColumn: i + 1, gridRow: 1 }}
                    className={`relative grid h-10 place-items-center text-[15px] tabular-nums ${
                      active ? 'font-bold text-[#1c1b19] active:opacity-60' : resting ? 'text-[#1c1b19]/60' : isToday ? 'font-semibold' : key > todayKey ? 'text-muted/50' : 'text-muted'
                    }`}
                  >
                    {picked === key ? <span aria-hidden className="absolute h-8 w-8 rounded-full bg-white/75" />
                      : isToday && <span aria-hidden className={`absolute h-8 w-8 rounded-full border-2 ${active ? 'border-[#1c1b19]/70' : 'border-dashed border-xp'}`} />}
                    <span className="relative">{resting ? <Moon size={16} fill="currentColor" /> : Number(key.slice(8))}</span>
                  </button>
                )
              })}
              {gold && week[6] && <GoldStar />}
            </div>
          )
        })}
      </div>

      {picked ? <DayDetail day={picked} />
        : inMonth > 0 && <p className="mt-3 text-center text-[13px] text-muted">Tipp auf einen Tag und sieh, was du geschafft hast.</p>}
      {perfect.size > 0 && (
        <p className="mt-3 flex items-start gap-2 border-t border-hairline pt-3 text-[13px] text-muted">
          <Star size={14} fill="currentColor" className="mt-0.5 shrink-0 text-[#e0a100]" />Perfekte Woche: von Montag bis Sonntag jeden Tag etwas geschafft.
        </p>
      )}
      {rest.size > 0 && (
        <p className={`mt-2 flex items-start gap-2 text-[13px] text-muted ${perfect.size ? '' : 'border-t border-hairline pt-3'}`}>
          <Moon size={14} fill="currentColor" className="mt-0.5 shrink-0 text-[var(--xp)]" />Ruhetag: Ein freier Tag innerhalb von 7 Tagen gehört dazu, deine Serie läuft weiter.
        </p>
      )}
    </section>
  )
}

function DayDetail({ day }: { day: string }) {
  const entries = useDayEntries(day)
  return (
    <div className="animate-fade mt-4 rounded-2xl bg-fill p-3.5">
      <p className="mb-1.5 text-[15px] font-semibold">{longDate(day)}</p>
      <DayEntries query={entries} />
    </div>
  )
}

export function DayEntries({ query }: { query: ReturnType<typeof useDayEntries> }) {
  if (query.isError) return <p className="text-[14px] text-muted">Gerade nicht erreichbar.</p>
  if (!query.data) return <p className="text-[14px] text-muted">Lädt …</p>
  return (
    <ul className="space-y-1">
      {query.data.map((e) => (
        <li key={e.id} className="flex items-baseline justify-between gap-3 text-[15px]">
          <span className="min-w-0 [overflow-wrap:anywhere]">{e.title}</span>
          <span className="shrink-0 text-[13px] font-semibold tabular-nums text-xp">+{e.xp} XP</span>
        </li>
      ))}
    </ul>
  )
}
