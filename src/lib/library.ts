import {
  Armchair, Baby, Bath, BellOff, Bike, Bird, BookOpen, Brain, Briefcase, Car, ChartLine, Coffee, Cookie, Cross, Dices, Droplets, Gamepad2, Hammer, Image, Laptop, Mic,
  PaintRoller, PawPrint, Pizza, Puzzle, Tent, Waves, Wheat, Wrench, Zap, Calendar, CalendarCheck, Camera, ChefHat, Compass, Dumbbell, Eye, FileText, Flame,
  Flower, Footprints, Gift, GraduationCap,
  Handshake, Heart, House, Inbox, KeyRound, Languages, Leaf, ListChecks, LogOut, Map as MapIcon, MessageCircleHeart, MessageSquare, Moon, MoonStar, Music, NotebookPen,
  Package, Palette, PartyPopper, PenLine, PersonStanding, Phone, PiggyBank, Plane, Salad, Scale, Scissors, Shirt, ShoppingCart, Sparkle, Sparkles,
  SprayCan, Sprout, Stethoscope, Sun, Sunrise, Target, Trophy, Users, Utensils, Wallet, Wind, Wine, type LucideIcon,
} from 'lucide-react'
import { levelFromXP } from './xp'
import type { RoutineTemplate } from './types'

/** Icon-Schlüssel aus der Bibliothek (content/bibliothek.txt) → Lucide-Icon */
const ICONS: Record<string, LucideIcon> = {
  armchair: Armchair, bath: Bath, 'bell-off': BellOff, 'book-open': BookOpen, calendar: Calendar,
  'calendar-check': CalendarCheck, 'chef-hat': ChefHat, dumbbell: Dumbbell, eye: Eye, 'file-text': FileText,
  footprints: Footprints, gift: Gift, handshake: Handshake, heart: Heart, home: House, house: House, inbox: Inbox,
  languages: Languages, 'log-out': LogOut, map: MapIcon, 'message-circle-heart': MessageCircleHeart, moon: Moon,
  'moon-star': MoonStar, music: Music, 'notebook-pen': NotebookPen, package: Package, palette: Palette,
  stretch: PersonStanding, phone: Phone, 'piggy-bank': PiggyBank, scale: Scale, scissors: Scissors, shirt: Shirt,
  'shopping-cart': ShoppingCart, sparkle: Sparkle, sparkles: Sparkles, 'spray-can': SprayCan, stethoscope: Stethoscope,
  baby: Baby, brain: Brain, briefcase: Briefcase, camera: Camera, compass: Compass, flame: Flame, flower: Flower,
  'graduation-cap': GraduationCap, key: KeyRound, leaf: Leaf, 'list-checks': ListChecks, 'message-square': MessageSquare,
  'party-popper': PartyPopper, 'pen-line': PenLine, plane: Plane, salad: Salad, sprout: Sprout, target: Target, utensils: Utensils,
  sun: Sun, sunrise: Sunrise, trophy: Trophy, users: Users, wallet: Wallet, wind: Wind, wine: Wine,
  bike: Bike, bird: Bird, car: Car, chart: ChartLine, coffee: Coffee, cookie: Cookie, cross: Cross, dices: Dices, droplets: Droplets, gamepad: Gamepad2,
  hammer: Hammer, image: Image, laptop: Laptop, mic: Mic, paint: PaintRoller, paw: PawPrint, pizza: Pizza, puzzle: Puzzle, tent: Tent, waves: Waves,
  wheat: Wheat, wrench: Wrench, zap: Zap,
}

export const iconFor = (key: string | null | undefined): LucideIcon => (key && ICONS[key]) || Sparkles

/** Lebensbereiche in der Reihenfolge der Standard-Kategorien, mit ruhigen, edlen Farbtönen */
export const AREAS = [
  { name: 'Gesundheit', color: '#e5484d' },
  { name: 'Sport', color: '#f76b15' },
  { name: 'Arbeit', color: '#3e63dd' },
  { name: 'Finanzen', color: '#12a594' },
  { name: 'Partner', color: '#d6409f' },
  { name: 'Freunde & Familie', color: '#e2a336' },
  { name: 'Hobbys', color: '#8e4ec6' },
  { name: 'Self-Care', color: '#0d9488' },
  { name: 'Zuhause', color: '#a0785a' },
] as const

