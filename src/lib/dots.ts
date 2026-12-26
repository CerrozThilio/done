import type { Dot, WeekKind } from './recap'

/** Wo die Punkte im Rückblick liegen: Mitte in Pixeln und Durchmesser. Durchmesser 0 heißt unsichtbar. */
export interface Spot { x: number; y: number; s: number }
export interface Box { x: number; y: number; w: number; h: number }

const GAP = 0.9
const GOLDEN = Math.PI * (3 - Math.sqrt(5))

/** Größtes Raster, in das n Plätze passen. `seats` sagt, wie viele es bei diesem Abstand sind. */
function fit(n: number, max: number, seats: (step: number) => number): number {
  let step = max
  while (step > 4 && seats(step) < n) step *= 0.97
  return step
}

/** Ein Haufen, von unten aufgeschüttet, jede zweite Reihe versetzt */
export function heap(n: number, box: Box, max = 84): Spot[] {
  const cols = (step: number, row: number) => Math.max(1, Math.floor(box.w / step - (row % 2 ? 0.5 : 0)))
  const rows = (step: number) => Math.max(1, Math.floor((box.h - step) / (step * 0.87)) + 1)
  const step = fit(n, Math.min(max, box.w, box.h), (s) => Array.from({ length: rows(s) }, (_, r) => cols(s, r)).reduce((a, b) => a + b, 0))
  const out: Spot[] = []
  for (let row = 0; out.length < n; row++) {
    const c = cols(step, row)
    const used = Math.min(c, n - out.length)
    // Die angefangene Reihe liegt in der Mitte, auf denselben Plätzen
    const from = Math.floor((c - used) / 2)
    // Passen in beide Reihen gleich viele, rücken sie abwechselnd zur Seite, damit die obere in den Lücken der unteren liegt
    const shift = cols(step, 0) === cols(step, 1) && rows(step) > 1 ? (row % 2 ? step / 4 : -step / 4) : 0
    const left = box.x + (box.w - c * step) / 2 + shift
    for (let i = 0; i < used; i++) out.push({ x: left + (from + i + 0.5) * step, y: box.y + box.h - (row * 0.87 + 0.5) * step, s: step * GAP })
  }
  return out
}

/** Sieben Säulen, von unten gestapelt */
export function columns(days: number[], box: Box, max = 52): Spot[] {
  const col = box.w / 7
  const step = Math.min(max, col, box.h / Math.max(1, ...days.map((d) => days.filter((x) => x === d).length)))
  const height = [0, 0, 0, 0, 0, 0, 0]
  return days.map((d) => ({ x: box.x + (d + 0.5) * col, y: box.y + box.h - (height[d]++ + 0.5) * step, s: step * GAP }))
}

/** Runde Traube um einen Mittelpunkt, von innen nach außen */
function cluster(n: number, cx: number, cy: number, step: number): Spot[] {
  return Array.from({ length: n }, (_, i) => {
    const r = i === 0 && n === 1 ? 0 : step * 0.58 * Math.sqrt(i + 0.5)
    return { x: cx + Math.cos(i * GOLDEN) * r, y: cy + Math.sin(i * GOLDEN) * r, s: step * GAP }
  })
}
const clusterStep = (n: number, radius: number, max: number) => Math.min(max, n === 1 ? radius * 2 : radius / (0.58 * Math.sqrt(n - 0.5) + 0.5))

export const blob = (n: number, box: Box, max = 64) =>
  cluster(n, box.x + box.w / 2, box.y + box.h / 2, clusterStep(n, Math.min(box.w, box.h) / 2, max))

/** Zellen für die Bereiche: zwei nebeneinander, bei ungerader Zahl der erste (größte) über die ganze Breite */
export function cells(n: number, box: Box): Box[] {
  const wide = n % 2
  const rows = Math.ceil(n / 2)
  const h = box.h / Math.max(1, rows)
  return Array.from({ length: n }, (_, i) => {
    if (wide && i === 0) return { x: box.x, y: box.y, w: box.w, h }
    const k = i + wide
    return { x: box.x + (k % 2) * (box.w / 2), y: box.y + Math.floor(k / 2) * h, w: box.w / 2, h }
  })
}

/** Platz für den Namen unter jeder Traube */
export const AREA_LABEL = 30

/** Bereiche als Trauben. Alle Punkte gleich groß, damit sich die Mengen vergleichen lassen. */
export function areaClusters(dots: Dot[], order: string[], box: Box): Spot[] {
  const grid = cells(order.length, box)
  const counts = order.map((id) => dots.filter((d) => d.area === id).length)
  const step = Math.min(...counts.map((n, i) => clusterStep(n, Math.min(grid[i].w, grid[i].h - AREA_LABEL) / 2 - 4, 40)))
  const spots = counts.map((n, i) => cluster(n, grid[i].x + grid[i].w / 2, grid[i].y + (grid[i].h - AREA_LABEL) / 2, step))
  const next = order.map(() => 0)
  return dots.map((d) => {
    const i = d.area ? order.indexOf(d.area) : -1
    return i < 0 ? { x: box.x + box.w / 2, y: box.y + box.h / 2, s: 0 } : spots[i][next[i]++]
  })
}

