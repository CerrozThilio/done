import { useEffect, useLayoutEffect, useMemo, useRef, useState, type CSSProperties, type PointerEvent, type ReactNode } from 'react'
import { Link, useLocation, useNavigate, useSearchParams } from 'react-router-dom'
import { ChevronRight, Pause, Play, Share, X } from 'lucide-react'
import { useAuth } from '../lib/auth'
import { useAllMembers, useCategories, useCompletionsSince, useDoneOneOffIds, useGroups, useSaveWeekReview, useTasks, useTaskSlots, useTaskTitles, useWeekReviews } from '../lib/queries'
import { useGoals } from '../lib/goals'
import { useToday } from '../lib/useToday'
import { addDays, fromDateKey, isoWeekday, startOfWeek, toDateKey } from '../lib/schedule'
import { WEEKDAY_LONG } from '../lib/progress'
import { FEELING_FACES, FEELING_WORDS, LIBRARY_AREAS } from '../lib/areas'
import { useFocusAreas } from '../lib/focusAreas'
import { weekLabel } from '../lib/week'
import { buildOutlook, buildRecap, dayShort, findChances, goalMoves, joinNames, type Chance, type Dot, type GoalMove, type Outlook, type Recap } from '../lib/recap'
import { AREA_LABEL, areaClusters, blob, cells, columns, heap, kindShape, type Box, type Spot } from '../lib/dots'
import { drawCard, shareCard } from '../lib/recapCard'
import { confetti, haptic, prefersReducedMotion } from '../lib/feedback'
import { friendlyError } from '../lib/errors'
import { useToast } from '../components/Toast'
import '../recap.css'

const INK = '#17130e', CREAM = '#fff8ea'

interface Stage { w: number; h: number; top: number; bottom: number }
interface Scene {
  key: string
  bg: string
  on?: string
  /** Farbe der Punkte, null: jeder in der Farbe seines Bereichs */
  dots?: string | null
  /** Sekunden bis zur nächsten Szene. Ohne Angabe wartet sie. */
  secs?: number
  place: (dots: Dot[], stage: Stage) => Spot[]
  view: (stage: Stage) => ReactNode
}

/** Wochenrückblick als Film: Jede erledigte Sache ist ein Punkt, der sich in jeder Szene neu einordnet. */
export default function RecapPage() {
  const uid = useAuth().session!.user.id
  const { today, todayKey } = useToday()
  const [params] = useSearchParams()
  const navigate = useNavigate()
  const location = useLocation()
  const thisWeek = toDateKey(startOfWeek(today))
  const lastWeek = toDateKey(addDays(fromDateKey(thisWeek), -7))
  const week = params.get('woche') === lastWeek ? lastWeek : thisWeek
  const running = week === thisWeek

  // Dieselbe Abfrage wie auf Heute, meist also schon geladen. Reicht immer für diese, die letzte und die Woche davor.
  const completions = useCompletionsSince(toDateKey(addDays(today, -30)))
  const mineIds = (completions.data ?? []).filter((c) => c.user_id === uid && c.completed_on >= week).map((c) => c.task_id)
  const titles = useTaskTitles(mineIds)
  const categories = useCategories()
  const groups = useGroups()
  const members = useAllMembers()
  const goals = useGoals()
  const tasks = useTasks()
  const doneOneOff = useDoneOneOffIds()
  const slots = useTaskSlots()
  const reviews = useWeekReviews()
  const focus = useFocusAreas()

  const loading = [completions, titles, categories, groups, members, goals, tasks, doneOneOff, slots, reviews].some((q) => q.isLoading)
  const ready = !loading && completions.data && categories.data && tasks.data && doneOneOff.data

  const story = useMemo(() => {
    if (!ready) return null
    const cats = categories.data!
    const recap = buildRecap({ week, uid, completions: completions.data!, titles: titles.data ?? new Map(), categories: cats, groups: groups.data ?? [], members: members.data ?? [] })
    const outlook = buildOutlook({ week, uid, today: todayKey, tasks: tasks.data!, completions: completions.data!, doneOneOff: doneOneOff.data!, slots: slots.data ?? [], categories: cats })
    const chances = findChances(recap, outlook, { uid, tasks: tasks.data!, doneOneOff: doneOneOff.data!, goals: goals.data ?? [], categories: cats, libraryAreas: LIBRARY_AREAS, focus, running: !running })
    return { recap, outlook, chances, moves: goalMoves(goals.data ?? [], week) }
  }, [ready, week, uid, running, todayKey, completions.data, titles.data, categories.data, groups.data, members.data, goals.data, tasks.data, doneOneOff.data, slots.data, focus])

  const close = () => (location.key === 'default' ? navigate('/', { replace: true }) : navigate(-1))

  if (!story) {
    return (
      <div className="recap fixed inset-0 grid place-items-center p-8 text-center" style={{ '--from': '#ff7a3d', '--on': INK } as CSSProperties}>
        {loading ? <span className="h-16 w-16 animate-pulse rounded-full bg-[#17130e]" role="status" aria-label="Lädt" /> : (
          <div>
            <p className="font-display recap-big font-semibold">Gerade keine Verbindung.</p>
            <button className="recap-btn mx-auto mt-6 bg-[#17130e] text-white" onClick={close}>Zurück</button>
          </div>
        )}
      </div>
    )
  }
  return <Film key={week} {...story} week={week} running={running} onClose={close} />
}

