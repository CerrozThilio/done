import {
  Armchair, Bath, BellOff, BookOpen, Calendar, CalendarCheck, ChefHat, Dumbbell, Eye, FileText, Footprints, Gift,
  Handshake, Heart, House, Inbox, Languages, LogOut, Map as MapIcon, MessageCircleHeart, Moon, MoonStar, Music, NotebookPen,
  Package, Palette, PersonStanding, Phone, PiggyBank, Scale, Scissors, Shirt, ShoppingCart, Sparkle, Sparkles,
  SprayCan, Stethoscope, Sun, Sunrise, Trophy, Users, Wallet, Wind, Wine, type LucideIcon,
} from 'lucide-react'
import { levelFromXP } from './xp'

/** Icon-Schlüssel aus der Bibliothek (content/bibliothek.txt) → Lucide-Icon */
const ICONS: Record<string, LucideIcon> = {
  armchair: Armchair, bath: Bath, 'bell-off': BellOff, 'book-open': BookOpen, calendar: Calendar,
  'calendar-check': CalendarCheck, 'chef-hat': ChefHat, dumbbell: Dumbbell, eye: Eye, 'file-text': FileText,
  footprints: Footprints, gift: Gift, handshake: Handshake, heart: Heart, home: House, house: House, inbox: Inbox,
  languages: Languages, 'log-out': LogOut, map: MapIcon, 'message-circle-heart': MessageCircleHeart, moon: Moon,
  'moon-star': MoonStar, music: Music, 'notebook-pen': NotebookPen, package: Package, palette: Palette,
  stretch: PersonStanding, phone: Phone, 'piggy-bank': PiggyBank, scale: Scale, scissors: Scissors, shirt: Shirt,
  'shopping-cart': ShoppingCart, sparkle: Sparkle, sparkles: Sparkles, 'spray-can': SprayCan, stethoscope: Stethoscope,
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

/** Grobe Dauer einer Routine: Schritte ohne Timer zählen mit 40 Sekunden */
export function estimateMinutes(steps: { duration_sec: number | null }[]) {
  const sec = steps.reduce((s, x) => s + (x.duration_sec ?? 40), 0)
  return Math.max(1, Math.round(sec / 60))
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
