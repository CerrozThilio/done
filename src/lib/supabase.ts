import { createClient } from '@supabase/supabase-js'

const url = import.meta.env.VITE_SUPABASE_URL as string | undefined
const key = import.meta.env.VITE_SUPABASE_ANON_KEY as string | undefined

export const isConfigured = Boolean(url && key)

// Gleicher Name wie der Standard von supabase-js, damit niemand abgemeldet wird; hier benannt, weil auth.tsx ihn liest
export const SESSION_KEY = `sb-${new URL(url ?? 'http://localhost:54321').hostname.split('.')[0]}-auth-token`

// Ohne Konfiguration zeigt die App einen Einrichtungs-Screen statt abzustürzen.
export const supabase = createClient(url ?? 'http://localhost:54321', key ?? 'missing-key', { auth: { storageKey: SESSION_KEY } })