interface FilmProps { recap: Recap; outlook: Outlook; chances: Chance[]; moves: GoalMove[]; week: string; running: boolean; onClose: () => void }

function Film({ recap, outlook, chances, moves, week, running, onClose }: FilmProps) {
  const scenes = buildScenes({ recap, outlook, chances, moves, week, running, onClose })
  const [{ index, from, dir }, setPos] = useState({ index: 0, from: scenes[0].bg, dir: 1 })
  const [held, setHeld] = useState(false)
  const [stopped, setStopped] = useState(false)
  const stageRef = useRef<HTMLDivElement>(null)
  const [stage, setStage] = useState<Stage | null>(null)
  const scene = scenes[Math.min(index, scenes.length - 1)]
  const calm = prefersReducedMotion()

  // Größe der Bühne samt sicherer Ränder: danach richten sich alle Punkte
  useLayoutEffect(() => {
    const el = stageRef.current!
    const measure = () => {
      const s = getComputedStyle(el)
      setStage({ w: el.clientWidth, h: el.clientHeight, top: parseFloat(s.paddingTop), bottom: parseFloat(s.paddingBottom) })
    }
    measure()
    const watch = new ResizeObserver(measure)
    watch.observe(el)
    return () => watch.disconnect()
  }, [])

  // Zum Auftakt fallen die Punkte ins Bild
  const [entered, setEntered] = useState(false)
  const measured = stage != null
  useEffect(() => {
    if (!measured) return
    let raf = requestAnimationFrame(() => { raf = requestAnimationFrame(() => setEntered(true)) })
    return () => cancelAnimationFrame(raf)
  }, [measured])

  const go = (step: 1 | -1) => setPos((p) => {
    const next = Math.min(scenes.length - 1, Math.max(0, p.index + step))
    return next === p.index ? p : { index: next, from: scenes[p.index].bg, dir: step }
  })

  // Die iPhone-Statusleiste nimmt die Farbe der Szene an
  useEffect(() => {
    const metas = [...document.querySelectorAll<HTMLMetaElement>('meta[name=theme-color]')]
    const before = metas.map((m) => m.content)
    return () => { metas.forEach((m, i) => { m.content = before[i] }) }
  }, [])
  useEffect(() => {
    document.querySelectorAll<HTMLMetaElement>('meta[name=theme-color]').forEach((m) => { m.content = scene.bg })
  }, [scene.bg])

  const keys = useRef({ go, onClose })
  useEffect(() => { keys.current = { go, onClose } })
  useEffect(() => {
    const onKey = (e: KeyboardEvent) => {
      if (e.key === 'ArrowRight') keys.current.go(1)
      else if (e.key === 'ArrowLeft') keys.current.go(-1)
      else if (e.key === 'Escape') keys.current.onClose()
    }
    const onHide = () => { if (document.hidden) setStopped(true) }
    window.addEventListener('keydown', onKey)
    document.addEventListener('visibilitychange', onHide)
    return () => { window.removeEventListener('keydown', onKey); document.removeEventListener('visibilitychange', onHide) }
  }, [])

  // Tippen blättert (linkes Drittel zurück), Wischen auch, Halten hält an
  const press = useRef<{ x: number; at: number } | null>(null)
  const onDown = (e: PointerEvent) => {
    if ((e.target as Element).closest('a,button')) return
    press.current = { x: e.clientX, at: e.timeStamp }
    setHeld(true)
  }
  const onUp = (e: PointerEvent) => {
    const p = press.current
    if (!p) return
    press.current = null
    setHeld(false)
    const dx = e.clientX - p.x
    if (Math.abs(dx) > 40) return go(dx < 0 ? 1 : -1)
    if (e.timeStamp - p.at < 300) go(e.clientX < window.innerWidth / 3 ? -1 : 1)
  }
  const onCancel = () => { press.current = null; setHeld(false) }

  const auto = !calm && scene.secs != null
  const paused = held || stopped
  const spots = stage ? (entered ? scene.place : gone)(recap.dots, stage) : []
  const vars = { '--from': from, '--on': scene.on ?? INK, '--dir': `${dir * 100}%` } as CSSProperties

  return (
    <div className="recap fixed inset-0 z-50 overflow-hidden" style={vars} data-paused={paused || undefined}
      onPointerDown={onDown} onPointerUp={onUp} onPointerCancel={onCancel} role="region" aria-roledescription="Rückblick" aria-label="Deine Woche">
      <div key={scene.key} className="recap-sheet" style={{ background: scene.bg }} />

      <div ref={stageRef} className="relative mx-auto h-full max-w-[480px] pb-[env(safe-area-inset-bottom)] pt-[env(safe-area-inset-top)]">
        <div aria-hidden>
          {stage && recap.dots.map((d, i) => {
            const p = spots[i]
            return (
              <span key={d.id} className="recap-dot" style={{
                background: !d.mine ? CREAM : scene.dots === null ? d.color : scene.dots ?? INK,
                transform: `translate(${p.x.toFixed(1)}px, ${p.y.toFixed(1)}px) scale(${(p.s / 72).toFixed(3)})`,
                transitionDelay: `${Math.min(i * 9, 420)}ms`,
              }} />
            )
          })}
        </div>

        {stage && <div key={scene.key} className="absolute inset-0" aria-live="polite">{scene.view(stage)}</div>}

        <div className="absolute inset-x-0 top-[env(safe-area-inset-top)] px-4 pt-2.5">
          <div className="flex gap-1" role="progressbar" aria-valuemin={1} aria-valuemax={scenes.length} aria-valuenow={index + 1} aria-label="Szene">
            {scenes.map((s, i) => (
              <span key={s.key} className="h-[3px] flex-1 overflow-hidden rounded-full" style={{ background: 'color-mix(in srgb, var(--on) 24%, transparent)' }}>
                {i <= index && (
                  <span className={`block h-full rounded-full ${i === index && auto ? 'recap-fill' : ''}`}
                    style={{ background: 'var(--on)', ...(i === index && auto && { animationDuration: `${scene.secs}s` }) }}
                    onAnimationEnd={i === index && auto ? () => go(1) : undefined} />
                )}
              </span>
            ))}
          </div>
          <div className="-mr-2.5 flex justify-end">
            {auto && (
              <button className="grid h-11 w-11 place-items-center" aria-label={stopped ? 'Weiter abspielen' : 'Anhalten'} onClick={() => setStopped(!stopped)}>
                {stopped ? <Play size={20} fill="currentColor" /> : <Pause size={20} fill="currentColor" />}
              </button>
            )}
            <button className="grid h-11 w-11 place-items-center" aria-label="Schließen" onClick={onClose}><X size={24} strokeWidth={2.4} /></button>
          </div>
        </div>
        {/* Für Tastatur und Vorlesen, sichtbar erst mit Fokus */}
        {index > 0 && <button className="sr-only focus:not-sr-only focus:absolute focus:bottom-4 focus:left-4" onClick={() => go(-1)}>Zurück</button>}
        {index < scenes.length - 1 && <button className="sr-only focus:not-sr-only focus:absolute focus:bottom-4 focus:right-4" onClick={() => go(1)}>Weiter</button>}
      </div>
    </div>
  )
}

