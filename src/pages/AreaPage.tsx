import { useMemo, useState } from 'react'
import { Link, Navigate, useParams } from 'react-router-dom'
import { Check, ChevronLeft, Minus, Plus } from 'lucide-react'
import { useAuth } from '../lib/auth'
import { useAllMembers, useCategories, useCompletionsSince, useGroups } from '../lib/queries'
import {
  claimAreaLevels, contentFor, feelingFromScore, FEELING_WORDS, levelName, nextStep,
  useAreaContent, useAreaLevels, useAreaMutations, useFeelings,
} from '../lib/areas'
import { toDateKey } from '../lib/schedule'
import { Sheet } from '../components/Sheet'
import { TaskForm } from '../components/TaskForm'
import { useToast } from '../components/Toast'
import { useCelebrate } from '../components/Celebration'
import { friendlyError } from '../lib/errors'
import { FaceScale, LevelBadge, LevelPicker, WeekRing } from '../components/AreaBits'

const DAY_LABELS = ['Mo', 'Di', 'Mi', 'Do', 'Fr', 'Sa', 'So']

function mondayOf(d: Date) {
  const m = new Date(d)
  m.setDate(m.getDate() - ((m.getDay() + 6) % 7))
  return m
}

/** Ein Lebensbereich im Detail: Stufe, selbst gesetztes Wochenziel, Weg zur nächsten Stufe */
export default function AreaPage() {
  const { id } = useParams()
  const uid = useAuth().session!.user.id
  const categories = useCategories()
  const levels = useAreaLevels()
  const content = useAreaContent()
  const feelings = useFeelings()
  const { setLevel, setTarget, toggleCheck, saveFeelings } = useAreaMutations()
  const toast = useToast()
  const celebrate = useCelebrate()
  const monday = useMemo(() => mondayOf(new Date()), [])
  const completions = useCompletionsSince(toDateKey(monday))
  const [rerate, setRerate] = useState(false)
  const [planning, setPlanning] = useState(false)
  const groups = useGroups()
  const members = useAllMembers()

  const cat = categories.data?.find((c) => c.id === id)
  const state = levels.data?.find((l) => l.category_id === id)
  if (categories.data && !cat) return <Navigate to="/fortschritt" replace />
  if (!cat || !state || !content.data) {
    return <div className="grid min-h-[50dvh] place-items-center"><div className="h-8 w-8 animate-spin rounded-full border-[3px] border-accent border-t-transparent" /></div>
  }

  const color = cat.color
  const steps = contentFor(content.data, state.area)
  const next = nextStep(state, steps)
  const nextContent = state.level ? steps.find((c) => c.level === state.level! + 1) : undefined
  const target = state.weekly_target
  const feeling = feelings.data?.get(cat.id)
  const todayKey = toDateKey(new Date())
  const days = DAY_LABELS.map((label, i) => {
    const d = new Date(monday); d.setDate(d.getDate() + i)
    const key = toDateKey(d)
    const n = (completions.data ?? []).filter((c) => c.user_id === uid && c.category_id === cat.id && c.completed_on === key).length
    return { label, key, n, isToday: key === todayKey, future: key > todayKey }
  })

  async function run<T>(p: Promise<T>) {
    try { return await p } catch (err) { toast(friendlyError(err), 'error') }
  }

  async function check(level: number, idx: number, on: boolean) {
    await run(toggleCheck.mutateAsync({ categoryId: cat!.id, level, idx, on }))
    if (!on) return
    const events = await claimAreaLevels()
    const ups = events.filter((e) => e.kind === 'up')
    if (ups.length) { celebrate(ups.map((e) => ({ type: 'area' as const, event: e }))); void levels.refetch() }
  }

  const over = target != null && state.week_count > target

  return (
    <div className="space-y-5 pb-4">
      <header className="pt-3">
        <Link to="/fortschritt" className="mb-2 inline-flex items-center text-[15px] font-semibold text-accent"><ChevronLeft size={18} strokeWidth={2.4} />Fortschritt</Link>
        <div className="flex items-center gap-2.5">
          <span className="h-3 w-3 rounded-full" style={{ background: color }} />
          <h1 className="large-title">{cat.name}</h1>
        </div>
        <div className="mt-2"><LevelBadge level={state.level} provisional={state.level != null && state.provisional} color={color} /></div>
      </header>

      {state.level == null ? (
        <section className="card">
          <h2 className="section-title">Wo stehst du gerade?</h2>
          <p className="mb-4 mt-1 text-[15px] leading-snug text-muted">Wähle die Beschreibung, die heute am ehesten passt. Die Einstufung ist erst vorläufig und lässt sich noch ändern.</p>
          <LevelPicker content={steps} value={null} color={color} onPick={(l) => run(setLevel.mutateAsync({ categoryId: cat.id, level: l }))} />
        </section>
      ) : (
        <section className="card">
          <p className="font-display text-[22px] font-semibold leading-tight">{levelName(state.level)}</p>
          <p className="mt-1 text-[15px] leading-snug text-muted">{steps.find((c) => c.level === state.level)?.description}</p>
        </section>
      )}

      <section className="card">
        <div className="flex items-center gap-4">
          <WeekRing count={state.week_count} target={target} color={color} size={64} />
          <div className="min-w-0 flex-1">
            <h2 className="text-[17px] font-semibold">Diese Woche</h2>
            <p className="text-[14px] leading-snug text-muted">
              {target == null ? 'Noch kein Wochenziel. Du legst fest, wie oft pro Woche du hier etwas erledigen willst.'
                : over ? `${state.week_count} von ${target}. Mehr als geplant, stark.`
                : state.week_count >= target ? `${state.week_count} von ${target}. Wochenziel erreicht.`
                : `${state.week_count} von ${target} erledigt.`}
            </p>
          </div>
        </div>
        <div className="mt-4 flex justify-between gap-1" aria-label="Erledigt pro Tag">
          {days.map((d) => (
            <div key={d.key} className="flex flex-1 flex-col items-center gap-1.5">
              <span className={`grid h-8 w-8 place-items-center rounded-full text-[12px] font-semibold ${d.n ? 'text-white' : d.future ? 'border border-dashed border-hairline' : 'bg-fill'}`}
                style={d.n ? { background: color } : undefined}>
                {d.n > 1 ? d.n : d.n === 1 ? <Check size={15} strokeWidth={3} /> : null}
              </span>
              <span className={`text-[11px] font-semibold ${d.isToday ? 'text-fg' : 'text-muted'}`}>{d.label}</span>
            </div>
          ))}
        </div>
        <div className="mt-4 flex items-center justify-between rounded-2xl bg-fill px-3.5 py-2.5">
          <span className="text-[15px]">Mein Wochenziel</span>
          <div className="flex items-center gap-2">
            <button className="btn-icon h-8 w-8" aria-label="Weniger" disabled={target == null}
              onClick={() => run(setTarget.mutateAsync({ categoryId: cat.id, target: target != null && target > 1 ? target - 1 : null }))}><Minus size={15} strokeWidth={2.5} /></button>
            <span className="w-16 text-center text-[15px] font-semibold tabular-nums">{target == null ? 'keins' : `${target}× / Wo`}</span>
            <button className="btn-icon h-8 w-8" aria-label="Mehr" disabled={target != null && target >= 21}
              onClick={() => run(setTarget.mutateAsync({ categoryId: cat.id, target: (target ?? 0) + 1 }))}><Plus size={15} strokeWidth={2.5} /></button>
          </div>
        </div>
      </section>

      {state.level != null && (
        <section className="card">
          {state.provisional ? (
            <>
              <h2 className="text-[17px] font-semibold">Einstufung bestätigen</h2>
              <p className="mt-1 text-[14px] leading-snug text-muted">
                {target == null ? 'Sobald du ein Wochenziel hast, misst Done die Wochen, in denen du es erreichst. Nach 4 Wochen in Folge ist deine Stufe bestätigt.'
                  : `Nach 4 Wochen in Folge mit erreichtem Wochenziel ist deine Stufe bestätigt. Bisher: ${Math.min(4, state.full_weeks)} von 4.`}
              </p>
              {target != null && <WeeksBar done={state.full_weeks} need={4} color={color} />}
              <details className="mt-3">
                <summary className="cursor-pointer text-[14px] font-semibold text-accent">Stufe noch ändern</summary>
                <div className="mt-3"><LevelPicker content={steps} value={state.level} color={color} onPick={(l) => run(setLevel.mutateAsync({ categoryId: cat.id, level: l }))} /></div>
              </details>
            </>
          ) : state.level >= 5 ? (
            <>
              <h2 className="text-[17px] font-semibold">Höchste Stufe</h2>
              <p className="mt-1 text-[14px] leading-snug text-muted">Hier geht es ums Halten. Jede Woche mit erreichtem Ziel zählt weiter: bisher {state.full_weeks} in Folge.</p>
            </>
          ) : nextContent ? (
            <>
              <h2 className="text-[17px] font-semibold">Weg zu Stufe {state.level + 1} · {levelName(state.level + 1)}</h2>
              <p className="mt-1 text-[14px] leading-snug text-muted">{nextContent.description}</p>
              <div className="mt-4">
                <div className="mb-1 flex items-baseline justify-between">
                  <span className="text-[14px] font-semibold">Wochenziel in Folge erreicht</span>
                  <span className="chip text-muted">misst Done</span>
                </div>
                {target == null || !next
                  ? <p className="text-[14px] text-muted">Setz oben ein Wochenziel, dann zählt Done mit.</p>
                  : <><WeeksBar done={state.full_weeks} need={next.weeksNeeded} color={color} />
                    <p className="mt-1 text-[13px] text-muted">{Math.min(state.full_weeks, next.weeksNeeded)} von {next.weeksNeeded} Wochen</p></>}
              </div>
              {nextContent.criteria.length > 0 && (
                <div className="mt-4">
                  <div className="mb-1.5 flex items-baseline justify-between">
                    <span className="text-[14px] font-semibold">Trifft schon zu</span>
                    <span className="chip text-muted">bestätigst du</span>
                  </div>
                  <div className="space-y-1.5">
                    {nextContent.criteria.map((text, i) => {
                      const on = state.checks.some((k) => k.level === state.level! + 1 && k.idx === i + 1)
                      return (
                        <button key={i} role="checkbox" aria-checked={on} onClick={() => check(state.level! + 1, i + 1, !on)}
                          className="flex w-full items-start gap-3 rounded-xl bg-fill px-3 py-2.5 text-left text-[15px] leading-snug transition active:scale-[0.99]">
                          <span className="mt-0.5 grid h-5 w-5 shrink-0 place-items-center rounded-md border-[1.5px]"
                            style={on ? { background: color, borderColor: color, color: 'white' } : { borderColor: 'var(--muted)' }}>
                            {on && <Check size={13} strokeWidth={3.2} />}
                          </span>
                          {text}
                        </button>
                      )
                    })}
                  </div>
                </div>
              )}
              <button className="btn-ghost mt-4 w-full" onClick={() => setPlanning(true)}><Plus size={18} strokeWidth={2.5} />Dafür eine Aufgabe anlegen</button>
              {steps.find((c) => c.level === state.level! + 2) && (
                <p className="mt-4 text-[13px] text-muted">Danach wartet Stufe {state.level + 2} · {levelName(state.level + 2)}.</p>
              )}
            </>
          ) : null}
        </section>
      )}

      <section className="card">
        <div className="flex items-baseline justify-between">
          <h2 className="text-[17px] font-semibold">Gefühl</h2>
          {feeling && !rerate && <button className="text-[14px] font-semibold text-accent" onClick={() => setRerate(true)}>Ändern</button>}
        </div>
        <p className="mb-3 mt-1 text-[14px] leading-snug text-muted">Wie zufrieden du bist, unabhängig von der Stufe. Nur für dich.</p>
        {feeling && !rerate
          ? <p className="text-[15px]">{FEELING_WORDS[feelingFromScore(feeling.score) - 1]} <span className="text-muted">· zuletzt am {new Date(feeling.rated_on).toLocaleDateString('de-DE', { day: 'numeric', month: 'long' })}</span></p>
          : <FaceScale value={null} label={`Zufriedenheit ${cat.name}`} onChange={async (f) => { await run(saveFeelings.mutateAsync([{ categoryId: cat.id, face: f }])); setRerate(false) }} />}
      </section>

      <section className="card">
        <h2 className="mb-3 text-[17px] font-semibold">Alle Stufen</h2>
        <ol className="space-y-3">
          {steps.map((c) => (
            <li key={c.level} className="flex gap-3">
              <span className="font-display grid h-7 w-7 shrink-0 place-items-center rounded-full text-[13px] font-semibold"
                style={c.level === state.level ? { background: color, color: 'white' } : { background: 'var(--fill)' }}>{c.level}</span>
              <div className="min-w-0">
                <p className="text-[15px] font-semibold">{levelName(c.level)}</p>
                <p className="text-[14px] leading-snug text-muted">{c.description}</p>
              </div>
            </li>
          ))}
        </ol>
        {state.area === 'Finanzen' && <p className="mt-4 text-[12px] text-muted">Faustregeln zur Orientierung, keine Finanzberatung.</p>}
        <p className="mt-4 text-[12px] leading-snug text-muted">Aufsteigen geht Schritt für Schritt: dein Wochenziel einige Wochen in Folge erreichen (4 Wochen, 3, 6, 12 Monate) und die Punkte der nächsten Stufe bestätigen.</p>
      </section>

      <Sheet open={planning} onClose={() => setPlanning(false)} title={`Aufgabe für ${cat.name}`}>
        <TaskForm categories={categories.data ?? []} groups={groups.data ?? []} members={members.data ?? []} defaultCategoryId={cat.id} onDone={() => setPlanning(false)} />
      </Sheet>
    </div>
  )
}

function WeeksBar({ done, need, color }: { done: number; need: number; color: string }) {
  const p = Math.min(1, done / need)
  return (
    <div className="mt-2 h-2.5 overflow-hidden rounded-full bg-fill-strong" role="progressbar" aria-valuemin={0} aria-valuemax={need} aria-valuenow={Math.min(done, need)}>
      <div className="animate-grow-x h-full rounded-full" style={{ width: `${Math.max(p > 0 ? 4 : 0, p * 100)}%`, background: color }} />
    </div>
  )
}
