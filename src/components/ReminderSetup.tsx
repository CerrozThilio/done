import { useEffect, useState, useSyncExternalStore } from 'react'
import { Link } from 'react-router-dom'
import { BellRing, CalendarClock, Download, Moon, Plus, Share, Sofa, SquarePlus, Sun, UsersRound } from 'lucide-react'
import { browserTimezone, canPromptInstall, disablePushOnThisDevice, enablePush, hasSubscriptionOnThisDevice, onInstallPromptChange, promptInstall, pushState, type PushState } from '../lib/push'
import { useProfile, useUpdateReminders } from '../lib/queries'
import { timeSlots } from '../lib/starters'
import { useToast } from './Toast'
import { Switch } from './Switch'

const MORNING = timeSlots(5, 12)
const EVENING = timeSlots(17, 23)
const hhmm = (t: string | undefined, fallback: string) => (t ?? fallback).slice(0, 5)

/** Schritt-für-Schritt-Hilfe, Done auf dem iPhone zum Home-Bildschirm hinzuzufügen */
export function IosInstallSteps() {
  const steps = [
    { icon: Share, text: <>Tippe unten in Safari auf <b>Teilen</b>.</> },
    { icon: SquarePlus, text: <>Wähle <b>Zum Home-Bildschirm</b> und dann <b>Hinzufügen</b>.</> },
    { icon: Plus, text: <>Öffne Done über das neue Symbol auf deinem Home-Bildschirm.</> },
  ]
  return (
    <ol className="space-y-3">
      {steps.map(({ icon: Icon, text }, i) => (
        <li key={i} className="flex items-center gap-3">
          <span className="grid h-9 w-9 shrink-0 place-items-center rounded-[10px] bg-fill text-accent"><Icon size={18} strokeWidth={2.2} /></span>
          <span className="text-[15px] leading-snug">{text}</span>
        </li>
      ))}
    </ol>
  )
}

function useInstallPrompt() {
  return useSyncExternalStore(onInstallPromptChange, canPromptInstall, () => false)
}

/**
 * Erinnerungen einrichten: erkennt selbst, ob installiert werden muss (iPhone),
 * ob der Browser Push kann und ob schon erlaubt wurde.
 */
