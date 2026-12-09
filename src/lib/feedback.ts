/**
 * Haptik & Konfetti – bewusst klein und ohne Abhängigkeiten.
 * Alles respektiert prefers-reduced-motion.
 */

export const prefersReducedMotion = () =>
  typeof window !== 'undefined' && window.matchMedia?.('(prefers-reduced-motion: reduce)').matches

let switchEl: HTMLInputElement | null = null

/**
 * Kurzes haptisches Feedback.
 * Android: Vibration-API. iOS-Safari (ab 18) hat keine Vibration-API, gibt aber beim
 * Umschalten eines nativen Switch-Checkbox ein System-Haptik-Signal aus.
 */
export function haptic(kind: 'tap' | 'success' | 'celebrate' = 'tap') {
  try {
    if ('vibrate' in navigator && navigator.vibrate) {
      navigator.vibrate(kind === 'tap' ? 12 : kind === 'success' ? [10, 40, 18] : [14, 60, 14, 60, 28])
      return
    }
    if (!switchEl) {
      const label = document.createElement('label')
      label.setAttribute('aria-hidden', 'true')
      label.style.cssText = 'position:fixed;left:-9999px;opacity:0;pointer-events:none'
      switchEl = document.createElement('input')
      switchEl.type = 'checkbox'
      switchEl.setAttribute('switch', '')
      switchEl.tabIndex = -1
      label.appendChild(switchEl)
      document.body.appendChild(label)
    }
    const el = switchEl
    el.parentElement?.click()
    if (kind !== 'tap') setTimeout(() => el.parentElement?.click(), 90)
  } catch {
    // Feedback ist Kür
  }
}

// iOS-Systemfarben statt Regenbogen
const COLORS = ['#007aff', '#34c759', '#ff9500', '#ff2d55', '#5856d6', '#ffcc00', '#30b0c7']

interface Particle { x: number; y: number; vx: number; vy: number; r: number; rot: number; vr: number; color: string; shape: 0 | 1; life: number }

/** Dezentes Konfetti aus einem Punkt (0..1 relativ zum Fenster) */
export function confetti({ x = 0.5, y = 0.42, count = 90, spread = 1, colors = COLORS }: { x?: number; y?: number; count?: number; spread?: number; colors?: string[] } = {}) {
  if (prefersReducedMotion() || typeof document === 'undefined') return
  const canvas = document.createElement('canvas')
  const dpr = Math.min(window.devicePixelRatio || 1, 2)
  const w = window.innerWidth, h = window.innerHeight
  canvas.width = w * dpr; canvas.height = h * dpr
  canvas.style.cssText = `position:fixed;inset:0;width:${w}px;height:${h}px;pointer-events:none;z-index:80`
  document.body.appendChild(canvas)
  const ctx = canvas.getContext('2d')
  if (!ctx) { canvas.remove(); return }
  ctx.scale(dpr, dpr)

  const parts: Particle[] = Array.from({ length: count }, () => {
    const angle = -Math.PI / 2 + (Math.random() - 0.5) * Math.PI * 1.1 * spread
    const speed = 7 + Math.random() * 9
    return {
      x: x * w, y: y * h,
      vx: Math.cos(angle) * speed, vy: Math.sin(angle) * speed,
      r: 3 + Math.random() * 4, rot: Math.random() * Math.PI, vr: (Math.random() - 0.5) * 0.3,
      color: colors[Math.floor(Math.random() * colors.length)], shape: Math.random() < 0.65 ? 0 : 1, life: 1,
    }
  })

  const start = performance.now()
  const DURATION = 2200
  const frame = (now: number) => {
    const t = now - start
    ctx.clearRect(0, 0, w, h)
    for (const p of parts) {
      p.vx *= 0.985; p.vy = p.vy * 0.985 + 0.32
      p.x += p.vx; p.y += p.vy; p.rot += p.vr
      p.life = Math.max(0, 1 - Math.max(0, t - DURATION * 0.55) / (DURATION * 0.45))
      ctx.save()
      ctx.globalAlpha = p.life
      ctx.translate(p.x, p.y); ctx.rotate(p.rot)
      ctx.fillStyle = p.color
      if (p.shape === 0) ctx.fillRect(-p.r, -p.r * 0.45, p.r * 2, p.r * 0.9)
      else { ctx.beginPath(); ctx.arc(0, 0, p.r * 0.6, 0, Math.PI * 2); ctx.fill() }
      ctx.restore()
    }
    if (t < DURATION) requestAnimationFrame(frame)
    else canvas.remove()
  }
  requestAnimationFrame(frame)
}
