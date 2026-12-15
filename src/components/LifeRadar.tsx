import { useMemo, useState } from 'react'
import { PolarAngleAxis, PolarGrid, Radar, RadarChart, ResponsiveContainer } from 'recharts'
import { Link } from 'react-router-dom'
import { ChevronRight } from 'lucide-react'
import { AREAS } from '../lib/library'
import type { Category, Completion } from '../lib/types'
import { toDateKey } from '../lib/schedule'
import { useThemeColors } from '../lib/useThemeColors'

const RANGES = [
  { days: 7, label: '7 Tage' },
  { days: 30, label: '30 Tage' },
] as const

const LIBRARY_AREAS = new Set<string>(AREAS.map((a) => a.name))

export function LifeRadar({ categories, completions, userId, onManage }: { categories: Category[]; completions: Completion[]; userId: string; onManage: () => void }) {
  const [days, setDays] = useState<7 | 30>(30)
  const colors = useThemeColors()

  const { data, top, gaps, total, quiet } = useMemo(() => {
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
    // Der leiseste Bereich, für den es in Entdecken etwas gibt
    const quiet = total > 0 ? [...data].sort((a, b) => a.xp - b.xp).find((d) => LIBRARY_AREAS.has(d.name)) : undefined
    return { data, top: sorted[0], gaps, total, quiet }
  }, [categories, completions, userId, days])

  return (
    <section className="card">
      <div className="mb-1 flex items-center justify-between gap-3">
        <div>
          <h2 className="section-title">Lebensrad</h2>
          <button onClick={onManage} className="text-[14px] font-semibold text-accent">Bereiche anpassen</button>
        </div>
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
          <button className="font-semibold text-accent" onClick={onManage}>Bereiche anpassen</button>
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
                : <>Überall etwas passiert. Am stärksten: <span className="font-semibold text-fg">{top.name}</span>.</>}
          </p>
          {quiet && (
            <Link to={`/entdecken?bereich=${encodeURIComponent(quiet.name)}`} className="mt-3 flex items-center justify-between gap-2 rounded-2xl bg-xp/12 px-3.5 py-2.5 text-[14px]">
              <span><span className="font-semibold">{quiet.name}</span> {quiet.xp === 0 ? 'kam zuletzt nicht vor.' : 'war zuletzt eher leise.'}</span>
              <span className="flex shrink-0 items-center font-semibold text-xp">Ideen<ChevronRight size={16} /></span>
            </Link>
          )}
        </>
      )}
    </section>
  )
}
