import { Link } from 'react-router-dom'
import type { ReactNode } from 'react'
import { groupAreas, levelName, type AreaState } from '../lib/areas'
import type { Category } from '../lib/types'
import { WeekRing } from './AreaBits'

/**
 * Alle Bereiche als Kacheln zu zweit nebeneinander: erst die mit eigenem Wochenziel und ihrem Stand, dann der Rest.
 * Innerhalb der Gruppen steht vorn, wo zuletzt am meisten los war. Details liegen auf der Bereichs-Seite.
 */
export function AreaTiles({ categories, levels, xp }: { categories: Category[]; levels: AreaState[]; xp: Map<string, number> }) {
  const byId = new Map(levels.map((l) => [l.category_id, l]))
  const { goals, others } = groupAreas(categories, levels, xp)
  const reached = goals.filter((g) => g.count >= g.target).length
  return (
    <div className="mt-4 space-y-4">
      {goals.length > 0 && (
        <section>
          <GroupTitle title="Mit Wochenziel" aside={`${reached} von ${goals.length} erreicht`} />
          <ul className="grid grid-cols-2 gap-2">
            {goals.map(({ cat, count, target }) => (
              <Tile key={cat.id} cat={cat} state={byId.get(cat.id)} week={`diese Woche ${count} von ${target}`}>
                <WeekRing count={count} target={target} color={cat.color} size={34} />
              </Tile>
            ))}
          </ul>
        </section>
      )}
      {others.length > 0 && (
        <section>
          <GroupTitle title={goals.length ? 'Weitere Bereiche' : 'Deine Bereiche'} />
          <ul className="grid grid-cols-2 gap-2">
            {others.map((cat) => (
              <Tile key={cat.id} cat={cat} state={byId.get(cat.id)}>
                <span className="h-2.5 w-2.5 shrink-0 rounded-full" style={{ background: cat.color }} />
              </Tile>
            ))}
          </ul>
        </section>
      )}
    </div>
  )
}

function GroupTitle({ title, aside }: { title: string; aside?: string }) {
  return (
    <div className="mb-2 flex items-baseline justify-between gap-3">
      <h3 className="text-[13px] font-semibold text-muted">{title}</h3>
      {aside && <span className="text-[13px] tabular-nums text-muted">{aside}</span>}
    </div>
  )
}

function Tile({ cat, state, week, children }: { cat: Category; state?: AreaState; week?: string; children: ReactNode }) {
  const level = state?.level ?? null
  const label = [cat.name, week, level == null ? 'Stufe noch offen' : `Stufe ${level}, ${levelName(level)}${state?.provisional ? ', vorläufig' : ''}`]
  return (
    <li>
      <Link to={`/fortschritt/bereich/${cat.id}`} aria-label={label.filter(Boolean).join(', ')}
        className="flex h-full min-h-[52px] items-center gap-2.5 rounded-2xl bg-fill px-2.5 py-2 transition active:scale-[0.98]">
        {children}
        <span className="min-w-0 flex-1">
          <span className="line-clamp-2 text-[14px] font-medium leading-tight [overflow-wrap:anywhere] hyphens-auto">{cat.name}</span>
          <span className="mt-0.5 block text-[12px] leading-tight text-muted">{level == null ? 'noch offen' : `Stufe ${level}`}</span>
        </span>
      </Link>
    </li>
  )
}
