import { NavLink, Outlet } from 'react-router-dom'
import { Home, Sparkles, User, Users } from 'lucide-react'

const NAV = [
  { to: '/', label: 'Heute', icon: Home, end: true },
  { to: '/gruppen', label: 'Gruppen', icon: Users },
  { to: '/routinen', label: 'Routinen', icon: Sparkles },
  { to: '/profil', label: 'Profil', icon: User },
]

export function Layout() {
  return (
    <div className="mx-auto min-h-full max-w-lg px-4 pb-[calc(6rem+env(safe-area-inset-bottom))] pt-[env(safe-area-inset-top)]">
      <main id="main"><Outlet /></main>
      <nav className="fixed inset-x-0 bottom-0 z-40 border-t border-line bg-ink/90 backdrop-blur pb-[env(safe-area-inset-bottom)]" aria-label="Hauptnavigation">
        <div className="mx-auto grid max-w-lg grid-cols-4">
          {NAV.map(({ to, label, icon: Icon, end }) => (
            <NavLink key={to} to={to} end={end} className={({ isActive }) => `flex flex-col items-center gap-0.5 py-2.5 text-xs ${isActive ? 'text-white' : 'text-muted'}`}>
              {({ isActive }) => (
                <>
                  <Icon size={22} className={isActive ? 'text-brand' : ''} />
                  {label}
                </>
              )}
            </NavLink>
          ))}
        </div>
      </nav>
    </div>
  )
}
