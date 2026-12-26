import { useMemo, useState, type ReactNode } from 'react'
import { CalendarDays, Clock, Lightbulb, Sprout, TrendingUp, Trophy } from 'lucide-react'
import {
  changePercent, daypartTotals, KIND_STYLE, milestoneCopy, nextLabel,
  standoutWeekday, standoutWindow, statsBasis, useProgress, useStats, weekdayRows, WEEKDAY_LONG, type Period, type Stats, type StatsBasis,
} from '../lib/progress'
import { useAuth } from '../lib/auth'
import { toDateKey, WEEKDAY_SHORT } from '../lib/schedule'
import { DIFFICULTY_LABEL } from '../lib/xp'

const PERIODS: { value: Period; label: string }[] = [
  { value: 7, label: '7 Tage' },
  { value: 30, label: '30 Tage' },
  { value: 90, label: '90 Tage' },
  { value: 365, label: 'Jahr' },
]

const fmt = (n: number) => n.toLocaleString('de-DE')
const fmtDate = (d: string) => new Date(d + 'T12:00:00').toLocaleDateString('de-DE', { day: 'numeric', month: 'short' })
const hourLabel = (h: number) => `${h} Uhr`

/** Reiter „Statistik“ in Fortschritt: Zahlen, Muster und Rekorde */
export function StatsView() {
  const [period, setPeriod] = useState<Period>(30)
  const stats = useStats(period)
  const progress = useProgress()
  const s = stats.data
  const joined = toDateKey(new Date(useAuth().session!.user.created_at))
  const basis = s && statsBasis(s, joined)

  return (
    <div className="space-y-5">

      <div className="segmented grid-cols-4" role="tablist" aria-label="Zeitraum">
        {PERIODS.map((p) => (
          <button key={p.value} role="tab" aria-selected={period === p.value} onClick={() => setPeriod(p.value)} className={`segment ${period === p.value ? 'segment-on' : ''}`}>
            {p.label}
          </button>
        ))}
      </div>

      {!s || !basis ? (
        <div className="space-y-4">{[0, 1, 2].map((i) => <div key={i} className="glass h-36 animate-pulse rounded-[22px]" />)}</div>
      ) : (
        <div className={`space-y-5 transition-opacity ${stats.isFetching ? 'opacity-70' : ''}`}>
          <SummaryTiles s={s} basis={basis} streak={progress.data?.streak} />
          <SectionTitle>Muster</SectionTitle>
          {s.totals.tasks === 0 ? (
            <div className="card py-7 text-center">
              <p className="text-[17px] font-semibold">In diesem Zeitraum noch nichts erledigt</p>
              <p className="mx-auto mt-1 max-w-64 text-[15px] text-muted">Sobald du Aufgaben abhakst, siehst du hier deine Muster.</p>
            </div>
          ) : (
            <>
              <Insights s={s} basis={basis} />
              {basis.weekdays && <Weekdays s={s} basis={basis} />}
              {basis.hours ? <Hours s={s} /> : <NotYet s={s} fresh={basis.days < s.range.days || s.range.days < 30} />}
              <Areas s={s} basis={basis} />
              <TaskTypes s={s} />
            </>
          )}
          <SectionTitle>Verlauf und Rekorde</SectionTitle>
          <Heatmap s={s} />
          <Weekly s={s} basis={basis} />
          <Records s={s} />
        </div>
      )}
    </div>
  )
}

function SectionTitle({ children }: { children: ReactNode }) {
  return <h2 className="section-title px-1 pt-2">{children}</h2>
}

// ---------- Bausteine ----------

function Card({ title, icon, children, id, aside }: { title: string; icon?: ReactNode; children: ReactNode; id?: string; aside?: ReactNode }) {
  return (
    <section className="card scroll-mt-4" id={id}>
      <div className="mb-3 flex items-center justify-between gap-2">
        <h2 className="flex items-center gap-2 text-[17px] font-semibold">{icon}{title}</h2>
        {aside}
      </div>
      {children}
    </section>
  )
}

function Delta({ now, before }: { now: number; before: number }) {
  const pct = changePercent(now, before)
  // Nur Zuwachs hervorheben: Schwankungen nach unten sind normal und kein Grund für rote Pfeile
  if (pct === null || pct < 5) return null
  return (
    <span className="inline-flex items-center gap-0.5 text-[12px] font-semibold text-positive">
      <TrendingUp size={12} />+{pct} %
    </span>
  )
}

