import { levelFromXP } from '../lib/xp'
import { Shared } from './Morph'
import { titleForLevel } from '../lib/library'

function Ring({ progress, level, landing }: { progress: number; level: number; landing?: boolean }) {
  const r = 34
  const c = 2 * Math.PI * r
  return (
    <div className="relative shrink-0">
    {landing && <span aria-hidden className="ring-land absolute inset-0 rounded-full border-4 border-accent" />}
    <Shared name="level">
    <div className="relative h-[84px] w-[84px]">
      <svg viewBox="0 0 84 84" className="h-full w-full -rotate-90">
        <circle cx="42" cy="42" r={r} fill="none" style={{ stroke: 'var(--fill-strong)' }} strokeWidth="9" />
        <circle
          cx="42" cy="42" r={r} fill="none" strokeWidth="9" strokeLinecap="round"
          strokeDasharray={c} strokeDashoffset={c * (1 - Math.max(0.02, progress))}
          style={{ stroke: 'var(--accent)', transition: 'stroke-dashoffset .8s cubic-bezier(.2,.8,.2,1)' }}
        />
      </svg>
      <div className="absolute inset-0 grid place-items-center text-center leading-none">
        <div>
          <div className="text-[10px] font-semibold uppercase tracking-wider text-muted">Level</div>
          <div className="font-display text-[30px] font-semibold tracking-tight">{level}</div>
        </div>
      </div>
    </div>
    </Shared>
    </div>
  )
}

export function LevelCard({ totalXP, xpToday, landing }: { totalXP: number; xpToday: number; landing?: boolean }) {
  const info = levelFromXP(totalXP)
  const remaining = info.xpNeeded - info.xpIntoLevel
  return (
    <div className="card flex items-center gap-4">
      <Ring progress={info.progress} level={info.level} landing={landing} />
      <div className="min-w-0 flex-1">
        <p className="font-display text-[19px] font-semibold leading-tight">{titleForLevel(info.level)}</p>
        <p className="mt-0.5 text-[13px] text-muted">Noch {remaining} XP bis Level {info.level + 1}</p>
        <div className="mt-3 flex gap-4 text-[13px]">
          <div><span className="font-semibold text-xp">+{xpToday}</span> <span className="text-muted">heute</span></div>
          <div><span className="font-semibold">{info.totalXP}</span> <span className="text-muted">gesamt</span></div>
        </div>
      </div>
    </div>
  )
}
