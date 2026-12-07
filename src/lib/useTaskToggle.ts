import { useCompleteTask, useTotalXP } from './queries'
import { useToast } from '../components/Toast'
import { friendlyError } from './errors'
import { levelFromXP, XP_BY_DIFFICULTY } from './xp'
import type { Task } from './types'

export function useTaskToggle() {
  const toast = useToast()
  const complete = useCompleteTask()
  const total = useTotalXP()

  return {
    pending: complete.isPending,
    async toggle(task: Task, date: string, isDoneByMe: boolean) {
      try {
        if (isDoneByMe) {
          await complete.mutateAsync({ taskId: task.id, date, undo: true })
          return
        }
        const before = total.data ?? 0
        const result = await complete.mutateAsync({ taskId: task.id, date })
        const gained = result?.xp ?? XP_BY_DIFFICULTY[task.difficulty]
        navigator.vibrate?.(30)
        toast(`+${gained} XP`, 'xp')
        const lvlBefore = levelFromXP(before).level
        const lvlAfter = levelFromXP(before + gained).level
        if (lvlAfter > lvlBefore) setTimeout(() => toast(`Level ${lvlAfter} erreicht! 🎉`, 'level'), 500)
      } catch (err) {
        toast(friendlyError(err), 'error')
      }
    },
  }
}
