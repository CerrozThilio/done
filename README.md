# Done

> Arbeitstitel. Erledigen, XP sammeln, leveln. Allein oder zusammen.

Eine Gamification-App fürs echte Leben: Aufgaben und Routinen bringen Erfahrungspunkte, die in Lebensbereiche
(Gesundheit, Sport, Arbeit, Finanzen, Partner, Freunde & Familie, Hobbys, Self-Care, Zuhause und eigene) einzahlen.
Ein Radar auf der Startseite zeigt, wo du gerade aktiv bist und wo noch Luft ist. Gruppen (WG, Partnerschaft,
Freunde, Team) teilen sich Aufgaben, können sie zuweisen und sehen, wer diese Woche was erledigt hat.

## v1.14: Done hört zu

- **Fokus wirkt:** Die im Start gewählten Bereiche stehen auf Heute und in Entdecken vorn und entscheiden bei Gleichstand, was „Als Nächstes“ und „Jetzt dran“ ist. Hinweise auf ruhige Bereiche gelten nur noch dem Fokus. Ändern unter Entdecken oder Profil → Dein Fokus (`src/lib/focusAreas.ts`, `src/components/FocusSheet.tsx`)
- **„Zuletzt ruhig“** sagt Done erst, wenn die erste Erledigung mindestens zwei Wochen her ist (`hasHistory()` in `src/lib/plan.ts`)
- **Heute ohne Doppelungen:** Was auf der Karte „Als Nächstes“ steht, fehlt in der Liste darunter und lässt sich direkt auf der Karte abhaken und öffnen. „Deine Ziele“ nennt den nächsten Schritt nur, wenn er nicht schon auf Heute steht
- **Statistik behauptet weniger:** Vergleiche nur mit einem Zeitraum, der wirklich genutzt wurde. Muster ab zehn Aufgaben an fünf Tagen, Wochentage ab zwei Wochen, und nur wenn sich etwas klar abhebt (`statsBasis()` in `src/lib/progress.ts`)
- **Lesbarkeit:** Kleine Schrift hat hell und dunkel mindestens 4,5:1. `text-accent`, `text-xp`, `text-positive` und `text-danger` nehmen eigene Textfarben, Grafiken behalten die leuchtenden Töne (`src/lib/contrast.test.ts`). Noch offen: Schrift in oder auf Bereichsfarben
- Keine Migration

## v1.13: Die Woche als Film

- **Rückblick:** Sonntags und montags lädt Heute zu „Deine Woche als Film“ ein, sonst über Fortschritt → Wochenrückblick. Szenen im Vollbild, die von selbst weiterlaufen: Tippen oder Wischen blättert, Halten hält an (`src/pages/RecapPage.tsx`, `/rueckblick/film?woche=<Montag>`)
- **Jede erledigte Sache ist ein Punkt.** Die Punkte ordnen sich je Szene neu: Haufen, Wochentage, Bereiche, am Ende das Bild der Woche (Uhrwerk, Feuerwerk, Bergtour, Lagerfeuer, Mosaik, Fundament, Spaziergang). Das Bild beschreibt die Woche, nie den Menschen; Regeln in `weekKind()` (`src/lib/recap.ts`), Lagen in `src/lib/dots.ts`
- **Ausblick:** offene Kreise zeigen, was nächste Woche ansteht. „Wo noch Platz ist“ nennt höchstens drei Einladungen, konkret nur bei eigenem Wochenziel oder Ziel (`findChances()`)
- Szenen ohne Inhalt entfallen. Weniger als in der Vorwoche wird nicht erwähnt
- **Teilen:** ein Bild nur mit Zahlen, ohne Aufgaben, Bereiche und Namen (`src/lib/recapCard.ts`)
- Die Übersicht mit Notiz, früheren Wochen und Gruppen bleibt unter `/rueckblick`. Keine Migration

## v1.12: Kalender zoomen

- **Planen → Kalender:** Mit zwei Fingern auf- und zuziehen macht die Stunden höher oder niedriger (28 bis 240 px), am Rechner Strg + Mausrad oder Trackpad (`src/lib/useZoomDay.ts`). Der Zoom gilt für alle Tage und bleibt auf dem Gerät. Weit herausgezoomt liegen kurze Aufgaben nebeneinander, wenn sie sich sonst überdecken würden, weit hineingezoomt kommen halbe Stunden dazu

