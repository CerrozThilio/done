import type { Difficulty } from './xp'
import type { Recurrence } from './schedule'

export interface Starter {
  title: string
  difficulty: Difficulty
  recurrence: Recurrence
  weekdays?: number[]
}

/**
 * Erste Schritte je Lebensbereich. Der erste Vorschlag ist immer klein genug für heute,
 * damit im Onboarding ein echter erster Haken möglich ist.
 */
const BY_NAME: Record<string, Starter[]> = {
  Gesundheit: [
    { title: 'Ein großes Glas Wasser trinken', difficulty: 'easy', recurrence: 'daily' },
    { title: '20 Minuten spazieren gehen', difficulty: 'medium', recurrence: 'daily' },
    { title: 'Vorsorgetermin vereinbaren', difficulty: 'medium', recurrence: 'none' },
  ],
  Sport: [
    { title: '10 Minuten dehnen', difficulty: 'easy', recurrence: 'daily' },
    { title: 'Training', difficulty: 'medium', recurrence: 'weekly', weekdays: [1, 4] },
    { title: '30 Minuten laufen', difficulty: 'hard', recurrence: 'weekly', weekdays: [6] },
  ],
  Arbeit: [
    { title: 'Die wichtigste Aufgabe des Tages festlegen', difficulty: 'easy', recurrence: 'weekly', weekdays: [1, 2, 3, 4, 5] },
    { title: 'Eine Stunde Fokuszeit ohne Handy', difficulty: 'hard', recurrence: 'weekly', weekdays: [1, 2, 3, 4, 5] },
    { title: 'Posteingang aufräumen', difficulty: 'medium', recurrence: 'weekly', weekdays: [5] },
  ],
  Finanzen: [
    { title: 'Kontostand checken', difficulty: 'easy', recurrence: 'none' },
    { title: 'Ausgaben der Woche durchsehen', difficulty: 'medium', recurrence: 'weekly', weekdays: [7] },
    { title: 'Ein Abo kündigen, das ich nicht brauche', difficulty: 'medium', recurrence: 'none' },
  ],
  Partner: [
    { title: 'Fragen, wie der Tag war, und wirklich zuhören', difficulty: 'easy', recurrence: 'daily' },
    { title: 'Einen gemeinsamen Abend planen', difficulty: 'medium', recurrence: 'none' },
    { title: 'Eine kleine Überraschung', difficulty: 'easy', recurrence: 'weekly', weekdays: [5] },
  ],
  'Freunde & Familie': [
    { title: 'Einer Person schreiben, die mir wichtig ist', difficulty: 'easy', recurrence: 'none' },
    { title: 'Familie anrufen', difficulty: 'medium', recurrence: 'weekly', weekdays: [7] },
    { title: 'Ein Treffen mit Freund*innen ausmachen', difficulty: 'medium', recurrence: 'none' },
  ],
  Hobbys: [
    { title: '10 Seiten lesen', difficulty: 'easy', recurrence: 'daily' },
    { title: '30 Minuten für mein Hobby', difficulty: 'medium', recurrence: 'weekly', weekdays: [3, 6] },
    { title: 'Etwas Neues ausprobieren', difficulty: 'medium', recurrence: 'none' },
  ],
  'Self-Care': [
    { title: 'Fünf Minuten bewusst durchatmen', difficulty: 'easy', recurrence: 'daily' },
    { title: 'Handy um 22 Uhr weglegen', difficulty: 'medium', recurrence: 'daily' },
    { title: 'Etwas Schönes nur für mich planen', difficulty: 'easy', recurrence: 'none' },
  ],
  Zuhause: [
    { title: '5 Minuten aufräumen', difficulty: 'easy', recurrence: 'daily' },
    { title: 'Wäsche waschen', difficulty: 'medium', recurrence: 'weekly', weekdays: [3] },
    { title: 'Eine Schublade ausmisten', difficulty: 'medium', recurrence: 'none' },
  ],
}

export function startersFor(categoryName: string): Starter[] {
  return BY_NAME[categoryName] ?? [
    { title: `Ersten kleinen Schritt für ${categoryName} festlegen`, difficulty: 'easy', recurrence: 'none' },
    { title: `15 Minuten für ${categoryName}`, difficulty: 'medium', recurrence: 'daily' },
  ]
}

/** Vorschlag für Fokusbereiche: die mit der niedrigsten Zufriedenheit (bei Gleichstand Reihenfolge) */
export function suggestFocus(scores: { id: string; score: number }[], n = 2): string[] {
  return [...scores]
    .map((s, i) => ({ ...s, i }))
    .sort((a, b) => a.score - b.score || a.i - b.i)
    .slice(0, n)
    .map((s) => s.id)
}

/** Erinnerungs-Uhrzeiten als feste Liste (statt <input type="time">, das je nach Gerät AM/PM zeigt) */
export function timeSlots(fromHour: number, toHour: number): string[] {
  const out: string[] = []
  for (let h = fromHour; h <= toHour; h++) {
    for (const m of [0, 30]) {
      if (h === toHour && m > 0) break
      out.push(`${String(h).padStart(2, '0')}:${String(m).padStart(2, '0')}`)
    }
  }
  return out
}
