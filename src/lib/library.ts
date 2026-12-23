import {
  Armchair, Baby, Bath, BellOff, BookOpen, Brain, Briefcase, Calendar, CalendarCheck, Camera, ChefHat, Compass, Dumbbell, Eye, FileText, Flame,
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

const words = (s: string) => s.toLowerCase().replace(/ß/g, 'ss').split(/[^a-zäöü0-9]+/).filter((w) => w.length > 2)
const STOP = new Set(['ich', 'will', 'und', 'der', 'die', 'das', 'mein', 'meine', 'meinen', 'mich', 'mir', 'ein', 'eine', 'einen', 'mehr', 'besser', 'für', 'mit', 'von', 'auf', 'zum', 'zur', 'als', 'den', 'dem', 'wir', 'uns', 'möchte', 'jeden', 'jede', 'tag', 'pro', 'bis', 'nicht', 'min', 'minuten', 'unter', 'endlich', 'wieder', 'neu', 'neue', 'neuen', 'neuer', 'neues', 'erste', 'ersten', 'finden', 'machen', 'null'])
/** Gleicher Wortstamm, grob: „schlafen“ findet „Schlafzimmer“, „laufen“ findet „Lauf-Ritual“. „Feiern“ meint aber nie den Feierabend, „Geburtstag“ steckt auch in „Kindergeburtstag“. */
const akin = (a: string, b: string) => { if (a.startsWith('feierabend') !== b.startsWith('feierabend')) return false; if (a.length >= 6 && b.includes(a)) return true; const n = Math.min(a.length, b.length, 5); return n >= 4 ? a.slice(0, n) === b.slice(0, n) : a === b }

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
    for (const [text, weight] of fields) if (words(text).some((x) => akin(w, x))) { score += weight; break }
  }
  return score
}

/** Suche in Entdecken: beste Treffer zuerst */
export function searchTemplates(list: RoutineTemplate[], query: string): RoutineTemplate[] {
  return list.map((t) => ({ t, s: matchScore(t, query) })).filter((x) => x.s > 0).sort((a, b) => b.s - a.s).map((x) => x.t)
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
export const levelTitle = (totalXP: number) => titleForLevel(levelFromXP(totalXP).level)
