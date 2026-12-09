import { lazy, Suspense } from 'react'
import { BrowserRouter, Navigate, Route, Routes } from 'react-router-dom'
import { QueryClient, QueryClientProvider } from '@tanstack/react-query'
import { AuthProvider, useAuth } from './lib/auth'
import { isConfigured } from './lib/supabase'
import { ToastProvider } from './components/Toast'
import { CelebrationProvider } from './components/Celebration'
import { Layout } from './components/Layout'
import LoginPage from './pages/LoginPage'
import SetupPage from './pages/SetupPage'
import TodayPage from './pages/TodayPage'

const GroupsPage = lazy(() => import('./pages/GroupsPage'))
const GroupDetailPage = lazy(() => import('./pages/GroupDetailPage'))
const RoutinesPage = lazy(() => import('./pages/RoutinesPage'))
const ProfilePage = lazy(() => import('./pages/ProfilePage'))
const StatsPage = lazy(() => import('./pages/StatsPage'))

const queryClient = new QueryClient({
  defaultOptions: { queries: { staleTime: 30_000, retry: 1, refetchOnWindowFocus: true } },
})

function Spinner() {
  return <div className="grid min-h-[50vh] place-items-center"><div className="h-10 w-10 animate-spin rounded-full border-[3px] border-accent border-t-transparent" /></div>
}

function Gate() {
  const { session, loading } = useAuth()
  if (loading) return <Spinner />
  if (!session) return <LoginPage />
  return (
    <Suspense fallback={<Spinner />}>
      <Routes>
        <Route element={<Layout />}>
          <Route index element={<TodayPage />} />
          <Route path="statistik" element={<StatsPage />} />
          <Route path="gruppen" element={<GroupsPage />} />
          <Route path="gruppen/:id" element={<GroupDetailPage />} />
          <Route path="routinen" element={<RoutinesPage />} />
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
    <QueryClientProvider client={queryClient}>
      <AuthProvider>
        <ToastProvider>
          <CelebrationProvider>
            <BrowserRouter>
              <Gate />
            </BrowserRouter>
          </CelebrationProvider>
        </ToastProvider>
      </AuthProvider>
    </QueryClientProvider>
  )
}
