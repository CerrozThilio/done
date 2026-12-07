import { useEffect, type ReactNode } from 'react'
import { X } from 'lucide-react'

export function Sheet({ open, onClose, title, children }: { open: boolean; onClose: () => void; title: string; children: ReactNode }) {
  useEffect(() => {
    if (!open) return
    const onKey = (e: KeyboardEvent) => e.key === 'Escape' && onClose()
    window.addEventListener('keydown', onKey)
    const prev = document.body.style.overflow
    document.body.style.overflow = 'hidden'
    return () => { window.removeEventListener('keydown', onKey); document.body.style.overflow = prev }
  }, [open, onClose])

  if (!open) return null
  return (
    <div className="fixed inset-0 z-50 flex items-end justify-center sm:items-center" role="dialog" aria-modal="true" aria-label={title}>
      <button className="absolute inset-0 bg-black/25 backdrop-blur-[2px]" aria-label="Schließen" onClick={onClose} />
      <div className="glass-strong animate-sheet relative max-h-[92dvh] w-full max-w-lg overflow-y-auto rounded-t-[28px] px-5 pb-[calc(1.5rem+env(safe-area-inset-bottom))] pt-2 sm:m-4 sm:rounded-[28px]">
        <div className="mx-auto mb-2 h-1.5 w-9 rounded-full bg-fill-strong sm:hidden" />
        <div className="mb-5 grid grid-cols-[2.25rem_1fr_2.25rem] items-center">
          <span />
          <h2 className="text-center text-[17px] font-semibold">{title}</h2>
          <button onClick={onClose} className="btn-icon h-8 w-8 text-muted" aria-label="Schließen"><X size={16} strokeWidth={2.5} /></button>
        </div>
        {children}
      </div>
    </div>
  )
}
