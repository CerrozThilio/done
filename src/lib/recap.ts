import { goalProgress, formatAmount, nextStep } from './goals'
import { planDay, formatTime } from './dayplan'
import { isMine, plannedDate } from './plan'
import { WEEKDAY_LONG } from './progress'
import { addDays, fromDateKey, isoWeekday, toDateKey, WEEKDAY_SHORT } from './schedule'
import type { Category, Completion, Goal, Group, GroupMember, Task, TaskSlot } from './types'

/** Der Wochenrückblick als Film: hier entsteht, was er erzählt. Alles gezählt, nichts gedeutet. */

export type WeekKind = 'uhrwerk' | 'feuerwerk' | 'berg' | 'lagerfeuer' | 'mosaik' | 'fundament' | 'spaziergang'

/** Eine erledigte Sache. In der Gruppe auch die der anderen, die sieht man nur in der gemeinsamen Szene. */
export interface Dot { id: string; task: string; day: number; area: string | null; color: string; hard: boolean; mine: boolean; group: string | null }

export interface AreaCount { id: string; name: string; color: string; count: number }

export interface Recap {
  count: number
  /** Mo bis So */
  perDay: number[]
  activeDays: number
  bestDay: { index: number; count: number } | null
  /** Wie viele mehr als in der Woche davor. Weniger wird nicht erwähnt. */
  more: number | null
  /** Was am häufigsten vorkam, höchstens fünf */
  top: { id: string; title: string; count: number }[]
  /** Schwere Aufgaben, jede einmal */
  big: { id: string; title: string }[]
  areas: AreaCount[]
  together: { id: string; name: string; who: string[]; count: number; mine: number } | null
  kind: { id: WeekKind; name: string; line: string } | null
  dots: Dot[]
}

export type Titles = Map<string, Pick<Task, 'id' | 'title' | 'difficulty'>>

export interface RecapInput {
  /** Montag */
  week: string
  uid: string
  /** Diese Woche und die davor, auch die der anderen aus meinen Gruppen */
  completions: Completion[]
  titles: Titles
  categories: Category[]
  groups: Group[]
  members: GroupMember[]
}

const NO_AREA = '#8a8178'
/** Darunter ergibt sich weder ein Muster noch eine Form */
const KIND_MIN = 5

