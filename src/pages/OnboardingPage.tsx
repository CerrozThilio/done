import { useMemo, useRef, useState } from 'react'
import { ChevronLeft, Check, Play } from 'lucide-react'
import { PolarAngleAxis, PolarGrid, PolarRadiusAxis, Radar, RadarChart, ResponsiveContainer } from 'recharts'
import { Ambient } from '../components/Layout'
import { ReminderSetup } from '../components/ReminderSetup'
import { TaskList, TaskRow } from '../components/TaskRow'
import { useToast } from '../components/Toast'
import { friendlyError } from '../lib/errors'
import { browserTimezone, pushState } from '../lib/push'
import { useAdoptTemplate, useCategories, useCompleteOnboarding, useProfile, useRoutineTemplates, useSaveTask, useTasks } from '../lib/queries'
import { describeRecurrence, toDateKey } from '../lib/schedule'
import { startersFor, suggestFocus, type Starter } from '../lib/starters'
import { useGoalMutations } from '../lib/goals'
import { formatMinutes } from '../lib/library'
import { useTaskToggle } from '../lib/useTaskToggle'
import { useThemeColors } from '../lib/useThemeColors'
import { XP_BY_DIFFICULTY } from '../lib/xp'
import type { Category } from '../lib/types'
import { FEELING_FACES, FEELING_WORDS, feelingFromScore, scoreFromFeeling } from '../lib/areas'
import { FaceScale } from '../components/AreaBits'

type Step = 'welcome' | 'wheel' | 'focus' | 'goal' | 'starters' | 'first' | 'reminders'
const MAX_FOCUS = 3
const MAX_STARTERS = 5

function Shell({ step, steps, onBack, children, footer }: {
  step: number; steps: number; onBack?: () => void; children: React.ReactNode; footer: React.ReactNode
}) {
  return (
    <div className="mx-auto flex min-h-dvh max-w-lg flex-col px-5 pb-[calc(env(safe-area-inset-bottom)+1.25rem)] pt-[calc(env(safe-area-inset-top)+0.75rem)]">
      <Ambient />
      <div className="mb-6 flex h-9 items-center gap-3">
        {onBack ? (
          <button onClick={onBack} className="btn-icon" aria-label="Zurück"><ChevronLeft size={20} strokeWidth={2.4} /></button>
        ) : <span className="w-9" />}
        <div className="flex flex-1 justify-center gap-1.5" aria-label={`Schritt ${step + 1} von ${steps}`}>
          {Array.from({ length: steps }, (_, i) => (
            <span key={i} className={`h-1.5 rounded-full transition-all duration-300 ${i === step ? 'w-6 bg-accent' : i < step ? 'w-1.5 bg-accent/60' : 'w-1.5 bg-fill-strong'}`} />
          ))}
        </div>
        <span className="w-9" />
      </div>
      <div className="flex-1">{children}</div>
      <div className="sticky bottom-0 pt-4">{footer}</div>
    </div>
  )
}

function Title({ children, sub }: { children: React.ReactNode; sub?: React.ReactNode }) {
  return (
    <header className="mb-6">
      <h1 className="text-[30px] font-bold leading-[1.1] tracking-[-0.02em]">{children}</h1>
      {sub && <p className="mt-2 text-[16px] leading-snug text-muted">{sub}</p>}
    </header>
  )
}

function WheelPreview({ categories, scores }: { categories: Category[]; scores: Record<string, number> }) {
  const colors = useThemeColors()
  const data = categories.map((c) => ({ name: c.name, score: scores[c.id] ?? 0 }))
  return (
    <div className="-mx-4 h-60" aria-hidden>
      <ResponsiveContainer width="100%" height="100%">
        <RadarChart data={data} outerRadius="68%">
          <PolarGrid stroke={colors.hairline} />
          <PolarRadiusAxis domain={[0, 10]} tick={false} axisLine={false} />
          <PolarAngleAxis dataKey="name" tick={{ fill: colors.muted, fontSize: 11, fontWeight: 500 }} />
          <Radar dataKey="score" stroke={colors.accent} strokeWidth={2} fill={colors.accent} fillOpacity={0.18} isAnimationActive={false} dot={{ r: 2.5, fill: colors.accent, strokeWidth: 0 }} />
        </RadarChart>
      </ResponsiveContainer>
    </div>
  )
}


