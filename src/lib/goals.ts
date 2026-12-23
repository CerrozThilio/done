import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query'
import { supabase } from './supabase'
import { useUserId } from './auth'
import { fromDateKey, toDateKey } from './schedule'
import type { Goal, Task } from './types'

async function unwrap<T>(p: PromiseLike<{ data: T | null; error: unknown }>): Promise<T> {
  const { data, error } = await p
  if (error) throw error
  return data as T
}

export function useGoals() {
  const uid = useUserId()
  return useQuery({
    // Präfix "completions": Aufgaben zahlen auf Ziele ein, nach jedem Abhaken also neu laden
    queryKey: ['completions', 'goals', uid],
    queryFn: () => unwrap<Goal[]>(supabase.rpc('get_goals')),
  })
}

export type GoalInput = Pick<Goal, 'title' | 'unit' | 'start_value' | 'target_value' | 'due_date' | 'category_id'>

export function useGoalMutations() {
  const qc = useQueryClient()
  const uid = useUserId()
  const onSuccess = () => Promise.all([qc.invalidateQueries({ queryKey: ['completions', 'goals'] }), qc.invalidateQueries({ queryKey: ['tasks'] })])
  const create = useMutation({
    mutationFn: (i: GoalInput & Pick<Goal, 'kind' | 'group_id'>) =>
      unwrap<{ id: string }>(supabase.from('goals').insert({ ...i, created_by: uid }).select('id').single()),
    onSuccess,
  })
  const createSteps = useMutation({
    mutationFn: (i: { title: string; steps: string[]; notes?: (string | null)[]; dueDate?: string | null; categoryId?: string | null; groupId?: string | null }) =>
      unwrap<string>(supabase.rpc('create_step_goal', {
        p_title: i.title, p_steps: i.steps, p_due_date: i.dueDate ?? null, p_category_id: i.categoryId ?? null, p_group_id: i.groupId ?? null,
        ...(i.notes && { p_notes: i.notes }),
      })),
    onSuccess,
  })
  const update = useMutation({
    mutationFn: ({ id, patch }: { id: string; patch: Partial<GoalInput> & { archived_at?: string } }) =>
      unwrap(supabase.from('goals').update(patch).eq('id', id)),
    onSuccess,
  })
  const addEntry = useMutation({
    mutationFn: ({ goalId, value, note }: { goalId: string; value: number; note?: string }) =>
      unwrap(supabase.from('goal_entries').insert({ goal_id: goalId, user_id: uid, value, note: note?.trim() || null, entry_date: toDateKey(new Date()) })),
    onSuccess,
  })
  const removeEntry = useMutation({
    mutationFn: (id: string) => unwrap(supabase.from('goal_entries').delete().eq('id', id)),
    onSuccess,
  })
  return { create, createSteps, update, addEntry, removeEntry }
}

/** 0 … 1, auch wenn der Zielwert unter dem Start liegt */
export function goalProgress(g: Pick<Goal, 'start_value' | 'target_value' | 'current'>): number {
  return Math.min(1, Math.max(0, (g.current - g.start_value) / (g.target_value - g.start_value)))
}

/** Was pro Woche bis zum selbst gesetzten Termin noch fehlt. Nur beim Sammeln und nur mit Termin in der Zukunft. */
export function goalPace(g: Goal, now = new Date()): number | null {
  if (g.kind !== 'sum' || g.by_steps || !g.due_date || g.achieved_at) return null
  const days = Math.round((fromDateKey(g.due_date).getTime() - fromDateKey(toDateKey(now)).getTime()) / 864e5)
  const left = g.target_value - g.current
  if (days <= 0 || left <= 0) return null
  return left / Math.max(1, days / 7)
}

/** Der nächste offene Schritt eines Ziels */
export function nextStep(goalId: string, tasks: Task[], doneOneOff: Set<string>): Task | undefined {
  return tasks.filter((t) => t.goal_id === goalId && t.step_order != null && !doneOneOff.has(t.id)).sort((a, b) => a.step_order! - b.step_order!)[0]
}

export const formatAmount = (n: number, unit = '') =>
  `${n.toLocaleString('de-DE', { maximumFractionDigits: Math.abs(n) >= 100 ? 0 : 2 })}${unit ? ` ${unit}` : ''}`

/** „5,5“, „1.500“ und „1.5“ verstehen */
export function parseAmount(text: string): number | null {
  const t = text.trim()
  if (!t) return null
  const plain = t.includes(',') || /^-?\d{1,3}(\.\d{3})+$/.test(t) ? t.replace(/\./g, '').replace(',', '.') : t
  const n = Number(plain)
  return Number.isFinite(n) ? n : null
}
