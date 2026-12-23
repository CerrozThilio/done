import { useMemo, useState } from 'react'
import { Link, useSearchParams } from 'react-router-dom'
import { CalendarDays, Check, ChevronLeft, ChevronRight } from 'lucide-react'
import { useAuth } from '../lib/auth'
import { useAllMembers, useAssignTask, useCategories, useCompletionsSince, useDoneOneOffIds, useGroupReview, useGroups, useSaveWeekReview, useTasks, useTaskTitles, useThanks, useWeekReviews } from '../lib/queries'
import { formatAmount, useGoals } from '../lib/goals'
import { addDays, describeRecurrence, formatDueDate, fromDateKey, startOfWeek, toDateKey } from '../lib/schedule'
import { weekLabel } from '../lib/week'
import { FEELING_FACES, FEELING_WORDS } from '../lib/areas'
import { friendlyError } from '../lib/errors'
import { groupBy } from '../lib/group'
import type { Completion, Group } from '../lib/types'
import { FaceScale, WeekRing } from '../components/AreaBits'
import { ThanksButton } from '../components/ThanksButton'
import { useToast } from '../components/Toast'

/** Wochenrückblick: für mich oder mit einer Gruppe. Zeigt, was war, und bewertet nichts. */
export default function ReviewPage() {
  const uid = useAuth().session!.user.id
  const [params, setParams] = useSearchParams()
  const groups = useGroups()
  const thisWeek = toDateKey(startOfWeek(new Date()))
  const lastWeek = toDateKey(addDays(fromDateKey(thisWeek), -7))
  const week = params.get('woche') === lastWeek ? lastWeek : thisWeek
  const group = groups.data?.find((g) => g.id === params.get('gruppe')) ?? null
  const monday = fromDateKey(week)
  const lastDay = toDateKey(addDays(monday, 6))
  const completions = useCompletionsSince(lastWeek)
  const inWeek = useMemo(() => (completions.data ?? []).filter((c) => c.completed_on >= week && c.completed_on <= lastDay), [completions.data, week, lastDay])

  function set(key: string, value: string | null) {
    const next = new URLSearchParams(params)
    if (value) next.set(key, value); else next.delete(key)
    setParams(next, { replace: true })
  }

  return (
    <div className="space-y-5">
      <header className="pt-2">
        <Link to={group ? `/gruppen/${group.id}` : '/'} className="-ml-1.5 inline-flex items-center gap-0.5 text-[17px] text-accent"><ChevronLeft size={24} />{group?.name ?? 'Heute'}</Link>
        <h1 className="large-title mt-2">{group ? 'Unsere Woche' : 'Deine Woche'}</h1>
        <div className="mt-1.5 flex items-center gap-2">
          <button className="btn-icon h-8 w-8" aria-label="Letzte Woche" disabled={week === lastWeek} onClick={() => set('woche', lastWeek)} style={{ opacity: week === lastWeek ? 0.35 : 1 }}><ChevronLeft size={16} /></button>
          <span className="text-[15px] text-muted">{weekLabel(monday)}</span>
          <button className="btn-icon h-8 w-8" aria-label="Diese Woche" disabled={week === thisWeek} onClick={() => set('woche', null)} style={{ opacity: week === thisWeek ? 0.35 : 1 }}><ChevronRight size={16} /></button>
        </div>
      </header>

      {(groups.data?.length ?? 0) > 0 && (
        <div className="-mx-4 flex gap-2 overflow-x-auto px-4 [scrollbar-width:none]">
          <button aria-pressed={!group} onClick={() => set('gruppe', null)} className={`date-chip shrink-0 ${!group ? 'date-chip-on' : 'date-chip-off'}`}>Für mich</button>
          {groups.data!.map((g) => (
            <button key={g.id} aria-pressed={group?.id === g.id} onClick={() => set('gruppe', g.id)} className={`date-chip shrink-0 ${group?.id === g.id ? 'date-chip-on' : 'date-chip-off'}`}>{g.name}</button>
          ))}
        </div>
      )}

      {completions.isPending ? <div className="glass h-60 animate-pulse rounded-[22px]" />
        : group ? <GroupWeek key={group.id + week} group={group} week={week} completions={inWeek.filter((c) => c.group_id === group.id)} uid={uid} />
        : <MyWeek key={week} week={week} lastDay={lastDay} completions={inWeek.filter((c) => c.user_id === uid)} />}
    </div>
  )
}

