export type Difficulty = 'easy' | 'medium' | 'hard'

export const XP_BY_DIFFICULTY: Record<Difficulty, number> = { easy: 10, medium: 25, hard: 50 }

export const DIFFICULTY_LABEL: Record<Difficulty, string> = {
  easy: 'Leicht',
  medium: 'Mittel',
  hard: 'Schwer',
}

/**
 * Sanft steigende Level-Kurve: Level L -> L+1 braucht 100 + 25 * (L - 1) XP.
 * Level 2 nach 100 XP, Level 10 nach 1.800 XP, Level 20 nach 6.175 XP.
 * Bewusst nicht exponentiell, damit Fortschritt auch nach Monaten spürbar bleibt.
 */
export function xpForNextLevel(level: number): number {
  return 100 + 25 * (Math.max(1, level) - 1)
}

export function xpAtLevelStart(level: number): number {
  const n = Math.max(1, level) - 1
  // Summe über k = 1..n von (100 + 25 * (k - 1))
  return 100 * n + (25 * n * (n - 1)) / 2
}

export interface LevelInfo {
  level: number
  totalXP: number
  xpIntoLevel: number
  xpNeeded: number
  progress: number // 0..1
}

export function levelFromXP(totalXP: number): LevelInfo {
  const xp = Math.max(0, Math.floor(totalXP))
  let level = 1
  while (xpAtLevelStart(level + 1) <= xp) level++
  const start = xpAtLevelStart(level)
  const needed = xpForNextLevel(level)
  return { level, totalXP: xp, xpIntoLevel: xp - start, xpNeeded: needed, progress: (xp - start) / needed }
}
