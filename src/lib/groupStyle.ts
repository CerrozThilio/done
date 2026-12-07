import { Heart, House, Trophy, UsersRound, type LucideIcon } from 'lucide-react'
import type { GroupKind } from './types'

export const KIND_STYLE: Record<GroupKind, { icon: LucideIcon; color: string }> = {
  household: { icon: House, color: '#34c759' },
  partner: { icon: Heart, color: '#ff2d55' },
  friends: { icon: UsersRound, color: '#5856d6' },
  team: { icon: Trophy, color: '#ff9500' },
}
