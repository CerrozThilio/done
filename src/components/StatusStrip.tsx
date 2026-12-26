import { useCallback, useEffect } from 'react'
import { useQueryClient } from '@tanstack/react-query'
import { Flame } from 'lucide-react'
import { useUserId } from '../lib/auth'
import { prefetchHistory } from '../lib/history'
import { useToday } from '../lib/useToday'
import { levelFromXP } from '../lib/xp'
import { KIND_STYLE, type Progress } from '../lib/progress'
import type { RadarPoint } from '../lib/plan'
import { preloadStatusPages } from '../lib/statusPages'
import { MorphLink, Shared } from './Morph'

/** Level, Serie und Lebensrad als ein schmaler Streifen auf Heute. Jeder Teil öffnet seine eigene Ansicht. */
export function StatusStrip({ totalXP, xpToday, progress, radar, quiet }: {
  totalXP: number; xpToday: number; progress: Progress | undefined; radar: RadarPoint[]; quiet: RadarPoint | null
}) {
  const info = levelFromXP(totalXP)
  const streak = progress?.streak.current ?? 0
  const client = useQueryClient()
  const uid = useUserId()
  const { todayKey } = useToday()
  const prefetch = useCallback(() => prefetchHistory(client, uid, todayKey), [client, uid, todayKey])
  // Sobald Heute steht, die Ansichten dahinter bereitlegen. Beim Antippen noch einmal, falls inzwischen etwas abgehakt wurde.
  useEffect(() => {
    const t = setTimeout(() => { preloadStatusPages(); prefetch() }, 800)
    return () => clearTimeout(t)
  }, [prefetch])
  const r = 15, c = 2 * Math.PI * r
  return (
    <div className="card grid grid-cols-3 px-1 py-0" onPointerDown={prefetch}>
      <MorphLink morph="detail-open" to="/fortschritt/level" state="heute" aria-label={`Level ${info.level}, heute ${xpToday} XP`} className="flex min-w-0 items-center gap-1.5 px-1.5 py-3 transition active:opacity-60">
        <Shared name="level">
          <div className="relative h-9 w-9 shrink-0">
            <svg viewBox="0 0 40 40" className="h-full w-full -rotate-90" aria-hidden>
              <circle cx="20" cy="20" r={r} fill="none" strokeWidth="4.5" style={{ stroke: 'var(--fill-strong)' }} />
              <circle cx="20" cy="20" r={r} fill="none" strokeWidth="4.5" strokeLinecap="round" strokeDasharray={c}
                strokeDashoffset={c * (1 - Math.max(0.03, info.progress))} style={{ stroke: 'var(--accent)' }} />
            </svg>
            <span className="font-display absolute inset-0 grid place-items-center text-[15px] font-semibold">{info.level}</span>
          </div>
        </Shared>
        <div className="min-w-0 leading-tight">
          <p className="text-[13px] font-semibold">Level {info.level}</p>
          <p className="truncate text-[12px] font-semibold text-xp">+{xpToday} XP</p>
        </div>
      </MorphLink>
      <MorphLink morph="detail-open" to="/fortschritt/serie" state="heute" aria-label={`Serie: ${streak} ${streak === 1 ? 'Tag' : 'Tage'}, Kalender öffnen`} className="my-3 flex min-w-0 items-center gap-2 border-l border-hairline px-1.5 transition active:opacity-60">
        <Shared name="flame"><span className="shrink-0"><Flame size={24} strokeWidth={2.2} style={{ color: streak > 0 ? KIND_STYLE.streak.color : 'var(--muted)' }} /></span></Shared>
        <div className="min-w-0 leading-tight">
          <p className="text-[13px] font-semibold tabular-nums"><Shared name="streak"><span className="inline-block">{streak}</span></Shared> {streak === 1 ? 'Tag' : 'Tage'}</p>
          <p className="text-[12px] text-muted">Serie</p>
        </div>
      </MorphLink>
      <MorphLink morph="detail-open" to="/fortschritt/rad" state="heute" aria-label="Lebensrad öffnen" className="my-3 flex min-w-0 items-center gap-1.5 border-l border-hairline px-1.5 transition active:opacity-60">
        <Shared name="wheel"><div className="shrink-0"><MiniRadar points={radar} /></div></Shared>
        <div className="min-w-0 leading-tight">
          <p className="text-[13px] font-semibold">{quiet ? 'Leise:' : 'Rad'}</p>
          <p className="truncate text-[12px] text-muted">{quiet ? quiet.name : radar.length < 3 ? 'einrichten' : radar.some((p) => p.xp > 0) ? 'ansehen' : 'startet leer'}</p>
        </div>
      </MorphLink>
    </div>
  )
}

function MiniRadar({ points }: { points: RadarPoint[] }) {
  const n = Math.max(points.length, 3)
  const max = Math.max(1, ...points.map((p) => p.xp))
  const at = (i: number, v: number) => {
    const a = (i / n) * Math.PI * 2 - Math.PI / 2
    return `${(20 + Math.cos(a) * 17 * v).toFixed(1)},${(20 + Math.sin(a) * 17 * v).toFixed(1)}`
  }
  const frame = Array.from({ length: n }, (_, i) => at(i, 1)).join(' ')
  const shape = points.map((p, i) => at(i, 0.25 + 0.75 * (p.xp / max))).join(' ')
  return (
    <svg viewBox="0 0 40 40" className="h-9 w-9" aria-hidden>
      <polygon points={frame} fill="none" strokeWidth="1.2" style={{ stroke: 'var(--hairline)' }} />
      {points.length >= 3 && points.some((p) => p.xp > 0) && <polygon points={shape} strokeWidth="1.8" strokeLinejoin="round" style={{ stroke: 'var(--accent)', fill: 'color-mix(in srgb, var(--accent) 20%, transparent)' }} />}
    </svg>
  )
}