/** Statt voreiliger Muster: sagen, worauf sie warten */
function NotYet({ s, fresh }: { s: Stats; fresh: boolean }) {
  const { tasks, active_days: days } = s.totals
  return (
    <Card title="Muster brauchen etwas Zeit" icon={<Clock size={18} className="text-accent" />}>
      <p className="text-[15px] leading-snug text-muted">
        {fresh ? 'Nach etwa zwei Wochen siehst du hier, an welchen Tagen und zu welchen Uhrzeiten dir am meisten gelingt.' : 'In diesem Zeitraum ist noch zu wenig zusammengekommen, um Tage und Uhrzeiten zu vergleichen.'}
      </p>
      <p className="mt-2 text-[14px] font-semibold">Bisher {fmt(tasks)} {tasks === 1 ? 'Aufgabe' : 'Aufgaben'} an {days} {days === 1 ? 'Tag' : 'Tagen'}</p>
    </Card>
  )
}

function SummaryTiles({ s, basis, streak }: { s: Stats; basis: StatsBasis; streak?: { current: number; longest: number } }) {
  const tiles = [
    { label: 'Erledigt', value: fmt(s.totals.tasks), extra: basis.compare && <Delta now={s.totals.tasks} before={s.totals.prev_tasks} /> },
    { label: 'XP gesammelt', value: fmt(s.totals.xp), extra: basis.compare && <Delta now={s.totals.xp} before={s.totals.prev_xp} />, color: 'var(--xp-text)' },
    { label: 'Aktive Tage', value: `${s.totals.active_days}`, extra: <span className="text-[12px] text-muted">von {basis.days}</span> },
    { label: 'Serie', value: `${streak?.current ?? 0}`, extra: <span className="text-[12px] text-muted">Rekord {streak?.longest ?? 0}</span>, color: 'var(--xp-text)' },
  ]
  return (
    <div className="grid grid-cols-2 gap-3">
      {tiles.map((t, i) => (
        <div key={t.label} className="card animate-rise" style={{ animationDelay: `${i * 0.05}s` }}>
          <p className="text-[13px] font-medium text-muted">{t.label}</p>
          <p className="mt-1 text-[28px] font-bold leading-none tracking-[-0.02em] tabular-nums" style={t.color ? { color: t.color } : undefined}>{t.value}</p>
          <div className="mt-1.5 h-4">{t.extra}</div>
        </div>
      ))}
    </div>
  )
}

function Insights({ s, basis }: { s: Stats; basis: StatsBasis }) {
  const lines: string[] = []
  const day = basis.weekdays && standoutWeekday(weekdayRows(s, basis.from))
  if (day) lines.push(`${WEEKDAY_LONG[day.dow - 1]} ist dein stärkster Tag: im Schnitt ${day.avg.toLocaleString('de-DE', { maximumFractionDigits: 1 })} Aufgaben.`)
  const win = basis.hours && standoutWindow(s.by_hour)
  if (win) lines.push(`Am meisten schaffst du zwischen ${win.from} und ${win.to} Uhr.`)
  const areas = s.by_category.filter((c) => c.xp > 0)
  if (basis.areas && areas.length > 1 && areas[0].xp > areas[1].xp) lines.push(`${areas[0].name} ist gerade dein stärkster Lebensbereich.`)
  const rising = basis.compare && areas
    .map((c) => ({ ...c, pct: changePercent(c.xp, c.prev_xp) }))
    .filter((c) => c.pct !== null && c.pct >= 25 && c.xp >= 50 && c.prev_xp >= 50)
    .sort((a, b) => (b.pct ?? 0) - (a.pct ?? 0))[0]
  if (rising && rising.category_id !== areas[0]?.category_id) lines.push(`Im Aufwind: ${rising.name} mit ${rising.pct} % mehr XP als im Zeitraum davor.`)
  if (!lines.length) return null
  return (
    <Card title="Auf einen Blick" icon={<Lightbulb size={18} className="text-[var(--xp)]" />}>
      <ul className="space-y-2.5">
        {lines.map((l) => (
          <li key={l} className="flex gap-2.5 text-[15px] leading-snug">
            <span className="mt-[7px] h-1.5 w-1.5 shrink-0 rounded-full bg-accent" />{l}
          </li>
        ))}
      </ul>
    </Card>
  )
}

