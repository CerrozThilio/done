import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query'
import { supabase } from './supabase'
import { useUserId } from './auth'
import { toDateKey } from './schedule'
import { AREAS } from './library'
import { hasHistory } from './plan'
import type { Category, Completion } from './types'

/** Stufen-Namen, für alle Bereiche gleich. Die Beschreibungen je Bereich kommen aus area_level_content. */
export const LEVEL_NAMES = ['Startpunkt', 'Im Aufbau', 'Solide', 'Stark', 'Meisterhaft'] as const
export const levelName = (level: number) => LEVEL_NAMES[Math.min(5, Math.max(1, level)) - 1]

/** Gefühl auf derselben Skala wie die Stufen. Gespeichert wird weiter 1 … 10 (Gesicht × 2). */
export const FEELING_FACES = ['😣', '🙁', '😐', '🙂', '😄'] as const
export const FEELING_WORDS = ['Gar nicht gut', 'Eher nicht', 'Geht so', 'Gut', 'Richtig gut'] as const
export const feelingFromScore = (score: number) => Math.min(5, Math.max(1, Math.ceil(score / 2)))
export const scoreFromFeeling = (face: number) => Math.min(10, Math.max(2, face * 2))

export interface AreaCheck { level: number; idx: number }

export interface AreaState {
  category_id: string
  /** Name des Standardbereichs oder '*' für eigene Bereiche */
  area: string
  level: number | null
  provisional: boolean
  level_since: string | null
  weekly_target: number | null
  week_count: number
  full_weeks: number
  weeks_for_next: number | null
  checks: AreaCheck[]
}

export interface AreaContent { area: string; level: number; description: string; criteria: string[] }

export interface AreaEvent {
  kind: 'up' | 'confirmed'
  category_id: string
  name: string
  color: string
  level: number
}

async function unwrap<T>(p: PromiseLike<{ data: T | null; error: unknown }>): Promise<T> {
  const { data, error } = await p
  if (error) throw error
  return data as T
}

export function useAreaLevels() {
  const uid = useUserId()
  return useQuery({
    queryKey: ['area-levels', uid],
    queryFn: () => unwrap<AreaState[]>(supabase.rpc('get_area_levels', { p_today: toDateKey(new Date()) })),
  })
}

export function useAreaContent() {
  return useQuery({
    queryKey: ['area-content'],
    staleTime: Infinity,
    queryFn: () => unwrap<AreaContent[]>(supabase.from('area_level_content').select('*').order('level')),
  })
}

/** Inhalte eines Bereichs, Stufen 1 … 5 */
export function contentFor(all: AreaContent[] | undefined, area: string): AreaContent[] {
  const list = (all ?? []).filter((c) => c.area === area)
  return list.length ? list : (all ?? []).filter((c) => c.area === '*')
}

export interface Feeling { category_id: string; score: number; rated_on: string }

/** Letzte Gefühls-Einschätzung je Bereich */
export function useFeelings() {
  const uid = useUserId()
  return useQuery({
    queryKey: ['feelings', uid],
    queryFn: async () => {
      const rows = await unwrap<Feeling[]>(
        supabase.from('life_ratings').select('category_id, score, rated_on').eq('user_id', uid).order('rated_on', { ascending: false }),
      )
      const latest = new Map<string, Feeling>()
      for (const r of rows) if (!latest.has(r.category_id)) latest.set(r.category_id, r)
      return latest
    },
  })
}

export function useAreaMutations() {
  const qc = useQueryClient()
  const uid = useUserId()
  const refresh = () => Promise.all([
    qc.invalidateQueries({ queryKey: ['area-levels'] }),
    qc.invalidateQueries({ queryKey: ['categories'] }),
  ])
  const setLevel = useMutation({
    mutationFn: ({ categoryId, level }: { categoryId: string; level: number }) =>
      unwrap(supabase.rpc('set_area_level', { p_category: categoryId, p_level: level })),
    onSuccess: refresh,
  })
  const setTarget = useMutation({
    mutationFn: ({ categoryId, target }: { categoryId: string; target: number | null }) =>
      unwrap(supabase.from('categories').update({ weekly_target: target }).eq('id', categoryId)),
    onSuccess: refresh,
  })
  const toggleCheck = useMutation({
    mutationFn: async ({ categoryId, level, idx, on }: { categoryId: string; level: number; idx: number; on: boolean }) => {
      if (on) await unwrap(supabase.from('area_criteria_checks').insert({ category_id: categoryId, user_id: uid, level, idx }))
      else await unwrap(supabase.from('area_criteria_checks').delete().match({ category_id: categoryId, level, idx }))
    },
    onSuccess: refresh,
  })
  const saveFeelings = useMutation({
    mutationFn: (items: { categoryId: string; face: number }[]) =>
      unwrap(supabase.from('life_ratings').upsert(
        items.map((i) => ({ user_id: uid, category_id: i.categoryId, score: scoreFromFeeling(i.face), rated_on: toDateKey(new Date()) })),
        { onConflict: 'user_id,category_id,rated_on' },
      )),
    onSuccess: () => qc.invalidateQueries({ queryKey: ['feelings'] }),
  })
  return { setLevel, setTarget, toggleCheck, saveFeelings }
}

