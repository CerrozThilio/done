import { useEffect } from 'react'
import { formatAmount, useGoals } from '../lib/goals'
import { useCelebrate } from './Celebration'

const KEY = 'done:goals-celebrated'
const RECENT = 3 * 864e5

/** Feiert ein erreichtes Ziel genau einmal pro Gerät, egal ob durch Haken, Eintrag oder die Gruppe */
export function GoalWatcher() {
  const goals = useGoals()
  const celebrate = useCelebrate()
  useEffect(() => {
    if (!goals.data || goals.isFetching) return
    let seen: string[] = []
    try { seen = JSON.parse(localStorage.getItem(KEY) ?? '[]') as string[] } catch { /* unlesbar: neu beginnen */ }
    // Schlüssel mit Zeitpunkt: wird ein Ziel erhöht und erneut erreicht, gibt es wieder etwas zu feiern
    const key = (g: { id: string; achieved_at: string | null }) => `${g.id}@${g.achieved_at}`
    const fresh = goals.data.filter((g) => g.achieved_at && Date.now() - new Date(g.achieved_at).getTime() < RECENT && !seen.includes(key(g)))
    if (!fresh.length) return
    localStorage.setItem(KEY, JSON.stringify([...seen, ...fresh.map(key)].slice(-50)))
    setTimeout(() => celebrate(fresh.map((g) => ({ type: 'goal', title: g.title, result: formatAmount(g.current, g.unit), shared: Boolean(g.group_id) }))), 700)
  }, [goals.data, goals.isFetching, celebrate])
  return null
}
