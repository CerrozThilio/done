import { useMemo, useState, type ReactNode } from 'react'
import { Link, useNavigate, useSearchParams } from 'react-router-dom'
import { Check, ChevronRight, ExternalLink, Clock, ListPlus, Play, Repeat, Search, Target, TrendingUp, Users, X } from 'lucide-react'
import { useAdoptTemplate, useCategories, useCompletionsSince, useGroups, useProfile, useRoutines, useRoutineTemplates, useTasks } from '../lib/queries'
import { AREAS, areaColor, byConcern, formatMinutes, iconFor, isPlan, mix, searchTemplates } from '../lib/library'
import { describeRecurrence } from '../lib/schedule'
import { XP_BY_DIFFICULTY } from '../lib/xp'
import { routineXP } from '../lib/library'
import { useGoalMutations } from '../lib/goals'
import { Sheet } from '../components/Sheet'
import { useToast } from '../components/Toast'
import { friendlyError } from '../lib/errors'
import type { RoutineTemplate } from '../lib/types'
import { useAuth } from '../lib/auth'
import { hasHistory, quietestArea, radarPoints } from '../lib/plan'
import { focusFirst, useFocusAreas } from '../lib/focusAreas'
import { FocusSheet } from '../components/FocusSheet'
import { daysForFrequency, fromDateKey, toDateKey } from '../lib/schedule'
import { WeekdayPicker } from '../components/RhythmPicker'

type Kind = 'routine' | 'plan' | 'pack'
const KINDS: { key: Kind; label: string; hint: string | null }[] = [
  { key: 'routine', label: 'Routinen', hint: null },
  { key: 'plan', label: 'Zielpläne', hint: 'Größere Vorhaben, schon in Schritte zerlegt. Auf Heute steht immer nur der nächste.' },
  { key: 'pack', label: 'Pakete', hint: 'Fertige Aufgaben-Sets für dich oder für eine Gruppe, zum Beispiel deine WG.' },
]
const kindOf = (t: RoutineTemplate): Kind => (t.kind === 'routine' ? 'routine' : isPlan(t) ? 'plan' : 'pack')
const TIMES = [5, 15, 30]
/** So viele Karten je Reihe in der Übersicht, so viele Zeilen je Anliegen, bevor eingeklappt wird */
const ROW = 8
const FOLD = 4

/** Kalenderwoche als Index: jede Woche eine andere Routine im Rampenlicht */
function weekIndex(n = Infinity) {
  const d = new Date()
  const start = new Date(d.getFullYear(), 0, 1)
  return Math.floor((d.getTime() - start.getTime()) / (7 * 864e5)) % Math.max(1, n)
}

