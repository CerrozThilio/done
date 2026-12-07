const MESSAGES: Record<string, string> = {
  'already completed': 'Schon erledigt. Doppelt zählt nicht 😉',
  'task is assigned to someone else': 'Die Aufgabe ist jemand anderem zugewiesen.',
  'invalid invite code': 'Diesen Einladungscode gibt es nicht.',
  'Invalid login credentials': 'E-Mail oder Passwort stimmen nicht.',
  'User already registered': 'Mit dieser E-Mail gibt es schon ein Konto.',
}

export function friendlyError(err: unknown): string {
  const msg = err instanceof Error ? err.message : typeof err === 'object' && err && 'message' in err ? String((err as { message: unknown }).message) : String(err)
  for (const [key, text] of Object.entries(MESSAGES)) if (msg.includes(key)) return text
  return 'Da ist etwas schiefgelaufen. Versuch es gleich nochmal.'
}
