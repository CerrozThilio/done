/**
 * Angaben für Impressum und Datenschutzerklärung.
 * TODO vor dem Livegang: echte Angaben eintragen (Name, ladungsfähige Anschrift, E-Mail).
 * Solange etwas fehlt, zeigt die Seite einen gut sichtbaren Hinweis statt leerer Felder.
 */
export const OPERATOR = {
  name: '',
  street: '',
  city: '',
  email: '',
}

export const PRIVACY_UPDATED = '23. Dezember 2026'

export const legalComplete = Boolean(OPERATOR.name && OPERATOR.street && OPERATOR.city && OPERATOR.email)
