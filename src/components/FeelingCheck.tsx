import { useState } from 'react'
import { FEELING_WORDS, feelingFromScore, useAreaMutations, useFeelings } from '../lib/areas'
import { useToast } from './Toast'
import { friendlyError } from '../lib/errors'
import { FaceScale } from './AreaBits'
import type { Category } from '../lib/types'

/** Monatlicher Gefühls-Check: wie zufrieden bist du gerade, je Bereich. Getrennt von der Stufe. */
export function FeelingCheck({ categories, onDone }: { categories: Category[]; onDone: () => void }) {
  const feelings = useFeelings()
  const { saveFeelings } = useAreaMutations()
  const toast = useToast()
  const [faces, setFaces] = useState<Record<string, number>>({})
  const valueOf = (id: string) => faces[id] ?? (feelings.data?.get(id) ? feelingFromScore(feelings.data.get(id)!.score) : null)
  const changed = Object.keys(faces)

  async function save() {
    try {
      await saveFeelings.mutateAsync(changed.map((id) => ({ categoryId: id, face: faces[id] })))
      toast('Gespeichert. Nur du siehst das.')
      onDone()
    } catch (err) { toast(friendlyError(err), 'error') }
  }

  return (
    <div>
      <p className="mb-4 px-1 text-[15px] leading-snug text-muted">Wie zufrieden bist du gerade? Ehrlich ist besser als schön. Das ist unabhängig von deiner Stufe.</p>
      <div className="space-y-4">
        {categories.map((c) => {
          const v = valueOf(c.id)
          return (
            <div key={c.id}>
              <div className="mb-1.5 flex items-baseline justify-between px-1">
                <span className="flex items-center gap-2 text-[15px] font-medium"><span className="h-2.5 w-2.5 rounded-full" style={{ background: c.color }} />{c.name}</span>
                <span className="text-[13px] text-muted">{v ? FEELING_WORDS[v - 1] : ''}</span>
              </div>
              <FaceScale value={v} label={`Zufriedenheit ${c.name}`} onChange={(f) => setFaces((s) => ({ ...s, [c.id]: f }))} />
            </div>
          )
        })}
      </div>
      <button className="btn-primary mt-6 w-full" disabled={changed.length === 0 || saveFeelings.isPending} onClick={save}>Speichern</button>
    </div>
  )
}
