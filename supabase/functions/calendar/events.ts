// Termine in die Sprache der Kalender übersetzen. Ohne Netz und ohne Deno, damit die Tests es direkt prüfen können.

/** Zeile aus _calendar_events() */
export interface CalendarEvent { task_id: string; day: string; title: string; done: boolean; starts_at: string; ends_at: string }

const label = (e: CalendarEvent) => (e.done ? `✓ ${e.title}` : e.title)
const note = (appUrl: string) => `Aus Done. Ändern und abhaken: ${appUrl}/planen`

// ---------- ICS (RFC 5545) ----------

const escape = (s: string) => s.replace(/\\/g, '\\\\').replace(/\r?\n/g, '\\n').replace(/[;,]/g, (c) => `\\${c}`)
const utc = (iso: string) => new Date(iso).toISOString().replace(/[-:]|\.\d{3}/g, '')

/** Zeilen dürfen höchstens 75 Bytes lang sein und keine Zeichen zerteilen */
export function fold(line: string): string {
  const bytes = new TextEncoder()
  let out = ''
  let width = 0
  for (const ch of line) {
    const n = bytes.encode(ch).length
    if (width + n > 75) { out += '\r\n '; width = 1 }
    out += ch
    width += n
  }
  return out
}

/** Zeiten stehen in UTC: jeder Termin ist einzeln berechnet, die Sommerzeit steckt also schon drin */
export function buildIcs(events: CalendarEvent[], appUrl: string, now = new Date()): string {
  const lines = [
    'BEGIN:VCALENDAR', 'VERSION:2.0', 'PRODID:-//Done//Kalender//DE', 'CALSCALE:GREGORIAN', 'METHOD:PUBLISH',
    'NAME:Done', 'X-WR-CALNAME:Done', 'REFRESH-INTERVAL;VALUE=DURATION:PT15M', 'X-PUBLISHED-TTL:PT15M',
    ...events.flatMap((e) => [
      'BEGIN:VEVENT', `UID:${e.task_id}-${e.day}@done`, `DTSTAMP:${utc(now.toISOString())}`,
      `DTSTART:${utc(e.starts_at)}`, `DTEND:${utc(e.ends_at)}`, `SUMMARY:${escape(label(e))}`,
      `DESCRIPTION:${escape(note(appUrl))}`, `URL:${appUrl}/planen`, 'TRANSP:TRANSPARENT', 'END:VEVENT',
    ]),
    'END:VCALENDAR',
  ]
  return lines.map(fold).join('\r\n') + '\r\n'
}

// ---------- Google ----------

/** Feste Kennung je Aufgabe und Tag. Google erlaubt nur a-v und 0-9. */
export const googleId = (e: Pick<CalendarEvent, 'task_id' | 'day'>) => `done${e.task_id.replaceAll('-', '')}${e.day.replaceAll('-', '')}`

export function googleBody(e: CalendarEvent, appUrl: string) {
  return {
    id: googleId(e),
    status: 'confirmed',
    summary: label(e),
    description: note(appUrl),
    start: { dateTime: new Date(e.starts_at).toISOString() },
    end: { dateTime: new Date(e.ends_at).toISOString() },
    // Müll rausbringen soll niemanden als „beschäftigt“ zeigen
    transparency: 'transparent',
    // Erinnern übernimmt Done, sonst klingelt es doppelt
    reminders: { useDefault: false },
  }
}

export interface Known { event_id: string; day: string; sig: string }
export interface Change { type: 'insert' | 'update'; id: string; sig: string; event: CalendarEvent }

/** Nur was sich geändert hat. Vergangenes bleibt bei Google stehen und wird hier nur vergessen. */
export function diffEvents(events: CalendarEvent[], known: Known[], today: string): { write: Change[]; remove: string[]; forget: string[] } {
  const before = new Map(known.map((k) => [k.event_id, k]))
  const wanted = new Set(events.map(googleId))
  const write: Change[] = []
  for (const event of events) {
    const id = googleId(event)
    const sig = [event.starts_at, event.ends_at, label(event)].join('|')
    const old = before.get(id)
    if (old?.sig !== sig) write.push({ type: old ? 'update' : 'insert', id, sig, event })
  }
  const missing = known.filter((k) => !wanted.has(k.event_id))
  return {
    write,
    remove: missing.filter((k) => k.day >= today).map((k) => k.event_id),
    forget: missing.filter((k) => k.day < today).map((k) => k.event_id),
  }
}