function Weekdays({ s, basis }: { s: Stats; basis: StatsBasis }) {
  const counted = weekdayRows(s, basis.from)
  const rows = counted.map((d) => ({ ...d, avg: d.days ? d.tasks / d.days : 0 }))
  const max = Math.max(...rows.map((r) => r.avg), 0.001)
  const best = standoutWeekday(counted)
  return (
    <Card title="Deine Wochentage" icon={<CalendarDays size={18} className="text-accent" />} aside={<span className="text-[12px] text-muted">Ø Aufgaben pro Tag</span>}>
      <div className="flex h-36 items-end gap-2">
        {rows.map((r, i) => {
          const isBest = best?.dow === r.dow
          return (
            <div key={r.dow} className="flex h-full flex-1 flex-col items-center justify-end gap-1">
              <span className={`text-[11px] font-semibold tabular-nums ${isBest ? 'text-accent' : 'text-muted'}`}>
                {r.avg ? r.avg.toLocaleString('de-DE', { maximumFractionDigits: 1 }) : ''}
              </span>
              <div
                className="animate-grow-y w-full max-w-9 rounded-[8px]"
                style={{ height: `${Math.max(4, (r.avg / max) * 100)}%`, background: isBest ? 'var(--accent)' : 'var(--fill-strong)', animationDelay: `${i * 0.04}s` }}
              />
              <span className={`text-[12px] font-semibold ${isBest ? 'text-fg' : 'text-muted'}`}>{WEEKDAY_SHORT[i]}</span>
            </div>
          )
        })}
      </div>
    </Card>
  )
}

function Hours({ s }: { s: Stats }) {
  const max = Math.max(...s.by_hour.map((h) => h.tasks), 1)
  const win = standoutWindow(s.by_hour)
  const inWin = (h: number) => win && (h === win.from || h === (win.from + 1) % 24)
  const parts = daypartTotals(s.by_hour)
  const total = parts.reduce((a, p) => a + p.tasks, 0)
  const top = parts.reduce((a, b) => (b.tasks > a.tasks ? b : a), parts[0])
  return (
    <Card title="Deine Uhrzeiten" icon={<Clock size={18} className="text-accent" />} aside={win ? <span className="text-[12px] font-semibold text-accent">{hourLabel(win.from)} – {hourLabel(win.to)}</span> : null}>
      <div className="flex h-24 items-end gap-[3px]">
        {s.by_hour.map((h) => (
          <div
            key={h.hour}
            title={`${h.hour}:00 · ${h.tasks} Aufgaben`}
            className="animate-grow-y flex-1 rounded-[3px]"
            style={{ height: `${Math.max(3, (h.tasks / max) * 100)}%`, background: inWin(h.hour) ? 'var(--accent)' : h.tasks ? 'var(--fill-strong)' : 'var(--fill)' }}
          />
        ))}
      </div>
      <div className="mt-1.5 flex justify-between text-[11px] text-muted"><span>0</span><span>6</span><span>12</span><span>18</span><span>24</span></div>
      {total > 0 && (
        <div className="mt-4 grid grid-cols-5 gap-1.5">
          {parts.map((p) => (
            <div key={p.key} className={`rounded-xl px-1 py-2 text-center ${p.key === top.key ? 'bg-accent text-white' : 'bg-fill'}`}>
              <p className="text-[15px] font-bold tabular-nums">{Math.round((p.tasks / total) * 100)}%</p>
              <p className={`text-[10px] font-semibold ${p.key === top.key ? 'text-white/85' : 'text-muted'}`}>{p.label}</p>
            </div>
          ))}
        </div>
      )}
      {total < s.totals.tasks && (
        <p className="mt-3 text-[12px] text-muted">Nachgetragene Aufgaben zählen hier nicht mit, weil ihre Uhrzeit nicht stimmt.</p>
      )}
    </Card>
  )
}