/** Umriss aus Reihen füllen: `width` gibt für die Höhe 0 (unten) bis 1 (oben) die Breite 0 bis 1 an */
function silhouette(n: number, box: Box, width: (t: number) => number, block = false): Spot[] {
  const plan = (step: number) => {
    const rows = Math.max(1, Math.floor(box.h / step))
    return Array.from({ length: rows }, (_, r) => Math.max(1, Math.floor((width(rows === 1 ? 0 : r / (rows - 1)) * box.w) / step)))
  }
  const step = fit(n, Math.min(box.w, box.h) / 2, (s) => plan(s).reduce((a, b) => a + b, 0))
  const rows = plan(step)
  // Überzählige Plätze: beim Block bleibt die oberste Reihe angefangen, sonst weicht die breiteste, damit die Spitze steht
  for (let extra = rows.reduce((a, b) => a + b, 0) - n; extra > 0; extra--) rows[block ? rows.findLastIndex((c) => c > 0) : rows.lastIndexOf(Math.max(...rows))]--
  const kept = rows.filter((c) => c > 0)
  const top = box.y + (box.h - kept.length * step) / 2
  return kept.flatMap((c, r) => Array.from({ length: c }, (_, i) => ({
    x: box.x + box.w / 2 + (i - (c - 1) / 2) * step, y: top + (kept.length - r - 0.5) * step, s: step * GAP,
  })))
}

/** Aus denselben Punkten wird das Bild der Woche */
export function kindShape(kind: WeekKind, n: number, box: Box): Spot[] {
  const cx = box.x + box.w / 2, cy = box.y + box.h / 2
  const R = Math.min(box.w, box.h) / 2
  switch (kind) {
    case 'berg': return silhouette(n, box, (t) => 1 - t)
    case 'lagerfeuer': return silhouette(n, { ...box, x: cx - R * 0.72, w: R * 1.44 }, (t) => Math.sin(Math.PI * Math.pow(1 - t, 1.5) * 0.86 + 0.06))
    case 'fundament': return silhouette(n, { ...box, y: cy - box.h * 0.28, h: box.h * 0.56 }, () => 1, true)
    case 'mosaik': return silhouette(n, { x: cx - R, y: cy - R, w: R * 2, h: R * 2 }, () => 1, true)
    case 'uhrwerk': {
      // Ein Zifferblatt: zwölf Stunden (oder ein Vielfaches), der Rest sind zwei Zeiger auf zehn nach zehn
      const ring = n < 17 ? n : n > 76 ? n - 14 : Math.floor((n - 5) / 12) * 12
      const hands = n - ring
      const long = Math.ceil(hands * 0.58)
      const s = Math.min(R * 0.24, (2 * Math.PI * R * 0.88) / ring) * GAP
      const reach = R - s * 1.5
      const h = hands ? Math.min(s, (reach / long) * GAP) : s
      const at = (a: number, r: number, size: number): Spot => ({ x: cx + Math.cos(a) * r, y: cy + Math.sin(a) * r, s: size })
      return Array.from({ length: n }, (_, i) => {
        if (i < ring) return at((i / ring) * Math.PI * 2 - Math.PI / 2, R - s / 2, s)
        const k = i - ring
        // Der große Zeiger beginnt in der Mitte, der kleine einen Schritt daneben
        return k < long ? at(-Math.PI / 6, k * (h / GAP), h) : at((-5 * Math.PI) / 6, (k - long + 1) * (h / GAP), h)
      })
    }
    case 'feuerwerk': {
      const rays = n < 12 ? n : n < 40 ? 10 : 14
      const len = Math.ceil(n / rays)
      return Array.from({ length: n }, (_, i) => {
        const ray = i % rays, k = Math.floor(i / rays)
        const a = (ray / rays) * Math.PI * 2 - Math.PI / 2 + (k % 2) * (Math.PI / rays)
        const t = len === 1 ? 1 : 0.34 + (k / (len - 1)) * 0.66
        const s = Math.min(R * 0.26, (2 * Math.PI * R * 0.36) / rays, (R * 0.9) / len) * (0.55 + 0.45 * t)
        return { x: cx + Math.cos(a) * (R - s / 2) * t, y: cy + Math.sin(a) * (R - s / 2) * t, s }
      })
    }
    case 'spaziergang': {
      const s = Math.min(34, (box.w / n) * 1.5)
      return Array.from({ length: n }, (_, i) => {
        const t = n === 1 ? 0.5 : i / (n - 1)
        return { x: box.x + s / 2 + t * (box.w - s), y: cy + Math.sin(t * Math.PI * 3) * Math.min(R * 0.55, box.w * 0.2), s: s * GAP }
      })
    }
  }
}
