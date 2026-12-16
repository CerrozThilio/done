import { createContext, useContext, useEffect, useState, type ReactNode } from 'react'
import type { Session } from '@supabase/supabase-js'
import { supabase } from './supabase'

interface AuthState {
  session: Session | null
  loading: boolean
  /** Über den Link aus der „Passwort vergessen“-Mail angemeldet: neues Passwort setzen */
  recovery: boolean
}

const AuthContext = createContext<AuthState & { endRecovery: () => void }>({ session: null, loading: true, recovery: false, endRecovery: () => {} })

export function AuthProvider({ children, onSignedOut }: { children: ReactNode; onSignedOut?: () => void }) {
  const [state, setState] = useState<AuthState>({ session: null, loading: true, recovery: false })

  useEffect(() => {
    supabase.auth.getSession()
      .then(({ data }) => setState((s) => ({ ...s, session: data.session, loading: false })))
      .catch(() => setState((s) => ({ ...s, session: null, loading: false })))
    const { data } = supabase.auth.onAuthStateChange((event, session) => {
      if (event === 'SIGNED_OUT') onSignedOut?.()
      setState((s) => ({ session, loading: false, recovery: event === 'PASSWORD_RECOVERY' ? true : s.recovery && Boolean(session) }))
    })
    return () => data.subscription.unsubscribe()
  }, [onSignedOut])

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
