import { useEffect, useMemo, useRef, useState, type TouchEvent } from 'react'
import { useNavigate, useParams } from 'react-router-dom'
import { Check, ChevronLeft, Flame, Pause, Play, RotateCcw, SkipForward, X } from 'lucide-react'
import { useAdoptTemplate, useCategories, useCompleteRoutine, useRoutines, useRoutineTemplates, useTasks, useTotalXP } from '../lib/queries'
import { useCelebrateAfter } from '../lib/useTaskToggle'
import { areaColor, estimateMinutes, formatClock, formatMinutes, iconFor, routineXP } from '../lib/library'
import { todayKey } from '../lib/progress'
import { confetti, haptic } from '../lib/feedback'
import { friendlyError } from '../lib/errors'
import { useToast } from '../components/Toast'

interface PlayStep { title: string; instruction: string | null; duration_sec: number | null; estimate_sec?: number | null }
interface PlayRoutine {
  title: string
  description: string | null
  icon: string
  color: string
  steps: PlayStep[]
  /** Eigene Routine: id zum Abschließen. Sonst Probelauf einer Vorlage. */
  routineId: string | null
  templateId: string | null
  suggestedCategory: string | null
}

type Phase = 'intro' | 'step' | 'finish'
type Mark = 'done' | 'skipped' | undefined

/** Lädt eine eigene Routine (/spielen/:id) oder eine Vorlage zum Ausprobieren (/probieren/:slug) */
function usePlayRoutine(): { data: PlayRoutine | null; loading: boolean } {
  const { routineId, slug } = useParams()
  const routines = useRoutines()
  const templates = useRoutineTemplates()
  const tasks = useTasks()
  const categories = useCategories()

  return useMemo(() => {
    if (routineId) {
      const r = routines.data?.find((x) => x.id === routineId)
      const task = tasks.data?.find((t) => t.routine_id === routineId)
      const cat = categories.data?.find((c) => c.id === task?.category_id)
      if (!r) return { data: null, loading: routines.isLoading || tasks.isLoading }
      return {
        loading: false,
        data: {
          title: r.title, description: r.description, icon: r.icon, color: areaColor(cat?.name),
          steps: r.routine_steps, routineId: r.id, templateId: r.template_id, suggestedCategory: cat?.name ?? null,
        },
      }
    }
    const t = templates.data?.find((x) => x.slug === slug && x.kind === 'routine')
    if (!t) return { data: null, loading: templates.isLoading }
    return {
      loading: false,
      data: {
        title: t.title, description: t.description, icon: t.icon, color: areaColor(t.suggested_category),
        steps: t.routine_template_items, routineId: null, templateId: t.id, suggestedCategory: t.suggested_category,
      },
    }
  }, [routineId, slug, routines.data, routines.isLoading, templates.data, templates.isLoading, tasks.data, tasks.isLoading, categories.data])
}

export default function PlayerPage() {
  const navigate = useNavigate()
  const { data: routine, loading } = usePlayRoutine()
  const exit = () => navigate(routine?.routineId ? '/' : '/entdecken')

  if (loading) return <div className="grid min-h-dvh place-items-center"><div className="h-10 w-10 animate-spin rounded-full border-[3px] border-accent border-t-transparent" /></div>
  if (!routine) {
    return (
      <div className="grid min-h-dvh place-items-center p-8 text-center">
        <div>
          <p className="font-display text-[26px] font-semibold">Routine nicht gefunden</p>
          <button className="btn-primary mt-5" onClick={() => navigate('/')}>Zurück</button>
        </div>
      </div>
    )
  }
  return <Player routine={routine} onExit={exit} />
}