// ---------- Lagen der Punkte ----------

const PAD = 24
/** Untere Fläche der Bühne ab einem Anteil der Höhe */
const lower = (s: Stage, from: number, margin = PAD): Box => {
  const y = s.h * from
  return { x: PAD, y, w: s.w - PAD * 2, h: s.h - s.bottom - margin - y }
}
/** Meine Punkte nach Plan, die der anderen bleiben unsichtbar */
function mineOnly(dots: Dot[], s: Stage, place: (mine: Dot[]) => Spot[]): Spot[] {
  const spots = place(dots.filter((d) => d.mine))
  let i = 0
  return dots.map((d) => (d.mine ? spots[i++] : { x: s.w / 2, y: s.h * 0.75, s: 0 }))
}
/** Ruhige Szenen: Der Haufen sinkt bis auf einen Rand nach unten weg */
const parked = (dots: Dot[], s: Stage) => mineOnly(dots, s, (m) => heap(m.length, { x: -20, y: s.h * 0.7, w: s.w + 40, h: s.h * 0.3 }, 60).map((p, _, all) => ({ ...p, y: p.y + s.h * 1.02 - p.s - Math.min(...all.map((q) => q.y)) + p.s * 0.2 })))
/** Die Woche ist erzählt: Die Punkte steigen nach oben weg */
const gone = (dots: Dot[], s: Stage): Spot[] => dots.map((_, i) => ({ x: ((i * 67) % 100) / 100 * s.w, y: -90, s: 28 }))

