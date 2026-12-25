import { useState } from 'react'
import { Link } from 'react-router-dom'
import { ChevronRight } from 'lucide-react'
import { feelingFromScore, quietArea, type AreaState, type Feeling } from '../lib/areas'
import type { Category, Completion } from '../lib/types'
import { radarPoints } from '../lib/plan'
import { useToday } from '../lib/useToday'
import { ActivityRadar } from './ActivityRadar'
import { LevelBadge, WeekRing } from './AreaBits'

export type WheelMode = 'active' | 'level' | 'feeling' | 'both'
const MODES: { id: WheelMode; label: string }[] = [
  { id: 'active', label: 'Aktivität' },
  { id: 'level', label: 'Stufe' },
  { id: 'feeling', label: 'Gefühl' },
  { id: 'both', label: 'Beides' },
]
const FEELING_COLOR = '#b45309'

/**
 * Lebensrad. Beginnt mit der Aktivität, also genau dem, was das kleine Rad auf Heute zeigt.
 * Stufe und Gefühl sind eigene Einschätzungen auf der Skala 1 … 5, nicht eingestufte Bereiche bleiben grau („noch offen“).
 */
export function AreaWheel({ categories, levels, feelings, completions, userId, start = 'active', onManage, onFeelings }: {
  categories: Category[]; levels: AreaState[]; feelings: Map<string, Feeling>; completions: Completion[]
  userId: string; start?: WheelMode; onManage: () => void; onFeelings: () => void
}) {
  const [mode, setMode] = useState<WheelMode>(start)
  const today = useToday().today
  const visible = categories.filter((c) => c.show_in_radar)
  const byId = new Map(levels.map((l) => [l.category_id, l]))
  const rows = visible.map((c) => {
    const s = byId.get(c.id)
    const f = feelings.get(c.id)
    return { cat: c, state: s, level: s?.level ?? null, feeling: f ? feelingFromScore(f.score) : null }
  })

  // Sanfte Einladung: ein Bereich, in dem die letzten 30 Tage nichts passiert ist (keine Empfehlung, nur ein Blick)
  const quiet = quietArea(visible, completions, userId)

  const points = radarPoints(visible, completions, userId, 30, today)
  const moving = points.some((p) => p.xp > 0)
  const rated = rows.filter((r) => r.level != null).length
  const felt = rows.filter((r) => r.feeling != null).length

  return (
    <section className="card">
      <div className="mb-3 flex items-baseline justify-between gap-3">
        <h2 className="section-title">Lebensrad</h2>
        <button onClick={onManage} className="text-[14px] font-semibold text-accent">Bereiche anpassen</button>
      </div>
      <div className="segmented mb-2 grid-cols-4" role="tablist" aria-label="Rad zeigt">
        {MODES.map((m) => (
          <button key={m.id} role="tab" aria-selected={mode === m.id} onClick={() => setMode(m.id)} className={`segment ${mode === m.id ? 'segment-on' : ''}`}>{m.label}</button>
        ))}
      </div>

      {rows.length < 3 ? (
        <p className="py-8 text-center text-[15px] text-muted">
          Wähle mindestens drei Bereiche fürs Rad aus.{' '}
          <button className="font-semibold text-accent" onClick={onManage}>Bereiche anpassen</button>
        </p>
      ) : mode === 'active' ? (
        <>
          <ActivityRadar points={points} colorOf={new Map(visible.map((c) => [c.id, c.color]))} />
          <p className="px-2 text-center text-[13px] leading-snug text-muted">
            {moving ? 'Wo du in den letzten 30 Tagen aktiv warst.' : 'Noch leer. Das Rad füllt sich mit jeder erledigten Aufgabe, die zu einem Bereich gehört.'}
          </p>
          {moving && <Link to="/fortschritt/rad" className="btn-ghost mt-3 w-full py-2.5">Genauer ansehen</Link>}
        </>
      ) : (
        <>
          <Wheel rows={rows} mode={mode} />
          <p className="px-2 text-center text-[13px] leading-snug text-muted">
            {mode !== 'feeling'
              ? rated === 0 ? 'Noch kein Bereich eingestuft. Tipp auf einen Bereich unten, um zu starten.'
                : `${rated} von ${rows.length} Bereichen eingestuft. Graue sind noch offen.`
              : felt === 0 ? 'Noch keine Einschätzung.' : 'Wie zufrieden du bist, unabhängig von der Stufe.'}
            {mode === 'both' && <><br /><span style={{ color: 'var(--accent)' }}>━ Stufe</span>{'  '}<span style={{ color: FEELING_COLOR }}>┅ Gefühl</span></>}
          </p>
          {mode !== 'level' && (
            <button onClick={onFeelings} className="btn-ghost mt-3 w-full py-2.5">{felt ? 'Gefühl aktualisieren' : 'Gefühl einschätzen'}</button>
          )}
        </>
      )}

      <ul className="mt-4 divide-y divide-hairline">
        {rows.map(({ cat, state }) => (
          <li key={cat.id}>
            <Link to={`/fortschritt/bereich/${cat.id}`} className="flex items-center gap-3 py-2.5 transition active:opacity-70">
              <WeekRing count={state?.week_count ?? 0} target={state?.weekly_target ?? null} color={cat.color} size={38} />
              <div className="min-w-0 flex-1">
                <p className="truncate text-[15px] font-medium">{cat.name}</p>
                <LevelBadge level={state?.level ?? null} provisional={state?.provisional} color={cat.color} />
              </div>
              <ChevronRight size={18} className="shrink-0 text-muted" />
            </Link>
          </li>
        ))}
      </ul>

      {quiet && (
        <Link to={`/entdecken?bereich=${encodeURIComponent(quiet.name)}`} className="mt-3 flex items-center justify-between gap-2 rounded-2xl bg-xp/12 px-3.5 py-2.5 text-[14px]">
          <span><span className="font-semibold">{quiet.name}</span> war zuletzt eher ruhig. Vielleicht lohnt sich ein Blick?</span>
          <span className="flex shrink-0 items-center font-semibold text-xp">Ideen<ChevronRight size={16} /></span>
        </Link>
      )}
    </section>
  )
}

