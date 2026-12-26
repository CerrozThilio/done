import { expect, it } from 'vitest'
import { bendAt } from './liquidGlass'

const W = 366, H = 64
it('lässt die Mitte unverzerrt, damit die Beschriftung ruhig liegt', () => {
  expect(bendAt(W / 2, H / 2, W, H)).toEqual([0, 0])
  expect(bendAt(100, H / 2 + 8, W, H)[1]).toBeCloseTo(0)
})
it('biegt am Rand nach innen, außen am stärksten', () => {
  const [, top] = bendAt(150, 0.5, W, H), [, inner] = bendAt(150, 8, W, H), [, bottom] = bendAt(150, H - 0.5, W, H)
  expect(top).toBeGreaterThan(0.7)
  expect(inner).toBeGreaterThan(0)
  expect(inner).toBeLessThan(top)
  expect(bottom).toBeCloseTo(-top)
  expect(bendAt(0.5, H / 2, W, H)[0]).toBeGreaterThan(0.7)
})