export function buildRecap({ week, uid, completions, titles, categories, groups, members }: RecapInput): Recap {
  const monday = fromDateKey(week)
  const end = toDateKey(addDays(monday, 6))
  const before = toDateKey(addDays(monday, -7))
  const all = completions.filter((c) => c.completed_on >= week && c.completed_on <= end)
    .sort((a, b) => a.completed_on.localeCompare(b.completed_on) || a.created_at.localeCompare(b.created_at))
  const mine = all.filter((c) => c.user_id === uid)
  const count = mine.length
  const catById = new Map(categories.map((c) => [c.id, c]))

  const perDay = [0, 0, 0, 0, 0, 0, 0]
  const perTask = new Map<string, number>()
  const perArea = new Map<string, number>()
  for (const c of mine) {
    perDay[isoWeekday(fromDateKey(c.completed_on)) - 1]++
    perTask.set(c.task_id, (perTask.get(c.task_id) ?? 0) + 1)
    if (c.category_id && catById.has(c.category_id)) perArea.set(c.category_id, (perArea.get(c.category_id) ?? 0) + 1)
  }
  const activeDays = perDay.filter(Boolean).length
  const max = Math.max(...perDay)
  // Nur ein eindeutiger Tag ist „dein Tag“
  const bestDay = max >= 2 && perDay.filter((n) => n === max).length === 1 ? { index: perDay.indexOf(max), count: max } : null

  const previous = completions.filter((c) => c.user_id === uid && c.completed_on >= before && c.completed_on < week).length
  const areas = [...perArea].map(([id, n]) => ({ id, name: catById.get(id)!.name, color: catById.get(id)!.color, count: n }))
    .sort((a, b) => b.count - a.count || a.name.localeCompare(b.name, 'de'))
  const top = [...perTask].filter(([id, n]) => n >= 2 && titles.has(id))
    .map(([id, n]) => ({ id, title: titles.get(id)!.title, count: n }))
    .sort((a, b) => b.count - a.count || a.title.localeCompare(b.title, 'de')).slice(0, 5)
  const isHard = (id: string) => titles.get(id)?.difficulty === 'hard'
  const big = [...perTask.keys()].filter(isHard).map((id) => ({ id, title: titles.get(id)!.title }))

  const together = groups.map((g) => {
    const list = all.filter((c) => c.group_id === g.id)
    const own = list.filter((c) => c.user_id === uid).length
    const others = [...new Set(list.filter((c) => c.user_id !== uid).map((c) => c.user_id))]
    const who = others.map((id) => members.find((m) => m.group_id === g.id && m.user_id === id)?.profiles?.display_name ?? 'jemand')
    return { id: g.id, name: g.name, who, count: list.length, mine: own }
  }).filter((g) => g.mine > 0 && g.who.length > 0).sort((a, b) => b.count - a.count)[0] ?? null

  return {
    count, perDay, activeDays, bestDay, top, big, areas, together,
    more: previous > 0 && count > previous ? count - previous : null,
    kind: weekKind({ count, max, day: perDay.indexOf(max), activeDays, hard: mine.filter((c) => isHard(c.task_id)).length, shared: mine.filter((c) => c.group_id).length, areas }),
    dots: all.filter((c) => c.user_id === uid || c.group_id === together?.id).map((c) => ({
      id: c.id, task: c.task_id, day: isoWeekday(fromDateKey(c.completed_on)) - 1,
      area: c.category_id && catById.has(c.category_id) ? c.category_id : null,
      color: catById.get(c.category_id ?? '')?.color ?? NO_AREA,
      hard: isHard(c.task_id), mine: c.user_id === uid, group: c.group_id,
    })),
  }
}

interface KindFacts { count: number; max: number; day: number; activeDays: number; hard: number; shared: number; areas: AreaCount[] }

/**
 * Welches Bild passt zur Woche? Es beschreibt die Woche, nie den Menschen.
 * Jedes Muster hat eine Schwelle. Es gewinnt, was am deutlichsten darüber liegt.
 */
export function weekKind(f: KindFacts): Recap['kind'] {
  const { count: n } = f
  if (n < KIND_MIN) return null
  const lead = f.areas[0]
  const found: { id: WeekKind; name: string; line: string; score: number }[] = [
    { id: 'feuerwerk', name: 'ein Feuerwerk', score: f.max / n / 0.4, line: `${f.max} von ${n} Sachen allein am ${WEEKDAY_LONG[f.day]}. Das hat geknallt.` },
    { id: 'berg', name: 'eine Bergtour', score: f.hard < 3 ? 0 : f.hard / n / 0.25, line: `${f.hard} große Brocken in einer Woche. Schöne Aussicht von hier oben.` },
    { id: 'lagerfeuer', name: 'ein Lagerfeuer', score: f.shared / n / 0.4, line: `${f.shared} von ${n} Sachen waren für euch alle. Da wird es warm.` },
    { id: 'fundament', name: 'ein Fundament', score: lead ? lead.count / n / 0.6 : 0, line: lead ? `${lead.name} trägt die Woche: ${lead.count} von ${n} Sachen.` : '' },
    { id: 'mosaik', name: 'ein Mosaik', score: f.areas.length / 5, line: `${f.areas.length} Lebensbereiche, viele kleine Stücke, ein Bild.` },
    { id: 'uhrwerk', name: 'ein Uhrwerk', score: f.activeDays / 6, line: f.activeDays === 7 ? 'Jeden einzelnen Tag war etwas dabei. Tick, tack.' : `An ${f.activeDays} von 7 Tagen war etwas dabei. Tick, tack.` },
  ]
  const best = found.reduce((a, b) => (b.score > a.score ? b : a))
  if (best.score < 1) return { id: 'spaziergang', name: 'ein Spaziergang', line: 'Schritt für Schritt, in deinem Tempo.' }
  return { id: best.id, name: best.name, line: best.line }
}

