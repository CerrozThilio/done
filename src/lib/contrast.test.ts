import { describe, expect, it } from 'vitest'
import css from '../index.css?raw'

// Kleine Schrift braucht mindestens 4,5:1 (WCAG AA). Geprüft wird gegen alle Flächen, auf denen sie steht.
const [light, dark] = [css.slice(0, css.indexOf('@media (prefers-color-scheme: dark)')), css.slice(css.indexOf('@media (prefers-color-scheme: dark)'), css.indexOf('@theme'))]

type Rgba = [number, number, number, number]
function color(block: string, name: string): Rgba {
  const v = block.match(new RegExp(`--${name}: ([^;]+);`))![1]
  if (v.startsWith('#')) return [1, 3, 5].map((i) => parseInt(v.slice(i, i + 2), 16)).concat(1) as Rgba
  return v.match(/[\d.]+/g)!.map(Number) as Rgba
}
const over = ([r, g, b, a]: Rgba, under: Rgba): Rgba => [r, g, b].map((c, i) => c * a + under[i] * (1 - a)).concat(1) as Rgba
const lum = (c: Rgba) => c.slice(0, 3).map((v) => v / 255).map((v) => (v <= 0.04045 ? v / 12.92 : ((v + 0.055) / 1.055) ** 2.4)).reduce((s, v, i) => s + v * [0.2126, 0.7152, 0.0722][i], 0)
const ratio = (a: Rgba, b: Rgba) => { const [x, y] = [lum(a), lum(b)].sort((p, q) => q - p); return (x + 0.05) / (y + 0.05) }

describe.each([['hell', light], ['dunkel', dark]])('Lesbarkeit im Modus %s', (_, block) => {
  const bg = color(block, 'bg')
  const blobs = [1, 2, 3, 4].map((n) => over([bg[0], bg[1], bg[2], 0.15], color(block, `blob-${n}`)))
  const plain = [bg, color(block, 'paper'), color(block, 'glass-bg-strong'), ...blobs, ...blobs.map((b) => over(color(block, 'glass-bg'), b))]
  const filled = [bg, color(block, 'paper'), color(block, 'glass-bg-strong')].map((s) => over(color(block, 'fill'), s))

  it.each(['fg', 'muted', 'accent-text', 'positive-text', 'xp-text', 'danger-text'])('%s ist überall lesbar', (name) => {
    for (const surface of [...plain, ...filled]) expect(ratio(over(color(block, name), surface), surface)).toBeGreaterThanOrEqual(4.5)
  })
  it('weiße Schrift auf blauen Knöpfen ist lesbar', () => {
    expect(ratio([255, 255, 255, 1], color(block, 'accent-fill'))).toBeGreaterThanOrEqual(4.5)
  })
})
