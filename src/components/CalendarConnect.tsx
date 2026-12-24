import { useState, type ReactNode } from 'react'
import { CalendarSync, Check, ChevronDown, Copy, ExternalLink } from 'lucide-react'
import { createFeed, disconnectGoogle, feedLinks, removeFeed, startGoogle, useCalendarStatus, useGoogleAvailable, useRefreshCalendarStatus, type CalendarStatus } from '../lib/calendarSync'
import { friendlyError } from '../lib/errors'
import { formatDueDate, toDateKey } from '../lib/schedule'
import { useToast } from './Toast'
import { Sheet } from './Sheet'

type Provider = 'apple' | 'google' | 'outlook' | 'other'

const when = (iso: string) => {
  const d = new Date(iso)
  return `${formatDueDate(toDateKey(d))}, ${d.toLocaleTimeString('de-DE', { hour: '2-digit', minute: '2-digit' })}`
}

function summary(s: CalendarStatus | undefined): string {
  if (s?.google?.problem) return 'Google: neu verbinden'
  if (s?.google) return 'Mit Google verbunden'
  if (s?.feed?.last_read_at) return 'Verbunden'
  return s?.feed ? 'Link erstellt' : 'Verbinden'
}

/** Einstieg im Profil und unter dem Kalender */
export function CalendarConnect({ compact }: { compact?: boolean }) {
  const [open, setOpen] = useState(false)
  const status = useCalendarStatus()
  const state = summary(status.data)
  const problem = Boolean(status.data?.google?.problem)
  const connected = Boolean(status.data?.google || status.data?.feed)
  // Solange die Datenbank das noch nicht kann, gar nicht erst anbieten
  if (!status.data) return null
  return (
    <>
      {compact ? (
        <button onClick={() => setOpen(true)} className={`mx-auto mt-4 flex items-center gap-1.5 text-[14px] ${problem ? 'text-danger' : 'text-muted'}`}>
          <CalendarSync size={15} />{problem ? state : connected ? 'Erscheint auch in deinem Kalender' : 'Auch in deinem normalen Kalender anzeigen'}
        </button>
      ) : (
        <button onClick={() => setOpen(true)} className="glass flex w-full items-center gap-3 rounded-[22px] px-4 py-3 text-left text-[16px]">
          <CalendarSync size={20} className="shrink-0 text-accent" />
          <span className="flex-1">Eigener Kalender</span>
          <span className={`text-[14px] ${problem ? 'text-danger' : connected ? 'text-positive' : 'text-muted'}`}>{state}</span>
        </button>
      )}
      <Sheet open={open} onClose={() => setOpen(false)} title="Dein Kalender">
        <Setup status={status.data} />
      </Sheet>
    </>
  )
}

