import { addDays, isoWeekday, startOfWeek, toDateKey } from './schedule'

/** Sonntags geht es um diese Woche, montags noch um die letzte. An anderen Tagen lädt Heute nicht zum Rückblick ein. */
export function reviewWeek(now: Date): string | null {
  const wd = isoWeekday(now)
  if (wd === 7) return toDateKey(startOfWeek(now))
  if (wd === 1) return toDateKey(addDays(startOfWeek(now), -7))
  return null
}

export const REVIEW_DISMISSED_KEY = 'done:review-dismissed'
export const reviewDismissed = (week: string) => localStorage.getItem(REVIEW_DISMISSED_KEY) === week

const DAY = { day: 'numeric', month: 'long' } as const
export function weekLabel(monday: Date): string {
  const sunday = addDays(monday, 6)
  const from = monday.getMonth() === sunday.getMonth() ? `${monday.getDate()}.` : monday.toLocaleDateString('de-DE', DAY)
  return `${from} bis ${sunday.toLocaleDateString('de-DE', DAY)}`
}
