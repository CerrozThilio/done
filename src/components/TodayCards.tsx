import { useState } from 'react'
import { Link } from 'react-router-dom'
import { ChevronRight, Heart, Sofa, X } from 'lucide-react'
import { useMarkThanksSeen, useNewThanks } from '../lib/queries'
import { REVIEW_DISMISSED_KEY } from '../lib/week'

/** Jemand sagt Danke. Bleibt stehen, bis es gesehen und geschlossen wurde. */
export function ThanksCard() {
  const thanks = useNewThanks()
  const seen = useMarkThanksSeen()
  const list = thanks.data ?? []
  if (!list.length) return null
  const names = [...new Set(list.map((t) => t.from_name ?? 'Jemand'))]
  const titles = [...new Set(list.map((t) => `„${t.task_title}“`))]
  const who = names.length > 2 ? `${names[0]} und ${names.length - 1} weitere sagen` : names.length === 2 ? `${names[0]} und ${names[1]} sagen` : `${names[0]} sagt`
  const what = titles.length > 2 ? `${titles[0]} und ${titles.length - 1} weitere Dinge` : titles.join(' und ')
  return (
    <div className="card flex items-center gap-3 py-3" role="status">
      <span className="grid h-9 w-9 shrink-0 place-items-center rounded-full bg-[#ff2d55]/15 text-[#ff2d55]"><Heart size={18} fill="currentColor" /></span>
      <p className="min-w-0 flex-1 text-[15px] leading-snug [overflow-wrap:anywhere]">{who} Danke für {what}.</p>
      <button className="btn-icon h-8 w-8 shrink-0 text-muted" aria-label="Schließen" disabled={seen.isPending} onClick={() => seen.mutate()}><X size={15} strokeWidth={2.5} /></button>
    </div>
  )
}

/** Einladung zum Rückblick, nur sonntags und montags */
export function ReviewCard({ week, count }: { week: string; count: number }) {
  const [gone, setGone] = useState(false)
  if (gone) return null
  return (
    <div className="card flex items-center gap-3 py-3">
      <span className="grid h-9 w-9 shrink-0 place-items-center rounded-full bg-fill text-accent"><Sofa size={18} /></span>
      <Link to={`/rueckblick?woche=${week}`} className="min-w-0 flex-1 text-[15px] leading-snug">
        <b>Deine Woche:</b> {count} {count === 1 ? 'Sache' : 'Sachen'} erledigt. Magst du kurz zurückschauen?
      </Link>
      <ChevronRight size={18} className="shrink-0 text-muted" />
      <button className="btn-icon h-8 w-8 shrink-0 text-muted" aria-label="Ausblenden" onClick={() => { localStorage.setItem(REVIEW_DISMISSED_KEY, week); setGone(true) }}><X size={15} strokeWidth={2.5} /></button>
    </div>
  )
}
