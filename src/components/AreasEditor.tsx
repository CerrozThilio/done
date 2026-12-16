import { useState } from 'react'
import { Minus, Plus } from 'lucide-react'
import { useCategories, useSaveCategory } from '../lib/queries'
import { useToast } from './Toast'
import { Switch } from './Switch'
import { friendlyError } from '../lib/errors'

// iOS-Systemfarben
const COLORS = ['#ff3b30', '#ff9500', '#ffcc00', '#34c759', '#30b0c7', '#007aff', '#5856d6', '#af52de', '#ff2d55', '#a2845e', '#8e8e93']

/** Lebensbereiche fürs Rad: zeigen, ausblenden, entfernen, neu anlegen */
export function AreasEditor() {
  const categories = useCategories()
  const saveCategory = useSaveCategory()
  const toast = useToast()
  const [newCat, setNewCat] = useState('')
  const [color, setColor] = useState(COLORS[5])
  const [editing, setEditing] = useState(false)
  const visibleCount = (categories.data ?? []).filter((c) => c.show_in_radar).length

  async function addCategory(e: React.FormEvent) {
    e.preventDefault()
    const name = newCat.trim()
    if (!name) return
    if ((categories.data ?? []).some((c) => !c.archived_at && c.name.trim().toLowerCase() === name.toLowerCase())) {
      toast('Den Bereich gibt es schon.', 'error')
      return
    }
    try {
      await saveCategory.mutateAsync({ patch: { name, color, icon: '', sort_order: (categories.data?.length ?? 0) + 1 } })
      setNewCat('')
    } catch (err) { toast(friendlyError(err), 'error') }
  }

  return (
    <div className="space-y-6">
      <section>
        <div className="flex items-baseline justify-between">
          <h3 className="label">Im Rad zeigen</h3>
          <button className="mb-1.5 px-1 text-[15px] font-semibold text-accent" onClick={() => setEditing(!editing)}>{editing ? 'Fertig' : 'Bearbeiten'}</button>
        </div>
        <div className="glass divide-y divide-hairline overflow-hidden rounded-[22px]">
          {(categories.data ?? []).map((c) => (
            <div key={c.id} className="flex min-h-[52px] items-center gap-3 px-4 py-2.5">
              {editing && (
                <button
                  className="grid h-[22px] w-[22px] shrink-0 place-items-center rounded-full bg-danger text-white"
                  aria-label={`${c.name} entfernen`}
                  onClick={() => window.confirm(`„${c.name}“ entfernen? Bisherige XP bleiben erhalten.`) && saveCategory.mutate({ id: c.id, patch: { archived_at: new Date().toISOString() } })}
                >
                  <Minus size={14} strokeWidth={3} />
                </button>
              )}
              <span className="h-3.5 w-3.5 shrink-0 rounded-full" style={{ background: c.color }} />
              <span className="flex-1 text-[16px]">{c.name}</span>
              {!editing && <Switch checked={c.show_in_radar} label={`${c.name} im Rad zeigen`} onChange={(v) => saveCategory.mutate({ id: c.id, patch: { show_in_radar: v } })} />}
            </div>
          ))}
        </div>
        <p className="mt-2 px-4 text-[13px] text-muted">{visibleCount} sichtbar. Ab drei Bereichen wird das Rad aussagekräftig.</p>
      </section>

      <section>
        <h3 className="label">Neuer Bereich</h3>
        <form onSubmit={addCategory} className="card space-y-4">
          <div className="flex flex-wrap gap-2.5">
            {COLORS.map((c) => (
              <button
                type="button" key={c} onClick={() => setColor(c)} aria-label={`Farbe ${c}`}
                className={`h-8 w-8 rounded-full transition ${color === c ? 'ring-2 ring-offset-2 ring-offset-transparent' : ''}`}
                style={{ background: c, ['--tw-ring-color' as string]: c }}
              />
            ))}
          </div>
          <div className="flex gap-2">
            <input aria-label="Name des Bereichs" className="input" value={newCat} onChange={(e) => setNewCat(e.target.value)} placeholder="z. B. Lernen" maxLength={30} />
            <button className="btn-primary aspect-square px-0" disabled={!newCat.trim() || saveCategory.isPending} aria-label="Bereich hinzufügen"><Plus size={20} strokeWidth={2.5} /></button>
          </div>
        </form>
      </section>
    </div>
  )
}
