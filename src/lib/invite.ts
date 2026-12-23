/** Einladung aus dem Link merken, bis Anmeldung oder Registrierung durch sind (höchstens einen Tag) */
const KEY = 'done:invite'
const MAX_AGE = 864e5

export const inviteUrl = (code: string) => `${window.location.origin}/einladung/${code}`

export function codeFromPath(pathname: string): string | null {
  return pathname.match(/^\/einladung\/([A-Za-z0-9]{8})\/?$/)?.[1].toUpperCase() ?? null
}

export function rememberInvite(code: string) {
  try { localStorage.setItem(KEY, JSON.stringify({ code, at: Date.now() })) } catch { /* privater Modus: dann ohne */ }
}

export function readInvite(): string | null {
  try {
    const v = JSON.parse(localStorage.getItem(KEY) ?? 'null') as { code: string; at: number } | null
    if (v && Date.now() - v.at < MAX_AGE) return v.code
    localStorage.removeItem(KEY)
  } catch { /* unlesbar */ }
  return null
}

export function forgetInvite() {
  try { localStorage.removeItem(KEY) } catch { /* egal */ }
}