export default function DiscoverPage() {
  const templates = useRoutineTemplates()
  const routines = useRoutines()
  const tasks = useTasks()
  const navigate = useNavigate()
  const [params, setParams] = useSearchParams()
  const [kind, setKind] = useState<Kind>(() => (params.get('art') === 'plan' ? 'plan' : 'routine'))
  const [query, setQuery] = useState('')
  const [maxMin, setMaxMin] = useState<number | null>(null)
  const [area, setAreaOnly] = useState<string | null>(() => params.get('bereich'))
  // Innerhalb eines Bereichs: Art und Anliegen eingrenzen
  const [areaKind, setAreaKind] = useState<Kind | null>(null)
  const [concern, setConcern] = useState<string | null>(null)
  const [unfolded, setUnfolded] = useState<ReadonlySet<string>>(new Set())
  const setArea = (a: string | null) => { setAreaOnly(a); setAreaKind(null); setConcern(null); setUnfolded(new Set()) }
  const uid = useAuth().session!.user.id
  const categories = useCategories()
  const profile = useProfile()
  const since = useMemo(() => { const d = new Date(); d.setDate(d.getDate() - 30); return toDateKey(d) }, [])
  const completions = useCompletionsSince(since)
  const focus = useFocusAreas()
  const [focusOpen, setFocusOpen] = useState(false)
  const inFocus = (name: string | null) => focus.some((c) => c.name === name)
  const areas = focusFirst(AREAS, (a) => inFocus(a.name))
  const [picked, setSelected] = useState<RoutineTemplate | null>(null)

  // Übernommene Vorlage -> meine aktive Routine
  const ownedByTemplate = useMemo(() => {
    const active = new Set((tasks.data ?? []).map((t) => t.routine_id).filter(Boolean))
    return new Map((routines.data ?? []).filter((r) => r.template_id && active.has(r.id)).map((r) => [r.template_id!, r.id]))
  }, [routines.data, tasks.data])

  const all = templates.data ?? []
  // Direktlink aus einem Ziel: /entdecken?vorlage=slug
  const linked = params.get('vorlage')
  const selected = picked ?? (linked ? all.find((t) => t.slug === linked) ?? null : null)
  const closeDetail = () => { setSelected(null); if (linked) setParams({}, { replace: true }) }
  const searching = query.trim().length > 1
  const ofKind = all.filter((t) => kindOf(t) === kind)
  // Suche und Bereich zeigen alles zusammen: Routinen, Zielpläne und Pakete
  const inTime = (t: RoutineTemplate) => !maxMin || (t.kind === 'routine' && (t.duration_min ?? 5) <= maxMin)
  const inArea = all.filter((t) => t.suggested_category === area)
  const areaList = inArea.filter((t) => (!areaKind || kindOf(t) === areaKind) && inTime(t))
  const list = searching ? searchTemplates(all, query)
    : area ? areaList.filter((t) => !concern || t.goal === concern)
    : ofKind.filter(inTime)
  const overview = !searching && !area && !maxMin
  // Die Routine der Woche kommt aus dem Fokus, wenn es einen gibt
  const stage = ofKind.some((t) => inFocus(t.suggested_category)) ? ofKind.filter((t) => inFocus(t.suggested_category)) : ofKind
  const featured = kind === 'routine' && overview && stage.length ? stage[weekIndex(stage.length)] : null
  const wanted = overview && kind !== 'pack' ? mix(ofKind.filter((t) => t.trend && t !== featured), 'suggested_category', 10, weekIndex()) : []
  const card = (t: RoutineTemplate) => <TemplateCard key={t.id} t={t} owned={ownedByTemplate.has(t.id)} onOpen={() => setSelected(t)} />

  // Passt zu deinem Rad: der leiseste Bereich der letzten 30 Tage, für den es Routinen gibt. Mit Fokus führt der durch die Seite.
  const quiet = useMemo(() => {
    if (focus.length || !hasHistory(completions.data ?? [], uid)) return null
    const pts = radarPoints(categories.data ?? [], completions.data ?? [], uid)
    if (!quietestArea(pts)) return null
    return [...pts].sort((a, b) => a.xp - b.xp).find((p) => all.some((t) => t.kind === 'routine' && t.suggested_category === p.name)) ?? null
  }, [categories.data, completions.data, uid, templates.data, focus]) // eslint-disable-line react-hooks/exhaustive-deps

  const areaRow = (a: (typeof AREAS)[number]) => {
    const items = mix(list.filter((t) => t.suggested_category === a.name && t !== featured), 'goal', ROW, weekIndex())
    return items.length > 0 && (
      <section key={a.name}>
        <div className="mb-2 flex items-baseline justify-between px-1">
          <h2 className="section-title">{a.name}</h2>
          <button className="text-[14px] font-semibold text-accent" aria-label={`Alles für ${a.name}`} onClick={() => { setArea(a.name); if (maxMin) setAreaKind('routine'); window.scrollTo({ top: 0 }) }}>Alle {all.filter((t) => t.suggested_category === a.name && inTime(t)).length}</button>
        </div>
        <CardRow>{items.map(card)}</CardRow>
      </section>
    )
  }

  return (
    <div className="space-y-5">
      <header className="pt-3">
        <h1 className="large-title">Entdecken</h1>
        <p className="mt-1 text-[15px] text-muted">Ausprobieren, übernehmen, anpassen. Für dich allein oder mit deinen Leuten.</p>
      </header>

      <label className="relative block">
        <Search size={18} className="pointer-events-none absolute left-3.5 top-1/2 -translate-y-1/2 text-muted" />
        <input className="input !pl-10 !pr-10" type="text" inputMode="search" enterKeyHint="search" value={query} onChange={(e) => setQuery(e.target.value)} placeholder="Was willst du erreichen?" aria-label="Entdecken durchsuchen" />
        {query && <button className="absolute right-1.5 top-1/2 grid h-9 w-9 -translate-y-1/2 place-items-center text-muted" aria-label="Suche leeren" onClick={() => setQuery('')}><X size={17} /></button>}
      </label>

      {overview && profile.data && categories.data && (
        <button onClick={() => setFocusOpen(true)} className="flex w-full items-center gap-2 px-1 text-left text-[15px]">
          <span className="min-w-0 flex-1 leading-snug">{focus.length ? <><span className="text-muted">Dein Fokus:</span> <span className="font-semibold">{focus.map((c) => c.name).join(', ')}</span></> : <span className="text-muted">Was ist dir gerade wichtig?</span>}</span>
          <span className="shrink-0 font-semibold text-accent">{focus.length ? 'Ändern' : 'Fokus wählen'}</span>
        </button>
      )}

      {quiet && overview && kind === 'routine' && (
        <button onClick={() => { setKind('routine'); setArea(quiet.name) }} className="card flex w-full items-center gap-3 py-3.5 text-left transition active:scale-[0.99]">
          <span className="h-3 w-3 shrink-0 rounded-full" style={{ background: areaColor(quiet.name) }} />
          <div className="min-w-0 flex-1">
            <p className="text-[12px] font-bold uppercase tracking-[0.1em] text-muted">Passt zu deinem Rad</p>
            <p className="text-[15px]"><span className="font-semibold">{quiet.name}</span> {quiet.xp === 0 ? 'kam zuletzt nicht vor.' : 'war zuletzt eher leise.'} Hier sind Ideen.</p>
          </div>
          <ChevronRight size={18} className="shrink-0 text-muted" />
        </button>
      )}

      {!searching && (
        <>
          <div className="-mx-4 flex gap-2 overflow-x-auto px-4 pb-1 [scrollbar-width:none]">
            <AreaChip label="Alle" active={!area} onClick={() => setArea(null)} />
            {areas.filter((a) => all.some((t) => t.suggested_category === a.name)).map((a) => (
              <AreaChip key={a.name} label={a.name} color={a.color} active={area === a.name} onClick={() => setArea(a.name)} />
            ))}
          </div>
          {!area ? (
            <div className="segmented grid-cols-3" role="tablist">
              {KINDS.map((k) => (
                <button key={k.key} role="tab" aria-selected={kind === k.key} onClick={() => { setKind(k.key); setMaxMin(null) }} className={`segment py-2 ${kind === k.key ? 'segment-on' : ''}`}>{k.label}</button>
              ))}
            </div>
          ) : (
            <>
              <div className="-mx-4 flex gap-2 overflow-x-auto px-4 [scrollbar-width:none]" role="group" aria-label="Anliegen">
                {byConcern(inArea).map(([c, items]) => <FilterChip key={c} label={c} count={items.length} active={concern === c} onClick={() => setConcern(concern === c ? null : c)} />)}
              </div>
              <div className="segmented" style={{ gridTemplateColumns: `repeat(${1 + KINDS.filter((k) => inArea.some((t) => kindOf(t) === k.key)).length}, 1fr)` }} role="group" aria-label="Art">
                <button aria-pressed={!areaKind} onClick={() => setAreaKind(null)} className={`segment py-2 ${!areaKind ? 'segment-on' : ''}`}>Alles</button>
                {KINDS.filter((k) => inArea.some((t) => kindOf(t) === k.key)).map((k) => (
                  <button key={k.key} aria-pressed={areaKind === k.key} onClick={() => { setAreaKind(k.key); if (k.key !== 'routine') setMaxMin(null) }} className={`segment py-2 ${areaKind === k.key ? 'segment-on' : ''}`}>{k.label}</button>
                ))}
              </div>
            </>
          )}
          {(area ? areaKind === 'routine' || maxMin : kind === 'routine') && (
            <div className="flex items-center gap-2 px-1 text-[13px] text-muted" role="group" aria-label="Dauer">
              <Clock size={14} />
              {TIMES.map((m) => (
                <button key={m} aria-pressed={maxMin === m} onClick={() => setMaxMin(maxMin === m ? null : m)}
                  className={`rounded-full px-3 py-1.5 font-semibold transition ${maxMin === m ? 'bg-accent text-white' : 'bg-fill text-fg'}`}>bis {m} Min</button>
              ))}
            </div>
          )}
        </>
      )}

      {templates.isLoading ? (
        <div className="glass h-60 animate-pulse rounded-[24px]" />
      ) : (
        <>
          {!searching && !area && KINDS.find((k) => k.key === kind)!.hint && <p className="px-1 text-[14px] leading-snug text-muted">{KINDS.find((k) => k.key === kind)!.hint}</p>}
          {featured && (
            <FeaturedCard t={featured} owned={ownedByTemplate.get(featured.id)} onOpen={() => setSelected(featured)}
              onPlay={() => navigate(ownedByTemplate.get(featured.id) ? `/spielen/${ownedByTemplate.get(featured.id)}` : `/probieren/${featured.slug}`)} />
          )}
          {list.length === 0 && <p className="card text-[15px] leading-snug text-muted">{searching ? 'Dazu gibt es noch nichts. Bau dir deine eigene Routine oder setz dir ein Ziel.' : 'Dazu passt gerade nichts. Nimm einen Filter heraus.'}</p>}
          {!area && !searching && kind !== 'pack' && areas.filter((a) => inFocus(a.name)).map(areaRow)}
          {wanted.length > 0 && (
            <section>
              <h2 className="section-title mb-2 flex items-center gap-2 px-1"><TrendingUp size={19} className="text-accent" />Viel gesucht</h2>
              <CardRow>{wanted.map(card)}</CardRow>
            </section>
          )}
          {area && !searching ? byConcern(list).map(([name, items]) => {
            // Eine einzelne Zeile hinter „anzeigen“ zu verstecken lohnt sich nicht
            const folded = !concern && !unfolded.has(name) && items.length > FOLD + 1
            return (
              <section key={name}>
                <h2 className="section-title mb-2 px-1">{name}</h2>
                <div className="glass divide-y divide-hairline overflow-hidden rounded-[22px]">
                  {(folded ? items.slice(0, FOLD) : items).map((t) => <TemplateRow key={t.id} t={t} owned={ownedByTemplate.has(t.id)} onOpen={() => setSelected(t)} />)}
                  {folded && <button className="w-full px-4 py-3.5 text-left text-[15px] font-semibold text-accent transition active:bg-fill" onClick={() => setUnfolded(new Set([...unfolded, name]))}>{items.length - FOLD} weitere anzeigen</button>}
                </div>
              </section>
            )
          }) : kind !== 'pack' && !searching ? areas.filter((a) => !inFocus(a.name)).map(areaRow) : <div className="grid grid-cols-2 gap-3">{focusFirst(list, (t) => !searching && inFocus(t.suggested_category)).map(card)}</div>}
          {(kind === 'routine' || searching) && (
            <Link to="/routine/neu" className="card flex items-center gap-3 py-3.5 transition active:scale-[0.99]">
              <ListPlus size={22} className="shrink-0 text-accent" />
              <div className="min-w-0 flex-1"><p className="text-[16px] font-semibold">Eigene Routine bauen</p><p className="text-[13px] text-muted">Deine Schritte, deine Reihenfolge</p></div>
              <ChevronRight size={18} className="shrink-0 text-muted" />
            </Link>
          )}
        </>
      )}

      <FocusSheet open={focusOpen} onClose={() => setFocusOpen(false)} />
      <Sheet open={Boolean(selected)} onClose={closeDetail} title={!selected || kindOf(selected) === 'routine' ? 'Routine' : kindOf(selected) === 'plan' ? 'Zielplan' : 'Paket'}>
        {selected && <TemplateDetail key={selected.id} t={selected} ownedRoutineId={ownedByTemplate.get(selected.id)} onDone={closeDetail} />}
      </Sheet>
    </div>
  )
}