/** iPhone SE und kleiner */
const small = (s: Stage) => s.h < 640

const zone = {
  heap: (s: Stage) => lower(s, small(s) ? 0.64 : 0.54, 0),
  days: (s: Stage) => lower(s, 0.46, 56),
  /** Wenige Bereiche rücken zusammen, statt sich über den Bildschirm zu verlieren */
  areas: (s: Stage, n: number): Box => {
    const b = lower(s, 0.31)
    const h = Math.min(b.h, Math.ceil(n / 2) * 200)
    return { ...b, y: b.y + (b.h - h) / 2, h }
  },
  kind: (s: Stage) => lower(s, 0.5, 40),
}

// ---------- Szenen ----------

const step = (i: number) => ({ '--i': i }) as CSSProperties

function Copy({ children, className = '' }: { children: ReactNode; className?: string }) {
  return <div className={`flex h-full flex-col px-6 pb-[calc(env(safe-area-inset-bottom)+1.5rem)] pt-[calc(env(safe-area-inset-top)+4rem)] ${className}`}>{children}</div>
}
const Big = ({ i = 0, children }: { i?: number; children: ReactNode }) => <h1 className="font-display recap-big recap-in text-balance font-semibold [overflow-wrap:anywhere]" style={step(i)}>{children}</h1>
const Text = ({ i = 1, children }: { i?: number; children: ReactNode }) => <p className="recap-text recap-in mt-3 text-pretty max-w-[22rem] font-medium" style={step(i)}>{children}</p>

const things = (n: number) => (n === 1 ? 'Sache' : 'Sachen')

