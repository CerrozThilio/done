import { startTransition, useState } from 'react'
import { useNavigate } from 'react-router-dom'
import { Ambient } from '../components/Layout'
import { IconTile } from '../components/IconTile'
import { useToast } from '../components/Toast'
import { friendlyError } from '../lib/errors'
import { KIND_STYLE } from '../lib/groupStyle'
import { browserTimezone } from '../lib/push'
import { useCompleteOnboarding, useInvitePreview, useJoinGroup, useProfile } from '../lib/queries'

/** Aus dem Einladungslink direkt in die Gruppe. Neue Menschen nennen nur ihren Namen, alles andere kommt später. */
export default function InvitePage({ code, onDone }: { code: string; onDone: () => void }) {
  const preview = useInvitePreview(code)
  const profile = useProfile()
  const join = useJoinGroup()
  const complete = useCompleteOnboarding()
  const navigate = useNavigate()
  const toast = useToast()
  const [name, setName] = useState<string | null>(null)
  const isNew = Boolean(profile.data && !profile.data.onboarded_at)
  const displayName = name ?? profile.data?.display_name ?? ''
  const g = preview.data
  const busy = join.isPending || complete.isPending

  function leave(path: string) {
    // Beides im selben Übergang: sonst sieht der Router noch /einladung und leitet zu Heute um
    startTransition(() => { navigate(path, { replace: true }); onDone() })
  }

  async function onJoin() {
    try {
      const joined = await join.mutateAsync(code)
      if (isNew) await complete.mutateAsync({ displayName: displayName.trim(), ratings: [], focus: [], timezone: browserTimezone() })
      toast(`Willkommen in „${joined.name}“!`)
      leave(`/gruppen/${joined.id}`)
    } catch (err) { toast(friendlyError(err), 'error') }
  }

  const decline = () => leave('/')

  const others = g?.names ?? []
  const inviter = others.length === 0 ? null : others.length === 1 ? `${others[0]} ist schon da.` : others.length <= 3 ? `${others.slice(0, -1).join(', ')} und ${others.at(-1)} sind schon da.` : `${others.slice(0, 2).join(', ')} und ${others.length - 2} weitere sind schon da.`

  return (
    <div className="mx-auto flex min-h-dvh max-w-sm flex-col justify-center px-5 py-10">
      <Ambient />
      {preview.isPending || profile.isPending ? (
        <div className="mx-auto h-10 w-10 animate-spin rounded-full border-[3px] border-accent border-t-transparent" />
      ) : !g ? (
        <div className="text-center">
          <h1 className="font-display text-[28px] font-semibold leading-tight">{preview.isError ? 'Das hat gerade nicht geklappt' : 'Diese Einladung gilt nicht mehr'}</h1>
          <p className="mt-2 text-[16px] leading-snug text-muted">{preview.isError ? friendlyError(preview.error) : 'Der Code wurde erneuert oder es gibt die Gruppe nicht mehr. Lass dir einen neuen Link schicken.'}</p>
          {preview.isError && <button className="btn-primary mt-6 w-full" onClick={() => void preview.refetch()}>Nochmal versuchen</button>}
          <button className="btn-ghost mt-3 w-full" onClick={decline}>Weiter zu Done</button>
        </div>
      ) : (
        <div>
          <div className="flex flex-col items-center text-center">
            <IconTile icon={KIND_STYLE[g.kind].icon} color={KIND_STYLE[g.kind].color} size={64} />
            <p className="mt-5 text-[15px] text-muted">{g.member ? 'Du bist schon dabei' : 'Du bist eingeladen'}</p>
            <h1 className="font-display mt-1 text-[32px] font-semibold leading-[1.1] [overflow-wrap:anywhere]">{g.name}</h1>
            {inviter && !g.member && <p className="mt-2 text-[16px] text-muted">{inviter}</p>}
          </div>
          {isNew && !g.member && (
            <div className="mt-7">
              <label className="label" htmlFor="inv-name">Wie sollen dich die anderen sehen?</label>
              <input id="inv-name" className="input" value={displayName} onChange={(e) => setName(e.target.value)} maxLength={40} autoComplete="given-name" />
            </div>
          )}
          {g.member
            ? <button className="btn-primary mt-7 w-full py-3.5 text-[17px]" onClick={() => leave(`/gruppen/${g.group_id}`)}>Zur Gruppe</button>
            : <button className="btn-primary mt-7 w-full py-3.5 text-[17px]" onClick={onJoin} disabled={busy || !displayName.trim()}>{busy ? 'Einen Moment …' : 'Beitreten'}</button>}
          {!g.member && <button className="mt-2 w-full py-2 text-[15px] text-muted" onClick={decline} disabled={busy}>Jetzt nicht</button>}
          {!g.member && <p className="mt-4 text-center text-[13px] leading-snug text-muted">In der Gruppe sehen alle deinen Namen und was du dort erledigst. Alles andere bleibt privat.</p>}
        </div>
      )}
    </div>
  )
}