function AreaChip({ label, color, active, onClick }: { label: string; color?: string; active: boolean; onClick: () => void }) {
  return (
    <button onClick={onClick} aria-pressed={active}
      className={`inline-flex shrink-0 items-center gap-1.5 rounded-full px-3.5 py-2 text-[14px] font-semibold transition active:scale-95 ${active ? 'bg-[var(--ink)] text-[var(--bg)]' : 'glass text-fg'}`}>
      {color && <span className="h-2 w-2 rounded-full" style={{ background: color }} />}{label}
    </button>
  )
}

function FilterChip({ label, count, active, onClick }: { label: string; count: number; active: boolean; onClick: () => void }) {
  return (
    <button onClick={onClick} aria-pressed={active}
      className={`shrink-0 rounded-full px-3 py-1.5 text-[13px] font-semibold transition active:scale-95 ${active ? 'bg-accent text-white' : 'bg-fill text-fg'}`}>
      {label} <span className={active ? 'text-white/80' : 'text-muted'}>{count}</span>
    </button>
  )
}

/** Waagerecht wischbare Reihe aus Karten */
function CardRow({ children }: { children: ReactNode }) {
  return <div className="-mx-4 flex snap-x scroll-px-4 gap-3 overflow-x-auto px-4 pb-3 [scrollbar-width:none] [&>*]:w-[168px] [&>*]:shrink-0 [&>*]:snap-start">{children}</div>
}

