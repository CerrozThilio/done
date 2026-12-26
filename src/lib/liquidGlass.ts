/**
 * Liquid Glass: Die Leiste bricht den Inhalt, der unter ihr liegt.
 *
 * Safari kann SVG-Filter nicht auf den Hintergrund anwenden (backdrop-filter: url(), WebKit-Bug 245510), auf
 * eigene Inhalte aber schon. Deshalb liegt in der Leiste ein stummes Abbild des Seitenausschnitts unter ihr,
 * das beim Scrollen mitläuft und durch einen Verschiebungsfilter gezeichnet wird. Ein Weg für alle Browser.
 */

/** Wie weit der Rand den Inhalt höchstens verschiebt (px) */
const BEND = 30
/** Breite des gewölbten Rands (px). Schmaler als BEND: ganz außen spiegelt sich der Inhalt wie in einer Glaskante. */
const BEZEL = 22
/** Farbsaum: Rot wird etwas weniger, Blau etwas stärker gebrochen */
const DISPERSION = 0.16
/** Lichtstreuung im Glas (px) */
const DIFFUSION = 2.4
/** So viel Seite über und unter dem Bildschirm steckt im Abbild (Anteil der Bildschirmhöhe) */
const MARGIN = 0.75

/**
 * Verschiebung an einem Punkt einer Kapsel (w × h), als Richtung nach innen mit Stärke 0 bis 1.
 * In der Mitte ist das Glas plan (0), zum Rand hin wird es immer steiler.
 */
export function bendAt(x: number, y: number, w: number, h: number): [number, number] {
  const r = Math.min(w, h) / 2
  const cx = Math.min(Math.max(x, r), w - r), cy = Math.min(Math.max(y, r), h - r)
  const dx = cx - x, dy = cy - y
  const dist = Math.hypot(dx, dy)
  if (dist === 0) return [0, 0]
  const t = Math.min(Math.max(1 - (r - dist) / BEZEL, 0), 1)
  // Kreisprofil: Steigung einer runden Kante, am Rand begrenzt
  const strength = 1 - Math.sqrt(1 - t * t)
  return [(dx / dist) * strength, (dy / dist) * strength]
}

/** Verschiebungskarte als Bild: Rot = waagerecht, Grün = senkrecht, 128 = keine Verschiebung */
function bake(w: number, h: number): string {
  const canvas = document.createElement('canvas')
  canvas.width = w
  canvas.height = h
  const ctx = canvas.getContext('2d')
  if (!ctx) return ''
  const img = ctx.createImageData(w, h)
  for (let y = 0; y < h; y++) {
    for (let x = 0; x < w; x++) {
      const [dx, dy] = bendAt(x + 0.5, y + 0.5, w, h)
      const i = (y * w + x) * 4
      img.data[i] = Math.round(127.5 + dx * 127.5)
      img.data[i + 1] = Math.round(127.5 + dy * 127.5)
      img.data[i + 2] = 128
      img.data[i + 3] = 255
    }
  }
  ctx.putImageData(img, 0, 0)
  return canvas.toDataURL()
}

let filters = 0

/**
 * Die Karte braucht feste Maße in px, der Filterbereich aber Prozent: Alles andere setzt WebKit versetzt.
 * Geprüft mit WebKitGTK 2.52, vor Änderungen hier unbedingt wieder dort ansehen.
 */
function fit(filter: SVGFilterElement, w: number, h: number) {
  filter.firstElementChild?.setAttribute('width', String(w))
  filter.firstElementChild?.setAttribute('height', String(h))
}

