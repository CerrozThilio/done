import type { LucideIcon } from 'lucide-react'

/** Farbige Kachel im Stil der iOS-Einstellungen */
export function IconTile({ icon: Icon, color, size = 40 }: { icon: LucideIcon; color: string; size?: number }) {
  return (
    <span className="grid shrink-0 place-items-center rounded-[11px] text-white" style={{ background: color, width: size, height: size }}>
      <Icon size={size * 0.5} strokeWidth={2.2} />
    </span>
  )
}