function Wheel({ rows, mode }: { rows: { cat: Category; level: number | null; feeling: number | null }[]; mode: WheelMode }) {
  const n = rows.length
  const C = 150, R = 92
  const at = (i: number, v: number) => {
    const a = (i / n) * Math.PI * 2 - Math.PI / 2
    return [C + Math.cos(a) * R * (v / 5), C + Math.sin(a) * R * (v / 5)] as const
  }
  const poly = (vals: (number | null)[]) => vals.map((v, i) => at(i, v ?? 0).map((x) => x.toFixed(1)).join(',')).join(' ')
  const showLevel = mode !== 'feeling'
  const showFeeling = mode !== 'level'
  return (
    <svg viewBox="-36 2 372 296" className="mx-auto block h-auto w-full max-w-[400px]" role="img"
      aria-label={rows.map((r) => `${r.cat.name}: ${r.level ? `Stufe ${r.level}` : 'noch offen'}${r.feeling ? `, Gefühl ${r.feeling} von 5` : ''}`).join('; ')}>
      {[1, 2, 3, 4, 5].map((ring) => (
        <polygon key={ring} points={poly(rows.map(() => ring))} fill="none" strokeWidth={ring === 5 ? 1.2 : 0.8} style={{ stroke: 'var(--hairline)' }} />
      ))}
      {rows.map((_, i) => { const [x, y] = at(i, 5); return <line key={i} x1={C} y1={C} x2={x} y2={y} strokeWidth={0.8} style={{ stroke: 'var(--hairline)' }} /> })}
      {showFeeling && rows.some((r) => r.feeling) && (
        <polygon points={poly(rows.map((r) => r.feeling))} fill={mode === 'feeling' ? `${FEELING_COLOR}2e` : 'none'} stroke={FEELING_COLOR} strokeWidth={2}
          strokeDasharray={mode === 'both' ? '5 4' : undefined} strokeLinejoin="round" />
      )}
      {showLevel && rows.some((r) => r.level) && (
        <polygon points={poly(rows.map((r) => r.level))} strokeWidth={2} strokeLinejoin="round"
          style={{ stroke: 'var(--accent)', fill: 'color-mix(in srgb, var(--accent) 16%, transparent)' }} />
      )}
      {rows.map((r, i) => {
        const v = mode === 'feeling' ? r.feeling : r.level
        if (!v) return null
        const [x, y] = at(i, v)
        return <circle key={i} cx={x} cy={y} r={4} fill={r.cat.color} stroke="white" strokeWidth={1.5} />
      })}
      {rows.map((r, i) => {
        const [x, y] = at(i, 6.05)
        const open = (mode === 'feeling' ? r.feeling : r.level) == null
        const anchor = Math.abs(x - C) < 8 ? 'middle' : x > C ? 'start' : 'end'
        return (
          <text key={i} x={x} y={y} textAnchor={anchor} dominantBaseline="middle" fontSize={12} fontWeight={open ? 500 : 600}
            style={{ fill: open ? 'var(--muted)' : 'var(--fg)', opacity: open ? 0.75 : 1 }}>
            {r.cat.name}
          </text>
        )
      })}
    </svg>
  )
}

