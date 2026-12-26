import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query'
import { supabase } from './supabase'
import { useUserId } from './auth'
import type { Category, Completion, Group, GroupKind, GroupMember, MyProfile, Profile, Routine, RoutineTemplate, Task, TaskSlot, Thanks } from './types'
import type { Difficulty } from './xp'
import { addDays, toDateKey, type IntervalUnit, type Recurrence, type SnoozeOption } from './schedule'
import { applyPlan, keyToday } from './dayplan'

async function unwrap<T>(p: PromiseLike<{ data: T | null; error: unknown }>): Promise<T> {
  const { data, error } = await p
  if (error) throw error
  return data as T
}

/** Holt alle Zeilen seitenweise (der Server liefert höchstens 1000 pro Anfrage) */
const PAGE = 1000
export async function fetchAll<T>(page: (from: number, to: number) => PromiseLike<{ data: T[] | null; error: unknown }>): Promise<T[]> {
  const out: T[] = []
  for (let from = 0; ; from += PAGE) {
    const rows = await unwrap<T[]>(page(from, from + PAGE - 1))
    out.push(...rows)
    if (rows.length < PAGE) return out
  }
}

// ---------- Lesen ----------

const PROFILE_COLUMNS = 'id, display_name, onboarded_at, focus_category_ids, timezone, reminder_enabled, reminder_time, evening_enabled, evening_time, group_push, week_enabled, slot_push'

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

/** Die letzten 30 Tage, falls Heute sie schon geladen hat. Damit steht eine Ansicht sofort, bevor ihre eigenen Daten da sind. */
export function useRecentCompletions(today: Date) {
  return useQueryClient().getQueryData<Completion[]>(['completions', toDateKey(addDays(today, -30))])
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
    // Intervall-Aufgaben rücken beim Abhaken auf ihren nächsten Termin: auch die Aufgaben neu laden
    onSuccess: () => invalidate('completions', 'tasks'),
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
  interval_count?: number | null
  interval_unit?: IntervalUnit | null
  interval_from_done?: boolean
  goal_id?: string | null
  goal_amount?: number
  snoozed_until?: null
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
        ...(input.recurrence === 'interval' ? {} : { interval_count: null, interval_unit: null }),
      }
      if (id) return unwrap<Task>(supabase.from('tasks').update(row).eq('id', id).select().single())
      return unwrap<Task>(supabase.from('tasks').insert({ ...row, created_by: uid }).select().single())
    },
    // Ziele in Schritten zählen ihre Aufgaben mit
    onSuccess: () => invalidate('tasks', 'completions', 'task-slots'),
  })
}

/** Auf später schieben. Bei Wiederkehrendem bleibt der Rhythmus, nur dieses eine Mal wandert. */
export function useSnoozeTask() {
  const invalidate = useInvalidate()
  return useMutation({
    mutationFn: ({ id, patch }: { id: string; patch: SnoozeOption['patch'] | { snoozed_until: null } }) =>
      unwrap(supabase.from('tasks').update(patch).eq('id', id)),
    // Ziele in Schritten zählen ihre Aufgaben mit
    onSuccess: () => invalidate('tasks', 'completions', 'task-slots'),
  })
}

/** Uhrzeiten ab heute und solche, die jedes Mal gelten (RLS: nur eigene) */
export function useTaskSlots() {
  return useQuery({
    queryKey: ['task-slots'],
    queryFn: () =>
      fetchAll<TaskSlot>((from, to) =>
        supabase.from('task_slots').select('task_id, day, start_min, minutes').or(`day.is.null,day.gte.${keyToday()}`).order('id').range(from, to)),
  })
}

export interface PlaceInput {
  task: Task
  day: string
  /** null: ohne Uhrzeit. undefined: Uhrzeit nicht anfassen, nur den Tag. */
  start?: number | null
  minutes: number
  always?: boolean
  /** Neues Datum einer Einmal-Aufgabe */
  dueDate?: string
}