const AREA_COLOR = new Map<string, string>(AREAS.map((a) => [a.name, a.color]))
export const areaColor = (name: string | null | undefined) => (name && AREA_COLOR.get(name)) || '#3e63dd'

/** Grobe Dauer einer Routine: Schritte ohne Timer zählen mit ihrer Schätzung, sonst mit 40 Sekunden */
export function estimateMinutes(steps: { duration_sec: number | null; estimate_sec?: number | null }[]) {
  const sec = steps.reduce((s, x) => s + (x.duration_sec ?? x.estimate_sec ?? 40), 0)
  return Math.max(1, Math.round(sec / 60))
}

/** „8 Min“, „25 Min“, „1,5 Std“: je länger, desto gröber */
export function formatMinutes(min: number) {
  if (min >= 90) return `${(Math.round(min / 30) / 2).toLocaleString('de-DE')} Std`
  return `${min > 20 ? Math.round(min / 5) * 5 : min} Min`
}

/** Zielplan: ein Paket nur aus Einmal-Aufgaben, wird als Ziel in Schritten übernommen */
export const isPlan = (t: RoutineTemplate) => t.kind === 'pack' && t.routine_template_items.every((i) => i.recurrence === 'none')

/** Nach Anliegen gruppieren („Besser schlafen“), in der Reihenfolge der Bibliothek */
export function byConcern(list: RoutineTemplate[]): [string, RoutineTemplate[]][] {
  const groups = new Map<string, RoutineTemplate[]>()
  for (const t of list) groups.set(t.goal ?? '', [...(groups.get(t.goal ?? '') ?? []), t])
  return [...groups]
}

/** Bunte Auswahl für die Übersicht: reihum aus jedem Anliegen (oder Bereich) eine, jede Woche (`turn`) mit anderem Anfang */
export function mix(list: RoutineTemplate[], by: 'goal' | 'suggested_category', n: number, turn = 0): RoutineTemplate[] {
  const keys = [...new Set(list.map((t) => t[by]))]
  const groups = keys.map((k) => list.filter((t) => t[by] === k)).map((items) => items.map((_, i) => items[(i + turn) % items.length]))
  const rounds = Math.max(0, ...groups.map((g) => g.length))
  return Array.from({ length: rounds }, (_, i) => groups.flatMap((g) => g[i] ?? [])).flat().slice(0, n)
}

const words = (s: string) => s.toLowerCase().replace(/ß/g, 'ss').split(/[^a-zäöü0-9]+/).filter((w) => w.length > 2)
const STOP = new Set(['ich', 'will', 'und', 'der', 'die', 'das', 'mein', 'meine', 'meinen', 'mich', 'mir', 'ein', 'eine', 'einen', 'mehr', 'besser', 'für', 'mit', 'von', 'auf', 'zum', 'zur', 'als', 'den', 'dem', 'wir', 'uns', 'möchte', 'jeden', 'jede', 'tag', 'pro', 'bis', 'nicht', 'min', 'minuten', 'unter', 'endlich', 'wieder', 'neu', 'neue', 'neuen', 'neuer', 'neues', 'erste', 'ersten', 'finden', 'machen', 'null'])
/** Was Menschen tippen, wofür in den Vorlagen aber andere Wörter stehen */
const ALSO: Record<string, string[]> = {
  abnehmen: ['schritte', 'zucker', 'gehen'], angst: ['grübeln', 'atmen', 'therapieplatz'], aktien: ['etf'], investieren: ['etf'], backen: ['brot', 'plätzchen'],
  community: ['leute', 'gemeinschaftsgarten'], gemeinschaft: ['leute', 'verein'], freunde: ['leute', 'freundschaft'], einsam: ['leute'], kennenlernen: ['leute'], hobbykurs: ['kurs'],
  detox: ['smartphone', 'handy'], fitness: ['kraft', 'studio'], fitnessstudio: ['studio'], gym: ['studio'], hiit: ['intervalle'], joggen: ['laufen'], journaling: ['schreiben'],
  garten: ['pflanzen', 'gemüse'], meditation: ['atem', 'bodyscan'], meditieren: ['atem', 'bodyscan'], muskelaufbau: ['kraft'], muskeln: ['kraft'], oma: ['pflegegrad', 'geschichten'], opa: ['pflegegrad', 'geschichten'], therapie: ['therapieplatz'], urlaub: ['reise'], workout: ['kraft', 'zirkel', 'intervalle'],
}
/**
 * Gleicher Wortstamm, grob: „schlafen“ findet „Schlafzimmer“, „laufen“ findet „Lauf-Ritual“, „wandern“ findet „Tageswanderung“, aber nicht „Wand“.
 * „Feiern“ meint nie den Feierabend.
 */
