import type { ReactNode } from 'react'
import { Link } from 'react-router-dom'
import { ChevronLeft } from 'lucide-react'
import { Ambient } from '../components/Layout'
import { OPERATOR, PRIVACY_UPDATED, legalComplete } from '../lib/legal'

function Shell({ title, children }: { title: string; children: ReactNode }) {
  return (
    <div className="mx-auto max-w-2xl px-5 pb-16 pt-[max(env(safe-area-inset-top),1rem)]">
      <Ambient />
      <Link to="/" className="-ml-1.5 inline-flex items-center gap-0.5 pt-2 text-[17px] text-accent"><ChevronLeft size={24} />Zurück</Link>
      <h1 className="mt-4 text-[30px] font-bold tracking-tight">{title}</h1>
      <div className="legal mt-5 space-y-4 text-[15px] leading-relaxed [&_h2]:mt-7 [&_h2]:text-[19px] [&_h2]:font-semibold [&_h3]:mt-4 [&_h3]:font-semibold [&_li]:ml-5 [&_li]:list-disc">
        {children}
      </div>
    </div>
  )
}

function Operator() {
  if (!legalComplete) {
    return <p className="rounded-xl bg-fill px-4 py-3 text-danger">Die Anbieterangaben werden gerade ergänzt.</p>
  }
  return (
    <p>
      {OPERATOR.name}<br />{OPERATOR.street}<br />{OPERATOR.city}<br />
      E-Mail: <a className="text-accent" href={`mailto:${OPERATOR.email}`}>{OPERATOR.email}</a>
    </p>
  )
}

export function ImpressumPage() {
  return (
    <Shell title="Impressum">
      <h2>Angaben gemäß § 5 DDG</h2>
      <Operator />
      <h2>Verantwortlich für den Inhalt</h2>
      <p>{legalComplete ? OPERATOR.name : 'Siehe oben.'}</p>
      <h2>Hinweis</h2>
      <p>Done ist ein Prototyp in Entwicklung. Funktionen können sich ändern oder zeitweise nicht verfügbar sein.</p>
    </Shell>
  )
}

