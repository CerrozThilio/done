import { useState } from 'react'
import { Link, useNavigate } from 'react-router-dom'
import { ChevronRight, Plus, Ticket } from 'lucide-react'
import { KIND_STYLE } from '../lib/groupStyle'
import { IconTile } from '../components/IconTile'
import { useAllMembers, useCompletionsSince, useCreateGroup, useDoneOneOffIds, useGroups, useJoinGroup, useTasks } from '../lib/queries'
import { useAuth } from '../lib/auth'
import { groupToday } from '../lib/plan'
import { addDays, toDateKey } from '../lib/schedule'
import { GROUP_KIND_LABEL, type GroupKind } from '../lib/types'
import { Sheet } from '../components/Sheet'
import { useToast } from '../components/Toast'
import { friendlyError } from '../lib/errors'


export default function GroupsPage() {
  const groups = useGroups()
  const members = useAllMembers()
  const uid = useAuth().session!.user.id
  const tasks = useTasks()
  const todays = useCompletionsSince(toDateKey(addDays(new Date(), -7)))
  const doneOneOff = useDoneOneOffIds()
  const create = useCreateGroup()
  const join = useJoinGroup()
  const toast = useToast()
  const navigate = useNavigate()
  const [mode, setMode] = useState<'create' | 'join' | null>(null)
  const [name, setName] = useState('')
  const [kind, setKind] = useState<GroupKind>('household')
  const [code, setCode] = useState('')

  async function onCreate(e: React.FormEvent) {
    e.preventDefault()
    try {
      const g = await create.mutateAsync({ name: name.trim(), kind })
      setMode(null); setName('')
      navigate(`/gruppen/${g.id}`)
    } catch (err) { toast(friendlyError(err), 'error') }
  }

  async function onJoin(e: React.FormEvent) {
    e.preventDefault()
    try {
      const g = await join.mutateAsync(code)
      setMode(null); setCode('')
      toast(`Willkommen in „${g.name}“!`)
      navigate(`/gruppen/${g.id}`)
    } catch (err) { toast(friendlyError(err), 'error') }
  }

  return (
    <div className="space-y-5">
      <header className="pt-3">
        <h1 className="large-title">Gemeinsam</h1>
        <p className="mt-1 text-[15px] text-muted">Deine Leute und was bei ihnen heute läuft.</p>
      </header>

      {groups.isLoading ? (
        <div className="glass h-20 animate-pulse rounded-[22px]" />
      ) : (groups.data ?? []).length === 0 ? (
        <div className="card py-6 text-center text-[15px] text-muted">
          Noch keine Gruppe. Leg eine an und lade per Link ein, mit wem du etwas teilst: Zuhause, Freundeskreis oder Team.
        </div>
      ) : (
        <div className="space-y-3">
          {groups.data!.map((g) => {
            const gm = (members.data ?? []).filter((m) => m.group_id === g.id)
            const st = groupToday(g.id, tasks.data ?? [], todays.data ?? [], uid, doneOneOff.data)
            const nameOf = (id: string) => gm.find((m) => m.user_id === id)?.profiles?.display_name ?? 'Jemand'
            const others = [...st.byOthers.entries()].sort((a, b) => b[1] - a[1])
            return (
              <Link key={g.id} to={`/gruppen/${g.id}`} className="card block transition active:scale-[0.99]">
                <div className="flex items-center gap-3">
                  <IconTile icon={KIND_STYLE[g.kind].icon} color={KIND_STYLE[g.kind].color} />
                  <div className="min-w-0 flex-1">
                    <p className="truncate text-[16px] font-semibold">{g.name}</p>
                    <p className="text-[13px] text-muted">
                      {GROUP_KIND_LABEL[g.kind]} · {st.due === 0 ? 'heute nichts fällig' : `heute ${st.done} von ${st.due} erledigt`}
                    </p>
                  </div>
                  <div className="flex shrink-0 pl-1.5" aria-label={`${gm.length} ${gm.length === 1 ? 'Mitglied' : 'Mitglieder'}`}>
                    {gm.slice(0, 4).map((m) => (
                      <span key={m.user_id} className="-ml-1.5 grid h-7 w-7 place-items-center rounded-full border-2 border-[var(--paper)] text-[11px] font-bold text-white"
                        style={{ background: m.user_id === uid ? 'var(--accent)' : KIND_STYLE[g.kind].color }}>
                        {(m.profiles?.display_name ?? '?').slice(0, 1).toUpperCase()}
                      </span>
                    ))}
                  </div>
                  <ChevronRight size={18} className="shrink-0 text-muted" />
                </div>
                {st.due > 0 && (
                  <div className="mt-3 h-1.5 overflow-hidden rounded-full bg-fill">
                    <div className="h-full rounded-full bg-positive transition-all duration-700" style={{ width: `${(st.done / st.due) * 100}%` }} />
                  </div>
                )}
                {others.length > 0 && (
                  <p className="mt-2.5 text-[13px] text-muted">
                    <span className="font-semibold text-fg">{nameOf(others[0][0])}</span> hat heute {others[0][1]} erledigt{others.length > 1 ? `, ${others.length - 1} weitere auch` : ''}.
                  </p>
                )}
              </Link>
            )
          })}
        </div>
      )}

      <div className="grid grid-cols-2 gap-2">
        <button className="btn-primary" onClick={() => setMode('create')}><Plus size={18} strokeWidth={2.5} />Neue Gruppe</button>
        <button className="btn-ghost" onClick={() => setMode('join')}><Ticket size={18} />Code eingeben</button>
      </div>

      <Sheet open={mode === 'create'} onClose={() => setMode(null)} title="Neue Gruppe">
        <form onSubmit={onCreate} className="space-y-5">
          <div>
            <label className="label" htmlFor="gname">Name</label>
            <input id="gname" className="input" value={name} onChange={(e) => setName(e.target.value)} placeholder="z. B. Unsere Wohnung" maxLength={40} required autoFocus />
          </div>
          <div>
            <span className="label">Art</span>
            <div className="grid grid-cols-2 gap-2">
              {(Object.keys(GROUP_KIND_LABEL) as GroupKind[]).map((k) => (
                <button type="button" key={k} onClick={() => setKind(k)} className={`flex items-center gap-2.5 rounded-2xl p-3 text-left text-[14px] font-medium transition ${kind === k ? 'bg-accent/12 ring-2 ring-accent' : 'bg-fill'}`}>
                  <IconTile icon={KIND_STYLE[k].icon} color={KIND_STYLE[k].color} size={30} />{GROUP_KIND_LABEL[k]}
                </button>
              ))}
            </div>
          </div>
          <button className="btn-primary w-full" disabled={create.isPending || !name.trim()}>Gruppe anlegen</button>
          <p className="px-1 text-center text-[13px] leading-snug text-muted">In der Gruppe sehen alle deinen Namen und was du erledigst.</p>
        </form>
      </Sheet>

      <Sheet open={mode === 'join'} onClose={() => setMode(null)} title="Gruppe beitreten">
        <form onSubmit={onJoin} className="space-y-5">
          <div>
            <label className="label" htmlFor="code">Einladungscode</label>
            <input id="code" className="input text-center font-mono text-[22px] uppercase tracking-[0.3em]" value={code} onChange={(e) => setCode(e.target.value.replace(/\s/g, '').toUpperCase().slice(0, 8))} placeholder="AB12CD34" required autoFocus />
          </div>
          <button className="btn-primary w-full" disabled={join.isPending || code.trim().length < 8}>Beitreten</button>
          <p className="px-1 text-center text-[13px] leading-snug text-muted">In der Gruppe sehen alle deinen Namen und was du erledigst.</p>
        </form>
      </Sheet>
    </div>
  )
}
