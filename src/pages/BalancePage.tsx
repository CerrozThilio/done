import { useEffect, useMemo, useState } from 'react'
import { Link } from 'react-router-dom'
import { ChevronRight } from 'lucide-react'
import { BackLink } from '../components/BackLink'
import { useAuth } from '../lib/auth'
import { quietestArea, radarPoints, type RadarPoint } from '../lib/plan'
import { useCategories, useCompletionsSince } from '../lib/queries'
import { addDays, toDateKey } from '../lib/schedule'
import { useToday } from '../lib/useToday'

const SPANS = [7, 30, 90] as const

/** Hinter dem kleinen Rad: wohin die letzten Wochen geflossen sind, Bereich für Bereich */
export default function BalancePage() {
  const uid = useAuth().session!.user.id
  const { today } = useToday()
  const from = useMemo(() => toDateKey(addDays(today, -89)), [today])
  const [span, setSpan] = useState<(typeof SPANS)[number]>(30)
  const categories = useCategories()
  const completions = useCompletionsSince(from)
  useEffect(() => { window.scrollTo({ top: 0 }) }, [])

  const cats = (categories.data ?? []).filter((c) => c.show_in_radar)
  const points = radarPoints(cats, completions.data ?? [], uid, span, today)
  const colorOf = new Map(cats.map((c) => [c.id, c.color]))
  const spanFrom = toDateKey(addDays(today, -(span - 1)))
  const count = (id: string) => (completions.data ?? []).filter((c) => c.user_id === uid && c.category_id === id && c.completed_on >= spanFrom).length
  const total = points.reduce((s, p) => s + p.xp, 0)
  const max = Math.max(1, ...points.map((p) => p.xp))
  const quiet = quietestArea(points)
  const loading = !categories.data || !completions.data

  return (
    <div className="space-y-5 pb-4">
      <header className="pt-2">
        <BackLink />
        <h1 className="large-title mt-2">Dein Rad</h1>
        <p className="mt-1.5 text-[15px] text-muted">Wo du zuletzt aktiv warst.</p>
      </header>

      <div className="segmented grid-cols-3" role="tablist" aria-label="Zeitraum">
        {SPANS.map((d) => <button key={d} role="tab" aria-selected={span === d} onClick={() => setSpan(d)} className={`segment py-2 ${span === d ? 'segment-on' : ''}`}>{d} Tage</button>)}
      </div>

      {loading ? <div className="glass h-96 animate-pulse rounded-[22px]" /> : (
        <>
          <section className="card">
            {points.length < 3 ? (
              <p className="py-8 text-center text-[15px] text-muted">Wähle mindestens drei Bereiche fürs Rad aus. <Link to="/fortschritt?bereiche=1" className="font-semibold text-accent">Bereiche anpassen</Link></p>
            ) : <Radar points={points} colorOf={colorOf} />}
            {total === 0 && points.length >= 3 && <p className="text-center text-[15px] text-muted">In diesem Zeitraum ist das Rad noch leer. Es füllt sich mit jeder Aufgabe, die einem Bereich zugeordnet ist.</p>}
          </section>

          <section className="card py-2">
            <ul className="divide-y divide-hairline">
              {[...points].sort((a, b) => b.xp - a.xp).map((p) => {
                const n = count(p.id)
                return (
                  <li key={p.id}>
                    <Link to={`/fortschritt/bereich/${p.id}`} className="flex items-center gap-3 py-3 transition active:opacity-70">
                      <div className="min-w-0 flex-1">
                        <div className="flex items-baseline justify-between gap-3">
                          <span className="truncate text-[15px] font-semibold">{p.name}</span>
                          <span className="shrink-0 text-[13px] tabular-nums text-muted">{n ? `${n} erledigt · ${p.xp} XP` : 'noch ruhig'}</span>
                        </div>
                        <div className="mt-2 h-2 overflow-hidden rounded-full bg-fill">
                          {p.xp > 0 && <div className="animate-grow-x h-full rounded-full" style={{ width: `${Math.max(3, (p.xp / max) * 100)}%`, background: colorOf.get(p.id) }} />}
                        </div>
                      </div>
                      <ChevronRight size={18} className="shrink-0 text-muted" />
                    </Link>
                  </li>
                )
              })}
            </ul>
          </section>

          {quiet && (
            <Link to={`/entdecken?bereich=${encodeURIComponent(quiet.name)}`} className="flex items-center justify-between gap-3 rounded-[22px] bg-xp/12 px-4 py-3.5 text-[15px]">
              <span><span className="font-semibold">{quiet.name}</span> war zuletzt eher ruhig. Vielleicht lohnt sich ein Blick?</span>
              <span className="flex shrink-0 items-center font-semibold">Ideen<ChevronRight size={16} /></span>
            </Link>
          )}
          <Link to="/fortschritt" className="card flex items-center gap-3 py-3.5 transition active:scale-[0.99]">
            <div className="min-w-0 flex-1"><p className="text-[16px] font-semibold">Stufen und Gefühl</p><p className="text-[13px] text-muted">Wo du in jedem Bereich stehst</p></div>
            <ChevronRight size={18} className="shrink-0 text-muted" />
          </Link>
        </>
      )}
    </div>
  )
}