function meta(t: RoutineTemplate) {
  if (t.kind === 'pack') return isPlan(t) ? `Zielplan · ${t.routine_template_items.length} Schritte` : `Paket · ${t.routine_template_items.length} Aufgaben`
  return `${t.routine_template_items.length} Schritte · ${formatMinutes(t.duration_min ?? 5)}`
}

function FeaturedCard({ t, owned, onOpen, onPlay }: { t: RoutineTemplate; owned?: string; onOpen: () => void; onPlay: () => void }) {
  const color = areaColor(t.suggested_category)
  const Icon = iconFor(t.icon)
  return (
    <div className="overflow-hidden rounded-[26px] bg-[var(--paper)] shadow-[0_1px_2px_rgb(0_0_0/0.05),0_12px_32px_-16px_rgb(0_0_0/0.25)]">
      <button onClick={onOpen} className="relative block h-36 w-full overflow-hidden p-5 text-left" style={{ background: `linear-gradient(135deg, ${color}, ${color}cc)` }}>
        <Icon aria-hidden className="absolute -right-4 -top-4 text-white/25" size={150} strokeWidth={1.2} />
        <p className="text-[12px] font-bold uppercase tracking-[0.12em] text-white/85">Routine der Woche</p>
        <h2 className="font-display mt-1 text-[30px] font-semibold leading-tight text-white">{t.title}</h2>
        <p className="mt-0.5 text-[14px] font-medium text-white/85">{[t.goal, meta(t)].filter(Boolean).join(' · ')}</p>
      </button>
      <div className="p-4">
        <p className="text-[15px] leading-snug text-muted">{t.description}</p>
        <div className="mt-3.5 flex gap-2.5">
          <button onClick={onPlay} className="btn flex-1 bg-[var(--ink)] text-[var(--bg)]"><Play size={15} fill="currentColor" />{owned ? 'Starten' : 'Ausprobieren'}</button>
          <button onClick={onOpen} className="btn flex-1 bg-fill text-fg">{owned ? 'Details' : 'Übernehmen'}</button>
        </div>
      </div>
    </div>
  )
}