## v1.9.2: Bereiche auf einen Blick

- **Fortschritt → Du:** Die Bereiche stehen als Kacheln zu zweit nebeneinander statt in einer langen Liste. Erst die mit eigenem Wochenziel samt Stand, dann alle anderen, jeweils nach Aktivität der letzten 30 Tage (`groupAreas` in `src/lib/areas.ts`). Stufenname und „vorläufig“ stehen auf der Bereichs-Seite

## v1.9.1: Im Kalender wischen

- **Planen → Kalender:** nach links wischen zeigt den nächsten Tag, nach rechts den vorherigen (`src/lib/useSwipeDay.ts`). Scrollen und Halten-und-Ziehen bleiben unverändert

## v1.9: Voller Tag, ruhige Seite

- **Jetzt dran:** Ab sechs Sachen am Tag zeigt Heute zuerst drei: was laut Uhrzeit dran ist, sonst eine Mischung aus Routine, etwas Schnellem und dem größten Brocken (`src/lib/focus.ts`). Sind sie geschafft, gibt es einen Abschluss, und die nächsten drei kommen erst auf Tippen
- **Später heute** und **Ohne Termin** liegen eingeklappt darunter. Einmaliges ohne Datum zählt ab dem Tag nach dem Anlegen nicht mehr zum heutigen Pensum: Der Tag ist auch dann geschafft, wenn davon noch etwas offen ist
- **Anpassen:** Jede Sache auf Jetzt, Später oder Morgen legen (Tägliches: Auslassen). Die Auswahl gilt für den Tag und liegt nur auf dem Gerät
- Bis fünf Sachen bleibt Heute, wie es war

## v1.8: Navigation macht Platz

- Beim Runterscrollen wird die Navigation kompakt (nur Symbole), beim Hochscrollen und ganz oben wieder groß. Logik in `src/lib/useCompactNav.ts`

- **Ein Lebensrad (v1.8.1):** Fortschritt beginnt mit demselben Rad wie Heute (Aktivität der letzten 30 Tage), Stufe und Gefühl liegen daneben. Ohne Aktivität bleibt auch das kleine Rad leer

## v1.6: Level, Serie und Rad mit eigener Ansicht

- **Streifen auf Heute:** Level, Serie und Rad öffnen jetzt je eine eigene Seite statt alle Fortschritt
- **Serie:** Monatskalender mit aktiven Tagen, Ruhetagen und Rekord, ein Tipp auf einen Tag zeigt, was erledigt wurde
- **Band und Gold (v1.7):** Tage in Folge sind ein durchgehendes Band, Wochen mit sieben aktiven Tagen glänzen golden und werden gezählt
- **Level:** was heute gezählt hat, die letzten 7 Tage und wann welches Level erreicht wurde
- **Rad:** Lebensbereiche der letzten 7, 30 oder 90 Tage
- Keine Migration. `streakChains()` in `src/lib/history.ts` folgt derselben Regel wie `public._streak()`

## v1.5: Auswahl für fast alles

- **Bibliothek:** 144 Routinen, 155 Zielpläne, 8 Pakete, sortiert nach 70 Anliegen. Ausgesucht nach dem, was viele Menschen ohnehin suchen, geschrieben nach `content/REDAKTION.md`
- **Einfach regelmäßig:** Rhythmen ohne Ziel (Studio, Verein, Lauftreff, Kursabend). Beim Übernehmen jeder wiederkehrenden Routine wählbar: wie oft pro Woche und an welchen Tagen
- **Viel gesucht:** eigene Reihe in Entdecken, nur mit nachgelesenem Beleg (`! gefragt:` in `content/bibliothek.txt`, Spalte `trend`)
- **Entdecken:** im Bereich nach Anliegen, Art und Dauer filtern, lange Listen eingeklappt, jede Woche andere Auswahl in der Übersicht, Suche versteht mehr Wörter
- Migrationen `20261229000001` und `20261229000002`, danach erst die App deployen

## v1.4: Done im eigenen Kalender

