import { useEffect, useMemo } from 'react'
import { Link, useLocation, useSearchParams } from 'react-router-dom'
import { useAuth } from '../lib/auth'
import { useCategories, useCompletionsSince, useTotalXP } from '../lib/queries'
import { useProgress } from '../lib/progress'
import { toDateKey } from '../lib/schedule'
import { LevelCard } from '../components/LevelCard'
import { AreaWheel, type WheelMode } from '../components/AreaWheel'
import { FeelingCheck } from '../components/FeelingCheck'
import { useAreaLevels, useFeelings } from '../lib/areas'
import { ChevronRight, Sofa } from 'lucide-react'
import { GoalsView } from '../components/GoalsView'
import { StreakCard } from '../components/StreakCard'
import { Sheet } from '../components/Sheet'
import { AreasEditor } from '../components/AreasEditor'
import { Milestones, StatsView } from './StatsPage'

/** Alles zum Vorankommen an einem Ort: „Du“ für Rad, Level und Serie, „Ziele“ für Selbstgesetztes, „Statistik“ für Muster */
export default function FortschrittPage() {
  const [params, setParams] = useSearchParams()
  const view = params.get('ansicht') === 'statistik' ? 'stats' : params.get('ansicht') === 'ziele' ? 'goals' : 'me'
  const areasOpen = params.get('bereiche') === '1'
  const feelOpen = params.get('gefuehl') === '1'
  const categories = useCategories()

  function set(key: string, value: string | null) {
    const next = new URLSearchParams(params)
    if (value) next.set(key, value); else next.delete(key)
    setParams(next, { replace: true })
  }

  return (
    <div className="space-y-5">
      <header className="pt-3">
        <p className="text-[13px] font-semibold uppercase tracking-wide text-muted">Dein Weg</p>
        <h1 className="large-title">Fortschritt</h1>
      </header>

      <div className="segmented grid-cols-3" role="tablist" aria-label="Ansicht">
        <button role="tab" aria-selected={view === 'me'} onClick={() => set('ansicht', null)} className={`segment py-2 ${view === 'me' ? 'segment-on' : ''}`}>Du</button>
        <button role="tab" aria-selected={view === 'goals'} onClick={() => set('ansicht', 'ziele')} className={`segment py-2 ${view === 'goals' ? 'segment-on' : ''}`}>Ziele</button>
        <button role="tab" aria-selected={view === 'stats'} onClick={() => set('ansicht', 'statistik')} className={`segment py-2 ${view === 'stats' ? 'segment-on' : ''}`}>Statistik</button>
      </div>

      {view === 'me' ? <MeView wheel={params.get('rad') === 'stufe' ? 'level' : 'active'} onManage={() => set('bereiche', '1')} onFeelings={() => set('gefuehl', '1')} /> : view === 'goals' ? <GoalsView /> : <StatsView />}

      <Sheet open={areasOpen} onClose={() => set('bereiche', null)} title="Lebensbereiche">
        <AreasEditor />
      </Sheet>
      <Sheet open={feelOpen} onClose={() => set('gefuehl', null)} title="Gefühls-Check">
        <FeelingCheck categories={(categories.data ?? []).filter((c) => c.show_in_radar)} onDone={() => set('gefuehl', null)} />
      </Sheet>
    </div>
  )
}

function MeView({ wheel, onManage, onFeelings }: { wheel: WheelMode; onManage: () => void; onFeelings: () => void }) {
  const uid = useAuth().session!.user.id
  const todayKey = toDateKey(new Date())
  const from = useMemo(() => { const d = new Date(); d.setDate(d.getDate() - 30); return toDateKey(d) }, [])
  const categories = useCategories()
  const completions = useCompletionsSince(from)
  const totalXP = useTotalXP()
  const progress = useProgress()
  const levels = useAreaLevels()
  const feelings = useFeelings()
  const location = useLocation()
  const xpToday = (completions.data ?? []).filter((c) => c.user_id === uid && c.completed_on === todayKey).reduce((s, c) => s + c.xp, 0)

  useEffect(() => {
    if (location.hash && progress.data) document.getElementById(location.hash.slice(1))?.scrollIntoView({ behavior: 'smooth', block: 'start' })
  }, [location.hash, progress.data])

  return (
    <div className="space-y-5">
      <AreaWheel start={wheel} categories={categories.data ?? []} levels={levels.data ?? []} feelings={feelings.data ?? new Map()} completions={completions.data ?? []} userId={uid} onManage={onManage} onFeelings={onFeelings} />
      <Link to="/rueckblick" className="card flex items-center gap-3 py-3.5 transition active:scale-[0.99]">
        <Sofa size={22} className="shrink-0 text-accent" />
        <div className="min-w-0 flex-1"><p className="text-[16px] font-semibold">Wochenrückblick</p><p className="text-[13px] text-muted">Was war, was bleibt</p></div>
        <ChevronRight size={18} className="shrink-0 text-muted" />
      </Link>
      <Link to="/fortschritt/level" aria-label="Level im Detail" className="block transition active:scale-[0.99]"><LevelCard totalXP={totalXP.data ?? 0} xpToday={xpToday} /></Link>
      <StreakCard progress={progress.data} />
      <Milestones />
    </div>
  )
}
