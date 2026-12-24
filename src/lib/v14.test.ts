import { QueryClient } from '@tanstack/react-query'
import { afterEach, describe, expect, it, vi } from 'vitest'
import { buildIcs, diffEvents, fold, googleBody, googleId, type CalendarEvent } from '../../supabase/functions/calendar/events'
import { createCalendarPusher, feedLinks } from './calendarSync'

const event = (p: Partial<CalendarEvent> = {}): CalendarEvent => ({
  task_id: '0a1b2c3d-0000-4000-8000-00000000000f', day: '2026-12-28', title: 'Zahnarzt', done: false,
  starts_at: '2026-12-28T13:00:00+00:00', ends_at: '2026-12-28T13:45:00+00:00', ...p,
})
const APP = 'https://done.example'
const unfold = (ics: string) => ics.replaceAll('\r\n ', '')

describe('Kalender-Link', () => {
  it('schreibt gültige Termine in UTC', () => {
    const ics = buildIcs([event()], APP, new Date('2026-12-24T10:00:00Z'))
    expect(ics.startsWith('BEGIN:VCALENDAR\r\n')).toBe(true)
    expect(ics.endsWith('END:VCALENDAR\r\n')).toBe(true)
    expect(ics).toContain('DTSTART:20261228T130000Z\r\nDTEND:20261228T134500Z\r\nSUMMARY:Zahnarzt\r\n')
    expect(ics).toContain('DTSTAMP:20261224T100000Z')
  })
  it('entschärft Sonderzeichen und lässt keine fremden Zeilen einschleusen', () => {
    const ics = unfold(buildIcs([event({ title: 'Brot, Milch; A\\B\r\nBEGIN:VEVENT', done: true })], APP))
    expect(ics).toContain('SUMMARY:✓ Brot\\, Milch\\; A\\\\B\\nBEGIN:VEVENT\r\n')
    expect(ics.match(/^BEGIN:VEVENT\r$/gm)).toHaveLength(1)
  })
  it('bricht lange Zeilen nach höchstens 75 Bytes um, ohne Zeichen zu zerteilen', () => {
    const line = `SUMMARY:${'Müll 🗑️ '.repeat(20)}`
    const parts = fold(line).split('\r\n')
    expect(parts.length).toBeGreaterThan(2)
    for (const p of parts) expect(new TextEncoder().encode(p).length).toBeLessThanOrEqual(75)
    expect(unfold(fold(line))).toBe(line)
  })
  it('verpackt die Adresse für jede App', () => {
    const l = feedLinks('abc', 'https://x.supabase.co/')
    expect(l.https).toBe('https://x.supabase.co/functions/v1/calendar/abc.ics')
    expect(l.apple).toBe('webcal://x.supabase.co/functions/v1/calendar/abc.ics')
    expect(new URL(l.outlook).searchParams.get('url')).toBe(l.https)
    expect(new URL(l.google).searchParams.get('cid')).toBe(l.apple)
  })
})

describe('Google', () => {
  it('nutzt nur erlaubte Zeichen in der Kennung', () => {
    expect(googleId(event())).toMatch(/^[a-v0-9]{5,1024}$/)
    expect(googleBody(event(), APP)).toMatchObject({ summary: 'Zahnarzt', transparency: 'transparent', start: { dateTime: '2026-12-28T13:00:00.000Z' } })
  })
  it('überträgt nur Änderungen und lässt Vergangenes stehen', () => {
    const today = '2026-12-24'
    const a = event()
    const b = event({ day: '2026-12-29' })
    const first = diffEvents([a, b], [], today)
    expect(first.write.map((w) => w.type)).toEqual(['insert', 'insert'])
    const known = first.write.map((w) => ({ event_id: w.id, day: w.event.day, sig: w.sig }))
    expect(diffEvents([a, b], known, today)).toEqual({ write: [], remove: [], forget: [] })

    const later = diffEvents([{ ...a, title: 'Zahnärztin' }], [...known, { event_id: 'alt', day: '2026-12-23', sig: 'x' }], today)
    expect(later.write.map((w) => [w.type, w.id])).toEqual([['update', googleId(a)]])
    expect(later.remove).toEqual([googleId(b)])
    expect(later.forget).toEqual(['alt'])
  })
})

describe('Anstoß nach Änderungen', () => {
  afterEach(() => { vi.useRealTimers() })
  it('bündelt und meldet sich nur bei verbundenem Google-Kalender', async () => {
    vi.useFakeTimers()
    const qc = new QueryClient()
    const push = vi.fn(async () => {})
    const changed = createCalendarPusher(qc, push, 100)
    changed()
    qc.setQueryData(['calendar-status', 'me'], { feed: null, google: { synced_at: null, problem: 'gone' } })
    changed()
    await vi.advanceTimersByTimeAsync(200)
    expect(push).not.toHaveBeenCalled()
    qc.setQueryData(['calendar-status', 'me'], { feed: null, google: { synced_at: null, problem: null } })
    changed(); changed(); changed()
    await vi.advanceTimersByTimeAsync(200)
    expect(push).toHaveBeenCalledTimes(1)
    qc.clear()
  })
})