function Block({ title, sub, children }: { title: string; sub?: string; children: React.ReactNode }) {
  return (
    <section className="card">
      <h2 className="font-display text-[21px] font-semibold leading-tight">{title}</h2>
      {sub && <p className="mt-0.5 text-[14px] leading-snug text-muted">{sub}</p>}
      <div className="mt-3.5">{children}</div>
    </section>
  )
}

function MyWeek({ week, lastDay, completions }: { week: string; lastDay: string; completions: Completion[] }) {
  const categories = useCategories()
  const goals = useGoals()
  const titles = useTaskTitles(completions.map((c) => c.task_id))
  const reviews = useWeekReviews()
  const save = useSaveWeekReview()
  const toast = useToast()
  const saved = reviews.data?.find((r) => r.week === week)
  const [face, setFace] = useState<number | null>(null)
  const [note, setNote] = useState<string | null>(null)
  const score = face ?? saved?.score ?? null
  const text = note ?? saved?.note ?? ''
  const dirty = (face != null && face !== saved?.score) || (note != null && note.trim() !== (saved?.note ?? ''))

  const days = new Set(completions.map((c) => c.completed_on)).size
  const areas = (categories.data ?? [])
    .map((c) => ({ c, n: completions.filter((x) => x.category_id === c.id).length }))
    .filter((x) => x.n > 0 || x.c.weekly_target)
    .sort((a, b) => b.n - a.n)
  const big = [...new Map(completions.filter((c) => titles.data?.get(c.task_id)?.difficulty === 'hard').map((c) => [c.task_id, titles.data!.get(c.task_id)!.title])).values()].slice(0, 5)
  const goalSteps = (goals.data ?? []).flatMap((g) => {
    const mine = g.entries.filter((e) => e.entry_date >= week && e.entry_date <= lastDay)
    if (!mine.length) return []
    return [{ g, text: g.kind === 'sum' ? `+${formatAmount(mine.reduce((s, e) => s + e.value, 0), g.unit)}` : formatAmount(mine[0].value, g.unit) }]
  })

  async function onSave() {
    if (!score) return
    try { await save.mutateAsync({ week, score, note: text }); setFace(null); setNote(null); toast('Gemerkt. Nur für dich.') } catch (err) { toast(friendlyError(err), 'error') }
  }

  return (
    <>
      <Block title="Das war deine Woche">
        {completions.length === 0 ? <p className="text-[15px] text-muted">In dieser Woche ist nichts eingetragen. Auch das gehört dazu.</p> : (
          <>
            <p className="text-[16px] leading-snug"><b>{completions.length}</b> {completions.length === 1 ? 'Sache' : 'Sachen'} erledigt, an <b>{days}</b> {days === 1 ? 'Tag' : 'Tagen'}.</p>
            {big.length > 0 && (
              <div className="mt-3">
                <p className="text-[13px] font-medium text-muted">Die großen Brocken</p>
                <ul className="mt-1 space-y-1">{big.map((t) => <li key={t} className="flex gap-2 text-[15px]"><Check size={17} strokeWidth={3} className="mt-0.5 shrink-0 text-positive" /><span className="min-w-0 [overflow-wrap:anywhere]">{t}</span></li>)}</ul>
              </div>
            )}
          </>
        )}
      </Block>

      {areas.length > 0 && (
        <Block title="Deine Bereiche">
          <div className="space-y-2.5">
            {areas.map(({ c, n }) => (
              <Link key={c.id} to={`/fortschritt/bereich/${c.id}`} className="flex items-center gap-3">
                <WeekRing count={n} target={c.weekly_target ?? null} color={c.color} size={38} />
                <span className="min-w-0 flex-1 truncate text-[16px]">{c.name}</span>
                <span className="text-[14px] tabular-nums text-muted">{c.weekly_target ? `${n} von ${c.weekly_target}` : `${n}×`}</span>
              </Link>
            ))}
          </div>
        </Block>
      )}

      {goalSteps.length > 0 && (
        <Block title="Näher am Ziel">
          <div className="space-y-2">
            {goalSteps.map(({ g, text: t }) => <Link key={g.id} to={`/ziele/${g.id}`} className="flex justify-between gap-3 text-[16px]"><span className="min-w-0 truncate">{g.title}</span><span className="shrink-0 font-semibold tabular-nums">{t}</span></Link>)}
          </div>
        </Block>
      )}

      <Block title="Wie war sie für dich?" sub="Nur für dich, niemand sonst sieht das.">
        <FaceScale value={score} onChange={setFace} label="Wie war deine Woche?" />
        <textarea className="input mt-3 min-h-20" value={text} onChange={(e) => setNote(e.target.value)} maxLength={500} placeholder="Woran willst du dich erinnern? (optional)" aria-label="Notiz zur Woche" />
        <button className="btn-primary mt-3 w-full" onClick={onSave} disabled={!score || (!dirty && Boolean(saved)) || save.isPending}>{saved && !dirty ? 'Gemerkt' : 'Merken'}</button>
      </Block>

      {(reviews.data ?? []).some((r) => r.week !== week) && (
        <Block title="Frühere Wochen">
          <div className="space-y-3">
            {reviews.data!.filter((r) => r.week !== week).slice(0, 6).map((r) => (
              <div key={r.week} className="flex gap-3">
                <span className="text-[22px] leading-none" aria-label={FEELING_WORDS[r.score - 1]}>{FEELING_FACES[r.score - 1]}</span>
                <div className="min-w-0"><p className="text-[13px] text-muted">{weekLabel(fromDateKey(r.week))}</p>{r.note && <p className="text-[15px] leading-snug [overflow-wrap:anywhere]">{r.note}</p>}</div>
              </div>
            ))}
          </div>
        </Block>
      )}

      <Link to="/planen?ansicht=anstehend" className="btn-ghost w-full"><CalendarDays size={18} />Nächste Woche ansehen</Link>
    </>
  )
}