/** Volle Breite mit Beschreibung: in einem Bereich zählt, worum es genau geht */
function TemplateRow({ t, owned, onOpen }: { t: RoutineTemplate; owned: boolean; onOpen: () => void }) {
  const color = areaColor(t.suggested_category)
  const Icon = iconFor(t.icon)
  return (
    <button onClick={onOpen} className="flex w-full items-start gap-3 px-4 py-3.5 text-left transition active:bg-fill">
      <span className="grid h-11 w-11 shrink-0 place-items-center rounded-[14px]" style={{ background: `${color}1c`, color }}><Icon size={22} /></span>
      <span className="min-w-0 flex-1">
        <span className="block text-[16px] font-semibold leading-tight">{t.title}</span>
        <span className="mt-1 block text-[14px] leading-snug text-muted">{t.description}</span>
        <span className="mt-1.5 block text-[13px] font-medium text-muted">{t.kind === 'routine' ? `Routine · ${meta(t)}` : meta(t)}</span>
      </span>
      {owned ? <span className="mt-0.5 grid h-6 w-6 shrink-0 place-items-center rounded-full bg-positive text-white" aria-label="Übernommen"><Check size={14} strokeWidth={3} /></span>
        : <ChevronRight size={18} className="mt-0.5 shrink-0 text-muted" />}
    </button>
  )
}

