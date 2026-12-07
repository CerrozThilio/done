import { createContext, useCallback, useContext, useState, type ReactNode } from 'react'

interface ToastItem { id: number; text: string; tone: 'xp' | 'level' | 'info' | 'error' }
const ToastContext = createContext<(text: string, tone?: ToastItem['tone']) => void>(() => {})

export function ToastProvider({ children }: { children: ReactNode }) {
  const [items, setItems] = useState<ToastItem[]>([])
  const push = useCallback((text: string, tone: ToastItem['tone'] = 'info') => {
    const id = Date.now() + Math.random()
    setItems((s) => [...s, { id, text, tone }])
    setTimeout(() => setItems((s) => s.filter((i) => i.id !== id)), tone === 'level' ? 3200 : 1900)
  }, [])

  return (
    <ToastContext.Provider value={push}>
      {children}
      <div className="pointer-events-none fixed inset-x-0 top-4 z-[60] flex flex-col items-center gap-2" aria-live="polite">
        {items.map((i) => (
          <div
            key={i.id}
            className={`animate-float-up rounded-full px-4 py-2 font-bold shadow-lg ${
              i.tone === 'xp' ? 'bg-xp text-ink' : i.tone === 'level' ? 'bg-gradient-to-r from-brand to-brand-2 text-white text-lg px-6 py-3' : i.tone === 'error' ? 'bg-red-500 text-white' : 'bg-panel-2 text-white border border-line'
            }`}
          >
            {i.text}
          </div>
        ))}
      </div>
    </ToastContext.Provider>
  )
}

export const useToast = () => useContext(ToastContext)