function Areas({ s, basis }: { s: Stats; basis: StatsBasis }) {
  const active = s.by_category.filter((c) => c.xp > 0)
  const quiet = s.by_category.filter((c) => c.xp === 0)
  const max = Math.max(...active.map((c) => c.xp), 1)
  const total = active.reduce((a, c) => a + c.xp, 0)
  return (
    <Card title="Deine Lebensbereiche" icon={<Sprout size={18} style={{ color: KIND_STYLE.area.color }} />}>
      {active.length === 0 ? (
        <p className="text-[15px] text-muted">Gruppenaufgaben ohne Bereich zählen hier nicht. Ordne der Gruppe im Gruppen-Tab einen Bereich zu.</p>
      ) : (
        <ul className="space-y-3">
          {active.map((c, i) => {
            const pct = basis.compare && c.prev_xp >= 50 ? changePercent(c.xp, c.prev_xp) : null
            return (
              <li key={c.category_id}>
                <div className="flex items-baseline justify-between gap-2 text-[15px]">
                  <span className="flex min-w-0 items-center gap-2">
                    <span className="h-2.5 w-2.5 shrink-0 rounded-full" style={{ background: c.color }} />
                    <span className="truncate font-medium">{c.name}</span>
                    {pct !== null && pct >= 15 && <TrendingUp size={14} className="shrink-0 text-positive" aria-label="steigend" />}
                  </span>
                  <span className="shrink-0 text-[13px] tabular-nums text-muted">
                    <span className="font-semibold text-fg">{fmt(c.xp)} XP</span> · {Math.round((c.xp / total) * 100)} %
                  </span>
                </div>
                <div className="mt-1.5 h-2 overflow-hidden rounded-full bg-fill">
                  <div className="animate-grow-x h-full rounded-full" style={{ width: `${(c.xp / max) * 100}%`, background: c.color, animationDelay: `${i * 0.05}s` }} />
                </div>
              </li>
            )
          })}
        </ul>
      )}
      {basis.areas && quiet.length > 0 && active.length > 0 && (
        <p className="mt-4 text-[13px] text-muted">Diesmal ruhiger: {quiet.slice(0, 4).map((c) => c.name).join(', ')}{quiet.length > 4 ? ' …' : ''}</p>
      )}
    </Card>
  )
}

function Split({ label, parts }: { label: string; parts: { label: string; value: number; color: string }[] }) {
  const total = parts.reduce((a, p) => a + p.value, 0)
  if (!total) return null
  return (
    <div>
      <p className="mb-1.5 text-[13px] font-medium text-muted">{label}</p>
      <div className="flex h-3 gap-[2px] overflow-hidden rounded-full">
        {parts.filter((p) => p.value > 0).map((p) => (
          <div key={p.label} className="animate-grow-x h-full first:rounded-l-full last:rounded-r-full" style={{ flex: p.value, background: p.color }} />
        ))}
      </div>
      <div className="mt-1.5 flex flex-wrap gap-x-3 gap-y-1 text-[12px]">
        {parts.map((p) => (
          <span key={p.label} className="inline-flex items-center gap-1.5 text-muted">
            <span className="h-2 w-2 rounded-full" style={{ background: p.color }} />
            {p.label} <span className="font-semibold tabular-nums text-fg">{p.value}</span>
          </span>
        ))}
      </div>
    </div>
  )
}

function TaskTypes({ s }: { s: Stats }) {
  const diff = Object.fromEntries(s.by_difficulty.map((d) => [d.difficulty, d.tasks]))
  return (
    <Card title="Aufgabentypen">
      <div className="space-y-4">
        <Split label="Aufwand" parts={[
          { label: DIFFICULTY_LABEL.easy, value: diff.easy ?? 0, color: '#34c759' },
          { label: DIFFICULTY_LABEL.medium, value: diff.medium ?? 0, color: '#ff9500' },
          { label: DIFFICULTY_LABEL.hard, value: diff.hard ?? 0, color: '#5856d6' },
        ]} />
        <Split label="Art" parts={[
          { label: 'Routinen', value: s.by_kind.routine, color: 'var(--accent)' },
          { label: 'Einmalig', value: s.by_kind.once, color: '#30b0c7' },
        ]} />
        <Split label="Für wen" parts={[
          { label: 'Für mich', value: s.by_kind.personal, color: '#af52de' },
          { label: 'In Gruppen', value: s.by_kind.group, color: '#ff2d55' },
        ]} />
      </div>
      {s.top_tasks.length > 0 && (
        <div className="mt-5">
          <p className="mb-1 text-[13px] font-medium text-muted">Am häufigsten erledigt</p>
          <ol className="divide-y divide-hairline">
            {s.top_tasks.map((t, i) => (
              <li key={t.title + i} className="flex items-center gap-3 py-2 text-[15px]">
                <span className="w-4 text-[13px] font-semibold tabular-nums text-muted">{i + 1}</span>
                <span className="min-w-0 flex-1 truncate">{t.title}</span>
                <span className="text-[13px] font-semibold tabular-nums">{t.tasks}×</span>
              </li>
            ))}
          </ol>
        </div>
      )}
    </Card>
  )
}

