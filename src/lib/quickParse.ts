import { addDays, isoWeekday, toDateKey, WEEKDAY_SHORT, type IntervalUnit, type Recurrence } from './schedule'

export interface QuickPlan {
  /** Titel ohne die Zeitangabe */
  title: string
  label: string
  /** Fehlt, wenn nur eine Uhrzeit erkannt wurde */
  recurrence?: Recurrence
  weekdays?: number[]
  due_date?: string
  interval_count?: number
  interval_unit?: IntervalUnit
  /** Minuten seit Mitternacht */
  time?: number
}

const DAYS = ['montag', 'dienstag', 'mittwoch', 'donnerstag', 'freitag', 'samstag', 'sonntag']
const DAY = `(?:${DAYS.join('|')}|sonnabend)`
const NUMBERS: Record<string, number> = { zwei: 2, drei: 3, vier: 4, fünf: 5, sechs: 6, acht: 8, zehn: 10, zwölf: 12 }
const dayNumber = (word: string) => (word.toLowerCase() === 'sonnabend' ? 6 : DAYS.indexOf(word.toLowerCase()) + 1)
// \b kennt keine Umlaute, daher eigene Wortgrenzen
const re = (source: string) => new RegExp(`(?<![\\p{L}\\d])(?:${source})(?![\\p{L}\\d])`, 'iu')

type Rule = [RegExp, (m: RegExpMatchArray, now: Date) => Omit<QuickPlan, 'title'> | null]

const once = (label: string, d: Date) => ({ label, recurrence: 'none' as const, due_date: toDateKey(d) })
const every = (n: number, unit: IntervalUnit, label: string, now: Date) =>
  ({ label, recurrence: 'interval' as const, interval_count: n, interval_unit: unit, due_date: toDateKey(now) })

const RULES: Rule[] = [
  [re(`alle\\s+(\\d{1,3}|${Object.keys(NUMBERS).join('|')})\\s+(tage?|wochen?|monate?)`), (m, now) => {
    const n = NUMBERS[m[1].toLowerCase()] ?? Number(m[1])
    if (n < 1 || n > 365) return null
    const u = m[2].toLowerCase()
    const [unit, word] = u.startsWith('t') ? ['day', 'Tage'] as const : u.startsWith('w') ? ['week', 'Wochen'] as const : ['month', 'Monate'] as const
    return every(n, unit, `Alle ${n} ${word}`, now)
  }],
  [re('täglich|jeden\\s+(?:tag|morgen|abend)'), () => ({ label: 'Täglich', recurrence: 'daily' })],
  [re('werktags'), () => ({ label: 'Mo bis Fr', recurrence: 'weekly', weekdays: [1, 2, 3, 4, 5] })],
  [re(`(?:jeden|immer)\\s+(${DAY})(?:\\s*(?:,|und|&)\\s*(${DAY}))?`), (m) => {
    const weekdays = [m[1], m[2]].filter(Boolean).map(dayNumber).sort()
    return { label: `Jede Woche ${weekdays.map((d) => WEEKDAY_SHORT[d - 1]).join(', ')}`, recurrence: 'weekly', weekdays }
  }],
  [re('wöchentlich|jede\\s+woche'), (_, now) => ({ label: `Jede Woche ${WEEKDAY_SHORT[isoWeekday(now) - 1]}`, recurrence: 'weekly', weekdays: [isoWeekday(now)] })],
  [re('monatlich|jeden\\s+monat'), (_, now) => every(1, 'month', 'Monatlich', now)],
  [re('jährlich|jedes\\s+jahr'), (_, now) => every(12, 'month', 'Jährlich', now)],
  [re('(?:bis\\s+)?übermorgen'), (_, now) => once('Übermorgen', addDays(now, 2))],
  [re('(?:bis\\s+)?heute'), (_, now) => once('Heute', now)],
  // „Guten Morgen“ und „am Morgen“ meinen die Tageszeit
  [/(?<![\p{L}\d])(?<!(?:guten|am|jeden)\s)(?:bis\s+)?morgen(?![\p{L}\d])/iu, (_, now) => once('Morgen', addDays(now, 1))],
  [re('(?:am|dieses)\\s+wochenende'), (_, now) => once('Wochenende', addDays(now, (6 - isoWeekday(now) + 7) % 7))],
  [re('nächste\\s+woche'), (_, now) => once('Nächste Woche', addDays(now, 8 - isoWeekday(now)))],
  [/(?<![\p{L}\d.])(?:am\s+|bis\s+)?(\d{1,2})\.(\d{1,2})\.(\d{4})?(?!\d)/iu, (m, now) => {
    const make = (y: number) => new Date(y, Number(m[2]) - 1, Number(m[1]))
    let d = make(m[3] ? Number(m[3]) : now.getFullYear())
    if (d.getMonth() !== Number(m[2]) - 1) return null // z. B. 31.2.
    if (!m[3] && toDateKey(d) < toDateKey(now)) d = make(now.getFullYear() + 1)
    return once(d.toLocaleDateString('de-DE', { day: 'numeric', month: 'long' }), d)
  }],
  [re(`(?:am|bis|nächsten|bis\\s+zum)\\s+(${DAY})`), (m, now) => {
    const wd = dayNumber(m[1])
    return once(DAYS[wd - 1][0].toUpperCase() + DAYS[wd - 1].slice(1), addDays(now, ((wd - isoWeekday(now) + 6) % 7) + 1))
  }],
]

