import { useState, type MouseEvent } from 'react'
import { Link, NavLink, Outlet, useLocation } from 'react-router-dom'
import { ChartNoAxesColumn, CircleCheckBig, Compass, Plus, UsersRound } from 'lucide-react'
import { Sheet } from './Sheet'
import { TaskForm } from './TaskForm'
import { useAllMembers, useCategories, useGroups } from '../lib/queries'
import { directTap } from '../lib/tap'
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

const TABS = [...LEFT, ...RIGHT]
/** Welcher Tab gerade leuchtet (-1: keiner, z. B. im Profil). Unterseiten zählen zu ihrem Tab. */
const tabIndex = (pathname: string) => TABS.findIndex((t) => pathname === t.to || (t.to !== '/' && pathname.startsWith(`${t.to}/`)))

export function Ambient() {
  return <div className="ambient" aria-hidden />
}

/** Tipp auf den Tab, auf dem man schon ist: sanft nach oben. Den Wechsel auf eine andere Seite übernimmt ScrollToTop. */
function toTop(e: MouseEvent, to: string, pathname: string) {
  if (pathname !== to || e.metaKey || e.ctrlKey || e.shiftKey) return
  const calm = window.matchMedia('(prefers-reduced-motion: reduce)').matches
  window.scrollTo({ top: 0, behavior: calm ? 'auto' : 'smooth' })
}

function Tab({ to, label, icon: Icon, end }: (typeof LEFT)[number]) {
  const { pathname } = useLocation()
  return (
    <NavLink
      to={to}
      end={end}
      onClick={(e) => toTop(e, to, pathname)}
      {...directTap}
      className={({ isActive }) =>
        `tab flex min-w-0 flex-1 flex-col items-center justify-center rounded-full text-[10px] font-semibold ${isActive ? 'text-accent' : 'text-fg/80'}`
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
  const groupId = pathname.match(/^\/gruppen\/([^/]+)/)?.[1] ?? null

  return (
    <div className="mx-auto min-h-full max-w-lg px-4 pb-[calc(7rem+env(safe-area-inset-bottom))] pt-[calc(env(safe-area-inset-top)+0.5rem)]">
      <Ambient />
      <main id="main"><Outlet /></main>
      <NavBar onAdd={() => setAdding(true)} />
      <QuickAdd open={adding} groupId={groupId} onClose={() => setAdding(false)} />
    </div>
  )
}

/** Eigene Komponente, damit beim Scrollen nur die Leiste neu rechnet und nicht die ganze Seite */
function NavBar({ onAdd }: { onAdd: () => void }) {
  const { pathname } = useLocation()
  const compact = useCompactNav(pathname)
  const active = tabIndex(pathname)
  return (
    <nav
      className="fixed inset-x-0 bottom-[calc(env(safe-area-inset-bottom)+12px)] z-40 mx-auto"
      data-compact={compact || undefined}
      aria-label="Hauptnavigation"
    >
      <div className="nav-bar liquid flex items-center gap-1 rounded-full">
        <span className="nav-lens" data-tab={active} aria-hidden>
          {/* Neuer key je Tab: Die Linse dehnt sich beim Wandern jedes Mal kurz */}
          <span key={active} className="nav-lens-glass" />
        </span>
        {LEFT.map((t) => <Tab key={t.to} {...t} />)}
        <button
          onClick={onAdd}
          {...directTap}
          className="nav-plus mx-1 grid shrink-0 place-items-center rounded-full text-white active:scale-95"
          aria-label="Neue Aufgabe"
        >
          <Plus size={26} strokeWidth={2.5} />
        </button>
        {RIGHT.map((t) => <Tab key={t.to} {...t} />)}
      </div>
    </nav>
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
