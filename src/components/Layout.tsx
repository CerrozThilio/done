import { useState } from 'react'
import { Link, NavLink, Outlet, useLocation } from 'react-router-dom'
import { ChartNoAxesColumn, CircleCheckBig, Compass, Plus, UsersRound } from 'lucide-react'
import { Sheet } from './Sheet'
import { TaskForm } from './TaskForm'
import { useAllMembers, useCategories, useGroups } from '../lib/queries'
import { useCompactNav } from '../lib/useCompactNav'
import { useCalendarStatus } from '../lib/calendarSync'

const LEFT = [
  { to: '/', label: 'Heute', icon: CircleCheckBig, end: true },
  { to: '/fortschritt', label: 'Fortschritt', icon: ChartNoAxesColumn },
]
const RIGHT = [
  { to: '/gruppen', label: 'Gemeinsam', icon: UsersRound },
  { to: '/entdecken', label: 'Entdecken', icon: Compass },
]

export function Ambient() {
  return <div className="ambient" aria-hidden />
}

function Tab({ to, label, icon: Icon, end }: (typeof LEFT)[number]) {
  return (
    <NavLink
      to={to}
      end={end}
      className={({ isActive }) =>
        `tab flex flex-1 flex-col items-center justify-center rounded-full text-[10px] font-semibold ${isActive ? 'bg-fill text-accent' : 'text-fg/70'}`
      }
    >
      <Icon size={22} strokeWidth={2} />
      <span className="tab-label">{label}</span>
    </NavLink>
  )
}

export function Layout() {
  const [adding, setAdding] = useState(false)
  const { pathname } = useLocation()
  // Von Anfang an bekannt, damit Änderungen gleich in einen verbundenen Kalender gehen
  useCalendarStatus()
  const compact = useCompactNav(pathname)
  const groupId = pathname.match(/^\/gruppen\/([^/]+)/)?.[1] ?? null

  return (
    <div className="mx-auto min-h-full max-w-lg px-4 pb-[calc(7rem+env(safe-area-inset-bottom))] pt-[calc(env(safe-area-inset-top)+0.5rem)]">
      <Ambient />
      <main id="main"><Outlet /></main>
      <nav
        className="fixed inset-x-0 bottom-[calc(env(safe-area-inset-bottom)+12px)] z-40 mx-auto"
        data-compact={compact || undefined}
        aria-label="Hauptnavigation"
      >
        <div className="nav-bar glass-strong flex items-center gap-1 rounded-full">
          {LEFT.map((t) => <Tab key={t.to} {...t} />)}
          <button
            onClick={() => setAdding(true)}
            className="nav-plus mx-1 grid shrink-0 place-items-center rounded-full bg-accent text-white shadow-[0_8px_20px_-6px_rgb(0_122_255/0.6)] active:scale-95"
            aria-label="Neue Aufgabe"
          >
            <Plus size={26} strokeWidth={2.5} />
          </button>
          {RIGHT.map((t) => <Tab key={t.to} {...t} />)}
        </div>
      </nav>
      <QuickAdd open={adding} groupId={groupId} onClose={() => setAdding(false)} />
    </div>
  )
}

/** Der Plus-Knopf: von überall schnell etwas festhalten. In einer Gruppe ist die Gruppe vorausgewählt. */
function QuickAdd({ open, groupId, onClose }: { open: boolean; groupId: string | null; onClose: () => void }) {
  const categories = useCategories()
  const groups = useGroups()
  const members = useAllMembers()
  return (
    <Sheet open={open} onClose={onClose} title="Neue Aufgabe">
      <TaskForm
        key={groupId ?? 'solo'}
        categories={categories.data ?? []}
        groups={groups.data ?? []}
        members={members.data ?? []}
        defaultGroupId={groupId}
        onDone={onClose}
      />
      <Link to="/entdecken" onClick={onClose} className="mt-4 block text-center text-[15px] font-semibold text-accent">
        Oder eine Routine aus Entdecken holen
      </Link>
    </Sheet>
  )
}
