import { useEffect, useState } from 'react'
import { CalendarCheck, CalendarX } from 'lucide-react'
import { Ambient } from '../components/Layout'
import { finishGoogle, useRefreshCalendarStatus } from '../lib/calendarSync'

type Result = 'working' | 'ok' | 'cancelled' | 'scope' | 'expired' | 'failed'

const TEXT: Record<Result, [string, string]> = {
  working: ['Wird verbunden …', 'Done legt deinen Kalender bei Google an.'],
  ok: ['Verbunden', 'In deinem Google-Kalender gibt es jetzt den Kalender „Done“. Was du mit Uhrzeit planst, erscheint dort von selbst.'],
  cancelled: ['Nicht verbunden', 'Du hast bei Google abgebrochen. Du kannst es jederzeit wieder versuchen.'],
  scope: ['Da fehlt noch ein Häkchen', 'Google fragt einzeln, ob Done einen eigenen Kalender anlegen darf. Verbinde noch einmal und lass das Häkchen an.'],
  expired: ['Der Versuch ist abgelaufen', 'Starte die Verbindung in Done bitte noch einmal.'],
  failed: ['Das hat nicht geklappt', 'Starte die Verbindung in Done bitte noch einmal.'],
}

// Ein Code gilt genau einmal: auch bei doppeltem Rendern nur einmal einlösen
let pending: Promise<Result> | undefined
async function redeem(params: URLSearchParams): Promise<Result> {
  const code = params.get('code')
  const state = params.get('state')
  if (params.get('error')) return 'cancelled'
  if (!code || !state) return 'expired'
  try { await finishGoogle(code, state); return 'ok' } catch (err) {
    const body = await (err as { context?: Response }).context?.json?.().catch(() => null) as { error?: string } | null | undefined
    return body?.error === 'scope' || body?.error === 'expired' ? body.error : 'failed'
  }
}

/** Rückkehr von Google. Ohne Anmeldung erreichbar: auf dem iPhone landet man hier in einem anderen Browser als der installierten App. */
export default function CalendarCallbackPage({ signedIn }: { signedIn: boolean }) {
  const [result, setResult] = useState<Result>('working')
  const refresh = useRefreshCalendarStatus()
  useEffect(() => {
    pending ??= redeem(new URLSearchParams(window.location.search))
    // Der Code gehört nicht in den Verlauf
    window.history.replaceState(null, '', window.location.pathname)
    let alive = true
    void pending.then((r) => { if (alive) setResult(r); void refresh() })
    return () => { alive = false }
    // Genau einmal beim Öffnen
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [])
  const [title, text] = TEXT[result]
  const Icon = result === 'ok' || result === 'working' ? CalendarCheck : CalendarX
  return (
    <div className="mx-auto grid min-h-dvh max-w-sm place-items-center px-6 text-center">
      <Ambient />
      <div role="status">
        <span className={`mx-auto grid h-16 w-16 place-items-center rounded-[20px] text-white ${result === 'ok' ? 'bg-positive' : 'bg-accent'} ${result === 'working' ? 'animate-pulse' : ''}`}><Icon size={32} /></span>
        <h1 className="mt-5 text-[26px] font-bold tracking-tight">{title}</h1>
        <p className="mt-2 text-[16px] leading-snug text-muted">{text}</p>
        {result !== 'working' && (signedIn
          ? <a href="/planen" className="btn-primary mt-6 inline-flex px-6">Zurück zu Done</a>
          : <p className="mt-6 text-[15px]">Du kannst dieses Fenster schließen und Done wieder öffnen.</p>)}
      </div>
    </div>
  )
}
