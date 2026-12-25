import { expect, it } from 'vitest'
import { navOnScroll, type NavScroll } from './useCompactNav'

const run = (ys: number[], max = 2000, start: NavScroll = { compact: false, turn: 0, y: 0 }) => ys.reduce((s, y) => navOnScroll(s, y, max), start)

it('wird beim Runterscrollen kompakt und beim Hochscrollen wieder groß', () => {
  expect(run([10, 40, 80]).compact).toBe(true)
  expect(run([10, 40, 80, 300, 270]).compact).toBe(false)
})
it('reagiert nicht auf kleines Zittern', () => {
  expect(run([200, 190, 205, 195], 2000, { compact: false, turn: 200, y: 200 }).compact).toBe(false)
  expect(run([80, 300, 285, 300, 290]).compact).toBe(true)
})
it('ist ganz oben immer groß', () => {
  expect(run([80, 300, 0]).compact).toBe(false)
  expect(run([80, 45, 30]).compact).toBe(false)
})
it('lässt sich vom Nachfedern am Seitenende nicht täuschen', () => {
  expect(run([100, 500, 560, 500], 500).compact).toBe(true)
  expect(run([-60, 0], 500).compact).toBe(false)
})
