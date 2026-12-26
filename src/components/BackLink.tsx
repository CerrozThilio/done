import { Link, useLocation } from 'react-router-dom'
import { ChevronLeft } from 'lucide-react'
import { MorphLink } from './Morph'

/** Zurück dorthin, wo man herkam: von Heute aus nach Heute, sonst zu Fortschritt */
export function BackLink() {
  const today = useLocation().state === 'heute'
  const style = '-ml-1.5 inline-flex items-center gap-0.5 text-[17px] text-accent'
  return today
    ? <MorphLink morph="detail-close" to="/" className={style}><ChevronLeft size={24} />Heute</MorphLink>
    : <Link to="/fortschritt" className={style}><ChevronLeft size={24} />Fortschritt</Link>
}
