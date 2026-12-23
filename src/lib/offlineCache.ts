import { dehydrate, hydrate, type QueryClient } from '@tanstack/react-query'

/**
 * Letzter bekannter Stand auf dem Gerät: Done startet damit sofort und bleibt ohne Netz lesbar.
 * Gehört immer genau einem Konto und verschwindet beim Abmelden.
 */
const STORE_KEY = 'done:cache'
const VERSION = 2
const MAX_AGE = 14 * 864e5
const KEYS = new Set(['profile', 'categories', 'tasks', 'task-slots', 'completions', 'groups', 'group-members', 'routines', 'area-levels', 'area-content', 'feelings', 'thanks', 'week-reviews'])

// Set und Map kennt JSON nicht
export const encode = (value: unknown) => JSON.stringify(value, (_, v) =>
  v instanceof Set ? { $set: [...v] } : v instanceof Map ? { $map: [...v] } : v)
export const decode = (text: string) => JSON.parse(text, (_, v) =>
  v && typeof v === 'object' && Array.isArray(v.$set) ? new Set(v.$set) : v && typeof v === 'object' && Array.isArray(v.$map) ? new Map(v.$map) : v)

export function createOfflineCache(qc: QueryClient, storage: Pick<Storage, 'getItem' | 'setItem' | 'removeItem'>) {
  let user: string | null = null
  let timer: ReturnType<typeof setTimeout> | undefined

  function save() {
    timer = undefined
    if (!user) return
    try {
      const state = dehydrate(qc, {
        shouldDehydrateQuery: (q) => q.state.data !== undefined && KEYS.has(String(q.queryKey[0]))
          // Ein alter Stand „noch nicht eingerichtet“ würde das Onboarding ein zweites Mal öffnen
          && (q.queryKey[0] !== 'profile' || Boolean((q.state.data as { onboarded_at?: string | null }).onboarded_at)),
        shouldDehydrateMutation: () => false,
      })
      storage.setItem(STORE_KEY, encode({ version: VERSION, user, at: Date.now(), state }))
    } catch { /* Speicher voll oder gesperrt: dann eben ohne */ }
  }

  function restore(uid: string) {
    try {
      const raw = storage.getItem(STORE_KEY)
      if (!raw) return
      const saved = decode(raw)
      if (saved.version === VERSION && saved.user === uid && Date.now() - saved.at < MAX_AGE) {
        hydrate(qc, saved.state)
        // Nur zum Anzeigen: beim Öffnen trotzdem immer frisch laden
        void qc.invalidateQueries()
      } else storage.removeItem(STORE_KEY)
    } catch { /* unlesbar: normal laden */ }
  }

  qc.getQueryCache().subscribe((e) => {
    if (user && e.type === 'updated' && e.action.type === 'success') timer ??= setTimeout(save, 1000)
  })

  /** Bei jedem Konto-Wechsel aufrufen, bevor Daten angezeigt werden. null = abgemeldet. */
  return function switchUser(uid: string | null) {
    if (uid && uid === user) return
    if (user || !uid) qc.clear()
    if (!uid) { clearTimeout(timer); timer = undefined; try { storage.removeItem(STORE_KEY) } catch { /* egal */ } }
    user = uid
    if (uid) restore(uid)
  }
}