Was in Done eine Uhrzeit hat, steht auch im normalen Kalender. Nur in eine Richtung: geändert und abgehakt wird in Done.

- **Kalender-Link** (Apple, Outlook, andere): geheimer ICS-Link zum Abonnieren, erneuerbar und abschaltbar. Wie oft er abgerufen wird, bestimmt der Kalender:
  Outlook etwa alle 3 Stunden, Google oft erst nach vielen Stunden.
- **Google direkt:** Done legt per API einen Kalender „Done“ an und schreibt Änderungen nach Sekunden hinein. Der Zugriff (`calendar.app.created`)
  gilt nur für selbst angelegte Kalender. Der Cron holt alle 5 Minuten nach, was die App nicht geschafft hat (`claim_google_sync()`).
- **Eine Regel für beide:** `_calendar_events()`, gleich wie `planDay()` in der App. Wiederkehrendes 28 Tage im Voraus, Notizen bleiben in Done.
- Reihenfolge: Migration `20261228000001`, dann Edge Function `calendar` (`index.ts`, `events.ts`, `google.ts`, **JWT-Prüfung aus**), dann die App.
  Die Migration legt den Cron `done-calendar` an, sofern `done-reminders` schon existiert.

### Google einrichten (einmalig, ohne das bleibt Google beim Link)