export interface GoalMove { goal: Goal; text: string; progress: number }

/** Ziele, auf die in dieser Woche etwas eingezahlt wurde */
export function goalMoves(goals: Goal[], week: string): GoalMove[] {
  const end = toDateKey(addDays(fromDateKey(week), 6))
  return goals.flatMap((goal) => {
    const mine = goal.entries.filter((e) => e.entry_date >= week && e.entry_date <= end)
    if (!mine.length) return []
    const text = goal.kind === 'sum' ? `+${formatAmount(mine.reduce((s, e) => s + e.value, 0), goal.unit)}` : formatAmount(mine[0].value, goal.unit)
    return [{ goal, text, progress: goalProgress(goal) }]
  })
}

// ---------- Ausblick ----------

export interface OutlookItem { id: string; title: string; day: number; time: string | null; color: string }
export interface Outlook {
  week: string
  /** Mo bis So, wie viel ansteht. Vergangene Tage: 0 */
  perDay: number[]
  colors: string[][]
  count: number
  /** Was nicht jeden Tag dran ist: Einmaliges zuerst, dann nach Tag */
  highlights: OutlookItem[]
  more: number
  daily: number
  /** Ein Tag, an dem nichts außer Täglichem steht. Wochenende zuerst. */
  openDay: number | null
}

export interface OutlookInput { week: string; uid: string; today: string; tasks: Task[]; completions: Completion[]; doneOneOff: Set<string>; slots: TaskSlot[]; categories: Category[] }

const HIGHLIGHTS = 4

/** Was in der Woche nach dem Rückblick ansteht. Läuft sie schon, zählt sie ab heute. */
export function buildOutlook({ week, uid, today, tasks, completions, doneOneOff, slots, categories }: OutlookInput): Outlook {
  const monday = addDays(fromDateKey(week), 7)
  const color = new Map(categories.map((c) => [c.id, c.color]))
  const colors: string[][] = [[], [], [], [], [], [], []]
  const special = [0, 0, 0, 0, 0, 0, 0]
  const seen = new Map<string, OutlookItem & { once: boolean }>()
  const daily = new Set<string>()
  const keys = colors.map((_, i) => toDateKey(addDays(monday, i)))
  keys.forEach((key, day) => {
    if (key < today) return
    const { timed, untimed } = planDay(tasks, completions, doneOneOff, slots, key, today, uid)
    // Ohne Datum ließe sich an jedem Tag einplanen, es steht aber an keinem an
    const dated = untimed.filter(({ task: t }) => t.recurrence !== 'none' || t.due_date || plannedDate(t, today) === key)
    for (const { task: t, doneToday, ...rest } of [...timed, ...dated]) {
      if (doneToday) continue
      const c = color.get(t.category_id ?? '') ?? NO_AREA
      colors[day].push(c)
      if (t.recurrence === 'daily' || (t.recurrence === 'weekly' && t.weekdays.length === 7)) { daily.add(t.id); continue }
      special[day]++
      const time = 'slot' in rest ? formatTime((rest as { slot: { start_min: number } }).slot.start_min) : null
      if (!seen.has(t.id)) seen.set(t.id, { id: t.id, title: t.title, day, time, color: c, once: t.recurrence === 'none' || t.recurrence === 'interval' })
    }
  })
  const picked = [...seen.values()].sort((a, b) => Number(b.once) - Number(a.once) || a.day - b.day).slice(0, HIGHLIGHTS)
  const planned = special.some(Boolean)
  const openDay = planned ? [5, 6, 0, 1, 2, 3, 4].find((d) => keys[d] >= today && special[d] === 0) ?? null : null
  return {
    week: toDateKey(monday), colors, perDay: colors.map((c) => c.length), count: colors.flat().length, daily: daily.size, openDay,
    highlights: picked.sort((a, b) => a.day - b.day || (a.time ?? '99').localeCompare(b.time ?? '99')).map(({ id, title, day, time, color: c }) => ({ id, title, day, time, color: c })),
    more: seen.size - picked.length,
  }
}