export default function OnboardingPage({ onFinish, onInvite }: { onFinish: () => void; onInvite: (code: string) => void }) {
  const toast = useToast()
  const profile = useProfile()
  const categoriesQ = useCategories()
  const tasks = useTasks()
  const saveTask = useSaveTask()
  const complete = useCompleteOnboarding()
  const toggler = useTaskToggle()
  const templates = useRoutineTemplates()
  const adopt = useAdoptTemplate()
  const { createSteps } = useGoalMutations()

  const categories = (categoriesQ.data ?? []).filter((c) => c.show_in_radar)
  // Erinnerungen-Schritt nur, wenn der Server dafür eingerichtet ist
  const withReminders = pushState() !== 'unconfigured'
  const order: Step[] = ['welcome', 'wheel', 'focus', 'goal', 'starters', 'first', ...(withReminders ? ['reminders' as const] : [])]

  const [step, setStep] = useState<Step>('welcome')
  const [name, setName] = useState<string | null>(null)
  const [code, setCode] = useState<string | null>(null)
  const [scores, setScores] = useState<Record<string, number>>({})
  const [focus, setFocus] = useState<string[] | null>(null)
  const [picked, setPicked] = useState<Set<string> | null>(null)
  const [createdIds, setCreatedIds] = useState<string[]>([])
  const [saving, setSaving] = useState(false)
  const [goalTitle, setGoalTitle] = useState('')
  const [goalStep, setGoalStep] = useState('')
  const [goalCatPick, setGoalCatPick] = useState<string | null>(null)
  const [routinePicks, setRoutinePicks] = useState<Set<string>>(new Set())
  // Schon Gespeichertes nicht doppelt anlegen, wenn das Speichern mittendrin scheitert
  const saved = useRef(new Map<string, string>())

  const idx = order.indexOf(step)
  const next = () => setStep(order[Math.min(idx + 1, order.length - 1)])
  const back = idx > 0 && step !== 'first' && step !== 'reminders' ? () => setStep(order[idx - 1]) : undefined

  const displayName = name ?? profile.data?.display_name ?? ''
  // Nur echte Einschätzungen zählen: ohne Angabe gibt es keinen Vorschlag und nichts zu speichern
  const rated = Object.keys(scores).length
  const suggested = useMemo(
    () => suggestFocus(categories.filter((c) => scores[c.id]).map((c) => ({ id: c.id, score: scores[c.id] }))),
    [categories, scores],
  )
  const focusIds = focus ?? suggested
  const focusCats = focusIds.map((id) => categories.find((c) => c.id === id)).filter(Boolean) as Category[]

  const starterKey = (catId: string, s: Starter) => `${catId}::${s.title}`
  const defaultPicked = useMemo(() => new Set(focusCats.map((c) => starterKey(c.id, startersFor(c.name)[0]))), [focusCats])
  const pickedSet = picked ?? defaultPicked
  const goalCat = focusIds.includes(goalCatPick ?? '') ? goalCatPick! : focusIds[0]
  const hasGoal = Boolean(goalTitle.trim() && goalStep.trim())
  /** Eine leichte Routine je Fokus-Bereich: die kürzeste, die oft genug vorkommt */
  const routineFor = (c: Category) => (templates.data ?? [])
    .filter((t) => t.kind === 'routine' && t.suggested_category === c.name && t.recurrence !== 'none' && t.difficulty === 'easy')
    .sort((a, b) => (a.duration_min ?? 5) - (b.duration_min ?? 5))[0]
  const pickCount = pickedSet.size + focusCats.filter((c) => routinePicks.has(routineFor(c)?.id ?? '')).length
  async function once(key: string, create: () => Promise<string>) {
    const id = saved.current.get(key) ?? await create()
    saved.current.set(key, id)
    return id
  }

  async function saveStarters() {
    setSaving(true)
    try {
      const ids: string[] = []
      for (const c of focusCats) {
        for (const s of startersFor(c.name)) {
          if (!pickedSet.has(starterKey(c.id, s))) continue
          ids.push(await once(starterKey(c.id, s), async () => (await saveTask.mutateAsync({ input: {
            title: s.title, difficulty: s.difficulty, recurrence: s.recurrence, weekdays: s.weekdays ?? [],
            due_date: null, category_id: c.id, group_id: null, assignee_id: null,
          } })).id))
        }
        const routine = routineFor(c)
        if (routine && routinePicks.has(routine.id)) await adopt.mutateAsync({ templateId: routine.id, categoryId: c.id })
      }
      if (hasGoal) await once('goal', () => createSteps.mutateAsync({ title: goalTitle.trim(), steps: [goalStep.trim()], categoryId: goalCat }))
      setCreatedIds(ids)
      await complete.mutateAsync({
        displayName: displayName.trim(),
        ratings: categories.filter((c) => scores[c.id]).map((c) => ({ category_id: c.id, score: scores[c.id] })),
        focus: focusIds,
        timezone: browserTimezone(),
      })
      // Nur eine Routine gewählt: nichts zum sofortigen Abhaken, also weiter
      setStep(ids.length ? 'first' : withReminders ? 'reminders' : 'first')
      if (!ids.length && !withReminders) onFinish()
    } catch (err) {
      toast(friendlyError(err), 'error')
    } finally {
      setSaving(false)
    }
  }

  const todayKey = toDateKey(new Date())
  const firstTasks = (tasks.data ?? []).filter((t) => createdIds.includes(t.id))
  const [doneIds, setDoneIds] = useState<Set<string>>(new Set())

  if (categoriesQ.isLoading || profile.isLoading) {
    return <div className="grid min-h-dvh place-items-center"><div className="h-10 w-10 animate-spin rounded-full border-[3px] border-accent border-t-transparent" /></div>
  }

  const shell = (children: React.ReactNode, footer: React.ReactNode) => (
    <Shell step={idx} steps={order.length} onBack={back} footer={footer}>{children}</Shell>
  )

  switch (step) {
    case 'welcome':
      return shell(
        <>
          <Title sub="Sachen erledigen, kleine Dinge feiern. Allein oder mit den Menschen, mit denen du lebst. In einer Minute bist du startklar.">
            Willkommen bei Done
          </Title>
          <label className="label" htmlFor="ob-name">Wie sollen wir dich nennen?</label>
          <input id="ob-name" className="input" value={displayName} onChange={(e) => setName(e.target.value)} maxLength={40} autoComplete="given-name" />
          <p className="mt-2 px-1 text-[13px] text-muted">Sehen nur Menschen, mit denen du eine Gruppe teilst.</p>
          {code == null ? (
            <button className="mt-6 px-1 text-[15px] font-semibold text-accent" onClick={() => setCode('')}>Ich habe einen Einladungscode</button>
          ) : (
            <form className="mt-6" onSubmit={(e) => { e.preventDefault(); onInvite(code) }}>
              <label className="label" htmlFor="ob-code">Einladungscode</label>
              <div className="flex gap-2">
                <input id="ob-code" className="input min-w-0 flex-1 font-mono uppercase tracking-[0.2em]" value={code} onChange={(e) => setCode(e.target.value.replace(/\s/g, '').toUpperCase().slice(0, 8))} placeholder="AB12CD34" autoFocus autoComplete="off" />
                <button className="btn-primary shrink-0" disabled={code.length < 8}>Öffnen</button>
              </div>
            </form>
          )}
        </>,
        <button className="btn-primary w-full" disabled={!displayName.trim()} onClick={next}>Los geht’s</button>,
      )

    case 'wheel':
      return shell(
        <>
          <Title sub="Ehrlich ist besser als schön. Das siehst nur du.">Wie zufrieden bist du gerade?</Title>
          <WheelPreview categories={categories} scores={scores} />
          <div className="glass mt-2 divide-y divide-hairline overflow-hidden rounded-[22px]">
            {categories.map((c) => (
              <div key={c.id} className="px-4 py-3">
                <div className="mb-1.5 flex items-baseline justify-between">
                  <span className="flex items-center gap-2 text-[16px] font-medium">
                    <span className="h-2.5 w-2.5 rounded-full" style={{ background: c.color }} />{c.name}
                  </span>
                  <span className="text-[13px] text-muted">{scores[c.id] ? FEELING_WORDS[feelingFromScore(scores[c.id]) - 1] : ''}</span>
                </div>
                <FaceScale value={scores[c.id] ? feelingFromScore(scores[c.id]) : null} label={`Zufriedenheit ${c.name}`}
                  onChange={(f) => setScores((s) => ({ ...s, [c.id]: scoreFromFeeling(f) }))} />
              </div>
            ))}
          </div>
        </>,
        <button className={rated ? 'btn-primary w-full' : 'btn-ghost w-full'} onClick={next}>{rated ? 'Weiter' : 'Später einschätzen'}</button>,
      )

    case 'focus':
      return shell(
        <>
          <Title sub={`Wähle bis zu ${MAX_FOCUS} Bereiche.${rated ? ' Vorgeschlagen sind die, mit denen du gerade am wenigsten zufrieden bist.' : ''}`}>
            Wo willst du anfangen?
          </Title>
          <div className="grid grid-cols-2 gap-2.5">
            {categories.map((c) => {
              const on = focusIds.includes(c.id)
              return (
                <button
                  key={c.id}
                  aria-pressed={on}
                  onClick={() => {
                    setPicked(null)
                    setFocus(on ? focusIds.filter((x) => x !== c.id) : focusIds.length >= MAX_FOCUS ? [...focusIds.slice(1), c.id] : [...focusIds, c.id])
                  }}
                  className={`glass relative rounded-[18px] px-3.5 py-3 text-left transition active:scale-[0.98] ${on ? 'ring-2' : ''}`}
                  style={on ? { ['--tw-ring-color' as string]: c.color } : undefined}
                >
                  <span className="block h-2.5 w-2.5 rounded-full" style={{ background: c.color }} />
                  <span className="mt-2 block text-[16px] font-semibold leading-tight">{c.name}</span>
                  {scores[c.id] && <span className="text-[13px] text-muted">{FEELING_FACES[feelingFromScore(scores[c.id]) - 1]} {FEELING_WORDS[feelingFromScore(scores[c.id]) - 1]}</span>}
                  {on && <span className="absolute right-3 top-3 grid h-5 w-5 place-items-center rounded-full text-white" style={{ background: c.color }}><Check size={13} strokeWidth={3} /></span>}
                </button>
              )
            })}
          </div>
        </>,
        <button className="btn-primary w-full" disabled={focusIds.length === 0} onClick={next}>
          {focusIds.length === 0 ? 'Wähle mindestens einen Bereich' : 'Weiter'}
        </button>,
      )

    case 'goal':
      return shell(
        <>
          <Title sub="Etwas Größeres, das dir wichtig ist. Du kannst es auch später festlegen.">Was willst du erreichen?</Title>
          <label className="label" htmlFor="ob-goal">Dein Ziel</label>
          <input id="ob-goal" className="input" value={goalTitle} onChange={(e) => setGoalTitle(e.target.value)} maxLength={80} placeholder="z. B. Einen neuen Job finden" autoComplete="off" />
          <label className="label mt-5 block" htmlFor="ob-step">Der kleinste erste Schritt</label>
          <input id="ob-step" className="input" value={goalStep} onChange={(e) => setGoalStep(e.target.value)} maxLength={120} placeholder="z. B. Lebenslauf öffnen" autoComplete="off" />
          <p className="mt-2 px-1 text-[13px] leading-snug text-muted">Er steht dann auf deiner Liste. Weitere Schritte ergänzt du, wenn du so weit bist.</p>
          {focusCats.length > 1 && (
            <div className="mt-5">
              <span className="label">Gehört zu</span>
              <div className="flex flex-wrap gap-2">
                {focusCats.map((c) => <button key={c.id} aria-pressed={goalCat === c.id} onClick={() => setGoalCatPick(c.id)} className={`date-chip ${goalCat === c.id ? 'date-chip-on' : 'date-chip-off'}`}>{c.name}</button>)}
              </div>
            </div>
          )}
        </>,
        <div className="space-y-2">
          <button className="btn-primary w-full" disabled={!hasGoal} onClick={next}>Weiter</button>
          <button className="w-full py-2 text-[15px] font-semibold text-accent" onClick={() => { setGoalTitle(''); setGoalStep(''); next() }}>Später festlegen</button>
        </div>,
      )

    case 'starters':
      return shell(
        <>
          <Title sub="Klein anfangen gewinnt. Alles lässt sich später ändern.">Deine ersten Schritte</Title>
          <div className="space-y-5">
            {focusCats.map((c) => (
              <section key={c.id}>
                <h2 className="label flex items-center gap-2"><span className="h-2 w-2 rounded-full" style={{ background: c.color }} />{c.name}</h2>
                <div className="glass divide-y divide-hairline overflow-hidden rounded-[22px]">
                  {startersFor(c.name).map((s) => {
                    const key = starterKey(c.id, s)
                    const on = pickedSet.has(key)
                    const full = !on && pickCount >= MAX_STARTERS
                    return (
                      <button
                        key={key}
                        aria-pressed={on}
                        disabled={full}
                        onClick={() => { const n = new Set(pickedSet); if (on) n.delete(key); else n.add(key); setPicked(n) }}
                        className="flex w-full items-center gap-3 px-4 py-3 text-left disabled:opacity-40"
                      >
                        <span className={`grid h-6 w-6 shrink-0 place-items-center rounded-full border-2 transition ${on ? 'border-transparent text-white' : 'border-fill-strong'}`} style={on ? { background: c.color } : undefined}>
                          {on && <Check size={14} strokeWidth={3} />}
                        </span>
                        <span className="flex-1">
                          <span className="block text-[16px] leading-snug">{s.title}</span>
                          <span className="text-[13px] text-muted">{describeRecurrence({ recurrence: s.recurrence, weekdays: s.weekdays ?? [] })}</span>
                        </span>
                        <span className="text-[13px] font-semibold text-xp">+{XP_BY_DIFFICULTY[s.difficulty]}</span>
                      </button>
                    )
                  })}
                  {(() => {
                    const r = routineFor(c)
                    if (!r) return null
                    const on = routinePicks.has(r.id)
                    return (
                      <button aria-pressed={on} disabled={!on && pickCount >= MAX_STARTERS} className="flex w-full items-center gap-3 px-4 py-3 text-left disabled:opacity-40"
                        onClick={() => { const n = new Set(routinePicks); if (on) n.delete(r.id); else n.add(r.id); setRoutinePicks(n) }}>
                        <span className={`grid h-6 w-6 shrink-0 place-items-center rounded-full border-2 transition ${on ? 'border-transparent text-white' : 'border-fill-strong'}`} style={on ? { background: c.color } : undefined}>{on && <Check size={14} strokeWidth={3} />}</span>
                        <span className="flex-1">
                          <span className="block text-[16px] leading-snug">{r.title}</span>
                          <span className="inline-flex items-center gap-1 text-[13px] text-muted"><Play size={10} fill="currentColor" />Geführte Routine · {formatMinutes(r.duration_min ?? 5)} · {describeRecurrence(r)}</span>
                        </span>
                      </button>
                    )
                  })()}
                </div>
              </section>
            ))}
          </div>
          <p className="mt-3 px-1 text-[13px] text-muted">Höchstens {MAX_STARTERS} zum Start. Weniger ist hier mehr.</p>
        </>,
        <button className="btn-primary w-full" disabled={pickCount === 0 || saving} onClick={saveStarters}>
          {saving ? 'Einen Moment …' : `${pickCount} übernehmen`}
        </button>,
      )

    case 'first':
      return shell(
        <>
          <Title sub="Hak ab, was du heute schon geschafft hast. Oder mach jetzt gleich die kleinste Sache.">
            Schon etwas erledigt?
          </Title>
          {tasks.isLoading ? <div className="glass h-40 animate-pulse rounded-[22px]" /> : (
            <TaskList>
              {firstTasks.map((t) => {
                const cat = categories.find((c) => c.id === t.category_id)
                const done = doneIds.has(t.id)
                return (
                  <TaskRow
                    key={t.id}
                    task={t}
                    done={done}
                    context={cat ? { label: cat.name, color: cat.color } : null}
                    disabled={toggler.pending}
                    onToggle={async () => {
                      const ok = await toggler.toggle(t, todayKey, done)
                      if (ok) setDoneIds((s) => { const n = new Set(s); if (done) n.delete(t.id); else n.add(t.id); return n })
                      return ok
                    }}
                  />
                )
              })}
            </TaskList>
          )}
        </>,
        <button className={doneIds.size ? 'btn-primary w-full' : 'btn-ghost w-full'} onClick={() => (withReminders ? next() : onFinish())}>
          {doneIds.size ? 'Weiter' : 'Später erledigen'}
        </button>,
      )

    case 'reminders':
      return shell(
        <>
          <Title sub="Eine kurze Nachricht zur richtigen Zeit macht den Unterschied. Kein Druck, keine Schuld.">
            Soll ich dich erinnern?
          </Title>
          <ReminderSetup onEnabled={() => setTimeout(onFinish, 900)} />
        </>,
        <button className="btn-ghost w-full" onClick={onFinish}>Weiter zur App</button>,
      )
  }
}
