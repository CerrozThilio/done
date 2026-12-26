import { addTransitionType, startTransition, useLayoutEffect, ViewTransition, type ComponentProps, type MouseEvent, type ReactNode } from 'react'
import { Link, useNavigate } from 'react-router-dom'

/**
 * Übergang zwischen Heute und den Ansichten hinter Level, Serie und Rad.
 * Nur Links mit `morph` lösen ihn aus, jede andere Navigation bleibt wie sie ist.
 * Browser ohne View Transitions wechseln einfach direkt. Die Bewegung selbst steht in transitions.css.
 */
type Direction = 'detail-open' | 'detail-close'

const only = (open: string, close: string) => ({ 'detail-open': open, 'detail-close': close, default: 'none' })
const SHARE = only('morph', 'morph')
const ENTER = only('page-in', 'page-back')
const EXIT = only('page-out', 'page-leave')

/** Ein Element, das auf beiden Seiten vorkommt und vom einen Platz zum anderen wächst. Der Name ist je Seite einmalig. */
export function Shared({ name, children }: { name: 'level' | 'flame' | 'streak' | 'wheel'; children: ReactNode }) {
  return <ViewTransition name={`status-${name}`} default="none" share={SHARE}>{children}</ViewTransition>
}

/** Während der Bewegung nimmt der Browser keine Berührung an. Wer schon weitertippt, soll nicht warten: gleich ans Ende springen. */
function finishTransition() {
  for (const a of document.getAnimations()) {
    const effect = a.effect
    if (effect instanceof KeyframeEffect && effect.pseudoElement?.startsWith('::view-transition') && Number.isFinite(effect.getComputedTiming().endTime)) a.finish()
  }
}

/** Hülle um eine ganze Seite. Braucht einen eigenen key je Route, sonst sieht React nur ein Update. */
export function PageMotion({ children }: { children: ReactNode }) {
  // Layout-Effekt, weil normale Effekte erst nach dem Übergang laufen
  useLayoutEffect(() => {
    window.addEventListener('pointerdown', finishTransition)
    return () => window.removeEventListener('pointerdown', finishTransition)
  }, [])
  return <ViewTransition default="none" enter={ENTER} exit={EXIT}>{children}</ViewTransition>
}

export function MorphLink({ morph, onClick, ...props }: ComponentProps<typeof Link> & { morph: Direction }) {
  const navigate = useNavigate()
  return (
    <Link
      {...props}
      onClick={(e: MouseEvent<HTMLAnchorElement>) => {
        onClick?.(e)
        // Neuer Tab, mittlere Maustaste usw. macht der Browser selbst
        if (e.defaultPrevented || e.button !== 0 || e.metaKey || e.ctrlKey || e.shiftKey || e.altKey) return
        e.preventDefault()
        startTransition(() => {
          addTransitionType(morph)
          navigate(props.to, { state: props.state })
        })
      }}
    />
  )
}