function Radar({ points, colorOf }: { points: RadarPoint[]; colorOf: Map<string, string> }) {
  const C = 150, R = 96, n = points.length
  const max = Math.max(1, ...points.map((p) => p.xp))
  const at = (i: number, v: number) => {
    const a = (i / n) * Math.PI * 2 - Math.PI / 2
    return [C + Math.cos(a) * R * v, C + Math.sin(a) * R * v] as const
  }
  // Gleiche Skala wie das kleine Rad auf Heute: Stille Bereiche fallen nicht ganz in die Mitte
  const value = (p: RadarPoint) => 0.25 + 0.75 * (p.xp / max)
  const poly = (v: (i: number) => number) => points.map((_, i) => at(i, v(i)).map((x) => x.toFixed(1)).join(',')).join(' ')
  return (
    <svg viewBox="-36 2 372 296" className="mx-auto block h-auto w-full max-w-[400px]" role="img" aria-label={points.map((p) => `${p.name}: ${p.xp} XP`).join('; ')}>
      {[0.25, 0.5, 0.75, 1].map((r) => <polygon key={r} points={poly(() => r)} fill="none" strokeWidth={r === 1 ? 1.2 : 0.8} style={{ stroke: 'var(--hairline)' }} />)}
      {points.map((_, i) => { const [x, y] = at(i, 1); return <line key={i} x1={C} y1={C} x2={x} y2={y} strokeWidth={0.8} style={{ stroke: 'var(--hairline)' }} /> })}
      {points.some((p) => p.xp > 0) && <polygon points={poly((i) => value(points[i]))} strokeWidth={2.5} strokeLinejoin="round" style={{ stroke: 'var(--accent)', fill: 'color-mix(in srgb, var(--accent) 18%, transparent)' }} />}
      {points.map((p, i) => {
        const [x, y] = at(i, value(p))
        const [tx, ty] = at(i, 1.18)
        return (
          <g key={p.id}>
            {p.xp > 0 && <circle cx={x} cy={y} r={5} fill={colorOf.get(p.id)} stroke="var(--paper)" strokeWidth={1.5} />}
            <text x={tx} y={ty} textAnchor={Math.abs(tx - C) < 8 ? 'middle' : tx > C ? 'start' : 'end'} dominantBaseline="middle" fontSize={12} fontWeight={p.xp ? 600 : 500} style={{ fill: p.xp ? 'var(--fg)' : 'var(--muted)' }}>{p.name}</text>
          </g>
        )
      })}
    </svg>
  )
}