function Player({ routine, onExit }: { routine: PlayRoutine; onExit: () => void }) {
  const [phase, setPhase] = useState<Phase>('intro')
  const [index, setIndex] = useState(0)
  const [marks, setMarks] = useState<Mark[]>(() => routine.steps.map(() => undefined))
  const [combo, setCombo] = useState(0)
  const [bestCombo, setBestCombo] = useState(0)
  const startedAt = useRef(0)
  const [elapsed, setElapsed] = useState(0)
  const total = routine.steps.length
  const step = routine.steps[index]
  const Icon = iconFor(routine.icon)
  const color = routine.color

  useWakeLock(phase === 'step')

  function start() {
    startedAt.current = Date.now()
    setPhase('step')
    haptic('tap')
  }

  function advance(mark: Mark) {
    const next = [...marks]
    next[index] = mark
    setMarks(next)
    if (mark === 'done') {
      const c = combo + 1
      setCombo(c)
      setBestCombo((b) => Math.max(b, c))
      haptic('success')
    } else {
      setCombo(0)
      haptic('tap')
    }
    if (index + 1 < total) setIndex(index + 1)
    else {
      setElapsed(Math.round((Date.now() - startedAt.current) / 1000))
      setPhase('finish')
    }
  }

  function back() {
    if (index === 0) return
    setIndex(index - 1)
    haptic('tap')
  }

  // Wischen: nach links = erledigt, nach rechts = zurück
  const touch = useRef<{ x: number; y: number } | null>(null)
  const onTouchStart = (e: TouchEvent) => { touch.current = { x: e.touches[0].clientX, y: e.touches[0].clientY } }
  const onTouchEnd = (e: TouchEvent) => {
    if (!touch.current) return
    const dx = e.changedTouches[0].clientX - touch.current.x
    const dy = e.changedTouches[0].clientY - touch.current.y
    touch.current = null
    if (Math.abs(dx) < 70 || Math.abs(dy) > Math.abs(dx)) return
    if (dx < 0) advance('done')
    else back()
  }

  const doneCount = marks.filter((m) => m === 'done').length

  function requestExit() {
    if (phase === 'step' && doneCount > 0 && !window.confirm('Routine abbrechen? Dein Fortschritt in diesem Durchlauf geht verloren.')) return
    onExit()
  }

  return (
    <div className="relative flex min-h-dvh flex-col overflow-hidden bg-bg">
      {/* Weicher Farbschein in der Farbe des Lebensbereichs */}
      <div aria-hidden className="pointer-events-none absolute inset-x-0 top-0 h-[55dvh]" style={{ background: `radial-gradient(120% 80% at 50% 0%, ${color}2e, transparent 70%)` }} />

      <div className="relative mx-auto flex w-full max-w-lg flex-1 flex-col px-5 pb-[calc(env(safe-area-inset-bottom)+1.25rem)] pt-[calc(env(safe-area-inset-top)+0.75rem)]">
        <header className="flex items-center gap-3">
          <button onClick={requestExit} className="btn-icon h-11 w-11 bg-[var(--paper)] shadow-[0_1px_2px_rgb(0_0_0/0.06)]" aria-label="Routine schließen"><X size={18} strokeWidth={2.4} /></button>
          <div className="min-w-0 flex-1 text-center">
            <p className="truncate text-[15px] font-semibold">{routine.title}</p>
            {phase === 'step' && <p className="text-[12px] font-medium text-muted">Schritt {index + 1} von {total}</p>}
            {!routine.routineId && phase !== 'finish' && <p className="text-[12px] font-medium text-muted">Probelauf</p>}
          </div>
          <div className="w-11">
            {phase === 'step' && combo >= 2 && (
              <span key={combo} className="animate-pop inline-flex h-8 items-center gap-0.5 rounded-full px-2 text-[13px] font-bold text-white" style={{ background: 'var(--xp)' }} aria-label={`${combo} am Stück`}>
                <Flame size={13} strokeWidth={2.6} />{combo}
              </span>
            )}
          </div>
        </header>

        {phase !== 'intro' && (
          <div className="mt-4 flex gap-1" aria-hidden>
            {routine.steps.map((_, i) => (
              <span key={i} className="h-[5px] flex-1 overflow-hidden rounded-full bg-fill-strong">
                <span
                  className="block h-full rounded-full transition-[width] duration-500"
                  style={{ width: i < index || phase === 'finish' || marks[i] ? '100%' : i === index ? '35%' : '0%', background: marks[i] === 'skipped' ? 'var(--fill-strong)' : color, opacity: i === index && phase === 'step' ? 0.55 : 1 }}
                />
              </span>
            ))}
          </div>
        )}

        {total === 0 && (
          <div className="flex flex-1 flex-col items-center justify-center text-center">
            <p className="font-display text-[26px] font-semibold">Diese Routine hat noch keine Schritte</p>
            <p className="mt-2 max-w-72 text-[16px] text-muted">Füge erst Schritte hinzu, dann kannst du sie spielen.</p>
            <button onClick={onExit} className="btn-primary mt-6">Zurück</button>
          </div>
        )}

        {total > 0 && phase === 'intro' && (
          <Intro routine={routine} icon={Icon} onStart={start} />
        )}

        {phase === 'step' && step && (
          <div className="flex flex-1 flex-col" onTouchStart={onTouchStart} onTouchEnd={onTouchEnd}>
            <StepView key={index} step={step} index={index} color={color} icon={Icon} />
            <div className="mt-auto space-y-3 pt-6">
              <button onClick={() => advance('done')} className="btn w-full py-4 text-[18px] text-white shadow-[0_10px_24px_-8px_var(--btn-shadow)]" style={{ background: color, ['--btn-shadow' as string]: color }}>
                <Check size={21} strokeWidth={2.8} />{index + 1 < total ? 'Erledigt' : 'Letzter Schritt erledigt'}
              </button>
              <div className="flex items-center justify-between">
                <button onClick={back} disabled={index === 0} className="btn h-11 bg-fill px-4 text-fg disabled:opacity-0"><ChevronLeft size={17} />Zurück</button>
                <span className="text-[12px] text-muted">oder wischen</span>
                <button onClick={() => advance('skipped')} className="btn h-11 bg-fill px-4 text-fg">Überspringen<SkipForward size={15} /></button>
              </div>
            </div>
          </div>
        )}

        {phase === 'finish' && (
          <Finish routine={routine} doneCount={doneCount} bestCombo={bestCombo} elapsed={elapsed} color={color} onExit={onExit}
            onRestart={() => { setMarks(routine.steps.map(() => undefined)); setIndex(0); setCombo(0); setBestCombo(0); setPhase('intro') }} />
        )}
      </div>
    </div>
  )
}

