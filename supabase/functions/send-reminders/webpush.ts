// Web Push ohne Abhängigkeiten: RFC 8291 (aes128gcm) + RFC 8292 (VAPID), nur Web Crypto.
// Läuft in Deno (Supabase Edge Functions) und in Node ≥ 20 (für lokale Tests).

export interface PushSubscriptionKeys { endpoint: string; p256dh: string; auth: string }
export interface Vapid { publicKey: string; privateKey: string; subject: string }

const enc = new TextEncoder()

export function b64urlDecode(s: string): Uint8Array<ArrayBuffer> {
  const pad = '='.repeat((4 - (s.length % 4)) % 4)
  const bin = atob((s + pad).replace(/-/g, '+').replace(/_/g, '/'))
  const out = new Uint8Array(new ArrayBuffer(bin.length))
  for (let i = 0; i < bin.length; i++) out[i] = bin.charCodeAt(i)
  return out
}

export function b64urlEncode(bytes: Uint8Array | ArrayBuffer): string {
  const b = bytes instanceof Uint8Array ? bytes : new Uint8Array(bytes)
  let s = ''
  for (const x of b) s += String.fromCharCode(x)
  return btoa(s).replace(/\+/g, '-').replace(/\//g, '_').replace(/=+$/, '')
}

function concat(...parts: Uint8Array[]): Uint8Array<ArrayBuffer> {
  const out = new Uint8Array(new ArrayBuffer(parts.reduce((n, p) => n + p.length, 0)))
  let o = 0
  for (const p of parts) { out.set(p, o); o += p.length }
  return out
}

async function hmac(key: Uint8Array<ArrayBuffer>, data: Uint8Array<ArrayBuffer>): Promise<Uint8Array<ArrayBuffer>> {
  const k = await crypto.subtle.importKey('raw', key, { name: 'HMAC', hash: 'SHA-256' }, false, ['sign'])
  return new Uint8Array(await crypto.subtle.sign('HMAC', k, data))
}

/** HKDF mit einer Ausgabe-Runde (alle Längen hier ≤ 32 Byte) */
async function hkdf(salt: Uint8Array<ArrayBuffer>, ikm: Uint8Array<ArrayBuffer>, info: Uint8Array<ArrayBuffer>, length: number) {
  const prk = await hmac(salt, ikm)
  return (await hmac(prk, concat(info, new Uint8Array([1])))).slice(0, length)
}

/** Verschlüsselt die Nutzlast für genau ein Abo (RFC 8291, ein Record, ohne Padding). */
export async function encryptPayload(sub: PushSubscriptionKeys, payload: Uint8Array<ArrayBuffer>, salt = crypto.getRandomValues(new Uint8Array(16))) {
  const uaPublic = b64urlDecode(sub.p256dh)
  const authSecret = b64urlDecode(sub.auth)
  const local = await crypto.subtle.generateKey({ name: 'ECDH', namedCurve: 'P-256' }, true, ['deriveBits']) as CryptoKeyPair
  const asPublic = new Uint8Array(await crypto.subtle.exportKey('raw', local.publicKey))
  const uaKey = await crypto.subtle.importKey('raw', uaPublic, { name: 'ECDH', namedCurve: 'P-256' }, false, [])
  const ecdhSecret = new Uint8Array(await crypto.subtle.deriveBits({ name: 'ECDH', public: uaKey }, local.privateKey, 256))

  const ikm = await hkdf(authSecret, ecdhSecret, concat(enc.encode('WebPush: info\0'), uaPublic, asPublic), 32)
  const cek = await hkdf(salt, ikm, enc.encode('Content-Encoding: aes128gcm\0'), 16)
  const nonce = await hkdf(salt, ikm, enc.encode('Content-Encoding: nonce\0'), 12)

  const key = await crypto.subtle.importKey('raw', cek, 'AES-GCM', false, ['encrypt'])
  const cipher = new Uint8Array(await crypto.subtle.encrypt({ name: 'AES-GCM', iv: nonce }, key, concat(payload, new Uint8Array([2]))))

  const rs = new Uint8Array(4)
  new DataView(rs.buffer).setUint32(0, 4096)
  return concat(salt, rs, new Uint8Array([asPublic.length]), asPublic, cipher)
}

/** Kontaktadresse, wie Apple sie verlangt: „mailto:…“ oder „https://…“, ohne Leerzeichen und Klammern drumherum */
export function normalizeSubject(raw: string): string {
  const s = raw.trim().replace(/^["'<\s]+|["'>\s]+$/g, '')
  if (/^https:\/\//i.test(s)) return s
  return `mailto:${s.replace(/^mailto:/i, '').replace(/^[<\s]+/, '')}`
}

async function signingKey(vapid: Vapid) {
  const pub = b64urlDecode(vapid.publicKey)
  const jwk: JsonWebKey = {
    kty: 'EC', crv: 'P-256', d: vapid.privateKey,
    x: b64urlEncode(pub.slice(1, 33)), y: b64urlEncode(pub.slice(33, 65)),
  }
  return await crypto.subtle.importKey('jwk', jwk, { name: 'ECDSA', namedCurve: 'P-256' }, false, ['sign'])
}

/**
 * Prüft die VAPID-Angaben, bevor etwas verschickt wird. Apple antwortet auf beide Fehler nur mit „BadJwtToken“,
 * und Deno signiert mit einem unpassenden Schlüssel, ohne sich zu beschweren.
 */
export async function vapidProblem(vapid: Vapid): Promise<string | null> {
  if (!/^(mailto:[^\s@<>]+@[^\s@<>]+\.[^\s@<>]+|https:\/\/\S+)$/i.test(vapid.subject)) return 'VAPID_SUBJECT ist keine gültige Kontaktadresse'
  try {
    const probe = enc.encode('done')
    const algo = { name: 'ECDSA', hash: 'SHA-256' }
    const sig = await crypto.subtle.sign(algo, await signingKey(vapid), probe)
    const pub = await crypto.subtle.importKey('raw', b64urlDecode(vapid.publicKey), { name: 'ECDSA', namedCurve: 'P-256' }, false, ['verify'])
    if (await crypto.subtle.verify(algo, pub, sig, probe)) return null
  } catch { /* unlesbarer oder unpassender Schlüssel */ }
  return 'VAPID_PRIVATE_KEY und VAPID_PUBLIC_KEY gehören nicht zusammen'
}

/** VAPID-Header (RFC 8292): JWT mit ES256, gültig 12 Stunden */
export async function vapidAuthorization(endpoint: string, vapid: Vapid, now = Math.floor(Date.now() / 1000)) {
  const key = await signingKey(vapid)
  const header = b64urlEncode(enc.encode(JSON.stringify({ typ: 'JWT', alg: 'ES256' })))
  const claims = b64urlEncode(enc.encode(JSON.stringify({ aud: new URL(endpoint).origin, exp: now + 12 * 3600, sub: vapid.subject })))
  const sig = new Uint8Array(await crypto.subtle.sign({ name: 'ECDSA', hash: 'SHA-256' }, key, enc.encode(`${header}.${claims}`)))
  return `vapid t=${header}.${claims}.${b64urlEncode(sig)}, k=${vapid.publicKey}`
}

/** Baut den fertigen Request; senden mit fetch(). */
export async function buildPushRequest(sub: PushSubscriptionKeys, payload: unknown, vapid: Vapid, opts: { ttl?: number; urgency?: 'very-low' | 'low' | 'normal' | 'high'; topic?: string } = {}) {
  const body = await encryptPayload(sub, enc.encode(JSON.stringify(payload)))
  const headers: Record<string, string> = {
    'Content-Encoding': 'aes128gcm',
    'Content-Type': 'application/octet-stream',
    TTL: String(opts.ttl ?? 7200),
    Urgency: opts.urgency ?? 'normal',
    Authorization: await vapidAuthorization(sub.endpoint, vapid),
  }
  if (opts.topic) headers.Topic = opts.topic
  return { url: sub.endpoint, init: { method: 'POST', headers, body } satisfies RequestInit }
}
