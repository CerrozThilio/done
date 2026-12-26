import { describe, expect, it } from 'vitest'
import { bestWeekday, standoutWeekday, standoutWindow, statsBasis, weekdayRows, type Stats } from './progress'

/** 30 Tage bis Mittwoch, 16.12.2026. dates: je Eintrag eine erledigte Aufgabe */
function stats(dates: string[], { prev = 0, from = '2026-11-17', days = 30 } = {}): Stats {
  const inRange = dates.filter((d) => d >= from)
  const per = new Map<string, number>()
  for (const d of dates) per.set(d, (per.get(d) ?? 0) + 1)
  const dow = (d: string) => new Date(d + 'T12:00:00').getDay() || 7
  return {
    range: { from, to: '2026-12-16', days },
    totals: { tasks: inRange.length, xp: inRange.length * 10, active_days: new Set(inRange).size, prev_tasks: prev, prev_xp: prev * 10 },
    by_weekday: [1, 2, 3, 4, 5, 6, 7].map((w) => ({ dow: w, tasks: inRange.filter((d) => dow(d) === w).length, xp: 0, days: Math.ceil(days / 7) })),
    by_hour: Array.from({ length: 24 }, (_, hour) => ({ hour, tasks: hour === 8 ? inRange.length : 0 })),
    daily: [...per].sort().map(([date, tasks]) => ({ date, tasks, xp: tasks * 10 })),
    weekly: [{ week: '2026-12-07', tasks: 0, xp: 0 }, { week: '2026-12-14', tasks: 0, xp: 0 }],
  } as unknown as Stats
}
const day = (n: number) => { const d = new Date(2026, 11, 16 - n, 12); return `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, '0')}-${String(d.getDate()).padStart(2, '0')}` }
const daily = (n: number) => Array.from({ length: n }, (_, i) => day(i))

describe('Statistik behauptet nur, was die Daten hergeben', () => {
  it('zeigt am ersten Tag weder Muster noch Vergleich', () => {
    expect(statsBasis(stats([day(0)]), day(0))).toMatchObject({ days: 1, compare: false, compareWeek: false, weekdays: false, hours: false, areas: false })
  })
  it('vergleicht nicht mit einer Zeit, in der es das Konto kaum gab', () => {
    // 36 Tage alt: Der Zeitraum davor bestünde nur aus sechs Tagen
    const b = statsBasis(stats(daily(36), { prev: 6 }), day(35))
    expect(b).toMatchObject({ compare: false, days: 30, weekdays: true, hours: true, areas: true, compareWeek: true })
  })
  it('vergleicht auch nicht, wenn das Konto da war, aber erst spät genutzt wurde', () => {
    expect(statsBasis(stats(daily(40), { prev: 10 }), '2026-01-01').compare).toBe(false)
    expect(statsBasis(stats(daily(60), { prev: 30 }), '2026-01-01').compare).toBe(true)
  })
  it('braucht für einen Vergleich genug Aufgaben davor', () => {
    expect(statsBasis(stats([...daily(30), day(59)], { prev: 1 }), '2026-01-01').compare).toBe(false)
  })
  it('leitet aus einer Woche keinen starken Wochentag ab', () => {
    const b = statsBasis(stats([...daily(60), ...daily(7)], { prev: 7, from: day(6), days: 7 }), '2026-01-01')
    expect(b).toMatchObject({ weekdays: false, hours: true, compare: true })
  })
  it('nennt einen Tag oder eine Uhrzeit nur, wenn sie sich klar abheben', () => {
    const rows = (n: number[]) => n.map((tasks, i) => ({ dow: i + 1, tasks, xp: 0, days: 4 }))
    expect(standoutWeekday(rows([6, 6, 7, 6, 6, 6, 6]))).toBeNull()
    expect(standoutWeekday(rows([6, 6, 9, 6, 6, 6, 6]))?.dow).toBe(3)
    const hours = (at: (h: number) => number) => Array.from({ length: 24 }, (_, hour) => ({ hour, tasks: at(hour) }))
    expect(standoutWindow(hours(() => 1))).toBeNull()
    expect(standoutWindow(hours((h) => (h === 8 ? 10 : 1)))?.from).toBe(7)
  })
  it('rechnet den Schnitt pro Wochentag erst ab dem Start', () => {
    const s = stats([day(0), day(7), day(14)])
    const { from } = statsBasis(s, day(14))
    expect(from).toBe(day(14))
    expect(bestWeekday(weekdayRows(s, from))).toMatchObject({ dow: 3, avg: 1 })
  })
})