function TemplateCard({ t, owned, onOpen }: { t: RoutineTemplate; owned: boolean; onOpen: () => void }) {
  const color = areaColor(t.suggested_category)
  const Icon = iconFor(t.icon)
  return (
    <button onClick={onOpen} className="relative flex flex-col overflow-hidden rounded-[22px] bg-[var(--paper)] text-left shadow-[0_1px_2px_rgb(0_0_0/0.05),0_8px_22px_-14px_rgb(0_0_0/0.22)] transition active:scale-[0.98]">
      <span className="relative block h-[76px] w-full overflow-hidden" style={{ background: `linear-gradient(140deg, ${color}38, ${color}14)`, color }}>
        <Icon aria-hidden className="absolute -bottom-5 -right-3 opacity-20" size={92} strokeWidth={1.3} />
        <Icon aria-hidden className="absolute left-3.5 top-3.5" size={26} strokeWidth={2} />
      </span>
      {owned && <span className="absolute right-3 top-3 grid h-6 w-6 place-items-center rounded-full bg-positive text-white" aria-label="Übernommen"><Check size={14} strokeWidth={3} /></span>}
      <span className="flex flex-1 flex-col p-3.5 pt-3">
        <span className="text-[16px] font-semibold leading-tight [hyphens:auto]" lang="de">{t.title}</span>
        {t.goal && <span className="mt-1 text-[12px] font-medium text-muted">{t.goal}</span>}
        <span className="mt-auto pt-2 text-[12px] text-muted">{meta(t)}</span>
      </span>
    </button>
  )
}

