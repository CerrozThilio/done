import { useState } from 'react'
import { Link } from 'react-router-dom'
import { ChevronLeft, ChevronRight, Download } from 'lucide-react'
import { supabase } from '../lib/supabase'
import { useProfile, useUpdateProfile } from '../lib/queries'
import { useToast } from '../components/Toast'
import { friendlyError } from '../lib/errors'
import { ReminderSetup } from '../components/ReminderSetup'
import { disablePushOnThisDevice } from '../lib/push'
import { CalendarConnect } from '../components/CalendarConnect'
import { disconnectGoogle, useCalendarStatus } from '../lib/calendarSync'
import { FocusSheet } from '../components/FocusSheet'
import { useFocusAreas } from '../lib/focusAreas'
import { LegalLinks } from './LoginPage'

/** Erinnerungen dieses Geräts gehören zum Konto: beim Abmelden mit abmelden */
async function signOut() {
  try { await disablePushOnThisDevice() } catch (err) { console.error(err) }
  await supabase.auth.signOut()
}

async function exportData() {
  const { data, error } = await supabase.rpc('export_my_data')
  if (error) throw error
  const blob = new Blob([JSON.stringify(data, null, 2)], { type: 'application/json' })
  const url = URL.createObjectURL(blob)
  const a = document.createElement('a')
  a.href = url
  a.download = `done-daten-${new Date().toISOString().slice(0, 10)}.json`
  a.click()
  setTimeout(() => URL.revokeObjectURL(url), 1000)
}

export default function ProfilePage() {
  const profile = useProfile()
  const calendar = useCalendarStatus()
  const updateProfile = useUpdateProfile()
  const toast = useToast()
  const focus = useFocusAreas()
  const [focusOpen, setFocusOpen] = useState(false)
  const [name, setName] = useState<string | null>(null)
  const [busy, setBusy] = useState<'export' | 'delete' | null>(null)

  async function onExport() {
    setBusy('export')
    try { await exportData(); toast('Export heruntergeladen') } catch (err) { toast(friendlyError(err), 'error') } finally { setBusy(null) }
  }

  async function onDelete() {
    if (!window.confirm('Konto wirklich löschen? Deine Aufgaben, Punkte, Lebensbereiche und Einstellungen werden endgültig gelöscht. Das lässt sich nicht rückgängig machen.')) return
    const typed = window.prompt('Zur Sicherheit: Tippe LÖSCHEN ein.')
    if (typed?.trim().toUpperCase() !== 'LÖSCHEN') { if (typed !== null) toast('Nicht gelöscht: Das Wort stimmte nicht.', 'error'); return }
    setBusy('delete')
    try {
      try { await disablePushOnThisDevice() } catch (err) { console.error(err) }
      // Solange das Konto noch da ist: den Kalender „Done“ bei Google wieder entfernen
      if (calendar.data?.google) try { await disconnectGoogle() } catch (err) { console.error(err) }
      const { error } = await supabase.rpc('delete_my_account')
      if (error) throw error
      await supabase.auth.signOut({ scope: 'local' })
    } catch (err) { toast(friendlyError(err), 'error'); setBusy(null) }
  }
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

      {calendar.data && (
        <section>
          <h2 className="label">Kalender</h2>
          <CalendarConnect />
        </section>
      )}

      <section>
        <h2 className="label">Lebensbereiche</h2>
        <div className="glass divide-y divide-hairline overflow-hidden rounded-[22px]">
          <button className="flex w-full items-center gap-3 px-4 py-3 text-left text-[16px]" onClick={() => setFocusOpen(true)}>
            <span className="shrink-0">Dein Fokus</span>
            <span className="min-w-0 flex-1 truncate text-right text-[15px] text-muted">{focus.map((c) => c.name).join(', ') || 'Wählen'}</span>
            <ChevronRight size={18} className="shrink-0 text-muted" />
          </button>
          <Link to="/fortschritt?bereiche=1" className="flex items-center justify-between px-4 py-3 text-[16px]">
            Am Lebensrad anpassen <ChevronRight size={18} className="text-muted" />
          </Link>
        </div>
        <FocusSheet open={focusOpen} onClose={() => setFocusOpen(false)} />
      </section>

      <section>
        <h2 className="label">Deine Daten</h2>
        <div className="glass divide-y divide-hairline overflow-hidden rounded-[22px]">
          <button className="flex w-full items-center justify-between px-4 py-3 text-left text-[16px]" onClick={onExport} disabled={busy !== null}>
            {busy === 'export' ? 'Wird vorbereitet …' : 'Daten exportieren'} <Download size={18} className="text-muted" />
          </button>
          <Link to="/datenschutz" className="flex items-center justify-between px-4 py-3 text-[16px]">
            Datenschutz <ChevronRight size={18} className="text-muted" />
          </Link>
        </div>
      </section>

      <div className="glass divide-y divide-hairline overflow-hidden rounded-[22px]">
        <button className="w-full px-4 py-3 text-center text-[16px] text-danger" onClick={() => void signOut()} disabled={busy !== null}>Abmelden</button>
        <button className="w-full px-4 py-3 text-center text-[15px] text-muted" onClick={onDelete} disabled={busy !== null}>{busy === 'delete' ? 'Wird gelöscht …' : 'Konto löschen'}</button>
      </div>
      <LegalLinks />
      <p className="pb-2 text-center text-[12px] text-muted">Done · v1.14</p>
    </div>
  )
}