/** Uhrzeit (und bei Einmaligem den Tag) setzen. Optimistisch: der Block bleibt liegen, wo er losgelassen wurde. */
export function usePlaceTask() {
  const qc = useQueryClient()
  const invalidate = useInvalidate()
  return useMutation({
    mutationFn: async ({ task, day, start, minutes, always, dueDate }: PlaceInput) => {
      // Erst das Datum: die Datenbank zieht eine vorhandene Uhrzeit mit
      if (dueDate) await unwrap(supabase.from('tasks').update({ due_date: dueDate }).eq('id', task.id))
      if (start !== undefined) {
        await unwrap(supabase.rpc('plan_task', { p_task_id: task.id, p_day: day, p_start: start, p_minutes: minutes, p_always: always ?? false }))
      }
    },
    onMutate: async ({ task, day, start, minutes, always, dueDate }) => {
      await Promise.all([qc.cancelQueries({ queryKey: ['task-slots'] }), dueDate ? qc.cancelQueries({ queryKey: ['tasks'], exact: true }) : null])
      const before = { slots: qc.getQueryData<TaskSlot[]>(['task-slots']), tasks: qc.getQueryData<Task[]>(['tasks']) }
      if (dueDate) {
        qc.setQueryData<Task[]>(['tasks'], (list) => list?.map((t) => (t.id === task.id ? { ...t, due_date: dueDate } : t)))
        qc.setQueryData<TaskSlot[]>(['task-slots'], (list) => list?.map((s) => (s.task_id === task.id ? { ...s, day: dueDate } : s)))
      }
      if (start !== undefined) {
        qc.setQueryData<TaskSlot[]>(['task-slots'], (list) => applyPlan(list ?? [], task, { day, start, minutes, always: always ?? false }))
      }
      return before
    },
    // Ohne Netz kommt kein Nachladen: der Block muss selbst zurück an seinen alten Platz
    onError: (_e, _v, before) => {
      if (!before) return
      qc.setQueryData(['task-slots'], before.slots)
      qc.setQueryData(['tasks'], before.tasks)
    },
    onSettled: (_d, _e, { dueDate }) => (dueDate ? invalidate('tasks', 'task-slots') : invalidate('task-slots')),
  })
}

/** Nur die Zuständigkeit ändern */
export function useAssignTask() {
  const invalidate = useInvalidate()
  return useMutation({
    mutationFn: ({ id, assigneeId }: { id: string; assigneeId: string | null }) =>
      unwrap(supabase.from('tasks').update({ assignee_id: assigneeId }).eq('id', id)),
    // Ziele in Schritten zählen ihre Aufgaben mit
    onSuccess: () => invalidate('tasks', 'completions'),
  })
}

