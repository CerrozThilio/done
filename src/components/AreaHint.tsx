import { useState } from 'react'
import { Link } from 'react-router-dom'
import { ChevronRight, Mountain, Smile, X } from 'lucide-react'
import { FEELING_HINT_KEY, isoWeekKey, levelName, monthKey, QUIET_HINT_KEY } from '../lib/areas'
import type { Category } from '../lib/types'

export type AreaHintKind =
  | { kind: 'near'; cat: Category; level: number; left: number }
  | { kind: 'feeling' }
  | { kind: 'quiet'; cat: Category }
  /** Fokus-Bereich, für den noch nichts geplant ist */
  | { kind: 'focus'; cat: Category }

/** Der eine Hinweis-Platz auf Heute, für Stufen: naher Aufstieg, Gefühls-Check im Monat, sanfte Einladung pro Woche */
export function AreaHint({ hint }: { hint: AreaHintKind }) {
  const [gone, setGone] = useState(false)
  if (gone) return null
  const dismiss = (key: string, value: string) => () => { localStorage.setItem(key, value); setGone(true) }

  if (hint.kind === 'near') {
    return (
      <Link to={`/fortschritt/bereich/${hint.cat.id}`} className="card flex items-center gap-3 py-3 transition active:scale-[0.99]">
        <span className="grid h-9 w-9 shrink-0 place-items-center rounded-full text-white" style={{ background: hint.cat.color }}><Mountain size={18} /></span>
        <span className="min-w-0 flex-1 text-[15px] leading-snug">
          {hint.left === 0 ? 'Eine weitere Woche mit Wochenziel bringt' : hint.left === 1 ? 'Noch 1 Erledigung diese Woche bringt' : `Noch ${hint.left} Erledigungen diese Woche bringen`} dich bei <b>{hint.cat.name}</b> auf Stufe {hint.level} · {levelName(hint.level)}.
        </span>
        <ChevronRight size={18} className="shrink-0 text-muted" />
      </Link>
    )
  }
  const { icon, text, to, key, value } = hint.kind === 'feeling'
    ? { icon: <Smile size={18} />, text: <>Wie zufrieden bist du gerade mit deinen Bereichen?</>, to: '/fortschritt?gefuehl=1', key: FEELING_HINT_KEY, value: monthKey() }
    : { icon: <span className="h-2.5 w-2.5 rounded-full" style={{ background: hint.cat.color }} />, text: hint.kind === 'focus' ? <><b>{hint.cat.name}</b> ist dein Fokus, geplant ist dafür noch nichts. Magst du dich umsehen?</> : <><b>{hint.cat.name}</b> war zuletzt eher ruhig. Vielleicht lohnt sich ein Blick?</>, to: `/entdecken?bereich=${encodeURIComponent(hint.cat.name)}`, key: QUIET_HINT_KEY, value: isoWeekKey() }
  return (
    <div className="card flex items-center gap-3 py-3">
      <span className="grid h-9 w-9 shrink-0 place-items-center rounded-full bg-fill text-accent">{icon}</span>
      <Link to={to} onClick={() => localStorage.setItem(key, value)} className="min-w-0 flex-1 text-[15px] leading-snug">{text}</Link>
      <button onClick={dismiss(key, value)} className="btn-icon h-8 w-8 shrink-0 text-muted" aria-label="Ausblenden"><X size={15} strokeWidth={2.5} /></button>
    </div>
  )
}