function Heatmap({ s }: { s: Stats }) {
  const WEEKS = 18
  const byDate = useMemo(() => new Map(s.daily.map((d) => [d.date, d.tasks])), [s.daily])
  const today = new Date()
  const monday = new Date(today); monday.setDate(today.getDate() - ((today.getDay() + 6) % 7) - (WEEKS - 1) * 7)
  const level = (n: number) => (n === 0 ? 0 : n === 1 ? 1 : n <= 3 ? 2 : n <= 5 ? 3 : 4)
  const shade = ['var(--fill)', 'color-mix(in srgb, var(--accent) 28%, transparent)', 'color-mix(in srgb, var(--accent) 50%, transparent)', 'color-mix(in srgb, var(--accent) 75%, transparent)', 'var(--accent)']
  const weeks = Array.from({ length: WEEKS }, (_, w) => Array.from({ length: 7 }, (_, d) => {
    const day = new Date(monday); day.setDate(monday.getDate() + w * 7 + d)
    const key = toDateKey(day)
    return { key, n: byDate.get(key) ?? 0, future: day > today }
  }))
  const activeDays = s.daily.filter((d) => d.tasks > 0).length
  return (
    <Card title="Aktivität" aside={<span className="text-[12px] text-muted">{activeDays} {activeDays === 1 ? 'aktiver Tag' : 'aktive Tage'} in 18 Wochen</span>}>
      <div className="flex justify-between gap-[3px]" role="img" aria-label="Aktivität der letzten 18 Wochen">
        {weeks.map((col, i) => (
          <div key={i} className="flex flex-1 flex-col gap-[3px]">
            {col.map((c) => (
              <div key={c.key} title={`${fmtDate(c.key)}: ${c.n} Aufgaben`} className="aspect-square w-full rounded-[3px]" style={{ background: c.future ? 'transparent' : shade[level(c.n)] }} />
            ))}
          </div>
        ))}
      </div>
      <div className="mt-2 flex items-center justify-end gap-1 text-[11px] text-muted">
        weniger {shade.map((c, i) => <span key={i} className="h-2.5 w-2.5 rounded-[2px]" style={{ background: c }} />)} mehr
      </div>
    </Card>
  )
}

function Weekly({ s, basis }: { s: Stats; basis: StatsBasis }) {
  const max = Math.max(...s.weekly.map((w) => w.xp), 1)
  const last = s.weekly.at(-1)
  const prev = s.weekly.at(-2)
  return (
    <Card title="Verlauf" aside={<span className="text-[12px] text-muted">XP pro Woche</span>}>
      <div className="flex h-28 items-end gap-1.5">
        {s.weekly.map((w, i) => (
          <div key={w.week} className="flex h-full flex-1 flex-col justify-end" title={`Woche ab ${fmtDate(w.week)}: ${w.xp} XP`}>
            <div className="animate-grow-y w-full rounded-[5px]" style={{ height: `${Math.max(3, (w.xp / max) * 100)}%`, background: i === s.weekly.length - 1 ? 'var(--xp)' : 'var(--fill-strong)', animationDelay: `${i * 0.03}s` }} />
          </div>
        ))}
      </div>
      <div className="mt-1.5 flex justify-between text-[11px] text-muted"><span>{fmtDate(s.weekly[0].week)}</span><span>diese Woche</span></div>
      {basis.compareWeek && last && prev && last.xp > prev.xp && prev.xp > 0 && (
        <p className="mt-3 text-[13px]"><span className="font-semibold text-positive">+{fmt(last.xp - prev.xp)} XP</span> <span className="text-muted">mehr als letzte Woche.</span></p>
      )}
    </Card>
  )
}

