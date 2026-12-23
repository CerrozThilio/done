import { createContext, useContext, useEffect, useState, type ReactNode } from 'react'
import { isAuthRetryableFetchError, type Session } from '@supabase/supabase-js'
import { SESSION_KEY, supabase } from './supabase'

interface AuthState {
  session: Session | null
  loading: boolean
  /** Über den Link aus der „Passwort vergessen“-Mail angemeldet: neues Passwort setzen */
  recovery: boolean
}

const AuthContext = createContext<AuthState & { endRecovery: () => void }>({ session: null, loading: true, recovery: false, endRecovery: () => {} })

/** Die zuletzt gespeicherte Anmeldung, ohne auf das Netz zu warten */
function storedSession(): Session | null {
  try {
    const s = JSON.parse(localStorage.getItem(SESSION_KEY) ?? 'null') as Session | null
    return s?.user?.id && s.refresh_token ? s : null
  } catch { return null }
}

/** onUser meldet jeden Konto-Wechsel (null = abgemeldet), bevor Daten angezeigt werden */
export function AuthProvider({ children, onUser }: { children: ReactNode; onUser: (uid: string | null) => void }) {
  // Mit der gespeicherten Anmeldung sofort starten: sonst steht ohne Netz erst ein Ladekreis und dann der Login da
  const [state, setState] = useState<AuthState>(() => {
    const session = storedSession()
    if (session) onUser(session.user.id)
    return { session, loading: !session, recovery: false }
  })

  useEffect(() => {
    supabase.auth.getSession()
      .then(({ data, error }) => {
        // Erneuern ging nur wegen fehlender Verbindung nicht: angemeldet bleiben
        if (!data.session && error && isAuthRetryableFetchError(error) && storedSession()) return
        onUser(data.session?.user.id ?? null)
        setState((s) => ({ ...s, session: data.session, loading: false }))
      })
      .catch(() => setState((s) => ({ ...s, loading: false })))
    const { data } = supabase.auth.onAuthStateChange((event, session) => {
      // Den Start klärt getSession(), dort ist auch der Grund für eine fehlende Anmeldung bekannt
      if (event === 'INITIAL_SESSION' && !session) return
      onUser(session?.user.id ?? null)
      setState((s) => ({ session, loading: false, recovery: event === 'PASSWORD_RECOVERY' ? true : s.recovery && Boolean(session) }))
    })
    return () => data.subscription.unsubscribe()
  }, [onUser])

  return <AuthContext.Provider value={{ ...state, endRecovery: () => setState((s) => ({ ...s, recovery: false })) }}>{children}</AuthContext.Provider>
}

export function useAuth() {
  return useContext(AuthContext)
}

export function useUserId(): string {
  const { session } = useAuth()
  if (!session) throw new Error('useUserId outside of authenticated area')
  return session.user.id
}