/** Baut den Filter. Jede Größe bekommt eine neue id, weil WebKit Filter je id zwischenspeichert. */
function createFilter(svg: SVGSVGElement, w: number, h: number, map: string): SVGFilterElement {
  const id = `liquid-${++filters}`
  const pass = (scale: number, name: string, r: number, g: number, b: number) =>
    `<feDisplacementMap in="soft" in2="map" scale="${2 * BEND * scale}" xChannelSelector="R" yChannelSelector="G" result="d"/>` +
    `<feColorMatrix in="d" values="${r} 0 0 0 0 0 ${g} 0 0 0 0 0 ${b} 0 0 0 0 0 1 0" result="${name}"/>`
  const holder = document.createElementNS('http://www.w3.org/2000/svg', 'g')
  holder.innerHTML =
    `<filter id="${id}" x="0" y="0" width="100%" height="100%" color-interpolation-filters="sRGB">` +
    `<feImage href="${map}" x="0" y="0" width="${w}" height="${h}" preserveAspectRatio="none" result="map"/>` +
    `<feGaussianBlur in="SourceGraphic" stdDeviation="${DIFFUSION}" result="soft"/>` +
    pass(1 - DISPERSION, 'r', 1, 0, 0) + pass(1, 'g', 0, 1, 0) + pass(1 + DISPERSION, 'b', 0, 0, 1) +
    '<feBlend in="r" in2="g" mode="screen" result="rg"/><feBlend in="rg" in2="b" mode="screen"/></filter>'
  svg.append(holder)
  holder.dataset.size = `${w}x${h}`
  return holder.firstElementChild as SVGFilterElement
}

/**
 * Kopiert, was im Fenster [top, bottom] liegt. Alles außerhalb wird durch leere Kästen gleicher Höhe ersetzt,
 * damit auch lange Seiten wie Entdecken klein bleiben.
 */
function copyVisible(el: Element, top: number, bottom: number): Element {
  const r = el.getBoundingClientRect()
  if (r.height > 0 && (r.bottom < top || r.top > bottom)) {
    const box = el.cloneNode(false) as HTMLElement
    if (el instanceof HTMLElement) { box.style.boxSizing = 'border-box'; box.style.height = `${r.height}px` }
    return box
  }
  if (el.children.length === 0 || el instanceof SVGElement || r.height < 240) return el.cloneNode(true) as Element
  const copy = el.cloneNode(false) as Element
  for (const child of el.childNodes) copy.append(child instanceof Element ? copyVisible(child, top, bottom) : child.cloneNode(true))
  return copy
}

/** Das Stylesheet der Seite für das Abbild. Farben und Schrift erbt es ohnehin von der Leiste. */
function pageStyles(): CSSStyleSheet {
  const sheet = new CSSStyleSheet()
  sheet.replaceSync([...document.styleSheets].flatMap((s) => {
    // Fremde Stylesheets (Browser-Erweiterungen) darf man nicht lesen
    try { return [...s.cssRules] } catch { return [] }
  }).filter((r) => !(r instanceof CSSFontFaceRule)).map((r) => r.cssText).join('\n'))
  return sheet
}

/**
 * Hält das Abbild in `host` (Kind der Leiste) aktuell. Gibt das Aufräumen zurück.
 * Aufbau: host > .liquid-source (mit Filter) > Hintergrundverlauf + Kopie von `page`. Alles steckt in einem
 * geschlossenen Shadow Root: doppelte ids, Radiogruppen und Suchen im Dokument kommen der echten Seite nicht in die Quere.
 */
