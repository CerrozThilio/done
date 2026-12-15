import { useState } from 'react'
import { Link } from 'react-router-dom'
import { ChevronLeft, ChevronRight } from 'lucide-react'
import { supabase } from '../lib/supabase'
import { useProfile, useUpdateProfile } from '../lib/queries'
import { useToast } from '../components/Toast'
import { friendlyError } from '../lib/errors'
import { ReminderSetup } from '../components/ReminderSetup'

export default function ProfilePage() {
  const profile = useProfile()
  const updateProfile = useUpdateProfile()
  const toast = useToast()
  const [name, setName] = useState<string | null>(null)
  const initial = (profile.data?.display_name ?? '?').slice(0, 1).toUpperCase()

  return (
    <div className="space-y-6">
      <Link to="/" className="-ml-1.5 inline-flex items-center gap-0.5 pt-2 text-[17px] text-accent"><ChevronLeft size={24} />Heute</Link>
      <header className="flex flex-col items-center text-center">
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
        <h2 className="label">Lebensbereiche</h2>
        <Link to="/fortschritt?bereiche=1" className="glass flex items-center justify-between rounded-[22px] px-4 py-3 text-[16px]">
          Am Lebensrad anpassen <ChevronRight size={18} className="text-muted" />
        </Link>
      </section>

      <div className="glass overflow-hidden rounded-[22px]">
        <button className="w-full px-4 py-3 text-center text-[16px] text-danger" onClick={() => supabase.auth.signOut()}>Abmelden</button>
      </div>
      <p className="pb-2 text-center text-[12px] text-muted">Done · v0.6</p>
    </div>
  )
}
