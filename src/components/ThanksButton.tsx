import { Heart } from 'lucide-react'
import { useToggleThanks } from '../lib/queries'
import { friendlyError } from '../lib/errors'
import { haptic } from '../lib/feedback'
import { useToast } from './Toast'

export function ThanksButton({ completionId, on, name }: { completionId: string; on: boolean; name: string }) {
  const toggle = useToggleThanks()
  const toast = useToast()
  const shown = toggle.isPending ? !on : on
  return (
    <button aria-pressed={shown} aria-label={shown ? `Danke an ${name} zurücknehmen` : `${name} Danke sagen`} disabled={toggle.isPending}
      onClick={() => { haptic('tap'); toggle.mutate(completionId, { onError: (e) => toast(friendlyError(e), 'error') }) }}
      className={`inline-flex shrink-0 items-center gap-1.5 rounded-full px-3 py-1.5 text-[13px] font-semibold transition active:scale-95 ${shown ? 'bg-[#ff2d55]/15 text-[#ff2d55]' : 'bg-fill text-muted'}`}>
      <Heart size={14} fill={shown ? 'currentColor' : 'none'} strokeWidth={2.4} />Danke
    </button>
  )
}
