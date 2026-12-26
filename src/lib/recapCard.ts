import type { Spot } from './dots'

export interface CardInput {
  dates: string
  count: number
  days: number
  /** „ein Uhrwerk“ */
  kind: string | null
  /** Lage der Punkte in einem Feld von 900 × 760 */
  spots: Spot[]
}

/** Bild zum Teilen, 1080 × 1920. Bewusst nur Zahlen: keine Aufgaben, keine Bereiche, keine Namen. */
export async function drawCard({ dates, count, days, kind, spots }: CardInput): Promise<File | null> {
  const canvas = document.createElement('canvas')
  canvas.width = 1080; canvas.height = 1920
  const ctx = canvas.getContext('2d')
  if (!ctx) return null
  const serif = (size: number) => `600 ${size}px "Fraunces Variable", Georgia, serif`
  const sans = (size: number, weight = 500) => `${weight} ${size}px -apple-system, system-ui, "Segoe UI", sans-serif`
  await document.fonts?.load(serif(100)).catch(() => {})
  ctx.fillStyle = '#ff7a3d'; ctx.fillRect(0, 0, 1080, 1920)
  ctx.fillStyle = '#17130e'
  const line = (text: string, y: number, font: string) => {
    ctx.font = font
    const width = ctx.measureText(text).width
    // Lange Zeilen passen sich ein, statt über den Rand zu laufen
    if (width > 900) ctx.font = font.replace(/(\d+)px/, (_, s: string) => `${Math.floor((Number(s) * 900) / width)}px`)
    ctx.fillText(text, 90, y)
  }
  line('Meine Woche', 210, serif(92))
  line(dates, 280, sans(42))
  for (const p of spots) { ctx.beginPath(); ctx.arc(90 + p.x, 370 + p.y, p.s / 2, 0, Math.PI * 2); ctx.fill() }
  line(String(count), 1500, serif(380))
  line(`${count === 1 ? 'Sache' : 'Sachen'} erledigt, an ${days} ${days === 1 ? 'Tag' : 'Tagen'}`, 1600, sans(54, 600))
  if (kind) line(`Die Woche war ${kind}.`, 1690, serif(64))
  line('Done', 1830, serif(46))
  const blob = await new Promise<Blob | null>((ok) => canvas.toBlob(ok, 'image/png'))
  return blob && new File([blob], 'meine-woche.png', { type: 'image/png' })
}

/** Teilen-Dialog des Geräts, sonst als Datei speichern */
export async function shareCard(file: File): Promise<'shared' | 'saved' | 'cancelled'> {
  if (navigator.canShare?.({ files: [file] })) {
    try { await navigator.share({ files: [file] }); return 'shared' } catch (e) {
      if ((e as Error).name === 'AbortError') return 'cancelled'
    }
  }
  const url = URL.createObjectURL(file)
  const a = Object.assign(document.createElement('a'), { href: url, download: file.name })
  a.click()
  setTimeout(() => URL.revokeObjectURL(url), 10_000)
  return 'saved'
}
