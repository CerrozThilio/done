import { useState } from 'react'
import { Minus, Plus } from 'lucide-react'
import { supabase } from '../lib/supabase'
import { useCategories, useProfile, useSaveCategory, useUpdateProfile } from '../lib/queries'
import { useToast } from '../components/Toast'
import { Switch } from '../components/Switch'
import { friendlyError } from '../lib/errors'
import { ReminderSetup } from '../components/ReminderSetup'

// iOS-Systemfarben
const COLORS = ['#ff3b30', '#ff9500', '#ffcc00', '#34c759', '#30b0c7', '#007aff', '#5856d6', '#af52de', '#ff2d55', '#a2845e', '#8e8e93']

export default function ProfilePage() {
  const profile = useProfile()
  const categories = useCategories()
  const saveCategory = useSaveCategory()
  const updateProfile = useUpdateProfile()
  const toast = useToast()
  const [name, setName] = useState<string | null>(null)
  const [newCat, setNewCat] = useState('')
  const [color, setColor] = useState(COLORS[5])
  const [editing, setEditing] = useState(false)

  const visibleCount = (categories.data ?? []).filter((c) => c.show_in_radar).length
  const initial = (profile.data?.display_name ?? '?').slice(0, 1).toUpperCase()

  async function addCategory(e: React.FormEvent) {
    e.preventDefault()
    if (!newCat.trim()) return
    try {
      await saveCategory.mutateAsync({ patch: { name: newCat.trim(), color, icon: '', sort_order: (categories.data?.length ?? 0) + 1 } })
      setNewCat('')
    } catch (err) { toast(friendlyError(err), 'error') }
  }

  return (
    <div className="space-y-6">
      <header className="flex flex-col items-center pt-6 text-center">
        <div className="grid h-20 w-20 place-items-center rounded-full bg-gradient-to-b from-[#a1a1aa] to-[#71717a] text-[34px] font-semibold text-white">{initial}</div>
        <h1 className="mt-3 text-[24px] font-bold tracking-tight">{profile.data?.display_name ?? ' '}</h1>
      </header>

      <section>
        <h2 className="label">Anzeigename</h2>
        <form
          className="glass flex items-center gap-2 rounded-[22px] py-1.5 pl-4 pr-1.5"
          onSubmit={async (e) => {
            e.preventDefault()
            if (!name?.trim()) return
            try { await updateProfile.mutateAsync(name.trim()); toast('Gespeichert'); setName(null) } catch (err) { toast(friendlyError(err), 'error') }
          }}
        >
          <input id="dname" aria-label="Anzeigename" className="min-w-0 flex-1 bg-transparent py-2 text-[16px] outline-none" value={name ?? profile.data?.display_name ?? ''} onChange={(e) => setName(e.target.value)} maxLength={40} />
          {name !== null && <button className="btn-primary px-4 py-2">Sichern</button>}
        </form>
        <p className="mt-2 px-4 text-[13px] text-muted">Sehen nur Menschen in deinen Gruppen.</p>
      </section>

      <section>
        <h2 className="label">Erinnerungen</h2>
        <div className="card"><ReminderSetup /></div>
      </section>

      <section>
        <div className="flex items-baseline justify-between">
          <h2 className="label">Lebensbereiche im Radar</h2>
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
              {!editing && <Switch checked={c.show_in_radar} label={`${c.name} im Radar zeigen`} onChange={(v) => saveCategory.mutate({ id: c.id, patch: { show_in_radar: v } })} />}
            </div>
          ))}
        </div>
        <p className="mt-2 px-4 text-[13px] text-muted">{visibleCount} sichtbar. Ab drei Bereichen wird das Rad aussagekräftig.</p>
      </section>

      <section>
        <h2 className="label">Neuer Bereich</h2>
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

      <div className="glass overflow-hidden rounded-[22px]">
        <button className="w-full px-4 py-3 text-center text-[16px] text-danger" onClick={() => supabase.auth.signOut()}>Abmelden</button>
      </div>
      <p className="pb-2 text-center text-[12px] text-muted">Done · v0.4</p>
    </div>
  )
}