export function startLiquidGlass(host: HTMLElement, page: HTMLElement): () => void {
  const source = document.createElement('div')
  source.className = 'liquid-source'
  const ambient = document.createElement('div')
  ambient.className = 'ambient'
  const layer = document.createElement('div')
  layer.className = 'liquid-page'
  source.append(ambient, layer)
  const svg = document.createElementNS('http://www.w3.org/2000/svg', 'svg')
  svg.setAttribute('class', 'liquid-defs')
  // Ein Shadow Root lässt sich nicht wieder entfernen, deshalb hängt er an einem eigenen Element
  const shell = document.createElement('div')
  const root = shell.attachShadow({ mode: 'closed' })
  root.adoptedStyleSheets = [pageStyles()]
  root.append(svg, source)
  host.append(shell)

  let frame = 0, awakeUntil = 0, bakeTimer = 0, copyTimer = 0, stopped = false
  let copiedAt = 0, size = ''
  let filter: SVGFilterElement | null = null

  const copy = () => {
    copyTimer = 0
    const h = window.innerHeight
    const clone = copyVisible(page, -h * MARGIN, h * (1 + MARGIN)) as HTMLElement
    clone.querySelectorAll('.fixed, [role=dialog], script, video, iframe').forEach((e) => e.remove())
    layer.replaceChildren(clone)
    copiedAt = window.scrollY
    wake()
  }
  const copySoon = () => { if (!copyTimer) copyTimer = window.setTimeout(copy, 120) }

  const bakeNow = async () => {
    const w = host.offsetWidth, h = host.offsetHeight
    const next = `${w}x${h}`
    if (!w || !h || next === size) return
    // Größe schon einmal gebaut (groß oder kompakt): denselben Filter wieder nehmen
    let ready = svg.querySelector<SVGFilterElement>(`[data-size="${next}"] > filter`)
    if (!ready) {
      const map = bake(w, h)
      if (!map) return
      const img = new Image()
      img.src = map
      await img.decode().catch(() => {})
      if (stopped) return
      ready = createFilter(svg, w, h, map)
      while (svg.childElementCount > 6) svg.firstElementChild?.remove()
      // Dem Bild im Filter kurz Zeit zum Laden geben, sonst blinkt die Leiste
      await new Promise((r) => setTimeout(r, 60))
      if (stopped || `${host.offsetWidth}x${host.offsetHeight}` !== next) return
    }
    fit(ready, w, h)
    filter = ready
    size = next
    source.style.filter = `url(#${filter.id}) saturate(1.35)`
    source.style.visibility = 'visible'
    host.dataset.ready = ''
  }

  const place = () => {
    const bar = host.getBoundingClientRect(), p = page.getBoundingClientRect()
    ambient.style.cssText = `width:${window.innerWidth}px;height:${window.innerHeight}px;transform:translate(${-bar.left}px,${-bar.top}px)`
    layer.style.width = `${p.width}px`
    layer.style.transform = `translate(${p.left - bar.left}px,${p.top - bar.top}px)`
    if (Math.abs(window.scrollY - copiedAt) > window.innerHeight * MARGIN * 0.6) copySoon()
  }
  // Nur solange sich etwas bewegt läuft eine Schleife, danach ruht alles
  const tick = () => {
    frame = 0
    place()
    if (performance.now() < awakeUntil) frame = requestAnimationFrame(tick)
  }
  const wake = () => {
    awakeUntil = performance.now() + 500
    if (!frame) frame = requestAnimationFrame(tick)
  }
  const onResize = () => { copySoon(); wake() }

  const pageChanges = new MutationObserver(copySoon)
  pageChanges.observe(page, { childList: true, subtree: true, characterData: true, attributes: true, attributeFilter: ['class', 'style', 'aria-expanded'] })
  const sizes = new ResizeObserver(() => {
    if (filter) fit(filter, host.offsetWidth, host.offsetHeight)
    wake()
    window.clearTimeout(bakeTimer)
    // Während die Leiste schrumpft oder wächst, dehnt sich die alte Karte mit
    bakeTimer = window.setTimeout(bakeNow, size ? 90 : 0)
  })
  sizes.observe(host)
  window.addEventListener('scroll', wake, { passive: true })
  window.addEventListener('resize', onResize)
  copy()

  return () => {
    stopped = true
    cancelAnimationFrame(frame)
    window.clearTimeout(bakeTimer)
    window.clearTimeout(copyTimer)
    pageChanges.disconnect()
    sizes.disconnect()
    window.removeEventListener('scroll', wake)
    window.removeEventListener('resize', onResize)
    host.replaceChildren()
    delete host.dataset.ready
  }
}
