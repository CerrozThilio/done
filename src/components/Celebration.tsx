import { createContext, useCallback, useContext, useEffect, useRef, useState, type ReactNode } from 'react'
import { Check, CircleCheckBig, Flame, Moon, Mountain, Star, Target } from 'lucide-react'
import { KIND_STYLE, milestoneCopy, streakWeekDays, type Milestone, type StreakInfo } from '../lib/progress'
import { confetti, haptic, prefersReducedMotion } from '../lib/feedback'
import { toDateKey } from '../lib/schedule'
import { newTitleAt, titleForLevel } from '../lib/library'
import { levelName, type AreaEvent } from '../lib/areas'

export type CelebrationItem =
  | { type: 'streak'; streak: StreakInfo }
  | { type: 'milestone'; milestone: Milestone }
  | { type: 'level'; level: number; xpToNext: number }
  | { type: 'day'; tasks: number; xp: number }
  | { type: 'area'; event: AreaEvent }
  | { type: 'goal'; title: string; result: string; shared: boolean }

const CelebrationContext = createContext<(items: CelebrationItem[]) => void>(() => {})
export const useCelebrate = () => useContext(CelebrationContext)

export function CelebrationProvider({ children }: { children: ReactNode }) {
  const [queue, setQueue] = useState<CelebrationItem[]>([])
  const push = useCallback((items: CelebrationItem[]) => setQueue((q) => [...q, ...items]), [])
  const current = queue[0]
  const close = useCallback(() => setQueue((q) => q.slice(1)), [])

  return (
    <CelebrationContext.Provider value={push}>
      {children}
      {current && <CelebrationOverlay key={queue.length + JSON.stringify(current)} item={current} onClose={close} />}
    </CelebrationContext.Provider>
  )
}

/** Zählt sanft von 0 hoch (ease-out), bei reduzierter Bewegung sofort */
function useCountUp(target: number, delay = 250, duration = 700) {
  const [value, setValue] = useState(() => (prefersReducedMotion() ? target : 0))
  useEffect(() => {
    if (prefersReducedMotion()) return
    let raf = 0
    const t0 = performance.now() + delay
    const tick = (now: number) => {
      const p = Math.min(1, Math.max(0, (now - t0) / duration))
      setValue(Math.round(target * (1 - Math.pow(1 - p, 3))))
      if (p < 1) raf = requestAnimationFrame(tick)
    }
    raf = requestAnimationFrame(tick)
    return () => cancelAnimationFrame(raf)
  }, [target, delay, duration])
  return value
}

function heroFor(item: CelebrationItem) {
  switch (item.type) {
    case 'streak': return { icon: Flame, color: KIND_STYLE.streak.color }
    case 'level': return { icon: Star, color: KIND_STYLE.level.color }
    case 'day': return { icon: CircleCheckBig, color: KIND_STYLE.tasks.color }
    case 'goal': return { icon: Target, color: 'var(--positive)' }
    case 'area': return { icon: Mountain, color: item.event.color }
    case 'milestone': {
      const s = KIND_STYLE[item.milestone.kind]
      return { icon: s.icon, color: item.milestone.kind === 'area' ? item.milestone.category_color ?? s.color : s.color }
    }
  }
}

