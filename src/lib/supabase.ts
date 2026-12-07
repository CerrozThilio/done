import { createClient } from '@supabase/supabase-js'

const url = import.meta.env.VITE_SUPABASE_URL as string | undefined
const key = import.meta.env.VITE_SUPABASE_ANON_KEY as string | undefined

export const isConfigured = Boolean(url && key)

// Ohne Konfiguration zeigt die App einen Einrichtungs-Screen statt abzustürzen.
export const supabase = createClient(url ?? 'http://localhost:54321', key ?? 'missing-key')
