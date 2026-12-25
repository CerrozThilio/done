import { Link, useLocation } from 'react-router-dom'
import { ChevronLeft } from 'lucide-react'

/** Zurück dorthin, wo man herkam: von Heute aus nach Heute, sonst zu Fortschritt */
export function BackLink() {
  const today = useLocation().state === 'heute'
  return (
    <Link to={today ? '/' : '/fortschritt'} className="-ml-1.5 inline-flex items-center gap-0.5 text-[17px] text-accent">
      <ChevronLeft size={24} />{today ? 'Heute' : 'Fortschritt'}
    </Link>
  )
}