/** Bestätigt Einstufungen und vergibt Aufstiege, serverseitig geprüft */
export async function claimAreaLevels(): Promise<AreaEvent[]> {
  const { data, error } = await supabase.rpc('claim_area_levels', { p_today: toDateKey(new Date()) })
  if (error) return []
  return (data as AreaEvent[] | null) ?? []
}

export interface NextStep {
  /** Wochen, die noch fehlen (0 = gemessen erfüllt) */
  weeksLeft: number
  weeksNeeded: number
  /** Offene Kriterien der nächsten Stufe */
  openCriteria: number
  totalCriteria: number
}

/** Was zum nächsten Schritt fehlt. Vorläufig: 4 Wochen zum Bestätigen. */
export function nextStep(s: AreaState, content: AreaContent[]): NextStep | null {
  if (s.level == null || s.weekly_target == null) return null
  if (s.provisional) return { weeksLeft: Math.max(0, 4 - s.full_weeks), weeksNeeded: 4, openCriteria: 0, totalCriteria: 0 }
  if (s.level >= 5 || s.weeks_for_next == null) return null
  const next = content.find((c) => c.level === s.level! + 1)
  const total = next?.criteria.length ?? 0
  const done = s.checks.filter((k) => k.level === s.level! + 1 && k.idx <= total).length
  return { weeksLeft: Math.max(0, s.weeks_for_next - s.full_weeks), weeksNeeded: s.weeks_for_next, openCriteria: total - done, totalCriteria: total }
}

/** Kurz vor dem Aufstieg: höchstens eine Woche und keine offenen Häkchen. Nur dann zeigt Heute eine Status-Zeile. */
export function isNearLevelUp(s: AreaState, content: AreaContent[]): boolean {
  const n = nextStep(s, content)
  return !!n && !s.provisional && n.openCriteria === 0 && n.weeksLeft === 1
}

/** ISO-Woche als Schlüssel, z. B. 2026-W51 (für „höchstens einmal pro Woche“) */
export function isoWeekKey(d = new Date()): string {
  const t = new Date(Date.UTC(d.getFullYear(), d.getMonth(), d.getDate()))
  const day = t.getUTCDay() || 7
  t.setUTCDate(t.getUTCDate() + 4 - day)
  const y = t.getUTCFullYear()
  const w = Math.ceil(((t.getTime() - Date.UTC(y, 0, 1)) / 864e5 + 1) / 7)
  return `${y}-W${String(w).padStart(2, '0')}`
}


/**
 * Ein Bereich, in dem die letzten 30 Tage nichts erledigt wurde (nur wenn sonst etwas passiert ist).
 * Wer einen Fokus gewählt hat, wird nur auf diese Bereiche hingewiesen.
 */
export function quietArea(visible: Category[], completions: Completion[], userId: string, focus: Category[] = [], today = new Date()): Category | undefined {
  if (!hasHistory(completions, userId, today)) return undefined
  const from = new Date(today); from.setDate(from.getDate() - 29)
  const fromKey = toDateKey(from)
  const active = new Set(completions.filter((c) => c.user_id === userId && c.completed_on >= fromKey).map((c) => c.category_id))
  return (focus.length ? focus : visible).find((c) => !active.has(c.id) && LIBRARY_AREAS.has(c.name))
}

export interface GoalArea { cat: Category; count: number; target: number }

/**
 * Ordnet die Bereiche für die Übersicht: mit selbst gesetztem Wochenziel zuerst, dann alle anderen.
 * In beiden Gruppen steht vorn, wo zuletzt am meisten XP zusammenkam, bei Gleichstand gilt die eigene Reihenfolge.
 */
export function groupAreas(categories: Category[], levels: AreaState[], xp: Map<string, number>): { goals: GoalArea[]; others: Category[] } {
  const byId = new Map(levels.map((l) => [l.category_id, l]))
  const goals: GoalArea[] = []
  const others: Category[] = []
  for (const cat of [...categories].sort((a, b) => (xp.get(b.id) ?? 0) - (xp.get(a.id) ?? 0))) {
    const state = byId.get(cat.id)
    // Solange die Stufen laden, zählt das Ziel am Bereich selbst: So springt keine Kachel in die andere Gruppe
    const target = (state ? state.weekly_target : cat.weekly_target) ?? null
    if (target == null) others.push(cat)
    else goals.push({ cat, count: state?.week_count ?? 0, target })
  }
  return { goals, others }
}

/** Bereiche, für die es Vorlagen in Entdecken gibt */
export const LIBRARY_AREAS = new Set<string>(AREAS.map((a) => a.name))

// Hinweis-Platz auf Heute: Gefühls-Check höchstens einmal im Monat, Einladung höchstens einmal pro Woche
export const FEELING_HINT_KEY = 'done:feeling-hint'
export const QUIET_HINT_KEY = 'done:quiet-hint'
export const monthKey = (d = new Date()) => `${d.getFullYear()}-${d.getMonth() + 1}`

export const feelingHintDismissed = () => localStorage.getItem(FEELING_HINT_KEY) === monthKey()
export const quietHintDismissed = () => localStorage.getItem(QUIET_HINT_KEY) === isoWeekKey()

