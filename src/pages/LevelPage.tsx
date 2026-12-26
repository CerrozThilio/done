import { BackLink } from '../components/BackLink'
import { LevelCard } from '../components/LevelCard'
import { DayEntries } from '../components/StreakCalendar'
import { levelDates, useActiveDays, useDayEntries } from '../lib/history'
import { nextTitle, titleForLevel } from '../lib/library'
import { useUserId } from '../lib/auth'
import { useRecentCompletions, useTotalXP } from '../lib/queries'
import { addDays, fromDateKey, toDateKey } from '../lib/schedule'
import { useToday } from '../lib/useToday'
import { DIFFICULTY_LABEL, levelFromXP, XP_BY_DIFFICULTY, xpAtLevelStart, type Difficulty } from '../lib/xp'

/** Hinter dem Level: was heute gezählt hat, die Woche und der bisherige Weg */
export default function LevelPage() {
  const total = useTotalXP()
  const days = useActiveDays()
  const { today, todayKey } = useToday()
  const entries = useDayEntries(todayKey)

  const totalXP = total.data ?? 0
  const { level } = levelFromXP(totalXP)
  const xpOn = new Map((days.data ?? []).map((d) => [d.day, d.xp]))
  const recent = useRecentCompletions(today)
  const uid = useUserId()
  // Bis die Tage frisch geladen sind, zählt der Stand von Heute: sonst springt die Zahl kurz nach dem Öffnen
  const xpToday = recent && days.isFetching
    ? recent.filter((c) => c.user_id === uid && c.completed_on === todayKey).reduce((s, c) => s + c.xp, 0)
    : xpOn.get(todayKey) ?? 0
  const week = Array.from({ length: 7 }, (_, i) => {
    const d = addDays(today, i - 6)
    return { key: toDateKey(d), label: d.toLocaleDateString('de-DE', { weekday: 'short' }).slice(0, 2), xp: xpOn.get(toDateKey(d)) ?? 0 }
  })
  const max = Math.max(1, ...week.map((d) => d.xp))
  const title = nextTitle(level)
  const reached = levelDates(days.data ?? []).filter((l) => l.level <= level)

  return (
    <div className="landing space-y-5 pb-4">
      <header className="pt-2">
        <BackLink />
        <h1 className="large-title mt-2">Dein Level</h1>
      </header>

      <LevelCard totalXP={totalXP} xpToday={xpToday} landing />

      <section className="card">
        <h2 className="section-title mb-2">Heute gezählt</h2>
        {entries.data?.length === 0
          ? <p className="text-[15px] text-muted">Noch nichts. Jede erledigte Aufgabe bringt dich weiter.</p>
          : <DayEntries query={entries} />}
      </section>

      <section className="card">
        <div className="flex items-baseline justify-between gap-3">
          <h2 className="section-title">Letzte 7 Tage</h2>
          <p className="text-[14px] font-semibold text-xp">+{week.reduce((s, d) => s + d.xp, 0).toLocaleString('de-DE')} XP</p>
        </div>
        <div className="mt-4 grid grid-cols-7 gap-2">
          {week.map((d) => (
            <div key={d.key} className="text-center" aria-label={`${d.label}: ${d.xp} XP`}>
              <p className="h-4 text-[12px] font-semibold tabular-nums">{d.xp || ''}</p>
              <div className="flex h-24 items-end">
                <div className="animate-grow-y w-full rounded-lg" style={{ height: `${d.xp ? Math.max(8, (d.xp / max) * 100) : 4}%`, background: d.xp ? 'var(--accent)' : 'var(--fill-strong)' }} />
              </div>
              <p className={`mt-1 text-[12px] ${d.key === todayKey ? 'font-bold text-accent' : 'text-muted'}`}>{d.label}</p>
            </div>
          ))}
        </div>
      </section>

      <section className="card">
        <h2 className="section-title mb-3">Dein Weg</h2>
        <ol>
          {title && title.level > level + 1 && <Step level={title.level} name={title.name} note={`ab ${xpAtLevelStart(title.level).toLocaleString('de-DE')} XP`} />}
          <Step level={level + 1} name={titleForLevel(level + 1)} note={`noch ${(xpAtLevelStart(level + 1) - totalXP).toLocaleString('de-DE')} XP`} />
          {reached.slice(0, 5).map((l) => (
            <Step key={l.level} done level={l.level} name={titleForLevel(l.level)}
              note={fromDateKey(l.day).toLocaleDateString('de-DE', { day: 'numeric', month: 'short', year: 'numeric' })} />
          ))}
          {reached.length <= 5 && days.data?.[0] && <Step done level={1} name={titleForLevel(1)}
            note={fromDateKey(days.data[0].day).toLocaleDateString('de-DE', { day: 'numeric', month: 'short', year: 'numeric' })} />}
        </ol>
      </section>

      <section className="card">
        <h2 className="section-title">So sammelst du XP</h2>
        <div className="mt-3 grid grid-cols-3 gap-2 text-center">
          {(Object.keys(XP_BY_DIFFICULTY) as Difficulty[]).map((d) => (
            <div key={d} className="rounded-2xl bg-fill py-3">
              <p className="text-[17px] font-bold text-xp">+{XP_BY_DIFFICULTY[d]}</p>
              <p className="text-[13px] text-muted">{DIFFICULTY_LABEL[d]}</p>
            </div>
          ))}
        </div>
        <p className="mt-3 text-[13px] text-muted">Geführte Routinen bringen 5 XP je Schritt und 10 XP extra, wenn du alle schaffst.</p>
      </section>
    </div>
  )
}

function Step({ level, name, note, done }: { level: number; name: string; note: string; done?: boolean }) {
  return (
    <li className="relative flex items-center gap-3 pb-3 last:pb-0 [&:not(:last-child)]:before:absolute [&:not(:last-child)]:before:bottom-0 [&:not(:last-child)]:before:left-[19px] [&:not(:last-child)]:before:top-10 [&:not(:last-child)]:before:w-0.5 [&:not(:last-child)]:before:bg-hairline">
      <span className={`grid h-10 w-10 shrink-0 place-items-center rounded-full text-[15px] font-bold tabular-nums ${done ? 'bg-accent text-white' : 'border-2 border-dashed border-accent/50 text-muted'}`}>{level}</span>
      <span className={`min-w-0 flex-1 text-[15px] ${done ? 'font-semibold' : 'text-muted'}`}>{name}</span>
      <span className="shrink-0 text-[13px] text-muted">{note}</span>
    </li>
  )
}
