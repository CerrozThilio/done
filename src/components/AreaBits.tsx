import { Check } from 'lucide-react'
import { FEELING_FACES, FEELING_WORDS, levelName, type AreaContent } from '../lib/areas'

/** Ring für das selbst gesetzte Wochenziel. Mehr als geplant füllt den Ring und zeigt das Plus. */
export function WeekRing({ count, target, color, size = 40 }: { count: number; target: number | null; color: string; size?: number }) {
  const r = 15, c = 2 * Math.PI * r
  const p = target ? Math.min(1, count / target) : 0
  return (
    <span className="relative inline-grid shrink-0 place-items-center" style={{ width: size, height: size }}>
      <svg viewBox="0 0 40 40" className="absolute inset-0 h-full w-full -rotate-90" aria-hidden>
        <circle cx="20" cy="20" r={r} fill="none" strokeWidth="4" style={{ stroke: 'var(--fill-strong)' }} />
        {target != null && count > 0 && (
          <circle cx="20" cy="20" r={r} fill="none" strokeWidth="4" strokeLinecap="round" strokeDasharray={c}
            strokeDashoffset={c * (1 - Math.max(0.04, p))} style={{ stroke: color, transition: 'stroke-dashoffset .6s cubic-bezier(.2,.8,.2,1)' }} />
        )}
      </svg>
      <span className="relative text-[11px] font-semibold tabular-nums leading-none">
        {target == null ? <span className="text-muted">–</span> : count >= target ? <Check size={size * 0.38} strokeWidth={3} style={{ color }} /> : `${count}/${target}`}
      </span>
    </span>
  )
}

export function LevelBadge({ level, provisional, color }: { level: number | null; provisional?: boolean; color: string }) {
  if (level == null) return <span className="chip text-muted">noch offen</span>
  return (
    <span className="chip" style={{ background: `color-mix(in srgb, ${color} 14%, transparent)`, color }}>
      Stufe {level} · {levelName(level)}{provisional ? ' · vorläufig' : ''}
    </span>
  )
}

/** Fünf Stufen zum Auswählen, mit der Beschreibung des Bereichs */
export function LevelPicker({ content, value, color, onPick }: { content: AreaContent[]; value: number | null; color: string; onPick: (level: number) => void }) {
  return (
    <div className="space-y-2" role="radiogroup" aria-label="Stufe wählen">
      {content.map((c) => {
        const on = value === c.level
        return (
          <button key={c.level} role="radio" aria-checked={on} onClick={() => onPick(c.level)}
            className={`flex w-full items-start gap-3 rounded-2xl px-3.5 py-3 text-left transition active:scale-[0.99] ${on ? '' : 'bg-fill'}`}
            style={on ? { background: `color-mix(in srgb, ${color} 14%, transparent)`, boxShadow: `inset 0 0 0 1.5px ${color}` } : undefined}>
            <span className="font-display grid h-8 w-8 shrink-0 place-items-center rounded-full text-[15px] font-semibold text-white" style={{ background: on ? color : 'var(--muted)' }}>{c.level}</span>
            <span className="min-w-0">
              <span className="block text-[15px] font-semibold">{levelName(c.level)}</span>
              <span className="block text-[14px] leading-snug text-muted">{c.description}</span>
            </span>
          </button>
        )
      })}
    </div>
  )
}

/** Fünf Gesichter, dieselbe Skala wie die Stufen */
export function FaceScale({ value, onChange, label }: { value: number | null; onChange: (face: number) => void; label: string }) {
  return (
    <div className="flex justify-between gap-1" role="radiogroup" aria-label={label}>
      {FEELING_FACES.map((f, i) => {
        const face = i + 1
        const on = value === face
        return (
          <button key={face} role="radio" aria-checked={on} aria-label={FEELING_WORDS[i]} onClick={() => onChange(face)}
            className={`grid h-11 flex-1 place-items-center rounded-xl text-[22px] transition active:scale-95 ${on ? 'bg-accent/15 ring-2 ring-accent' : value ? 'opacity-45' : 'bg-fill'}`}>
            {f}
          </button>
        )
      })}
    </div>
  )
}
