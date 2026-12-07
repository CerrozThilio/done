import { Moon, Dumbbell, Sparkles, Sunrise, WalletCards, House, type LucideIcon } from 'lucide-react'

export const ROUTINE_STYLE: Record<string, { icon: LucideIcon; color: string }> = {
  'morgen-starter': { icon: Sunrise, color: '#ff9500' },
  'wg-wochenplan': { icon: House, color: '#34c759' },
  'fit-in-30': { icon: Dumbbell, color: '#ff3b30' },
  'geld-im-griff': { icon: WalletCards, color: '#30b0c7' },
  'abend-runterfahren': { icon: Moon, color: '#5856d6' },
}

export const routineStyle = (slug: string) => ROUTINE_STYLE[slug] ?? { icon: Sparkles, color: '#007aff' }
