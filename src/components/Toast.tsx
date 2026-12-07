import { createContext, useCallback, useContext, useState, type ReactNode } from 'react'

interface ToastItem { id: number; text: string; tone: 'xp' | 'level' | 'info' | 'error' }
const ToastContext = createContext<(text: string, tone?: ToastItem['tone']) => void>(() => {})

export function ToastProvider({ children }: { children: ReactNode }) {
  const [items, setItems] = useState<ToastItem[]>([])
  const push = useCallback((text: string, tone: ToastItem['tone'] = 'info') => {
    const id = Date.now() + Math.random()
    setItems((s) => [...s.slice(-2), { id, text, tone }])
    setTimeout(() => setItems((s) => s.filter((i) => i.id !== id)), tone === 'level' ? 3200 : 2000)
  }, [])

  return (
    <ToastContext.Provider value={push}>
      {children}
      <div className="pointer-events-none fixed inset-x-0 top-[calc(env(safe-area-inset-top)+10px)] z-[60] flex flex-col items-center gap-2" aria-live="polite">
        {items.map((i) => (
          <div key={i.id} className="glass-strong animate-toast flex items-center gap-2 rounded-full px-4 py-2.5 text-[15px] font-semibold">
            {i.tone === 'xp' && <span className="h-2 w-2 rounded-full bg-xp" />}
            {i.tone === 'level' && <span className="h-2 w-2 rounded-full bg-accent" />}
            {i.tone === 'error' && <span className="h-2 w-2 rounded-full bg-danger" />}
            <span className={i.tone === 'xp' ? 'text-xp' : i.tone === 'error' ? 'text-danger' : ''}>{i.text}</span>
          </div>
        ))}
      </div>
    </ToastContext.Provider>
  )
}

export const useToast = () => useContext(ToastContext)
