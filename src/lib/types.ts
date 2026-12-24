import type { Difficulty } from './xp'
import type { IntervalUnit, Recurrence } from './schedule'

export interface Profile {
  id: string
  display_name: string
}

/** Eigenes Profil mit Einstellungen (andere sehen nur id + display_name) */
export interface MyProfile extends Profile {
  onboarded_at: string | null
  focus_category_ids: string[]
  timezone: string
  reminder_enabled: boolean
  /** HH:MM:SS */
  reminder_time: string
  evening_enabled: boolean
  evening_time: string
  group_push: boolean
  week_enabled: boolean
  /** Erinnerung zur geplanten Uhrzeit */
  slot_push: boolean
}

export interface Category {
  id: string
  user_id: string
  name: string
  icon: string
  color: string
  show_in_radar: boolean
  sort_order: number
  archived_at: string | null
  /** Selbst gesetztes Wochenziel (erledigte Aufgaben pro Woche), null = noch keins */
  weekly_target?: number | null
}

export type GroupKind = 'household' | 'partner' | 'friends' | 'team'

export interface Group {
  id: string
  name: string
  kind: GroupKind
  invite_code: string
  created_by: string
}

export interface GroupMember {
  group_id: string
  user_id: string
  role: 'owner' | 'member'
  category_id: string | null
  /** Macht beim freiwilligen Vergleich aktiver Tage mit */
  league: boolean
  profiles?: Profile | null
}

export interface Task {
  id: string
  created_by: string
  group_id: string | null
  category_id: string | null
  assignee_id: string | null
  title: string
  note: string | null
  difficulty: Difficulty
  recurrence: Recurrence
  weekdays: number[]
  due_date: string | null
  archived_at: string | null
  created_at: string
  routine_id: string | null
  interval_count: number | null
  interval_unit: IntervalUnit | null
  /** true: ab dem letzten Mal, false: fester Takt */
  interval_from_done: boolean
  snoozed_until: string | null
  goal_id: string | null
  goal_amount: number
  /** Reihenfolge in einem Ziel in Schritten */
  step_order: number | null
}

/** Uhrzeit einer Aufgabe, immer nur für mich. day null: gilt jedes Mal. start_min null: an diesem Tag ohne Uhrzeit. */
export interface TaskSlot {
  task_id: string
  day: string | null
  /** Minuten seit Mitternacht */
  start_min: number | null
  minutes: number
}

export interface Completion {
  id: string
  task_id: string
  user_id: string
  group_id: string | null
  category_id: string | null
  completed_on: string
  xp: number
  created_at: string
}

export interface GoalEntry {
  id: string
  goal_id: string
  user_id: string
  completion_id: string | null
  value: number
  note: string | null
  entry_date: string
  created_at: string
}

export interface Goal {
  id: string
  created_by: string
  group_id: string | null
  category_id: string | null
  title: string
  /** sum: sammelt Beiträge. level: ein Stand, der steigen oder fallen darf. */
  kind: 'sum' | 'level'
  /** Ziel in Schritten: der Zielwert ist die Zahl der Schritte */
  by_steps: boolean
  unit: string
  start_value: number
  target_value: number
  due_date: string | null
  achieved_at: string | null
  created_at: string
  current: number
  best: number | null
  by_user: { user_id: string; value: number }[]
  /** Die letzten 60, neueste zuerst */
  entries: GoalEntry[]
}

export interface Thanks { completion_id: string; from_user: string; to_user: string; group_id: string }

export interface TemplateItem {
  id: string
  title: string
  instruction: string | null
  duration_sec: number | null
  /** Geschätzte Dauer, wenn es keinen Timer gibt */
  estimate_sec?: number | null
  difficulty: Difficulty
  recurrence: Recurrence
  weekdays: number[]
  sort_order: number
}

export interface RoutineTemplate {
  id: string
  slug: string
  /** routine = Schritte für den Player, pack = Aufgaben-Set (auch für Gruppen) */
  kind: 'routine' | 'pack'
  title: string
  description: string
  icon: string
  suggested_category: string
  goal: string | null
  recurrence: Recurrence
  weekdays: number[]
  difficulty: Difficulty
  duration_min: number | null
  /** Für wen oder wann die Vorlage passt */
  fit?: string | null
  /** Warum sie so aufgebaut ist */
  why?: string | null
  /** Was reicht, wenn wenig Zeit ist (nur Routinen) */
  short_version?: string | null
  sources?: { label: string; url: string }[]
  /** Worauf sie beruht, wenn es keine Quelle gibt */
  basis?: string | null
  /** Beleg für große Nachfrage, z. B. Aufrufe oder Umfragen. Nur gesetzt, wenn es einen gibt. */
  trend?: string | null
  /** Wann der Inhalt zuletzt geprüft wurde */
  checked_on?: string | null
  routine_template_items: TemplateItem[]
}

export interface RoutineStep {
  id: string
  title: string
  instruction: string | null
  duration_sec: number | null
  /** Geschätzte Dauer, wenn es keinen Timer gibt */
  estimate_sec?: number | null
  sort_order: number
}

export interface Routine {
  id: string
  template_id: string | null
  title: string
  description: string | null
  icon: string
  routine_steps: RoutineStep[]
}

export const GROUP_KIND_LABEL: Record<GroupKind, string> = {
  household: 'Haushalt / WG',
  partner: 'Partnerschaft',
  friends: 'Freunde',
  team: 'Team / Verein',
}