function TemplateDetail({ t, ownedRoutineId, onDone }: { t: RoutineTemplate; ownedRoutineId?: string; onDone: () => void }) {
  const navigate = useNavigate()
  const categories = useCategories()
  const groups = useGroups()
  const adopt = useAdoptTemplate()
  const tasks = useTasks()
  const toast = useToast()
  const color = areaColor(t.suggested_category)
  const Icon = iconFor(t.icon)
  const [picked, setCategoryId] = useState('')
  // Kategorien können nach dem Öffnen nachladen: Vorschlag dann ableiten statt einfrieren
  const categoryId = picked || (categories.data?.find((c) => c.name === t.suggested_category)?.id ?? categories.data?.[0]?.id ?? '')
  const [target, setTarget] = useState<string>('me') // 'me' oder Gruppen-ID
  const items = t.routine_template_items
  const isRoutine = t.kind === 'routine'
  const plan = isPlan(t)
  const { createSteps } = useGoalMutations()
  // Wie oft pro Woche: die Vorlage schlägt vor, die Person entscheidet
  const suggestedDays = t.recurrence === 'daily' ? [1, 2, 3, 4, 5, 6, 7] : t.weekdays
  const repeats = isRoutine && t.recurrence !== 'none'
  const [days, setDays] = useState(suggestedDays)

  /** Zielplan: ein Ziel in Schritten, die sich danach frei ändern lassen */
  async function onAdoptPlan() {
    const groupId = target !== 'me' ? target : null
    try {
      const id = await createSteps.mutateAsync({ title: t.title, steps: items.map((i) => i.title), notes: items.map((i) => i.instruction), categoryId: groupId ? null : categoryId, groupId })
      toast('Ziel angelegt. Pass die Schritte an, wie es für dich passt.')
      navigate(`/ziele/${id}`)
    } catch (err) { toast(friendlyError(err), 'error') }
  }

  async function onAdopt() {
    try {
      const groupId = !isRoutine && target !== 'me' ? target : null
      if (!isRoutine) {
        // Paket schon übernommen? Dann vor dem Duplizieren nachfragen
        const existing = new Set((tasks.data ?? []).filter((x) => (x.group_id ?? null) === groupId).map((x) => x.title.trim().toLowerCase()))
        if (items.length > 0 && items.every((i) => existing.has(i.title.trim().toLowerCase())) && !window.confirm('Das Paket hast du schon. Nochmal hinzufügen?')) return
      }
      const res = await adopt.mutateAsync({ templateId: t.id, categoryId: groupId ? null : categoryId, groupId, weekdays: repeats && days !== suggestedDays ? [...days].sort() : undefined })
      if (res.kind === 'routine') {
        toast('Routine übernommen. Sie steht ab jetzt in deinem Tag.')
      } else {
        const g = groups.data?.find((x) => x.id === groupId)
        toast(g ? `${res.count} Aufgaben für ${g.name} angelegt` : `${res.count} Aufgaben übernommen`)
      }
      onDone()
    } catch (err) { toast(friendlyError(err), 'error') }
  }

  return (
    <div className="space-y-5">
      <div className="flex flex-col items-center text-center">
        <span className="grid h-16 w-16 place-items-center rounded-[20px] text-white" style={{ background: color }}><Icon size={30} strokeWidth={2} /></span>
        <h3 className="font-display mt-3 text-[28px] font-semibold leading-tight">{t.title}</h3>
        <p className="mt-1 max-w-80 text-[15px] text-muted">{t.description}</p>
        <div className="mt-3 flex flex-wrap justify-center gap-x-3 gap-y-1 text-[13px] text-muted">
          <span className="inline-flex items-center gap-1"><span className="h-2 w-2 rounded-full" style={{ background: color }} />{t.suggested_category}</span>
          {isRoutine && <span className="inline-flex items-center gap-1"><Clock size={12} />ca. {formatMinutes(t.duration_min ?? 5)}</span>}
          {isRoutine && <span className="inline-flex items-center gap-1"><Repeat size={12} />{describeRecurrence(repeats && !ownedRoutineId && days.length ? { ...t, recurrence: days.length === 7 ? 'daily' : 'weekly', weekdays: [...days].sort() } : t)}</span>}
          {isRoutine && <span className="font-semibold text-xp">bis zu {routineXP(items.length, items.length)} XP</span>}
        </div>
      </div>

      {t.fit && (
        <div className="rounded-[18px] px-4 py-3" style={{ background: `${color}14` }}>
          <p className="text-[13px] font-semibold" style={{ color }}>Für wen</p>
          <p className="mt-0.5 text-[15px] leading-snug">{t.fit}</p>
        </div>
      )}

      <ol className="divide-y divide-hairline overflow-hidden rounded-[18px] bg-fill">
        {items.map((i, n) => (
          <li key={i.id} className="flex items-start gap-3 px-4 py-3">
            {(isRoutine || plan) && <span className="font-display mt-0.5 w-5 shrink-0 text-[15px] font-semibold" style={{ color }}>{n + 1}</span>}
            <div className="min-w-0 flex-1">
              <p className="text-[15px] font-medium">{i.title}</p>
              {t.kind === 'pack' && !plan && <p className="text-[13px] font-medium text-muted">{describeRecurrence(i)}</p>}
              {i.instruction && <p className="mt-0.5 text-[14px] leading-snug text-muted">{i.instruction}</p>}
            </div>
            {isRoutine
              ? i.duration_sec ? <span className="shrink-0 text-[13px] tabular-nums text-muted">{Math.floor(i.duration_sec / 60)}:{String(i.duration_sec % 60).padStart(2, '0')}</span> : null
              : <span className="shrink-0 text-[13px] font-semibold text-xp">+{XP_BY_DIFFICULTY[i.difficulty]}</span>}
          </li>
        ))}
      </ol>

      <Background t={t} />

      {ownedRoutineId ? (
        <button className="btn w-full py-3.5 text-white" style={{ background: color }} onClick={() => navigate(`/spielen/${ownedRoutineId}`)}>
          <Play size={16} fill="currentColor" />Jetzt starten
        </button>
      ) : (
        <>
          {!isRoutine && (groups.data?.length ?? 0) > 0 && (
            <div>
              <label className="label" htmlFor="ptarget">Für wen?</label>
              <select id="ptarget" className="input" value={target} onChange={(e) => setTarget(e.target.value)}>
                <option value="me">Nur für mich</option>
                {groups.data!.map((g) => <option key={g.id} value={g.id}>Gruppe: {g.name}</option>)}
              </select>
            </div>
          )}
          {repeats && (
            <div role="group" aria-labelledby="rfreq">
              <span className="label" id="rfreq">Wie oft pro Woche?</span>
              <div className="segmented grid-cols-5">
                {[1, 2, 3, 4, 7].map((n) => (
                  <button type="button" key={n} aria-pressed={days.length === n} onClick={() => setDays(daysForFrequency(n, suggestedDays))}
                    className={`segment px-1 ${days.length === n ? 'segment-on' : ''}`}>{n === 7 ? 'Täglich' : `${n}×`}</button>
                ))}
              </div>
              <WeekdayPicker value={days} onChange={setDays} />
            </div>
          )}
          {(isRoutine || target === 'me') && (
            <div>
              <label className="label" htmlFor="rcat">Zählt für</label>
              <select id="rcat" className="input" value={categoryId} onChange={(e) => setCategoryId(e.target.value)}>
                {(categories.data ?? []).map((c) => <option key={c.id} value={c.id}>{c.name}</option>)}
              </select>
            </div>
          )}
          <div className="flex gap-2.5">
            {isRoutine && (
              <button className="btn flex-1 bg-fill py-3.5 text-fg" onClick={() => navigate(`/probieren/${t.slug}`)}><Play size={15} fill="currentColor" />Ausprobieren</button>
            )}
            {plan ? (
              <button className="btn flex-1 py-3.5 text-white" style={{ background: color }} onClick={onAdoptPlan} disabled={createSteps.isPending || (!categoryId && target === 'me')}><Target size={16} />Als Ziel setzen</button>
            ) : <button className="btn flex-1 py-3.5 text-white" style={{ background: color }} onClick={onAdopt} disabled={adopt.isPending || (repeats && !days.length) || (!categoryId && target === 'me')}>
              {!isRoutine && target !== 'me' ? <><Users size={16} />Für Gruppe übernehmen</> : 'Übernehmen'}
            </button>}
          </div>
        </>
      )}
    </div>
  )
}