function Intro({ routine, icon: Icon, onStart }: { routine: PlayRoutine; icon: ReturnType<typeof iconFor>; onStart: () => void }) {
  const minutes = estimateMinutes(routine.steps)
  const maxXP = routineXP(routine.steps.length, routine.steps.length)
  return (
    <div className="flex flex-1 flex-col">
      <div className="mt-8 text-center">
        <span className="animate-hero mx-auto grid h-20 w-20 place-items-center rounded-[26px] text-white shadow-[0_14px_30px_-10px_var(--c)]" style={{ background: routine.color, ['--c' as string]: routine.color }}>
          <Icon size={38} strokeWidth={2} />
        </span>
        <h1 className="font-display animate-rise mt-5 text-[38px] font-semibold leading-[1.05] tracking-[-0.02em]">{routine.title}</h1>
        {routine.description && <p className="animate-rise mx-auto mt-2 max-w-80 text-[16px] leading-snug text-muted" style={{ animationDelay: '.06s' }}>{routine.description}</p>}
        <p className="animate-rise mt-3 text-[14px] font-medium text-muted" style={{ animationDelay: '.1s' }}>
          {routine.steps.length} Schritte · ca. {formatMinutes(minutes)} · bis zu <span className="font-semibold text-xp">{maxXP} XP</span>
        </p>
      </div>
      <ol className="animate-rise mt-7 space-y-1 rounded-[22px] bg-[var(--paper)] p-2 shadow-[0_1px_2px_rgb(0_0_0/0.05),0_8px_24px_-12px_rgb(0_0_0/0.12)]" style={{ animationDelay: '.14s' }}>
        {routine.steps.map((s, i) => (
          <li key={i} className="flex items-center gap-3 rounded-[14px] px-3 py-2">
            <span className="font-display grid h-7 w-7 shrink-0 place-items-center rounded-full text-[14px] font-semibold" style={{ background: `${routine.color}1f`, color: routine.color }}>{i + 1}</span>
            <span className="flex-1 text-[15px]">{s.title}</span>
            {s.duration_sec ? <span className="text-[13px] tabular-nums text-muted">{formatClock(s.duration_sec)}</span> : null}
          </li>
        ))}
      </ol>
      <div className="mt-auto pt-6">
        <button onClick={onStart} className="btn w-full py-4 text-[18px] text-white" style={{ background: routine.color }}>
          <Play size={19} fill="currentColor" />Los geht’s
        </button>
      </div>
    </div>
  )
}

