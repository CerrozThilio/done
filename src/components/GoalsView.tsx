import { useState } from 'react'
import { Link, useNavigate } from 'react-router-dom'
import { Plus, Target } from 'lucide-react'
import { useCategories, useDoneOneOffIds, useGroups, useTasks } from '../lib/queries'
import { nextStep, useGoals } from '../lib/goals'
import { GoalCard, GoalForm } from './Goals'
import { Sheet } from './Sheet'

/** Alle Ziele, eigene und gemeinsame */
export function GoalsView() {
  const goals = useGoals()
  const categories = useCategories()
  const groups = useGroups()
  const navigate = useNavigate()
  const tasks = useTasks()
  const doneIds = useDoneOneOffIds()
  const [creating, setCreating] = useState(false)
  const catById = new Map((categories.data ?? []).map((c) => [c.id, c]))
  const list = goals.data ?? []

  return (
    <div className="space-y-3">
      {goals.isPending ? <div className="glass h-32 animate-pulse rounded-[22px]" /> : list.length === 0 ? (
        <div className="card py-8 text-center">
          <Target size={34} className="mx-auto text-accent" />
          <p className="mt-3 text-[17px] font-semibold">Worauf arbeitest du hin?</p>
          <p className="mx-auto mt-1 max-w-72 text-[15px] leading-snug text-muted">Ein Umzug, ein neuer Job, 500 Kilometer: Du legst fest, was es ist und wie du hinkommst.</p>
        </div>
      ) : list.map((g) => {
        const cat = g.category_id ? catById.get(g.category_id) : undefined
        return <GoalCard key={g.id} goal={g} color={cat?.color ?? 'var(--accent)'} context={g.group_id ? groups.data?.find((x) => x.id === g.group_id)?.name : cat?.name}
          next={g.by_steps && doneIds.data ? nextStep(g.id, tasks.data ?? [], doneIds.data)?.title : undefined} />
      })}
      <button className="btn-primary w-full" onClick={() => setCreating(true)}><Plus size={18} strokeWidth={2.5} />Neues Ziel</button>
      <Link to="/entdecken?art=plan" className="block py-1 text-center text-[15px] font-semibold text-accent">Ideen für Ziele ansehen</Link>
      <Sheet open={creating} onClose={() => setCreating(false)} title="Neues Ziel">
        <GoalForm categories={categories.data ?? []} onDone={(id) => { setCreating(false); if (id) navigate(`/ziele/${id}`) }} />
      </Sheet>
    </div>
  )
}
