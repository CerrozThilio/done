import { supabase } from './supabase'

/**
 * Push-Erinnerungen im Browser.
 * iPhone/iPad: nur ab iOS 16.4 und nur, wenn Done über „Zum Home-Bildschirm“ installiert
 * und von dort geöffnet wurde. Die Erlaubnis darf nur nach einem Tippen angefragt werden.
 */

export const VAPID_PUBLIC_KEY = (import.meta.env.VITE_VAPID_PUBLIC_KEY as string | undefined)?.trim() || ''

export type PushState =
  | 'unconfigured'   // Server-Schlüssel fehlt noch
  | 'unsupported'    // Browser kann kein Web-Push
  | 'needs-install'  // iPhone/iPad im Browser-Tab: erst installieren
  | 'denied'         // Erlaubnis abgelehnt (nur in den Einstellungen umkehrbar)
  | 'ready'          // kann angefragt werden
  | 'granted'        // erlaubt (Abo kann trotzdem fehlen)

export function isIOS(): boolean {
  const ua = navigator.userAgent
  return /iPad|iPhone|iPod/.test(ua) || (ua.includes('Macintosh') && navigator.maxTouchPoints > 1)
}

export function isStandalone(): boolean {
  return window.matchMedia?.('(display-mode: standalone)').matches
    || (navigator as Navigator & { standalone?: boolean }).standalone === true
}

export function pushState(): PushState {
  if (!VAPID_PUBLIC_KEY) return 'unconfigured'
  if (isIOS() && !isStandalone()) return 'needs-install'
  if (!('serviceWorker' in navigator) || !('PushManager' in window) || !('Notification' in window)) return 'unsupported'
  if (Notification.permission === 'denied') return 'denied'
  if (Notification.permission === 'granted') return 'granted'
  return 'ready'
}

export function urlBase64ToUint8Array(base64: string): Uint8Array<ArrayBuffer> {
  const padded = (base64 + '='.repeat((4 - (base64.length % 4)) % 4)).replace(/-/g, '+').replace(/_/g, '/')
  const raw = atob(padded)
  const out = new Uint8Array(new ArrayBuffer(raw.length))
  for (let i = 0; i < raw.length; i++) out[i] = raw.charCodeAt(i)
  return out
}

async function registration(): Promise<ServiceWorkerRegistration> {
  const existing = await navigator.serviceWorker.getRegistration()
  if (existing) return existing
  // Im Dev-Modus gibt es keinen generierten Service Worker: nur auf dem Live-Build testbar
  return navigator.serviceWorker.ready
}

/** Muss direkt aus einem Tippen heraus aufgerufen werden. */
export async function enablePush(): Promise<'ok' | 'denied' | 'error'> {
  try {
    const permission = await Notification.requestPermission()
    if (permission !== 'granted') return 'denied'
    const reg = await registration()
    const sub = (await reg.pushManager.getSubscription())
      ?? (await reg.pushManager.subscribe({ userVisibleOnly: true, applicationServerKey: urlBase64ToUint8Array(VAPID_PUBLIC_KEY) }))
    const json = sub.toJSON() as { endpoint: string; keys: { p256dh: string; auth: string } }
    const { error } = await supabase.rpc('save_push_subscription', {
      p_endpoint: json.endpoint, p_p256dh: json.keys.p256dh, p_auth: json.keys.auth, p_user_agent: navigator.userAgent,
    })
    if (error) throw error
    return 'ok'
  } catch (err) {
    console.error(err)
    return 'error'
  }
}

/** Dieses Gerät abmelden (Erinnerungen auf anderen Geräten bleiben). */
export async function disablePushOnThisDevice(): Promise<void> {
  if (!('serviceWorker' in navigator)) return
  const reg = await navigator.serviceWorker.getRegistration()
  const sub = await reg?.pushManager.getSubscription()
  if (!sub) return
  await supabase.from('push_subscriptions').delete().eq('endpoint', sub.endpoint)
  await sub.unsubscribe()
}

export async function hasSubscriptionOnThisDevice(): Promise<boolean> {
  if (!('serviceWorker' in navigator) || !('PushManager' in window)) return false
  const reg = await navigator.serviceWorker.getRegistration()
  return Boolean(await reg?.pushManager.getSubscription())
}

export function browserTimezone(): string {
  try { return Intl.DateTimeFormat().resolvedOptions().timeZone || 'Europe/Berlin' } catch { return 'Europe/Berlin' }
}

// ---------- Installation (Android/Chrome/Edge bieten einen eigenen Dialog an) ----------

interface BeforeInstallPromptEvent extends Event { prompt: () => Promise<void>; userChoice: Promise<{ outcome: string }> }
let deferredPrompt: BeforeInstallPromptEvent | null = null
const listeners = new Set<() => void>()
if (typeof window !== 'undefined') {
  window.addEventListener('beforeinstallprompt', (e) => {
    e.preventDefault()
    deferredPrompt = e as BeforeInstallPromptEvent
    listeners.forEach((l) => l())
  })
  window.addEventListener('appinstalled', () => { deferredPrompt = null; listeners.forEach((l) => l()) })
}
export const canPromptInstall = () => deferredPrompt !== null
export function onInstallPromptChange(cb: () => void) { listeners.add(cb); return () => { listeners.delete(cb) } }
export async function promptInstall(): Promise<boolean> {
  if (!deferredPrompt) return false
  await deferredPrompt.prompt()
  const { outcome } = await deferredPrompt.userChoice
  deferredPrompt = null
  listeners.forEach((l) => l())
  return outcome === 'accepted'
}
