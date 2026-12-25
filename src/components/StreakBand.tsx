import { Star } from 'lucide-react'

/** Ein Stück Serie in einer Wochenzeile (Raster mit 7 Spalten, ab 0 gezählt). Gold: perfekte Woche */
export function StreakBand({ from, to, gold, delay = 0 }: { from: number; to: number; gold: boolean; delay?: number }) {
  return (
    <span aria-hidden className={`animate-grow-x h-10 rounded-full ${gold ? 'streak-gold' : 'streak-band'}`}
      style={{ gridColumn: `${from + 1} / ${to + 2}`, gridRow: 1, animationDelay: `${delay}s` }} />
  )
}

/** Der Stern am Ende einer perfekten Woche */
export function GoldStar() {
  return (
    <span aria-hidden className="animate-dot pointer-events-none absolute -right-1 -top-1.5 grid h-[18px] w-[18px] place-items-center rounded-full bg-[var(--paper)] text-[#e0a100] shadow-sm" style={{ animationDelay: '.5s' }}>
      <Star size={12} fill="currentColor" strokeWidth={2} />
    </span>
  )
}
