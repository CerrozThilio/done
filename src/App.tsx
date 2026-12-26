import { lazy, Suspense, useEffect, useState } from 'react'
import { BrowserRouter, Navigate, Route, Routes, useLocation } from 'react-router-dom'
import { MutationCache, QueryCache, QueryClient, QueryClientProvider } from '@tanstack/react-query'
import { AuthProvider, useAuth } from './lib/auth'
import { isConfigured } from './lib/supabase'
import { ToastProvider } from './components/Toast'
import { CelebrationProvider } from './components/Celebration'
import { Layout } from './components/Layout'
import LoginPage from './pages/LoginPage'
import SetupPage from './pages/SetupPage'
import TodayPage from './pages/TodayPage'
import { createOfflineCache } from './lib/offlineCache'
import { useProfile } from './lib/queries'
import { ONBOARDING_FLAG } from './lib/onboarding'
import { ConnectionBanner, ErrorBoundary, LOAD_FAILED_EVENT, NewPasswordPage } from './components/AppGuards'
import { GoalWatcher } from './components/GoalWatcher'
import { PageMotion } from './components/Morph'
import { ScrollToTop } from './components/ScrollToTop'
import { codeFromPath, forgetInvite, readInvite, rememberInvite } from './lib/invite'
import { statusPages } from './lib/statusPages'
import { createCalendarPusher } from './lib/calendarSync'
import { DatenschutzPage, ImpressumPage } from './pages/LegalPage'

const GroupsPage = lazy(() => import('./pages/GroupsPage'))
const GroupDetailPage = lazy(() => import('./pages/GroupDetailPage'))
const DiscoverPage = lazy(() => import('./pages/DiscoverPage'))
const PlayerPage = lazy(() => import('./pages/PlayerPage'))
const ProfilePage = lazy(() => import('./pages/ProfilePage'))
const FortschrittPage = lazy(() => import('./pages/FortschrittPage'))
const PlanPage = lazy(() => import('./pages/PlanPage'))
const AreaPage = lazy(() => import('./pages/AreaPage'))
const GoalPage = lazy(() => import('./pages/GoalPage'))
const StreakPage = lazy(statusPages.streak)
const LevelPage = lazy(statusPages.level)
const BalancePage = lazy(statusPages.wheel)
const ReviewPage = lazy(() => import('./pages/ReviewPage'))
const RecapPage = lazy(() => import('./pages/RecapPage'))
const InvitePage = lazy(() => import('./pages/InvitePage'))
const CalendarCallbackPage = lazy(() => import('./pages/CalendarCallbackPage'))
const RoutineEditPage = lazy(() => import('./pages/RoutineEditPage'))
const OnboardingPage = lazy(() => import('./pages/OnboardingPage'))

const queryClient: QueryClient = new QueryClient({
  // Fehlgeschlagene Ladevorgänge melden (Banner), statt still leere Listen zu zeigen
  queryCache: new QueryCache({ onError: (_e, query) => { if (!query.meta?.quiet) window.dispatchEvent(new Event(LOAD_FAILED_EVENT)) } }),
  // Jede Änderung kann eine Uhrzeit betreffen: verbundene Kalender nachziehen
  mutationCache: new MutationCache({ onSuccess: () => calendarChanged() }),
  defaultOptions: {
    queries: { staleTime: 30_000, retry: 1, refetchOnWindowFocus: true },
    // Offline nicht endlos „hängen“: sofort scheitern, Fehler-Toast und Rückbau übernehmen die Aufrufer
    mutations: { networkMode: 'always' },
  },
})
const calendarChanged = createCalendarPusher(queryClient)
// Nach dem Abmelden darf nichts vom vorigen Konto im Speicher bleiben
const switchUser = createOfflineCache(queryClient, localStorage)

function Spinner() {
  return <div className="grid min-h-[50vh] place-items-center"><div className="h-10 w-10 animate-spin rounded-full border-[3px] border-accent border-t-transparent" /></div>
}

