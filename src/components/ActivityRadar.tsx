import type { RadarPoint } from '../lib/plan'

/** Das Lebensrad nach Aktivität (XP je Bereich), das kleine auf Heute in groß */
export function ActivityRadar({ points, colorOf, landing }: { points: RadarPoint[]; colorOf: Map<string, string>; landing?: boolean }) {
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
            {p.xp > 0 && <circle cx={x} cy={y} r={5} fill={colorOf.get(p.id)} stroke="var(--paper)" strokeWidth={1.5}
              className={landing ? 'wheel-dot' : undefined} style={landing ? { animationDelay: `${0.3 + i * 0.05}s` } : undefined} />}
            <text x={tx} y={ty} textAnchor={Math.abs(tx - C) < 8 ? 'middle' : tx > C ? 'start' : 'end'} dominantBaseline="middle" fontSize={12} fontWeight={p.xp ? 600 : 500} style={{ fill: p.xp ? 'var(--fg)' : 'var(--muted)' }}>{p.name}</text>
          </g>
        )
      })}
    </svg>
  )
}
