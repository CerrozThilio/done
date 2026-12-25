# Redaktionsregeln für die Bibliothek

Eine Vorlage kommt nur hinein, wenn jemand sie wirklich braucht und sie mehr weiß als die Person, die sie öffnet.
Nachfrage entscheidet, was hineinkommt. Qualität entscheidet, ob es drinbleibt: Lieber keine Vorlage als eine mittelmäßige.

## So entsteht eine Vorlage

1. **Bereich:** Was wollen Menschen hier angehen? Umfragen, Beratungsstellen und eigene Nutzungszahlen zählen, Einfälle nicht.
2. **Anliegen:** Ein Satz, den jemand so sagen würde („Ich schlafe schlecht ein“). Drei bis zehn pro Bereich, sie stehen als `A`-Zeilen in `bibliothek.txt`. Eine Vorlage ohne Anliegen gibt es nicht. „Ein Fest feiern“ ist keins, „Kindergeburtstag feiern“ schon.
3. **Möglichkeiten:** Was hilft dabei nachweislich oder erprobt? Mindestens eine unabhängige Quelle lesen, nicht nur verlinken.
4. **Form wählen:**
   - *Routine:* wird wiederholt, dauert höchstens etwa eine Stunde (Date-Abend und Ähnliches ausgenommen).
   - *Einfacher Rhythmus:* eine Routine ohne Ziel, zum Beispiel „Ins Fitnessstudio gehen“. Hier zählt das Hingehen. Wie oft pro Woche, entscheidet die Person beim Übernehmen. Zu jedem Bereich, in dem Menschen irgendwo hingehen, gehört so ein Angebot vor die Pläne.
   - *Zielplan:* hat ein Ende. Reihenfolge folgt aus Fristen oder Aufbau, nicht aus dem Bauch.
   - *Paket:* laufende Aufgaben, die man aufteilen kann.
5. **Ausgestalten und gegenlesen** mit den Fragen unten.

## Fragen vor der Aufnahme

- **Weiß der Schritt etwas?** Eine Zahl, eine Frist, ein Beispielsatz oder der Fehler, den fast alle machen. „Gäste einladen“ fällt durch, „4 Wochen vorher, mit Ende und Frage nach Allergien“ besteht.
- **Wann ist er fertig?** Zwei Menschen müssten sich darüber einig sein.
- **Würde ihn jemand vermissen?** Sonst streichen.
- **Für wen ist sie nicht?** Gehört in „passt“ (in der App: „Für wen“), bei Gesundheit immer mit dem Hinweis, wann ärztliche Hilfe nötig ist.
- **Stimmt die Zahl?** In der Quelle nachlesen. Kleine Studien klein nennen, keine Wirkung versprechen.
- **Gibt es keine Quelle?** Dann steht unter `erfahrung` ehrlich, worauf es beruht.

## Viel gesucht

Was viele Menschen ohnehin suchen, darf nicht fehlen: meistgesehene Videos, beliebte Challenges, Hobby-Umfragen.
- Das Thema übernehmen wir, den Ablauf nicht. Er wird nach den Regeln oben neu aufgebaut, ohne fremde Texte, Namen oder Marken.
- `gefragt` bekommt eine Vorlage nur mit nachgelesenem Beleg (Aufrufe, Umfrage, Suchtrend). „Gefühlt beliebt“ reicht nicht.
- Beliebt heißt nicht wirksam. Wo ein Trend mehr verspricht, als belegt ist, steht das unter `warum`.

## Ton

Kurze, normale Sätze. Kein Druck, keine Angst, keine Werbesprache, keine Sprüche am Satzende. Keine Gedankenstriche, Ausrufezeichen oder Emojis.
Done bietet an und schreibt nicht vor. Asterisk beim Gendern.

## Was automatisch geprüft wird

`npm test` (`src/lib/bibliothek.test.ts`) lässt nichts durch, dem Anliegen, „passt“, „warum“, Quelle oder Grundlage, Prüfdatum oder ein Hinweis je Schritt fehlt. Dazu Längen, Füllsätze und ob die Migration zur Datei passt.
Ob eine Vorlage gut ist, entscheidet weiterhin ein Mensch.

## Aktuell halten

`python3 scripts/gen-bibliothek.py --faellig content/bibliothek.txt` zeigt, was erneut geprüft werden muss: Finanzen nach sechs Monaten, alles andere nach zwölf.
Danach `stand` anpassen und eine neue Migration erzeugen:
`python3 scripts/gen-bibliothek.py content/bibliothek.txt supabase/migrations/<datum>_bibliothek_<name>.sql`
