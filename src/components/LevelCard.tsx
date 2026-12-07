import { levelFromXP } from '../lib/xp'

export function LevelCard({ totalXP, name }: { totalXP: number; name: string }) {
  const info = levelFromXP(totalXP)
  return (
    <div className="card bg-gradient-to-br from-violet-600/30 via-panel to-cyan-500/10">
      <div className="flex items-center gap-4">
        <div className="grid h-16 w-16 shrink-0 place-items-center rounded-2xl bg-gradient-to-br from-brand to-brand-2 text-2xl font-black shadow-lg shadow-violet-900/40">
          {info.level}
        </div>
        <div className="min-w-0 flex-1">
          <p className="text-sm text-muted">Level {info.level}</p>
          <p className="truncate text-xl font-bold">{name}</p>
          <div className="mt-2 h-2.5 overflow-hidden rounded-full bg-ink" role="progressbar" aria-valuenow={info.xpIntoLevel} aria-valuemax={info.xpNeeded} aria-label="Fortschritt zum nächsten Level">
            <div className="h-full rounded-full bg-gradient-to-r from-brand to-brand-2 transition-all duration-700" style={{ width: `${info.progress * 100}%` }} />
          </div>
          <p className="mt-1 text-xs text-muted">
            {info.xpIntoLevel} / {info.xpNeeded} XP bis Level {info.level + 1} · gesamt {info.totalXP} XP
          </p>
        </div>
      </div>
    </div>
  )
}
