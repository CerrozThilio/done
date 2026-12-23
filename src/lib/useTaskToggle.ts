import { useQueryClient } from '@tanstack/react-query'
import { useCompleteTask, useTotalXP } from './queries'
import { useToast } from '../components/Toast'
import { useCelebrate, type CelebrationItem } from '../components/Celebration'
import { friendlyError } from './errors'
import { levelFromXP, XP_BY_DIFFICULTY } from './xp'
import { claimProgress, milestoneCopy, rankMilestones, todayKey } from './progress'
import type { Task } from './types'
import { claimAreaLevels, levelName } from './areas'

const STREAK_SEEN_KEY = 'done:streak-celebrated'

export interface ToggleContext {
  /** War das die letzte offene Aufgabe des Tages? Dann gibt es den Tagesabschluss. */
  completesDay?: { tasks: number; xp: number }
}

export function useTaskToggle() {
  const toast = useToast()
  const complete = useCompleteTask()
  const total = useTotalXP()
  const celebrateAfter = useCelebrateAfter()

  return {
    pending: complete.isPending,
    async toggle(task: Task, date: string, isDoneByMe: boolean, ctx: ToggleContext = {}): Promise<boolean> {
      try {
        if (isDoneByMe) {
          await complete.mutateAsync({ taskId: task.id, date, undo: true })
          return true
        }
        const before = total.data ?? 0
        const result = await complete.mutateAsync({ taskId: task.id, date })
        const gained = result?.xp ?? XP_BY_DIFFICULTY[task.difficulty]
        void celebrateAfter(before, gained, date, ctx)
        return true
      } catch (err) {
        toast(friendlyError(err), 'error')
        return false
      }
    },
  }
}

/** Serie, Meilensteine, Level-up und Tagesabschluss nach einer Erledigung: alles serverseitig bestätigt */
export function useCelebrateAfter() {
  const toast = useToast()
  const celebrate = useCelebrate()
  const qc = useQueryClient()

  return async function celebrateAfter(before: number, gained: number, date: string, ctx: ToggleContext = {}, delay = 650) {
    const items: CelebrationItem[] = []
    const [claim, areaEvents] = await Promise.all([claimProgress(), claimAreaLevels()])
    if (claim) void qc.invalidateQueries({ queryKey: ['completions', 'progress'] })
    void qc.invalidateQueries({ queryKey: ['area-levels'] })

    // 0. Stufen-Aufstieg: der seltenste Moment zuerst
    areaEvents.filter((e) => e.kind === 'up').forEach((e) => items.push({ type: 'area', event: e }))

    // 1. Serie: einmal pro Tag, beim ersten Abhaken für heute
    const today = todayKey()
    if (claim && date === today && claim.streak.active_today && localStorage.getItem(STREAK_SEEN_KEY) !== today) {
      localStorage.setItem(STREAK_SEEN_KEY, today)
      items.push({ type: 'streak', streak: claim.streak })
    }

    // 2. Meilensteine: höchstens zwei als Bühne, der Rest als kurze Nachricht
    const fresh = rankMilestones(claim?.new ?? [])
    fresh.slice(0, 2).forEach((m) => items.push({ type: 'milestone', milestone: m }))
    fresh.slice(2).forEach((m, i) => setTimeout(() => toast(milestoneCopy(m).title, 'level'), 400 + i * 400))

    // Stufen: Bestätigung der Einstufung als kurze Nachricht (der Aufstieg kommt als erste Bühne, siehe oben)
    areaEvents.filter((e) => e.kind === 'confirmed').forEach((e, i) =>
      setTimeout(() => toast(`${e.name}: Stufe ${e.level} · ${levelName(e.level)} bestätigt`, 'level'), 600 + i * 400))

    // 3. Level-up (außer es wurde schon als Meilenstein gefeiert)
    const lvlBefore = levelFromXP(before).level
    const after = levelFromXP(before + gained)
    if (after.level > lvlBefore && !fresh.some((m) => m.kind === 'level' && m.threshold === after.level)) {
      items.push({ type: 'level', level: after.level, xpToNext: after.xpNeeded - after.xpIntoLevel })
    }

    // 4. Tag geschafft
    if (ctx.completesDay) items.push({ type: 'day', ...ctx.completesDay })

    // Normales Abhaken feiert die Zeile selbst (Haken, Funken, +XP); die Bühne nur für Besonderes
    if (items.length) setTimeout(() => celebrate(items), delay)
    return items
  }
}
