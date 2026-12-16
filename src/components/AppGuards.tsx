import { Component, useEffect, useState, type FormEvent, type ReactNode } from 'react'
import { useQueryClient } from '@tanstack/react-query'
import { WifiOff, RotateCw } from 'lucide-react'
import { supabase } from '../lib/supabase'
import { friendlyError } from '../lib/errors'
import { useAuth } from '../lib/auth'

const CHUNK_RELOAD = 'done:chunk-reload'

function isChunkError(err: unknown) {
  const msg = err instanceof Error ? err.message : String(err)
  return /dynamically imported module|Importing a module script failed|Loading chunk|error loading dynamically/i.test(msg)
}

/** Fängt Abstürze beim Rendern ab, statt die App weiß zu lassen. Nach einem Update fehlende Dateien: einmal neu laden. */
export class ErrorBoundary extends Component<{ children: ReactNode }, { error: unknown }> {
  state = { error: null as unknown }
  private timer?: number
  // Läuft die App eine Weile stabil, darf ein späteres Update wieder automatisch neu laden
  componentDidMount() { this.timer = window.setTimeout(() => sessionStorage.removeItem(CHUNK_RELOAD), 10_000) }
  componentWillUnmount() { window.clearTimeout(this.timer) }
  static getDerivedStateFromError(error: unknown) { return { error } }
  componentDidCatch(error: unknown) {
    console.error(error)
    if (isChunkError(error) && !sessionStorage.getItem(CHUNK_RELOAD)) {
      sessionStorage.setItem(CHUNK_RELOAD, '1')
      window.location.reload()
    }
  }
  render() {
    if (!this.state.error) return this.props.children
    return (
      <div className="mx-auto flex min-h-dvh max-w-sm flex-col items-center justify-center px-6 text-center">
        <h1 className="text-[24px] font-bold tracking-tight">Da ist etwas schiefgelaufen</h1>
        <p className="mt-2 text-[15px] text-muted">Deine Daten sind sicher. Lad die App einmal neu, dann geht es weiter.</p>
        <button className="btn-primary mt-6 px-6 py-3" onClick={() => { sessionStorage.removeItem(CHUNK_RELOAD); window.location.assign('/') }}>Neu laden</button>
      </div>
    )
  }
}

function useOnline() {
  const [online, setOnline] = useState(() => navigator.onLine)
  useEffect(() => {
    const on = () => setOnline(true), off = () => setOnline(false)
    window.addEventListener('online', on); window.addEventListener('offline', off)
    return () => { window.removeEventListener('online', on); window.removeEventListener('offline', off) }
  }, [])
  return online
}

export const LOAD_FAILED_EVENT = 'done:load-failed'

/** Hinweis oben: offline, oder Daten konnten nicht geladen werden (statt leerer Listen ohne Erklärung) */
export function ConnectionBanner() {
  const online = useOnline()
  const qc = useQueryClient()
  const [failed, setFailed] = useState(false)
  useEffect(() => {
    const onFail = () => setFailed(true)
    window.addEventListener(LOAD_FAILED_EVENT, onFail)
    return () => window.removeEventListener(LOAD_FAILED_EVENT, onFail)
  }, [])
  useEffect(() => { if (online && failed) void qc.refetchQueries({ type: 'active' }) }, [online]) // eslint-disable-line react-hooks/exhaustive-deps
  // Sobald nichts mehr im Fehlerzustand ist, verschwindet der Hinweis von selbst
  useEffect(() => qc.getQueryCache().subscribe((e) => {
    if (e.type === 'updated' && e.action.type === 'success' && !qc.getQueryCache().getAll().some((q) => q.state.status === 'error')) setFailed(false)
  }), [qc])

  if (online && !failed) return null
  return (
    <div role="status" className="fixed inset-x-0 top-[max(env(safe-area-inset-top),0.5rem)] z-50 mx-auto flex w-fit max-w-[92vw] items-center gap-2 rounded-full bg-fg px-4 py-2 text-[14px] text-bg shadow-lg">
      {!online ? (<><WifiOff size={16} /> Offline. Änderungen gehen gerade nicht.</>) : (
        <>
          Konnte nicht alles laden.
          <button className="inline-flex items-center gap-1 font-semibold underline" onClick={() => { setFailed(false); void qc.refetchQueries({ type: 'active' }) }}>
            <RotateCw size={14} /> Nochmal
          </button>
        </>
      )}
    </div>
  )
}

/** Nach Klick auf den Link aus der „Passwort vergessen“-Mail */
export function NewPasswordPage() {
  const { endRecovery } = useAuth()
  const [password, setPassword] = useState('')
  const [busy, setBusy] = useState(false)
  const [error, setError] = useState<string | null>(null)
  async function submit(e: FormEvent) {
    e.preventDefault()
    setBusy(true); setError(null)
    const { error } = await supabase.auth.updateUser({ password })
    setBusy(false)
    if (error) setError(friendlyError(error)); else endRecovery()
  }
  return (
    <form onSubmit={submit} className="mx-auto flex min-h-dvh max-w-sm flex-col justify-center gap-3 px-5">
      <h1 className="text-[28px] font-bold tracking-tight">Neues Passwort</h1>
      <input aria-label="Neues Passwort" placeholder="Neues Passwort (mind. 8 Zeichen)" type="password" minLength={8} required autoComplete="new-password"
        className="glass w-full rounded-[18px] bg-transparent px-4 py-3.5 text-[16px] outline-none placeholder:text-muted" value={password} onChange={(e) => setPassword(e.target.value)} />
      {error && <p className="px-2 text-[13px] text-danger">{error}</p>}
      <button className="btn-primary w-full py-3.5 text-[17px]" disabled={busy}>Speichern</button>
    </form>
  )
}
