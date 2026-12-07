import type { Difficulty } from './xp'

export interface EffortSuggestion {
  difficulty: Difficulty
  reason: string
}

// Bewusst einfache, nachvollziehbare Heuristik. Sie macht einen Vorschlag, die Entscheidung bleibt beim Menschen.
const RULES: { difficulty: Difficulty; reason: string; words: string[] }[] = [
  {
    difficulty: 'hard',
    reason: 'klingt nach einem größeren Brocken (über 1 Stunde oder viel Überwindung)',
    words: [
      'steuer', 'umzug', 'renovier', 'streichen', 'ausmisten', 'keller', 'dachboden', 'fenster putzen',
      'bewerbung', 'präsentation', 'prüfung', 'lernen', 'grundreinigung', 'frühjahrsputz', 'workout',
      'training', 'laufen', 'joggen', 'lauf', 'gym', 'fitness', 'projekt', 'kündig', 'vertrag', 'auto waschen',
    ],
  },
  {
    difficulty: 'medium',
    reason: 'typischer Alltagsblock (etwa 20 bis 60 Minuten)',
    words: [
      'putzen', 'bad', 'küche', 'staubsaug', 'wischen', 'einkauf', 'wäsche', 'bügeln', 'kochen', 'meal prep',
      'aufräumen', 'termin', 'arzt', 'rechnung', 'überweis', 'budget', 'konto', 'yoga', 'spazier', 'lesen',
      'anruf', 'telefonier', 'mail', 'date', 'besuch',
    ],
  },
  {
    difficulty: 'easy',
    reason: 'schnell erledigt (unter 15 Minuten)',
    words: [
      'müll', 'blumen', 'gießen', 'wasser', 'trinken', 'bett', 'zähne', 'vitamin', 'tablette', 'spülmaschine',
      'nachricht', 'whatsapp', 'pflanze', 'lüften', 'meditation', 'dehnen', 'tagebuch', 'journal', 'post',
    ],
  },
]

export function suggestDifficulty(title: string): EffortSuggestion | null {
  const t = title.toLowerCase().trim()
  if (t.length < 3) return null
  for (const rule of RULES) {
    if (rule.words.some((w) => t.includes(w))) return { difficulty: rule.difficulty, reason: rule.reason }
  }
  return null
}
