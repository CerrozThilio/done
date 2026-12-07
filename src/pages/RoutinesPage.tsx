import { useState } from 'react'
import { Check } from 'lucide-react'
import { useAdoptRoutine, useCategories, useRoutineTemplates } from '../lib/queries'
import { describeRecurrence } from '../lib/schedule'
import { XP_BY_DIFFICULTY } from '../lib/xp'
import { Sheet } from '../components/Sheet'
import { useToast } from '../components/Toast'
import { friendlyError } from '../lib/errors'
import type { RoutineTemplate } from '../lib/types'

export default function RoutinesPage() {
  const templates = useRoutineTemplates()
  const categories = useCategories()
  const adopt = useAdoptRoutine()
  const toast = useToast()
  const [selected, setSelected] = useState<RoutineTemplate | null>(null)
  const [categoryId, setCategoryId] = useState('')

  function open(t: RoutineTemplate) {
    setSelected(t)
    setCategoryId(categories.data?.find((c) => c.name === t.suggested_category)?.id ?? categories.data?.[0]?.id ?? '')
  }

  async function onAdopt() {
    if (!selected || !categoryId) return
    try {
      const n = await adopt.mutateAsync({ templateId: selected.id, categoryId })
      toast(`${n} Aufgaben übernommen`)
      setSelected(null)
    } catch (err) { toast(friendlyError(err), 'error') }
  }

  return (
    <div className="space-y-4">
      <header className="pt-2">
        <h1 className="text-2xl font-black">Routinen</h1>
        <p className="text-muted">Vorlagen zum Übernehmen. Danach gehören sie dir und du kannst alles anpassen.</p>
      </header>

      {templates.isLoading ? (
        <div className="h-40 animate-pulse rounded-2xl bg-panel" />
      ) : (
        <div className="grid gap-3">
          {(templates.data ?? []).map((t) => {
            const xp = t.routine_template_items.reduce((s, i) => s + XP_BY_DIFFICULTY[i.difficulty], 0)
            return (
              <button key={t.id} onClick={() => open(t)} className="card text-left hover:border-brand">
                <div className="flex items-start gap-3">
                  <span className="text-4xl">{t.icon}</span>
                  <div className="flex-1">
                    <p className="font-bold">{t.title}</p>
                    <p className="text-sm text-muted">{t.description}</p>
                    <p className="mt-2 text-xs text-muted">{t.routine_template_items.length} Aufgaben · bis zu <span className="text-xp">{xp} XP</span> pro Durchlauf</p>
                  </div>
                </div>
              </button>
            )
          })}
        </div>
      )}

      <Sheet open={Boolean(selected)} onClose={() => setSelected(null)} title={selected ? `${selected.icon} ${selected.title}` : ''}>
        {selected && (
          <div className="space-y-4">
            <ul className="space-y-2">
              {selected.routine_template_items.map((i) => (
                <li key={i.id} className="flex items-center gap-3 rounded-xl bg-panel-2 p-3">
                  <Check size={16} className="text-muted" />
                  <div className="flex-1">
                    <p className="text-sm font-medium">{i.title}</p>
                    <p className="text-xs text-muted">{describeRecurrence(i)}</p>
                  </div>
                  <span className="chip bg-xp/15 text-xp">+{XP_BY_DIFFICULTY[i.difficulty]}</span>
                </li>
              ))}
            </ul>
            <div>
              <label className="label" htmlFor="rcat">Zählt für den Bereich</label>
              <select id="rcat" className="input" value={categoryId} onChange={(e) => setCategoryId(e.target.value)}>
                {(categories.data ?? []).map((c) => <option key={c.id} value={c.id}>{c.icon} {c.name}</option>)}
              </select>
            </div>
            <button className="btn-primary w-full" onClick={onAdopt} disabled={adopt.isPending || !categoryId}>Routine übernehmen</button>
          </div>
        )}
      </Sheet>
    </div>
  )
}