function buildScenes({ recap: r, outlook, chances, moves, week, running, onClose }: FilmProps): Scene[] {
  const out: Scene[] = []
  const monday = fromDateKey(week)
  const dates = weekLabel(monday)
  // Unter der Woche ist sie noch nicht vorbei
  const sofar = running && isoWeekday(new Date()) < 7
  const next = running ? 'Nächste Woche' : 'Diese Woche'

  if (r.count === 0) {
    out.push({
      key: 'still', bg: '#a9d6ff', secs: 6, place: gone,
      view: () => <Copy className="justify-center"><Big>Eine stille Woche.</Big><Text>Vom {dates} ist nichts eingetragen. Auch das gehört dazu.</Text></Copy>,
    })
  } else {
    out.push({
      key: 'start', bg: '#ff7a3d', secs: 4.5,
      place: (d, s) => mineOnly(d, s, (m) => blob(m.length, lower(s, 0.46), 90)),
      view: () => <Copy><Big>{sofar ? 'Deine Woche bis hier.' : 'Das war deine Woche.'}</Big><Text>{dates}</Text></Copy>,
    }, {
      key: 'zahl', bg: '#2f4bff', on: CREAM, dots: CREAM, secs: 5.5,
      place: (d, s) => mineOnly(d, s, (m) => heap(m.length, zone.heap(s))),
      view: () => (
        <Copy>
          <p className="font-display recap-huge recap-in -ml-1 font-semibold tabular-nums">{r.count}</p>
          <p className="font-display recap-big recap-in mt-4 font-semibold" style={step(1)}>{things(r.count)} erledigt.</p>
          {r.more && <Text i={3}>{r.more} mehr als in der Woche davor.</Text>}
        </Copy>
      ),
    })
    if (r.count >= 2) out.push(daysScene(r))
    if (r.top.length && r.top[0].count >= 3) out.push(anthemScene(r))
    if (r.big.length) out.push(bigScene(r))
    if (r.areas.length >= 2) out.push(areasScene(r))
    if (r.together) out.push(togetherScene(r.together))
  }
  if (moves.length) out.push(goalsScene(moves))
  if (r.kind) {
    const { id, name, line } = r.kind
    out.push({
      key: 'bild', bg: '#ff5a4f', secs: 6.5,
      place: (d, s) => mineOnly(d, s, (m) => kindShape(id, m.length, zone.kind(s))),
      view: () => <Copy><p className="recap-text recap-in font-medium">Wäre deine Woche ein Bild, dann</p><div className="mt-1.5"><Big i={3}>{name}.</Big></div><Text i={6}>{line}</Text></Copy>,
    })
  }
  out.push({ key: 'gefuehl', bg: '#a9d6ff', place: parked, view: () => <Feeling week={week} /> })
  out.push(outlookScene(outlook, next))
  if (chances.length) {
    out.push({
      key: 'platz', bg: CREAM, place: gone,
      view: () => (
        <Copy>
          <Big>Wo noch Platz ist.</Big><Text>Kein Muss. Nur falls du magst.</Text>
          <div className="mt-6 space-y-2.5">
            {chances.map((c, i) => (
              <Link key={c.key} to={c.to} replace className="recap-in flex items-center gap-3.5 rounded-[22px] bg-white p-4 transition-[scale] active:scale-[.98]" style={step(i + 2)}>
                <span className="h-9 w-9 shrink-0 rounded-full border-[3px] border-dashed" style={{ borderColor: c.color }} />
                <span className="min-w-0 flex-1">
                  <span className="line-clamp-2 text-[17px] font-semibold leading-tight [overflow-wrap:anywhere]">{c.title}</span>
                  <span className="mt-0.5 line-clamp-3 text-[14px] leading-snug opacity-70 [overflow-wrap:anywhere]">{c.text}</span>
                </span>
                <ChevronRight size={20} className="shrink-0 opacity-50" />
              </Link>
            ))}
          </div>
        </Copy>
      ),
    })
  }
  out.push({
    key: 'ende', bg: '#ff7a3d',
    place: (d, s) => mineOnly(d, s, (m) => shapeOf(r, m.length, { x: PAD, y: s.top + 150, w: s.w - PAD * 2, h: Math.max(80, s.h - s.top - s.bottom - 440) })),
    view: () => <End recap={r} dates={dates} next={next} onClose={onClose} />,
  })
  return out
}

const shapeOf = (r: Recap, n: number, box: Box) => (r.kind ? kindShape(r.kind.id, n, box) : blob(n, box))

function daysScene(r: Recap): Scene {
  const title = r.activeDays === 7 ? 'Jeden Tag etwas geschafft.' : r.bestDay ? `${WEEKDAY_LONG[r.bestDay.index]} war dein Tag.` : `An ${r.activeDays} ${r.activeDays === 1 ? 'Tag' : 'Tagen'} aktiv.`
  const text = r.activeDays === 7 ? 'Sieben von sieben. Eine goldene Woche.' : r.bestDay ? `${r.bestDay.count} ${things(r.bestDay.count)} auf einmal.` : 'Schön verteilt.'
  return {
    key: 'tage', bg: '#ffc830', secs: 5.5,
    place: (d, s) => mineOnly(d, s, (m) => columns(m.map((x) => x.day), zone.days(s))),
    view: (s) => {
      const b = zone.days(s)
      return (
        <>
          <Copy><Big>{title}</Big><Text>{text}</Text></Copy>
          <div className="absolute grid grid-cols-7 text-center text-[15px] font-semibold" style={{ left: b.x, width: b.w, top: b.y + b.h + 10 }}>
            {r.perDay.map((n, i) => (
              <span key={i} aria-label={`${WEEKDAY_LONG[i]}: ${n}`} className="mx-auto rounded-full px-2 py-1"
                style={i === r.bestDay?.index ? { background: INK, color: '#ffc830' } : { opacity: n ? 1 : 0.45 }}>{dayShort(i)}</span>
            ))}
          </div>
        </>
      )
    },
  }
}

