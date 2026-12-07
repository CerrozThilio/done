import { useMemo, useState } from 'react'
import { PolarAngleAxis, PolarGrid, Radar, RadarChart, ResponsiveContainer } from 'recharts'
import { Link } from 'react-router-dom'
import type { Category, Completion } from '../lib/types'
import { toDateKey } from '../lib/schedule'

const RANGES = [
  { days: 7, label: '7 Tage' },
  { days: 30, label: '30 Tage' },
] as const

export function LifeRadar({ categories, completions, userId }: { categories: Category[]; completions: Completion[]; userId: string }) {
  const [days, setDays] = useState<7 | 30>(30)

  const { data, top, low, total } = useMemo(() => {
    const from = new Date()
    from.setDate(from.getDate() - (days - 1))
    const fromKey = toDateKey(from)
    const visible = categories.filter((c) => c.show_in_radar)
    const sums = new Map<string, number>()
    for (const c of completions) {
      if (c.user_id !== userId || c.completed_on < fromKey || !c.category_id) continue
      sums.set(c.category_id, (sums.get(c.category_id) ?? 0) + c.xp)
    }
    const data = visible.map((c) => ({ name: `${c.icon} ${c.name}`, xp: sums.get(c.id) ?? 0 }))
    const sorted = [...data].sort((a, b) => b.xp - a.xp)
    const total = data.reduce((s, d) => s + d.xp, 0)
    return { data, top: sorted[0], low: sorted[sorted.length - 1], total }
  }, [categories, completions, userId, days])

  return (
    <div className="card">
      <div className="mb-1 flex items-center justify-between">
        <h2 className="font-bold">Dein Lebensrad</h2>
        <div className="flex rounded-lg bg-panel-2 p-0.5 text-xs">
          {RANGES.map((r) => (
            <button key={r.days} onClick={() => setDays(r.days)} className={`rounded-md px-2.5 py-1 ${days === r.days ? 'bg-brand text-white' : 'text-muted'}`}>
              {r.label}
            </button>
          ))}
        </div>
      </div>

      {data.length < 3 ? (
        <p className="py-8 text-center text-sm text-muted">
          Wähle mindestens drei Bereiche fürs Radar aus. <Link className="text-brand underline" to="/profil">Bereiche verwalten</Link>
        </p>
      ) : (
        <>
          <div className="h-72 -mx-2">
            <ResponsiveContainer width="100%" height="100%">
              <RadarChart data={data} outerRadius="72%">
                <PolarGrid stroke="#2a2a44" />
                <PolarAngleAxis dataKey="name" tick={{ fill: '#c4c4dc', fontSize: 11 }} />
                <Radar dataKey="xp" stroke="#8b5cf6" strokeWidth={2} fill="#8b5cf6" fillOpacity={0.35} isAnimationActive />
              </RadarChart>
            </ResponsiveContainer>
          </div>
          <p className="text-center text-sm text-muted">
            {total === 0
              ? 'Noch keine XP in diesem Zeitraum. Die erste erledigte Aufgabe bringt Leben ins Rad.'
              : top && low && top.name !== low.name && low.xp < top.xp
                ? <>Am stärksten gerade: <span className="text-white">{top.name}</span>. Luft nach oben: <span className="text-white">{low.name}</span>.</>
                : 'Schön ausgeglichen.'}
          </p>
        </>
      )}
    </div>
  )
}
