import { useState } from 'react'
import { Check, ChevronDown } from 'lucide-react'
import { formatTime } from '../lib/dayplan'
import type { Place, TodayItem } from '../lib/focus'
import { useSnoozeTask } from '../lib/queries'
import { snoozeOptions } from '../lib/schedule'
import { friendlyError } from '../lib/errors'
import { useToast } from './Toast'

const WORDS = ['', 'Eine', 'Zwei', 'Drei', 'Vier', 'Fünf']
const things = (n: number) => `${WORDS[n] ?? n} ${n === 1 ? 'Sache' : 'Sachen'}`

/** Ein Punkt je Sache, die gerade dran ist. Erledigtes füllt sich. */
export function FocusDots({ total, done }: { total: number; done: number }) {
  return (
    <span role="img" aria-label={`${done} von ${total} geschafft`} className="flex items-center gap-1.5">
      {Array.from({ length: total }, (_, i) => (
        <span key={`${i}-${i < done}`} className={`h-2.5 w-2.5 rounded-full ${i < done ? 'animate-dot bg-positive' : 'bg-fill-strong'}`} />
      ))}
    </span>
  )
}

/** Eingeklappter Teil des Tages: zeigt, was drinsteckt, ohne danach zu rufen */
export function Fold({ title, items, children }: { title: string; items: TodayItem[]; children: React.ReactNode }) {
  const [open, setOpen] = useState(false)
  return (
    <section>
      <button onClick={() => setOpen((v) => !v)} aria-expanded={open} className={`flex w-full items-center gap-3 text-left ${open ? 'px-1 py-1' : 'card py-3.5 transition active:scale-[0.99]'}`}>
        <span className="min-w-0 flex-1">
          <span className={open ? 'section-title' : 'block text-[16px] font-semibold'}>{title}</span>
          {!open && <span className="block truncate text-[13px] text-muted">{items.map((x) => (x.slot ? `${formatTime(x.slot.start_min!)} ${x.task.title}` : x.task.title)).join(' · ')}</span>}
        </span>
        <span className="shrink-0 text-[14px] tabular-nums text-muted">{items.length}</span>
        <ChevronDown size={18} className={`shrink-0 text-muted transition ${open ? '' : '-rotate-90'}`} />
      </button>
      {open && <div className="animate-fade mt-3">{children}</div>}
    </section>
  )
}

/** Die Auswahl ist geschafft. Ob und wann es weitergeht, entscheidet die Person. */
export function FocusDone({ count, later, undated, next, now, onNext }: {
  count: number; later: TodayItem[]; undated: number; next: number; now: number; onNext: () => void
}) {
  const dayDone = later.length === 0 && undated > 0
  // Alles Übrige hat eine Uhrzeit und ist noch nicht dran
  const waiting = later.length > 0 && later.every((x) => x.slot && x.slot.start_min! > now + 60)
    ? [...later].sort((a, b) => a.slot!.start_min! - b.slot!.start_min!)[0] : null
  return (
    <div className="card animate-rise py-6 text-center">
      <div className="flex justify-center gap-1.5" aria-hidden>
        {Array.from({ length: Math.min(count, 5) }, (_, i) => (
          <span key={i} className="animate-dot grid h-7 w-7 place-items-center rounded-full bg-positive text-white" style={{ animationDelay: `${i * 90}ms` }}><Check size={16} strokeWidth={3.2} /></span>
        ))}
      </div>
      <p className="font-display mt-3 text-[22px] font-semibold leading-tight">{dayDone ? 'Für heute ist alles erledigt.' : `${things(count)} geschafft.`}</p>
      <p className="mx-auto mt-1 max-w-72 text-[14px] text-muted [overflow-wrap:anywhere]">
        {dayDone ? 'Ohne Termin liegt noch etwas bereit, falls du Lust hast.'
          : waiting ? `Weiter geht es um ${formatTime(waiting.slot!.start_min!)} mit „${waiting.task.title}“.`
          : 'Pause oder gleich weiter, wie du magst.'}
      </p>
      <button className={`${dayDone || waiting ? 'btn-ghost' : 'btn-primary'} mt-4`} onClick={onNext}>
        {waiting ? 'Schon jetzt anzeigen' : next === 1 ? 'Noch eine Sache' : `Die nächsten ${WORDS[next]?.toLowerCase() ?? next}`}
      </button>
    </div>
  )
}

/** Den Tag sortieren: was jetzt, was später, was heute nicht. Gespeichert wird erst mit „Fertig“. */
export function SortDaySheet({ items, focusIds, today, groupName, onSave }: {
  items: TodayItem[]; focusIds: string[]; today: Date; groupName: (id: string) => string | undefined; onSave: (now: string[], later: string[]) => void
}) {
  const toast = useToast()
  const snooze = useSnoozeTask()
  const [places, setPlaces] = useState<Record<string, Place>>({})
  const [busy, setBusy] = useState(false)
  const before = (x: TodayItem): Place => (focusIds.includes(x.task.id) ? 'now' : 'later')
  const placeOf = (x: TodayItem) => places[x.task.id] ?? before(x)

  async function save() {
    const off = items.filter((x) => placeOf(x) === 'off')
    setBusy(true)
    try {
      for (const { task } of off) await snooze.mutateAsync({ id: task.id, patch: snoozeOptions(task, today)[0].patch })
    } catch (err) {
      toast(friendlyError(err), 'error')
      setBusy(false)
      return
    }
    if (off.length) toast(`${things(off.length)} aus dem Tag genommen`)
    onSave(items.filter((x) => placeOf(x) === 'now').map((x) => x.task.id), items.filter((x) => placeOf(x) === 'later' && before(x) === 'now').map((x) => x.task.id))
  }

  return (
    <div>
      <p className="-mt-2 mb-3 text-center text-[14px] text-muted">Was nimmst du dir jetzt vor, was darf warten?</p>
      <ul className="divide-y divide-hairline">
        {items.map((x) => {
          const place = placeOf(x)
          const skip = snoozeOptions(x.task, today)[0].label
          const options: [Place, string][] = [['now', 'Jetzt'], ['later', 'Später'], ['off', skip === 'Morgen' ? 'Morgen' : 'Auslassen']]
          const group = x.task.group_id ? groupName(x.task.group_id) : undefined
          return (
            <li key={x.task.id} className="py-3">
              <p className="mb-2 flex items-baseline gap-2 px-1">
                <span className="min-w-0 truncate text-[16px] font-medium">{x.task.title}</span>
                {x.slot && <span className="shrink-0 text-[13px] tabular-nums text-muted">{formatTime(x.slot.start_min!)}</span>}
              </p>
              <div role="group" aria-label={x.task.title} className="segmented grid-cols-3">
                {options.map(([value, label]) => (
                  <button key={value} type="button" aria-pressed={place === value} disabled={busy} className={`segment py-2 ${place === value ? 'segment-on' : ''}`}
                    onClick={() => setPlaces((p) => ({ ...p, [x.task.id]: value }))}>{label}</button>
                ))}
              </div>
              {place === 'off' && group && <p className="mt-1.5 px-1 text-[13px] text-muted">Gilt für alle in „{group}“.</p>}
            </li>
          )
        })}
      </ul>
      <button className="btn-primary sticky bottom-0 mt-4 w-full py-3.5 text-[17px]" disabled={busy} onClick={save}>Fertig</button>
    </div>
  )
}
