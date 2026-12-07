import { useState } from 'react'
import { ChevronRight } from 'lucide-react'
import { IconTile } from '../components/IconTile'
import { routineStyle } from '../lib/routineStyle'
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
    <div className="space-y-5">
      <header className="pt-3">
        <h1 className="large-title">Routinen</h1>
        <p className="mt-1 text-[15px] text-muted">Vorlagen zum Übernehmen. Danach gehören sie dir, du kannst alles anpassen.</p>
      </header>

      {templates.isLoading ? (
        <div className="glass h-60 animate-pulse rounded-[22px]" />
      ) : (
        <div className="glass divide-y divide-hairline overflow-hidden rounded-[22px]">
          {(templates.data ?? []).map((t) => {
            const st = routineStyle(t.slug)
            return (
              <button key={t.id} onClick={() => open(t)} className="flex w-full items-center gap-3 px-4 py-3.5 text-left active:bg-fill">
                <IconTile icon={st.icon} color={st.color} size={44} />
                <div className="min-w-0 flex-1">
                  <p className="text-[16px] font-semibold">{t.title}</p>
                  <p className="line-clamp-2 text-[13px] leading-snug text-muted">{t.description}</p>
                </div>
                <ChevronRight size={18} className="shrink-0 text-muted" />
              </button>
            )
          })}
        </div>
      )}

      <Sheet open={Boolean(selected)} onClose={() => setSelected(null)} title={selected?.title ?? ''}>
        {selected && (() => {
          const st = routineStyle(selected.slug)
          const xp = selected.routine_template_items.reduce((s, i) => s + XP_BY_DIFFICULTY[i.difficulty], 0)
          return (
            <div className="space-y-5">
              <div className="flex flex-col items-center text-center">
                <IconTile icon={st.icon} color={st.color} size={64} />
                <p className="mt-3 max-w-72 text-[15px] text-muted">{selected.description}</p>
                <p className="mt-1 text-[13px] text-muted">{selected.routine_template_items.length} Aufgaben · bis zu <span className="font-semibold text-xp">{xp} XP</span> pro Durchlauf</p>
              </div>
              <div className="divide-y divide-hairline overflow-hidden rounded-[18px] bg-fill">
                {selected.routine_template_items.map((i) => (
                  <div key={i.id} className="flex items-center gap-3 px-4 py-3">
                    <div className="flex-1">
                      <p className="text-[15px]">{i.title}</p>
                      <p className="text-[12px] text-muted">{describeRecurrence(i)}</p>
                    </div>
                    <span className="text-[13px] font-semibold text-xp">+{XP_BY_DIFFICULTY[i.difficulty]}</span>
                  </div>
                ))}
              </div>
              <div>
                <label className="label" htmlFor="rcat">Zählt für</label>
                <select id="rcat" className="input" value={categoryId} onChange={(e) => setCategoryId(e.target.value)}>
                  {(categories.data ?? []).map((c) => <option key={c.id} value={c.id}>{c.name}</option>)}
                </select>
              </div>
              <button className="btn-primary w-full" onClick={onAdopt} disabled={adopt.isPending || !categoryId}>Routine übernehmen</button>
            </div>
          )
        })()}
      </Sheet>
    </div>
  )
}