function Setup({ status }: { status: CalendarStatus }) {
  const toast = useToast()
  const refresh = useRefreshCalendarStatus()
  const google = useGoogleAvailable(true)
  const [picked, setPicked] = useState<Provider | null>(status.google ? 'google' : null)
  const [busy, setBusy] = useState(false)
  const links = status.feed ? feedLinks(status.feed.token) : null
  const direct = google.data === true || Boolean(status.google)

  async function run(work: () => Promise<unknown>, done?: string) {
    setBusy(true)
    try { await work(); await refresh(); if (done) toast(done) } catch (err) { toast(friendlyError(err), 'error') } finally { setBusy(false) }
  }

  function pick(p: Provider) {
    if (p === picked) { setPicked(null); return }
    setPicked(p)
    // Den Link gibt es erst, wenn ihn jemand braucht
    if (!status.feed && (p !== 'google' || google.data === false)) void run(() => createFeed())
  }

  async function connectGoogle() {
    setBusy(true)
    try { window.location.assign(await startGoogle()) } catch (err) { toast(friendlyError(err), 'error'); setBusy(false) }
  }

  async function copy() {
    try { await navigator.clipboard.writeText(links!.https); toast('Link kopiert') } catch { toast('Kopieren ging nicht. Halte den Link gedrückt.', 'error') }
  }

  const open = (href: string, label: string, ghost?: boolean) => (
    <a href={href} target={href.startsWith('webcal') ? undefined : '_blank'} rel="noreferrer" className={`${ghost ? 'btn-ghost' : 'btn-primary'} w-full gap-1.5`}>{label}<ExternalLink size={15} /></a>
  )
  const copyButton = <button className="btn-ghost w-full gap-1.5" onClick={() => void copy()}><Copy size={15} />Link kopieren</button>
  const waiting = <p className="text-muted">{busy ? 'Link wird erstellt …' : 'Der Link fehlt noch. Tippe die Zeile noch einmal an.'}</p>

  const panels: Record<Provider, ReactNode> = {
    apple: links ? (
      <>
        <p>Öffnet den Kalender auf diesem iPhone, iPad oder Mac. Dort „Abonnieren“ bestätigen und als Account iCloud wählen, dann ist er auf allen deinen Geräten.</p>
        {status.google && <p className="text-muted">Dein Google-Kalender ist schon verbunden. Siehst du ihn auch in der Apple-App, brauchst du das hier nicht.</p>}
        {open(links.apple, 'In Apple Kalender öffnen')}
        {copyButton}
        <p className="text-muted">Dein Gerät holt Änderungen in eigenen Abständen, also nicht auf die Minute.</p>
      </>
    ) : waiting,
    google: status.google ? (
      status.google.problem ? (
        <>
          <p>{status.google.problem === 'gone' ? 'Der Kalender „Done“ wurde bei Google gelöscht.' : 'Google lässt Done nicht mehr in deinen Kalender schreiben.'} Verbinde ihn neu, dann ist alles wieder da.</p>
          <button className="btn-primary w-full" disabled={busy} onClick={() => void connectGoogle()}>Neu verbinden</button>
          <button className="btn-ghost w-full" disabled={busy} onClick={() => void run(disconnectGoogle, 'Getrennt')}>Trennen</button>
        </>
      ) : (
        <>
          <p className="flex items-center gap-1.5"><Check size={16} className="text-positive" />{status.google.synced_at ? `Verbunden, zuletzt übertragen: ${when(status.google.synced_at)}` : 'Verbunden. Die ersten Termine sind unterwegs.'}</p>
          <p className="text-muted">Deine Zeiten stehen in einem eigenen Kalender namens „Done“. Änderungen sind meist nach ein paar Sekunden da.</p>
          <button className="btn-ghost w-full" disabled={busy} onClick={() => { if (window.confirm('Verbindung trennen? Der Kalender „Done“ wird dabei aus Google entfernt. In Done bleibt alles.')) void run(async () => { const r = await disconnectGoogle(); if (!r.removed) toast('Getrennt. Lösche den Kalender „Done“ bitte selbst bei Google.') }, undefined) }}>Trennen</button>
        </>
      )
    ) : direct ? (
      <>
        <p>Done legt bei Google einen eigenen Kalender „Done“ an und trägt Änderungen sofort ein. Deine anderen Termine kann Done nicht sehen.</p>
        <button className="btn-primary w-full" disabled={busy} onClick={() => void connectGoogle()}>{busy ? 'Einen Moment …' : 'Mit Google verbinden'}</button>
      </>
    ) : google.isPending ? <p className="text-muted">Einen Moment …</p> : links ? (
      <>
        <p>Das geht nur am Computer. Danach erscheint der Kalender auch in der Google-App auf deinem Handy.</p>
        {open(links.google, 'In Google Kalender öffnen')}
        {copyButton}
        <p className="text-muted">Google holt Änderungen selten, oft erst nach vielen Stunden.</p>
      </>
    ) : waiting,
    outlook: links ? (
      <>
        <p>Öffnet Outlook im Browser. Dort den Kalender „Done“ bestätigen.</p>
        {open(links.outlook, 'Outlook.com öffnen')}
        {open(links.outlookWork, 'Outlook für Arbeit oder Schule', true)}
        <p className="text-muted">Outlook holt Änderungen etwa alle drei Stunden, manchmal dauert es länger als einen Tag.</p>
      </>
    ) : waiting,
    other: links ? (
      <>
        <p>Füge diesen Link in deiner Kalender-App als Abo ein, oft heißt das „Kalender per URL“ oder „Abonnieren“.</p>
        <p className="select-all break-all rounded-xl bg-fill px-3 py-2 text-[12px] leading-snug">{links.https}</p>
        {copyButton}
      </>
    ) : waiting,
  }
  const rows: [Provider, string][] = [['google', 'Google Kalender'], ['apple', 'Apple Kalender'], ['outlook', 'Outlook'], ['other', 'Andere Kalender']]

  return (
    <div className="space-y-4">
      <p className="text-[15px] leading-snug">Was du in Done mit Uhrzeit planst, steht dann auch in deinem normalen Kalender. Ändern und abhaken geht weiter in Done.</p>
      <div className="divide-y divide-hairline overflow-hidden rounded-[18px] bg-fill">
        {rows.map(([p, label]) => (
          <div key={p}>
            <button aria-expanded={picked === p} onClick={() => pick(p)} className="flex w-full items-center gap-2 px-4 py-3 text-left text-[16px] font-medium">
              <span className="flex-1">{label}</span>
              {p === 'google' && status.google && !status.google.problem && <Check size={17} className="text-positive" aria-label="Verbunden" />}
              <ChevronDown size={18} className={`text-muted transition ${picked === p ? 'rotate-180' : ''}`} />
            </button>
            {picked === p && <div className="space-y-3 px-4 pb-4 text-[14px] leading-snug">{panels[p]}</div>}
          </div>
        ))}
      </div>
      <p className="px-1 text-[13px] leading-snug text-muted">Übertragen werden nur Titel, Uhrzeit und ob es erledigt ist, keine Notizen. Wiederkehrendes steht vier Wochen im Voraus drin.</p>
      {status.feed && (
        <div className="space-y-2 px-1 text-[13px] leading-snug text-muted">
          <p>Dein Kalender-Link ist wie ein Schlüssel: Wer ihn hat, sieht diese Termine. {status.feed.last_read_at ? `Zuletzt abgerufen: ${when(status.feed.last_read_at)}.` : 'Er wurde noch nicht abgerufen.'}</p>
          <div className="flex gap-4 font-semibold">
            <button className="text-accent" disabled={busy} onClick={() => { if (window.confirm('Neuen Link erstellen? Der alte hört sofort auf zu funktionieren, du musst den Kalender dann neu abonnieren.')) void run(() => createFeed(true), 'Neuer Link erstellt') }}>Link erneuern</button>
            <button className="text-danger" disabled={busy} onClick={() => { if (window.confirm('Link abschalten? Kalender, die ihn nutzen, bekommen dann nichts mehr von Done.')) { setPicked(null); void run(removeFeed, 'Link abgeschaltet') } }}>Link abschalten</button>
          </div>
        </div>
      )}
    </div>
  )
}
