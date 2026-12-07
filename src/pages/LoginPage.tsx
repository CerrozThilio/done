import { useState } from 'react'
import { Check } from 'lucide-react'
import { supabase } from '../lib/supabase'
import { friendlyError } from '../lib/errors'
import { Ambient } from '../components/Layout'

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
        if (!data.session) setMessage({ text: 'Fast geschafft: Bestätige kurz deine E-Mail, dann geht es los.' })
      }
    } catch (err) {
      setMessage({ text: friendlyError(err), error: true })
    } finally { setBusy(false) }
  }

  return (
    <div className="mx-auto flex min-h-dvh max-w-sm flex-col justify-center px-5 py-10">
      <Ambient />
      <div className="mb-8 flex flex-col items-center text-center">
        <div className="grid h-[72px] w-[72px] place-items-center rounded-[20px] bg-accent text-white shadow-[0_10px_30px_rgb(0_122_255/0.35)]">
          <Check size={40} strokeWidth={3} />
        </div>
        <h1 className="mt-5 text-[34px] font-bold tracking-tight">Done</h1>
        <p className="mt-1 text-[17px] text-muted">Erledigen. Wachsen. Zusammen.</p>
      </div>

      <div className="segmented mb-4 grid-cols-2">
        {(['login', 'signup'] as const).map((m) => (
          <button key={m} onClick={() => { setMode(m); setMessage(null) }} className={`segment py-2 ${mode === m ? 'segment-on' : ''}`}>
            {m === 'login' ? 'Anmelden' : 'Registrieren'}
          </button>
        ))}
      </div>

      <form onSubmit={submit} className="space-y-3">
        <div className="glass divide-y divide-hairline overflow-hidden rounded-[18px]">
          {mode === 'signup' && (
            <input aria-label="Wie sollen wir dich nennen?" placeholder="Name" className="w-full bg-transparent px-4 py-3.5 text-[16px] outline-none placeholder:text-muted" value={name} onChange={(e) => setName(e.target.value)} maxLength={40} required autoComplete="nickname" />
          )}
          <input aria-label="E-Mail" placeholder="E-Mail" type="email" className="w-full bg-transparent px-4 py-3.5 text-[16px] outline-none placeholder:text-muted" value={email} onChange={(e) => setEmail(e.target.value)} required autoComplete="email" />
          <input aria-label="Passwort" placeholder="Passwort (mind. 8 Zeichen)" type="password" className="w-full bg-transparent px-4 py-3.5 text-[16px] outline-none placeholder:text-muted" value={password} onChange={(e) => setPassword(e.target.value)} required minLength={8} autoComplete={mode === 'login' ? 'current-password' : 'new-password'} />
        </div>
        {message && <p className={`px-2 text-[13px] ${message.error ? 'text-danger' : 'text-positive'}`}>{message.text}</p>}
        <button className="btn-primary w-full py-3.5 text-[17px]" disabled={busy}>{mode === 'login' ? 'Anmelden' : 'Konto erstellen'}</button>
      </form>
    </div>
  )
}