export interface Chance { key: 'target' | 'goal' | 'quiet' | 'undated' | 'open'; title: string; text: string; to: string; color: string }

/**
 * Wo noch Platz ist. Done ist kein Coach: Konkret wird es nur bei selbst gesetzten Zielen,
 * alles andere ist eine Einladung zum Hinsehen. Höchstens drei, von jeder Sorte eine.
 */
export function findChances(recap: Recap, outlook: Outlook, { uid, tasks, doneOneOff, goals, categories, libraryAreas, focus = [], running }: {
  uid: string; tasks: Task[]; doneOneOff: Set<string>; goals: Goal[]; categories: Category[]; libraryAreas: Set<string>; focus?: Category[]
  /** Der Ausblick gilt der Woche, die schon läuft */
  running: boolean
}): Chance[] {
  const out: Chance[] = []
  const inWeek = new Map(recap.areas.map((a) => [a.id, a.count]))

  const short = categories.map((c) => ({ c, n: inWeek.get(c.id) ?? 0, target: c.weekly_target ?? 0 })).filter((x) => x.n < x.target)
    .sort((a, b) => b.n / b.target - a.n / a.target)[0]
  if (short) {
    out.push({ key: 'target', color: short.c.color, to: `/fortschritt/bereich/${short.c.id}`, title: short.n ? `${short.c.name}: ${short.n} von ${short.target}` : `${short.c.name}: ${short.target} pro Woche`,
      text: `Dein Wochenziel beginnt ${running ? 'diese' : 'nächste'} Woche wieder von vorn.` })
  }

  const step = goals.filter((g) => g.by_steps && !g.achieved_at).map((g) => ({ g, t: nextStep(g.id, tasks, doneOneOff) }))
    .filter((x) => x.t && isMine(x.t, uid)).sort((a, b) => (a.g.due_date ?? '9999').localeCompare(b.g.due_date ?? '9999'))[0]
  if (step) out.push({ key: 'goal', color: categories.find((c) => c.id === step.g.category_id)?.color ?? NO_AREA, to: `/ziele/${step.g.id}`, title: step.t!.title, text: `Der nächste Schritt für „${step.g.title}“.` })

  const planned = new Set(tasks.filter((t) => t.recurrence !== 'none').map((t) => t.category_id))
  const quiet = recap.count > 0
    ? categories.filter((c) => c.show_in_radar && !c.weekly_target && !inWeek.has(c.id) && libraryAreas.has(c.name))
        .sort((a, b) => Number(focus.includes(b)) - Number(focus.includes(a)) || Number(planned.has(a.id)) - Number(planned.has(b.id)))[0]
    : undefined
  if (quiet) out.push({ key: 'quiet', color: quiet.color, to: `/entdecken?bereich=${encodeURIComponent(quiet.name)}`, title: `${quiet.name} war eher ruhig`, text: 'Vielleicht lohnt sich ein Blick?' })

  const undated = tasks.filter((t) => isMine(t, uid) && t.recurrence === 'none' && !t.due_date && !t.snoozed_until && t.step_order == null && !doneOneOff.has(t.id))
  if (undated.length) {
    out.push({ key: 'undated', color: NO_AREA, to: '/planen?ansicht=anstehend', title: undated.length === 1 ? undated[0].title : `${undated.length} Sachen ohne Termin`,
      text: undated.length === 1 ? 'Hat noch keinen Termin. Passt es irgendwo rein?' : `Zum Beispiel „${undated[0].title}“. Passt etwas davon rein?` })
  }

  if (outlook.openDay != null) out.push({ key: 'open', color: NO_AREA, to: '/planen', title: `${WEEKDAY_LONG[outlook.openDay]} ist noch offen`, text: 'Platz für etwas Schönes. Oder für gar nichts.' })
  return out.slice(0, 3)
}

export const dayShort = (index: number) => WEEKDAY_SHORT[index]
/** „Lea“, „Lea und Tom“, „Lea und 2 weitere“ */
export const joinNames = (names: string[]) => names.length > 2 ? `${names[0]} und ${names.length - 1} weitere` : names.join(' und ')