export function DatenschutzPage() {
  const contact = legalComplete ? OPERATOR.email : 'der im Impressum genannten E-Mail-Adresse'
  return (
    <Shell title="Datenschutz">
      <p className="text-muted">Stand: {PRIVACY_UPDATED}</p>
      <p>Hier steht, welche Daten Done verarbeitet, wozu und welche Rechte du hast. Kurz gesagt: Wir speichern nur, was die App zum Funktionieren braucht. Kein Tracking, keine Werbung, kein Verkauf von Daten.</p>

      <h2>1. Verantwortlich</h2>
      <Operator />

      <h2>2. Konto und Anmeldung</h2>
      <p>Für dein Konto speichern wir E-Mail-Adresse, Passwort (nur als Hash, nie im Klartext), Anzeigename und den Zeitpunkt der Registrierung. Zweck ist die Bereitstellung der App (Art. 6 Abs. 1 lit. b DSGVO). Die Daten bleiben gespeichert, bis du dein Konto löschst. Für E-Mails rund ums Konto (Bestätigung, Passwort zurücksetzen) nutzen wir den Mailversand unseres Dienstleisters Supabase.</p>

      <h2>3. Deine Inhalte</h2>
      <p>Wir speichern deine Lebensbereiche, Aufgaben (Titel, Notiz, Fälligkeit, Uhrzeit, Wiederholung, Zuweisung), Erledigungen mit Datum und Punkten, Meilensteine, deine Ziele mit ihren Einträgen, Wochenrückblicke mit Notiz, Routinen und deren Durchläufe sowie deine Einstellungen wie Zeitzone und Erinnerungszeiten. Zweck ist die Bereitstellung der App (Art. 6 Abs. 1 lit. b DSGVO).</p>

      <h2>4. Lebensrad und Stufen</h2>
      <p>Deine Einschätzungen zur Zufriedenheit je Lebensbereich und deine Stufen siehst nur du. Einige Bereiche, etwa „Gesundheit“, können Rückschlüsse auf deine Gesundheit zulassen. Diese Angaben sind freiwillig: Du entscheidest selbst, ob und was du einträgst, und kannst sie jederzeit ändern oder mit deinem Konto löschen. Bitte trag keine Gesundheitsdetails wie Diagnosen oder Medikamente in Aufgaben ein, die du mit einer Gruppe teilst.</p>

      <h2>5. Gruppen</h2>
      <p>Wenn du eine Gruppe erstellst oder ihr beitrittst, sehen die anderen Mitglieder deinen Anzeigenamen, die Aufgaben der Gruppe und wer sie wann erledigt hat (Art. 6 Abs. 1 lit. b DSGVO). Technisch können Gruppenmitglieder außerdem deine Zeitzone und Erinnerungszeiten abrufen; die App zeigt sie nicht an. Gemeinsame Ziele und die Beiträge dazu sehen alle in der Gruppe, ebenso, wem du Danke gesagt hast. Beim gemeinsamen Wochenrückblick sehen die anderen deine Antwort erst, wenn sie selbst geantwortet haben. Machst du beim freiwilligen Vergleich mit, sehen die anderen, die mitmachen, an wie vielen der letzten 28 Tage du etwas erledigt hast, auch außerhalb der Gruppe, aber nicht was. Wer einen Einladungslink hat, sieht vor dem Beitritt den Gruppennamen und die Anzeigenamen der Mitglieder. Dein Lebensrad, deine Stufen, deine persönlichen Ziele, dein eigener Rückblick, deine persönlichen Aufgaben und die Uhrzeiten in deinem Kalender bleiben privat. Wenn du austrittst, bleiben deine bisherigen Erledigungen in der Gruppe sichtbar; Aufgaben, die dir zugewiesen waren, werden für alle freigegeben.</p>

      <h2>6. Erinnerungen per Push</h2>
      <p>Schaltest du Erinnerungen ein, speichern wir die Push-Adresse deines Browsers, zwei Schlüssel zur Verschlüsselung, eine Browser-Kennung, deine Zeitzone und Erinnerungszeiten sowie, an welchem Tag wir erinnert haben. Hast du einer Aufgabe eine Uhrzeit gegeben, enthält die Erinnerung ihren Titel; dass wir an sie erinnert haben, löschen wir nach etwa zwei Tagen. Nachrichten aus deinen Gruppen, etwa ein Danke oder eine neue Aufgabe für dich, enthalten Namen und Aufgabentitel und werden spätestens nach etwa einem Tag gelöscht. Die Nachricht läuft über den Push-Dienst deines Browsers bzw. Geräts (Apple, Google, Mozilla oder Microsoft), dabei kann eine Übermittlung in die USA stattfinden. Grundlage ist deine Einwilligung (Art. 6 Abs. 1 lit. a DSGVO, § 25 Abs. 1 TDDDG). Du kannst sie jederzeit im Profil unter „Erinnerungen“ oder in deinen Geräteeinstellungen widerrufen.</p>

      <h2>7. Dein eigener Kalender</h2>
      <p>Auf Wunsch erscheinen deine Aufgaben mit Uhrzeit auch in deinem normalen Kalender. Übertragen werden Titel, Uhrzeit und ob die Aufgabe erledigt ist, auch bei Aufgaben aus deinen Gruppen. Notizen übertragen wir nicht. Grundlage ist deine Einwilligung (Art. 6 Abs. 1 lit. a DSGVO), die du jederzeit im Profil unter „Kalender“ widerrufen kannst.</p>
      <p><strong>Kalender-Link:</strong> Wir erstellen einen geheimen Link, den du in Apple Kalender, Outlook oder einer anderen App abonnierst. Wer den Link kennt, sieht diese Termine. Wir speichern den Link und wann er zuletzt abgerufen wurde. Du kannst ihn jederzeit erneuern oder abschalten. Der Anbieter deines Kalenders verarbeitet die Termine in eigener Verantwortung.</p>
      <p><strong>Google Kalender:</strong> Verbindest du Google, legt Done dort einen eigenen Kalender an und schreibt deine Termine hinein. Done kann nur Kalender sehen und ändern, die Done selbst angelegt hat, nicht deine übrigen Termine. Wir speichern dafür einen Zugangsschlüssel von Google, die Kennung des Kalenders und welche Termine übertragen wurden. Daten von Google nutzen wir nur für diese Funktion und geben sie nicht weiter. Dabei kann eine Übermittlung in die USA stattfinden. Trennst du die Verbindung, löschen wir diese Angaben und entfernen den Kalender „Done“ bei Google.</p>

      <h2>8. Speicher auf deinem Gerät</h2>
      <p>Damit du angemeldet bleibst und die App schnell lädt, nutzt Done den lokalen Speicher deines Browsers und einen Service Worker. Dort liegt auch der letzte Stand deiner Aufgaben und Einschätzungen, damit du sie ohne Netz lesen kannst. Beim Abmelden wird er gelöscht. Das ist für den Dienst unbedingt erforderlich (§ 25 Abs. 2 Nr. 2 TDDDG). Cookies zu Tracking- oder Werbezwecken setzen wir nicht ein.</p>

      <h2>9. Hosting und Server-Logs</h2>
      <p>Beim Aufruf verarbeiten unser Hosting-Anbieter (Vercel) und unser Datenbank-Dienstleister (Supabase) technisch notwendige Daten wie IP-Adresse, Zeitpunkt, aufgerufene Adresse und Browser, um die App auszuliefern und abzusichern. Supabase speichert zu Anmeldungen zusätzlich IP-Adresse und Browser in einem Sicherheitsprotokoll (Art. 6 Abs. 1 lit. f DSGVO).</p>

      <h2>10. Dienstleister</h2>
      <ul>
        <li><strong>Supabase</strong> (Datenbank, Anmeldung, Erinnerungsversand), Serverstandort Frankfurt am Main, auf Grundlage eines Auftragsverarbeitungsvertrags (Art. 28 DSGVO).</li>
        <li><strong>Vercel Inc.</strong>, USA (Auslieferung der App), auf Grundlage eines Auftragsverarbeitungsvertrags. Übermittlungen in die USA stützen sich auf das EU-US Data Privacy Framework bzw. Standardvertragsklauseln.</li>
        <li><strong>Push-Dienste</strong> von Apple, Google, Mozilla oder Microsoft, nur wenn du Erinnerungen einschaltest.</li>
        <li><strong>Google</strong> (Google Kalender), nur wenn du deinen Google-Kalender verbindest.</li>
      </ul>
      <p>Die Schrift wird von unserem eigenen Server geladen, nicht von Google. Analyse- oder Werbedienste nutzen wir nicht.</p>

      <h2>11. Deine Rechte</h2>
      <p>Du hast das Recht auf Auskunft (Art. 15), Berichtigung (Art. 16), Löschung (Art. 17), Einschränkung (Art. 18), Datenübertragbarkeit (Art. 20), Widerspruch (Art. 21) und Widerruf erteilter Einwilligungen (Art. 7 Abs. 3 DSGVO).</p>
      <p>Direkt in der App unter Profil: <strong>Daten exportieren</strong> lädt alle deine Daten als JSON-Datei herunter. <strong>Konto löschen</strong> löscht dein Konto, dein Profil und deine Inhalte. Was du in Gruppen beigetragen hast (Gruppenaufgaben, die andere schon erledigt haben, und von dir gegründete Gruppen), bleibt für die übrigen Mitglieder bestehen. Sicherheitsprotokolle und Backups unseres Dienstleisters können Daten noch für eine begrenzte Zeit enthalten.</p>
      <p>Für alles andere schreib uns an {contact}. Du kannst dich außerdem bei einer Datenschutz-Aufsichtsbehörde beschweren.</p>

      <h2>12. Mindestalter</h2>
      <p>Done ist für Menschen ab 16 Jahren gedacht.</p>

      <h2>13. Keine automatisierten Entscheidungen</h2>
      <p>Punkte, Level und Stufen werden nach festen Regeln berechnet und haben keine rechtliche Wirkung.</p>
    </Shell>
  )
}
