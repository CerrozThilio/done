import { describe, expect, it } from 'vitest'
import raw from '../../content/bibliothek.txt?raw'
import { AREAS, iconFor } from './library'
import { Sparkles } from 'lucide-react'

/** Redaktionsregeln aus content/REDAKTION.md, soweit eine Maschine sie prüfen kann */

interface Entry { kind: 'R' | 'P'; slug: string; title: string; area: string; concern: string; rec: string; diff: string; icon: string; desc: string; extra: Record<string, string[]>; steps: { title: string; text: string }[] }

const concerns = new Map<string, string[]>()
const entries: Entry[] = []
for (const line of raw.split('\n')) {
  const parts = line.slice(2).split('|').map((p) => p.trim())
  if (line.startsWith('A ')) concerns.set(parts[0], parts[1].split(';').map((x) => x.trim()))
  else if (line.startsWith('R ') || line.startsWith('P ')) {
    const [slug, title, area, concern, rec, diff, icon, desc] = parts
    entries.push({ kind: line[0] as 'R' | 'P', slug, title, area, concern, rec, diff, icon, desc, extra: {}, steps: [] })
  } else if (line.startsWith('! ')) {
    const [key, ...rest] = line.slice(2).split(':')
    const e = entries.at(-1)!
    e.extra[key.trim()] = [...(e.extra[key.trim()] ?? []), rest.join(':').trim()]
  } else if (line.startsWith('- ')) entries.at(-1)!.steps.push({ title: parts[0], text: entries.at(-1)!.kind === 'R' ? parts[1] : parts[4] })
}

/** Füllsätze, Werbesprache und Zeichen, an denen man lieblos erzeugte Texte erkennt */
const BANNED = [/[–—]/, /!/, /\p{Extended_Pictographic}/u, /gönn dir/i, /ernsthaft/i, /im handumdrehen/i, /game.?changer/i, /booster/i, /mindset/i, /quality time/i,
  /ganzheitlich/i, /auf das nächste level/i, /du wirst staunen/i, /tauche ein/i, /reise zu dir/i, /beste version/i, /ganz einfach/i, /garantiert/i, /wunder wirken/i]

const all = entries.map((e) => [e.slug, e] as const)

describe('Bibliothek: jede Vorlage hat einen Grund', () => {
  it('nutzt nur bekannte Bereiche, jeder mit drei bis zehn Anliegen', () => {
    expect([...concerns.keys()].sort()).toEqual(AREAS.map((a) => a.name as string).sort())
    for (const list of concerns.values()) expect(list.length).toBeGreaterThanOrEqual(3)
    for (const list of concerns.values()) expect(list.length).toBeLessThanOrEqual(10)
  })
  it('hat für jedes Anliegen mindestens ein Angebot', () => {
    for (const [area, list] of concerns) for (const c of list) expect(entries.some((e) => e.area === area && e.concern === c), `${area}: ${c}`).toBe(true)
  })
  it('hat je Bereich eine leichte, wiederkehrende Routine für den Einstieg', () => {
    for (const a of AREAS) expect(entries.some((e) => e.kind === 'R' && e.area === a.name && e.diff === 'easy' && e.rec !== 'none'), a.name).toBe(true)
  })
  it('vergibt Kürzel und Titel nur einmal', () => {
    expect(new Set(entries.map((e) => e.slug)).size).toBe(entries.length)
    expect(new Set(entries.map((e) => e.title)).size).toBe(entries.length)
  })

  it.each(all)('%s hält die Redaktionsregeln ein', (_, e) => {
    expect(concerns.get(e.area), 'Anliegen aus der Liste').toContain(e.concern)
    expect(iconFor(e.icon) !== Sparkles || e.icon === 'sparkles', `Icon ${e.icon}`).toBe(true)
    for (const key of ['passt', 'warum', 'stand']) expect(e.extra[key], key).toHaveLength(1)
    expect(e.extra.kurz?.length ?? 0, 'Kurzfassung nur bei Routinen').toBe(e.kind === 'R' ? 1 : 0)
    // Entweder Quelle oder offen gesagt, worauf es sonst beruht
    expect(Boolean(e.extra.quelle) !== Boolean(e.extra.erfahrung), 'Quelle oder Erfahrung').toBe(true)
    for (const s of e.extra.quelle ?? []) expect(s).toMatch(/^[^|]+ \| https:\/\/\S+$/)
    expect(e.extra.stand[0]).toMatch(/^\d{4}-\d{2}-\d{2}$/)
    // „Viel gesucht“ braucht einen kurzen Beleg
    expect(e.extra.gefragt?.length ?? 0).toBeLessThanOrEqual(1)
    if (e.extra.gefragt) expect(e.extra.gefragt[0].length).toBeLessThanOrEqual(140)
    expect(e.title.length).toBeLessThanOrEqual(40)
    expect(e.desc.length).toBeLessThanOrEqual(140)
    expect(e.extra.passt[0].length).toBeLessThanOrEqual(240)
    expect(e.extra.warum[0].length).toBeLessThanOrEqual(320)
    expect(e.steps.length).toBeGreaterThanOrEqual(3)
    expect(e.steps.length).toBeLessThanOrEqual(12)
    for (const s of e.steps) {
      expect(s.title.length, s.title).toBeLessThanOrEqual(80)
      expect(s.text?.length ?? 0, `Hinweis fehlt: ${s.title}`).toBeGreaterThan(8)
      expect(s.text.length, s.title).toBeLessThanOrEqual(240)
    }
    const text = [e.title, e.desc, e.extra.passt[0], e.extra.warum[0], ...(e.extra.gefragt ?? []), ...(e.extra.kurz ?? []), ...e.steps.flatMap((s) => [s.title, s.text])].join(' ')
    for (const b of BANNED) expect(text).not.toMatch(b)
  })
})

describe('Migration und Inhalt', () => {
  it('die neueste Bibliotheks-Migration stammt aus der aktuellen Datei', async () => {
    const files = import.meta.glob('../../supabase/migrations/*_bibliothek_*.sql', { query: '?raw', import: 'default', eager: true }) as Record<string, string>
    const latest = Object.keys(files).sort().filter((f) => files[f].includes('-- Quelle: ')).at(-1)!
    const hash = await crypto.subtle.digest('SHA-256', new TextEncoder().encode(raw))
    const hex = [...new Uint8Array(hash)].map((b) => b.toString(16).padStart(2, '0')).join('').slice(0, 16)
    expect(files[latest]).toContain(`-- Quelle: ${hex}`)
  })
})