function Gate() {
  const { session, loading, recovery } = useAuth()
  const { pathname } = useLocation()
  // Einladungslink: bleibt über Anmeldung und Registrierung hinweg gemerkt
  const [invite, setInvite] = useState(() => {
    const code = codeFromPath(window.location.pathname)
    if (code) rememberInvite(code)
    return code ?? readInvite()
  })
  if (pathname === '/impressum') return <ImpressumPage />
  if (pathname === '/datenschutz') return <DatenschutzPage />
  if (loading) return <Spinner />
  if (pathname === '/kalender-verbinden') return <Suspense fallback={<Spinner />}><CalendarCallbackPage signedIn={Boolean(session)} /></Suspense>
  if (!session) return <LoginPage invited={Boolean(invite)} />
  if (recovery) return <NewPasswordPage />
  if (invite) {
    return (
      <Suspense fallback={<Spinner />}>
        <InvitePage key={invite} code={invite} onDone={() => { forgetInvite(); setInvite(null) }} />
      </Suspense>
    )
  }
  return <Onboarded onInvite={(code) => { rememberInvite(code); setInvite(code) }} />
}

/** Neue Menschen sehen zuerst das Onboarding; es bleibt offen, bis sie es selbst beenden. */
function Onboarded({ onInvite }: { onInvite: (code: string) => void }) {
  const profile = useProfile()
  const [active, setActive] = useState(() => sessionStorage.getItem(ONBOARDING_FLAG) === '1')
  const needs = Boolean(profile.data && !profile.data.onboarded_at)
  // Einmal gestartet, bleibt das Onboarding offen, auch wenn onboarded_at unterwegs gesetzt wird
  if (needs && !active) setActive(true)
  useEffect(() => { if (active) sessionStorage.setItem(ONBOARDING_FLAG, '1') }, [active])
  if (profile.isPending) return <Spinner />
  if (needs || active) {
    return (
      <Suspense fallback={<Spinner />}>
        <OnboardingPage onInvite={(code) => { sessionStorage.removeItem(ONBOARDING_FLAG); onInvite(code) }} onFinish={() => { sessionStorage.removeItem(ONBOARDING_FLAG); setActive(false); history.replaceState(null, '', '/') }} />
      </Suspense>
    )
  }
  return (
    <Suspense fallback={<Spinner />}>
      <GoalWatcher />
      <Routes>
        <Route path="spielen/:routineId" element={<PlayerPage />} />
        <Route path="probieren/:slug" element={<PlayerPage />} />
        <Route path="rueckblick/film" element={<RecapPage />} />
        <Route element={<Layout />}>
          <Route index element={<PageMotion key="heute"><TodayPage /></PageMotion>} />
          <Route path="fortschritt" element={<FortschrittPage />} />
          <Route path="fortschritt/serie" element={<PageMotion key="serie"><StreakPage /></PageMotion>} />
          <Route path="fortschritt/level" element={<PageMotion key="level"><LevelPage /></PageMotion>} />
          <Route path="fortschritt/rad" element={<PageMotion key="rad"><BalancePage /></PageMotion>} />
          <Route path="fortschritt/bereich/:id" element={<AreaPage />} />
          <Route path="statistik" element={<Navigate to="/fortschritt?ansicht=statistik" replace />} />
          <Route path="ziele/:id" element={<GoalPage />} />
          <Route path="rueckblick" element={<ReviewPage />} />
          <Route path="routine/:id" element={<RoutineEditPage />} />
          <Route path="planen" element={<PlanPage />} />
          <Route path="gruppen" element={<GroupsPage />} />
          <Route path="gruppen/:id" element={<GroupDetailPage />} />
          <Route path="entdecken" element={<DiscoverPage />} />
          <Route path="routinen" element={<Navigate to="/entdecken" replace />} />
          <Route path="profil" element={<ProfilePage />} />
          <Route path="*" element={<Navigate to="/" replace />} />
        </Route>
      </Routes>
    </Suspense>
  )
}

export default function App() {
  if (!isConfigured) return <SetupPage />
  return (
    <ErrorBoundary>
    <QueryClientProvider client={queryClient}>
      <AuthProvider onUser={switchUser}>
        <ToastProvider>
          <CelebrationProvider>
            <BrowserRouter>
              <ScrollToTop />
              <ConnectionBanner />
              <Gate />
            </BrowserRouter>
          </CelebrationProvider>
        </ToastProvider>
      </AuthProvider>
    </QueryClientProvider>
    </ErrorBoundary>
  )
}