/** Kurzfassung, Begründung und Quellen: woher die Vorlage kommt und wann sie geprüft wurde */
function Background({ t }: { t: RoutineTemplate }) {
  const sources = t.sources ?? []
  if (!t.why && !t.short_version) return null
  return (
    <div className="space-y-4 px-1 text-[14px] leading-snug">
      {t.short_version && (
        <div><h4 className="text-[15px] font-semibold">Wenn es knapp ist</h4><p className="mt-0.5 text-muted">{t.short_version}</p></div>
      )}
      {t.trend && (
        <div><h4 className="flex items-center gap-1.5 text-[15px] font-semibold"><TrendingUp size={15} className="text-accent" />Viel gesucht</h4><p className="mt-0.5 text-muted">{t.trend}</p></div>
      )}
      {t.why && (
        <div>
          <h4 className="text-[15px] font-semibold">Warum so</h4>
          <p className="mt-0.5 text-muted">{t.why}</p>
          {t.basis && <p className="mt-1.5 text-muted">Grundlage: {t.basis}</p>}
          {sources.length > 0 && (
            <ul className="mt-1.5">
              {sources.map((s) => (
                <li key={s.url}><a href={s.url} target="_blank" rel="noreferrer" className="inline-flex items-start gap-1.5 py-1 font-medium text-accent"><ExternalLink size={14} className="mt-0.5 shrink-0" />{s.label}</a></li>
              ))}
            </ul>
          )}
          {t.checked_on && <p className="mt-1 text-[13px] text-muted">Geprüft im {fromDateKey(t.checked_on).toLocaleDateString('de-DE', { month: 'long', year: 'numeric' })}</p>}
        </div>
      )}
    </div>
  )
}