/** Spotify hat Top-Songs, Done hat das, was immer wieder dran war */
function anthemScene(r: Recap): Scene {
  const [first, ...rest] = r.top
  return {
    key: 'ohrwurm', bg: '#ff9ec7', secs: rest.length > 1 ? 7.5 : 5.5,
    place: (dots, s) => {
      // Nur der Ohrwurm bleibt: eine Reihe Punkte wie Noten auf einer Zeile
      const n = first.count
      const size = Math.min(56, (s.w - PAD * 2) / n)
      let i = 0
      return dots.map((d) => (d.mine && d.task === first.id
        ? { x: PAD + (i + 0.5) * size, y: s.h - s.bottom - 64 - Math.abs(Math.sin(i++ * 1.1)) * 26, s: size * 0.88 }
        : { x: s.w / 2, y: s.h + 80, s: 30 }))
    },
    view: () => (
      <Copy>
        <p className="recap-text recap-in font-medium">Dein Ohrwurm der Woche</p>
        <div className="mt-1.5 line-clamp-4"><Big i={1}>{first.title}</Big></div>
        <Text i={2}>{first.count} Mal. Den kannst du auswendig.</Text>
        {rest.length > 0 && (
          <ol className="mt-6 space-y-2">
            {rest.map((t, i) => (
              <li key={t.id} className="recap-in flex items-baseline gap-3 text-[17px]" style={step(i + 4)}>
                <span className="font-display w-6 shrink-0 text-[22px] font-semibold tabular-nums">{i + 2}</span>
                <span className="min-w-0 flex-1 truncate font-medium">{t.title}</span>
                <span className="shrink-0 tabular-nums">{t.count}×</span>
              </li>
            ))}
          </ol>
        )}
      </Copy>
    ),
  }
}

function bigScene(r: Recap): Scene {
  const shown = r.big.slice(0, 3)
  const more = r.big.length - shown.length
  return {
    key: 'brocken', bg: '#0f5c45', on: CREAM, dots: '#d4f25a', secs: 6,
    place: (dots, s) => {
      const hard = dots.filter((d) => d.mine && d.hard)
      const spots = heap(hard.length, lower(s, 0.62, 0), 150)
      let i = 0
      return dots.map((d) => (d.mine && d.hard ? spots[i++] : { x: s.w / 2, y: s.h + 80, s: 30 }))
    },
    view: () => (
      <Copy>
        <p className="recap-text recap-in font-medium">{r.big.length === 1 ? 'Der große Brocken' : 'Die großen Brocken'}</p>
        {shown.length === 1 ? <div className="mt-1.5 line-clamp-4"><Big i={1}>{shown[0].title}</Big></div> : (
          <ul className="mt-3 space-y-3">
            {shown.map((t, i) => <li key={t.id} className="font-display recap-in line-clamp-2 text-[clamp(25px,8vw,36px)] font-semibold leading-[1.2] tracking-[-0.02em] [overflow-wrap:anywhere]" style={step(i + 1)}>{t.title}</li>)}
          </ul>
        )}
        <Text i={shown.length + 1}>{more > 0 ? `Und ${more} weitere. Alles geschafft.` : 'Geschafft.'}</Text>
      </Copy>
    ),
  }
}

function areasScene(r: Recap): Scene {
  const shown = r.areas.slice(0, 6)
  const rest = r.areas.length - shown.length
  const order = shown.map((a) => a.id)
  return {
    key: 'bereiche', bg: CREAM, dots: null, secs: 6.5,
    place: (dots, s) => {
      return areaClusters(dots.map((d) => (d.mine ? d : { ...d, area: null })), order, zone.areas(s, order.length))
    },
    view: (s) => {
      const grid = cells(shown.length, zone.areas(s, shown.length))
      const tie = shown[0].count === shown[1].count
      return (
        <>
          <Copy><Big>{tie ? `In ${r.areas.length} Bereichen unterwegs.` : `Am meisten los: ${shown[0].name}.`}</Big>{rest > 0 && <Text>Dazu {rest} {rest === 1 ? 'weiterer Bereich' : 'weitere Bereiche'}.</Text>}</Copy>
          {shown.map((a, i) => (
            <p key={a.id} className="recap-in absolute flex items-center justify-center gap-1.5 px-1 text-[15px] font-semibold" style={{ ...step(i + 2), left: grid[i].x, width: grid[i].w, top: grid[i].y + grid[i].h - AREA_LABEL, height: AREA_LABEL }}>
              <span className="truncate">{a.name}</span><span className="tabular-nums opacity-60">{a.count}</span>
            </p>
          ))}
        </>
      )
    },
  }
}