function StepView({ step, index, color, icon: Icon }: { step: PlayStep; index: number; color: string; icon: ReturnType<typeof iconFor> }) {
  return (
    <div className="flex flex-1 flex-col items-center justify-center py-6 text-center">
      {step.duration_sec ? (
        <Timer seconds={step.duration_sec} color={color} />
      ) : (
        <div className="animate-hero relative grid h-[168px] w-[168px] place-items-center rounded-full" style={{ background: `${color}14` }}>
          <span className="absolute inset-4 rounded-full border-[1.5px] border-dashed" style={{ borderColor: `${color}55` }} />
          <span className="font-display text-[64px] font-semibold leading-none" style={{ color }}>{index + 1}</span>
          <span className="absolute -bottom-1 right-5 grid h-11 w-11 place-items-center rounded-full bg-[var(--paper)] shadow-[0_4px_12px_rgb(0_0_0/0.1)]" style={{ color }}>
            <Icon size={20} strokeWidth={2.2} />
          </span>
        </div>
      )}
      <h1 className="font-display animate-rise mt-8 text-[34px] font-semibold leading-[1.08] tracking-[-0.02em] [hyphens:auto] [overflow-wrap:anywhere]" lang="de">{step.title}</h1>
      {step.instruction && <p className="animate-rise mx-auto mt-3 max-w-[22rem] text-[17px] leading-relaxed text-fg/75" style={{ animationDelay: '.06s' }}>{step.instruction}</p>}
    </div>
  )
}

