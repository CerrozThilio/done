const MESSAGES: Record<string, string> = {
  'already completed': 'Schon erledigt. Doppelt zählt nicht 😉',
  'task not found': 'Diese Aufgabe gibt es nicht mehr.',
  'goal not allowed': 'Diese Aufgabe kann nicht auf das Ziel einzahlen.',
  'invalid invite code': 'Diesen Einladungscode gibt es nicht.',
  'Invalid login credentials': 'E-Mail oder Passwort stimmen nicht.',
  'User already registered': 'Mit dieser E-Mail gibt es schon ein Konto.',
  'too many attempts': 'Zu viele falsche Codes. Probier es in einer Stunde wieder.',
  'Email not confirmed': 'Bitte bestätige zuerst deine E-Mail.',
  'rate limit': 'Zu viele Versuche. Warte kurz und probier es dann nochmal.',
  'Password should be': 'Das Passwort ist zu kurz oder zu einfach.',
  'New password should be different': 'Das neue Passwort muss sich vom alten unterscheiden.',
  'Failed to fetch': 'Keine Verbindung. Versuch es gleich nochmal.',
  'NetworkError': 'Keine Verbindung. Versuch es gleich nochmal.',
  'Load failed': 'Keine Verbindung. Versuch es gleich nochmal.',
}

export function friendlyError(err: unknown): string {
  const msg = err instanceof Error ? err.message : typeof err === 'object' && err && 'message' in err ? String((err as { message: unknown }).message) : String(err)
  for (const [key, text] of Object.entries(MESSAGES)) if (msg.includes(key)) return text
  return 'Da ist etwas schiefgelaufen. Versuch es gleich nochmal.'
}
