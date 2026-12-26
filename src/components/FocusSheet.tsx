import { useState } from 'react'
import { Check } from 'lucide-react'
import { friendlyError } from '../lib/errors'
import { MAX_FOCUS, toggleFocus, useFocusAreas } from '../lib/focusAreas'
import { useCategories, useUpdateFocus } from '../lib/queries'
import type { Category } from '../lib/types'
import { Sheet } from './Sheet'
import { useToast } from './Toast'

/** Bereiche zum Antippen, höchstens drei */
export function FocusGrid({ categories, value, onChange, note }: {
  categories: Category[]; value: string[]; onChange: (ids: string[]) => void; note?: (c: Category) => string | null
}) {
  return (
    <div className="grid grid-cols-2 gap-2.5">
      {categories.map((c) => {
        const on = value.includes(c.id)
        const text = note?.(c)
        return (
          <button key={c.id} type="button" aria-pressed={on} onClick={() => onChange(toggleFocus(value, c.id))}
            className={`glass relative rounded-[18px] px-3.5 py-3 text-left transition active:scale-[0.98] ${on ? 'ring-2' : ''}`}
            style={on ? { ['--tw-ring-color' as string]: c.color } : undefined}>
            <span className="block h-2.5 w-2.5 rounded-full" style={{ background: c.color }} />
            <span className="mt-2 block text-[16px] font-semibold leading-tight">{c.name}</span>
            {text && <span className="text-[13px] text-muted">{text}</span>}
            {on && <span className="absolute right-2 top-2 grid h-5 w-5 place-items-center rounded-full text-white" style={{ background: c.color }}><Check size={13} strokeWidth={3} /></span>}
          </button>
        )
      })}
    </div>
  )
}

/** Den Fokus aus dem Start später ändern */
export function FocusSheet({ open, onClose }: { open: boolean; onClose: () => void }) {
  return <Sheet open={open} onClose={onClose} title="Dein Fokus"><FocusForm onDone={onClose} /></Sheet>
}

function FocusForm({ onDone }: { onDone: () => void }) {
  const categories = (useCategories().data ?? []).filter((c) => c.show_in_radar)
  const saved = useFocusAreas()
  const update = useUpdateFocus()
  const toast = useToast()
  const [ids, setIds] = useState(() => saved.map((c) => c.id))
  async function save() {
    try { await update.mutateAsync(ids); onDone() } catch (err) { toast(friendlyError(err), 'error') }
  }
  return (
    <div>
      <p className="-mt-2 mb-4 text-center text-[14px] leading-snug text-muted">Bis zu {MAX_FOCUS} Bereiche. Sie stehen auf Heute und in Entdecken vorn.</p>
      <FocusGrid categories={categories} value={ids} onChange={setIds} />
      <button className="btn-primary mt-5 w-full py-3.5 text-[17px]" disabled={update.isPending} onClick={save}>{ids.length ? 'Fertig' : 'Ohne Fokus weiter'}</button>
    </div>
  )
}