function Records({ s }: { s: Stats }) {
  const r = s.records
  const items = [
    { label: 'Längste Serie', value: `${r.longest_streak} ${r.longest_streak === 1 ? 'Tag' : 'Tage'}`, sub: '' },
    r.best_day && { label: 'Bester Tag', value: `${fmt(r.best_day.xp)} XP`, sub: fmtDate(r.best_day.date) },
    r.most_tasks_day && { label: 'Meiste Aufgaben', value: `${r.most_tasks_day.tasks} an einem Tag`, sub: fmtDate(r.most_tasks_day.date) },
    r.best_week && { label: 'Beste Woche', value: `${fmt(r.best_week.xp)} XP`, sub: `ab ${fmtDate(r.best_week.week)}` },
  ].filter(Boolean) as { label: string; value: string; sub: string }[]
  if (!r.best_day) return null
  return (
    <Card title="Persönliche Rekorde" icon={<Trophy size={18} className="text-[var(--xp)]" />}>
      <div className="grid grid-cols-2 gap-2.5">
        {items.map((it) => (
          <div key={it.label} className="rounded-2xl bg-fill p-3">
            <p className="text-[12px] font-medium text-muted">{it.label}</p>
            <p className="mt-0.5 text-[16px] font-bold tracking-tight">{it.value}</p>
            {it.sub && <p className="text-[12px] text-muted">{it.sub}</p>}
          </div>
        ))}
      </div>
    </Card>
  )
}

export function Milestones() {
  const progress = useProgress()
  const [all, setAll] = useState(false)
  const p = progress.data
  if (!p) return null
  const earned = p.milestones
  const shown = all ? earned : earned.slice(0, 6)
  return (
    <Card id="meilensteine" title="Meilensteine" aside={<span className="text-[13px] font-semibold text-muted">{earned.length} erreicht</span>}>
      {(p.next ?? []).length > 0 && (
        <ul className="space-y-3">
          {(p.next ?? []).map((n) => {
            const st = KIND_STYLE[n.kind]
            const Icon = st.icon
            const ratio = Math.min(1, n.current / n.threshold)
            return (
              <li key={n.kind} className="flex items-center gap-3">
                <span className="grid h-8 w-8 shrink-0 place-items-center rounded-full text-white" style={{ background: st.color }}><Icon size={16} strokeWidth={2.3} /></span>
                <div className="min-w-0 flex-1">
                  <div className="flex items-baseline justify-between gap-2 text-[14px]">
                    <span className="truncate font-medium">{nextLabel(n)}</span>
                    <span className="shrink-0 text-[12px] tabular-nums text-muted">{fmt(n.current)} / {fmt(n.threshold)}</span>
                  </div>
                  <div className="mt-1 h-1.5 overflow-hidden rounded-full bg-fill">
                    <div className="animate-grow-x h-full rounded-full" style={{ width: `${Math.max(3, ratio * 100)}%`, background: st.color }} />
                  </div>
                </div>
              </li>
            )
          })}
        </ul>
      )}
      {earned.length > 0 && (
        <>
          <div className="mt-5 grid grid-cols-3 gap-2.5">
            {shown.map((m) => {
              const st = KIND_STYLE[m.kind]
              const Icon = st.icon
              const color = m.kind === 'area' ? m.category_color ?? st.color : st.color
              return (
                <div key={m.code} className="flex flex-col items-center rounded-2xl bg-fill px-2 py-3 text-center">
                  <span className="grid h-11 w-11 place-items-center rounded-full text-white" style={{ background: color, boxShadow: `0 4px 14px ${color}44` }}><Icon size={22} strokeWidth={2.2} /></span>
                  <p className="mt-2 line-clamp-2 text-[12px] font-semibold leading-tight">{milestoneCopy(m).title}</p>
                  <p className="mt-0.5 text-[11px] text-muted">{new Date(m.achieved_at).toLocaleDateString('de-DE', { day: 'numeric', month: 'short' })}</p>
                </div>
              )
            })}
          </div>
          {earned.length > 6 && (
            <button className="btn-ghost mt-4 w-full" onClick={() => setAll((v) => !v)}>{all ? 'Weniger anzeigen' : `Alle ${earned.length} anzeigen`}</button>
          )}
        </>
      )}
      {earned.length === 0 && <p className="mt-4 text-[14px] text-muted">Dein erster Meilenstein wartet: eine Aufgabe abhaken.</p>}
    </Card>
  )
}
