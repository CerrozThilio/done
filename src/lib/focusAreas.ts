import { useMemo } from 'react'
import { useCategories, useProfile } from './queries'
import type { Category } from './types'

/** Mehr Bereiche auf einmal sind kein Fokus mehr (die Datenbank prüft das auch) */
export const MAX_FOCUS = 3

/** Die gewählten Fokus-Bereiche in der gewählten Reihenfolge. Entfernte und ausgeblendete Bereiche fallen heraus. */
export function pickFocusAreas(categories: Category[], ids: string[]): Category[] {
  return ids.map((id) => categories.find((c) => c.id === id && c.show_in_radar)).filter((c): c is Category => Boolean(c))
}

/** Fokus zuerst, sonst bleibt die Reihenfolge, wie sie ist */
export const focusFirst = <T>(list: readonly T[], inFocus: (x: T) => boolean): T[] => [...list].sort((a, b) => Number(inFocus(b)) - Number(inFocus(a)))

/** Ein Tipp auf einen Bereich: abwählen, dazunehmen oder den ältesten ersetzen */
export const toggleFocus = (ids: string[], id: string): string[] => (ids.includes(id) ? ids.filter((x) => x !== id) : [...ids, id].slice(-MAX_FOCUS))

export function useFocusAreas(): Category[] {
  const ids = useProfile().data?.focus_category_ids
  const categories = useCategories().data
  return useMemo(() => pickFocusAreas(categories ?? [], ids ?? []), [categories, ids])
}
