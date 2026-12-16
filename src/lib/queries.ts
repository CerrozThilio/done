import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query'
import { supabase } from './supabase'
import { useUserId } from './auth'
import type { Category, Completion, Group, GroupKind, GroupMember, MyProfile, Profile, Routine, RoutineTemplate, Task } from './types'
import type { Difficulty } from './xp'
import type { Recurrence } from './schedule'

async function unwrap<T>(p: PromiseLike<{ data: T | null; error: unknown }>): Promise<T> {
  const { data, error } = await p
  if (error) throw error
  return data as T
}

/** Holt alle Zeilen seitenweise (der Server liefert höchstens 1000 pro Anfrage) */
const PAGE = 1000
async function fetchAll<T>(page: (from: number, to: number) => PromiseLike<{ data: T[] | null; error: unknown }>): Promise<T[]> {
  const out: T[] = []
  for (let from = 0; ; from += PAGE) {
    const rows = await unwrap<T[]>(page(from, from + PAGE - 1))
    out.push(...rows)
    if (rows.length < PAGE) return out
  }
}

// ---------- Lesen ----------

const PROFILE_COLUMNS = 'id, display_name, onboarded_at, focus_category_ids, timezone, reminder_enabled, reminder_time, evening_enabled, evening_time'

export function useProfile() {
  const uid = useUserId()
  return useQuery({
    queryKey: ['profile', uid],
    queryFn: () => unwrap<MyProfile>(supabase.from('profiles').select(PROFILE_COLUMNS).eq('id', uid).single()),
  })
}

export function useCategories() {
  const uid = useUserId()
  return useQuery({
    queryKey: ['categories', uid],
    queryFn: () =>
      unwrap<Category[]>(
        supabase.from('categories').select('*').eq('user_id', uid).is('archived_at', null).order('sort_order'),
      ),
  })
}

/** Alle sichtbaren Aufgaben: eigene + aus meinen Gruppen (RLS filtert) */
export function useTasks() {
  return useQuery({
    queryKey: ['tasks'],
    queryFn: () =>
      unwrap<Task[]>(supabase.from('tasks').select('*').is('archived_at', null).order('created_at')),
  })
}

/** Erledigungen ab einem Datum: eigene + aus meinen Gruppen (RLS filtert) */
export function useCompletionsSince(fromDate: string) {
  return useQuery({
    queryKey: ['completions', fromDate],
    queryFn: () =>
      fetchAll<Completion>((from, to) =>
        supabase.from('task_completions').select('*').gte('completed_on', fromDate).order('id').range(from, to)),
  })
}

/** Einmal-Aufgaben, die schon erledigt wurden (egal wann) */
export function useDoneOneOffIds() {
  return useQuery({
    queryKey: ['completions', 'oneoff'],
    queryFn: async () => {
      const rows = await fetchAll<{ task_id: string }>((from, to) =>
        supabase.from('task_completions').select('task_id, tasks!inner(recurrence)').eq('tasks.recurrence', 'none').order('id').range(from, to),
      )
      return new Set(rows.map((r) => r.task_id))
    },
  })
}

export function useTotalXP() {
  const uid = useUserId()
  return useQuery({
    queryKey: ['completions', 'total', uid],
    queryFn: () => unwrap<number>(supabase.rpc('get_total_xp')),
  })
}

export function useGroups() {
  return useQuery({
    queryKey: ['groups'],
    queryFn: () => unwrap<Group[]>(supabase.from('groups').select('*').order('created_at')),
  })
}

export function useGroupMembers(groupId: string | undefined) {
  return useQuery({
    enabled: Boolean(groupId),
    queryKey: ['group-members', groupId],
    queryFn: async () => {
      const members = await unwrap<GroupMember[]>(
        supabase.from('group_members').select('*').eq('group_id', groupId!).order('joined_at'),
      )
      const profiles = await unwrap<Profile[]>(
        supabase.from('profiles').select('id, display_name').in('id', members.map((m) => m.user_id)),
      )
      return members.map((m) => ({ ...m, profiles: profiles.find((p) => p.id === m.user_id) ?? null }))
    },
  })
}

