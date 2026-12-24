import { describe, expect, it } from 'vitest'
import { b64urlDecode, b64urlEncode, normalizeSubject, vapidAuthorization, vapidProblem } from '../../supabase/functions/send-reminders/webpush'

async function keyPair() {
  const k = await crypto.subtle.generateKey({ name: 'ECDSA', namedCurve: 'P-256' }, true, ['sign', 'verify']) as CryptoKeyPair
  return {
    verify: k.publicKey,
    publicKey: b64urlEncode(await crypto.subtle.exportKey('raw', k.publicKey)),
    privateKey: (await crypto.subtle.exportKey('jwk', k.privateKey)).d!,
  }
}
const subject = 'mailto:hallo@example.com'

describe('Push-Absender (VAPID)', () => {
  it('bringt die Kontaktadresse in die Form, die Apple annimmt', () => {
    for (const s of ['hallo@example.com', 'mailto: hallo@example.com', ' <mailto:hallo@example.com> ', '"hallo@example.com"\n']) expect(normalizeSubject(s)).toBe(subject)
    expect(normalizeSubject('https://example.com')).toBe('https://example.com')
  })
  it('erkennt vertauschte Schlüssel und kaputte Adressen vor dem Versand', async () => {
    const a = await keyPair(), b = await keyPair()
    expect(await vapidProblem({ ...a, subject })).toBeNull()
    expect(await vapidProblem({ publicKey: a.publicKey, privateKey: b.privateKey, subject })).toMatch(/gehören nicht zusammen/)
    expect(await vapidProblem({ ...a, subject: 'mailto:Done' })).toMatch(/Kontaktadresse/)
  })
  it('signiert so, dass der öffentliche Schlüssel es bestätigt', async () => {
    const a = await keyPair()
    const [h, c, sig] = (await vapidAuthorization('https://web.push.apple.com/abc', { ...a, subject })).match(/t=([^,]+)/)![1].split('.')
    expect(await crypto.subtle.verify({ name: 'ECDSA', hash: 'SHA-256' }, a.verify, b64urlDecode(sig), new TextEncoder().encode(`${h}.${c}`))).toBe(true)
    expect(JSON.parse(atob(c.replace(/-/g, '+').replace(/_/g, '/')))).toMatchObject({ aud: 'https://web.push.apple.com', sub: subject })
  })
})