function togetherScene(t: NonNullable<Recap['together']>): Scene {
  return {
    key: 'zusammen', bg: '#b9a5ff', secs: 5.5,
    place: (dots, s) => {
      const spots = blob(dots.filter((d) => d.group === t.id).length, lower(s, 0.48), 84)
      let i = 0
      return dots.map((d) => (d.group === t.id ? spots[i++] : { x: s.w / 2, y: s.h + 80, s: 30 }))
    },
    view: () => <Copy><Big>{t.count} {things(t.count)} zusammen.</Big><Text>Du und {joinNames(t.who)} in „{t.name}“.</Text></Copy>,
  }
}

function goalsScene(moves: GoalMove[]): Scene {
  return {
    key: 'ziele', bg: '#8fe0b5', secs: 6, place: parked,
    view: () => (
      <Copy>
        <Big>Näher am Ziel.</Big>
        <div className="mt-8 space-y-6">
          {moves.slice(0, 3).map(({ goal, text, progress }, i) => (
            <div key={goal.id} className="recap-in" style={step(i + 1)}>
              <div className="flex items-baseline justify-between gap-3 text-[18px] font-semibold"><span className="min-w-0 truncate">{goal.title}</span><span className="shrink-0 tabular-nums">{text}</span></div>
              <div className="mt-2 h-4 overflow-hidden rounded-full bg-[#17130e]/15"><div className="animate-grow-x h-full rounded-full bg-[#17130e]" style={{ width: `${Math.max(4, progress * 100)}%`, animationDelay: `${0.5 + i * 0.15}s` }} /></div>
            </div>
          ))}
        </div>
      </Copy>
    ),
  }
}

function outlookScene(o: Outlook, next: string): Scene {
  return {
    key: 'ausblick', bg: '#d4f25a', secs: o.count ? 9 : 6, place: gone,
    view: (s) => {
      const b = lower(s, small(s) ? 0.72 : 0.66, 52)
      const days = o.colors.flatMap((c, d) => c.map(() => d))
      const rings = columns(days, b, 40)
      return (
        <>
          <Copy>
            <Big>{o.count ? `${next} wartet schon.` : `${next} ist noch ganz leer.`}</Big>
            {o.count === 0 && <Text>Alles offen. Du entscheidest, was reinkommt.</Text>}
            {o.highlights.length > 0 && (
              <ul className="mt-5 space-y-2.5">
                {o.highlights.slice(0, small(s) ? 3 : 4).map((h, i) => (
                  <li key={h.id} className="recap-in flex items-baseline gap-3 text-[17px]" style={step(i + 1)}>
                    <span className="font-display w-8 shrink-0 text-[20px] font-semibold">{dayShort(h.day)}</span>
                    <span className="min-w-0 flex-1 truncate font-medium">{h.title}</span>
                    {h.time && <span className="shrink-0 tabular-nums">{h.time}</span>}
                  </li>
                ))}
              </ul>
            )}
            {!small(s) && (o.more > 0 || o.daily > 0) && (
              <p className="recap-in mt-4 text-[15px] font-medium opacity-75" style={step(6)}>
                {[o.more > 0 && `${o.more} weitere`, o.daily > 0 && `${o.daily} ${things(o.daily)} für jeden Tag`].filter(Boolean).join(' und ').replace(/^/, o.highlights.length ? 'Dazu ' : '')}
              </p>
            )}
          </Copy>
          {o.count > 0 && (
            <>
              {/* Offene Kreise: Sie warten darauf, nächste Woche Punkte zu werden */}
              <div aria-hidden>{rings.map((p, i) => <span key={i} className="recap-ring absolute rounded-full border-[#17130e]" style={{ ...step(i), left: p.x - p.s / 2, top: p.y - p.s / 2, width: p.s, height: p.s, borderWidth: Math.max(1.5, p.s * 0.09) }} />)}</div>
              <div className="absolute grid grid-cols-7 text-center text-[15px] font-semibold" style={{ left: b.x, width: b.w, top: b.y + b.h + 8 }}>
                {o.perDay.map((n, i) => <span key={i} aria-label={`${WEEKDAY_LONG[i]}: ${n}`} style={{ opacity: n ? 1 : 0.45 }}>{dayShort(i)}</span>)}
              </div>
            </>
          )}
        </>
      )
    },
  }
}