export function useRoutineTemplates() {
  return useQuery({
    queryKey: ['routine-templates'],
    staleTime: Infinity,
    queryFn: () =>
      unwrap<RoutineTemplate[]>(
        supabase
          .from('routine_templates')
          .select('*, routine_template_items(*)')
          .order('sort_order')
          .order('sort_order', { referencedTable: 'routine_template_items' }),
      ),
  })
}

// ---------- Schreiben ----------

function useInvalidate() {
  const qc = useQueryClient()
  return (...keys: string[]) => Promise.all(keys.map((k) => qc.invalidateQueries({ queryKey: [k] })))
}

export function useCompleteTask() {
  const invalidate = useInvalidate()
  return useMutation({
    mutationFn: async ({ taskId, date, undo }: { taskId: string; date: string; undo?: boolean }) => {
      if (undo) {
        await unwrap(supabase.rpc('uncomplete_task', { p_task_id: taskId, p_date: date }))
        return null
      }
      return unwrap<Completion>(supabase.rpc('complete_task', { p_task_id: taskId, p_date: date }))
    },
    onSuccess: () => invalidate('completions'),
    // Z. B. „wer zuerst kommt“ verloren: echten Stand holen, damit der Haken nicht falsch stehen bleibt
    onError: () => invalidate('completions', 'tasks'),
  })
}

export interface TaskInput {
  title: string
  note?: string | null
  difficulty: Difficulty
  recurrence: Recurrence
  weekdays: number[]
  due_date: string | null
  category_id: string | null
  group_id: string | null
  assignee_id: string | null
}

export function useSaveTask() {
  const uid = useUserId()
  const invalidate = useInvalidate()
  return useMutation({
    mutationFn: async ({ id, input }: { id?: string; input: TaskInput }) => {
      const row = {
        ...input,
        weekdays: input.recurrence === 'weekly' ? input.weekdays : [],
        category_id: input.group_id ? null : input.category_id,
        assignee_id: input.group_id ? input.assignee_id : null,
      }
      if (id) return unwrap(supabase.from('tasks').update(row).eq('id', id).select().single())
      return unwrap(supabase.from('tasks').insert({ ...row, created_by: uid }).select().single())
    },
    onSuccess: () => invalidate('tasks'),
  })
}

export function useArchiveTask() {
  const invalidate = useInvalidate()
  return useMutation({
    mutationFn: (id: string) =>
      unwrap(supabase.from('tasks').update({ archived_at: new Date().toISOString() }).eq('id', id)),
    onSuccess: () => invalidate('tasks'),
  })
}

export function useSaveCategory() {
  const uid = useUserId()
  const invalidate = useInvalidate()
  return useMutation({
    mutationFn: async ({ id, patch }: { id?: string; patch: Partial<Category> }) => {
      if (id) return unwrap(supabase.from('categories').update(patch).eq('id', id))
      return unwrap(supabase.from('categories').insert({ ...patch, user_id: uid }))
    },
    onSuccess: () => invalidate('categories'),
  })
}

export function useCreateGroup() {
  const invalidate = useInvalidate()
  return useMutation({
    mutationFn: ({ name, kind }: { name: string; kind: GroupKind }) =>
      unwrap<Group>(supabase.rpc('create_group', { p_name: name, p_kind: kind })),
    onSuccess: () => invalidate('groups', 'group-members'),
  })
}

export function useJoinGroup() {
  const invalidate = useInvalidate()
  return useMutation({
    mutationFn: async (code: string) => {
      const g = await unwrap<Group | null>(supabase.rpc('join_group', { p_code: code }))
      if (!g?.id) throw new Error('invalid invite code')
      return g
    },
    onSuccess: () => invalidate('groups', 'group-members', 'tasks', 'completions'),
  })
}

export function useLeaveGroup() {
  const uid = useUserId()
  const invalidate = useInvalidate()
  return useMutation({
    mutationFn: (groupId: string) =>
      unwrap(supabase.from('group_members').delete().eq('group_id', groupId).eq('user_id', uid)),
    onSuccess: () => invalidate('groups', 'group-members', 'tasks', 'completions'),
  })
}

export function useSetGroupCategory() {
  const invalidate = useInvalidate()
  return useMutation({
    mutationFn: ({ groupId, categoryId }: { groupId: string; categoryId: string | null }) =>
      unwrap(supabase.rpc('set_group_category', { p_group_id: groupId, p_category_id: categoryId })),
    onSuccess: () => invalidate('group-members'),
  })
}