function CelebrationOverlay({ item, onClose }: { item: CelebrationItem; onClose: () => void }) {
  const hero = heroFor(item)
  const Icon = hero.icon
  const buttonRef = useRef<HTMLButtonElement>(null)

  const bigNumber =
    item.type === 'streak' ? item.streak.current
    : item.type === 'level' ? item.level
    : item.type === 'day' ? item.tasks
    : item.type === 'area' ? item.event.level
    : item.type === 'goal' ? null
    : item.milestone.kind === 'tasks' || item.milestone.kind === 'streak' || item.milestone.kind === 'active_days' || item.milestone.kind === 'level'
      ? item.milestone.threshold : null
  const counted = useCountUp(bigNumber ?? 0)

  useEffect(() => {
    const big = item.type === 'milestone' || item.type === 'level' || item.type === 'area' || item.type === 'goal'
    const t = setTimeout(() => {
      haptic(big ? 'celebrate' : 'success')
      if (big) confetti({ count: 110 })
      else if (item.type === 'day') confetti({ count: 70, y: 0.5 })
    }, 180)
    buttonRef.current?.focus({ preventScroll: true })
    const onKey = (e: KeyboardEvent) => e.key === 'Escape' && onClose()
    window.addEventListener('keydown', onKey)
    return () => { clearTimeout(t); window.removeEventListener('keydown', onKey) }
  }, [item, onClose])

  let title = ''
  let subtitle = ''
  let unit = ''
  if (item.type === 'streak') {
    const s = item.streak
    unit = s.current === 1 ? 'Tag in Folge' : 'Tage in Folge'
    title = s.current === 1 ? 'Eine neue Serie beginnt' : 'Deine Serie wächst'
    const restYesterday = s.rest_days.includes((() => { const n = new Date(); return toDateKey(new Date(n.getFullYear(), n.getMonth(), n.getDate() - 1)) })())
    subtitle = restYesterday ? 'Gestern war Ruhetag. Er zählt mit, deine Serie läuft weiter.'
      : s.current >= s.longest && s.current > 1 ? 'Neuer persönlicher Rekord.'
      : s.current === 1 ? 'Jeder Tag zählt für sich. Heute ist einer davon.'
      : `Dein Rekord liegt bei ${s.longest} Tagen.`
  } else if (item.type === 'level') {
    unit = 'Level'
    const fresh = newTitleAt(item.level)
    title = fresh ?? titleForLevel(item.level)
    subtitle = fresh ? `Dein neuer Titel. Noch ${item.xpToNext} XP bis Level ${item.level + 1}.` : `Level-up. Noch ${item.xpToNext} XP bis Level ${item.level + 1}.`
  } else if (item.type === 'day') {
    unit = item.tasks === 1 ? 'Aufgabe heute' : 'Aufgaben heute'
    title = 'Alles erledigt für heute'
    subtitle = `+${item.xp} XP. Der Rest des Tages gehört dir.`
  } else if (item.type === 'area') {
    unit = 'Stufe'
    title = `${item.event.name}: ${levelName(item.event.level)}`
    subtitle = 'Neue Stufe. Über Wochen gewachsen, nicht an einem Tag.'
  } else if (item.type === 'goal') {
    title = item.title
    subtitle = `${item.shared ? 'Gemeinsam geschafft' : 'Geschafft'}: ${item.result}.`
  } else {
    const copy = milestoneCopy(item.milestone)
    title = copy.title
    subtitle = copy.subtitle
    unit = item.milestone.kind === 'area' ? '' : 'Etappenziel'
  }

  return (
    <div className="fixed inset-0 z-[70] grid place-items-center p-6" role="dialog" aria-modal="true" aria-label={title}>
      <button className="animate-fade absolute inset-0 bg-black/30 backdrop-blur-[6px]" aria-label="Schließen" onClick={onClose} />
      <div className="glass-strong animate-celebrate relative w-full max-w-[340px] overflow-hidden rounded-[32px] px-6 pb-6 pt-8 text-center">
        <div className="relative mx-auto mb-4 h-[92px] w-[92px]">
          <span className="celebrate-ring absolute inset-0 rounded-full" style={{ borderColor: hero.color }} />
          <span className="celebrate-ring celebrate-ring-2 absolute inset-0 rounded-full" style={{ borderColor: hero.color }} />
          <span
            className="animate-hero relative grid h-full w-full place-items-center rounded-full text-white"
            style={{ background: hero.color, boxShadow: `0 10px 30px color-mix(in srgb, ${hero.color} 33%, transparent)` }}
          >
            <Icon size={44} strokeWidth={2.1} />
          </span>
        </div>

        {bigNumber !== null && (
          <div className="animate-rise" style={{ animationDelay: '.12s' }}>
            <div className="font-display text-[68px] font-semibold leading-none tracking-[-0.03em] tabular-nums">{counted.toLocaleString('de-DE')}</div>
            {unit && <div className="mt-1 text-[13px] font-semibold uppercase tracking-wider text-muted">{unit}</div>}
          </div>
        )}
        <h2 className="font-display animate-rise mt-3 text-[24px] font-semibold tracking-[-0.01em]" style={{ animationDelay: '.2s' }}>{title}</h2>
        <p className="animate-rise mx-auto mt-1 max-w-[260px] text-[15px] text-muted" style={{ animationDelay: '.28s' }}>{subtitle}</p>

        {item.type === 'streak' && <StreakWeek streak={item.streak} />}

        <button ref={buttonRef} onClick={onClose} className="btn-primary animate-rise mt-6 w-full" style={{ animationDelay: '.45s' }}>
          Weiter
        </button>
      </div>
    </div>
  )
}

function StreakWeek({ streak }: { streak: StreakInfo }) {
  const days = streakWeekDays(streak)
  return (
    <div className="mt-5 flex justify-center gap-2" aria-label="Diese Woche">
      {days.map((d, i) => (
        <div key={d.key} className="flex flex-col items-center gap-1.5">
          <span
            className={`grid h-8 w-8 place-items-center rounded-full ${d.active ? 'animate-dot text-white' : d.rest ? 'border-[1.5px] border-dashed border-muted/60 text-muted' : 'bg-fill'}`}
            style={d.active ? { background: KIND_STYLE.streak.color, animationDelay: `${0.5 + i * 0.08}s` } : undefined}
          >
            {d.active ? <Check size={16} strokeWidth={3} /> : d.rest ? <Moon size={13} /> : null}
          </span>
          <span className={`text-[11px] font-semibold ${d.isToday ? 'text-fg' : 'text-muted'}`}>{d.label}</span>
        </div>
      ))}
    </div>
  )
}
