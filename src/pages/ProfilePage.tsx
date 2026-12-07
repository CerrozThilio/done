import { useState } from 'react'
import { Archive, Eye, EyeOff, LogOut, Plus } from 'lucide-react'
import { supabase } from '../lib/supabase'
import { useCategories, useProfile, useSaveCategory, useUpdateProfile } from '../lib/queries'
import { useToast } from '../components/Toast'
import { friendlyError } from '../lib/errors'

const ICONS = ['⭐', '📚', '🎸', '🌱', '✈️', '🧠', '🍳', '🐶', '🎮', '🙏', '🛠️', '🎯']
const COLORS = ['#8b5cf6', '#22d3ee', '#ef4444', '#f97316', '#10b981', '#ec4899', '#f59e0b', '#64748b']

export default function ProfilePage() {
  const profile = useProfile()
  const categories = useCategories()
  const saveCategory = useSaveCategory()
  const updateProfile = useUpdateProfile()
  const toast = useToast()
  const [name, setName] = useState<string | null>(null)
  const [newCat, setNewCat] = useState('')
  const [icon, setIcon] = useState(ICONS[0])

  const visibleCount = (categories.data ?? []).filter((c) => c.show_in_radar).length

  async function addCategory(e: React.FormEvent) {
    e.preventDefault()
    if (!newCat.trim()) return
    try {
      await saveCategory.mutateAsync({
        patch: { name: newCat.trim(), icon, color: COLORS[(categories.data?.length ?? 0) % COLORS.length], sort_order: (categories.data?.length ?? 0) + 1 },
      })
      setNewCat('')
    } catch (err) { toast(friendlyError(err), 'error') }
  }

  return (
    <div className="space-y-4">
      <header className="pt-2">
        <h1 className="text-2xl font-black">Profil</h1>
      </header>

      <form
        className="card space-y-2"
        onSubmit={async (e) => {
          e.preventDefault()
          if (!name?.trim()) return
          try { await updateProfile.mutateAsync(name.trim()); toast('Gespeichert'); setName(null) } catch (err) { toast(friendlyError(err), 'error') }
        }}
      >
        <label className="label" htmlFor="dname">Anzeigename (sehen deine Gruppen)</label>
        <div className="flex gap-2">
          <input id="dname" className="input" value={name ?? profile.data?.display_name ?? ''} onChange={(e) => setName(e.target.value)} maxLength={40} />
          <button className="btn-primary" disabled={name === null}>Speichern</button>
        </div>
      </form>

      <section className="card">
        <h2 className="font-bold">Lebensbereiche</h2>
        <p className="mb-3 text-sm text-muted">Das Auge steuert, was im Radar erscheint ({visibleCount} sichtbar, mindestens 3 empfohlen).</p>
        <ul className="space-y-1.5">
          {(categories.data ?? []).map((c) => (
            <li key={c.id} className="flex items-center gap-3 rounded-xl bg-panel-2 px-3 py-2">
              <span className="text-xl">{c.icon}</span>
              <span className="h-2.5 w-2.5 rounded-full" style={{ background: c.color }} />
              <span className={`flex-1 ${c.show_in_radar ? '' : 'text-muted'}`}>{c.name}</span>
              <button
                className="rounded-lg p-1.5 hover:bg-line"
                aria-label={c.show_in_radar ? `${c.name} im Radar ausblenden` : `${c.name} im Radar zeigen`}
                onClick={() => saveCategory.mutate({ id: c.id, patch: { show_in_radar: !c.show_in_radar } })}
              >
                {c.show_in_radar ? <Eye size={18} /> : <EyeOff size={18} className="text-muted" />}
              </button>
              <button
                className="rounded-lg p-1.5 text-muted hover:bg-line"
                aria-label={`${c.name} archivieren`}
                onClick={() => window.confirm(`„${c.name}“ archivieren? Bisherige XP bleiben erhalten.`) && saveCategory.mutate({ id: c.id, patch: { archived_at: new Date().toISOString() } })}
              >
                <Archive size={18} />
              </button>
            </li>
          ))}
        </ul>

        <form onSubmit={addCategory} className="mt-4 space-y-2">
          <label className="label" htmlFor="ncat">Eigenen Bereich hinzufügen</label>
          <div className="flex flex-wrap gap-1.5">
            {ICONS.map((i) => (
              <button type="button" key={i} onClick={() => setIcon(i)} className={`h-9 w-9 rounded-lg text-lg ${icon === i ? 'bg-brand' : 'bg-panel-2'}`} aria-label={`Symbol ${i}`}>{i}</button>
            ))}
          </div>
          <div className="flex gap-2">
            <input id="ncat" className="input" value={newCat} onChange={(e) => setNewCat(e.target.value)} placeholder="z. B. Lernen" maxLength={30} />
            <button className="btn-primary" disabled={!newCat.trim() || saveCategory.isPending} aria-label="Bereich hinzufügen"><Plus size={18} /></button>
          </div>
        </form>
      </section>

      <button className="btn-ghost w-full" onClick={() => supabase.auth.signOut()}><LogOut size={16} />Abmelden</button>
      <p className="pb-4 text-center text-xs text-muted">Done · Arbeitstitel · v0.1</p>
    </div>
  )
}
