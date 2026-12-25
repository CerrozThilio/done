import { useLayoutEffect } from 'react'
import { useLocation, useNavigationType } from 'react-router-dom'

/**
 * Jede neu geöffnete Seite beginnt oben. Ohne das bliebe die Scrollposition der vorigen Seite stehen,
 * weil alle Seiten im selben Dokument scrollen.
 * Ausnahmen: Zurück/Vor (der Browser stellt die alte Position wieder her) und Links mit Sprungziel (#).
 */
export function ScrollToTop() {
  const { pathname, hash } = useLocation()
  const type = useNavigationType()
  // Layout-Effekt: vor dem Zeichnen und bevor eine Seite selbst scrollt (z. B. der Kalender zu „jetzt“)
  useLayoutEffect(() => {
    if (type !== 'POP' && !hash) window.scrollTo(0, 0)
    // Nur beim Seitenwechsel, nicht bei Filtern oder Reitern innerhalb einer Seite
    // oxlint-disable-next-line react-hooks/exhaustive-deps
  }, [pathname])
  return null
}