function GroupWeek({ group, week, completions, uid }: { group: Group; week: string; completions: Completion[]; uid: string }) {
  const members = useAllMembers()
  const titles = useTaskTitles(completions.map((c) => c.task_id))
  const thanks = useThanks(group.id)
  const review = useGroupReview(group.id, week)
  const save = useSaveWeekReview()
  const assign = useAssignTask()
  const tasks = useTasks()
  const doneOneOff = useDoneOneOffIds()
  const toast = useToast()
  const gm = (members.data ?? []).filter((m) => m.group_id === group.id)
  const nameOf = (id: string) => id === uid ? 'Du' : gm.find((m) => m.user_id === id)?.profiles?.display_name ?? 'Jemand'
  const home = group.kind === 'household' || group.kind === 'partner'
  const thankedByMe = new Set((thanks.data ?? []).filter((t) => t.from_user === uid).map((t) => t.completion_id))

  // Gleiches zusammenfassen: „Müll rausbringen · Lea 2×, Du“
  const rows = [...groupBy(completions, (c) => c.task_id)].map(([id, list]) => ({
    id, title: titles.data?.get(id)?.title ?? '…', list,
    who: [...groupBy(list, (c) => c.user_id)].map(([u, l]) => `${nameOf(u)}${l.length > 1 ? ` ${l.length}×` : ''}`).join(', '),
  })).sort((a, b) => b.list.length - a.list.length || a.title.localeCompare(b.title, 'de'))

  // Pro Aufgabe und Person ein Danke, für das jüngste Mal
  const toThank = rows.flatMap((r) => [...groupBy(r.list.filter((c) => c.user_id !== uid), (c) => c.user_id)].map(([u, l]) => {
    const latest = l.find((c) => thankedByMe.has(c.id)) ?? [...l].sort((a, b) => b.completed_on.localeCompare(a.completed_on))[0]
    return { key: r.id + u, title: r.title, name: nameOf(u), completion: latest }
  }))
  const plan = (tasks.data ?? []).filter((t) => t.group_id === group.id && !(t.recurrence === 'none' && doneOneOff.data?.has(t.id)))
  const mine = review.data?.mine ?? null
  const waiting = gm.filter((m) => m.user_id !== uid && !review.data?.others.some((o) => o.user_id === m.user_id))

  return (
    <>
      <Block title="Das habt ihr geschafft" sub={completions.length ? `${completions.length} ${completions.length === 1 ? 'Sache' : 'Sachen'} zusammen.` : undefined}>
        {rows.length === 0 ? <p className="text-[15px] text-muted">In dieser Woche ist noch nichts eingetragen.</p> : (
          <ul className="space-y-2">
            {rows.map((r) => (
              <li key={r.id} className="flex items-baseline justify-between gap-3 text-[15px]">
                <span className="min-w-0 [overflow-wrap:anywhere]">{r.title}</span><span className="shrink-0 text-[13px] text-muted">{r.who}</span>
              </li>
            ))}
          </ul>
        )}
      </Block>

      {gm.length > 1 && (
        <Block title={home ? 'Wie fair hat es sich angefühlt?' : 'Wie hat es sich angefühlt?'} sub={mine ? undefined : 'Alle antworten für sich. Die Antworten der anderen siehst du erst nach deiner.'}>
          {mine == null ? (
            <FaceScale value={null} label="Gefühl zur gemeinsamen Woche" onChange={(f) => { if (!save.isPending) save.mutate({ week, score: f, groupId: group.id }, { onError: (e) => toast(friendlyError(e), 'error') }) }} />
          ) : (
            <div className="space-y-2">
              {[{ user_id: uid, score: mine }, ...review.data!.others].map((o) => (
                <p key={o.user_id} className="flex items-center gap-3 text-[16px]"><span className="text-[24px] leading-none">{FEELING_FACES[o.score - 1]}</span><span className="flex-1">{nameOf(o.user_id)}</span><span className="text-[14px] text-muted">{FEELING_WORDS[o.score - 1]}</span></p>
              ))}
              {waiting.length > 0 && <p className="text-[13px] text-muted">Noch offen: {waiting.map((m) => m.profiles?.display_name ?? 'Jemand').join(', ')}</p>}
            </div>
          )}
        </Block>
      )}

      {toThank.length > 0 && (
        <Block title="Danke sagen" sub="Wofür bist du diese Woche dankbar?">
          <div className="space-y-2.5">
            {toThank.map((t) => (
              <div key={t.key} className="flex items-center justify-between gap-3">
                <span className="min-w-0"><span className="block truncate text-[15px]">{t.title}</span><span className="text-[13px] text-muted">{t.name}</span></span>
                <ThanksButton completionId={t.completion.id} on={thankedByMe.has(t.completion.id)} name={t.name} />
              </div>
            ))}
          </div>
        </Block>
      )}

      {plan.length > 0 && (
        <Block title="Wer macht was?" sub="Für die nächste Zeit, jederzeit änderbar.">
          <div className="space-y-2.5">
            {plan.map((t) => (
              <label key={t.id} className="flex items-center justify-between gap-3">
                <span className="min-w-0"><span className="block truncate text-[15px]">{t.title}</span><span className="text-[13px] text-muted">{t.recurrence === 'none' && t.due_date ? formatDueDate(t.due_date) : describeRecurrence(t)}</span></span>
                <select className="max-w-[45%] shrink-0 rounded-lg bg-fill px-3 py-2 text-[15px] outline-none" value={t.assignee_id ?? ''} disabled={assign.isPending}
                  onChange={(e) => assign.mutate({ id: t.id, assigneeId: e.target.value || null }, { onError: (err) => toast(friendlyError(err), 'error') })}>
                  <option value="">Alle</option>
                  {gm.map((m) => <option key={m.user_id} value={m.user_id}>{nameOf(m.user_id)}</option>)}
                </select>
              </label>
            ))}
          </div>
        </Block>
      )}
    </>
  )
}