1. [Google Cloud Console](https://console.cloud.google.com): Projekt anlegen, **Google Calendar API** aktivieren.
2. Google Auth Platform: App-Name „Done“, Zielgruppe **Extern**, unter „Datenzugriff“ den Bereich `.../auth/calendar.app.created` hinzufügen.
   Dort steht auch, ob Google ihn als vertraulich einstuft. Falls ja: bis zur Prüfung sehen Nutzer*innen eine Warnung, höchstens 100 können sich verbinden.
3. Veröffentlichungsstatus auf **In Produktion** stellen. Im Status „Test“ laufen Verbindungen nach 7 Tagen ab.
4. OAuth-Client vom Typ **Webanwendung**, autorisierte Weiterleitung: `https://done-app-zeta.vercel.app/kalender-verbinden`
5. Client-ID und Schlüssel in Supabase → Edge Functions → Secrets: `GOOGLE_CLIENT_ID`, `GOOGLE_CLIENT_SECRET`. Zieht die App um: `APP_URL` dazu.

## v1.3: Kalender mit festen Zeiten

- **Planen → Kalender:** ein Tag als Zeitleiste, 14 Tage zur Auswahl. Was keine Uhrzeit hat, liegt oben. Halten und ziehen setzt oder
  verschiebt die Uhrzeit (15-Minuten-Raster), auf einen anderen Tag oder zurück nach oben. Antippen geht auch ohne Ziehen.
  Der Griff an der Unterkante eines Blocks ändert die Dauer.
- **Uhrzeiten sind freiwillig und privat**, auch bei Gruppenaufgaben (`task_slots`, geschrieben nur über `plan_task()`).
  Wiederkehrendes: beim ersten Mal gilt die Uhrzeit jedes Mal, danach verschiebt Ziehen nur den einen Tag.
- **Heute** sortiert nach Uhrzeit; im Titel tippen geht auch: „Zahnarzt morgen um 14 Uhr“
- **Erinnerung zur Uhrzeit** (`claim_due_slots()`), abschaltbar im Profil, gleichzeitige Aufgaben in einer Nachricht. Der Cron muss alle 5 Minuten laufen.
- Reihenfolge: Migrationen `20261227000001` und `20261227000002`, dann Edge Function `send-reminders`, dann die App

## v1.1: Vom Wunsch zum nächsten Schritt

- **Ziele in Schritten:** Umzug, neuer Job, Reise. Schritte sind normale Einmal-Aufgaben (`tasks.step_order`), auf Heute steht immer nur der nächste.
- **Ziele auf Heute** und passende Routinen direkt am Ziel (`routinesForGoal`)
- **Entdecken:** Suche nach Wunsch, Filter nach Dauer, Vorlagen mit Begründung, Quellen und Hinweis je Schritt (Regeln: `content/REDAKTION.md`), geschätzte Dauer auch ohne Timer (`~300` in `content/bibliothek.txt`)
- **Start:** erstes Ziel und eine geführte Routine statt der Einstufung (die geht weiter im Lebensbereich)
- Migrationen `20261225000001` und `20261225000002`, danach erst die App deployen

## Stand v1.0

- **Alltag:** freie Intervalle (alle 2 Wochen, jeden Monat …), verpasstes Wöchentliches bleibt stehen, bis es wieder dran ist, verschieben, bis zu
  sechs Tage nachtragen, Rhythmus und Datum direkt im Titel tippen, eigene Routinen bauen
- **Gemeinsam:** Einladung per Link (`/einladung/<code>`), füreinander abhaken, Danke, gemeinsame Ziele, Wochenrückblick mit
  Aufgabenverteilung, freiwilliger Vergleich nur nach aktiven Tagen, Mitglieder entfernen und Link erneuern
- **Ziele:** selbst gesetzt, zum Sammeln oder als Stand; Aufgaben können von selbst einzahlen
- **Nachrichten:** Neues aus Gruppen und sonntags die Einladung zum Rückblick, jeweils abschaltbar (`push_outbox`)
- **Nutzung ansehen:** `select * from usage_report();` im SQL-Editor, nur zusammengefasste Zahlen

## Stand v0.1 (MVP)

- Login/Registrierung (E-Mail + Passwort)
- Startseite: Level-Karte, Wochenaktivität (ohne Streak-Druck), Tagesliste, Lebensrad (7 / 30 Tage)
- Aufgaben: einmalig, täglich oder an bestimmten Wochentagen; Aufwand Leicht/Mittel/Schwer = 10/25/50 XP mit Vorschlag
- Lebensbereiche: 9 Standardbereiche, eigene anlegen, im Radar ein- und ausblenden, archivieren
- Gruppen: anlegen, per Code einladen, Aufgaben zuweisen oder „wer zuerst kommt“, Wochenüberblick
- Routinen: 5 eigene Vorlagen zum Übernehmen
- PWA: auf dem Handy installierbar

## Stand v0.3: Motivation & Statistik

- **Abhaken mit Gefühl:** Haken zeichnet sich, Funken, +XP steigt auf, Haptik (Android per Vibration, iOS 18 per System-Switch)
- **Serie mit Ruhetag:** aktive Tage am Stück; ein freier Tag pro 7 Tage wird automatisch überbrückt. Keine Verlust-Nachrichten.
- **Meilensteine:** Aufgaben (1 … 2.500), Serie (3 … 365), Level, aktive Tage, XP je Lebensbereich. Feier mit dezentem Konfetti.
- **Tagesabschluss:** Feier, wenn die letzte Aufgabe des Tages erledigt ist
- **Statistik-Tab:** Auf einen Blick, starke Wochentage, beste Uhrzeiten, starke Lebensbereiche, Aufgabentypen,
  Top-Aufgaben, Aktivitäts-Kalender (18 Wochen), Verlauf, persönliche Rekorde, Meilensteine
- Alles serverseitig berechnet (`get_progress`, `claim_progress`, `get_stats`), Meilensteine nur über RPC vergeben

## Stand v0.4: Onboarding & Erinnerungen

- **Onboarding in einer Minute:** Name, Lebensrad selbst einschätzen (Zufriedenheit 1 bis 10, Radar zeichnet live mit),
  bis zu drei Fokusbereiche (vorgeschlagen: die mit der niedrigsten Zufriedenheit), bis zu fünf Starter-Aufgaben,
  erster Haken mit Feier, dann Erinnerungen. Wer schon Aufgaben hatte, überspringt es.
- **Erinnerungen per Push:** morgens zur gewählten Zeit, abends nur, wenn heute noch nichts erledigt ist. Höchstens zwei am Tag.
  Auf dem iPhone mit Anleitung zum Home-Bildschirm (Web-Push geht dort nur installiert, ab iOS 16.4).
- **Versand serverseitig:** Edge Function `send-reminders` alle 5 Minuten; `claim_due_reminders()` trägt jede Erinnerung
  vorher ins Log ein (keine Doppelten). Web Push ohne Abhängigkeiten (RFC 8291/8292, nur Web Crypto).
- **Datum auf Deutsch:** Schnellwahl Heute / Morgen / Wochenende / Datum statt „mm/dd/yyyy“.

### Erinnerungen einrichten (einmalig)

1. Migration `20261210000001_onboarding_reminders.sql` einspielen.
2. VAPID-Schlüssel erzeugen (`npx @pushforge/builder vapid` oder Node: ECDH P-256, base64url).
   Vercel: `VITE_VAPID_PUBLIC_KEY`. Supabase → Edge Functions → Secrets: `VAPID_PUBLIC_KEY`, `VAPID_PRIVATE_KEY` (base64url `d`),
   `VAPID_SUBJECT` (`mailto:…`), `CRON_SECRET` (beliebige lange Zeichenkette).
3. Edge Function `send-reminders` deployen (`index.ts` + `webpush.ts`), **JWT-Prüfung aus** (geschützt über `x-cron-secret`).
4. Cron im SQL-Editor:
   ```sql
   create extension if not exists pg_cron;
   create extension if not exists pg_net;
   select cron.schedule('done-reminders', '*/5 * * * *', $$
     select net.http_post(
       url := 'https://<projekt-ref>.supabase.co/functions/v1/send-reminders',
       headers := jsonb_build_object('Content-Type', 'application/json', 'x-cron-secret', '<CRON_SECRET>'),
       body := '{}'::jsonb,
       timeout_milliseconds := 10000
     );
   $$);
   ```

## Prinzipien

- **XP entstehen nur auf dem Server** (`complete_task()` in Postgres). Der Client kann keine XP oder Level schreiben.
- **Privat by default:** Lebensbereiche und das Radar sieht nur die Person selbst. Gruppen sehen nur Gruppenaufgaben.
- **Sanfte Level-Kurve:** Level L → L+1 braucht `100 + 25 · (L − 1)` XP. Fortschritt bleibt auch nach Monaten spürbar.
- **Kein Schuldgefühl-Design:** keine reißenden Streaks, kein Ranking unter Partner*innen, Erinnerungen ohne Druck.

## Stack

React 19 · TypeScript · Vite · Tailwind CSS 4 · TanStack Query · Recharts · Supabase (Auth, Postgres, RLS) · vite-plugin-pwa

## Einrichtung

1. **Supabase-Projekt anlegen** auf [supabase.com](https://supabase.com) (Region: Frankfurt / `eu-central-1`).
2. **Schema einspielen.** Entweder mit der CLI:
   ```bash
   npx supabase login
   npx supabase link --project-ref <projekt-ref>
   npx supabase db push
   ```
   oder die Dateien aus `supabase/migrations/` der Reihe nach im SQL-Editor des Dashboards ausführen.
3. **Auth einstellen:** Authentication → URL Configuration → Site URL auf die App-Adresse setzen
   (lokal `http://localhost:5173`). Für den Testbetrieb zu zweit kann „Confirm email“ aus bleiben.
4. **App konfigurieren:** `.env.example` nach `.env.local` kopieren und URL + anon key eintragen
   (Project Settings → API).
5. **Starten:**
   ```bash
   npm install
   npm run dev
   ```
   Auf dem Handy im selben WLAN: `npm run dev -- --host` und die angezeigte Netzwerk-Adresse öffnen.

## Befehle

| Befehl | Zweck |
| --- | --- |
| `npm run dev` | Entwicklungsserver |
| `npm run build` | Typprüfung + Produktions-Build |
| `npm test` | Unit-Tests (XP-Kurve, Wiederholungen, Aufwandsvorschlag) |
| `npm run lint` | Linting (oxlint) |

Datenbank-Smoke-Test ohne Supabase (lokales Postgres):
`supabase/tests/local_auth_stub.sql`, dann alle Migrationen, dann `supabase/tests/rls_test.sql` und `supabase/tests/progress_test.sql`.

## Roadmap

Erledigt seit v0.1: Routinen-Player, Entdecken mit Paketen, Push-Erinnerungen, Stufen je Lebensbereich (siehe Git-Verlauf).

1. **Jetzt:** Testphase, Auswertung simulierter Persona-Tests
2. Gemeinsam stärker machen (Einladungslink, Gruppen-Erinnerungen, faire Wochenbilanz)
3. Wochenrückblick
4. App Stores via Capacitor, eigener Name
