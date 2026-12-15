import type { Difficulty } from './xp'
import type { Recurrence } from './schedule'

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
}

export interface Completion {
  id: string
  task_id: string
  user_id: string
  group_id: string | null
  category_id: string | null
  completed_on: string
  xp: number
}

export interface RoutineTemplate {
  id: string
  slug: string
  title: string
  description: string
  icon: string
  suggested_category: string
  routine_template_items: {
    id: string
    title: string
    difficulty: Difficulty
    recurrence: Recurrence
    weekdays: number[]
    sort_order: number
  }[]
}

export const GROUP_KIND_LABEL: Record<GroupKind, string> = {
  household: 'Haushalt / WG',
  partner: 'Partnerschaft',
  friends: 'Freunde',
  team: 'Team / Verein',
}
