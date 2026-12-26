import { useState } from 'react'
import { Link } from 'react-router-dom'
import { Heart, Play, X } from 'lucide-react'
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

/** Titelbild des Rückblicks: ein Tipp, und der Film läuft */
export function RecapCover({ week, count, onDismiss }: { week: string; count: number; onDismiss?: () => void }) {
  return (
    <div className="relative overflow-hidden rounded-[22px] bg-[#ff7a3d] text-[#17130e]">
      <Link to={`/rueckblick/film?woche=${week}`} className="flex items-center gap-3.5 p-4 pr-11 transition active:scale-[0.99]">
        <span className="grid h-12 w-12 shrink-0 place-items-center rounded-full bg-[#17130e] text-[#ff7a3d]"><Play size={21} fill="currentColor" className="ml-1" /></span>
        <span className="min-w-0">
          <span className="font-display block text-[21px] font-semibold leading-tight">Deine Woche als Film</span>
          <span className="mt-0.5 block text-[14px] font-medium leading-snug">{count ? `${count} ${count === 1 ? 'Sache' : 'Sachen'} und ein Ausblick` : 'Mit Ausblick'}</span>
        </span>
      </Link>
      {onDismiss && <button className="absolute right-1 top-1 grid h-11 w-11 place-items-center" aria-label="Ausblenden" onClick={onDismiss}><X size={18} strokeWidth={2.5} /></button>}
    </div>
  )
}

/** Einladung zum Rückblick, nur sonntags und montags */
export function ReviewCard({ week, count }: { week: string; count: number }) {
  const [gone, setGone] = useState(false)
  if (gone) return null
  return <RecapCover week={week} count={count} onDismiss={() => { localStorage.setItem(REVIEW_DISMISSED_KEY, week); setGone(true) }} />
}
