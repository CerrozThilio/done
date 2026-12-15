import { useState } from 'react'
import { BellRing } from 'lucide-react'
import { pushState } from '../lib/push'
import { useProfile } from '../lib/queries'
import { Sheet } from './Sheet'
import { ReminderSetup } from './ReminderSetup'

const DISMISSED_KEY = 'done:reminder-nudge-dismissed'

/** Würde die Einladung gerade erscheinen? Heute zeigt immer nur einen Hinweis gleichzeitig. */
export function reminderNudgePending(reminderEnabled: boolean | undefined): boolean {
  if (reminderEnabled !== false || localStorage.getItem(DISMISSED_KEY) === '1') return false
  const state = pushState()
  return !(state === 'unconfigured' || state === 'unsupported' || state === 'denied')
}

/** Einmalige, freundliche Einladung auf „Heute“, Erinnerungen einzurichten */
export function ReminderNudge() {
  const profile = useProfile()
  const [dismissed, setDismissed] = useState(() => localStorage.getItem(DISMISSED_KEY) === '1')
  const [open, setOpen] = useState(false)
  const state = pushState()

  if (dismissed || !profile.data || profile.data.reminder_enabled) return null
  if (state === 'unconfigured' || state === 'unsupported' || state === 'denied') return null

  const dismiss = () => { localStorage.setItem(DISMISSED_KEY, '1'); setDismissed(true) }

  return (
    <>
      <section className="card flex gap-3.5">
        <span className="grid h-11 w-11 shrink-0 place-items-center rounded-[12px] bg-accent text-white"><BellRing size={22} /></span>
        <div className="flex-1">
          <p className="text-[16px] font-semibold">Soll ich dich erinnern?</p>
          <p className="mt-0.5 text-[14px] leading-snug text-muted">
            {state === 'needs-install' ? 'Leg Done auf deinen Home-Bildschirm, dann kann ich dir morgens kurz Bescheid geben.' : 'Eine kurze Nachricht am Morgen hilft, dranzubleiben.'}
          </p>
          <div className="mt-3 flex gap-2">
            <button className="btn-primary px-4 py-2" onClick={() => setOpen(true)}>Einrichten</button>
            <button className="btn-ghost px-4 py-2" onClick={dismiss}>Nicht jetzt</button>
          </div>
        </div>
      </section>
      <Sheet open={open} onClose={() => setOpen(false)} title="Erinnerungen">
        <ReminderSetup onEnabled={() => { setOpen(false); dismiss() }} />
      </Sheet>
    </>
  )
}