const akin = (a: string, b: string) => {
  if (a.startsWith('feierabend') !== b.startsWith('feierabend')) return false
  const stem = (w: string) => { const x = w.replace(/(en|n|e|s)$/, ''); return x.length >= 4 ? x : w }
  const [sa, sb] = [stem(a), stem(b)]
  if (sa.length >= 6 && b.includes(sa)) return true
  const n = Math.min(sa.length, sb.length, 6)
  if (n < 4) return a === b || `${a}s` === b
  // Kurze Stämme nur mit Endung gleichsetzen: Kind/Kinder ja, Hund/Hundert nein
  if (n === 4 && Math.abs(a.length - b.length) > 2) return false
  return sa.slice(0, n) === sb.slice(0, n)
}

/** Wie gut eine Vorlage zu einem Wunsch passt. 0: gar nicht. */
export function matchScore(t: RoutineTemplate, query: string): number {
  const all = words(query)
  const wanted = all.filter((w) => !STOP.has(w))
  const fields: [string, number][] = [
    [`${t.title} ${t.goal ?? ''}`, 3], [t.suggested_category, 2], [t.description, 1],
    [t.routine_template_items.map((i) => i.title).join(' '), 1],
  ]
  let score = 0
  for (const w of wanted.length ? wanted : all) {
    for (const [text, weight] of fields) if (words(text).some((x) => akin(w, x) || ALSO[w]?.some((y) => akin(y, x)))) { score += weight; break }
    // Genau so im Titel schlägt nur verwandt: „Laufband“ vor „Lauf“
    if (words(t.title).includes(w)) score += 1
  }
  return score
}

/** Suche in Entdecken: beste Treffer zuerst. Was das Wort nur in einem Schritt erwähnt, fällt weg, sobald es klare Treffer gibt. */
export function searchTemplates(list: RoutineTemplate[], query: string): RoutineTemplate[] {
  const hits = list.map((t) => ({ t, s: matchScore(t, query) })).filter((x) => x.s > 0).sort((a, b) => b.s - a.s)
  return hits.filter((x) => x.s * 2 >= hits[0].s).map((x) => x.t)
}

/** Routinen zu einem Ziel: erst passend zum Wortlaut, dann aus demselben Lebensbereich */
export function routinesForGoal(list: RoutineTemplate[], title: string, area: string | null | undefined, steps: string[] = [], n = 3): RoutineTemplate[] {
  return list.filter((t) => t.kind === 'routine')
    .map((t) => ({ t, s: matchScore(t, title) * 2 + (t.suggested_category === area ? 3 + matchScore(t, steps.join(' ')) : 0) }))
    .filter((x) => x.s >= 3).sort((a, b) => b.s - a.s).slice(0, n).map((x) => x.t)
}

/** XP eines Durchlaufs, identisch zu public.routine_xp() */
export function routineXP(done: number, total: number) {
  const d = Math.max(0, Math.min(done, total))
  return 5 * d + (total > 0 && done >= total ? 10 : 0)
}

export function formatClock(sec: number) {
  const s = Math.max(0, Math.round(sec))
  return `${Math.floor(s / 60)}:${String(s % 60).padStart(2, '0')}`
}

/** Titel pro Level: kleine Identität statt nackter Zahl */
const TITLES: [number, string][] = [
  [1, 'Neu dabei'], [3, 'Macher*in'], [5, 'Dranbleiber*in'], [8, 'Fokus-Held*in'], [12, 'Routine-Profi'],
  [16, 'Alltags-Champion'], [20, 'Meister*in der kleinen Dinge'], [30, 'Legende'],
]
export function titleForLevel(level: number) {
  let t = TITLES[0][1]
  for (const [l, name] of TITLES) if (level >= l) t = name
  return t
}
export function newTitleAt(level: number) {
  return TITLES.find(([l]) => l === level)?.[1] ?? null
}
/** Der nächste neue Titel und ab welchem Level es ihn gibt */
export function nextTitle(level: number) {
  const t = TITLES.find(([l]) => l > level)
  return t ? { level: t[0], name: t[1] } : null
}
export const levelTitle = (totalXP: number) => titleForLevel(levelFromXP(totalXP).level)
