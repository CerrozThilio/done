import { useState } from 'react'
import { Link, useNavigate } from 'react-router-dom'
import { ChevronRight, Plus, Ticket } from 'lucide-react'
import { useAllMembers, useCreateGroup, useGroups, useJoinGroup } from '../lib/queries'
import { GROUP_KIND_LABEL, type GroupKind } from '../lib/types'
import { Sheet } from '../components/Sheet'
import { useToast } from '../components/Toast'
import { friendlyError } from '../lib/errors'

const KIND_ICON: Record<GroupKind, string> = { household: '🏠', partner: '💞', friends: '🍻', team: '⚽' }

export default function GroupsPage() {
  const groups = useGroups()
  const members = useAllMembers()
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
    <div className="space-y-4">
      <header className="pt-2">
        <h1 className="text-2xl font-black">Gruppen</h1>
        <p className="text-muted">Haushalt, Partnerschaft, Freunde oder Team: gemeinsame Aufgaben, fair verteilt.</p>
      </header>

      <div className="grid grid-cols-2 gap-2">
        <button className="btn-primary" onClick={() => setMode('create')}><Plus size={18} />Neue Gruppe</button>
        <button className="btn-ghost" onClick={() => setMode('join')}><Ticket size={18} />Code eingeben</button>
      </div>

      {groups.isLoading ? (
        <div className="h-20 animate-pulse rounded-2xl bg-panel" />
      ) : (groups.data ?? []).length === 0 ? (
        <div className="card text-center text-sm text-muted">
          Noch keine Gruppe. Leg eine an und schick den Einladungscode an deine Mitbewohner*innen oder deine*n Partner*in.
        </div>
      ) : (
        <div className="space-y-2">
          {groups.data!.map((g) => {
            const count = (members.data ?? []).filter((m) => m.group_id === g.id).length
            return (
              <Link key={g.id} to={`/gruppen/${g.id}`} className="card flex items-center gap-3 hover:border-brand">
                <span className="text-3xl">{KIND_ICON[g.kind]}</span>
                <div className="flex-1">
                  <p className="font-bold">{g.name}</p>
                  <p className="text-sm text-muted">{GROUP_KIND_LABEL[g.kind]} · {count} {count === 1 ? 'Mitglied' : 'Mitglieder'}</p>
                </div>
                <ChevronRight className="text-muted" />
              </Link>
            )
          })}
        </div>
      )}

      <Sheet open={mode === 'create'} onClose={() => setMode(null)} title="Neue Gruppe">
        <form onSubmit={onCreate} className="space-y-4">
          <div>
            <label className="label" htmlFor="gname">Name</label>
            <input id="gname" className="input" value={name} onChange={(e) => setName(e.target.value)} placeholder="z. B. Unsere Wohnung" maxLength={40} required autoFocus />
          </div>
          <div>
            <span className="label">Art</span>
            <div className="grid grid-cols-2 gap-2">
              {(Object.keys(GROUP_KIND_LABEL) as GroupKind[]).map((k) => (
                <button type="button" key={k} onClick={() => setKind(k)} className={`rounded-xl border p-3 text-left text-sm ${kind === k ? 'border-brand bg-brand/20' : 'border-line bg-panel-2'}`}>
                  <span className="text-xl">{KIND_ICON[k]}</span><br />{GROUP_KIND_LABEL[k]}
                </button>
              ))}
            </div>
          </div>
          <button className="btn-primary w-full" disabled={create.isPending || !name.trim()}>Gruppe anlegen</button>
        </form>
      </Sheet>

      <Sheet open={mode === 'join'} onClose={() => setMode(null)} title="Gruppe beitreten">
        <form onSubmit={onJoin} className="space-y-4">
          <div>
            <label className="label" htmlFor="code">Einladungscode</label>
            <input id="code" className="input font-mono uppercase tracking-widest" value={code} onChange={(e) => setCode(e.target.value)} placeholder="AB12CD34" maxLength={8} required autoFocus />
          </div>
          <button className="btn-primary w-full" disabled={join.isPending || code.trim().length < 8}>Beitreten</button>
        </form>
      </Sheet>
    </div>
  )
}