export function useArchiveTask() {
  const invalidate = useInvalidate()
  return useMutation({
    mutationFn: (id: string) =>
      unwrap(supabase.from('tasks').update({ archived_at: new Date().toISOString() }).eq('id', id)),
    // Ziele in Schritten zählen ihre Aufgaben mit
    onSuccess: () => invalidate('tasks', 'completions'),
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
    mutationFn: async ({ templateId, categoryId, groupId, weekdays }: {
      templateId: string; categoryId: string | null; groupId?: string | null
      /** Eigene Tage statt der vorgeschlagenen, nur bei Routinen. Alle sieben bedeutet täglich. */
      weekdays?: number[]
    }) => {
      const res = await unwrap<AdoptResult>(supabase.rpc('adopt_template', {
        p_template_id: templateId, p_category_id: categoryId, p_group_id: groupId ?? null,
      }))
      if (weekdays?.length && res.task_id) {
        const daily = weekdays.length === 7
        await unwrap(supabase.from('tasks').update({ recurrence: daily ? 'daily' : 'weekly', weekdays: daily ? [] : weekdays }).eq('id', res.task_id))
      }
      return res
    },
    // Auch nach einem Fehler: Die Routine kann schon angelegt sein, nur die Tage fehlen
    onSettled: () => invalidate('tasks', 'routines'),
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
    onSuccess: () => invalidate('completions', 'tasks'),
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

/** Fokus-Bereiche ändern; optimistisch, damit Heute und Entdecken sofort umsortieren */
export function useUpdateFocus() {
  const uid = useUserId()
  const qc = useQueryClient()
  return useMutation({
    mutationFn: (focus_category_ids: string[]) =>
      unwrap(supabase.from('profiles').update({ focus_category_ids }).eq('id', uid)),
    onMutate: (focus_category_ids) => {
      qc.setQueryData<MyProfile>(['profile', uid], (p) => (p ? { ...p, focus_category_ids } : p))
    },
    onSettled: () => qc.invalidateQueries({ queryKey: ['profile', uid] }),
  })
}

export type ReminderSettings = Pick<MyProfile, 'reminder_enabled' | 'reminder_time' | 'evening_enabled' | 'evening_time' | 'timezone' | 'group_push' | 'week_enabled' | 'slot_push'>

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

export interface RoutineInput {
  id: string | null
  title: string
  steps: { title: string; instruction: string | null; duration_sec: number | null }[]
  /** Nur beim Anlegen, danach über die Aufgabe änderbar */
  categoryId?: string
  recurrence?: Recurrence
  weekdays?: number[]
}

/** Eigene Routine anlegen oder die Schritte einer bestehenden ändern */
export function useSaveRoutine() {
  const invalidate = useInvalidate()
  return useMutation({
    mutationFn: (r: RoutineInput) =>
      unwrap<string>(supabase.rpc('save_routine', {
        p_id: r.id, p_title: r.title, p_steps: r.steps, p_category_id: r.categoryId ?? null,
        p_recurrence: r.recurrence ?? 'daily', p_weekdays: r.weekdays ?? [],
      })),
    onSuccess: () => invalidate('routines', 'tasks'),
  })
}

// ---------- Gemeinsam ----------

/** Danke in einer Gruppe, neueste zuerst */
export function useThanks(groupId: string | undefined) {
  return useQuery({
    enabled: Boolean(groupId),
    queryKey: ['thanks', groupId],
    queryFn: () =>
      unwrap<Thanks[]>(supabase.from('thanks').select('completion_id, from_user, to_user, group_id').eq('group_id', groupId!)
        .order('created_at', { ascending: false }).limit(300)),
  })
}

export function useToggleThanks() {
  const invalidate = useInvalidate()
  return useMutation({
    mutationFn: (completionId: string) => unwrap<boolean>(supabase.rpc('toggle_thanks', { p_completion: completionId })),
    onSuccess: () => invalidate('thanks'),
  })
}

export interface NewThanks { completion_id: string; from_name: string | null; task_title: string; group_id: string }

export function useNewThanks() {
  const uid = useUserId()
  return useQuery({ queryKey: ['thanks', 'new', uid], queryFn: () => unwrap<NewThanks[]>(supabase.rpc('get_new_thanks')) })
}

export function useMarkThanksSeen() {
  const invalidate = useInvalidate()
  return useMutation({
    mutationFn: () => unwrap(supabase.rpc('mark_thanks_seen')),
    onSuccess: () => invalidate('thanks'),
  })
}

export interface InvitePreview { group_id: string; name: string; kind: GroupKind; member: boolean; names: string[] }

export function useInvitePreview(code: string) {
  const uid = useUserId()
  return useQuery({
    queryKey: ['invite', code, uid],
    retry: false,
    staleTime: Infinity,
    queryFn: () => unwrap<InvitePreview | null>(supabase.rpc('peek_invite', { p_code: code })),
  })
}

export function useGroupAdmin() {
  const invalidate = useInvalidate()
  const rotate = useMutation({
    mutationFn: (groupId: string) => unwrap<string>(supabase.rpc('rotate_invite_code', { p_group: groupId })),
    onSuccess: () => invalidate('groups'),
  })
  const remove = useMutation({
    mutationFn: ({ groupId, userId }: { groupId: string; userId: string }) =>
      unwrap(supabase.rpc('remove_member', { p_group: groupId, p_user: userId })),
    onSuccess: () => invalidate('groups', 'group-members', 'tasks'),
  })
  return { rotate, remove }
}

export function useLeague(groupId: string, on: boolean, today: string) {
  return useQuery({
    enabled: on,
    queryKey: ['completions', 'league', groupId, today],
    queryFn: () => unwrap<{ user_id: string; days: number }[]>(supabase.rpc('get_league', { p_group: groupId, p_today: today })),
  })
}

export function useSetLeague() {
  const invalidate = useInvalidate()
  return useMutation({
    mutationFn: ({ groupId, on }: { groupId: string; on: boolean }) =>
      unwrap(supabase.rpc('set_league', { p_group: groupId, p_on: on })),
    onSuccess: () => invalidate('group-members', 'completions'),
  })
}

// ---------- Wochenrückblick ----------

export interface WeekReview { week: string; score: number; note: string | null }
export interface GroupReview { mine: number | null; others: { user_id: string; score: number }[] }

/** Meine eigenen Rückblicke, neueste zuerst */
export function useWeekReviews() {
  const uid = useUserId()
  return useQuery({
    queryKey: ['week-reviews', uid],
    queryFn: () => unwrap<WeekReview[]>(supabase.from('week_reviews').select('week, score, note').is('group_id', null).order('week', { ascending: false }).limit(12)),
  })
}

export function useGroupReview(groupId: string | null, week: string) {
  return useQuery({
    enabled: Boolean(groupId),
    queryKey: ['week-reviews', groupId, week],
    queryFn: () => unwrap<GroupReview>(supabase.rpc('get_group_review', { p_group: groupId, p_week: week })),
  })
}

export function useSaveWeekReview() {
  const invalidate = useInvalidate()
  return useMutation({
    mutationFn: ({ week, score, groupId, note }: { week: string; score: number; groupId?: string | null; note?: string }) =>
      unwrap(supabase.rpc('save_week_review', { p_week: week, p_score: score, p_group: groupId ?? null, p_note: note ?? null })),
    onSuccess: () => invalidate('week-reviews'),
  })
}

/** Titel und Aufwand zu Aufgaben, auch wenn sie schon archiviert sind */
export function useTaskTitles(ids: string[]) {
  const key = [...new Set(ids)].sort()
  return useQuery({
    enabled: key.length > 0,
    queryKey: ['tasks', 'titles', key],
    queryFn: async () => {
      const out = new Map<string, Pick<Task, 'id' | 'title' | 'difficulty'>>()
      // In Blöcken, damit die Adresse nicht zu lang wird
      for (let i = 0; i < key.length; i += 100) {
        const rows = await unwrap<Pick<Task, 'id' | 'title' | 'difficulty'>[]>(supabase.from('tasks').select('id, title, difficulty').in('id', key.slice(i, i + 100)))
        rows.forEach((r) => out.set(r.id, r))
      }
      return out
    },
  })
}