export interface AdoptResult { kind: 'routine' | 'pack'; count: number; routine_id?: string; task_id?: string }

/** Vorlage übernehmen: Routine (persönlich) oder Paket (für mich oder eine Gruppe) */
export function useAdoptTemplate() {
  const invalidate = useInvalidate()
  return useMutation({
    mutationFn: ({ templateId, categoryId, groupId }: { templateId: string; categoryId: string | null; groupId?: string | null }) =>
      unwrap<AdoptResult>(supabase.rpc('adopt_template', {
        p_template_id: templateId, p_category_id: categoryId, p_group_id: groupId ?? null,
      })),
    onSuccess: () => invalidate('tasks', 'routines'),
  })
}

/** Meine Routinen mit Schritten (RLS: nur eigene) */
export function useRoutines() {
  return useQuery({
    queryKey: ['routines'],
    queryFn: () =>
      unwrap<Routine[]>(
        supabase.from('routines').select('id, template_id, title, description, icon, routine_steps(*)')
          .order('created_at').order('sort_order', { referencedTable: 'routine_steps' }),
      ),
  })
}

export interface RoutineRunResult { xp: number; steps_done: number; steps_total: number; completion_id: string; task_id: string }

/** Durchlauf abschließen: XP entsteht serverseitig */
export function useCompleteRoutine() {
  const invalidate = useInvalidate()
  return useMutation({
    mutationFn: ({ routineId, stepsDone, durationSec, date }: { routineId: string; stepsDone: number; durationSec: number; date: string }) =>
      unwrap<RoutineRunResult>(supabase.rpc('complete_routine', {
        p_routine_id: routineId, p_steps_done: stepsDone, p_duration_sec: durationSec, p_date: date,
      })),
    onSuccess: () => invalidate('completions'),
  })
}

export function useUpdateProfile() {
  const uid = useUserId()
  const invalidate = useInvalidate()
  return useMutation({
    mutationFn: (display_name: string) =>
      unwrap(supabase.from('profiles').update({ display_name }).eq('id', uid)),
    onSuccess: () => invalidate('profile', 'group-members'),
  })
}

export type ReminderSettings = Pick<MyProfile, 'reminder_enabled' | 'reminder_time' | 'evening_enabled' | 'evening_time' | 'timezone'>

/** Erinnerungs-Einstellungen; optimistisch, damit Schalter sofort reagieren */
export function useUpdateReminders() {
  const uid = useUserId()
  const qc = useQueryClient()
  return useMutation({
    mutationFn: (patch: Partial<ReminderSettings>) =>
      unwrap(supabase.from('profiles').update(patch).eq('id', uid)),
    onMutate: (patch) => {
      qc.setQueryData<MyProfile>(['profile', uid], (p) => (p ? { ...p, ...patch } : p))
    },
    onSettled: () => qc.invalidateQueries({ queryKey: ['profile', uid] }),
  })
}

export interface OnboardingInput {
  displayName: string
  ratings: { category_id: string; score: number }[]
  focus: string[]
  timezone: string
}

export function useCompleteOnboarding() {
  const invalidate = useInvalidate()
  return useMutation({
    mutationFn: (i: OnboardingInput) =>
      unwrap(supabase.rpc('complete_onboarding', {
        p_display_name: i.displayName, p_ratings: i.ratings, p_focus: i.focus, p_timezone: i.timezone,
      })),
    onSuccess: () => invalidate('profile', 'group-members'),
  })
}

/** Alle Mitglieder aller meiner Gruppen, inkl. Anzeigenamen */
export function useAllMembers() {
  return useQuery({
    queryKey: ['group-members', 'all'],
    queryFn: async () => {
      const members = await unwrap<GroupMember[]>(supabase.from('group_members').select('*'))
      const ids = [...new Set(members.map((m) => m.user_id))]
      const profiles = ids.length
        ? await unwrap<Profile[]>(supabase.from('profiles').select('id, display_name').in('id', ids))
        : []
      return members.map((m) => ({ ...m, profiles: profiles.find((p) => p.id === m.user_id) ?? null }))
    },
  })
}
