/** Die Ansichten hinter dem Streifen auf Heute. Heute lädt sie vor, damit der Übergang sofort beginnt. */
export const statusPages = {
  level: () => import('../pages/LevelPage'),
  streak: () => import('../pages/StreakPage'),
  wheel: () => import('../pages/BalancePage'),
}

export function preloadStatusPages() {
  // Offline oder veraltet: Dann meldet sich der echte Aufruf beim Antippen
  for (const load of Object.values(statusPages)) load().catch(() => {})
}