function Feeling({ week }: { week: string }) {
  const reviews = useWeekReviews()
  const save = useSaveWeekReview()
  const toast = useToast()
  const saved = reviews.data?.find((r) => r.week === week)
  const [picked, setPicked] = useState<number | null>(null)
  const value = picked ?? saved?.score ?? null

  function pick(score: number) {
    setPicked(score)
    haptic('success')
    // Die Notiz aus der Übersicht bleibt erhalten
    save.mutate({ week, score, note: saved?.note ?? undefined }, { onError: (e) => { setPicked(null); toast(friendlyError(e), 'error') } })
  }

  return (
    <Copy>
      <Big>Und wie war sie für dich?</Big>
      <Text>Nur für dich, niemand sonst sieht das.</Text>
      <div className="recap-in mt-10 flex justify-between gap-1.5" style={step(2)} role="radiogroup" aria-label="Wie war deine Woche?">
        {FEELING_FACES.map((f, i) => {
          const on = value === i + 1
          return (
            <button key={f} role="radio" aria-checked={on} aria-label={FEELING_WORDS[i]} disabled={save.isPending} onClick={() => pick(i + 1)}
              className={`grid aspect-square flex-1 place-items-center rounded-full text-[clamp(28px,9vw,40px)] transition-[scale,opacity] active:scale-90 ${on ? 'scale-110 bg-white' : value ? 'opacity-50' : ''}`}>{f}</button>
          )
        })}
      </div>
      <p className="mt-5 h-7 text-center text-[18px] font-semibold" aria-live="polite">{value ? FEELING_WORDS[value - 1] : ''}</p>
    </Copy>
  )
}

function End({ recap: r, dates, next, onClose }: { recap: Recap; dates: string; next: string; onClose: () => void }) {
  const toast = useToast()
  const [card, setCard] = useState<File | null>(null)

  // Schon beim Öffnen malen: Das iPhone erlaubt Teilen nur unmittelbar nach dem Tippen
  const latest = useRef({ r, dates })
  useEffect(() => {
    const { r: data, dates: label } = latest.current
    if (!data.count) return
    let live = true
    void drawCard({ dates: label, count: data.count, days: data.activeDays, kind: data.kind?.name ?? null, spots: shapeOf(data, data.count, { x: 0, y: 0, w: 900, h: 760 }) })
      .then((f) => { if (live) setCard(f) })
    const t = setTimeout(() => confetti({ count: 90, y: 0.4, colors: [INK, CREAM, '#ffc830', '#2f4bff', '#ff9ec7'] }), 500)
    return () => { live = false; clearTimeout(t) }
  }, [])

  async function share() {
    if (card && await shareCard(card) === 'saved') toast('Bild gespeichert.')
  }

  return (
    <Copy className="justify-between">
      <div><Big>{r.count ? 'Schön war’s.' : 'Bis nächste Woche.'}</Big></div>
      <div>
        {r.count > 0 && (
          <div className="recap-in mb-6" style={step(1)}>
            <p className="font-display text-[clamp(22px,7vw,28px)] font-semibold leading-tight">
              {r.count} {things(r.count)} an {r.activeDays} {r.activeDays === 1 ? 'Tag' : 'Tagen'}{r.kind ? `, ${r.kind.name}` : ''}.
            </p>
            <p className="mt-1 text-[15px] font-medium opacity-75">{dates}</p>
          </div>
        )}
        <div className="recap-in space-y-2.5" style={step(2)}>
          <Link to="/planen" replace className="recap-btn bg-[#17130e] text-white">{next} planen</Link>
          {r.count > 0
            ? <button className="recap-btn w-full bg-[#17130e]/12" disabled={!card} onClick={share}><Share size={19} />Teilen, nur mit Zahlen</button>
            : <button className="recap-btn w-full bg-[#17130e]/12" onClick={onClose}>Fertig</button>}
        </div>
      </div>
    </Copy>
  )
}
