import { QueryClient } from '@tanstack/react-query'
import { afterEach, beforeEach, expect, test, vi } from 'vitest'
import { createOfflineCache } from './offlineCache'

function memory() {
  const m = new Map<string, string>()
  return { getItem: (k: string) => m.get(k) ?? null, setItem: (k: string, v: string) => void m.set(k, v), removeItem: (k: string) => void m.delete(k), m }
}
beforeEach(() => { vi.useFakeTimers() })
afterEach(() => { vi.useRealTimers() })

function saved(storage: ReturnType<typeof memory>) {
  const qc = new QueryClient()
  const switchUser = createOfflineCache(qc, storage)
  switchUser('lea')
  qc.setQueryData(['tasks'], [{ id: 't1' }])
  qc.setQueryData(['completions', 'oneoff'], new Set(['t9']))
  qc.setQueryData(['geheim'], 1)
  vi.advanceTimersByTime(1500)
  return { qc, switchUser }
}

test('stellt den Stand desselben Kontos wieder her, auch Sets', () => {
  const storage = memory(); saved(storage)
  const qc = new QueryClient()
  createOfflineCache(qc, storage)('lea')
  expect(qc.getQueryData(['tasks'])).toEqual([{ id: 't1' }])
  expect(qc.getQueryData<Set<string>>(['completions', 'oneoff'])?.has('t9')).toBe(true)
  expect(qc.getQueryData(['geheim'])).toBeUndefined()
})

test('gespeicherte Daten gelten als veraltet und werden neu geladen', () => {
  const storage = memory(); saved(storage)
  const qc = new QueryClient()
  createOfflineCache(qc, storage)('lea')
  expect(qc.getQueryState(['tasks'])?.isInvalidated).toBe(true)
})

test('merkt sich kein Profil, das noch im Onboarding steckt', () => {
  const storage = memory()
  const qc = new QueryClient()
  createOfflineCache(qc, storage)('lea')
  qc.setQueryData(['profile', 'lea'], { id: 'lea', onboarded_at: null })
  vi.advanceTimersByTime(1500)
  const again = new QueryClient()
  createOfflineCache(again, storage)('lea')
  expect(again.getQueryData(['profile', 'lea'])).toBeUndefined()
})

test('ein anderes Konto sieht nichts davon', () => {
  const storage = memory(); saved(storage)
  const qc = new QueryClient()
  createOfflineCache(qc, storage)('tom')
  expect(qc.getQueryData(['tasks'])).toBeUndefined()
  expect(storage.m.size).toBe(0)
})

test('Abmelden löscht Speicher und Cache', () => {
  const storage = memory(); const { qc, switchUser } = saved(storage)
  switchUser(null); vi.advanceTimersByTime(1500)
  expect(storage.m.size).toBe(0)
  expect(qc.getQueryData(['tasks'])).toBeUndefined()
})
