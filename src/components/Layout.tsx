import { NavLink, Outlet } from 'react-router-dom'
import { ChartNoAxesColumn, CircleCheckBig, Sparkles, UserRound, UsersRound } from 'lucide-react'

const NAV = [
  { to: '/', label: 'Heute', icon: CircleCheckBig, end: true },
  { to: '/statistik', label: 'Statistik', icon: ChartNoAxesColumn },
  { to: '/gruppen', label: 'Gruppen', icon: UsersRound },
  { to: '/routinen', label: 'Routinen', icon: Sparkles },
  { to: '/profil', label: 'Profil', icon: UserRound },
]

export function Ambient() {
  return <div className="ambient" aria-hidden />
}

export function Layout() {
  return (
    <div className="mx-auto min-h-full max-w-lg px-4 pb-[calc(7rem+env(safe-area-inset-bottom))] pt-[calc(env(safe-area-inset-top)+0.5rem)]">
      <Ambient />
      <main id="main"><Outlet /></main>
      <nav
        className="fixed inset-x-0 bottom-[calc(env(safe-area-inset-bottom)+12px)] z-40 mx-auto w-[calc(100%-1.5rem)] max-w-md"
        aria-label="Hauptnavigation"
      >
        <div className="glass-strong grid grid-cols-5 rounded-full p-1.5">
          {NAV.map(({ to, label, icon: Icon, end }) => (
            <NavLink
              key={to}
              to={to}
              end={end}
              className={({ isActive }) =>
                `flex flex-col items-center gap-0.5 rounded-full py-1.5 text-[10px] font-semibold transition ${
                  isActive ? 'bg-fill text-accent' : 'text-fg/70'
                }`
              }
            >
              <Icon size={22} strokeWidth={2} />
              {label}
            </NavLink>
          ))}
        </div>
      </nav>
    </div>
  )
}