// „um 14 Uhr“, „14:30“, „14.30 Uhr“, „um 7“. Eine nackte Zahl ist keine Uhrzeit.
const TIME = /(?<![\p{L}\d.:])(?:um\s+(\d{1,2})(?:[:.](\d{2}))?(?:\s*uhr)?|(?:ab\s+)?(\d{1,2})(?:[:.](\d{2}))?\s*uhr|(\d{1,2}):(\d{2}))(?![\p{L}\d:]|[.,]\d|\s*(?:€|%|euro|prozent|kilo|kg))/iu

const clean = (s: string) => s.replace(/\s+/g, ' ').replace(/^[\s,:-]+|[\s,:-]+$/g, '')
const upper = (s: string) => s[0].toUpperCase() + s.slice(1)

function parseClock(input: string): { rest: string; time: number } | null {
  const m = input.match(TIME)
  if (!m) return null
  const h = Number(m[1] ?? m[3] ?? m[5]), min = Number(m[2] ?? m[4] ?? m[6] ?? 0)
  if (h > 23 || min > 59) return null
  return { rest: clean(input.slice(0, m.index) + ' ' + input.slice(m.index! + m[0].length)), time: h * 60 + min }
}

/** Erkennt Rhythmus, Datum und Uhrzeit im Titel, z. B. „Zahnarzt morgen um 14 Uhr“. Sonst null. */
export function quickParse(input: string, now = new Date()): QuickPlan | null {
  const clock = parseClock(input)
  if (!clock) return parseDay(input, now)
  const label = `${String(Math.floor(clock.time / 60)).padStart(2, '0')}:${String(clock.time % 60).padStart(2, '0')}`
  const day = parseDay(clock.rest, now)
  if (day) return { ...day, label: `${day.label}, ${label}`, time: clock.time }
  return clock.rest ? { title: upper(clock.rest), label: `${label} Uhr`, time: clock.time } : null
}

/** Erkennt eine Zeitangabe im Titel, z. B. „Müll rausbringen jeden Dienstag“. Sonst null. */
function parseDay(input: string, now: Date): QuickPlan | null {
  for (const [pattern, build] of RULES) {
    const m = input.match(pattern)
    if (!m) continue
    const plan = build(m, now)
    const title = clean(input.slice(0, m.index) + ' ' + input.slice(m.index! + m[0].length))
    if (!plan || !title) continue
    return { ...plan, title: upper(title) }
  }
  return null
}