export function ReminderSetup({ onEnabled }: { onEnabled?: () => void }) {
  const profile = useProfile()
  const update = useUpdateReminders()
  const toast = useToast()
  const canInstall = useInstallPrompt()
  const [state, setState] = useState<PushState>(() => pushState())
  const [busy, setBusy] = useState(false)
  const [deviceSubscribed, setDeviceSubscribed] = useState<boolean | null>(null)
  const p = profile.data

  useEffect(() => { void hasSubscriptionOnThisDevice().then(setDeviceSubscribed) }, [state])

  const morning = hhmm(p?.reminder_time, '08:00')
  const evening = hhmm(p?.evening_time, '20:00')
  const active = Boolean(p?.reminder_enabled) && deviceSubscribed !== false

  async function turnOn() {
    setBusy(true)
    const result = await enablePush()
    setBusy(false)
    setState(pushState())
    if (result === 'ok') {
      try {
        await update.mutateAsync({ reminder_enabled: true, timezone: browserTimezone() })
      } catch {
        // Zurückrollen: Gerät wieder abmelden, damit Anzeige und Server übereinstimmen
        await disablePushOnThisDevice().catch(() => {})
        setDeviceSubscribed(false)
        toast('Das hat nicht geklappt. Versuch es gleich noch einmal.', 'error')
        return
      }
      setDeviceSubscribed(true)
      toast('Erinnerungen sind an')
      onEnabled?.()
    } else if (result === 'denied') {
      toast('Ohne Erlaubnis kann ich nicht erinnern.', 'error')
    } else {
      toast('Das hat nicht geklappt. Versuch es gleich noch einmal.', 'error')
    }
  }

  if (state === 'unconfigured') {
    return <p className="text-[15px] text-muted">Erinnerungen sind gerade nicht verfügbar.</p>
  }

  if (state === 'needs-install') {
    return (
      <div className="space-y-4">
        <p className="text-[15px] leading-snug text-muted">Auf dem iPhone kann Done dich nur erinnern, wenn es auf deinem Home-Bildschirm liegt. Das dauert zehn Sekunden:</p>
        <IosInstallSteps />
      </div>
    )
  }

  if (state === 'unsupported') {
    return (
      <div className="space-y-3">
        <p className="text-[15px] leading-snug text-muted">Dieser Browser kann leider keine Erinnerungen schicken. Installiere Done als App oder öffne es in Chrome, Edge, Firefox oder Safari.</p>
        {canInstall && <button className="btn-ghost w-full" onClick={() => void promptInstall()}><Download size={18} />Als App installieren</button>}
      </div>
    )
  }

  if (state === 'denied') {
    return <p className="text-[15px] leading-snug text-muted">Mitteilungen für Done sind blockiert. Du kannst sie in den Einstellungen deines Geräts oder Browsers wieder erlauben, danach geht es hier weiter.</p>
  }

  const timeRow = (icon: typeof Sun, label: string, value: string, options: string[], key: 'reminder_time' | 'evening_time', disabled = false) => {
    const Icon = icon
    return (
      <label className={`flex min-h-[52px] items-center gap-3 px-4 py-2 ${disabled ? 'opacity-40' : ''}`}>
        <Icon size={20} className="shrink-0 text-accent" />
        <span className="flex-1 text-[16px]">{label}</span>
        <select
          className="rounded-lg bg-fill px-3 py-1.5 text-[16px] font-medium outline-none"
          value={value}
          disabled={disabled}
          onChange={(e) => update.mutate({ [key]: `${e.target.value}:00` })}
        >
          {options.map((o) => <option key={o} value={o}>{o} Uhr</option>)}
        </select>
      </label>
    )
  }

  return (
    <div className="space-y-4">
      <div className="glass divide-y divide-hairline overflow-hidden rounded-[18px]">
        {timeRow(Sun, 'Morgens', morning, MORNING, 'reminder_time')}
        <div className="flex min-h-[52px] items-center gap-3 px-4 py-2">
          <Moon size={20} className="shrink-0 text-accent" />
          <span className="flex-1 text-[16px] leading-tight">Abends, falls noch<br className="sm:hidden" /> nichts erledigt ist</span>
          <Switch checked={p?.evening_enabled ?? true} label="Abend-Erinnerung" onChange={(v) => update.mutate({ evening_enabled: v })} />
        </div>
        {timeRow(Moon, 'Um', evening, EVENING, 'evening_time', !(p?.evening_enabled ?? true))}
        <div className="flex min-h-[52px] items-center gap-3 px-4 py-2">
          <CalendarClock size={20} className="shrink-0 text-accent" />
          <span className="flex-1 text-[16px] leading-tight">Zur geplanten Uhrzeit</span>
          <Switch checked={p?.slot_push ?? true} label="Zur geplanten Uhrzeit" onChange={(v) => update.mutate({ slot_push: v })} />
        </div>
        <div className="flex min-h-[52px] items-center gap-3 px-4 py-2">
          <UsersRound size={20} className="shrink-0 text-accent" />
          <span className="flex-1 text-[16px] leading-tight">Neues aus deinen Gruppen</span>
          <Switch checked={p?.group_push ?? true} label="Neues aus deinen Gruppen" onChange={(v) => update.mutate({ group_push: v })} />
        </div>
        <div className="flex min-h-[52px] items-center gap-3 px-4 py-2">
          <Sofa size={20} className="shrink-0 text-accent" />
          <span className="flex-1 text-[16px] leading-tight">Sonntags zurückschauen</span>
          <Switch checked={p?.week_enabled ?? true} label="Sonntags zurückschauen" onChange={(v) => update.mutate({ week_enabled: v })} />
        </div>
      </div>

      {active ? (
        <div className="flex items-center gap-3 px-1">
          <BellRing size={20} className="shrink-0 text-positive" />
          <p className="flex-1 text-[15px]">Erinnerungen sind an.</p>
          <Switch checked label="Erinnerungen" onChange={() => update.mutate({ reminder_enabled: false })} />
        </div>
      ) : (
        <>
          <p className="px-1 text-[13px] leading-snug text-muted">
            Für Erinnerungen speichern wir eine Geräte-Adresse deines Browsers. Du kannst sie hier jederzeit wieder abschalten.{' '}
            <Link to="/datenschutz" className="font-medium text-accent">Datenschutz</Link>
          </p>
          <button className="btn-primary w-full" onClick={turnOn} disabled={busy}>
            <BellRing size={18} />{busy ? 'Einen Moment …' : 'Erinnerungen einschalten'}
          </button>
        </>
      )}
      <p className="px-1 text-[13px] leading-snug text-muted">Kurz und ohne Druck: morgens und abends höchstens je eine Erinnerung. Dazu, wenn du magst, Aufgaben zu ihrer Uhrzeit und Neues aus deinen Gruppen.</p>
    </div>
  )
}