/** Timer nur dort, wo er hilft: startet von selbst, lässt sich pausieren, drängt nie weiter */
function Timer({ seconds, color }: { seconds: number; color: string }) {
  const [left, setLeft] = useState(seconds)
  const [running, setRunning] = useState(true)
  const endAt = useRef(Date.now() + seconds * 1000)

  useEffect(() => {
    if (!running) return
    endAt.current = Date.now() + left * 1000
    const id = setInterval(() => {
      const l = Math.max(0, (endAt.current - Date.now()) / 1000)
      setLeft(l)
      if (l <= 0) { setRunning(false); haptic('success') }
    }, 200)
    return () => clearInterval(id)
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [running])

  const r = 78
  const c = 2 * Math.PI * r
  const finished = left <= 0
  return (
    <div className="animate-hero relative h-[188px] w-[188px]">
      <svg viewBox="0 0 188 188" className="h-full w-full -rotate-90" aria-hidden>
        <circle cx="94" cy="94" r={r} fill="none" stroke="var(--fill-strong)" strokeWidth="10" />
        <circle cx="94" cy="94" r={r} fill="none" stroke={color} strokeWidth="10" strokeLinecap="round"
          strokeDasharray={c} strokeDashoffset={c * (1 - left / seconds)} style={{ transition: 'stroke-dashoffset .25s linear' }} />
      </svg>
      <div className="absolute inset-0 grid place-items-center">
        <div className="text-center">
          {finished ? (
            <span className="animate-pop grid h-14 w-14 place-items-center rounded-full text-white" style={{ background: color }}><Check size={28} strokeWidth={3} /></span>
          ) : (
            <span className="font-display text-[48px] font-semibold tabular-nums leading-none" aria-live="off">{formatClock(Math.ceil(left))}</span>
          )}
          <div className="mt-2 flex justify-center">
            {finished ? (
              <button onClick={() => { setLeft(seconds); setRunning(true) }} className="inline-flex items-center gap-1 rounded-full bg-fill px-3 py-1.5 text-[13px] font-semibold"><RotateCcw size={13} />Nochmal</button>
            ) : (
              <button onClick={() => setRunning((x) => !x)} className="inline-flex items-center gap-1 rounded-full bg-fill px-3 py-1.5 text-[13px] font-semibold" aria-label={running ? 'Timer pausieren' : 'Timer fortsetzen'}>
                {running ? <><Pause size={13} fill="currentColor" />Pause</> : <><Play size={13} fill="currentColor" />Weiter</>}
              </button>
            )}
          </div>
        </div>
      </div>
    </div>
  )
}

const PRAISE = ['Stark gemacht.', 'Genau so geht dranbleiben.', 'Das war für dich.', 'Erledigt. Fühlt sich gut an, oder?', 'Klein angefangen, groß gemacht.']

function Finish({ routine, doneCount, bestCombo, elapsed, color, onExit, onRestart }: {
  routine: PlayRoutine; doneCount: number; bestCombo: number; elapsed: number; color: string; onExit: () => void; onRestart: () => void
}) {
  const total = routine.steps.length
  const complete = useCompleteRoutine()
  const adopt = useAdoptTemplate()
  const categories = useCategories()
  const totalXP = useTotalXP()
  const celebrateAfter = useCelebrateAfter()
  const toast = useToast()
  const [gained, setGained] = useState<number | null>(null)
  const [note, setNote] = useState<string | null>(null)
  const [saved, setSaved] = useState(false)
  const [failed, setFailed] = useState(false)
  const sent = useRef(false)
  const adoptedId = useRef<string | null>(null)
  const potential = routineXP(doneCount, total)
  const praise = useMemo(() => PRAISE[Math.floor(Math.random() * PRAISE.length)], [])
  const all = doneCount === total

  /** true, wenn der Server das Ergebnis kennt (auch „heute schon geschafft“) */
  async function save(routineId: string): Promise<boolean> {
    setFailed(false)
    const before = totalXP.data ?? 0
    const date = todayKey()
    try {
      const res = await complete.mutateAsync({ routineId, stepsDone: doneCount, durationSec: elapsed, date })
      setGained(res.xp)
      setSaved(true)
      void celebrateAfter(before, res.xp, date, {}, 1400)
      return true
    } catch (err) {
      const msg = err instanceof Error ? err.message : String((err as { message?: string })?.message ?? '')
      if (msg.includes('already completed')) {
        setNote('Heute schon geschafft. Dieser Durchlauf war eine Zugabe, XP gibt es einmal pro Tag.')
        setSaved(true)
        return true
      }
      setFailed(true)
      toast(friendlyError(err), 'error')
      return false
    }
  }

  async function retry() {
    if (sent.current) return
    if (routine.routineId) {
      sent.current = true
      if (!(await save(routine.routineId))) sent.current = false
    } else await adoptAndSave()
  }

  // Eigene Routine: sofort abschließen (einmal)
  useEffect(() => {
    if (doneCount > 0) { haptic('celebrate'); if (all) confetti({ count: 80, y: 0.35, colors: [color, '#ff9f0a', '#ffd60a', '#34c759'] }) }
    if (!routine.routineId || doneCount === 0 || sent.current) return
    sent.current = true
    void save(routine.routineId).then((ok) => { if (!ok) sent.current = false })
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [])

  async function adoptAndSave() {
    if (!routine.templateId || sent.current) return
    const cat = categories.data?.find((c) => c.name === routine.suggestedCategory) ?? categories.data?.[0]
    if (!cat) return
    sent.current = true
    setFailed(false)
    try {
      if (!adoptedId.current) {
        const res = await adopt.mutateAsync({ templateId: routine.templateId, categoryId: cat.id })
        adoptedId.current = res.routine_id ?? null
      }
      if (adoptedId.current && !(await save(adoptedId.current))) { sent.current = false; return }
      setSaved(true)
      toast('Routine übernommen. Sie steht ab jetzt in deinem Tag.')
    } catch (err) {
      sent.current = false
      setFailed(true)
      toast(friendlyError(err), 'error')
    }
  }

  const xpShown = gained ?? (routine.routineId ? 0 : potential)
  const xp = useCountUp(doneCount > 0 ? xpShown : 0)

  if (doneCount === 0) {
    return (
      <div className="flex flex-1 flex-col items-center justify-center text-center">
        <p className="font-display text-[30px] font-semibold">Heute nur reingeschaut</p>
        <p className="mt-2 max-w-72 text-[16px] text-muted">Auch okay. Die Routine wartet auf dich, wann immer du bereit bist.</p>
        <div className="mt-8 flex w-full flex-col gap-3">
          <button onClick={onRestart} className="btn w-full py-3.5 text-white" style={{ background: color }}>Nochmal starten</button>
          <button onClick={onExit} className="btn w-full bg-fill py-3.5 text-fg">Schließen</button>
        </div>
      </div>
    )
  }

  return (
    <div className="flex flex-1 flex-col">
      <div className="mt-10 text-center">
        <span className="animate-hero mx-auto grid h-24 w-24 place-items-center rounded-full text-white shadow-[0_16px_34px_-12px_var(--c)]" style={{ background: color, ['--c' as string]: color }}>
          <Check size={46} strokeWidth={3} />
        </span>
        <h1 className="font-display animate-rise mt-6 text-[34px] font-semibold leading-[1.08] tracking-[-0.02em]">
          {all ? `${routine.title} geschafft` : `${doneCount} von ${total} geschafft`}
        </h1>
        <p className="animate-rise mt-2 text-[16px] text-muted" style={{ animationDelay: '.08s' }}>{all ? praise : 'Jeder Schritt zählt. Morgen holst du dir den Bonus.'}</p>
      </div>

      <div className="animate-rise mt-8 grid grid-cols-3 gap-2.5" style={{ animationDelay: '.16s' }}>
        <Stat value={routine.routineId && gained === null ? (failed || note ? '–' : '…') : `+${xp}`} label={routine.routineId || gained !== null ? 'XP' : 'XP möglich'} accent="var(--xp)" />
        <Stat value={formatClock(elapsed)} label="Zeit" />
        <Stat value={bestCombo >= 2 ? `${bestCombo}×` : `${doneCount}/${total}`} label={bestCombo >= 2 ? 'am Stück' : 'Schritte'} />
      </div>
      {all && <p className="mt-3 text-center text-[13px] text-muted">inklusive 10 XP Bonus für alle Schritte</p>}
      {failed && <p role="alert" className="mt-4 rounded-2xl bg-fill px-4 py-3 text-center text-[14px] text-danger">Das Speichern hat nicht geklappt. Dein Durchlauf ist noch da, versuch es einfach nochmal.</p>}
      {note && <p className="mt-4 rounded-2xl bg-fill px-4 py-3 text-center text-[14px] text-muted">{note}</p>}

      <div className="mt-auto flex flex-col gap-3 pt-8">
        {!routine.routineId && !saved ? (
          <>
            <button onClick={failed ? retry : adoptAndSave} disabled={adopt.isPending || complete.isPending} className="btn w-full py-4 text-[17px] text-white" style={{ background: color }}>
              {failed ? 'Erneut versuchen' : 'Übernehmen und XP sichern'}
            </button>
            <button onClick={onExit} className="btn w-full bg-fill py-3.5 text-fg">Nur ausprobiert</button>
          </>
        ) : failed ? (
          <>
            <button onClick={retry} disabled={complete.isPending} className="btn w-full py-4 text-[17px] text-white" style={{ background: color }}>Erneut versuchen</button>
            <button onClick={onExit} className="btn w-full bg-fill py-3.5 text-fg">Schließen</button>
          </>
        ) : (
          <button onClick={onExit} className="btn w-full py-4 text-[17px] text-white" style={{ background: color }}>Fertig</button>
        )}
      </div>
    </div>
  )
}

function Stat({ value, label, accent }: { value: string; label: string; accent?: string }) {
  return (
    <div className="rounded-[20px] bg-[var(--paper)] px-3 py-4 text-center shadow-[0_1px_2px_rgb(0_0_0/0.05),0_8px_20px_-12px_rgb(0_0_0/0.15)]">
      <p className="font-display text-[26px] font-semibold tabular-nums leading-none" style={accent ? { color: accent } : undefined}>{value}</p>
      <p className="mt-1.5 text-[12px] font-medium text-muted">{label}</p>
    </div>
  )
}

function useCountUp(target: number, duration = 800) {
  const [v, setV] = useState(0)
  useEffect(() => {
    let raf = 0
    const t0 = performance.now() + 300
    const tick = (now: number) => {
      const p = Math.min(1, Math.max(0, (now - t0) / duration))
      setV(Math.round(target * (1 - Math.pow(1 - p, 3))))
      if (p < 1) raf = requestAnimationFrame(tick)
    }
    raf = requestAnimationFrame(tick)
    return () => cancelAnimationFrame(raf)
  }, [target, duration])
  return v
}

/** Bildschirm bleibt an, solange die Routine läuft */
function useWakeLock(active: boolean) {
  useEffect(() => {
    if (!active || !('wakeLock' in navigator)) return
    let lock: { release: () => Promise<void> } | null = null
    let cancelled = false
    ;(navigator as Navigator & { wakeLock: { request: (t: 'screen') => Promise<{ release: () => Promise<void> }> } })
      .wakeLock.request('screen').then((l) => { if (cancelled) void l.release(); else lock = l }).catch(() => {})
    return () => { cancelled = true; void lock?.release() }
  }, [active])
}
