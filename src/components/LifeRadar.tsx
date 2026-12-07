import { useMemo, useState } from 'react'
import { PolarAngleAxis, PolarGrid, Radar, RadarChart, ResponsiveContainer } from 'recharts'
import { Link } from 'react-router-dom'
import type { Category, Completion } from '../lib/types'
import { toDateKey } from '../lib/schedule'
import { useThemeColors } from '../lib/useThemeColors'

const RANGES = [
  { days: 7, label: '7 Tage' },
  { days: 30, label: '30 Tage' },
] as const

export function LifeRadar({ categories, completions, userId }: { categories: Category[]; completions: Completion[]; userId: string }) {
  const [days, setDays] = useState<7 | 30>(30)
  const colors = useThemeColors()

  const { data, top, gaps, total } = useMemo(() => {
    const from = new Date()
    from.setDate(from.getDate() - (days - 1))
    const fromKey = toDateKey(from)
    const visible = categories.filter((c) => c.show_in_radar)
    const sums = new Map<string, number>()
    for (const c of completions) {
      if (c.user_id !== userId || c.completed_on < fromKey || !c.category_id) continue
      sums.set(c.category_id, (sums.get(c.category_id) ?? 0) + c.xp)
    }
    const data = visible.map((c) => ({ name: c.name, xp: sums.get(c.id) ?? 0, color: c.color }))
    const sorted = [...data].sort((a, b) => b.xp - a.xp)
    const total = data.reduce((s, d) => s + d.xp, 0)
    const gaps = data.filter((d) => d.xp === 0).map((d) => d.name)
    return { data, top: sorted[0], gaps, total }
  }, [categories, completions, userId, days])

  return (
    <section className="card">
      <div className="mb-1 flex items-center justify-between gap-3">
        <h2 className="section-title">Lebensrad</h2>
        <div className="segmented w-40 grid-cols-2">
          {RANGES.map((r) => (
            <button key={r.days} onClick={() => setDays(r.days)} className={`segment ${days === r.days ? 'segment-on' : ''}`}>
              {r.label}
            </button>
          ))}
        </div>
      </div>

      {data.length < 3 ? (
        <p className="py-8 text-center text-[15px] text-muted">
          Wähle mindestens drei Bereiche fürs Radar aus.{' '}
          <Link className="text-accent" to="/profil">Bereiche verwalten</Link>
        </p>
      ) : (
        <>
          <div className="-mx-3 h-72">
            <ResponsiveContainer width="100%" height="100%">
              <RadarChart data={data} outerRadius="70%">
                <PolarGrid stroke={colors.hairline} />
                <PolarAngleAxis dataKey="name" tick={{ fill: colors.muted, fontSize: 11, fontWeight: 500 }} />
                <Radar dataKey="xp" stroke={colors.accent} strokeWidth={2} fill={colors.accent} fillOpacity={0.18} dot={{ r: 2.5, fill: colors.accent, strokeWidth: 0 }} />
              </RadarChart>
            </ResponsiveContainer>
          </div>
          <p className="px-2 text-center text-[13px] leading-snug text-muted">
            {total === 0
              ? 'Noch keine XP in diesem Zeitraum. Die erste erledigte Aufgabe bringt Form ins Rad.'
              : gaps.length > 0
                ? <>Am stärksten: <span className="font-semibold text-fg">{top.name}</span>. Noch offen: {gaps.slice(0, 3).join(', ')}{gaps.length > 3 ? ' und weitere' : ''}.</>
                : <>Alle Bereiche in Bewegung. Am stärksten: <span className="font-semibold text-fg">{top.name}</span>.</>}
          </p>
        </>
      )}
    </section>
  )
}
