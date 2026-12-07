import { useState } from 'react'
import { supabase } from '../lib/supabase'
import { friendlyError } from '../lib/errors'

export default function LoginPage() {
  const [mode, setMode] = useState<'login' | 'signup'>('login')
  const [email, setEmail] = useState('')
  const [password, setPassword] = useState('')
  const [name, setName] = useState('')
  const [busy, setBusy] = useState(false)
  const [message, setMessage] = useState<{ text: string; error?: boolean } | null>(null)

  async function submit(e: React.FormEvent) {
    e.preventDefault()
    setBusy(true); setMessage(null)
    try {
      if (mode === 'login') {
        const { error } = await supabase.auth.signInWithPassword({ email, password })
        if (error) throw error
      } else {
        const { data, error } = await supabase.auth.signUp({ email, password, options: { data: { display_name: name.trim() } } })
        if (error) throw error
        if (!data.session) setMessage({ text: 'Fast geschafft: Bestätige kurz deine E-Mail, dann kann es losgehen.' })
      }
    } catch (err) {
      setMessage({ text: friendlyError(err), error: true })
    } finally { setBusy(false) }
  }

  return (
    <div className="mx-auto flex min-h-full max-w-md flex-col justify-center px-5 py-10">
      <div className="mb-8 text-center">
        <div className="mx-auto mb-4 grid h-16 w-16 place-items-center rounded-2xl bg-gradient-to-br from-brand to-brand-2 text-3xl font-black">✓</div>
        <h1 className="text-4xl font-black">Done</h1>
        <p className="mt-2 text-muted">Erledigen, XP sammeln, leveln. Allein oder zusammen.</p>
      </div>

      <div className="mb-4 grid grid-cols-2 rounded-xl bg-panel p-1">
        {(['login', 'signup'] as const).map((m) => (
          <button key={m} onClick={() => { setMode(m); setMessage(null) }} className={`rounded-lg py-2 text-sm font-semibold ${mode === m ? 'bg-brand' : 'text-muted'}`}>
            {m === 'login' ? 'Anmelden' : 'Registrieren'}
          </button>
        ))}
      </div>

      <form onSubmit={submit} className="card space-y-3">
        {mode === 'signup' && (
          <div>
            <label className="label" htmlFor="name">Wie sollen wir dich nennen?</label>
            <input id="name" className="input" value={name} onChange={(e) => setName(e.target.value)} maxLength={40} required autoComplete="nickname" />
          </div>
        )}
        <div>
          <label className="label" htmlFor="email">E-Mail</label>
          <input id="email" type="email" className="input" value={email} onChange={(e) => setEmail(e.target.value)} required autoComplete="email" />
        </div>
        <div>
          <label className="label" htmlFor="pw">Passwort</label>
          <input id="pw" type="password" className="input" value={password} onChange={(e) => setPassword(e.target.value)} required minLength={8} autoComplete={mode === 'login' ? 'current-password' : 'new-password'} />
        </div>
        {message && <p className={`text-sm ${message.error ? 'text-red-400' : 'text-emerald-400'}`}>{message.text}</p>}
        <button className="btn-primary w-full" disabled={busy}>{mode === 'login' ? 'Los geht’s' : 'Konto erstellen'}</button>
      </form>
    </div>
  )
}
