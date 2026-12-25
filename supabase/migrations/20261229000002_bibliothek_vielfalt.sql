-- Erzeugt von scripts/gen-bibliothek.py aus content/bibliothek.txt. Nicht von Hand ändern.
-- 144 Routinen, 163 Pakete
-- Quelle: bac6a69b5448699d

delete from public.routine_templates where slug not in ('abend-runterfahren', 'schlafrhythmus', 'powernap', 'nachts-wach', 'ruecken-kraeftigen', 'nacken-loesen', 'augen-pause', 'beckenboden', 'bildschirm-pause', 'mehr-schritte', 'runde-nach-dem-essen', 'gesund-vorkochen', 'genug-trinken', 'overnight-oats', 'eiweiss-fruehstueck', 'suppe-auf-vorrat', 'pflanzlich-essen', 'weniger-zucker', 'monat-ohne-alkohol', 'gesund-check', 'blutdruck-messen', 'zaehne-putzen', 'hausapotheke', 'erste-hilfe', 'blut-spenden', 'rauchfrei', 'gym-gehen', 'laufen-gehen', 'schwimmen-gehen', 'kurs-gehen', 'bouldern-gehen', 'sport-daheim', 'kraft-einstieg', 'bodyweight-basics', 'erster-liegestuetz', 'kurzhantel', 'kettlebell', 'studio-ganzkoerper', 'studio-druecken', 'studio-ziehen', 'studio-beine', 'studio-start', 'erster-klimmzug', 'handstand', 'bauch-zehn', 'beine-po', 'pilates-matte', 'pilates-wand', 'sieben-minuten', 'intervall-daheim', 'seilspringen', 'schattenboxen', 'tanzen', 'intervall-lauf', 'lauf-ritual', 'fuenf-km', 'zehn-km', 'halbmarathon', 'lauf-abc', 'intervall-gehen', 'laufband-steigung', 'rad-runde', 'rad-saison', 'schwimm-einheit', 'schwimmen-45', 'sportabzeichen', 'sonnengruss', 'yoga-einstieg', 'yoga-abend', 'yoga-dreissig', 'mobility-morgen', 'dehnen-ganzer-koerper', 'huefte-oeffnen', 'faszienrolle', 'spagat', 'sportverein-beitreten', 'vereinstraining', 'lauftreff', 'samstagslauf', 'freizeitteam', 'team-saison', 'zusammen-trainieren', 'hobbyturnier', 'deep-work', 'pomodoro', 'fuenf-minuten-start', 'homeoffice', 'wochenplanung', 'drei-wichtige', 'posteingang', 'meeting-vorbereiten', 'meetings-weniger', 'postfach-leeren', 'feierabend', 'urlaub-uebergabe', 'mittagspause', 'lernblock', 'pruefung', 'abschlussarbeit', 'karteikarten', 'zehnfinger', 'programmieren', 'online-kurs', 'erfolge-sammeln', 'gehaltsgespraech', 'praesentation', 'mitarbeitergespraech', 'jobwechsel', 'erste-100-tage', 'bewerbung', 'vorstellungsgespraech', 'online-profil', 'gut-kuendigen', 'nebenbei-selbststaendig', 'projektstunde', 'podcast', 'geld-im-griff', 'geld-ueberblick', 'taschengeld', 'notgroschen', 'sparen-52', 'sachen-verkaufen', 'urlaubskasse', 'geschenke-budget', 'einkauf-mit-plan', 'fixkosten', 'monat-ohne-extras', 'umschlaege', 'nebenkosten', 'kfz-versicherung', 'stromanbieter', 'abos-ausmisten', 'konto-wechseln', 'etf-verstehen', 'geld-fuers-kind', 'eigenheim', 'steuer-unterlagen', 'absichern', 'rente-ueberblick', 'schulden-ordnen', 'abend-zu-zweit', 'wochen-checkin', 'sechsunddreissig', 'streit-klaeren', 'paar-rueckblick', 'date-abend', 'paar-spaziergang', 'kochabend', 'handyfrei-zu-zweit', 'fernbeziehung', 'zwoelf-dates', 'kleine-nachricht', 'jahrestag', 'mental-load', 'fairer-haushalt', 'zusammenziehen', 'heiraten', 'baby-fristen', 'reise-zu-zweit', 'gemeinsames-geld', 'antrag', 'freundes-check', 'sonntags-anruf', 'feste-runde', 'dankesbrief', 'alte-freundschaft', 'unter-leute', 'verein-freunde', 'danach-bleiben', 'jemanden-einladen', 'neu-in-der-stadt', 'spieletreff', 'sprachcafe', 'mithelfen', 'eltern-kennenlernen', 'leute-kennenlernen', 'nachbarschaft', 'ehrenamt', 'kind-zeit', 'familienrunde', 'schulwoche', 'vorlesen', 'kinder-abend', 'kochen-mit-kindern', 'kinder-bewegung', 'regentag', 'einschulung', 'essen-einladen', 'kindergeburtstag', 'spieleabend', 'weihnachten', 'silvester', 'runder-geburtstag', 'hochzeitsrede', 'junggesellenabschied', 'familientreffen', 'familienurlaub', 'familienausflug', 'familiengeschichten', 'pflegegrad', 'eltern-technik', 'vorsorge-dokumente', 'lesestunde', 'lesejahr', 'buchclub', 'neues-rezept', 'zehn-gerichte', 'sauerteig', 'brot-backen', 'plaetzchen', 'zeichnen', 'foto-runde', 'fotobuch', 'aquarell', 'fotokurs', 'kurzgeschichte', 'kurs-belegen', 'kursabend', 'instrument-ueben', 'gitarre', 'klavier', 'singen', 'chor-finden', 'probe-gehen', 'sprache-lernen', 'sprache-a2', 'originalsprache', 'huettentour', 'tageswanderung', 'camping', 'voegel', 'wandergruppe', 'balkon-gemuese', 'zimmerpflanzen', 'erste-pflanzen', 'kraeuter', 'gemeinschaftsgarten', 'haekeln', 'naehen', 'moebel-aufarbeiten', 'offene-werkstatt', 'schach', 'knobelpause', 'spiele-regal', 'staedtetrip', 'fernreise', 'ruhiger-morgen', 'schneller-morgen', 'frueher-aufstehen', 'sonntags-reset', 'kalt-duschen', 'pmr', 'mini-meditation', 'atem-seufzen', 'box-atmung', 'bodyscan', 'abend-journal', 'vier-abende-schreiben', 'gedanken-abladen', 'gruebelzeit', 'nein-sagen', 'jahresrueckblick', 'vision-board', 'handy-zeit', 'handyfreies-wochenende', 'solo-date', 'auszeit-tag', 'haut-basis', 'morgen-glow', 'grosse-dusche', 'haare-pflegen', 'naegel', 'fusspflege', 'therapieplatz', 'zehn-minuten-reset', 'waesche-runde', 'papierkram', 'kueche-abends', 'besuch-in-30', 'betten-beziehen', 'bad-gruendlich', 'kueche-gruendlich', 'kuehlschrank', 'fenster', 'fruehjahrsputz', 'wg-wochenplan', 'putzplan-solo', 'familien-aufgaben', 'eine-ecke', 'kleiderschrank', 'dreissig-tage-ausmisten', 'keller', 'fotos-ordnen', 'passwoerter', 'handy-aufraeumen', 'energie-sparen', 'richtig-lueften', 'zimmer-streichen', 'kleine-reparaturen', 'umzug', 'wohnung-finden', 'erste-wohnung', 'hund-versorgen', 'katze-versorgen', 'katze-einzug', 'hund-einzug', 'notvorrat');

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('abend-runterfahren', 'routine', 'Abends runterfahren', 'Eine halbe Stunde zwischen Tag und Bett. Kernstück ist die Liste für morgen.', 'moon', 'Gesundheit', 'Besser schlafen', 'daily'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, 31, 1, 'Du bist abends müde, aber der Kopf arbeitet weiter.', 'In einem Schlaflabor-Versuch mit 57 Erwachsenen schrieben die einen fünf Minuten auf, was in den nächsten Tagen ansteht, die anderen, was sie schon erledigt hatten. Mit der Liste für morgen schliefen sie im Schnitt gut neun Minuten schneller ein.', 'Nur die Liste für morgen.', '[{"label": "Scullin u. a. 2018, Schlaflabor-Studie", "url": "https://pmc.ncbi.nlm.nih.gov/articles/PMC5758411"}, {"label": "Apotheken Umschau, Schlafstörungen", "url": "https://www.apotheken-umschau.de/gesund-bleiben/schlaf/kognitive-verhaltenstherapie-bei-chronischen-schlafstoerungen-wann-sinnvoll-1018963.html"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'abend-runterfahren');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Handy parken', 'Wecker stellen, dann zum Laden in einen anderen Raum.', null, null, 'easy', 'none', '{}', 1),
  ('Liste für morgen', 'Schreib auf, was ansteht. Konkret: „Vermieter wegen Heizung anrufen“ statt „Wohnung“.', 300, null, 'easy', 'none', '{}', 2),
  ('Schlafzimmer lüften', 'Zum Schlafen werden meist etwa 18 Grad empfohlen.', null, null, 'easy', 'none', '{}', 3),
  ('Bettfertig machen', 'Bei gedimmtem Licht, ohne Eile.', null, 600, 'easy', 'none', '{}', 4),
  ('Etwas Ruhiges', 'Lesen oder Musik. Ins Bett gehst du erst, wenn du wirklich müde bist.', null, 900, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'abend-runterfahren';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('schlafrhythmus', 'pack', 'Schlafrhythmus neu aufbauen', 'Rund vier Wochen, in denen eine feste Aufstehzeit den Takt vorgibt.', 'moon-star', 'Gesundheit', 'Besser schlafen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 2, 'Du schläfst unregelmäßig oder liegst oft wach. Bei starker Tagesmüdigkeit trotz genug Schlaf lieber direkt in die Praxis.', 'Feste Zeiten und das Bett nur zum Schlafen sind Bausteine der Verhaltenstherapie bei Schlafstörungen. Der Plan ist die Selbsthilfe-Version davon und ersetzt keine Behandlung.', null, '[{"label": "Apotheken Umschau, Schlafstörungen", "url": "https://www.apotheken-umschau.de/gesund-bleiben/schlaf/kognitive-verhaltenstherapie-bei-chronischen-schlafstoerungen-wann-sinnvoll-1018963.html"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'schlafrhythmus');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Eine Woche Schlafprotokoll führen', 'Morgens vier Angaben: wann im Bett, ungefähr eingeschlafen, wie oft wach, wann aufgestanden. Schätzen reicht, nachts nicht auf die Uhr sehen.', null, null, 'easy', 'none', '{}', 1),
  ('Feste Aufstehzeit festlegen', 'Eine Zeit, die an Arbeitstagen und am Wochenende geht. Sie ist wichtiger als die Zeit, zu der du ins Bett gehst.', null, null, 'easy', 'none', '{}', 2),
  ('Schlafzimmer umräumen', 'Arbeit, Fernseher und Handy raus. Das Bett soll nur noch mit Schlaf und Sex verbunden sein.', null, null, 'easy', 'none', '{}', 3),
  ('Zwei Wochen zur festen Zeit aufstehen', 'Kein Mittagsschlaf. Wenn du nachts etwa 15 Minuten wach liegst: aufstehen, anderer Raum, etwas Eintöniges tun, erst müde zurück.', null, null, 'hard', 'none', '{}', 4),
  ('Noch eine Woche Protokoll führen und vergleichen', 'Schläfst du schneller ein? Bist du seltener wach? Bleib bei dem, was geholfen hat.', null, null, 'easy', 'none', '{}', 5),
  ('Entscheiden, ob du dir Hilfe holst', 'Hausarztpraxis, wenn es nach etwa einem Monat nicht besser ist, besonders bei drei oder mehr schlechten Nächten pro Woche und Erschöpfung am Tag.', null, null, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'schlafrhythmus';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('powernap', 'routine', 'Kurzer Mittagsschlaf', 'Hinlegen, zwanzig Minuten, wieder da. Mit Wecker, damit es kurz bleibt.', 'moon', 'Gesundheit', 'Besser schlafen', 'weekly'::public.recurrence, '{1,2,3,4,5}'::smallint[], 'easy'::public.difficulty, 23, 3, 'Mittags fallen dir die Augen zu. Nicht, wenn du abends schlecht einschläfst. Wer trotz genug Schlaf dauernd müde ist, lässt das ärztlich abklären.', 'Zehn bis dreißig Minuten bleiben in der leichten Schlafphase. Danach droht Tiefschlaf, und du wachst benommen auf. Günstig ist die Zeit zwischen 12 und 14 Uhr, weil später der Nachtschlaf leidet.', 'Zehn Minuten Augen zu, auch ohne zu schlafen.', '[{"label": "DAK, Powernap", "url": "https://www.dak.de/dak/gesundheit/koerper-seele/schlaf/powernap_136110"}]'::jsonb, null, '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'powernap');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Ort abdunkeln', 'Sofa oder zurückgelehnter Stuhl reichen. Ohrstöpsel helfen, Handy auf lautlos.', null, null, 'easy', 'none', '{}', 1),
  ('Wecker auf 20 Minuten', 'Wer mag, trinkt direkt vorher einen Kaffee. Das Koffein wirkt etwa dann, wenn der Wecker klingelt.', null, null, 'easy', 'none', '{}', 2),
  ('Liegen bleiben', 'Einschlafen ist kein Muss. Auch Ruhe zählt.', 1200, null, 'easy', 'none', '{}', 3),
  ('Ans Licht', 'Vorhang auf, ein Glas Wasser, ein paar Schritte.', 120, null, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'powernap';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('nachts-wach', 'routine', 'Nachts wach liegen', 'Für die Nacht, in der es nicht klappt. Am besten vorher einmal durchlesen.', 'moon-star', 'Gesundheit', 'Besser schlafen', 'none'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 19, 4, 'Du wachst nachts auf und denkst dich fest. Bei drei oder mehr schlechten Nächten pro Woche über einen Monat hinweg: Hausarztpraxis.', 'Je länger du dich im Bett ärgerst, desto mehr verknüpft der Kopf das Bett mit Wachsein. Aufstehen und erst müde zurückkommen ist deshalb ein Baustein der Verhaltenstherapie bei Schlafstörungen.', 'Sorge auf einen Zettel, dann anderer Raum.', '[{"label": "Apotheken Umschau, Schlafstörungen", "url": "https://www.apotheken-umschau.de/gesund-bleiben/schlaf/kognitive-verhaltenstherapie-bei-chronischen-schlafstoerungen-wann-sinnvoll-1018963.html"}, {"label": "DAK, Overthinking", "url": "https://www.dak.de/dak/gesundheit/koerper-seele/stress/overthinking_223182"}]'::jsonb, null, '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'nachts-wach');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Uhr umdrehen', 'Rechnen, wie viel Schlaf noch bleibt, hält wach.', null, null, 'easy', 'none', '{}', 1),
  ('Gedanken parken', 'Ein Stichwort auf einen Zettel. Morgen ist Zeit dafür.', 60, null, 'easy', 'none', '{}', 2),
  ('Zwei Minuten ruhig ausatmen', 'Durch die Nase ein, länger durch den Mund aus.', 120, null, 'easy', 'none', '{}', 3),
  ('Anderer Raum', 'Wenn du nach etwa 15 Minuten noch wach bist: gedimmtes Licht, etwas Eintöniges, kein Handy.', null, 900, 'easy', 'none', '{}', 4),
  ('Erst müde zurück ins Bett', 'Die Aufstehzeit am Morgen bleibt trotzdem gleich.', null, null, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'nachts-wach';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('ruecken-kraeftigen', 'routine', 'Rücken stärken am Boden', 'Fünf Übungen für Bauch, Rücken und Becken. Du brauchst nur eine Matte.', 'stretch', 'Gesundheit', 'Rücken und Nacken', 'weekly'::public.recurrence, '{1,3,5}'::smallint[], 'medium'::public.difficulty, 9, 5, 'Der Rücken meldet sich öfter, zum Beispiel vom Sitzen. Nicht bei Taubheit, Lähmung, Fieber oder Problemen auf der Toilette: dann sofort ärztlich abklären.', 'Bei anhaltenden Kreuzschmerzen ist Bewegung laut über 200 Studien die wirksamste Behandlung. Dazu zählen Übungen, die Bauch, Rücken und Becken stabilisieren. Welche Form du wählst, ist weniger wichtig als dranzubleiben.', 'Vierfüßler diagonal und Beckenheben.', '[{"label": "gesundheitsinformation.de, Rücken- und Kreuzschmerzen", "url": "https://www.gesundheitsinformation.de/ruecken-und-kreuzschmerzen.html"}, {"label": "Techniker Krankenkasse, Ganzkörperübungen", "url": "https://www.tk.de/techniker/gesundheit-foerdern/sport-und-bewegung/training/krafttraining-fit-ohne-geraete/kraeftigungsuebungen-2004954"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'ruecken-kraeftigen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Katze-Kuh', 'Auf Händen und Knien: Rücken langsam rund machen, dann sanft durchhängen lassen.', 60, null, 'easy', 'none', '{}', 1),
  ('Vierfüßler diagonal', 'Rechten Arm und linkes Bein strecken, zwei Sekunden halten, wechseln. Zweimal acht pro Seite. Das Becken kippt nicht.', null, 150, 'easy', 'none', '{}', 2),
  ('Beckenheben', 'Auf dem Rücken, Füße aufgestellt. Hüfte hoch, bis Knie, Hüfte und Schultern eine Linie bilden. Zweimal zwölf.', null, 120, 'easy', 'none', '{}', 3),
  ('Unterarmstütz', 'Dreimal 10 Sekunden. Klappt das sauber, steigere dich nach und nach auf 30.', null, 90, 'easy', 'none', '{}', 4),
  ('Seitstütz', 'Dreimal 10 Sekunden pro Seite. Leichter mit den Knien am Boden.', null, 120, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'ruecken-kraeftigen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('nacken-loesen', 'routine', 'Nacken und Schultern lösen', 'Vier Dehnungen für nach dem Schreibtisch. Stuhl und Wand genügen.', 'armchair', 'Gesundheit', 'Rücken und Nacken', 'weekly'::public.recurrence, '{1,2,3,4,5}'::smallint[], 'easy'::public.difficulty, 4, 6, 'Nacken und Schultern sind vom Sitzen fest. Bei Schwindel, Kribbeln oder Schmerzen, die in den Arm ziehen, bitte ärztlich abklären.', 'Die vier Übungen stammen aus dem Dehnprogramm der Techniker Krankenkasse und gehen einmal rundherum: Brust, Seite, Hinterkopf, Rücken. Die Brust ist dabei, weil sie beim Tippen dauernd verkürzt ist.', 'Nur die seitliche Dehnung, beide Seiten.', '[{"label": "Techniker Krankenkasse, Dehnübungen", "url": "https://www.tk.de/techniker/magazin/sport/training/dehnung-brust-nacken-rueckenmuskulatur-2004916"}]'::jsonb, null, '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'nacken-loesen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Brust an der Wand', 'Unterarm senkrecht an die Wand, Ellenbogen knapp über Schulterhöhe. Oberkörper sanft wegdrehen. Je Seite eine halbe Minute.', 60, null, 'easy', 'none', '{}', 1),
  ('Nacken seitlich', 'Im Sitzen Kopf zur Schulter neigen, ohne ihn zu drehen. Den Gegenarm Richtung Boden schieben. Nie ruckartig.', 60, null, 'easy', 'none', '{}', 2),
  ('Hinterkopf', 'Hände am Hinterkopf, Kinn einziehen, Kopf mit wenig Zug nach vorn sinken lassen.', 45, null, 'easy', 'none', '{}', 3),
  ('Vierfüßler lang', 'Auf Knien, Hände weit nach vorn, Brustkorb Richtung Boden schieben. Bauch bleibt fest, damit kein Hohlkreuz entsteht.', 60, null, 'easy', 'none', '{}', 4),
  ('Schultern kreisen', 'Zehnmal langsam nach hinten.', 30, null, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'nacken-loesen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('augen-pause', 'routine', 'Augen vom Bildschirm holen', 'Zwei Minuten Blick in die Ferne, mitten am Arbeitstag.', 'eye', 'Gesundheit', 'Rücken und Nacken', 'weekly'::public.recurrence, '{1,2,3,4,5}'::smallint[], 'easy'::public.difficulty, 2, 7, 'Abends brennen die Augen oder der Blick wird unscharf. Hält das an, gehört es in die Augenarztpraxis.', 'Am Bildschirm blinzelt man seltener, und die Augen stellen stundenlang auf Nähe scharf. Weit schauen und bewusst blinzeln gleicht beides aus.', 'Zwanzig Sekunden aus dem Fenster.', '[]'::jsonb, 'Verbreitete Faustregel aus der Augenoptik: alle 20 Minuten für 20 Sekunden in die Ferne sehen. Die genauen Zahlen sind nicht gut untersucht.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'augen-pause');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Weit schauen', 'Such dir den entferntesten Punkt, den du siehst, und bleib dort.', 40, null, 'easy', 'none', '{}', 1),
  ('Langsam blinzeln', 'Zehnmal, die Lider ganz schließen.', 30, null, 'easy', 'none', '{}', 2),
  ('Augen zudecken', 'Warme Hände locker über die geschlossenen Augen, ohne Druck.', 40, null, 'easy', 'none', '{}', 3),
  ('Abstand prüfen', 'Bildschirm etwa eine Armlänge entfernt, Oberkante knapp unter Augenhöhe, keine Spiegelung vom Fenster.', null, 20, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'augen-pause';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('beckenboden', 'routine', 'Beckenboden stärken', 'Fünf ruhige Übungen, für die du dich nicht umziehen musst.', 'stretch', 'Gesundheit', 'Rücken und Nacken', 'weekly'::public.recurrence, '{1,3,5}'::smallint[], 'easy'::public.difficulty, 6, 8, 'Für alle Geschlechter, etwa nach einer Schwangerschaft oder bei Husten-Niesen-Tröpfeln. Nach einer Geburt erst nach Rücksprache mit Hebamme oder Praxis. Harnverlust ist meist gut behandelbar.', 'Beckenbodentraining gehört bei Harnverlust oft zur Therapie. Die Übungen hat eine Physiotherapeutin für die Apotheken Umschau zusammengestellt, jede wird zehnmal wiederholt.', 'Nur der tiefe Seufzer, zehnmal.', '[{"label": "Apotheken Umschau, Beckenboden", "url": "https://www.apotheken-umschau.de/krankheiten-symptome/nieren-und-harnwegserkrankungen/fuenf-uebungen-fuer-einen-starken-beckenboden-828011.html"}]'::jsonb, null, '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'beckenboden');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Liegende Acht', 'Im Stehen das Becken langsam in einer gedachten Acht kreisen lassen. Zehnmal.', null, 60, 'easy', 'none', '{}', 1),
  ('Becken rollen', 'Aufrecht auf einem Ball oder Kissen sitzen, Becken vor und zurück kippen. Der Oberkörper bleibt ruhig.', null, 60, 'easy', 'none', '{}', 2),
  ('Steif wie ein Stock', 'Auf dem Stuhl mit geradem Rücken vor und zurück pendeln.', null, 60, 'easy', 'none', '{}', 3),
  ('Tiefer Seufzer', 'Auf dem Rücken, Knie gebeugt: tief in den Bauch einatmen, auf „ch“ lang ausatmen und die Fußsohlen in den Boden drücken.', null, 90, 'easy', 'none', '{}', 4),
  ('Gegen die Wand', 'Im Ausfallschritt die Handflächen auf Brusthöhe gegen die Wand drücken, kurz halten, lösen.', null, 60, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'beckenboden';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('bildschirm-pause', 'routine', 'Fünf Minuten gehen', 'Eine Gehpause am Arbeitstag, am besten in der Mitte deiner längsten Sitzstrecke.', 'footprints', 'Gesundheit', 'Weniger sitzen', 'weekly'::public.recurrence, '{1,2,3,4,5}'::smallint[], 'easy'::public.difficulty, 6, 9, 'Du sitzt mehrere Stunden am Stück.', 'Kurze Pausen bis zehn Minuten machen im Schnitt etwas wacher und weniger müde, das zeigt eine Auswertung mit gut 2.300 Menschen. In einem kleinen Versuch mit 11 Personen senkten fünf Minuten Gehen pro halbe Stunde auch Blutzucker und Blutdruck.', 'Einmal Treppe runter und wieder hoch.', '[{"label": "Albulescu u. a. 2022, Auswertung zu kurzen Pausen", "url": "https://pmc.ncbi.nlm.nih.gov/articles/PMC9432722/"}, {"label": "Columbia University, Gehpausen beim Sitzen", "url": "https://www.cuimc.columbia.edu/node/25711"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'bildschirm-pause');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Aufstehen und losgehen', 'Flur, Treppe, einmal um den Block. Das Handy bleibt liegen.', 300, null, 'easy', 'none', '{}', 1),
  ('Wasser auffüllen', 'Auf dem Rückweg.', null, 30, 'easy', 'none', '{}', 2),
  ('Anders weitermachen', 'Fünf Minuten im Stehen oder mit einer anderen Aufgabe wieder einsteigen.', null, null, 'easy', 'none', '{}', 3)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'bildschirm-pause';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('mehr-schritte', 'pack', 'Mehr Schritte in sechs Wochen', 'Vom eigenen Durchschnitt aus in kleinen Stufen, nicht gleich auf 10.000.', 'footprints', 'Gesundheit', 'Weniger sitzen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 10, 'Du kommst an vielen Tagen kaum vor die Tür und willst ohne Sportkleidung anfangen.', 'Eine Auswertung von 57 Studien mit rund 160.000 Menschen zeigt: Der größte Nutzen liegt bis etwa 7.000 Schritte, danach flacht er ab. Die 10.000 stammen vermutlich aus einer Werbekampagne der 1960er.', null, '[{"label": "Ärzteblatt, 7.000 Schritte", "url": "https://www.aerzteblatt.de/news/schon-7000-schritte-am-tag-sind-gut-fur-die-gesundheit"}]'::jsonb, null, '2026-12-24'::date, 'Tägliches Gehen gehört zu den beliebtesten Themen für 30-Tage-Challenges.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'mehr-schritte');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Eine Woche nur zählen', 'Handy in die Hosentasche, nichts ändern. Am Ende den Durchschnitt aufschreiben.', null, null, 'easy', 'none', '{}', 1),
  ('1.000 Schritte drauflegen', 'Das sind etwa zehn Minuten Gehen. Leg sie auf eine feste Stelle: nach dem Mittag oder eine Haltestelle früher aussteigen.', null, null, 'easy', 'none', '{}', 2),
  ('Zwei Wochen halten', 'Zählt als geschafft, wenn es an fünf von sieben Tagen klappt.', null, null, 'medium', 'none', '{}', 3),
  ('Noch einmal 1.000 dazu', 'Diesmal in der längsten Sitzstrecke deines Tages, zum Beispiel beim Telefonieren.', null, null, 'easy', 'none', '{}', 4),
  ('Regenplan festlegen', 'Treppenhaus, Einkaufszentrum oder ein langer Weg zum Supermarkt. Ohne Plan B endet es beim ersten Schauer.', null, null, 'easy', 'none', '{}', 5),
  ('Deine feste Zahl wählen', 'Alles bis rund 7.000 bringt spürbar etwas, auch 5.000 sind viel besser als 2.000.', null, null, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'mehr-schritte';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('runde-nach-dem-essen', 'routine', 'Eine Runde nach dem Essen', 'Fünfzehn Minuten um den Block, bevor das Sofa gewinnt.', 'footprints', 'Gesundheit', 'Weniger sitzen', 'daily'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 15, 11, 'Nach dem Essen wirst du schwer und müde.', 'Direkt nach dem Essen braucht es keinen Extra-Termin: Schuhe an, solange der Tisch noch steht. Leichte Bewegung hilft außerdem, dass der Blutzucker weniger stark ansteigt.', 'Fünf Minuten bis zur nächsten Ecke und zurück.', '[]'::jsonb, 'Bewährte Gewohnheit. Wie stark der Effekt ist, hängt von Mahlzeit, Tempo und Person ab.', '2026-12-24'::date, 'Rund 60 Prozent der Menschen in Deutschland gehen regelmäßig spazieren.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'runde-nach-dem-essen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Schuhe an', 'Noch vor dem Abräumen. Wer erst sitzt, bleibt sitzen.', null, 60, 'easy', 'none', '{}', 1),
  ('Gemütlich losgehen', 'So, dass du dich unterhalten kannst. Zu zweit geht es leichter.', 780, null, 'easy', 'none', '{}', 2),
  ('Letzte Minute langsam', 'Drei Dinge benennen, die du gerade hörst.', 60, null, 'easy', 'none', '{}', 3)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'runde-nach-dem-essen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('gesund-vorkochen', 'routine', 'Ofengemüse für drei Tage', 'Ein Blech, ein Topf, drei Mittagessen. Rund eine Stunde, davon die Hälfte Wartezeit.', 'salad', 'Gesundheit', 'Besser essen', 'weekly'::public.recurrence, '{7}'::smallint[], 'medium'::public.difficulty, 56, 12, 'Mittags wird es sonst oft Bäcker oder Lieferdienst.', 'Das Rezept folgt den Empfehlungen: viel Gemüse und Hülsenfrüchte, die mindestens einmal pro Woche auf den Tisch sollen. Drei Portionen, weil Vorgekochtes gekühlt in zwei bis drei Tagen gegessen sein sollte.', 'Nur das Blech. Dazu Brot statt Reis.', '[{"label": "Bundesinstitut für Risikobewertung, Vorkochen", "url": "https://www.bfr.bund.de/fragen-und-antworten/thema/vorkochen-fuer-mehrere-tage/"}, {"label": "gesund.bund.de, Gesunde Ernährung", "url": "https://gesund.bund.de/gesunde-ernaehrung"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'gesund-vorkochen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Ofen auf 200 Grad', 'Umluft 180. Blech mit Backpapier belegen.', null, 60, 'easy', 'none', '{}', 1),
  ('Gemüse schneiden', 'Etwa ein Kilo, was da ist: Paprika, Zucchini, Möhren, Zwiebeln. Harte Sorten kleiner schneiden als weiche.', null, 720, 'easy', 'none', '{}', 2),
  ('Aufs Blech', 'Zwei Dosen Kichererbsen abgießen und dazugeben. Drei Esslöffel Öl, Salz, Paprikapulver, mischen.', null, 240, 'easy', 'none', '{}', 3),
  ('Backen und Reis kochen', '225 Gramm Reis für drei Portionen. Das Gemüse nach der Hälfte wenden.', 1800, null, 'easy', 'none', '{}', 4),
  ('Soße rühren', '200 Gramm Joghurt, Saft einer halben Zitrone, Salz. Getrennt aufbewahren.', null, 180, 'easy', 'none', '{}', 5),
  ('Portionieren und kühlen', 'In flache Dosen füllen, dann kühlt es schneller. In den Kühlschrank, sobald es nicht mehr dampft.', null, 300, 'easy', 'none', '{}', 6),
  ('Beschriften', 'Datum drauf. Beim Aufwärmen muss alles richtig heiß werden, mindestens 70 Grad für zwei Minuten.', null, 60, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'gesund-vorkochen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('genug-trinken', 'routine', 'Genug trinken über den Tag', 'Sechs Gläser, an feste Momente geknüpft.', 'droplets', 'Gesundheit', 'Besser essen', 'daily'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 2, 13, 'Du merkst abends, dass du kaum getrunken hast. Bei Herz- oder Nierenkrankheiten gilt die Menge, die deine Praxis nennt.', 'Als Richtwert nennt die Deutsche Gesellschaft für Ernährung mindestens 1,5 Liter am Tag, bei Hitze und Sport mehr. Auf Vorrat trinken funktioniert nicht, deshalb verteilt die Routine die Gläser.', 'Eine gefüllte Flasche auf den Tisch stellen.', '[{"label": "Verbraucherzentrale, Trinkmenge", "url": "https://www.verbraucherzentrale.de/wissen/lebensmittel/gesund-ernaehren/wie-viel-sollte-man-am-tag-trinken-24202"}]'::jsonb, null, '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'genug-trinken');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Glas nach dem Aufstehen', 'Steht am Abend vorher schon bereit.', null, 20, 'easy', 'none', '{}', 1),
  ('Flasche füllen und sichtbar hinstellen', 'Ein Liter Leitungswasser deckt den Großteil. Kaffee und Tee zählen mit.', null, 30, 'easy', 'none', '{}', 2),
  ('Glas zu jeder Mahlzeit', 'Dreimal, ohne darüber nachzudenken.', null, 30, 'easy', 'none', '{}', 3),
  ('Geschmack ändern', 'Zitronenschale, Minze, Gurke oder Ingwer. Schorle am besten ein Teil Saft auf drei Teile Wasser.', null, 30, 'easy', 'none', '{}', 4),
  ('Nachmittags kurz prüfen', 'Halbe Flasche noch voll? Jetzt ein Glas, nicht alles um zehn Uhr abends.', null, 20, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'genug-trinken';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('overnight-oats', 'routine', 'Overnight Oats für morgen', 'Fünf Minuten am Abend, morgens nur noch Obst drauf.', 'utensils', 'Gesundheit', 'Besser essen', 'weekly'::public.recurrence, '{7,2,4}'::smallint[], 'easy'::public.difficulty, 4, 14, 'Morgens fehlt die Zeit und es wird ein süßes Teilchen.', 'Fertigmüsli enthält oft viel Zucker. Selbst gemischt bestimmst du die Menge. Haferflocken weichen über Nacht, darum entfällt das Kochen.', 'Haferflocken und Milch ins Glas, Rest morgen.', '[{"label": "Verbraucherzentrale, Weniger Zucker", "url": "https://www.verbraucherzentrale.de/wissen/lebensmittel/kennzeichnung-und-inhaltsstoffe/weniger-zucker-im-alltag-so-ists-moeglich-81615"}]'::jsonb, null, '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'overnight-oats');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Glas füllen', '50 Gramm Haferflocken, 150 Milliliter Milch oder Pflanzendrink, zwei Esslöffel Joghurt.', null, 60, 'easy', 'none', '{}', 1),
  ('Etwas zum Quellen', 'Ein Esslöffel Chia- oder Leinsamen macht es cremig.', null, 20, 'easy', 'none', '{}', 2),
  ('Süße ohne Zucker', 'Zimt und eine halbe zerdrückte Banane reichen meist.', null, 60, 'easy', 'none', '{}', 3),
  ('Umrühren und kalt stellen', 'Deckel drauf, mindestens vier Stunden. Im Kühlschrank etwa zwei bis drei Tage haltbar.', null, 30, 'easy', 'none', '{}', 4),
  ('Morgens belegen', 'Obst und Nüsse erst jetzt, sonst werden sie weich.', null, 60, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'overnight-oats';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('eiweiss-fruehstueck', 'routine', 'Herzhaftes Eiweißfrühstück', 'Eier oder Hüttenkäse, Brot, Gemüse. In zehn Minuten auf dem Teller.', 'chef-hat', 'Gesundheit', 'Besser essen', 'weekly'::public.recurrence, '{2,4,6}'::smallint[], 'easy'::public.difficulty, 16, 15, 'Nach süßem Frühstück hast du um zehn wieder Hunger. Bei Nierenkrankheiten die Eiweißmenge ärztlich besprechen.', 'Eiweiß sättigt länger als Weißbrot mit Marmelade. Mit Vollkorn und Gemüse kommt gleich Ballaststoff dazu.', 'Hüttenkäse auf Vollkornbrot, Pfeffer, fertig.', '[]'::jsonb, 'Übliche Küchenpraxis. Mengen für eine Person, nach Hunger anpassen.', '2026-12-24'::date, 'Eiweißreich ist einer der Ernährungstrends 2026.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'eiweiss-fruehstueck');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Gemüse schneiden', 'Eine Handvoll Tomaten, Paprika oder Spinat vom Vortag.', null, 90, 'easy', 'none', '{}', 1),
  ('Zwei Eier in die Pfanne', 'Oder 200 Gramm Hüttenkäse, Skyr oder gewürzter Seidentofu.', null, 240, 'easy', 'none', '{}', 2),
  ('Vollkornbrot rösten', 'Eine Scheibe, solange die Eier stocken.', null, 60, 'easy', 'none', '{}', 3),
  ('Im Sitzen essen', 'Ohne Bildschirm merkst du früher, wann du satt bist.', null, 600, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'eiweiss-fruehstueck';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('suppe-auf-vorrat', 'routine', 'Ein großer Topf Suppe', 'Rote Linsensuppe für heute, morgen und den Gefrierschrank.', 'chef-hat', 'Gesundheit', 'Besser essen', 'weekly'::public.recurrence, '{7}'::smallint[], 'easy'::public.difficulty, 32, 16, 'Du kochst ungern jeden Tag, aber isst gern warm.', 'Rote Linsen müssen nicht einweichen und sind in einer Viertelstunde gar. Sechs Portionen heißt: zwei frisch, vier eingefroren für Tage ohne Plan.', 'Halbe Menge, nichts einfrieren.', '[]'::jsonb, 'Klassisches Vorratskochen. Menge für sechs Portionen.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'suppe-auf-vorrat');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Zwiebeln und Möhren anschwitzen', 'Zwei Zwiebeln, vier Möhren, zwei Esslöffel Öl.', null, 480, 'easy', 'none', '{}', 1),
  ('Gewürze kurz mitrösten', 'Je ein Teelöffel Kreuzkümmel und Paprika. Eine Minute, dann riecht es nussig.', 60, null, 'easy', 'none', '{}', 2),
  ('Linsen und Brühe dazu', '400 Gramm rote Linsen, eine Dose Tomaten, 1,5 Liter Brühe.', null, 120, 'easy', 'none', '{}', 3),
  ('Köcheln lassen', 'Deckel schräg auflegen und ab und zu rühren, Linsen setzen an.', 900, null, 'easy', 'none', '{}', 4),
  ('Abschmecken', 'Zitronensaft zum Schluss macht mehr aus als noch mehr Salz.', null, 60, 'easy', 'none', '{}', 5),
  ('Portionieren', 'Vier Gläser oder Dosen, nicht ganz voll. Datum drauf, im Gefrierfach etwa drei Monate gut.', null, 300, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'suppe-auf-vorrat';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('pflanzlich-essen', 'pack', 'Vier Wochen pflanzlich essen', 'Erst ersetzen, was du ohnehin oft isst, dann Neues dazunehmen.', 'sprout', 'Gesundheit', 'Besser essen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 17, 'Du bist neugierig, im Januar machen viele mit. In Schwangerschaft, Stillzeit, für Kinder oder bei Essstörungen vorher fachlich beraten lassen.', 'Die meisten kochen nur eine Handvoll Gerichte im Wechsel. Wer diese umbaut, muss nicht täglich neu nachdenken.', null, '[]'::jsonb, 'Übliches Vorgehen bei Ernährungsumstellungen. Kein Gesundheitsversprechen.', '2026-12-24'::date, 'Der Veganuary findet jeden Januar weltweit statt.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'pflanzlich-essen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Deine sieben Standardgerichte aufschreiben', 'Ehrlich, auch Nudeln mit Pesto. Das ist deine Arbeitsliste.', null, null, 'easy', 'none', '{}', 1),
  ('Bei drei davon eine Zutat tauschen', 'Linsen statt Hack, Räuchertofu statt Speck, Hafersahne statt Sahne.', null, null, 'easy', 'none', '{}', 2),
  ('Grundvorrat einkaufen', 'Kichererbsen, Linsen, Tofu, Nüsse, Hafer- oder Sojadrink mit Calcium, Sojasauce.', null, null, 'easy', 'none', '{}', 3),
  ('Frühstück und Snack klären', 'Hier fällt man am ehesten zurück. Zwei feste Varianten reichen für vier Wochen.', null, null, 'easy', 'none', '{}', 4),
  ('Einmal auswärts essen', 'Indische, libanesische und äthiopische Küche haben fast immer etwas ohne Umwege.', null, null, 'easy', 'none', '{}', 5),
  ('Vitamin B12 klären', 'Wer länger dabei bleibt, braucht ein Präparat. B12 kommt in pflanzlichen Lebensmitteln praktisch nicht vor.', null, null, 'easy', 'none', '{}', 6),
  ('Am Ende entscheiden', 'Was bleibt? Auch drei pflanzliche Tage pro Woche sind ein Ergebnis.', null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'pflanzlich-essen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('weniger-zucker', 'pack', 'Vier Wochen weniger Zucker', 'Jede Woche eine Quelle, angefangen bei den Getränken.', 'salad', 'Gesundheit', 'Weniger Zucker und Alkohol', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 18, 'Süßes läuft nebenbei mit und du willst es wieder bewusst essen. Bei Diabetes oder Essstörung bitte mit deiner Praxis abstimmen.', 'Schrittweise reduzieren gibt dem Geschmack Zeit. Die Verbraucherzentrale rät, die Süße langsam zu verringern statt auf Süßstoff umzusteigen, weil sonst die Gewöhnung an sehr Süßes bleibt.', null, '[{"label": "Verbraucherzentrale, Weniger Zucker", "url": "https://www.verbraucherzentrale.de/wissen/lebensmittel/kennzeichnung-und-inhaltsstoffe/weniger-zucker-im-alltag-so-ists-moeglich-81615"}]'::jsonb, null, '2026-12-24'::date, 'Ohne Zucker gehört zu den beliebtesten Themen für 30-Tage-Challenges.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'weniger-zucker');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Drei Tage aufschreiben, wo Zucker steckt', 'Auch Ketchup, Müsli und Fruchtjoghurt. In der Zutatenliste gilt: je weiter vorn, desto mehr ist drin.', null, null, 'easy', 'none', '{}', 1),
  ('Woche 1: Getränke umstellen', 'Limo und Eistee weglassen. Schorle eins zu drei mischen, in den Kaffee jeden Tag etwas weniger Zucker.', null, null, 'medium', 'none', '{}', 2),
  ('Woche 2: Frühstück selbst mischen', 'Haferflocken, Nüsse, Trockenfrüchte. Fruchtjoghurt halb und halb mit Naturjoghurt strecken.', null, null, 'easy', 'none', '{}', 3),
  ('Woche 3: Soßen und Fertiges prüfen', 'Auf Sirup, Dextrose und Maltose achten. Mehrere Zuckerarten stehen einzeln weiter hinten, zusammen sind sie viel.', null, null, 'easy', 'none', '{}', 4),
  ('Woche 4: Süßes nur noch mit Platz', 'Ein Stück Schokolade am Tisch, langsam. Nichts mehr aus der Tüte beim Arbeiten.', null, null, 'easy', 'none', '{}', 5),
  ('Vergleichen', 'Koste ein Getränk von vor vier Wochen. Vielen ist es jetzt zu süß.', null, null, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'weniger-zucker';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('monat-ohne-alkohol', 'pack', 'Ein Monat ohne Alkohol', 'Vier Wochen Pause, mit Plan für die Abende, an denen es schwer wird.', 'wine', 'Gesundheit', 'Weniger Zucker und Alkohol', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 19, 'Du trinkst gelegentlich und willst Abstand. Wer täglich oder viel trinkt, spricht vorher mit der Hausarztpraxis: Ein plötzlicher Entzug kann gefährlich sein.', 'In einer Befragung von Teilnehmenden schliefen 71 Prozent besser und 80 Prozent hatten ihr Trinken danach besser im Griff. Im Schnitt tranken sie später etwa an einem Tag pro Woche weniger. Es sind Selbstauskünfte.', null, '[{"label": "AOK, Alkoholverzicht", "url": "https://www.aok.de/pk/magazin/ernaehrung/gesunde-ernaehrung/so-gesund-ist-alkoholverzicht/"}]'::jsonb, null, '2026-12-24'::date, 'Ohne Alkohol gehört zu den beliebtesten Themen für 30-Tage-Challenges.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'monat-ohne-alkohol');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Start- und Enddatum festlegen', 'Ein ganzer Kalendermonat ist am leichtesten zu merken und zu erklären.', null, null, 'easy', 'none', '{}', 1),
  ('Einer Person davon erzählen', 'Noch besser: jemanden finden, der mitmacht.', null, null, 'easy', 'none', '{}', 2),
  ('Zwei Getränke finden, die du wirklich magst', 'Alkoholfreies Bier, Tonic mit Rosmarin, Ingwerschorle. Kalt stellen, bevor der erste Freitag kommt.', null, null, 'easy', 'none', '{}', 3),
  ('Satz fürs Ablehnen überlegen', '„Ich mache diesen Monat Pause“ reicht. Eine Begründung schuldest du niemandem.', null, null, 'easy', 'none', '{}', 4),
  ('Schwierige Termine umplanen', 'Geburtstag, Stammtisch, Feierabendbier: später kommen, früher gehen oder Frühstück statt Bar.', null, null, 'easy', 'none', '{}', 5),
  ('Nach zwei Wochen kurz notieren', 'Schlaf, Laune, Geld. Zittern, Schwitzen oder starke Unruhe sind ein Fall für die Arztpraxis.', null, null, 'medium', 'none', '{}', 6),
  ('Regel für danach formulieren', 'Zum Beispiel „nur am Wochenende“ oder „nie allein“. Ohne Regel ist man im März wieder beim Alten.', null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'monat-ohne-alkohol';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('gesund-check', 'pack', 'Vorsorge auf Stand bringen', 'Einmal prüfen, was dir in deinem Alter zusteht, und die Termine vereinbaren.', 'stethoscope', 'Gesundheit', 'Vorsorge', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 20, 'Du weißt nicht genau, wann du zuletzt bei welcher Untersuchung warst.', 'Was die gesetzliche Kasse zahlt, hängt von Alter und Geschlecht ab. Die Hinweise nennen die wichtigsten Grenzen. Ob du eine Untersuchung machst, entscheidest du.', null, '[{"label": "gesund.bund.de, Krebsfrüherkennung", "url": "https://gesund.bund.de/krebsfrueherkennung"}, {"label": "Verbraucherzentrale, Früherkennung", "url": "https://www.verbraucherzentrale.de/wissen/gesundheit-pflege/krankenversicherung/frueherkennung-von-krankheiten-kostenlose-gesundheitschecks-10429"}, {"label": "Verbraucherzentrale NRW, Bonusheft", "url": "https://www.verbraucherzentrale.nrw/wissen/gesundheit-pflege/aerzte-und-kliniken/bonusheft-beim-zahnarzt-pflegen-lohnt-sich-67372"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'gesund-check');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Aufschreiben, wann du zuletzt wo warst', 'Hausarzt, Zahnarzt, Haut, Gynäkologie oder Urologie. Unsicher? Die Praxis sagt es dir am Telefon.', null, null, 'easy', 'none', '{}', 1),
  ('Gesundheits-Check-up vereinbaren', 'Zwischen 18 und 34 einmal, ab 35 alle drei Jahre. Impfpass mitnehmen und Auffrischungen gleich ansprechen.', null, null, 'easy', 'none', '{}', 2),
  ('Zahnkontrolle vereinbaren und Bonusheft mitnehmen', 'Ein Stempel pro Jahr. Nach fünf lückenlosen Jahren zahlt die Kasse 70 statt 60 Prozent Zuschuss zum Zahnersatz, nach zehn Jahren 75.', null, null, 'easy', 'none', '{}', 3),
  ('Krebsfrüherkennung für dein Alter klären', 'Haut ab 35 alle zwei Jahre. Darm ab 50. Gebärmutterhals ab 20, Brust abtasten ab 30, Mammografie von 50 bis 75. Prostata ab 45.', null, null, 'medium', 'none', '{}', 4),
  ('Nächste Termine gleich in den Kalender', 'Trag ein, wann die nächste Runde fällig ist. Dann musst du dir nichts merken.', null, null, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'gesund-check';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('blutdruck-messen', 'routine', 'Blutdruck richtig messen', 'Neun Minuten, immer zur gleichen Zeit. Die ersten fünf sitzt du nur.', 'heart', 'Gesundheit', 'Vorsorge', 'daily'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 9, 21, 'Deine Praxis hat dich gebeten zu messen oder du willst deine Werte kennen. Die Werte bewertet die Praxis, nicht die App.', 'Die Deutsche Hochdruckliga empfiehlt fünf Minuten Ruhe und drei Messungen im Abstand von einer Minute. Notiert wird der Mittelwert aus der zweiten und dritten, weil die erste oft zu hoch ausfällt.', 'Fünf Minuten sitzen, zweimal messen, zweiten Wert notieren.', '[{"label": "Deutsche Hochdruckliga, Richtig messen", "url": "https://www.hochdruckliga.de/fileadmin/downloads/patienten/blutdruckpass/DHL-Richtig-Blutdruckmessen-in-5-Schritten.pdf"}]'::jsonb, null, '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'blutdruck-messen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Zur Ruhe kommen', 'Sitzen, beide Füße am Boden, nicht reden, kein Handy.', 300, null, 'easy', 'none', '{}', 1),
  ('Manschette anlegen', 'Auf Herzhöhe. Beim Handgelenkgerät den Arm auf ein Kissen legen.', null, 40, 'easy', 'none', '{}', 2),
  ('Erste Messung', 'Diesen Wert lässt du weg.', 60, null, 'easy', 'none', '{}', 3),
  ('Zweite Messung', 'Nach einer Minute Pause.', 60, null, 'easy', 'none', '{}', 4),
  ('Dritte Messung', 'Wieder nach einer Minute.', 60, null, 'easy', 'none', '{}', 5),
  ('Mittelwert eintragen', 'Aus Messung zwei und drei. Bei Tabletten morgens vor der Einnahme messen.', null, 40, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'blutdruck-messen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('zaehne-putzen', 'routine', 'Zähne gründlich pflegen', 'Drei Minuten putzen, dann die Zwischenräume. Danach nur ausspucken.', 'sparkle', 'Gesundheit', 'Vorsorge', 'daily'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 5, 22, 'Du putzt eher nach Gefühl. Blutet das Zahnfleisch länger als etwa eine Woche, gehört das in die Zahnarztpraxis.', 'Eine einzig richtige Technik gibt es laut AOK nicht, aber eine feste Reihenfolge vergisst keine Fläche. Nicht kräftig ausspülen, damit das Fluorid auf den Zähnen bleibt.', 'Zwei Minuten putzen, Zwischenräume heute Abend.', '[{"label": "AOK, Zähne putzen", "url": "https://www.aok.de/pk/magazin/koerper-psyche/zaehne/zahn-und-mundhygiene-wie-sie-richtig-zaehne-putzen/"}]'::jsonb, null, '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'zaehne-putzen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Kauflächen', 'Kurze Bewegungen vor und zurück, wenig Druck. Etwa 200 Gramm reichen, das lässt sich auf der Küchenwaage testen.', 45, null, 'easy', 'none', '{}', 1),
  ('Außenflächen', 'Zähne aufeinander, kleine Kreise, oben und unten.', 60, null, 'easy', 'none', '{}', 2),
  ('Innenflächen', 'Vom Zahnfleisch zum Zahn. Hier wird am häufigsten geschlampt.', 75, null, 'easy', 'none', '{}', 3),
  ('Zwischenräume', 'Zahnseide bei engen, Bürstchen bei breiteren Lücken. Einmal am Tag, am besten abends.', 120, null, 'easy', 'none', '{}', 4),
  ('Ausspucken, kaum spülen', 'Zahncreme mit bis zu 1.500 ppm Fluorid für Erwachsene.', null, 10, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'zaehne-putzen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('hausapotheke', 'pack', 'Hausapotheke auf Stand bringen', 'Ausräumen, aussortieren, ergänzen. Danach reicht einmal im Jahr.', 'package', 'Gesundheit', 'Vorsorge', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 23, 'Irgendwo liegt eine Schachtel mit Salben von 2019.', 'Grundlage ist die Checkliste der Bundesvereinigung Deutscher Apothekerverbände. Aussortiert wird zuerst, damit du nichts doppelt kaufst.', null, '[{"label": "ABDA, Checkliste Hausapotheke", "url": "https://www.ABDA.de/fileadmin/user_upload/assets/Oeffentlichkeitsarbeit/Hausapotheke/Checkliste_Hausapotheke.pdf"}]'::jsonb, null, '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'hausapotheke');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Alles auf den Tisch', 'Auch Bad, Nachttisch, Handtasche und Auto.', null, null, 'easy', 'none', '{}', 1),
  ('Abgelaufenes und Rezeptpflichtiges von früher raus', 'Alte Antibiotika nicht aufheben. In den meisten Orten dürfen Medikamente in den Restmüll, nie in die Toilette.', null, null, 'easy', 'none', '{}', 2),
  ('Wunden und Verbände prüfen', 'Pflaster, Mullkompressen, Binden, Dreiecktuch, Schere, Zeckenpinzette, Einmalhandschuhe, Desinfektionsmittel.', null, null, 'easy', 'none', '{}', 3),
  ('Mittel für häufige Beschwerden ergänzen', 'Schmerz und Fieber, Erkältung, Durchfall, Allergie. In der Apotheke kurz fragen, was sich mit deinen Medikamenten verträgt.', null, null, 'easy', 'none', '{}', 4),
  ('Kindersicher und trocken verstauen', 'Schlafzimmer oder Flur, abschließbar. Im Bad ist es zu feucht und zu warm. Kühlkompresse ins Gefrierfach.', null, null, 'easy', 'none', '{}', 5),
  ('Nummern innen anbringen', '112, 116117 für den ärztlichen Bereitschaftsdienst, Giftnotruf deines Bundeslands, Hausarztpraxis.', null, null, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'hausapotheke';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('erste-hilfe', 'pack', 'Erste Hilfe auffrischen', 'Vom letzten Kurs vor zehn Jahren zurück zu „ich weiß, was ich tue“.', 'cross', 'Gesundheit', 'Vorsorge', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 24, 'Dein Kurs war für den Führerschein.', 'Nach wenigen Minuten ohne Sauerstoff nimmt das Gehirn Schaden, und der Rettungswagen braucht länger. In Deutschland beginnen nur rund 40 von 100 Umstehenden mit der Wiederbelebung, in Schweden etwa 80.', null, '[{"label": "Apotheken Umschau, Erste Hilfe", "url": "https://www.apotheken-umschau.de/therapie/erste-hilfe/erste-hilfe-wissen-auffrischen-1058735.html"}]'::jsonb, null, '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'erste-hilfe');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Letztes Kursdatum nachsehen', 'Das Rote Kreuz empfiehlt, spätestens alle zwei Jahre aufzufrischen.', null, null, 'easy', 'none', '{}', 1),
  ('Kurs buchen', 'Auffrischung ab 90 Minuten, Grundkurs bis zu einem Tag, etwa 20 bis 65 Euro. Zu zweit anmelden, dann geht ihr auch hin.', null, null, 'easy', 'none', '{}', 2),
  ('Prüfen, rufen, drücken lernen', 'Ansprechen und Atmung prüfen, 112 anrufen, fest und schnell in der Mitte des Brustkorbs drücken.', null, null, 'easy', 'none', '{}', 3),
  ('Kurs besuchen', 'Frag gezielt nach dem, was dir Sorgen macht: verschluckte Kinder, Schlaganfall, Verbrennungen.', null, null, 'medium', 'none', '{}', 4),
  ('Nächsten Defibrillator finden', 'Am Arbeitsplatz, im Sportverein und in deiner Straße. Oft hängen sie in Bankfilialen und Bahnhöfen.', null, null, 'easy', 'none', '{}', 5),
  ('Verbandkasten im Auto prüfen', 'Ablaufdatum steht außen auf der Packung.', null, null, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'erste-hilfe';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('blut-spenden', 'pack', 'Zum ersten Mal Blut spenden', 'Vom Selbstcheck bis zum Snack danach. Dauert insgesamt etwa eine Stunde.', 'droplets', 'Gesundheit', 'Vorsorge', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 25, 'Du bist mindestens 18, wiegst ab 50 Kilo und fühlst dich gesund.', 'Viele Spenden scheitern an Kleinigkeiten: kein Ausweis, nichts gegessen, frisches Tattoo. Der Plan räumt sie vorher aus dem Weg.', null, '[{"label": "Apotheken Umschau, Blutspende", "url": "https://www.apotheken-umschau.de/mein-koerper/blut/blutspende-was-sie-wissen-sollten-747229.html"}]'::jsonb, null, '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'blut-spenden');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Selbst prüfen, ob du darfst', 'Medikamente, Reisen, Tattoos und Erkrankungen können sperren. Die Spendedienste haben dafür einen Online-Check.', null, null, 'easy', 'none', '{}', 1),
  ('Termin buchen', 'Beim Blutspendedienst in deiner Region oder in der Uniklinik.', null, null, 'easy', 'none', '{}', 2),
  ('Am Vortag vorbereiten', 'Viel Wasser, kein Alkohol, kein Cannabis.', null, null, 'easy', 'none', '{}', 3),
  ('Am Tag leicht essen', 'Nicht nüchtern kommen. Ausweis einstecken, danach keinen Sport einplanen.', null, null, 'easy', 'none', '{}', 4),
  ('Spenden', 'Fragebogen, Gespräch, kurzer Check von Blutdruck, Temperatur und Eisenwert. Die Entnahme selbst dauert etwa zehn Minuten.', null, null, 'easy', 'none', '{}', 5),
  ('30 Minuten ausruhen', 'Essen und trinken. Wird dir schwindelig, sofort hinlegen und Bescheid sagen.', null, null, 'easy', 'none', '{}', 6),
  ('Nächsten Termin überlegen', 'Frühestens nach acht Wochen, empfohlen werden zwölf.', null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'blut-spenden';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('rauchfrei', 'pack', 'Rauchfrei in zehn Tagen starten', 'Eine Woche beobachten, ein fester Stopptag, dann die ersten Wochen überstehen.', 'wind', 'Gesundheit', 'Rauchfrei werden', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 26, 'Du willst aufhören und hast in den nächsten zehn Tagen keine Ausnahmesituation.', 'Der Ablauf folgt der Broschüre des Bundesinstituts für Öffentliche Gesundheit: erst verstehen, wann du rauchst, dann an einem festen Tag ganz aufhören statt langsam zu reduzieren.', null, '[{"label": "„Ja, ich werde rauchfrei“, Broschüre des BIÖG", "url": "https://www.uni-wuerzburg.de/fileadmin/99122100/2025/ja__ich_werde_rauchfrei_bioeg.pdf"}, {"label": "Deutsches Krebsforschungszentrum, Tipps zum Rauchstopp", "url": "https://www.dkfz.de/fileadmin/user_upload/Krebspraevention/Download/pdf/Infografiken_und_Faltblaetter/2026_10-hilfreiche-Tipps-damit-der-Rauchstopp-gelingt.pdf"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'rauchfrei');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('An drei Tagen jede Zigarette notieren', 'Zwei Arbeitstage, ein freier Tag. Uhrzeit, Situation und wie wichtig sie war, von 0 bis 5.', null, null, 'easy', 'none', '{}', 1),
  ('Stopptag festlegen', 'Innerhalb der nächsten zehn Tage. Erzähl zwei Menschen davon.', null, null, 'easy', 'none', '{}', 2),
  ('Für die drei wichtigsten Zigaretten einen Ersatz planen', 'Aus deinen Notizen: Was machst du stattdessen nach dem Essen, beim Kaffee, in der Pause? Ein Glas Wasser, ein paar Schritte, jemanden anrufen.', null, null, 'medium', 'none', '{}', 3),
  ('Unterstützung klären', 'Kostenlose Beratung: 0800 8313131. Nikotinersatz oder Medikamente besprichst du in der Hausarztpraxis oder Apotheke.', null, null, 'easy', 'none', '{}', 4),
  ('Am Vorabend alles wegwerfen', 'Zigaretten, Feuerzeuge, Aschenbecher. Auch die Reserve im Auto.', null, null, 'easy', 'none', '{}', 5),
  ('Stopptag: keine einzige', 'Die ersten zwei Tage sind meist die schwersten. Das Verlangen kommt plötzlich und geht auch wieder.', null, null, 'hard', 'none', '{}', 6),
  ('Zehn Tage schaffen', 'Danach sind die Entzugssymptome oft deutlich schwächer. Vorsicht mit Alkohol, da fällt das Nein schwerer.', null, null, 'hard', 'none', '{}', 7),
  ('Einen Monat rauchfrei', 'Doch eine geraucht? Rest wegwerfen, Auslöser notieren, sofort weitermachen. Rechne aus, was du gespart hast.', null, null, 'hard', 'none', '{}', 8)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'rauchfrei';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('gym-gehen', 'routine', 'Ins Fitnessstudio gehen', 'Ein-, zwei- oder dreimal pro Woche. Kein Zielgewicht, kein Plan. Es zählt, dass du da warst.', 'dumbbell', 'Sport', 'Regelmäßig hingehen', 'weekly'::public.recurrence, '{2,5}'::smallint[], 'medium'::public.difficulty, 62, 27, 'Du willst einfach regelmäßig trainieren und brauchst dafür kein großes Ziel. Was du im Studio machst, entscheidest du dort.', 'Einmal pro Woche ist ein guter Anfang. Ab zwei Tagen erreichst du die offizielle Empfehlung für Krafttraining. Drei Tage lohnen sich, wenn du Lust auf mehr hast oder die Muskelgruppen aufteilen willst.', 'Zwanzig Minuten, drei Geräte, wieder raus. Der Termin bleibt damit stehen.', '[{"label": "gesund.bund.de, Gesund durch Bewegung", "url": "https://gesund.bund.de/gesund-durch-bewegung"}]'::jsonb, null, '2026-12-25'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'gym-gehen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Tasche greifen', 'Am besten steht sie seit gestern Abend an der Tür: Schuhe, Handtuch, Schloss, Flasche.', null, 60, 'easy', 'none', '{}', 1),
  ('Hingehen und trainieren', 'Geräte, Kurs oder Laufband, ganz nach Tag. Wer eine Vorlage will, nimmt „Studio: Ganzkörper“.', null, 3600, 'easy', 'none', '{}', 2),
  ('Nächsten Tag festlegen', 'Fällt einer aus, such dir gleich einen Ersatztag in derselben Woche.', null, 30, 'easy', 'none', '{}', 3)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'gym-gehen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('laufen-gehen', 'routine', 'Laufen gehen', 'Schuhe an, raus, wieder da. Strecke und Tempo sind egal.', 'footprints', 'Sport', 'Regelmäßig hingehen', 'weekly'::public.recurrence, '{2,6}'::smallint[], 'medium'::public.difficulty, 40, 28, 'Du willst laufen, ohne auf einen Wettkampf oder eine Zeit zu trainieren.', 'Empfohlen werden 150 Minuten Bewegung pro Woche oder 75 anstrengende. Zwei bis drei Läufe bringen dich schon weit. Zwischen zwei Läufen tut am Anfang ein freier Tag gut.', 'Zehn Minuten um den Block. Umziehen zählt als halber Lauf.', '[{"label": "gesund.bund.de, Gesund durch Bewegung", "url": "https://gesund.bund.de/gesund-durch-bewegung"}]'::jsonb, null, '2026-12-25'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'laufen-gehen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Umziehen', 'Direkt nach der Arbeit oder nach dem Aufstehen, bevor das Sofa ins Spiel kommt.', null, 300, 'easy', 'none', '{}', 1),
  ('Loslaufen', 'So langsam, dass du noch reden könntest. Gehpausen sind erlaubt.', null, 1800, 'easy', 'none', '{}', 2),
  ('Auslaufen und trinken', 'Die letzten Minuten gehen, dann ein großes Glas Wasser.', null, 300, 'easy', 'none', '{}', 3)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'laufen-gehen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('schwimmen-gehen', 'routine', 'Schwimmen gehen', 'Ein fester Badetag pro Woche. Bahnen zählen musst du nicht.', 'waves', 'Sport', 'Regelmäßig hingehen', 'weekly'::public.recurrence, '{6}'::smallint[], 'medium'::public.difficulty, 34, 29, 'Du magst Wasser oder suchst etwas, das die Gelenke schont.', 'Beim Schwimmen scheitert es selten am Können und oft am Aufwand davor. Ein fester Tag und eine gepackte Tasche nehmen ihn dir ab.', 'Zehn Bahnen und warm duschen.', '[]'::jsonb, 'Alltagspraxis von Leuten, die seit Jahren ihren festen Badetag haben.', '2026-12-25'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'schwimmen-gehen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Belegung prüfen', 'Viele Bäder zeigen online, wann Schulen und Vereine Bahnen belegen.', null, 60, 'easy', 'none', '{}', 1),
  ('Schwimmen', 'Eine halbe Stunde im eigenen Tempo, mit Pausen am Beckenrand.', null, 1800, 'easy', 'none', '{}', 2),
  ('Tasche neu packen', 'Badesachen aufhängen, frisches Handtuch rein, Münze oder Chip für den Spind dazu.', null, 180, 'easy', 'none', '{}', 3)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'schwimmen-gehen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('kurs-gehen', 'routine', 'Zum Sportkurs gehen', 'Yoga, Rücken, Spinning oder Tanzen: Uhrzeit und Ablauf stehen fest, du musst nur kommen.', 'calendar-check', 'Sport', 'Regelmäßig hingehen', 'weekly'::public.recurrence, '{3}'::smallint[], 'medium'::public.difficulty, 71, 30, 'Du trainierst lieber angeleitet und willst dir nichts ausdenken.', 'Im Kurs sind Termin, Ablauf und Ende schon entschieden. Wer immer denselben Kurs nimmt, kennt nach ein paar Wochen auch die Gesichter.', 'Hingehen und bei der Hälfte der Wiederholungen mitmachen.', '[]'::jsonb, 'Alltagserfahrung aus Kursen in Studios, Vereinen und Volkshochschulen.', '2026-12-25'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'kurs-gehen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Platz buchen', 'Beliebte Abendkurse sind oft Tage vorher voll. Buch gleich den der nächsten Woche mit.', null, 60, 'easy', 'none', '{}', 1),
  ('Zehn Minuten früher da sein', 'Beim ersten Mal der Leitung kurz sagen, dass du neu bist und was dir weh tut.', null, 600, 'easy', 'none', '{}', 2),
  ('Mitmachen', 'In deinem Tempo. Die leichtere Variante ist genauso gemeint wie die schwere.', null, 3600, 'easy', 'none', '{}', 3)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'kurs-gehen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('bouldern-gehen', 'routine', 'Bouldern gehen', 'Klettern in Absprunghöhe, ohne Seil. Geht allein und führt trotzdem oft ins Gespräch.', 'target', 'Sport', 'Regelmäßig hingehen', 'weekly'::public.recurrence, '{4}'::smallint[], 'medium'::public.difficulty, 71, 31, 'Geräte langweilen dich und du tüftelst gern. Mit Problemen an Schultern, Fingern oder Knien vorher ärztlich fragen.', 'Zwischen zwei Versuchen machst du Pause, und alle schauen auf dieselbe Wand. Deshalb kommt man hier leichter ins Reden als an der Hantelbank.', 'Fünf leichte Routen, dann Schluss.', '[]'::jsonb, 'Übliche Abläufe und Hinweise in Boulderhallen.', '2026-12-25'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'bouldern-gehen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Aufwärmen', 'Schultern kreisen, Finger lockern, dann zwei ganz leichte Routen hoch und wieder herunter.', null, 600, 'easy', 'none', '{}', 1),
  ('Bouldern', 'Die Farben zeigen die Schwierigkeit. Nach jedem Versuch ein paar Minuten Pause, und nie unter jemandem stehen.', null, 3600, 'easy', 'none', '{}', 2),
  ('Schwere Route merken', 'Ein Foto genügt. Beim nächsten Mal fängst du damit an, solange die Finger frisch sind.', null, 60, 'easy', 'none', '{}', 3)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'bouldern-gehen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('sport-daheim', 'routine', 'Zu Hause Sport machen', 'Eine halbe Stunde, zwei- oder dreimal pro Woche. Was genau, entscheidest du am Tag selbst.', 'home', 'Sport', 'Regelmäßig hingehen', 'weekly'::public.recurrence, '{1,4}'::smallint[], 'easy'::public.difficulty, 34, 32, 'Der Weg ins Studio ist zu weit, zu teuer oder gerade nicht drin.', 'Zu Hause fehlt die Tür, durch die man geht. Ein fester Tag, ein fester Platz und Sportkleidung ersetzen sie.', 'Zehn Minuten, irgendeine Bewegung.', '[]'::jsonb, 'Alltagspraxis aus dem Training zu Hause.', '2026-12-25'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'sport-daheim');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Umziehen und Platz schaffen', 'Matte hinlegen, Handy auf lautlos. In Jeans wird es meistens nichts.', null, 180, 'easy', 'none', '{}', 1),
  ('Dreißig Minuten bewegen', 'Kraft, Yoga, Video oder Tanzen. Wenn dir nichts einfällt: such in Entdecken nach „Zirkel“.', null, 1800, 'easy', 'none', '{}', 2),
  ('Tag abhaken', 'Kurz merken, was gut war. Beim nächsten Mal einfach wieder dasselbe.', null, 30, 'easy', 'none', '{}', 3)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'sport-daheim';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('kraft-einstieg', 'routine', 'Kraft für den Einstieg', 'Fünf Übungen, zwei Sätze, eine Viertelstunde. Mit Stuhl, Tisch und Rucksack.', 'dumbbell', 'Sport', 'Kraft aufbauen', 'weekly'::public.recurrence, '{1,4}'::smallint[], 'easy'::public.difficulty, 14, 33, 'Du fängst neu an oder nach langer Pause wieder.', 'Für Einsteiger*innen bringt schon eine Einheit pro Woche über acht bis zwölf Wochen messbar Kraft. Empfohlen sind auf Dauer zwei Tage. Die Übungen decken Beine, Drücken, Ziehen und Rumpf ab.', 'Je ein Satz statt zwei.', '[{"label": "Überblick zu Krafttraining mit kleinem Umfang, 2024", "url": "https://pmc.ncbi.nlm.nih.gov/articles/PMC10933173"}, {"label": "gesund.bund.de, Bewegungsempfehlungen", "url": "https://gesund.bund.de/en/healthy-through-exercise"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'kraft-einstieg');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Aufwärmen', 'Auf der Stelle gehen, Arme kreisen, fünf lockere Kniebeugen.', 120, null, 'easy', 'none', '{}', 1),
  ('Vom Stuhl aufstehen', 'Zweimal 8 bis 12, ohne Schwung und ohne Hände. Schaffst du zweimal 15, setz dich nicht mehr ganz ab.', null, 150, 'easy', 'none', '{}', 2),
  ('Liegestütz an der Tischkante', 'Zweimal 8 bis 12. Der Tisch muss fest stehen. Zu leicht? Nimm eine niedrigere Kante.', null, 150, 'easy', 'none', '{}', 3),
  ('Rudern mit Rucksack', 'Pack ein paar Bücher ein. Eine Hand auf den Stuhl stützen, Rucksack zur Hüfte ziehen. Zweimal 10 pro Seite.', null, 180, 'easy', 'none', '{}', 4),
  ('Beckenheben', 'Auf dem Rücken, Hüfte anheben, oben zwei Sekunden halten. Zweimal 12.', null, 120, 'easy', 'none', '{}', 5),
  ('Unterarmstütz', 'Zweimal so lange, wie die Hüfte nicht durchhängt. 20 Sekunden sind ein guter Anfang.', null, 90, 'easy', 'none', '{}', 6),
  ('Werte notieren', 'Wiederholungen und Gewicht. Nächstes Mal eine mehr.', null, 30, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'kraft-einstieg';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('bodyweight-basics', 'routine', 'Ganzkörper in drei Runden', 'Fünf Übungen ohne Pause, dann durchatmen. Drei Runden, eine halbe Stunde.', 'flame', 'Sport', 'Kraft aufbauen', 'weekly'::public.recurrence, '{1,3,5}'::smallint[], 'hard'::public.difficulty, 25, 34, 'Zwölf saubere Liegestütze am Boden sind für dich machbar.', 'Jede Runde trainiert Beine, Drücken, Ziehen und Rumpf, damit nichts zu kurz kommt. Mehr Kraft gibt es nur, wenn es mit der Zeit schwerer wird, darum die Steigerung am Ende.', 'Zwei Runden statt drei.', '[{"label": "Überblick zu Krafttraining mit kleinem Umfang, 2024", "url": "https://pmc.ncbi.nlm.nih.gov/articles/PMC10933173"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'bodyweight-basics');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Aufwärmen', 'Hampelmänner, Armkreisen, tiefe Hocke halten.', 180, null, 'easy', 'none', '{}', 1),
  ('Runde 1', '15 Kniebeugen, 10 Liegestütze, 10 Ausfallschritte rückwärts pro Seite, 10-mal Rudern mit Rucksack pro Seite, 30 Sekunden Seitstütz pro Seite.', null, 360, 'easy', 'none', '{}', 2),
  ('Pause', 'Gehen, trinken.', 90, null, 'easy', 'none', '{}', 3),
  ('Runde 2', 'Gleiche Übungen. Lieber zwei Wiederholungen weniger als unsauber.', null, 360, 'easy', 'none', '{}', 4),
  ('Pause', 'Gehen, trinken.', 90, null, 'easy', 'none', '{}', 5),
  ('Runde 3', 'Letzte Runde. Hör auf, wenn die Technik nachlässt.', null, 360, 'easy', 'none', '{}', 6),
  ('Steigerung festlegen', 'Alles geschafft? Beim nächsten Mal Kniebeugen drei Sekunden absenken oder mehr Gewicht in den Rucksack.', null, 60, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'bodyweight-basics';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('erster-liegestuetz', 'pack', 'Der erste saubere Liegestütz', 'Von der Tischkante bis zum Boden, Stufe für Stufe. Geübt wird zwei- bis dreimal pro Woche.', 'dumbbell', 'Sport', 'Kraft aufbauen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 35, 'Am Boden klappt noch keiner oder nur mit hängender Hüfte.', 'Je höher die Hände, desto weniger Gewicht musst du drücken. So trainierst du von Anfang an die ganze Bewegung statt einer Ersatzübung.', null, '[]'::jsonb, 'Übliche Steigerung aus dem Training mit dem eigenen Körpergewicht. Wie lange eine Stufe dauert, ist sehr verschieden.', '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'erster-liegestuetz');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Startstufe finden', 'Probier Wand, Tischkante, Stuhlkante. Richtig ist die niedrigste Höhe, bei der acht saubere gelingen.', null, null, 'easy', 'none', '{}', 1),
  ('Tischkante: 3 × 12 schaffen', 'Körper gerade, Ellbogen schräg nach hinten, Brust bis an die Kante. Zwei Minuten Pause zwischen den Sätzen.', null, null, 'medium', 'none', '{}', 2),
  ('Stuhl oder Sofakante: 3 × 10 schaffen', 'Stuhl an die Wand stellen, damit er nicht rutscht.', null, null, 'medium', 'none', '{}', 3),
  ('Langsam ablassen: 3 × 5 am Boden', 'Oben starten, in fünf Sekunden absenken, über die Knie wieder hoch.', null, null, 'hard', 'none', '{}', 4),
  ('Ersten Liegestütz am Boden machen', 'Lass dich filmen: Die Hüfte bleibt in einer Linie, die Brust kommt knapp über den Boden.', null, null, 'hard', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'erster-liegestuetz';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('kurzhantel', 'routine', 'Ganzkörper mit Kurzhanteln', 'Zwei Hanteln, fünf Übungen, eine halbe Stunde.', 'dumbbell', 'Sport', 'Kraft aufbauen', 'weekly'::public.recurrence, '{2,5}'::smallint[], 'medium'::public.difficulty, 30, 36, 'Du hast Kurzhanteln zu Hause. Bei Vorerkrankungen oder nach Verletzungen vorher abklären.', 'Zwei Einheiten pro Woche reichen laut dem Positionspapier der US-Sportmedizin, um Kraft und Muskeln aufzubauen. Bis zum völligen Versagen musst du bei mittleren Gewichten nicht gehen.', 'Kniebeuge, Rudern, Drücken, je zwei Sätze.', '[{"label": "Bericht zum ACSM-Positionspapier 2026", "url": "https://www.heidelberg24.de/ratgeber/krafttraining-tipps-neues-positionspapier-raeumt-mit-den-groessten-mythen-auf-zr-94233638.html"}]'::jsonb, null, '2026-12-24'::date, 'Krafttraining ist laut einer Befragung das beliebteste Trainingsthema auf YouTube in Deutschland.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'kurzhantel');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Aufwärmen', 'Alle Übungen einmal ohne Gewicht, je zehnmal.', 180, null, 'easy', 'none', '{}', 1),
  ('Kniebeuge mit Hantel vor der Brust', 'Dreimal 10. Die letzten zwei sollen schwer, aber sauber sein.', null, 330, 'easy', 'none', '{}', 2),
  ('Rudern vorgebeugt', 'Rücken gerade, Hanteln zur Hüfte ziehen. Dreimal 10.', null, 330, 'easy', 'none', '{}', 3),
  ('Drücken über Kopf', 'Im Stehen, Bauch fest. Dreimal 8.', null, 330, 'easy', 'none', '{}', 4),
  ('Rumänisches Kreuzheben', 'Hüfte weit nach hinten, Hanteln nah an den Beinen. Dreimal 10.', null, 330, 'easy', 'none', '{}', 5),
  ('Drücken in Rückenlage', 'Auf dem Boden, Ellenbogen halb nach außen. Zweimal 12.', null, 240, 'easy', 'none', '{}', 6),
  ('Gewichte notieren', 'Schaffst du alle Sätze zweimal hintereinander, nimm beim nächsten Mal etwas mehr.', null, 40, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'kurzhantel';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('kettlebell', 'routine', 'Kettlebell-Grundlagen', 'Fünfzehn Minuten mit einer Kugel. Der Schwung kommt aus der Hüfte.', 'dumbbell', 'Sport', 'Kraft aufbauen', 'weekly'::public.recurrence, '{3,6}'::smallint[], 'medium'::public.difficulty, 14, 37, 'Du kannst mit geradem Rücken aus der Hüfte beugen. Noch nie gemacht? Eine Stunde mit Trainer*in lohnt sich. Bei Rückenschmerzen erst abklären.', 'Kreuzheben kommt vor dem Schwung, weil beide dieselbe Hüftbewegung brauchen. Wer die beherrscht, zieht nicht aus dem Rücken.', 'Kreuzheben und Tragen.', '[]'::jsonb, 'Übliche Einstiegsreihenfolge im Kettlebell-Training. Oft genannt werden 8 Kilo für Frauen und 12 bis 16 für Männer als Start.', '2026-12-24'::date, 'Zehn Minuten Kettlebell stehen unter den meistgesehenen Workouts auf YouTube.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'kettlebell');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Hüftbeuge üben', 'Ohne Kugel: Po nach hinten, Rücken gerade, Knie nur leicht gebeugt. Zehnmal.', null, 60, 'easy', 'none', '{}', 1),
  ('Kreuzheben', 'Kugel zwischen den Füßen. Dreimal 10.', null, 210, 'easy', 'none', '{}', 2),
  ('Schwung mit beiden Händen', 'Kugel bis Brusthöhe fliegen lassen, Arme heben nicht mit. Fünfmal 10 mit Pause. Kein sauberer Rücken mehr: aufhören.', null, 300, 'easy', 'none', '{}', 3),
  ('Kniebeuge mit Kugel', 'Vor der Brust gehalten. Zweimal 10.', null, 150, 'easy', 'none', '{}', 4),
  ('Einseitig tragen', 'Kugel in einer Hand, aufrecht gehen. Pro Seite 45 Sekunden.', 90, null, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'kettlebell';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('studio-ganzkoerper', 'routine', 'Studio: Ganzkörper', 'Sechs Geräte in fester Reihenfolge, etwa 45 Minuten.', 'dumbbell', 'Sport', 'Kraft aufbauen', 'weekly'::public.recurrence, '{2,5}'::smallint[], 'medium'::public.difficulty, 45, 38, 'Du gehst neu oder wieder ins Studio und willst nicht planlos zwischen Geräten stehen.', 'Große Muskelgruppen zuerst, solange du frisch bist. Zwei Einheiten mit je zwei bis drei Sätzen pro Übung reichen laut Positionspapier der US-Sportmedizin für den Aufbau von Kraft.', 'Beinpresse, Latzug, Brustpresse.', '[{"label": "Bericht zum ACSM-Positionspapier 2026", "url": "https://www.heidelberg24.de/ratgeber/krafttraining-tipps-neues-positionspapier-raeumt-mit-den-groessten-mythen-auf-zr-94233638.html"}]'::jsonb, null, '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'studio-ganzkoerper');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Aufwärmen', 'Rad oder Crosstrainer, danach einen leichten Satz je Gerät.', 420, null, 'easy', 'none', '{}', 1),
  ('Beinpresse', 'Dreimal 10. Knie nicht nach innen fallen lassen.', null, 420, 'easy', 'none', '{}', 2),
  ('Latzug zur Brust', 'Dreimal 10. Schultern tief, kein Schwung.', null, 420, 'easy', 'none', '{}', 3),
  ('Brustpresse', 'Dreimal 10.', null, 420, 'easy', 'none', '{}', 4),
  ('Rudern am Kabel', 'Dreimal 10. Oberkörper bleibt ruhig.', null, 420, 'easy', 'none', '{}', 5),
  ('Beinbeuger', 'Zweimal 12.', null, 270, 'easy', 'none', '{}', 6),
  ('Seitheben oder Schulterpresse', 'Zweimal 12.', null, 270, 'easy', 'none', '{}', 7),
  ('Gewichte aufschreiben', 'Gerät, Gewicht, Wiederholungen. Ohne Notiz trainierst du monatelang dasselbe.', null, 60, 'easy', 'none', '{}', 8)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'studio-ganzkoerper';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('studio-druecken', 'routine', 'Studio: Drücken', 'Brust, Schultern, Trizeps. Erster Teil der klassischen Dreierteilung.', 'dumbbell', 'Sport', 'Kraft aufbauen', 'weekly'::public.recurrence, '{1}'::smallint[], 'hard'::public.difficulty, 47, 39, 'Du trainierst schon ein paar Monate und kommst auf drei Tage pro Woche. Sonst ist Ganzkörper sinnvoller.', 'Wer an drei Tagen kommt, kann drückende, ziehende und Beinübungen trennen. So kommen pro Muskel genug Sätze zusammen, und der Rest erholt sich.', 'Bankdrücken und Schulterdrücken.', '[{"label": "Bericht zum ACSM-Positionspapier 2026", "url": "https://www.heidelberg24.de/ratgeber/krafttraining-tipps-neues-positionspapier-raeumt-mit-den-groessten-mythen-auf-zr-94233638.html"}]'::jsonb, null, '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'studio-druecken');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Aufwärmen', 'Schultern kreisen, zwei leichte Sätze Bankdrücken.', 360, null, 'easy', 'none', '{}', 1),
  ('Bankdrücken', 'Viermal 6 bis 8. Schulterblätter zusammen, Füße fest am Boden. Bei freier Stange jemanden zum Sichern holen.', null, 720, 'easy', 'none', '{}', 2),
  ('Schulterdrücken', 'Dreimal 8 bis 10.', null, 480, 'easy', 'none', '{}', 3),
  ('Schrägbank mit Kurzhanteln', 'Dreimal 10.', null, 480, 'easy', 'none', '{}', 4),
  ('Seitheben', 'Dreimal 12 bis 15, leicht und langsam.', null, 360, 'easy', 'none', '{}', 5),
  ('Trizeps am Kabel', 'Dreimal 12.', null, 360, 'easy', 'none', '{}', 6),
  ('Notieren', 'Obere Zahl in allen Sätzen geschafft: beim nächsten Mal etwas mehr Gewicht.', null, 60, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'studio-druecken';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('studio-ziehen', 'routine', 'Studio: Ziehen', 'Rücken und Bizeps. Zweiter Teil der Dreierteilung.', 'dumbbell', 'Sport', 'Kraft aufbauen', 'weekly'::public.recurrence, '{3}'::smallint[], 'hard'::public.difficulty, 48, 40, 'Du trainierst schon ein paar Monate und willst den Rücken gezielt stärken.', 'Eine Übung zieht von oben, eine von vorn, eine hebt. Damit ist der ganze Rücken abgedeckt, ohne fünf Varianten vom Gleichen.', 'Latzug und Rudern.', '[{"label": "Bericht zum ACSM-Positionspapier 2026", "url": "https://www.heidelberg24.de/ratgeber/krafttraining-tipps-neues-positionspapier-raeumt-mit-den-groessten-mythen-auf-zr-94233638.html"}]'::jsonb, null, '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'studio-ziehen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Aufwärmen', 'Rudergerät locker, danach ein leichter Satz Latzug.', 360, null, 'easy', 'none', '{}', 1),
  ('Klimmzüge oder Latzug', 'Viermal 6 bis 10. Mit den Ellenbogen ziehen, nicht mit den Händen.', null, 720, 'easy', 'none', '{}', 2),
  ('Rudern', 'Am Kabel oder mit Hantel. Dreimal 10.', null, 480, 'easy', 'none', '{}', 3),
  ('Rumänisches Kreuzheben', 'Dreimal 8. Rücken bleibt gerade, die Dehnung spürst du hinten im Oberschenkel.', null, 540, 'easy', 'none', '{}', 4),
  ('Kabelzug zum Gesicht', 'Dreimal 15 für die hintere Schulter.', null, 360, 'easy', 'none', '{}', 5),
  ('Bizepscurls', 'Dreimal 10 bis 12, Oberkörper still.', null, 360, 'easy', 'none', '{}', 6),
  ('Notieren', 'Gewicht und Wiederholungen.', null, 60, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'studio-ziehen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('studio-beine', 'routine', 'Studio: Beine', 'Der Tag, den viele auslassen. Dritter Teil der Dreierteilung.', 'dumbbell', 'Sport', 'Kraft aufbauen', 'weekly'::public.recurrence, '{5}'::smallint[], 'hard'::public.difficulty, 49, 41, 'Du trainierst schon ein paar Monate. Neu mit der Langhantel? Technik einmal zeigen lassen.', 'Kniebeuge zuerst, weil sie am meisten Konzentration kostet. Danach kommen Übungen, bei denen du müde sein darfst.', 'Kniebeugen und Beinbeuger.', '[{"label": "Bericht zum ACSM-Positionspapier 2026", "url": "https://www.heidelberg24.de/ratgeber/krafttraining-tipps-neues-positionspapier-raeumt-mit-den-groessten-mythen-auf-zr-94233638.html"}]'::jsonb, null, '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'studio-beine');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Aufwärmen', 'Rad, dann drei Sätze Kniebeugen mit steigendem Gewicht.', 480, null, 'easy', 'none', '{}', 1),
  ('Kniebeuge', 'Viermal 6 bis 8. So tief, wie der Rücken gerade bleibt.', null, 780, 'easy', 'none', '{}', 2),
  ('Beinpresse', 'Dreimal 10.', null, 480, 'easy', 'none', '{}', 3),
  ('Ausfallschritte mit Hanteln', 'Dreimal 8 pro Seite.', null, 480, 'easy', 'none', '{}', 4),
  ('Beinbeuger', 'Dreimal 10 bis 12.', null, 360, 'easy', 'none', '{}', 5),
  ('Wadenheben', 'Dreimal 15, oben kurz halten.', null, 300, 'easy', 'none', '{}', 6),
  ('Notieren', 'Und für die Treppe morgen etwas Zeit einplanen.', null, 60, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'studio-beine';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('studio-start', 'pack', 'Im Fitnessstudio anfangen', 'Acht Wochen vom Probetraining bis zum festen Rhythmus.', 'dumbbell', 'Sport', 'Kraft aufbauen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 42, 'Du überlegst seit einer Weile oder hast schon einen Vertrag, den du nicht nutzt.', 'Zwei feste Tage schlagen fünf gute Vorsätze. Laut der größten Auswertung zum Krafttraining zählt Dranbleiben mehr als der perfekte Plan.', null, '[{"label": "Bericht zum ACSM-Positionspapier 2026", "url": "https://www.heidelberg24.de/ratgeber/krafttraining-tipps-neues-positionspapier-raeumt-mit-den-groessten-mythen-auf-zr-94233638.html"}]'::jsonb, null, '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'studio-start');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Zwei Studios zur Probe besuchen', 'Geh zu der Uhrzeit, zu der du später trainierst. Um 18 Uhr sieht es anders aus als um 11.', null, null, 'easy', 'none', '{}', 1),
  ('Vertrag lesen', 'Laufzeit, Kündigungsfrist, Zusatzkosten für Kurse oder Getränke. Nach der ersten Laufzeit muss er monatlich kündbar sein.', null, null, 'easy', 'none', '{}', 2),
  ('Einweisung vereinbaren', 'Sag, was du vorhast und was weh tut. Lass dir die Einstellungen für sechs Geräte aufschreiben.', null, null, 'easy', 'none', '{}', 3),
  ('Zwei feste Tage eintragen', 'Mit mindestens einem Tag Pause dazwischen. Tasche am Abend vorher packen.', null, null, 'easy', 'none', '{}', 4),
  ('Vier Wochen denselben Plan trainieren', '„Studio: Ganzkörper“ passt. Gewicht so wählen, dass noch zwei Wiederholungen gegangen wären.', null, null, 'medium', 'none', '{}', 5),
  ('Zum ersten Mal steigern', 'Alle Sätze sauber geschafft? Kleinste nächste Stufe.', null, null, 'easy', 'none', '{}', 6),
  ('Nach acht Wochen Bilanz ziehen', 'Vergleiche die Gewichte vom ersten Tag. Dann entscheiden: so weiter, drei Tage oder Kurse.', null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'studio-start';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('erster-klimmzug', 'pack', 'Der erste Klimmzug', 'Von oben nach unten lernen: erst ablassen, dann ziehen.', 'trophy', 'Sport', 'Kraft aufbauen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 43, 'Du schaffst noch keinen oder nur mit Schwung. Bei Schulter- oder Ellenbogenschmerzen erst abklären.', 'Beim langsamen Ablassen hältst du mehr, als du hochziehen kannst. Negativklimmzüge gelten deshalb als wichtigste Vorübung. Viele brauchen drei bis sechs Monate.', null, '[{"label": "Apotheken Umschau, Der erste Klimmzug", "url": "https://www.apotheken-umschau.de/gesund-bleiben/sport-und-bewegung/fitness-meilenstein-so-klappt-der-allererste-klimmzug-1254555.html"}]'::jsonb, null, '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'erster-klimmzug');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Stange finden', 'Türreck, Spielplatz oder Studio. Prüf, ob sie dein Gewicht hält.', null, null, 'easy', 'none', '{}', 1),
  ('30 Sekunden hängen', 'Schultern aktiv nach unten ziehen. In mehreren Anläufen ist völlig in Ordnung.', null, null, 'easy', 'none', '{}', 2),
  ('Rudern im Schräghang', 'An Ringen oder tiefer Stange, Körper gerade. Ziel: 15 bis 20 Wiederholungen.', null, null, 'medium', 'none', '{}', 3),
  ('5 Sekunden kontrolliert ablassen', 'Mit Stuhl oder Sprung nach oben, Kinn über die Stange, dann langsam runter. Dreimal pro Einheit, etwa jeden zweiten Tag.', null, null, 'medium', 'none', '{}', 4),
  ('Auf 10 Sekunden steigern', 'Erst wenn die 5 Sekunden ohne Abstürzen gehen.', null, null, 'medium', 'none', '{}', 5),
  ('Auf 20 Sekunden steigern', 'Ab hier fehlt meist nicht mehr viel.', null, null, 'hard', 'none', '{}', 6),
  ('Erster ganzer Klimmzug', 'Ausgeruht und aufgewärmt versuchen, nicht am Ende des Trainings. Lass dich filmen.', null, null, 'hard', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'erster-klimmzug';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('handstand', 'pack', 'Freier Handstand', 'Von der Wand in den Raum. Zehn Minuten Übung, vier Mal pro Woche.', 'target', 'Sport', 'Kraft aufbauen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 44, 'Schultern und Handgelenke sind gesund. Bei Bluthochdruck oder grünem Star nicht über Kopf gehen, ohne zu fragen.', 'Fallen üben kommt vor Stehen. Wer weiß, wie er sicher herauskommt, verkrampft weniger.', null, '[]'::jsonb, 'Übliche Reihenfolge aus Turnen und Calisthenics. Rechne eher mit Monaten als mit Wochen.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'handstand');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Handgelenke vorbereiten', 'Täglich zwei Minuten: Kreise, Handflächen am Boden nach vorn und hinten belasten.', null, null, 'easy', 'none', '{}', 1),
  ('Unterarmstütz 60 Sekunden halten', 'Gleiche Körperspannung wie später im Stand.', null, null, 'easy', 'none', '{}', 2),
  ('Bauch zur Wand hochlaufen', 'Füße an der Wand hoch, Hände heran, bis du fast senkrecht stehst. Fünfmal 20 Sekunden.', null, null, 'medium', 'none', '{}', 3),
  ('Sicher herauskommen lernen', 'Eine Hand versetzen und seitlich abdrehen wie beim Rad. Auf weichem Boden üben.', null, null, 'medium', 'none', '{}', 4),
  ('Abwechselnd ein Bein von der Wand lösen', 'Die Finger steuern: Druck in die Fingerspitzen, wenn du überkippst.', null, null, 'medium', 'none', '{}', 5),
  ('Freies Aufschwingen', 'Mit Abstand zur Wand, zehn Versuche pro Einheit. Eine Sekunde zählt schon.', null, null, 'hard', 'none', '{}', 6),
  ('Zehn Sekunden frei stehen', 'Filmen hilft, ein Hohlkreuz zu sehen.', null, null, 'hard', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'handstand';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('bauch-zehn', 'routine', 'Zehn Minuten Bauch', 'Fünf Übungen, 30 Sekunden Arbeit, 10 Sekunden Wechsel, zwei Runden.', 'flame', 'Sport', 'Bauch, Beine, Po', 'weekly'::public.recurrence, '{1,3,5}'::smallint[], 'medium'::public.difficulty, 8, 45, 'Du willst gezielt den Rumpf kräftigen. Bei Rückenproblemen, in der Schwangerschaft oder nach einer Geburt lieber „Rücken stärken am Boden“ und vorher fragen.', 'Kurze, feste Intervalle ohne Geräte sind das Format, das am meisten geklickt wird. Sichtbare Bauchmuskeln in zwei Wochen verspricht hier niemand, die hängen vor allem vom Körperfett ab. Kräftiger wird der Rumpf trotzdem.', 'Eine Runde statt zwei.', '[{"label": "TechRadar, Bauch-Workout im Test", "url": "https://www.techradar.com/opinion/i-tried-this-popular-youtube-abs-workout-with-484-million-views-and-it-has-problems"}]'::jsonb, null, '2026-12-24'::date, 'Das bekannteste Bauch-Workout auf YouTube hat über 480 Millionen Aufrufe.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'bauch-zehn');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Unterarmstütz', 'Körper als gerade Linie, Po nicht hochschieben.', 40, null, 'easy', 'none', '{}', 1),
  ('Käfer', 'Rückenlage, rechten Arm und linkes Bein langsam absenken, wechseln. Der untere Rücken bleibt am Boden.', 40, null, 'easy', 'none', '{}', 2),
  ('Fersen antippen', 'Schultern leicht anheben, abwechselnd zur Ferse greifen.', 40, null, 'easy', 'none', '{}', 3),
  ('Beine senken', 'Nur so tief, wie der Rücken unten bleibt. Leichter mit gebeugten Knien.', 40, null, 'easy', 'none', '{}', 4),
  ('Bergsteiger, langsam', 'Im Stütz die Knie abwechselnd zur Brust.', 40, null, 'easy', 'none', '{}', 5),
  ('Durchatmen', 'Einmal auf den Rücken legen.', 60, null, 'easy', 'none', '{}', 6),
  ('Zweite Runde', 'Dieselben fünf Übungen, je 30 Sekunden und 10 Sekunden Wechsel.', 200, null, 'easy', 'none', '{}', 7),
  ('Lang machen', 'Arme und Beine weit auseinander, tief in den Bauch atmen.', 40, null, 'easy', 'none', '{}', 8)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'bauch-zehn';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('beine-po', 'routine', 'Beine und Po mit Band', 'Eine halbe Stunde mit einem Fitnessband, auch ohne Band machbar.', 'dumbbell', 'Sport', 'Bauch, Beine, Po', 'weekly'::public.recurrence, '{2,5}'::smallint[], 'medium'::public.difficulty, 28, 46, 'Du willst Beine und Gesäß kräftigen und trainierst zu Hause. Knie- oder Hüftbeschwerden vorher abklären.', 'Laut dem aktuellen Positionspapier der US-Sportmedizin reichen zwei Krafteinheiten pro Woche. Mit leichtem Widerstand zählt, dass die letzten Wiederholungen wirklich schwer werden.', 'Kniebeugen und Beckenheben, je zwei Sätze.', '[{"label": "Bericht zum ACSM-Positionspapier 2026", "url": "https://www.heidelberg24.de/ratgeber/krafttraining-tipps-neues-positionspapier-raeumt-mit-den-groessten-mythen-auf-zr-94233638.html"}]'::jsonb, null, '2026-12-24'::date, '30 Minuten Beine und Po mit Band stehen unter den meistgesehenen Workouts auf YouTube.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'beine-po');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Aufwärmen', 'Auf der Stelle gehen, Hüfte kreisen, zehn langsame Kniebeugen ohne Band.', 180, null, 'easy', 'none', '{}', 1),
  ('Kniebeugen mit Band', 'Band über den Knien, Knie leicht nach außen drücken. Dreimal 12, dazwischen eine Minute Pause.', null, 300, 'easy', 'none', '{}', 2),
  ('Beckenheben mit Band', 'Oben zwei Sekunden halten. Dreimal 15.', null, 300, 'easy', 'none', '{}', 3),
  ('Seitwärts gehen', 'Leicht gebeugt, zehn Schritte nach rechts, zehn zurück. Dreimal.', null, 240, 'easy', 'none', '{}', 4),
  ('Ausfallschritt rückwärts', 'Dreimal 8 pro Seite. Das vordere Knie bleibt über dem Fuß.', null, 360, 'easy', 'none', '{}', 5),
  ('Bein nach hinten heben', 'Im Vierfüßler, Ferse zur Decke, kein Hohlkreuz. Zweimal 15 pro Seite.', null, 240, 'easy', 'none', '{}', 6),
  ('Hüfte dehnen', 'Rückenlage, Fuß aufs andere Knie, Bein heranziehen. Pro Seite eine halbe Minute.', 60, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'beine-po';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('pilates-matte', 'routine', 'Pilates auf der Matte', 'Langsam, genau, mit ruhigem Atem. Eine Viertelstunde.', 'stretch', 'Sport', 'Bauch, Beine, Po', 'weekly'::public.recurrence, '{2,4}'::smallint[], 'easy'::public.difficulty, 16, 47, 'Du willst Haltung und Rumpf stärken, ohne zu springen. In der Schwangerschaft bitte einen Kurs mit Fachleitung nehmen.', 'Für Beweglichkeit und Gleichgewicht ist die Wirkung bei Gesunden gut belegt, für Kraftausdauer etwas schwächer. „Lange, schlanke Muskeln“ sind ein Mythos.', 'Die Hundert und die Schulterbrücke.', '[{"label": "Daily Maverick, Fitness-Trends im Faktencheck", "url": "https://www.dailymaverick.co.za/article/2026-04-01-what-the-science-really-says-about-viral-fitness-trends/"}]'::jsonb, null, '2026-12-24'::date, 'Pilates war auf einer großen Buchungsplattform drei Jahre in Folge das meistgebuchte Training.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'pilates-matte');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Atem finden', 'Rückenlage, Knie gebeugt. Durch die Nase in die Rippen einatmen, durch den Mund aus.', 90, null, 'easy', 'none', '{}', 1),
  ('Die Hundert', 'Beine im rechten Winkel, Kopf leicht angehoben, gestreckte Arme pumpen klein. Fünf Pumpen ein, fünf aus.', 100, null, 'easy', 'none', '{}', 2),
  ('Aufrollen', 'Wirbel für Wirbel hoch in den Sitz und zurück. Mit gebeugten Knien leichter. Achtmal.', null, 150, 'easy', 'none', '{}', 3),
  ('Einbeinkreise', 'Ein Bein zur Decke, kleine Kreise, das Becken bleibt still. Je fünf pro Richtung.', null, 120, 'easy', 'none', '{}', 4),
  ('Schulterbrücke', 'Langsam hochrollen, langsam ablegen. Zehnmal.', null, 150, 'easy', 'none', '{}', 5),
  ('Seitliche Beinhebung', 'In Seitlage, Hüften gestapelt. Zwölfmal pro Seite.', null, 180, 'easy', 'none', '{}', 6),
  ('Schwimmen', 'Bauchlage, Arme und Beine wechselnd klein heben.', 60, null, 'easy', 'none', '{}', 7),
  ('Kindhaltung', 'Po auf die Fersen, Stirn ablegen.', 90, null, 'easy', 'none', '{}', 8)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'pilates-matte';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('pilates-wand', 'routine', 'Pilates an der Wand', 'Eine freie Wand, eine Matte, gut zehn Minuten.', 'armchair', 'Sport', 'Bauch, Beine, Po', 'weekly'::public.recurrence, '{1,3,5}'::smallint[], 'easy'::public.difficulty, 11, 48, 'Du fängst neu an und magst es, dass die Wand Halt und Rückmeldung gibt.', 'An der Wand spürst du sofort, ob Schultern und Becken gerade sind. Die Übungen sind klassische Pilates- und Kraftübungen, nur mit fester Fläche.', 'Wandsitz und Brücke.', '[]'::jsonb, 'Klassische Übungen in anderer Ausgangsposition. Speziell zur Wandvariante gibt es kaum Studien.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'pilates-wand');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Abrollen', 'Rücken an die Wand, Wirbel für Wirbel nach vorn rollen und zurück. Fünfmal.', null, 90, 'easy', 'none', '{}', 1),
  ('Wandsitz', 'Knie im rechten Winkel oder höher. Ruhig weiteratmen.', 45, null, 'easy', 'none', '{}', 2),
  ('Wandliegestütz', 'Hände schulterbreit, Körper gerade. Zwölfmal, kurz Pause, noch einmal.', null, 120, 'easy', 'none', '{}', 3),
  ('Brücke mit Füßen an der Wand', 'Rückenlage, Füße auf Kniehöhe an die Wand, Becken heben. Zwölfmal.', null, 120, 'easy', 'none', '{}', 4),
  ('Beine öffnen und schließen', 'Rückenlage, Beine an der Wand hoch, langsam in die Grätsche. Zehnmal.', null, 90, 'easy', 'none', '{}', 5),
  ('Beine hochlegen', 'Liegen bleiben, Arme zur Seite, Augen zu.', 180, null, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'pilates-wand';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('sieben-minuten', 'routine', 'Sieben-Minuten-Zirkel', 'Zwölf Übungen, je 30 Sekunden, dazwischen zehn Sekunden Wechsel. Du brauchst Wand und Stuhl.', 'flame', 'Sport', 'Kurz und intensiv', 'weekly'::public.recurrence, '{1,3,5}'::smallint[], 'hard'::public.difficulty, 8, 49, 'Du hast wenig Zeit und keine Geräte. Bei Herzproblemen vorher ärztlich checken lassen.', 'Die Reihenfolge wechselt Beine, Oberkörper und Rumpf ab, damit sich eine Stelle erholt, während die andere arbeitet. Eine Runde ist ein kurzer Bewegungssnack. Für ein volles Training machst du zwei oder drei.', 'Die ersten sechs Übungen.', '[{"label": "Cleveland Clinic, 7-Minute Workout", "url": "https://health.clevelandclinic.org/7-minute-workout"}]'::jsonb, null, '2026-12-24'::date, 'Ein einziges Video dieses Formats kommt auf über 80 Millionen Aufrufe.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'sieben-minuten');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Hampelmann', 'Zügig, aber leise landen.', 40, null, 'easy', 'none', '{}', 1),
  ('Wandsitz', 'Rücken flach an die Wand, Knie etwa im rechten Winkel.', 40, null, 'easy', 'none', '{}', 2),
  ('Liegestütze', 'Auf den Knien ist genauso richtig.', 40, null, 'easy', 'none', '{}', 3),
  ('Bauchpressen', 'Nur die Schultern anheben, nicht am Kopf ziehen.', 40, null, 'easy', 'none', '{}', 4),
  ('Auf den Stuhl steigen', 'Stabiler Stuhl an der Wand, Bein nach jedem Schritt wechseln.', 40, null, 'easy', 'none', '{}', 5),
  ('Kniebeugen', 'Gewicht auf der ganzen Fußsohle.', 40, null, 'easy', 'none', '{}', 6),
  ('Trizeps am Stuhl', 'Hände an der Kante, Ellenbogen nach hinten beugen.', 40, null, 'easy', 'none', '{}', 7),
  ('Unterarmstütz', 'Bauch fest, weiteratmen.', 40, null, 'easy', 'none', '{}', 8),
  ('Knie hoch', 'Laufen auf der Stelle.', 40, null, 'easy', 'none', '{}', 9),
  ('Ausfallschritte', 'Abwechselnd rechts und links.', 40, null, 'easy', 'none', '{}', 10),
  ('Liegestütz mit Drehung', 'Oben einen Arm zur Decke strecken.', 40, null, 'easy', 'none', '{}', 11),
  ('Seitstütz', '15 Sekunden pro Seite.', 40, null, 'easy', 'none', '{}', 12)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'sieben-minuten';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('intervall-daheim', 'routine', 'Intervalle im Wohnzimmer', 'Zwanzig Minuten mit Aufwärmen. Vier Übungen, vier Runden.', 'flame', 'Sport', 'Kurz und intensiv', 'weekly'::public.recurrence, '{2,5}'::smallint[], 'hard'::public.difficulty, 21, 50, 'Du bist schon etwas fit und willst außer Atem kommen. Neu dabei oder Herzprobleme: mit „Ganzkörper in drei Runden“ oder flottem Gehen anfangen.', '40 Sekunden Arbeit und 20 Sekunden Pause sind lang genug zum Schwitzen und kurz genug für saubere Bewegungen. Zwischen zwei solchen Einheiten liegt mindestens ein Tag.', 'Aufwärmen und zwei Runden.', '[]'::jsonb, 'Übliches Intervallformat. Es gibt viele Varianten, keine ist nachweislich die beste.', '2026-12-24'::date, 'Intervalltraining für zu Hause steht unter den meistgesehenen Workouts auf YouTube.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'intervall-daheim');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Aufwärmen', 'Gehen, Arme kreisen, leichte Kniebeugen, dann lockerer Hampelmann.', 180, null, 'easy', 'none', '{}', 1),
  ('Runde 1', 'Kniebeuge mit Strecken, Liegestütz, Bergsteiger, Skatersprung. Je 40 Sekunden, 20 Pause.', 240, null, 'easy', 'none', '{}', 2),
  ('Runde 2', 'Dieselben vier. Leiser landen als eben.', 240, null, 'easy', 'none', '{}', 3),
  ('Runde 3', 'Wird die Form unsauber, mach langsamer statt weniger genau.', 240, null, 'easy', 'none', '{}', 4),
  ('Runde 4', 'Letzte Runde, eigenes Tempo.', 240, null, 'easy', 'none', '{}', 5),
  ('Auslaufen', 'Durch die Wohnung gehen, bis du wieder in ganzen Sätzen reden kannst.', 120, null, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'intervall-daheim';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('seilspringen', 'routine', 'Seilspringen in Minuten', 'Zehn Minuten in kurzen Blöcken, mit Pausen dazwischen.', 'flame', 'Sport', 'Kurz und intensiv', 'weekly'::public.recurrence, '{2,4,6}'::smallint[], 'medium'::public.difficulty, 10, 51, 'Du suchst Ausdauer auf zwei Quadratmetern. Bei Knie-, Achillessehnen- oder Beckenbodenproblemen eher Radfahren.', 'Für den Anfang empfiehlt die Barmer etwa zehn Minuten in Einheiten von je einer Minute. Der Schwung kommt aus den Handgelenken, gelandet wird auf den Fußballen.', 'Aufwärmen und drei Minuten springen.', '[{"label": "Barmer, Seilspringen", "url": "https://www.barmer.de/presse/presseinformationen/newsletter-gesundheit-im-blick/seilspringen-mit-schwung-und-rhythmus-zu-mehr-fitness-1233102"}]'::jsonb, null, '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'seilspringen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Gelenke wecken', '30 Sekunden Hampelmann, 30 Sekunden Hopserlauf, Hand- und Fußgelenke kreisen.', 90, null, 'easy', 'none', '{}', 1),
  ('Minute 1', 'Seil langsam, notfalls Fuß für Fuß übersteigen.', 60, null, 'easy', 'none', '{}', 2),
  ('Pause', 'Gehen und Schultern lockern.', 30, null, 'easy', 'none', '{}', 3),
  ('Minute 2', 'Oberarme ruhig am Körper, Knie weich.', 60, null, 'easy', 'none', '{}', 4),
  ('Pause', 'Weiteratmen.', 30, null, 'easy', 'none', '{}', 5),
  ('Minute 3 bis 5', 'Je eine Minute springen, 30 Sekunden gehen.', 270, null, 'easy', 'none', '{}', 6),
  ('Waden dehnen', 'An der Wand, pro Seite eine halbe Minute. Nach Seilspringen wichtig, sonst gibt es Muskelkater.', 60, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'seilspringen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('schattenboxen', 'routine', 'Schattenboxen', 'Vier Runden gegen niemanden. Gut nach einem langen Tag.', 'wind', 'Sport', 'Kurz und intensiv', 'weekly'::public.recurrence, '{3,6}'::smallint[], 'medium'::public.difficulty, 14, 52, 'Du willst Dampf ablassen und ins Schwitzen kommen, ohne Gegner*in und ohne Sandsack.', 'Boxtraining beginnt fast immer mit Schattenboxen: Technik, Beinarbeit und Ausdauer in einem. Zwei Minuten pro Runde sind für den Einstieg lang genug.', 'Zwei Runden.', '[{"label": "DAK, Fitnessboxen", "url": "https://www.dak.de/dak/gesundheit/bewegung-und-sport/sportarten/boxen-ohne-sich-zu-vermoebeln-so-funktioniert-s_19326"}]'::jsonb, null, '2026-12-24'::date, 'Kampfsport gehört in Deutschland zu den fünf beliebtesten Trainingsthemen auf YouTube.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'schattenboxen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Aufwärmen', 'Locker auf der Stelle federn, Arme kreisen.', 120, null, 'easy', 'none', '{}', 1),
  ('Runde 1: gerade Schläge', 'Fäuste am Kinn, Ellenbogen eng. Links, rechts, zurück zur Deckung. Arme nie ganz durchstrecken.', 120, null, 'easy', 'none', '{}', 2),
  ('Pause', 'Locker umhergehen.', 45, null, 'easy', 'none', '{}', 3),
  ('Runde 2: mit Schritten', 'Vor, zurück, zur Seite. Füße nie überkreuzen.', 120, null, 'easy', 'none', '{}', 4),
  ('Pause', 'Schultern sinken lassen.', 45, null, 'easy', 'none', '{}', 5),
  ('Runde 3: ausweichen', 'Nach jeder Schlagfolge leicht in die Knie oder zur Seite pendeln.', 120, null, 'easy', 'none', '{}', 6),
  ('Pause', 'Ein paar Schluck trinken.', 45, null, 'easy', 'none', '{}', 7),
  ('Runde 4: frei', 'Mischen, was dir einfällt. Letzte 20 Sekunden schnell.', 120, null, 'easy', 'none', '{}', 8),
  ('Ruhig werden', 'Langsam gehen, Schultern und Handgelenke lockern.', 90, null, 'easy', 'none', '{}', 9)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'schattenboxen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('tanzen', 'routine', 'Drei Lieder tanzen', 'Tür zu, Musik an, zwölf Minuten.', 'music', 'Sport', 'Kurz und intensiv', 'daily'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 12, 53, 'Training klingt nach Pflicht, Tanzen nicht.', 'Drei Lieder geben Aufwärmen, Tempo und Ausklang vor, ohne dass du auf die Uhr schaust. Choreografie braucht es keine.', 'Ein Lied.', '[]'::jsonb, 'Einfaches Format, keine Studie. Wer dabei schwitzt, zählt es als Ausdauer.', '2026-12-24'::date, 'Tanz-Workouts stehen unter den meistgesehenen Workouts auf YouTube.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'tanzen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Drei Lieder wählen', 'Mittel, schnell, langsam. Eine feste Liste spart das Suchen.', null, 60, 'easy', 'none', '{}', 1),
  ('Lied 1: ankommen', 'Nur Füße und Schultern.', null, 210, 'easy', 'none', '{}', 2),
  ('Lied 2: alles', 'Ganzer Raum, Arme über den Kopf.', null, 210, 'easy', 'none', '{}', 3),
  ('Lied 3: ausklingen', 'Große, langsame Bewegungen.', null, 240, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'tanzen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('intervall-lauf', 'routine', 'Laufen und Gehen', 'Die erste Woche des bekannten Einsteigerprogramms: kurze Laufstücke, dazwischen gehen.', 'footprints', 'Sport', 'Laufen', 'weekly'::public.recurrence, '{2,4,6}'::smallint[], 'medium'::public.difficulty, 28, 54, 'Du bist lange nicht gelaufen. Danach geht es mit dem Zielplan „30 Minuten am Stück laufen“ weiter.', 'Das Programm „Couch to 5K“ des britischen Gesundheitsdienstes NHS beginnt genau so. Zwischen zwei Läufen liegt immer ein Ruhetag.', 'Vier Laufstücke statt acht.', '[{"label": "NHS, Couch to 5K", "url": "https://www.nhs.uk/better-health/get-active/get-running-with-couch-to-5k/couch-to-5k-running-plan"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'intervall-lauf');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Einlaufen', 'Zügig gehen.', 300, null, 'easy', 'none', '{}', 1),
  ('Acht Laufstücke', '1 Minute laufen, 1½ Minuten gehen, bis du achtmal gelaufen bist. So langsam, dass du noch in ganzen Sätzen reden kannst.', 1110, null, 'easy', 'none', '{}', 2),
  ('Auslaufen', 'Ruhig gehen.', 300, null, 'easy', 'none', '{}', 3)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'intervall-lauf';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('lauf-ritual', 'routine', 'Lockerer Lauf', '35 Minuten in einem Tempo, bei dem du dich noch unterhalten könntest.', 'footprints', 'Sport', 'Laufen', 'weekly'::public.recurrence, '{2,6}'::smallint[], 'medium'::public.difficulty, 35, 55, 'Du kannst 20 Minuten am Stück laufen und willst dranbleiben.', 'Zweimal eine gute halbe Stunde deckt rund die Hälfte der empfohlenen 150 Minuten Bewegung pro Woche. Der Rest darf Radfahren oder zügiges Gehen sein.', '15 Minuten laufen statt 25.', '[{"label": "gesund.bund.de, Bewegungsempfehlungen", "url": "https://gesund.bund.de/en/healthy-through-exercise"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'lauf-ritual');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Losgehen', 'Fünf Minuten zügig gehen statt dehnen.', 300, null, 'easy', 'none', '{}', 1),
  ('Laufen', 'Sprich zwischendurch einen ganzen Satz laut. Geht das nicht, bist du zu schnell.', 1500, null, 'easy', 'none', '{}', 2),
  ('Ausgehen', 'Langsam gehen, bis der Atem ruhig ist.', 300, null, 'easy', 'none', '{}', 3)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'lauf-ritual';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('fuenf-km', 'pack', '30 Minuten am Stück laufen', 'Neun Wochen, drei Läufe pro Woche, dazwischen immer ein Ruhetag. Am Ende stehen etwa 5 Kilometer.', 'trophy', 'Sport', 'Laufen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 56, 'Du fängst bei null an. Mit Herzproblemen oder Beschwerden in den Gelenken vorher ärztlich klären.', 'Das ist der Ablauf von „Couch to 5K“ des britischen Gesundheitsdienstes NHS. Vor und nach jedem Lauf gehst du fünf Minuten. Eine Woche zu wiederholen ist kein Rückschritt.', null, '[{"label": "NHS, Couch to 5K", "url": "https://www.nhs.uk/better-health/get-active/get-running-with-couch-to-5k/couch-to-5k-running-plan"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'fuenf-km');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Woche 1: dreimal 8 × 1 Minute laufen', 'Dazwischen 1½ Minuten gehen. Die passende Routine heißt „Laufen und Gehen“.', null, null, 'medium', 'none', '{}', 1),
  ('Woche 2: dreimal 6 × 1½ Minuten laufen', 'Dazwischen 2 Minuten gehen.', null, null, 'medium', 'none', '{}', 2),
  ('Woche 3: dreimal 1½, 3, 1½ und 3 Minuten laufen', 'Nach jedem Laufstück genauso lange gehen, wie du gelaufen bist.', null, null, 'medium', 'none', '{}', 3),
  ('Woche 4: dreimal 3, 5, 3 und 5 Minuten laufen', 'Dazwischen 1½, 2½ und wieder 1½ Minuten gehen.', null, null, 'medium', 'none', '{}', 4),
  ('Woche 5: steigern bis 20 Minuten am Stück', 'Lauf 1: 3 × 5 Minuten mit 3 Minuten Gehen. Lauf 2: 2 × 8 Minuten mit 5 Minuten Gehen. Lauf 3: 20 Minuten ohne Pause.', null, null, 'hard', 'none', '{}', 5),
  ('Woche 6: steigern bis 25 Minuten am Stück', 'Lauf 1: 5, 8 und 5 Minuten, dazwischen 3 Minuten gehen. Lauf 2: 2 × 10 Minuten mit 3 Minuten Gehen. Lauf 3: 25 Minuten ohne Pause.', null, null, 'hard', 'none', '{}', 6),
  ('Woche 7: dreimal 25 Minuten laufen', 'Ab jetzt ohne Gehpausen.', null, null, 'hard', 'none', '{}', 7),
  ('Woche 8: dreimal 28 Minuten laufen', 'Das Tempo bleibt gleich, nur die Zeit wächst.', null, null, 'hard', 'none', '{}', 8),
  ('Woche 9: dreimal 30 Minuten laufen', 'Wie weit du kommst, hängt vom Tempo ab. 5 Kilometer in 30 Minuten sind 6 Minuten pro Kilometer.', null, null, 'hard', 'none', '{}', 9)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'fuenf-km';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('zehn-km', 'pack', 'Zehn Kilometer laufen', 'Zehn Wochen, drei Läufe pro Woche, einer davon lang und langsam.', 'footprints', 'Sport', 'Laufen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 57, 'Du schaffst fünf Kilometer oder 30 Minuten am Stück. Sonst zuerst den Plan für fünf Kilometer nehmen.', 'Der lange Lauf baut Ausdauer auf, deshalb wächst nur er. Jede vierte Woche wird kürzer, damit Sehnen und Gelenke hinterherkommen.', null, '[]'::jsonb, 'Üblicher Aufbau im Freizeitlauf. Wochenzahlen sind Richtwerte.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'zehn-km');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Lauf aussuchen und anmelden', 'Zehn bis zwölf Wochen entfernt. Ein Datum hilft mehr als ein Vorsatz.', null, null, 'easy', 'none', '{}', 1),
  ('Drei Lauftage festlegen', 'Zwei kurze unter der Woche, ein langer am Wochenende, nie drei Tage hintereinander.', null, null, 'easy', 'none', '{}', 2),
  ('Langer Lauf: 6 Kilometer', 'So langsam, dass du dich unterhalten könntest. Gehpausen sind erlaubt.', null, null, 'medium', 'none', '{}', 3),
  ('Langer Lauf: 7 Kilometer', 'Einen der kurzen Läufe jetzt mit fünf flotten Minuten in der Mitte.', null, null, 'medium', 'none', '{}', 4),
  ('Leichte Woche', 'Alles um ein Drittel kürzer. Fühlt sich faul an, ist aber Teil des Plans.', null, null, 'easy', 'none', '{}', 5),
  ('Langer Lauf: 8 Kilometer', 'Kleidung und Schuhe tragen, die du am Tag selbst anziehst.', null, null, 'medium', 'none', '{}', 6),
  ('Langer Lauf: 9 Kilometer', 'Danach weißt du, dass der letzte Kilometer auch noch geht.', null, null, 'hard', 'none', '{}', 7),
  ('Letzte Woche ruhig', 'Zwei kurze lockere Läufe, nichts Neues essen, zwei Tage vorher Pause.', null, null, 'easy', 'none', '{}', 8),
  ('Zehn Kilometer laufen', 'Den ersten Kilometer bewusst zu langsam. Überholen kannst du später.', null, null, 'hard', 'none', '{}', 9)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'zehn-km';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('halbmarathon', 'pack', 'Der erste Halbmarathon', 'Zwölf Wochen, drei Einheiten pro Woche. Der lange Lauf wächst auf zwei Stunden.', 'trophy', 'Sport', 'Laufen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 58, 'Du läufst seit mindestens einem halben Jahr regelmäßig und schaffst zehn Kilometer. Über 35, Vorerkrankungen oder lange Pause: vorher Sport-Check beim Arzt.', 'Einsteigerpläne wie der von Runner’s World arbeiten mit drei Einheiten pro Woche. Gesteigert wird der lange Lauf nach Zeit, von 40 auf 120 Minuten, mit kurzen Gehpausen.', null, '[{"label": "Runner''s World, Erster Halbmarathon", "url": "https://www.runnersworld.de/trainingsplaene/erster-halbmarathon-trainingplan/"}]'::jsonb, null, '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'halbmarathon');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Lauf buchen', 'Zwölf bis sechzehn Wochen entfernt. Beliebte Läufe sind Monate vorher voll.', null, null, 'easy', 'none', '{}', 1),
  ('Schuhe prüfen lassen', 'Am besten zwei Paar im Wechsel. Nie mit neuen Schuhen starten.', null, null, 'easy', 'none', '{}', 2),
  ('Woche 1 bis 3: langer Lauf bis 60 Minuten', 'Dazu ein lockerer Lauf und eine Einheit Rad, Schwimmen oder flottes Gehen.', null, null, 'medium', 'none', '{}', 3),
  ('Woche 4 bis 6: langer Lauf bis 80 Minuten', 'Einmal pro Woche etwas Tempo: sechsmal eine Minute zügig, zwei Minuten locker.', null, null, 'medium', 'none', '{}', 4),
  ('Trinken und Essen unterwegs testen', 'Ab etwa 75 Minuten. Im Training ausprobieren, nicht am Wettkampftag.', null, null, 'easy', 'none', '{}', 5),
  ('Woche 7 bis 9: langer Lauf bis 105 Minuten', 'Bei Schmerzen, die beim Laufen stärker werden, aussetzen statt durchbeißen.', null, null, 'hard', 'none', '{}', 6),
  ('Woche 10: einmal 120 Minuten', 'Das ist der längste Lauf. Die Strecke selbst musst du vorher nicht laufen.', null, null, 'hard', 'none', '{}', 7),
  ('Woche 11 und 12: deutlich weniger', 'Kurz und locker, viel schlafen. Startnummer, Anreise und Kleidung klären.', null, null, 'easy', 'none', '{}', 8),
  ('21,1 Kilometer', 'Erste fünf Kilometer langsamer, als es sich anfühlt. An jeder Station trinken.', null, null, 'hard', 'none', '{}', 9)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'halbmarathon';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('lauf-abc', 'routine', 'Lauf-Technik', 'Zwanzig Minuten Übungen für einen leichteren Schritt.', 'footprints', 'Sport', 'Laufen', 'weekly'::public.recurrence, '{3}'::smallint[], 'medium'::public.difficulty, 23, 59, 'Du läufst schon regelmäßig und willst runder laufen. Mit Achillessehnen- oder Wadenproblemen aussetzen.', 'Das Lauf-ABC zerlegt den Schritt in Teile: Fuß, Knie, Ferse, Abdruck. Man macht es ausgeruht, nicht nach einem langen Lauf.', 'Fußgelenklauf und Kniehebelauf.', '[]'::jsonb, 'Fester Bestandteil im Lauftraining von Vereinen. Wie viel schneller es macht, ist sehr verschieden.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'lauf-abc');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Einlaufen', 'Locker, flache Strecke.', 480, null, 'easy', 'none', '{}', 1),
  ('Fußgelenklauf', 'Winzige Schritte, Ferse bis Zehe abrollen. Zweimal 20 Meter, zurückgehen.', null, 120, 'easy', 'none', '{}', 2),
  ('Kniehebelauf', 'Knie bis Hüfthöhe, Oberkörper aufrecht. Zweimal 20 Meter.', null, 120, 'easy', 'none', '{}', 3),
  ('Anfersen', 'Fersen zum Po, kleine schnelle Schritte. Zweimal 20 Meter.', null, 120, 'easy', 'none', '{}', 4),
  ('Hopserlauf', 'Kräftig nach oben abdrücken, Arme mitnehmen. Zweimal 20 Meter.', null, 120, 'easy', 'none', '{}', 5),
  ('Steigerungen', 'Dreimal 60 Meter, von locker auf zügig, nicht sprinten.', null, 240, 'easy', 'none', '{}', 6),
  ('Auslaufen', 'Ganz locker.', 180, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'lauf-abc';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('intervall-gehen', 'routine', 'Intervall-Gehen, drei zu drei', 'Drei Minuten zügig, drei Minuten locker, fünf Runden. Bekannt als Japanese Walking.', 'footprints', 'Sport', 'Gehen, Rad und Wasser', 'weekly'::public.recurrence, '{1,3,5,7}'::smallint[], 'easy'::public.difficulty, 30, 60, 'Joggen ist dir zu viel, Spazieren zu wenig. Bei Herzkrankheiten vorher mit der Praxis sprechen.', 'In einer japanischen Studie mit 246 Menschen, im Schnitt 63 Jahre alt, verbesserten sich Beinkraft, Ausdauer und Blutdruck stärker als bei gleichmäßigem Gehen. Gut jede fünfte Person brach allerdings ab.', 'Zwei Runden, zwölf Minuten.', '[{"label": "aponet, Japanisches Gehen", "url": "https://www.aponet.de/artikel/so-geht-japanisches-gehen-schritt-fuer-schritt-gesuender-31916"}, {"label": "Daily Maverick, Fitness-Trends im Faktencheck", "url": "https://www.dailymaverick.co.za/article/2026-04-01-what-the-science-really-says-about-viral-fitness-trends/"}]'::jsonb, null, '2026-12-24'::date, 'Die Suche nach „Japanese Walking“ stieg innerhalb eines Jahres um fast das Dreißigfache.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'intervall-gehen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Runde 1 zügig', 'So schnell, dass längere Sätze schwerfallen.', 180, null, 'easy', 'none', '{}', 1),
  ('Runde 1 locker', 'Weitergehen, nicht stehen bleiben.', 180, null, 'easy', 'none', '{}', 2),
  ('Runde 2 zügig', 'Arme mitschwingen, Schritte schneller statt länger.', 180, null, 'easy', 'none', '{}', 3),
  ('Runde 2 locker', 'Schultern fallen lassen.', 180, null, 'easy', 'none', '{}', 4),
  ('Runde 3 zügig', 'Halbzeit.', 180, null, 'easy', 'none', '{}', 5),
  ('Runde 3 locker', 'Atem beruhigen.', 180, null, 'easy', 'none', '{}', 6),
  ('Runde 4 zügig', 'Eine leichte Steigung zählt doppelt.', 180, null, 'easy', 'none', '{}', 7),
  ('Runde 4 locker', 'Fast geschafft.', 180, null, 'easy', 'none', '{}', 8),
  ('Runde 5 zügig', 'Letzter schneller Block.', 180, null, 'easy', 'none', '{}', 9),
  ('Runde 5 locker', 'Bis nach Hause ausgehen.', 180, null, 'easy', 'none', '{}', 10)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'intervall-gehen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('laufband-steigung', 'routine', 'Laufband mit Steigung', 'Bergauf gehen statt rennen. 30 Minuten, die ohne Joggen anstrengend sind.', 'footprints', 'Sport', 'Gehen, Rad und Wasser', 'weekly'::public.recurrence, '{2,4}'::smallint[], 'medium'::public.difficulty, 30, 61, 'Du hast Zugang zu einem Laufband. Bei Achillessehnen-, Waden- oder Rückenbeschwerden mit wenig Steigung bleiben.', 'Das Original geht 30 Minuten bei zwölf Prozent Steigung und knapp fünf Stundenkilometern. Das ist für den Anfang viel, deshalb steigert diese Fassung in Stufen.', 'Fünfzehn Minuten bei sechs Prozent.', '[]'::jsonb, 'Eigene, sanftere Fassung eines bekannten Trends. Zum Original gibt es bisher nur kleine Studien.', '2026-12-24'::date, 'Ging unter dem Namen „12-3-30“ viral.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'laufband-steigung');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Flach eingehen', '4 bis 5 Stundenkilometer, ohne Steigung.', 300, null, 'easy', 'none', '{}', 1),
  ('Vier bis sechs Prozent', 'Nicht am Griff festhalten. Wenn du es musst, ist es zu steil.', 480, null, 'easy', 'none', '{}', 2),
  ('Acht bis zehn Prozent', 'Kurze Schritte, Oberkörper aufrecht.', 480, null, 'easy', 'none', '{}', 3),
  ('Zwölf Prozent, wenn es geht', 'Sonst auf der letzten Stufe bleiben.', 300, null, 'easy', 'none', '{}', 4),
  ('Flach ausgehen', 'Danach Waden dehnen, pro Seite eine halbe Minute.', 240, null, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'laufband-steigung';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('rad-runde', 'routine', 'Feierabendrunde mit dem Rad', 'Eine Stunde, immer dieselbe Schleife, damit du nicht planen musst.', 'bike', 'Sport', 'Gehen, Rad und Wasser', 'weekly'::public.recurrence, '{3}'::smallint[], 'medium'::public.difficulty, 56, 62, 'Du willst Ausdauer aufbauen und die Gelenke schonen.', 'Eine feste Strecke zeigt nach ein paar Wochen von allein, ob du fitter wirst. Kleine Gänge mit schnellem Tritt sind für die Knie angenehmer als dicke Gänge.', 'Zwanzig Minuten, halbe Schleife.', '[]'::jsonb, 'Übliche Empfehlungen aus dem Freizeitradsport.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'rad-runde');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Kurzer Blick aufs Rad', 'Reifen fest, beide Bremsen greifen, Licht geht.', null, 60, 'easy', 'none', '{}', 1),
  ('Locker einrollen', 'Leichter Gang.', 600, null, 'easy', 'none', '{}', 2),
  ('Zügiger Mittelteil', 'Etwa 80 bis 90 Umdrehungen pro Minute. Reden geht, singen nicht mehr.', 2100, null, 'easy', 'none', '{}', 3),
  ('Ausrollen', 'Die letzten zehn Minuten ohne Druck.', 600, null, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'rad-runde';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('rad-saison', 'pack', 'Fahrrad fit für den Frühling', 'Ein Nachmittag, danach fährt es sich wie neu.', 'bike', 'Sport', 'Gehen, Rad und Wasser', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 63, 'Das Rad stand über den Winter.', 'Die Liste folgt dem Frühjahrscheck des ADAC. Bremsen zuerst, weil du ohne sie nicht probefahren solltest.', null, '[{"label": "ADAC, Frühlingscheck Fahrrad", "url": "https://www.adac.de/rund-ums-fahrzeug/zweirad/fahrrad-ebike-pedelec/kauf-ausruestung/fruehlingscheck-fahrrad-2026/"}]'::jsonb, null, '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'rad-saison');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Putzen', 'Eimer Wasser, Schwamm, kein Hochdruckreiniger. Dabei fallen lose Schrauben auf.', null, null, 'easy', 'none', '{}', 1),
  ('Bremsen prüfen', 'Beide greifen gleichmäßig, Hebel lassen sich nicht bis zum Lenker ziehen. Unsicher? Werkstatt.', null, null, 'easy', 'none', '{}', 2),
  ('Reifen aufpumpen', 'Der erlaubte Druck steht auf der Reifenflanke. Risse oder Fäden sichtbar: tauschen.', null, null, 'easy', 'none', '{}', 3),
  ('Kette reinigen und ölen', 'Mit säurefreiem Kettenöl, Überschuss abwischen. Eine Kette hält etwa 3.000 bis 6.000 Kilometer.', null, null, 'easy', 'none', '{}', 4),
  ('Licht, Reflektoren und Klingel testen', 'Ohne weiße Streifen am Reifen brauchst du vier gelbe Speichenreflektoren.', null, null, 'easy', 'none', '{}', 5),
  ('Sattel und Lenker einstellen', 'Ferse auf dem Pedal unten: Das Bein ist fast gestreckt.', null, null, 'easy', 'none', '{}', 6),
  ('Probefahrt', 'Alle Gänge einmal durchschalten, in einer ruhigen Straße.', null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'rad-saison';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('schwimm-einheit', 'routine', 'Eine Einheit im Schwimmbad', 'Gut eine halbe Stunde mit Plan statt Bahnen zählen bis zur Langeweile.', 'waves', 'Sport', 'Gehen, Rad und Wasser', 'weekly'::public.recurrence, '{6}'::smallint[], 'medium'::public.difficulty, 34, 64, 'Du schwimmst sicher und willst mehr als gemütlich hin und her.', 'Kurze Strecken mit Pause sind im Einstieg besser als eine lange. So baut auch das Achtwochenprogramm der Techniker Krankenkasse auf: erst 25 bis 50 Meter, später 100 und mehr.', 'Einschwimmen und viermal 50 Meter.', '[{"label": "Techniker Krankenkasse, Schwimmprogramm", "url": "https://www.tk.de/techniker/magazin/sport/training/schwimmen-trainingsprogramm-ausdauer-2004046"}]'::jsonb, null, '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'schwimm-einheit');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('100 Meter einschwimmen', 'Ganz locker, beliebiger Stil.', null, 240, 'easy', 'none', '{}', 1),
  ('Viermal 50 Meter', 'Dazwischen etwa 45 Sekunden Pause. Auf langes Gleiten achten.', null, 480, 'easy', 'none', '{}', 2),
  ('Nur Beine', 'Viermal 25 Meter mit Brett.', null, 300, 'easy', 'none', '{}', 3),
  ('Pyramide', '25, 50, 75, 50, 25 Meter, dazwischen kurz Luft holen.', null, 600, 'easy', 'none', '{}', 4),
  ('100 Meter ausschwimmen', 'Rücken, wenn du magst.', null, 240, 'easy', 'none', '{}', 5),
  ('Dehnen am Rand', 'Schultern und Brust, noch im warmen Wasser.', null, 180, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'schwimm-einheit';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('schwimmen-45', 'pack', '45 Minuten am Stück schwimmen', 'Acht Wochen, drei Mal pro Woche. Aus 50 Metern werden 45 Minuten.', 'waves', 'Sport', 'Gehen, Rad und Wasser', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 65, 'Du kannst sicher schwimmen, aber nach zwei Bahnen ist die Luft weg.', 'Das ist der Aufbau aus dem Ausdauerprogramm der Techniker Krankenkasse. Wer eine Woche auslässt, wiederholt die vorige.', null, '[{"label": "Techniker Krankenkasse, Schwimmprogramm", "url": "https://www.tk.de/techniker/magazin/sport/training/schwimmen-trainingsprogramm-ausdauer-2004046"}]'::jsonb, null, '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'schwimmen-45');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Bad und Zeiten aussuchen', 'Schau nach Bahnenschwimmen ohne Kursbetrieb. Frühmorgens ist es oft am leersten.', null, null, 'easy', 'none', '{}', 1),
  ('Brille, die nicht drückt', 'Im Laden ohne Band ans Auge drücken. Hält sie kurz von allein, passt sie.', null, null, 'easy', 'none', '{}', 2),
  ('Woche 1 und 2: kurze Strecken', '25 bis 50 Meter mit bis zu einer Minute Pause, dazu fünf bis acht Minuten locker am Stück.', null, null, 'medium', 'none', '{}', 3),
  ('Woche 3 und 4: Technik', 'Arme und Beine getrennt üben, Pyramiden von 25 bis 100 Meter.', null, null, 'medium', 'none', '{}', 4),
  ('Woche 5 und 6: längere Stücke', 'Zehn bis zwanzig Minuten am Stück, einmal sechsmal 100 Meter.', null, null, 'medium', 'none', '{}', 5),
  ('Woche 7: 25 bis 35 Minuten', 'Tempo so wählen, dass du ruhig ausatmest.', null, null, 'hard', 'none', '{}', 6),
  ('Woche 8: 45 Minuten', 'Vorher Bescheid sagen, dass du die Bahn länger brauchst. Danach heiß duschen.', null, null, 'hard', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'schwimmen-45';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('sportabzeichen', 'pack', 'Das Deutsche Sportabzeichen', 'Vier Prüfungen, eine aus jeder Gruppe, und ein Schwimmnachweis.', 'trophy', 'Sport', 'Gehen, Rad und Wasser', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 66, 'Du magst klare Ziele und Abwechslung. Mitmachen geht auch ohne Verein.', 'Geprüft werden Ausdauer, Kraft, Schnelligkeit und Koordination. Aus jeder Gruppe wählst du eine Disziplin, die Anforderungen richten sich nach Alter und Geschlecht.', null, '[{"label": "Stadt Münster, Sportabzeichen", "url": "https://www.stadt-muenster.de/sportamt/sportabzeichen/wissenswertes"}]'::jsonb, null, '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'sportabzeichen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Anforderungen für dein Alter ansehen', 'Auf der Seite des Deutschen Sportabzeichens. Es gibt Bronze, Silber und Gold.', null, null, 'easy', 'none', '{}', 1),
  ('Vier Disziplinen wählen', 'Eine je Gruppe. Nimm, was du schon kannst: Radfahren und Schwimmen zählen auch.', null, null, 'easy', 'none', '{}', 2),
  ('Prüftermin finden', 'Viele Vereine und Städte bieten von Frühjahr bis Herbst offene Abende an, mit Training.', null, null, 'easy', 'none', '{}', 3),
  ('Schwimmnachweis klären', 'Ab 12 Jahren: 200 Meter in höchstens 11 Minuten oder 15 Minuten am Stück. Eine Schwimmdisziplin zählt ebenfalls.', null, null, 'easy', 'none', '{}', 4),
  ('Vier bis sechs Wochen üben', 'Vor allem Weitsprung, Seilspringen oder Wurf. Technik bringt dort mehr als Kraft.', null, null, 'medium', 'none', '{}', 5),
  ('Prüfungen ablegen', 'Sie müssen nicht am selben Tag sein, aber im selben Kalenderjahr.', null, null, 'hard', 'none', '{}', 6),
  ('Prüfkarte einreichen', 'Den Weg kennt die Prüfperson. Viele Krankenkassen rechnen das Abzeichen im Bonusprogramm an.', null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'sportabzeichen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('sonnengruss', 'routine', 'Fünf Sonnengrüße', 'Eine Bewegungsfolge, fünfmal. Atem gibt das Tempo vor.', 'sun', 'Sport', 'Yoga', 'daily'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 10, 67, 'Du willst morgens in Bewegung kommen. Bei Handgelenk-, Schulter- oder Rückenproblemen die Kobra klein halten und Stützpositionen auf Knien.', 'Jede Bewegung hängt an einem Atemzug, dadurch musst du nichts zählen. Im herabschauenden Hund bleibst du fünf Atemzüge, das ist die Dehnung für Rücken und Beine.', 'Zwei Runden.', '[{"label": "Utopia, Sonnengruß", "url": "https://utopia.de/ratgeber/yoga-sonnengruss-abfolge-und-wirkung/"}]'::jsonb, null, '2026-12-24'::date, 'Zehn Minuten Yoga am Morgen stehen unter den meistgesehenen Workouts auf YouTube.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'sonnengruss');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Stehen und ankommen', 'Füße hüftbreit, drei ruhige Atemzüge.', 30, null, 'easy', 'none', '{}', 1),
  ('Runde 1, sehr langsam', 'Einatmen Arme hoch, ausatmen vorbeugen, einatmen Rücken lang, ausatmen in den Stütz, einatmen Kobra, ausatmen Hund.', 120, null, 'easy', 'none', '{}', 2),
  ('Runde 2', 'Hund fünf Atemzüge halten. Knie dürfen gebeugt sein, der lange Rücken ist wichtiger.', 105, null, 'easy', 'none', '{}', 3),
  ('Runde 3', 'Einatmen Füße nach vorn, ausatmen Vorbeuge, einatmen aufrichten, ausatmen Hände vor die Brust.', 105, null, 'easy', 'none', '{}', 4),
  ('Runde 4', 'Ohne nachzudenken, nur Atem.', 90, null, 'easy', 'none', '{}', 5),
  ('Runde 5', 'Wieder langsam.', 105, null, 'easy', 'none', '{}', 6),
  ('Nachspüren', 'Stehen bleiben, Augen zu.', 45, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'sonnengruss';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('yoga-einstieg', 'routine', 'Yoga für den Anfang', 'Acht Haltungen in zwanzig Minuten, alle am Boden oder im Stand.', 'stretch', 'Sport', 'Yoga', 'weekly'::public.recurrence, '{2,4,7}'::smallint[], 'easy'::public.difficulty, 20, 68, 'Du hast noch nie oder lange nicht geübt. In der Schwangerschaft bitte einen passenden Kurs wählen.', 'Die Reihenfolge geht von ruhig über stehend zu liegend. Drei bis fünf Atemzüge pro Haltung sind genug, um anzukommen, und kurz genug, um nicht zu kämpfen.', 'Kindhaltung, Hund, Schlusshaltung.', '[]'::jsonb, 'Grundhaltungen aus dem Hatha-Yoga. Ein Kurs ersetzt niemand, der die Haltung von außen sieht. Viele Kassen bezahlen Präventionskurse mit.', '2026-12-24'::date, 'Yoga für den Einstieg steht unter den meistgesehenen Workouts auf YouTube.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'yoga-einstieg');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Schneidersitz', 'Auf ein Kissen setzen, dann wird der Rücken von allein gerade.', 90, null, 'easy', 'none', '{}', 1),
  ('Katze und Kuh', 'Im Vierfüßler mit dem Atem rund und lang werden.', 90, null, 'easy', 'none', '{}', 2),
  ('Herabschauender Hund', 'Knie beugen, Hüfte nach oben und hinten. Pro Atemzug ein Bein strecken.', 90, null, 'easy', 'none', '{}', 3),
  ('Krieger 2, beide Seiten', 'Vorderes Knie über dem Fuß, Blick über die vordere Hand.', 150, null, 'easy', 'none', '{}', 4),
  ('Dreieck, beide Seiten', 'Hand ans Schienbein, nicht ans Knie.', 150, null, 'easy', 'none', '{}', 5),
  ('Baum, beide Seiten', 'Fuß an Wade oder Oberschenkel, nie ans Knie. Wand in Reichweite.', 120, null, 'easy', 'none', '{}', 6),
  ('Kindhaltung', 'Stirn ablegen, Arme nach vorn oder neben den Körper.', 120, null, 'easy', 'none', '{}', 7),
  ('Drehung im Liegen', 'Knie zur Seite, Schultern bleiben unten. Beide Seiten.', 150, null, 'easy', 'none', '{}', 8),
  ('Schlusshaltung', 'Auf dem Rücken liegen und wirklich nichts tun.', 240, null, 'easy', 'none', '{}', 9)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'yoga-einstieg';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('yoga-abend', 'routine', 'Ruhiges Abend-Yoga', 'Fünf lange Haltungen im Liegen und Sitzen, direkt vor dem Bett.', 'moon', 'Sport', 'Yoga', 'weekly'::public.recurrence, '{1,3,5,7}'::smallint[], 'easy'::public.difficulty, 18, 69, 'Du bist abends unruhig und willst dich nicht noch einmal anstrengen.', 'Zwei bis drei Minuten pro Haltung lassen Zeit, dass Muskeln nachgeben. Es gibt nichts zu schaffen, deshalb auch keine stehenden Übungen.', 'Beine an die Wand.', '[]'::jsonb, 'Angelehnt an Yin-Yoga. Kissen und Decken machen es besser, nicht leichter.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'yoga-abend');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Kindhaltung', 'Kissen unter den Bauch.', 150, null, 'easy', 'none', '{}', 1),
  ('Schmetterling', 'Fußsohlen aneinander, Oberkörper locker nach vorn.', 180, null, 'easy', 'none', '{}', 2),
  ('Drehung im Liegen rechts', 'Knie nach rechts fallen lassen, Kissen darunter.', 120, null, 'easy', 'none', '{}', 3),
  ('Drehung im Liegen links', 'Andere Seite.', 120, null, 'easy', 'none', '{}', 4),
  ('Beine an die Wand', 'Po nah an die Wand, Arme zur Seite. Kribbeln die Füße, Knie beugen.', 300, null, 'easy', 'none', '{}', 5),
  ('Liegen bleiben', 'Zugedeckt, Hände auf dem Bauch.', 180, null, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'yoga-abend';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('yoga-dreissig', 'pack', '30 Tage Yoga', 'Jeden Tag ein bisschen. Zehn Minuten zählen genauso wie dreißig.', 'calendar-check', 'Sport', 'Yoga', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 70, 'Du willst eine Gewohnheit, keine Bestleistung.', 'Der Plan wächst in vier Abschnitten und rechnet mit Lücken. Ein verpasster Tag wird nicht nachgeholt, sonst wird aus Yoga Schuldenverwaltung.', null, '[]'::jsonb, 'Übliches Challenge-Format, hier mit Puffer.', '2026-12-24'::date, '30-Tage-Challenges gehören zu den beliebtesten Formaten für neue Gewohnheiten.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'yoga-dreissig');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Matte dort hinlegen, wo du sie siehst', 'Und eine feste Zeit wählen: vor dem ersten Kaffee oder nach der Arbeit.', null, null, 'easy', 'none', '{}', 1),
  ('Tag 1 bis 7: zehn Minuten', 'Fünf Sonnengrüße oder Kindhaltung, Hund und Liegen.', null, null, 'easy', 'none', '{}', 2),
  ('Tag 8 bis 14: zwanzig Minuten an drei Tagen', '„Yoga für den Anfang“. Die anderen Tage bleiben kurz.', null, null, 'medium', 'none', '{}', 3),
  ('Halbzeit: Kurs vor Ort oder online testen', 'Einmal jemand schauen lassen, wie dein Hund und dein Krieger aussehen.', null, null, 'easy', 'none', '{}', 4),
  ('Tag 15 bis 21: Abendtage dazunehmen', 'Zweimal ruhig vor dem Schlafen statt morgens.', null, null, 'medium', 'none', '{}', 5),
  ('Tag 22 bis 30: eigene Reihenfolge', 'Fünf Haltungen, die dir gutgetan haben, in deiner Folge.', null, null, 'medium', 'none', '{}', 6),
  ('Entscheiden, wie viel bleibt', 'Zwei feste Tage pro Woche halten länger als der Vorsatz „täglich“.', null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'yoga-dreissig';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('mobility-morgen', 'routine', 'Acht Minuten beweglich', 'Einmal durch alle großen Gelenke, von der Wirbelsäule bis zu den Fußgelenken.', 'stretch', 'Sport', 'Beweglich bleiben', 'daily'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 8, 71, 'Du fühlst dich morgens oder nach langem Sitzen steif.', 'Jede Übung bewegt ein Gelenk, das beim Sitzen kaum etwas zu tun hat: Hüfte, Brustwirbelsäule, Schultern, Fußgelenke. Bewegen statt halten, darum geht es auch kalt.', 'Katze-Kuh und tiefe Hocke.', '[]'::jsonb, 'Bewährte Übungen aus dem Mobilitätstraining. Eine bestimmte Reihenfolge ist nicht untersucht.', '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'mobility-morgen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Katze-Kuh', 'Auf Händen und Knien Rücken runden und strecken, im Tempo deines Atems.', 60, null, 'easy', 'none', '{}', 1),
  ('Brustkorb drehen', 'Im Vierfüßlerstand eine Hand an den Hinterkopf, Ellbogen Richtung Decke öffnen. Nach der Hälfte wechseln.', 90, null, 'easy', 'none', '{}', 2),
  ('Hüfte öffnen', 'Großer Ausfallschritt, hinteres Knie am Boden, Becken nach vorn schieben und wieder lösen. Nach der Hälfte wechseln.', 90, null, 'easy', 'none', '{}', 3),
  ('Tiefe Hocke', 'Fersen am Boden, sonst ein Buch darunterlegen. Sanft von Seite zu Seite wippen.', 60, null, 'easy', 'none', '{}', 4),
  ('Knie zur Wand', 'Fuß eine Handbreit vor die Wand, Knie nach vorn schieben, Ferse bleibt unten. Nach der Hälfte wechseln.', 90, null, 'easy', 'none', '{}', 5),
  ('Schultern an der Wand', 'Rücken an die Wand, Unterarme anlegen und langsam nach oben schieben.', 60, null, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'mobility-morgen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('dehnen-ganzer-koerper', 'routine', 'Einmal alles dehnen', 'Sieben Dehnungen, von den Waden bis zu den Schultern. Zwölf Minuten.', 'stretch', 'Sport', 'Beweglich bleiben', 'weekly'::public.recurrence, '{3,7}'::smallint[], 'easy'::public.difficulty, 12, 72, 'Nach dem Training oder nach einem langen Tag im Sitzen fühlst du dich steif.', '45 bis 60 Sekunden pro Dehnung und Seite, warm statt kalt. Es soll ziehen, nicht stechen. Gegen Muskelkater hilft Dehnen übrigens kaum.', 'Hüftbeuger und Brust.', '[]'::jsonb, 'Klassische Dehnübungen. Beweglicher wird, wer es regelmäßig macht, meist nach einigen Wochen.', '2026-12-24'::date, 'Dehnen ist in Deutschland das drittbeliebteste Trainingsthema auf YouTube.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'dehnen-ganzer-koerper');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Waden an der Wand', 'Ferse unten, Knie gestreckt. Pro Seite 45 Sekunden.', 90, null, 'easy', 'none', '{}', 1),
  ('Hüftbeuger', 'Ausfallschritt, hinteres Knie am Boden, Becken nach vorn schieben.', 120, null, 'easy', 'none', '{}', 2),
  ('Oberschenkelrückseite', 'Rückenlage, Bein mit Handtuch heranziehen.', 120, null, 'easy', 'none', '{}', 3),
  ('Gesäß', 'Rückenlage, Fuß aufs andere Knie.', 120, null, 'easy', 'none', '{}', 4),
  ('Brust', 'Unterarm an den Türrahmen, Oberkörper wegdrehen.', 90, null, 'easy', 'none', '{}', 5),
  ('Seite', 'Arm über den Kopf, zur anderen Seite neigen.', 60, null, 'easy', 'none', '{}', 6),
  ('Kindhaltung', 'Hände weit nach vorn.', 90, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'dehnen-ganzer-koerper';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('huefte-oeffnen', 'routine', 'Hüfte lockern nach dem Sitzen', 'Zehn Minuten gegen das steife Gefühl beim Aufstehen.', 'armchair', 'Sport', 'Beweglich bleiben', 'weekly'::public.recurrence, '{1,3,5}'::smallint[], 'easy'::public.difficulty, 9, 73, 'Du sitzt viel und merkst es in Leiste oder unterem Rücken. Bei Hüft-OP oder Arthrose die Übungen mit der Physiopraxis abstimmen.', 'Beim Sitzen ist die Hüfte stundenlang gebeugt. Deshalb wechseln hier Strecken, Drehen und Beugen ab.', 'Hüftbeuger, beide Seiten.', '[]'::jsonb, 'Bewährte Übungen aus dem Mobilitätstraining.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'huefte-oeffnen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Knie kreisen im Stand', 'Festhalten, Knie heben und nach außen führen. Zehnmal pro Seite.', 60, null, 'easy', 'none', '{}', 1),
  ('Hüftbeuger-Stretch', 'Hinteres Knie weich lagern, Po anspannen.', 120, null, 'easy', 'none', '{}', 2),
  ('90 zu 90', 'Am Boden sitzen, beide Beine im rechten Winkel, von Seite zu Seite drehen.', 90, null, 'easy', 'none', '{}', 3),
  ('Tiefe Hocke', 'Fersen am Boden oder auf einem Buch. Am Türrahmen festhalten ist erlaubt.', 90, null, 'easy', 'none', '{}', 4),
  ('Taube im Liegen', 'Rückenlage, Fuß aufs andere Knie, heranziehen.', 120, null, 'easy', 'none', '{}', 5),
  ('Beckenheben', 'Zwölfmal langsam, oben zwei Sekunden.', null, 60, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'huefte-oeffnen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('faszienrolle', 'routine', 'Beine ausrollen', 'Zehn Minuten mit der Rolle, langsam und ohne Zähne zusammenbeißen.', 'wind', 'Sport', 'Beweglich bleiben', 'weekly'::public.recurrence, '{3,6}'::smallint[], 'easy'::public.difficulty, 10, 74, 'Die Beine sind nach Sport oder langem Stehen schwer. Nicht bei Krampfadern, Thrombose, Blutverdünnern oder frischen Verletzungen.', 'Rollen kann kurzfristig beweglicher machen und fühlt sich für viele gut an. Langsam zählt mehr als fest, etwa zwei bis drei Zentimeter pro Sekunde.', 'Nur die Waden.', '[]'::jsonb, 'Verbreitete Praxis im Freizeitsport. Was genau im Gewebe passiert, ist umstritten.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'faszienrolle');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Waden', 'Hände stützen, Po leicht anheben. Pro Seite eine Minute.', 120, null, 'easy', 'none', '{}', 1),
  ('Oberschenkel hinten', 'Von knapp über dem Knie bis zum Po, nie direkt in der Kniekehle.', 120, null, 'easy', 'none', '{}', 2),
  ('Oberschenkel vorn', 'Bauchlage, Unterarme stützen.', 120, null, 'easy', 'none', '{}', 3),
  ('Gesäß', 'Auf der Rolle sitzen, ein Fuß aufs andere Knie.', 90, null, 'easy', 'none', '{}', 4),
  ('Oberer Rücken', 'Hände hinter den Kopf, Becken am Boden. Den unteren Rücken auslassen.', 60, null, 'easy', 'none', '{}', 5),
  ('Füße', 'Mit einem Ball, im Stehen.', 60, null, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'faszienrolle';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('spagat', 'pack', 'Dem Spagat näher kommen', 'Zwölf Wochen, vier Mal pro Woche. Gemessen wird in Zentimetern, nicht in ja oder nein.', 'target', 'Sport', 'Beweglich bleiben', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 75, 'Du bist gesund in Hüfte, Knie und Leiste. Manche Hüftgelenke lassen den vollen Spagat nicht zu, das ist Knochenbau und kein Trainingsfehler.', 'Beweglichkeit braucht Wiederholung, nicht Schmerz. Darum steigert der Plan erst die Häufigkeit, dann die Tiefe.', null, '[]'::jsonb, 'Übliches Vorgehen im Dehntraining. Fortschritt ist sehr unterschiedlich.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'spagat');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Ausgangswert messen', 'Warm machen, in den Ausfallspagat, Abstand Becken zum Boden messen. Foto von der Seite.', null, null, 'easy', 'none', '{}', 1),
  ('Zwei Bücherstapel oder Blöcke besorgen', 'Hände darauf nehmen Gewicht von den Beinen. So bestimmst du die Tiefe.', null, null, 'easy', 'none', '{}', 2),
  ('Woche 1 bis 4: viermal zehn Minuten', 'Hüftbeuger, Oberschenkelrückseite, halber Spagat. Immer nach dem Aufwärmen.', null, null, 'medium', 'none', '{}', 3),
  ('Neu messen', 'Meist sind die ersten Zentimeter die schnellsten.', null, null, 'easy', 'none', '{}', 4),
  ('Woche 5 bis 8: Anspannen und loslassen', 'In der Dehnung fünf Sekunden Füße in den Boden drücken, lösen, tiefer sinken. Dreimal pro Seite.', null, null, 'medium', 'none', '{}', 5),
  ('Woche 9 bis 12: längere Haltezeiten', 'Bis zwei Minuten pro Seite. Stechen in Leiste oder Knie heißt sofort raus.', null, null, 'medium', 'none', '{}', 6),
  ('Zum dritten Mal messen und entscheiden', 'Weiter Richtung Boden oder den Stand mit zweimal pro Woche halten.', null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'spagat';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('sportverein-beitreten', 'pack', 'Einem Sportverein beitreten', 'Von der Suche bis zur Anmeldung in etwa vier Wochen. Mit Probetraining, bevor du unterschreibst.', 'users', 'Sport', 'Verein und Team', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 76, 'Du willst mit anderen Sport machen und nicht jedes Mal neu verabreden. Auch für Wiedereinsteiger*innen nach langer Pause.', 'In einem Verein kommen Termin, Anleitung und Gruppe zusammen. Es gibt rund 85.000 Sportvereine, oft auch mit Gruppen für Erwachsene ohne Vorkenntnisse. Probetraining ist üblich, meist ein bis zwei Einheiten.', null, '[{"label": "DFB, Bestandserhebung des DOSB 2026", "url": "https://www.dfb.de/news/30-millionen-mitgliedschaften-dosb-verzeichnet-dritten-rekordwert-in-folge"}, {"label": "ARAG Sportversicherung, Probetraining im Verein", "url": "https://www.arag.de/vereinsversicherung/probetraining-im-verein"}]'::jsonb, null, '2026-12-25'::date, 'Über 30 Millionen Mitgliedschaften zählen die deutschen Sportvereine 2026, so viele wie nie.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'sportverein-beitreten');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Zwei Sportarten auswählen', 'Eine, die du kennst, und eine, die dich reizt. Badminton, Volleyball, Rudern, Judo, Tischtennis, Tanzen.', null, null, 'easy', 'none', '{}', 1),
  ('Drei Vereine in der Nähe heraussuchen', 'Such nach Sportart und Stadtteil. Unter zwanzig Minuten Weg, sonst scheitert es im November.', null, null, 'easy', 'none', '{}', 2),
  ('Nachricht an die Abteilung schreiben', '„Ich bin 34, habe lange nicht gespielt. Welche Gruppe passt, und wann kann ich zur Probe kommen?“', null, null, 'easy', 'none', '{}', 3),
  ('Erstes Probetraining', 'Vorher fragen, was du mitbringen sollst und ob du als Gast versichert bist.', null, null, 'medium', 'none', '{}', 4),
  ('Zweites Probetraining, gern woanders', 'Achte darauf, ob dich jemand anspricht. Das sagt mehr als die Halle.', null, null, 'medium', 'none', '{}', 5),
  ('Beitrag und Kündigung lesen', 'Oft gibt es Aufnahmegebühr und Zusatzbeitrag der Abteilung. Viele Vereine lassen nur zum Halbjahr oder Jahresende kündigen.', null, null, 'easy', 'none', '{}', 6),
  ('Anmelden und feste Tage eintragen', 'Einmal oder zweimal pro Woche, was realistisch ist. Danach übernimmst du „Zum Vereinstraining gehen“.', null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'sportverein-beitreten';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('vereinstraining', 'routine', 'Zum Vereinstraining gehen', 'Ein-, zwei- oder dreimal pro Woche zur selben Zeit in dieselbe Halle.', 'calendar-check', 'Sport', 'Verein und Team', 'weekly'::public.recurrence, '{2,4}'::smallint[], 'medium'::public.difficulty, 100, 77, 'Du bist in einem Verein oder gerade zur Probe da und willst wirklich hingehen.', 'Die Gruppe lernt dich nur kennen, wenn du kommst. Auch an mittelmäßigen Tagen hinzugehen zählt hier mehr als eine gute Leistung.', 'Hingehen und nach der Hälfte aufhören. Vorher kurz Bescheid sagen.', '[]'::jsonb, 'Bewährte Gewohnheit aus dem Vereinssport.', '2026-12-25'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'vereinstraining');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Zusagen oder absagen', 'Bis mittags in der Gruppe. Eine Absage hilft den anderen beim Planen, Schweigen nicht.', null, 30, 'easy', 'none', '{}', 1),
  ('Training', 'Zehn Minuten früher da sein und beim Aufbauen helfen. Dabei lernst du Namen am schnellsten.', null, 5400, 'easy', 'none', '{}', 2),
  ('Kurz bleiben', 'Abbauen, umziehen, fragen, wer noch etwas trinken geht.', null, 600, 'easy', 'none', '{}', 3)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'vereinstraining';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('lauftreff', 'routine', 'Zum Lauftreff gehen', 'Einmal pro Woche mit anderen laufen, meist ohne Mitgliedschaft.', 'footprints', 'Sport', 'Verein und Team', 'weekly'::public.recurrence, '{3}'::smallint[], 'medium'::public.difficulty, 52, 78, 'Allein kommst du nicht los, oder dir ist beim Laufen langweilig. Wer ganz neu anfängt, sucht besser eine Anfängergruppe.', 'Bei vielen Lauftreffs darfst du ohne Mitgliedschaft mitlaufen, oft gibt es mehrere Tempogruppen. Frag vorher nach, denn eingespielte Gruppen laufen meist lange am Stück.', 'Mitkommen und nach der halben Strecke umdrehen.', '[{"label": "Runner''s World, Lauftreffs in Deutschland", "url": "https://www.runnersworld.de/lauftraining/lauftreff/"}]'::jsonb, null, '2026-12-25'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'lauftreff');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Treffpunkt und Tempo prüfen', 'Beim ersten Mal anrufen: Wie weit, wie schnell, wartet jemand auf die Letzten?', null, 60, 'easy', 'none', '{}', 1),
  ('Mitlaufen', 'In der langsameren Gruppe starten. Wechseln kannst du immer noch.', null, 3000, 'easy', 'none', '{}', 2),
  ('Eine Person nach dem Namen fragen', 'Und beim nächsten Mal mit diesem Namen begrüßen.', null, 60, 'easy', 'none', '{}', 3)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'lauftreff';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('samstagslauf', 'routine', 'Fünf Kilometer am Samstag', 'Ein kostenloser Lauf im Park, bei dem auch Gehen erlaubt ist.', 'trophy', 'Sport', 'Verein und Team', 'weekly'::public.recurrence, '{6}'::smallint[], 'medium'::public.difficulty, 70, 79, 'Du magst feste Termine ohne Vertrag. Auch für Spaziergänger*innen.', 'Die parkruns finden jeden Samstag um 9 Uhr statt, in Deutschland an rund 70 Orten. Du meldest dich einmal kostenlos an und kommst, wann du willst.', 'Eine Runde gehen und danach beim Tee stehen bleiben.', '[{"label": "Stuttgarter Zeitung, parkrun in Esslingen", "url": "https://www.stuttgarter-zeitung.de/lokales/esslingen/laufen-in-gemeinschaft-man-muss-es-selbst-erleben-parkrun-in-esslingen-am-neckarufer-78978573.html"}]'::jsonb, null, '2026-12-25'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'samstagslauf');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Um Viertel vor neun da sein', 'Dann gibt es eine kurze Einweisung für Neue. Den Code aus der Anmeldung mitbringen.', null, 900, 'easy', 'none', '{}', 1),
  ('Laufen oder gehen', 'Fünf Kilometer in deinem Tempo.', null, 2400, 'easy', 'none', '{}', 2),
  ('Noch bleiben', 'Danach stehen viele zusammen. Frag, wer schon länger dabei ist.', null, 900, 'easy', 'none', '{}', 3)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'samstagslauf';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('freizeitteam', 'pack', 'In eine Freizeitmannschaft einsteigen', 'Fußball, Volleyball oder Basketball ohne Ligadruck. In drei Wochen zum ersten Spiel.', 'trophy', 'Sport', 'Verein und Team', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 80, 'Du hast früher gespielt oder willst es jetzt lernen, aber nicht jedes Wochenende auswärts verbringen.', 'Hobbyrunden suchen fast immer jemanden, weil ständig jemand fehlt. Wer als Ersatz anfängt, gehört oft nach wenigen Wochen dazu.', null, '[]'::jsonb, 'Übliche Praxis in Hobbyrunden und Betriebssportgruppen.', '2026-12-25'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'freizeitteam');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Umhören, wo gespielt wird', 'Kolleg*innen fragen, Aushang in der Halle, Betriebssport, Hochschulsport, Gruppen in der Nachbarschaft.', null, null, 'easy', 'none', '{}', 1),
  ('Ehrlich schreiben, was du kannst', '„Zehn Jahre nicht gespielt, laufe viel, treffe wenig.“ Das erspart beiden Seiten Überraschungen.', null, null, 'easy', 'none', '{}', 2),
  ('Als Ersatz anbieten', 'Sag, an welchen Abenden du kurzfristig kannst. So kommst du am schnellsten rein.', null, null, 'easy', 'none', '{}', 3),
  ('Zum ersten Spiel gehen', 'Helles und dunkles Trikot einpacken, dann passt es immer.', null, null, 'medium', 'none', '{}', 4),
  ('Dreimal hintereinander kommen', 'Danach kennst du die Namen und weißt, ob die Stimmung passt.', null, null, 'medium', 'none', '{}', 5),
  ('Fest zusagen', 'Wochentag eintragen und fragen, wie ihr Hallenmiete und Getränke teilt.', null, null, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'freizeitteam';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('team-saison', 'pack', 'Dienste für die Mannschaft', 'Was rund um Training und Spieltag anfällt, sichtbar für alle. Zum Verteilen in eurer Gruppe.', 'users', 'Sport', 'Verein und Team', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 81, 'Bei euch hängt alles an ein oder zwei Leuten.', 'Jede Aufgabe hat einen festen Tag und beschreibt, wann sie erledigt ist. Das erspart Nachfragen im Chat. Tage an euren Trainingsplan anpassen.', null, '[]'::jsonb, 'Typische Aufgaben im Amateursport.', '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'team-saison');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Zu- und Absagen fürs Wochenende einsammeln', 'Fertig, wenn von allen eine Antwort da ist und die Trainerin oder der Trainer die Liste hat.', null, null, 'easy', 'weekly', '{3}', 1),
  ('Fahrten zum Auswärtsspiel klären', 'Fertig, wenn jede Person einen Platz hat und Treffpunkt und Uhrzeit im Chat stehen.', null, null, 'easy', 'weekly', '{4}', 2),
  ('Bälle, Leibchen und Erste-Hilfe-Tasche prüfen', 'Kühlpacks und Tape nachfüllen, Bälle aufpumpen.', null, null, 'easy', 'weekly', '{5}', 3),
  ('Trikots waschen', 'Fertig, wenn der Satz vollständig und trocken in der Tasche liegt.', null, null, 'medium', 'weekly', '{1}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'team-saison';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('zusammen-trainieren', 'routine', 'Fester Termin zu zweit', 'Verabredetes Training. Absagen musst du nicht dir, sondern jemand anderem.', 'users', 'Sport', 'Verein und Team', 'weekly'::public.recurrence, '{4}'::smallint[], 'easy'::public.difficulty, 41, 82, 'Allein lässt du es zu oft ausfallen.', 'Wer verabredet ist, geht eher. Wichtig ist, dass beide sich beim Tempo unterhalten können, sonst wird einer zum Zugpferd.', 'Zwanzig Minuten zusammen spazieren.', '[]'::jsonb, 'Bewährte Gewohnheit aus Lauftreffs und Vereinen.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'zusammen-trainieren');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Kurz bestätigen', 'Morgens eine Nachricht: „18 Uhr, wie immer?“', null, 30, 'easy', 'none', '{}', 1),
  ('Gemeinsam aufwärmen', 'Fünf Minuten, dabei klären, wer heute wie fit ist.', 300, null, 'easy', 'none', '{}', 2),
  ('Training', 'Das schwächere Tempo gilt. Abwechselnd entscheiden, was dran ist.', null, 2100, 'easy', 'none', '{}', 3),
  ('Nächsten Termin festmachen', 'Noch bevor ihr auseinandergeht.', null, 30, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'zusammen-trainieren';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('hobbyturnier', 'pack', 'Ein kleines Turnier organisieren', 'Tischtennis, Boule oder Kickern mit acht bis sechzehn Leuten.', 'trophy', 'Sport', 'Verein und Team', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 83, 'Du hast eine Gruppe, der ein Anlass fehlt: Verein, Büro oder Nachbarschaft.', 'Gruppenphase vor K.-o.-Runde, damit niemand nach zehn Minuten fertig ist. Die Zeit pro Spiel legst du vorher fest, daran scheitern die meisten Turniere.', null, '[]'::jsonb, 'Üblicher Ablauf von Freizeitturnieren.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'hobbyturnier');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Datum, Ort und Größe festlegen', 'Acht Teams brauchen bei zwei Feldern und 15 Minuten pro Spiel etwa drei Stunden.', null, null, 'easy', 'none', '{}', 1),
  ('Platz sichern', 'Bei öffentlichen Anlagen fragen, ob du reservieren musst. Schlechtwetter-Ort gleich mitdenken.', null, null, 'easy', 'none', '{}', 2),
  ('Einladen mit Anmeldeschluss', 'Eine Woche vorher Schluss. Einzelpersonen willkommen heißen und zulosen.', null, null, 'easy', 'none', '{}', 3),
  ('Spielplan schreiben', 'Zwei Vierergruppen, die besten zwei kommen weiter. Regeln auf eine halbe Seite.', null, null, 'easy', 'none', '{}', 4),
  ('Material prüfen', 'Bälle, Schläger, Stoppuhr, Tafel oder Plakat, Erste-Hilfe-Set, Wasser.', null, null, 'easy', 'none', '{}', 5),
  ('Zwei Helfer*innen einteilen', 'Eine Person für die Zeit, eine für die Ergebnisse. Du selbst solltest frei bleiben.', null, null, 'easy', 'none', '{}', 6),
  ('Turniertag', 'Zehn Minuten Puffer nach der Gruppenphase. Ein alberner Wanderpokal sorgt für die zweite Ausgabe.', null, null, 'medium', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'hobbyturnier';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('deep-work', 'routine', 'Ein Fokusblock', '45 Minuten an einer Sache, danach eine richtige Pause.', 'target', 'Arbeit', 'Fokus', 'weekly'::public.recurrence, '{1,2,3,4,5}'::smallint[], 'hard'::public.difficulty, 59, 84, 'Es gibt eine Aufgabe, die Nachdenken braucht und immer wieder verrutscht.', 'Bei anspruchsvollen Aufgaben bringen Mini-Pausen für die Leistung wenig, längere eher mehr. Darum ein längerer Block und danach zehn Minuten weg vom Bildschirm.', '25 Minuten Fokus, 5 Minuten Pause.', '[{"label": "Albulescu u. a. 2022, Auswertung zu kurzen Pausen", "url": "https://pmc.ncbi.nlm.nih.gov/articles/PMC9432722/"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'deep-work');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Ergebnis festlegen', 'Was liegt in 45 Minuten vor? „Einleitung steht“ statt „am Bericht arbeiten“.', null, 60, 'easy', 'none', '{}', 1),
  ('Störungen abstellen', 'Mail und Chat schließen, Handy außer Sicht, Status auf beschäftigt.', null, 60, 'easy', 'none', '{}', 2),
  ('Zettel danebenlegen', 'Fällt dir etwas anderes ein, kommt es auf den Zettel. Nicht nachsehen.', null, null, 'easy', 'none', '{}', 3),
  ('Arbeiten', 'Hängst du fest, schreib auf, was genau unklar ist.', 2700, null, 'easy', 'none', '{}', 4),
  ('Pause ohne Bildschirm', 'Aufstehen, rausgehen, etwas trinken.', 600, null, 'easy', 'none', '{}', 5),
  ('Einstieg fürs nächste Mal', 'Ein Satz: Hier geht es weiter mit …', null, 60, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'deep-work';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('pomodoro', 'routine', 'Vier mal 25 Minuten', 'Ein Vormittagsblock mit eingebauten Pausen, bekannt als Pomodoro-Technik.', 'target', 'Arbeit', 'Fokus', 'weekly'::public.recurrence, '{1,2,3,4,5}'::smallint[], 'medium'::public.difficulty, 117, 85, 'Die Aufgabe ist groß oder zäh, und nach zehn Minuten landest du bei den Mails.', '25 Minuten sind kurz genug, um anzufangen, und die Pause ist fest versprochen. Nach vier Blöcken folgt eine lange Pause von 15 bis 30 Minuten.', 'Ein Block, eine Pause.', '[{"label": "Uni Frankfurt, Pomodoro-Technik", "url": "https://www.uni-frankfurt.de/87398575/Die_Pomodoro_Technik.pdf"}, {"label": "DAK, Prokrastination", "url": "https://www.dak.de/dak/gesundheit/koerper-seele/work-life-balance/tipps-gegen-prokrastination_91558"}]'::jsonb, null, '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'pomodoro');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Eine Aufgabe wählen', 'Schreib auf, was nach vier Blöcken fertig sein soll.', 120, null, 'easy', 'none', '{}', 1),
  ('Block 1', 'Handy in den Flugmodus, Tabs zu. Störgedanken auf einen Zettel.', 1500, null, 'easy', 'none', '{}', 2),
  ('Pause', 'Aufstehen, nicht scrollen.', 300, null, 'easy', 'none', '{}', 3),
  ('Block 2', 'Dort weiter, wo der letzte Satz aufhört.', 1500, null, 'easy', 'none', '{}', 4),
  ('Pause', 'Wasser holen.', 300, null, 'easy', 'none', '{}', 5),
  ('Block 3', 'Dranbleiben, auch wenn etwas anderes gerade spannender wirkt.', 1500, null, 'easy', 'none', '{}', 6),
  ('Pause', 'Fenster auf.', 300, null, 'easy', 'none', '{}', 7),
  ('Block 4', 'Die letzten fünf Minuten für eine Notiz, wie es weitergeht.', 1500, null, 'easy', 'none', '{}', 8)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'pomodoro';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('fuenf-minuten-start', 'routine', 'Nur fünf Minuten anfangen', 'Für die eine Sache, die seit Tagen liegt.', 'flame', 'Arbeit', 'Fokus', 'none'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 8, 86, 'Du schiebst etwas vor dir her. Wenn Aufschieben dir dauerhaft Studium, Job oder Schlaf kostet, hilft eine Beratungsstelle.', 'Der Widerstand ist vor dem Start am größten. Nach fünf Minuten entscheidest du neu, und meistens läuft es dann schon.', 'Datei öffnen, Überschrift schreiben.', '[{"label": "DAK, Prokrastination", "url": "https://www.dak.de/dak/gesundheit/koerper-seele/work-life-balance/tipps-gegen-prokrastination_91558"}]'::jsonb, null, '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'fuenf-minuten-start');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Aufgabe in einem Satz', 'Mit Verb: „Steuerbescheid heraussuchen“ statt „Steuer“.', 40, null, 'easy', 'none', '{}', 1),
  ('Kleinsten ersten Schritt finden', 'Er darf lächerlich klein sein. Datei öffnen zählt.', 40, null, 'easy', 'none', '{}', 2),
  ('Hindernis wegräumen', 'Handy weg, Unterlagen her.', 60, null, 'easy', 'none', '{}', 3),
  ('Fünf Minuten arbeiten', 'Danach darfst du ohne schlechtes Gewissen aufhören.', 300, null, 'easy', 'none', '{}', 4),
  ('Entscheiden', 'Weitermachen oder einen festen Termin für die nächsten fünf Minuten eintragen.', 30, null, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'fuenf-minuten-start';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('homeoffice', 'pack', 'Homeoffice richtig einrichten', 'Tisch, Stuhl, Licht, Ton. In der Reihenfolge, in der es am meisten bringt.', 'laptop', 'Arbeit', 'Fokus', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 87, 'Du arbeitest seit Jahren am Küchentisch.', 'Der Stuhl und die Bildschirmhöhe entscheiden, wie du dich abends fühlst. Deko kommt zuletzt.', null, '[]'::jsonb, 'Übliche Empfehlungen zur Bildschirmarbeit.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'homeoffice');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Platz wählen', 'Fenster seitlich, nicht im Rücken und nicht vor dir. Tür oder Regal trennt vom Rest.', null, null, 'easy', 'none', '{}', 1),
  ('Sitzhöhe einstellen', 'Füße flach am Boden, Knie und Ellenbogen etwa im rechten Winkel.', null, null, 'easy', 'none', '{}', 2),
  ('Bildschirm hochstellen', 'Oberkante knapp unter Augenhöhe, eine Armlänge Abstand. Laptop auf Bücher, Tastatur und Maus extra.', null, null, 'easy', 'none', '{}', 3),
  ('Licht und Ton verbessern', 'Lampe schräg von vorn, Headset statt Raummikrofon.', null, null, 'easy', 'none', '{}', 4),
  ('Beim Arbeitgeber nach Ausstattung fragen', 'Viele stellen Bildschirm oder Stuhl. Konkret fragen, mit Modell und Preis.', null, null, 'easy', 'none', '{}', 5),
  ('Homeoffice-Tage notieren', 'Für die Steuer: 6 Euro pro Tag, höchstens 1.260 Euro im Jahr.', null, null, 'easy', 'none', '{}', 6),
  ('Feierabend sichtbar machen', 'Laptop in die Schublade oder Tuch darüber.', null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'homeoffice';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('wochenplanung', 'routine', 'Wochenabschluss am Freitag', '25 Minuten, damit am Montag klar ist, womit du anfängst.', 'calendar', 'Arbeit', 'Überblick', 'weekly'::public.recurrence, '{5}'::smallint[], 'medium'::public.difficulty, 25, 88, 'Deine Woche wird sonst von dem bestimmt, was gerade hereinkommt.', 'Wer festlegt, wann und wo etwas passiert, setzt es häufiger um. Das zeigen viele Studien zu Wenn-dann-Plänen. Darum endet die Runde mit Terminen, nicht mit einer Liste.', 'Kalender ansehen und einen Termin blocken.', '[{"label": "Auswertung zu Wenn-dann-Plänen, 2021", "url": "https://pmc.ncbi.nlm.nih.gov/articles/PMC8149892"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'wochenplanung');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Eingänge leeren', 'Notizen, Mail, Chat: Was davon ist wirklich eine Aufgabe?', null, 420, 'easy', 'none', '{}', 1),
  ('Versprechen prüfen', 'Worauf wartet jemand von dir? Worauf wartest du?', null, 240, 'easy', 'none', '{}', 2),
  ('Zwei Wochen vorausschauen', 'Welche Termine brauchen Vorbereitung?', null, 300, 'easy', 'none', '{}', 3),
  ('Drei Ergebnisse wählen', 'Was soll nächsten Freitag fertig sein?', null, 240, 'easy', 'none', '{}', 4),
  ('Termine blocken', 'Für jedes der drei einen festen Tag und eine Uhrzeit.', null, 300, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'wochenplanung';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('drei-wichtige', 'routine', 'Die drei wichtigsten Aufgaben', 'Fünf Minuten am Morgen, bevor das Postfach die Reihenfolge bestimmt.', 'list-checks', 'Arbeit', 'Überblick', 'weekly'::public.recurrence, '{1,2,3,4,5}'::smallint[], 'easy'::public.difficulty, 5, 89, 'Du bist den ganzen Tag beschäftigt und weißt abends nicht, womit.', 'Drei sind so wenige, dass du auswählen musst. Der Termin im Kalender macht aus der Liste einen Plan.', 'Nur die eine wichtigste.', '[]'::jsonb, 'Verbreitete Planungsmethode. Drei ist eine Faustregel.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'drei-wichtige');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Alles sammeln, was heute zieht', 'Stichworte reichen.', 90, null, 'easy', 'none', '{}', 1),
  ('Drei auswählen', 'Frage: Was würde ich heute Abend am liebsten erledigt haben?', 60, null, 'easy', 'none', '{}', 2),
  ('Nummer eins eintragen', 'Als Termin mit Uhrzeit, möglichst vor dem Mittag.', 60, null, 'easy', 'none', '{}', 3),
  ('Eine Sache streichen oder verschieben', 'Sonst war es keine Auswahl.', 40, null, 'easy', 'none', '{}', 4),
  ('Mit Nummer eins anfangen', 'Erst danach das Postfach öffnen.', null, 30, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'drei-wichtige';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('posteingang', 'routine', 'Mails in festen Fenstern', 'Zwanzig Minuten Postfach, dann ist es wieder zu. Zwei bis drei solcher Fenster am Tag.', 'inbox', 'Arbeit', 'Überblick', 'weekly'::public.recurrence, '{1,2,3,4,5}'::smallint[], 'medium'::public.difficulty, 20, 90, 'Du springst bei jeder Benachrichtigung ins Postfach. Nicht für Jobs, in denen schnelle Antworten Teil der Aufgabe sind.', 'In einer Studie mit 124 Erwachsenen waren die Teilnehmenden in der Woche weniger gestresst, in der sie höchstens dreimal am Tag Mails abriefen.', 'Nur überfliegen und auf Dringendes antworten.', '[{"label": "University of British Columbia, E-Mail-Studie", "url": "https://psych.ubc.ca/news/checking-your-email-less-can-help-reduce-stress-new-study-by-phd-candidate-kostadin-kushlev/"}]'::jsonb, null, '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'posteingang');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Benachrichtigungen aus', 'Ton, Zahl am Symbol und Vorschau.', null, 30, 'easy', 'none', '{}', 1),
  ('Löschen und archivieren', 'Alles, was keine Antwort braucht, zuerst weg.', 180, null, 'easy', 'none', '{}', 2),
  ('Was unter zwei Minuten dauert, sofort', 'Kurze Antworten ohne Anrede-Roman.', 480, null, 'easy', 'none', '{}', 3),
  ('Rest wird Aufgabe', 'Mit Datum auf die Liste, die Mail ins Archiv.', 240, null, 'easy', 'none', '{}', 4),
  ('Eine lange Antwort', 'Nur eine pro Fenster.', 240, null, 'easy', 'none', '{}', 5),
  ('Postfach schließen', 'Programm zu, nicht nur minimieren.', null, 10, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'posteingang';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('meeting-vorbereiten', 'routine', 'Meeting in zehn Minuten vorbereiten', 'Damit das Treffen ein Ergebnis hat und nicht nur stattfindet.', 'message-square', 'Arbeit', 'Überblick', 'none'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 8, 91, 'Du lädst ein oder hast einen Punkt, der durch soll.', 'Ein Meeting ohne Entscheidungsfrage wird eine Erzählrunde. Wer das gewünschte Ergebnis vorher aufschreibt, merkt manchmal, dass eine Mail reicht.', 'Nur den Ergebnis-Satz.', '[]'::jsonb, 'Übliche Moderationspraxis.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'meeting-vorbereiten');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Ergebnis-Satz schreiben', '„Am Ende haben wir entschieden, ob …“ Fällt dir keiner ein, sag das Treffen ab.', 90, null, 'easy', 'none', '{}', 1),
  ('Wer muss dabei sein', 'Nur wer entscheidet, etwas beiträgt oder betroffen ist.', 60, null, 'easy', 'none', '{}', 2),
  ('Drei Punkte mit Minuten', 'Wichtigstes zuerst, nicht als „Sonstiges“.', 120, null, 'easy', 'none', '{}', 3),
  ('Unterlagen vorab schicken', 'Eine Seite, spätestens am Vortag.', null, 180, 'easy', 'none', '{}', 4),
  ('Protokoll festlegen', 'Wer schreibt mit? Aufgabe, Person, Datum genügt.', null, 30, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'meeting-vorbereiten';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('meetings-weniger', 'pack', 'Kalender von Meetings befreien', 'In zwei Wochen eine Handvoll Stunden zurückholen.', 'calendar', 'Arbeit', 'Überblick', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 92, 'Du kommst erst nach 17 Uhr zum Arbeiten.', 'Wiederkehrende Termine kosten am meisten, weil sie niemand neu begründet. Deshalb beginnt der Plan dort.', null, '[]'::jsonb, 'Bewährtes Vorgehen in Teams.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'meetings-weniger');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Zwei Wochen Kalender auswerten', 'Stunden zählen und je Termin notieren: gebraucht, ging so, unnötig.', null, null, 'easy', 'none', '{}', 1),
  ('Drei Serientermine auswählen', 'Die mit den meisten Leuten und dem kleinsten Ergebnis.', null, null, 'easy', 'none', '{}', 2),
  ('Vorschlag machen', '„Lass uns den Termin vier Wochen aussetzen und dann schauen, ob er fehlt.“', null, null, 'medium', 'none', '{}', 3),
  ('Dauer kürzen', '25 statt 30 und 50 statt 60 Minuten. In vielen Kalendern ist das eine Einstellung.', null, null, 'easy', 'none', '{}', 4),
  ('Zwei Fokusblöcke pro Woche sperren', 'Je 90 Minuten, sichtbar als „beschäftigt“.', null, null, 'easy', 'none', '{}', 5),
  ('Nach vier Wochen vergleichen', 'Stunden neu zählen und die Zahl im Team teilen.', null, null, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'meetings-weniger';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('postfach-leeren', 'pack', 'Das übervolle Postfach leeren', 'Von 4.000 ungelesenen auf null, an einem Nachmittag.', 'inbox', 'Arbeit', 'Überblick', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 93, 'Die rote Zahl macht dir jedes Mal ein schlechtes Gewissen.', 'Alte Mails einzeln durchzugehen lohnt nicht. Archivieren löscht nichts, die Suche findet alles wieder.', null, '[]'::jsonb, 'Bewährtes Vorgehen. Im Job vorher klären, ob es Regeln zur Aufbewahrung gibt.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'postfach-leeren');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Ordner „Archiv bis heute“ anlegen', 'Alles, was älter als vier Wochen ist, dorthin verschieben. Ungelesen darf es bleiben.', null, null, 'easy', 'none', '{}', 1),
  ('Newsletter abbestellen', 'Nach „abmelden“ suchen, die letzten zwanzig durchgehen.', null, null, 'easy', 'none', '{}', 2),
  ('Letzte vier Wochen sortieren', 'Nach Absender sortieren, dann geht es blockweise: antworten, Aufgabe, weg.', null, null, 'medium', 'none', '{}', 3),
  ('Drei Regeln einrichten', 'Rechnungen, Verteiler und automatische Meldungen am Eingang vorbei in eigene Ordner.', null, null, 'easy', 'none', '{}', 4),
  ('Eine Woche bei null aufhören', 'Am Ende jedes Mail-Fensters. Danach ist es Gewohnheit.', null, null, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'postfach-leeren';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('feierabend', 'routine', 'Feierabend mit Plan', 'Fünf Minuten, damit Unerledigtes nicht mit nach Hause kommt.', 'log-out', 'Arbeit', 'Abschalten', 'weekly'::public.recurrence, '{1,2,3,4,5}'::smallint[], 'easy'::public.difficulty, 5, 94, 'Du denkst abends noch an Aufgaben, die liegen geblieben sind.', 'In einer Studie mit 103 Berufstätigen beschäftigten offene Aufgaben vor allem die, denen die Arbeit sehr wichtig ist. Wer aufschrieb, wann, wo und wie es weitergeht, dachte abends seltener daran.', 'Nur die wichtigste offene Aufgabe planen.', '[{"label": "British Psychological Society über Smit 2015", "url": "https://bps.org.uk/research-digest/heres-simple-way-improve-your-worklife-boundaries"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'feierabend');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Offenes aufschreiben', 'Was ist heute nicht fertig geworden? Höchstens fünf Punkte.', null, 90, 'easy', 'none', '{}', 1),
  ('Wann, wo, wie', 'Pro Punkt ein Satz: „Morgen um 10 am Schreibtisch rufe ich Frau Kaya zurück.“', null, 150, 'easy', 'none', '{}', 2),
  ('Morgen ansehen', 'Erster Termin, erste Aufgabe.', null, 30, 'easy', 'none', '{}', 3),
  ('Arbeits-Apps stumm', 'Mail und Chat auf dem Handy bis morgen aus.', null, 30, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'feierabend';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('urlaub-uebergabe', 'pack', 'Sauber in den Urlaub', 'Eine Woche vorher anfangen, damit am letzten Tag nichts mehr brennt.', 'plane', 'Arbeit', 'Abschalten', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 95, 'Du beantwortest im Urlaub sonst doch Mails.', 'Vertretungen fragen nach, wenn Stand, Frist oder Ansprechperson fehlen. Genau diese drei stehen in der Übergabe.', null, '[]'::jsonb, 'Übliche Praxis bei Übergaben.', '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'urlaub-uebergabe');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Eine Woche vorher: Offenes auflisten', 'Drei Spalten: vorher fertig, jemand übernimmt, wartet bis danach.', null, null, 'medium', 'none', '{}', 1),
  ('Vertretung fragen und Übergabe schreiben', 'Pro Thema drei Angaben: Stand, nächste Frist, Ansprechperson. Höchstens eine Seite.', null, null, 'medium', 'none', '{}', 2),
  ('Betroffene informieren', 'Wer in deiner Abwesenheit etwas von dir erwartet, erfährt es jetzt.', null, null, 'easy', 'none', '{}', 3),
  ('Letzter Tag: Abwesenheitsnotiz einschalten', 'Rückkehrdatum, Vertretung mit Kontakt. Keine Zusage, dass du gelegentlich nachsiehst.', null, null, 'easy', 'none', '{}', 4),
  ('Ersten Tag nach der Rückkehr freihalten', 'Zwei Stunden blocken, bevor das erste Meeting beginnt.', null, null, 'easy', 'none', '{}', 5),
  ('Mail und Chat vom Handy nehmen', 'Abmelden reicht. Danach ist wirklich frei.', null, null, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'urlaub-uebergabe';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('mittagspause', 'routine', 'Mittagspause ohne Bildschirm', 'Dreißig Minuten, die wirklich Pause sind.', 'utensils', 'Arbeit', 'Abschalten', 'weekly'::public.recurrence, '{1,2,3,4,5}'::smallint[], 'easy'::public.difficulty, 28, 96, 'Du isst vor dem Rechner und merkst um drei, dass nichts mehr geht.', 'Ab mehr als sechs Stunden Arbeit stehen dir gesetzlich 30 Minuten Pause zu. Weg vom Arbeitsplatz ist der wichtigste Teil, der Rest ist Geschmack.', 'Zehn Minuten draußen essen.', '[]'::jsonb, 'Arbeitszeitgesetz für die Dauer, Alltagspraxis für den Ablauf.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'mittagspause');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Rechner sperren', 'Status auf abwesend.', null, 20, 'easy', 'none', '{}', 1),
  ('Woanders essen', 'Küche, Park, Kantine. Das Handy bleibt in der Tasche.', 1080, null, 'easy', 'none', '{}', 2),
  ('Fünf bis zehn Minuten gehen', 'Mit jemandem reden, aber nicht über das Projekt.', 540, null, 'easy', 'none', '{}', 3),
  ('Einen Satz notieren', 'Womit geht es gleich weiter?', null, 30, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'mittagspause';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('lernblock', 'routine', 'Lernen durch Abfragen', 'Eine Dreiviertelstunde, in der du dich mehr abfragst als liest.', 'graduation-cap', 'Arbeit', 'Lernen', 'weekly'::public.recurrence, '{2,4}'::smallint[], 'medium'::public.difficulty, 42, 97, 'Du lernst für eine Prüfung oder willst dir etwas dauerhaft merken.', 'Sich selbst abfragen und Pausen von Tagen zwischen den Wiederholungen wirken am besten. Markieren und mehrfaches Lesen bringen wenig, obwohl es fast alle machen.', 'Nur abfragen, nichts Neues.', '[{"label": "Dunlosky u. a., Was beim Lernen wirkt", "url": "https://pepper-tmp.oise.utoronto.ca/data/note/221966/Dunlosky_SciAmMind.pdf"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'lernblock');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Altes abfragen', 'Karten oder Fragen vom letzten und vorletzten Mal. Erst antworten, dann nachsehen.', 600, null, 'easy', 'none', '{}', 1),
  ('Neues lesen', 'Ein Abschnitt. Statt zu markieren, schreib Fragen an den Rand.', 1200, null, 'easy', 'none', '{}', 2),
  ('Buch zu', 'Schreib auf, was du noch weißt.', 420, null, 'easy', 'none', '{}', 3),
  ('Vergleichen', 'Was fehlte, wird eine neue Karte.', null, 300, 'easy', 'none', '{}', 4),
  ('Nächsten Termin setzen', 'In zwei bis vier Tagen, nicht morgen.', null, 30, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'lernblock';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('pruefung', 'pack', 'Auf eine Prüfung lernen', 'Rückwärts vom Prüfungstag geplant, mit Wiederholungen statt einer langen Nacht.', 'graduation-cap', 'Arbeit', 'Lernen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 98, 'Bis zur Prüfung sind es noch mindestens vier Wochen.', 'Über 254 Studien hinweg blieb bei verteiltem Lernen mehr hängen (47 Prozent) als am Stück (37 Prozent). Noch mehr hilft, sich abzufragen statt nachzulesen.', null, '[{"label": "Dunlosky u. a., Was beim Lernen wirkt", "url": "https://pepper-tmp.oise.utoronto.ca/data/note/221966/Dunlosky_SciAmMind.pdf"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'pruefung');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Themenliste und alte Prüfungen besorgen', 'Fachschaft, Kurs, Kammer oder frühere Teilnehmende. Notier auch erlaubte Hilfsmittel.', null, null, 'easy', 'none', '{}', 1),
  ('Eine alte Prüfung ungeübt versuchen', 'Das zeigt, wo du stehst. Das Ergebnis zählt nicht.', null, null, 'medium', 'none', '{}', 2),
  ('Themen auf die Wochen verteilen', 'Schwache Themen zuerst. Die letzten zehn Tage bleiben frei für Wiederholungen.', null, null, 'medium', 'none', '{}', 3),
  ('Erstes Drittel durcharbeiten und Karten anlegen', 'Jede Karte eine Frage. Ab jetzt beginnt jede Lerneinheit mit Abfragen.', null, null, 'hard', 'none', '{}', 4),
  ('Zweites Drittel durcharbeiten', 'Das erste Drittel läuft in der Abfrage mit.', null, null, 'hard', 'none', '{}', 5),
  ('Letztes Drittel durcharbeiten', 'Themen mischen statt nacheinander wiederholen.', null, null, 'hard', 'none', '{}', 6),
  ('Alte Prüfung unter echten Bedingungen schreiben', 'Gleiche Zeit, gleiche Hilfsmittel, kein Handy.', null, null, 'hard', 'none', '{}', 7),
  ('Fehler gezielt wiederholen', 'Nur, was falsch war. Dann ein Tag Abstand und noch einmal.', null, null, 'medium', 'none', '{}', 8),
  ('Am Vortag Tasche packen und aufhören', 'Ausweis, Stifte, Weg und Uhrzeit prüfen. Eine normale Nacht Schlaf ist jetzt mehr wert als noch ein Kapitel.', null, null, 'easy', 'none', '{}', 9)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'pruefung';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('abschlussarbeit', 'pack', 'Die Abschlussarbeit schreiben', 'Von der Themensuche bis zur Abgabe, mit Puffer am Ende statt in der Mitte.', 'graduation-cap', 'Arbeit', 'Lernen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 99, 'Du schreibst Bachelor- oder Masterarbeit. Verbindlich sind immer die Fristen deines Prüfungsamts.', 'Die Vorbereitung beginnt Monate vor der Anmeldung, denn ab da läuft die Uhr. An der Uni Münster sind es im Fach Philosophie zum Beispiel acht Wochen Bearbeitungszeit.', null, '[{"label": "Uni Münster, Zeitplanung Bachelorarbeit", "url": "https://www.uni-muenster.de/imperia/md/content/philosophischesseminar/mitglieder/Schreibwerkstatt/zeitplanung_f__r_die_bachelorarbeit_stand_2021-03-10.pdf"}]'::jsonb, null, '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'abschlussarbeit');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Prüfungsordnung lesen', 'Bearbeitungszeit, Umfang, Anmeldung und Regeln zur Verlängerung. 30 Minuten, die später Nerven sparen.', null, null, 'easy', 'none', '{}', 1),
  ('Thema eingrenzen', 'Als Frage mit Fragezeichen. Beantwortbar in der Zeit, die du hast.', null, null, 'easy', 'none', '{}', 2),
  ('Betreuung ansprechen', 'Mit einer Seite: Frage, Methode, fünf Quellen, grober Zeitplan.', null, null, 'easy', 'none', '{}', 3),
  ('Gliederung abstimmen', 'Erst danach anmelden. Der Titel lässt sich oft nicht mehr ändern.', null, null, 'medium', 'none', '{}', 4),
  ('Quellen sammeln und verwalten', 'Von Anfang an mit einem Literaturprogramm. Zitate sofort mit Seitenzahl.', null, null, 'medium', 'none', '{}', 5),
  ('Rohfassung schreiben', 'Jeden Tag eine feste kleine Menge, etwa eine Seite. Schlecht formuliert ist erlaubt.', null, null, 'hard', 'none', '{}', 6),
  ('Einleitung und Schluss zuletzt', 'Dann weißt du, was wirklich drinsteht.', null, null, 'medium', 'none', '{}', 7),
  ('Eine Woche Pause vom Text, andere lesen lassen', 'Eine Person fürs Fach, eine für die Sprache.', null, null, 'easy', 'none', '{}', 8),
  ('Formales und Druck', 'Verzeichnisse, Erklärung, Dateiformat. Drei Tage Puffer vor der Abgabe.', null, null, 'easy', 'none', '{}', 9),
  ('Abgeben', 'Krank geworden? Attest sofort einreichen, nicht erst nach der Frist.', null, null, 'easy', 'none', '{}', 10)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'abschlussarbeit';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('karteikarten', 'routine', 'Karteikarten wiederholen', 'Fünfzehn Minuten abfragen statt noch einmal lesen.', 'book-open', 'Arbeit', 'Lernen', 'daily'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 15, 100, 'Du lernst Vokabeln, Definitionen oder Formeln.', 'Sich selbst abzufragen und Wiederholungen zu verteilen gehört zu den am besten untersuchten Lernmethoden. Noch einmal lesen fühlt sich sicherer an, bringt aber weniger.', 'Zehn Karten.', '[]'::jsonb, 'Gut untersuchte Prinzipien aus der Lernforschung. Die Fächer und Abstände sind eine einfache Umsetzung.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'karteikarten');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Fällige Karten zuerst', 'Fach 1 täglich, Fach 2 alle drei Tage, Fach 3 wöchentlich. Apps machen das von allein.', null, 20, 'easy', 'none', '{}', 1),
  ('Antwort laut sagen, dann umdrehen', 'Gewusst: ein Fach weiter. Nicht gewusst: zurück in Fach 1.', 600, null, 'easy', 'none', '{}', 2),
  ('Fünf neue Karten schreiben', 'Eine Frage pro Karte, in eigenen Worten.', 240, null, 'easy', 'none', '{}', 3),
  ('Schwierigste Karte noch einmal', 'Such dir eine Eselsbrücke oder ein Bild dazu.', 40, null, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'karteikarten';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('zehnfinger', 'pack', 'Mit zehn Fingern tippen', 'Fünfzehn Minuten am Tag, nach etwa sechs Wochen ohne hinzusehen.', 'laptop', 'Arbeit', 'Lernen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 101, 'Du schreibst täglich und suchst noch nach dem Z.', 'Genauigkeit kommt vor Tempo. Wer zu früh schnell wird, trainiert sich Fehler an und muss sie wieder loswerden.', null, '[]'::jsonb, 'Üblicher Aufbau von Tippkursen.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'zehnfinger');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Tempo messen', 'Kostenloser Online-Test, eine Minute, Anschläge und Fehler notieren.', null, null, 'easy', 'none', '{}', 1),
  ('Kurs auswählen', 'Einen einzigen, kostenlos genügt. Er sollte Fehler anzeigen und Buchstaben nach und nach einführen.', null, null, 'easy', 'none', '{}', 2),
  ('Grundreihe lernen', 'ASDF und JKLÖ. Die kleinen Erhebungen auf F und J zeigen den Zeigefingern ihren Platz.', null, null, 'easy', 'none', '{}', 3),
  ('Alle Buchstaben blind', 'Tastatur mit einem Tuch abdecken. Rechne mit zwei bis drei Wochen.', null, null, 'medium', 'none', '{}', 4),
  ('Eine Woche nur noch so arbeiten', 'Du bist erst langsamer als vorher. Leg das nicht in eine Woche mit Abgabe.', null, null, 'medium', 'none', '{}', 5),
  ('Umlaute, Zahlen, Satzzeichen', 'Die nerven am längsten.', null, null, 'medium', 'none', '{}', 6),
  ('Neu messen', 'Rund 200 Anschläge pro Minute sind ein solides Ziel.', null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'zehnfinger';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('programmieren', 'pack', 'Programmieren anfangen', 'In drei Monaten vom ersten Befehl zum eigenen kleinen Programm.', 'laptop', 'Arbeit', 'Lernen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 102, 'Du bist neugierig oder willst Dinge automatisieren. Vorkenntnisse brauchst du nicht.', 'Die meisten bleiben in Kursen hängen, weil sie nie etwas Eigenes bauen. Darum kommt das eigene Projekt schon in Woche fünf.', null, '[]'::jsonb, 'Verbreiteter Lernweg für Einsteiger*innen.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'programmieren');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Ein kleines Ziel wählen', '„Meine Fotos umbenennen“ oder „eine Seite für unseren Verein“. Kein Spiel mit offener Welt.', null, null, 'easy', 'none', '{}', 1),
  ('Sprache festlegen', 'Python für Daten und Automatisches, HTML, CSS und JavaScript für Webseiten. Danach nicht mehr wechseln.', null, null, 'easy', 'none', '{}', 2),
  ('Einen Einsteigerkurs beginnen', 'Vier feste Termine pro Woche, je 30 Minuten. Alles selbst tippen, nichts kopieren.', null, null, 'medium', 'none', '{}', 3),
  ('Fünf kleine Übungen ohne Anleitung', 'Umrechner, Würfel, Einkaufsliste. Hier lernst du am meisten.', null, null, 'medium', 'none', '{}', 4),
  ('Eigenes Projekt starten', 'In Stücke teilen, die je einen Abend dauern.', null, null, 'hard', 'none', '{}', 5),
  ('Jemandem den Code zeigen', 'Forum, Meetup oder Bekannte. Frag nach einer Sache, die du besser machen kannst.', null, null, 'easy', 'none', '{}', 6),
  ('Projekt benutzen', 'Einmal wirklich im Alltag. Danach weißt du, was du als Nächstes lernen willst.', null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'programmieren';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('online-kurs', 'pack', 'Einen Online-Kurs beenden', 'Der angefangene Kurs, diesmal bis zum letzten Kapitel.', 'laptop', 'Arbeit', 'Lernen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 103, 'Du hast schon zwei bezahlt und nie fertig gemacht.', 'Selbstlernkurse werden sehr oft abgebrochen. Ein Enddatum und eine Person, die nachfragt, ersetzen den fehlenden Klassenraum.', null, '[]'::jsonb, 'Bewährte Lernorganisation.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'online-kurs');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Einen Kurs wählen, alle anderen pausieren', 'Frage: Wofür brauche ich das in den nächsten drei Monaten?', null, null, 'easy', 'none', '{}', 1),
  ('Stunden überschlagen', 'Videozeit mal zwei, denn Üben gehört dazu. Durch deine Wochenstunden teilen, fertig ist das Enddatum.', null, null, 'easy', 'none', '{}', 2),
  ('Feste Termine eintragen', 'Zwei pro Woche, am besten nicht nach 20 Uhr.', null, null, 'easy', 'none', '{}', 3),
  ('Erstes Drittel', 'Nach jeder Lektion drei Sätze in eigenen Worten.', null, null, 'medium', 'none', '{}', 4),
  ('Etwas daraus anwenden', 'Im echten Leben, nicht in der Übungsdatei.', null, null, 'medium', 'none', '{}', 5),
  ('Letztes Drittel', 'Kapitel, die du schon kannst, darfst du überspringen.', null, null, 'medium', 'none', '{}', 6),
  ('Jemandem in zehn Minuten erklären', 'Was du erklären kannst, hast du gelernt.', null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'online-kurs';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('erfolge-sammeln', 'routine', 'Ergebnisse festhalten', 'Fünf Minuten Material für das nächste Gehalts- oder Bewerbungsgespräch.', 'trophy', 'Arbeit', 'Weiterkommen', 'weekly'::public.recurrence, '{5}'::smallint[], 'easy'::public.difficulty, 5, 104, 'Im Jahresgespräch fällt dir sonst nur der letzte Monat ein.', 'Beim Gehalt zählen belegte Beiträge: zusätzliche Aufgaben, Verbesserungen, Weiterbildung. Die sind nach Monaten kaum noch zu rekonstruieren.', 'Ein Ergebnis, ein Satz.', '[{"label": "Arbeiterkammer Wien, Gehalt verhandeln", "url": "https://wien.arbeiterkammer.at/beratung/steuerundeinkommen/lohnundgehalt/Verhandeln_ums_Gehalt.html"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'erfolge-sammeln');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Woche überfliegen', 'Kalender und gesendete Mails.', null, 90, 'easy', 'none', '{}', 1),
  ('Ein Ergebnis notieren', 'Vorher, dein Beitrag, nachher. Mit Zahl, wenn es eine gibt.', null, 150, 'easy', 'none', '{}', 2),
  ('Lob sichern', 'Gute Rückmeldung wörtlich kopieren, mit Name und Datum.', null, 60, 'easy', 'none', '{}', 3)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'erfolge-sammeln';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('gehaltsgespraech', 'pack', 'Mehr Gehalt verhandeln', 'Von der Marktrecherche bis zur schriftlichen Bestätigung, in etwa vier Wochen.', 'message-square', 'Arbeit', 'Weiterkommen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 105, 'Dein Beitrag ist gewachsen oder das letzte Gespräch liegt mehr als ein Jahr zurück.', 'Der Plan folgt den Empfehlungen der Arbeiterkammer Wien. Der Nutzen für die Firma steht vorn, persönliche Gründe bleiben draußen, und ein Plan B steht vor dem Gespräch fest.', null, '[{"label": "Arbeiterkammer Wien, Gehalt verhandeln", "url": "https://wien.arbeiterkammer.at/beratung/steuerundeinkommen/lohnundgehalt/Verhandeln_ums_Gehalt.html"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'gehaltsgespraech');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Übliches Gehalt herausfinden', 'Entgeltatlas der Arbeitsagentur, Tarifvertrag, Betriebsrat, Menschen mit ähnlicher Stelle. Notier eine Spanne, keine einzelne Zahl.', null, null, 'medium', 'none', '{}', 1),
  ('Drei Belege aufschreiben', 'Zusätzliche Aufgabe, Verbesserung, Ergebnis. Jeweils mit Zahl oder Beispiel aus den letzten zwölf Monaten.', null, null, 'medium', 'none', '{}', 2),
  ('Wunsch, Ziel und Untergrenze festlegen', 'Dazu ein Plan B: kleinere Erhöhung, bezahlte Weiterbildung, mehr freie Tage oder ein festes Folgegespräch in sechs Monaten.', null, null, 'easy', 'none', '{}', 3),
  ('Eigenen Termin vereinbaren', '30 bis 45 Minuten, nicht zwischen Tür und Angel. Nenn das Thema, damit sich dein Gegenüber vorbereiten kann.', null, null, 'easy', 'none', '{}', 4),
  ('Einstieg laut üben', 'Mit einer Person, die kritisch nachfragt. Übe auch die Pause nach deiner Zahl.', null, null, 'medium', 'none', '{}', 5),
  ('Gespräch führen', 'Erst Belege, dann die Zahl. Kein Drohen mit Kündigung, und ein anderes Angebot nur erwähnen, wenn es existiert.', null, null, 'hard', 'none', '{}', 6),
  ('Ergebnis per Mail bestätigen', 'Noch am selben Tag: Betrag, ab wann, nächster Termin.', null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'gehaltsgespraech';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('praesentation', 'pack', 'Eine Präsentation, die sitzt', 'Vom ersten Gedanken bis zur Generalprobe in zehn Tagen.', 'message-square', 'Arbeit', 'Weiterkommen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 106, 'Du hältst bald einen Vortrag und würdest sonst direkt Folien bauen.', 'Folien kommen erst an vierter Stelle. Wer vorher weiß, was die Leute danach tun sollen, braucht halb so viele.', null, '[]'::jsonb, 'Übliche Praxis im Präsentationstraining.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'praesentation');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Einen Satz schreiben', '„Nach meinem Vortrag sollen sie …“ Alles, was dem nicht dient, fliegt raus.', null, null, 'easy', 'none', '{}', 1),
  ('Drei Kernpunkte wählen', 'Mit je einem Beispiel aus dem Alltag der Zuhörenden.', null, null, 'easy', 'none', '{}', 2),
  ('Einmal frei erzählen und aufnehmen', 'Ohne Folien, fünf Minuten. Du hörst sofort, wo es hakt.', null, null, 'easy', 'none', '{}', 3),
  ('Folien bauen', 'Eine Aussage pro Folie, als ganzer Satz im Titel. Rund zwei Minuten Redezeit pro Folie einplanen.', null, null, 'medium', 'none', '{}', 4),
  ('Vor einer Person üben', 'Frag sie danach, was hängen geblieben ist. Nicht, ob es gut war.', null, null, 'easy', 'none', '{}', 5),
  ('Anfang und Schluss auswendig', 'Je zwei Sätze. Das nimmt die größte Nervosität.', null, null, 'easy', 'none', '{}', 6),
  ('Technik im Raum testen', 'Kabel, Ton, Klicker. Kopie als PDF auf einem Stick.', null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'praesentation';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('mitarbeitergespraech', 'pack', 'Jahresgespräch vorbereiten', 'Damit du nicht nur zuhörst, sondern etwas mitnimmst.', 'message-circle-heart', 'Arbeit', 'Weiterkommen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 107, 'Dein Jahres- oder Feedbackgespräch steht an.', 'Führungskräfte erinnern sich vor allem an die letzten Wochen. Deine Liste holt das ganze Jahr zurück auf den Tisch.', null, '[]'::jsonb, 'Übliche Praxis in der Personalentwicklung.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'mitarbeitergespraech');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Jahr durchblättern', 'Kalender und gesendete Mails nach Monaten überfliegen. Pro Monat ein Stichwort.', null, null, 'easy', 'none', '{}', 1),
  ('Fünf Ergebnisse auswählen', 'Mit Wirkung: für wen wurde etwas besser, schneller oder billiger?', null, null, 'easy', 'none', '{}', 2),
  ('Eine Sache, die nicht lief', 'Mit dem, was du daraus geändert hast. Das wirkt souveräner als Schweigen.', null, null, 'easy', 'none', '{}', 3),
  ('Einen Wunsch festlegen', 'Ein Projekt, eine Weiterbildung, andere Stunden. Einer mit Begründung schlägt fünf ohne.', null, null, 'easy', 'none', '{}', 4),
  ('Zwei Fragen vorbereiten', '„Was soll ich mehr tun, was weniger?“', null, null, 'easy', 'none', '{}', 5),
  ('Ergebnis zusammenfassen', 'Am selben Tag drei Sätze per Mail: vereinbart, bis wann, wer.', null, null, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'mitarbeitergespraech';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('jobwechsel', 'pack', 'Einen neuen Job finden', 'Erst klären, was du suchst, dann wenige gute Bewerbungen statt vieler schneller.', 'briefcase', 'Arbeit', 'Neuer Job', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 108, 'Du denkst seit Monaten über einen Wechsel nach.', 'Bewerbungsratgeber der Arbeitsagentur setzen bei der Anzeige an: Welche Begriffe und Fähigkeiten nennt sie, und wo belegst du genau die? Das ist bei jeder Stelle neu.', null, '[{"label": "Arbeitsagentur, Bewerbungskompass 2026", "url": "https://www.arbeitsagentur.de/vor-ort/datei/bewerbungskompass2026_ba286720.pdf"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'jobwechsel');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Muss, Kann und Nein aufschreiben', 'Aufgaben, Gehalt, Weg, Arbeitszeit, Kultur. Höchstens fünf Muss.', null, null, 'medium', 'none', '{}', 1),
  ('Fünf Anzeigen sammeln, die dich reizen', 'Markier die Begriffe, die in mehreren stehen. Das ist die Sprache, die dein Lebenslauf braucht.', null, null, 'easy', 'none', '{}', 2),
  ('Lebenslauf überarbeiten', 'Kurzprofil an den Anfang, Zeiträume mit Monat und Jahr, Ergebnisse statt Aufgaben. Altes streichen.', null, null, 'hard', 'none', '{}', 3),
  ('Mit zwei Menschen sprechen, die so arbeiten', 'Frag, was im Alltag nervt und was die Anzeige nie erwähnt.', null, null, 'medium', 'none', '{}', 4),
  ('Erste Bewerbung abschicken', 'Begriffe der Anzeige aufgreifen, alles in einer PDF-Datei bis 5 MB. Ein Anschreiben nur, wenn es verlangt wird.', null, null, 'hard', 'none', '{}', 5),
  ('Drei Geschichten fürs Gespräch vorbereiten', 'Ausgangslage, dein Handeln, Ergebnis. Ein Erfolg, ein Konflikt, ein Fehler.', null, null, 'medium', 'none', '{}', 6),
  ('Nachfragen, wenn du nichts hörst', 'Nach etwa zwei Wochen eine kurze, freundliche Mail.', null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'jobwechsel';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('erste-100-tage', 'pack', 'Die ersten 100 Tage im neuen Job', 'Erst verstehen, dann sichtbar werden. Mit festen Gesprächen statt Hoffen in der Probezeit.', 'compass', 'Arbeit', 'Neuer Job', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 109, 'Du hast eine Zusage oder gerade angefangen.', 'Zwei typische Fehler sind, zu früh alles ändern zu wollen und nach der ersten Woche unsichtbar zu werden. Darum gibt es feste Gespräche, und Vorschläge kommen erst im dritten Monat.', null, '[{"label": "Karrierebibel, Die ersten 100 Tage", "url": "https://karrierebibel.de/die-ersten-100-tage-im-neuen-job/"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'erste-100-tage');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Woche 1: Nach Erwartungen fragen', '„Woran merken Sie nach drei Monaten, dass es gut läuft?“ Antwort aufschreiben.', null, null, 'medium', 'none', '{}', 1),
  ('Woche 2: Fünf Menschen kurz treffen', 'Je 20 Minuten, auch aus anderen Teams. Frag, was sie von deiner Stelle brauchen.', null, null, 'medium', 'none', '{}', 2),
  ('Woche 3: Liste der ungeschriebenen Regeln führen', 'Wie wird entschieden? Wer wird vorher gefragt? Welcher Kanal für was?', null, null, 'easy', 'none', '{}', 3),
  ('Nach 30 Tagen: Erste Rückmeldung holen', 'Zwei Fragen: Was soll ich beibehalten? Was anders machen?', null, null, 'medium', 'none', '{}', 4),
  ('Monat 2: Ein sichtbares Ergebnis abliefern', 'Lieber klein und fertig als groß und halb.', null, null, 'hard', 'none', '{}', 5),
  ('Monat 3: Einen Verbesserungsvorschlag machen', 'Jetzt kennst du die Gründe, warum es so läuft, wie es läuft.', null, null, 'medium', 'none', '{}', 6),
  ('Nach 100 Tagen: Bilanzgespräch führen', 'Zurück zu den Erwartungen aus Woche 1. Sprich die Probezeit direkt an.', null, null, 'medium', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'erste-100-tage';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('bewerbung', 'pack', 'Bewerbungsunterlagen auffrischen', 'Lebenslauf und Anschreiben in einer Woche, bevor du sie eilig brauchst.', 'file-text', 'Arbeit', 'Neuer Job', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 110, 'Dein Lebenslauf endet beim vorletzten Job.', 'Die Bundesagentur für Arbeit rät zu höchstens zwei Seiten Lebenslauf und einer Seite Anschreiben. Die Vollversion zuerst, daraus kürzt du für jede Stelle.', null, '[{"label": "Bundesagentur für Arbeit, Bewerbung", "url": "https://www.arbeitsagentur.de/arbeitslos-arbeit-finden/bewerbungstraining/bewerbung-schreiben"}]'::jsonb, null, '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'bewerbung');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Alles sammeln', 'Zeugnisse, Zertifikate, Projekte. Letztes Arbeitszeugnis fehlt? Jetzt anfragen.', null, null, 'easy', 'none', '{}', 1),
  ('Lange Fassung schreiben', 'Je Stelle drei Ergebnisse mit Zahl: „Einarbeitung von sechs auf vier Wochen verkürzt“.', null, null, 'medium', 'none', '{}', 2),
  ('Auf zwei Seiten kürzen', 'Neueste Station zuerst. Schule und Ferienjobs nur, wenn sie zur Stelle passen.', null, null, 'easy', 'none', '{}', 3),
  ('Foto entscheiden', 'Kein Muss. Wenn, dann aktuell und professionell, Nutzungsrechte für online klären.', null, null, 'easy', 'none', '{}', 4),
  ('Grundgerüst fürs Anschreiben', 'Warum diese Stelle, was bringst du mit, ab wann. Kein „würde“ und „könnte“.', null, null, 'easy', 'none', '{}', 5),
  ('Gegenlesen lassen', 'Eine Person, die dich kennt, eine, die den Beruf kennt.', null, null, 'easy', 'none', '{}', 6),
  ('Als PDF speichern', 'Dateiname mit deinem Namen und „Lebenslauf“, nicht „final_neu2“.', null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'bewerbung';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('vorstellungsgespraech', 'pack', 'Vorstellungsgespräch vorbereiten', 'Fünf Tage, von der Recherche bis zur Dankesmail.', 'handshake', 'Arbeit', 'Neuer Job', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 111, 'Die Einladung ist da.', 'Fast jedes Gespräch dreht sich um drei Dinge: kannst du es, willst du es, passt ihr zusammen. Dafür brauchst du Geschichten, keine auswendigen Antworten.', null, '[]'::jsonb, 'Übliche Praxis aus Bewerbungstrainings.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'vorstellungsgespraech');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Stellenanzeige zerlegen', 'Die fünf wichtigsten Anforderungen markieren und je ein eigenes Beispiel danebenschreiben.', null, null, 'easy', 'none', '{}', 1),
  ('Firma ansehen', 'Produkte, letzte Nachrichten, wer sitzt im Gespräch? 45 Minuten reichen.', null, null, 'easy', 'none', '{}', 2),
  ('Selbstvorstellung üben', 'Zwei Minuten: heute, davor, warum diese Stelle. Laut, mit Stoppuhr.', null, null, 'easy', 'none', '{}', 3),
  ('Drei Geschichten vorbereiten', 'Erfolg, Konflikt, Fehler. Immer: Lage, was du getan hast, was dabei herauskam.', null, null, 'medium', 'none', '{}', 4),
  ('Eigene Fragen aufschreiben', '„Woran merken Sie nach sechs Monaten, dass es gut läuft?“ und zwei weitere.', null, null, 'easy', 'none', '{}', 5),
  ('Gehaltswunsch festlegen', 'Eine konkrete Jahreszahl brutto, dazu deine Untergrenze für dich allein.', null, null, 'easy', 'none', '{}', 6),
  ('Weg oder Technik testen', 'Zehn Minuten früher da sein. Bei Video: Licht von vorn, Benachrichtigungen aus.', null, null, 'easy', 'none', '{}', 7),
  ('Am nächsten Tag danken', 'Drei Sätze, mit Bezug auf etwas aus dem Gespräch.', null, null, 'easy', 'none', '{}', 8)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'vorstellungsgespraech';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('online-profil', 'pack', 'Berufliches Profil online', 'LinkedIn oder Xing an drei Abenden auf einen Stand bringen, den du gern zeigst.', 'briefcase', 'Arbeit', 'Neuer Job', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 112, 'Dein Profil hat noch den Titel von vor zwei Jobs.', 'Gefunden wirst du über Wörter im Titel und in der Beschreibung, angeklickt wegen Foto und erstem Satz. Darum fängt der Plan oben an.', null, '[]'::jsonb, 'Übliche Praxis im Recruiting.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'online-profil');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Benachrichtigung ans Netzwerk ausschalten', 'Sonst erfährt dein Team von jeder kleinen Änderung.', null, null, 'easy', 'none', '{}', 1),
  ('Foto und Titel erneuern', 'Gesicht gut erkennbar. Titel sagt, was du tust, nicht nur die Position.', null, null, 'easy', 'none', '{}', 2),
  ('Info-Text schreiben', 'Fünf Sätze in Ich-Form: was du machst, für wen, worin du gut bist, was dich interessiert.', null, null, 'medium', 'none', '{}', 3),
  ('Stationen mit Ergebnissen füllen', 'Zwei bis drei Zeilen pro Stelle, wenigstens eine Zahl.', null, null, 'medium', 'none', '{}', 4),
  ('Zwei Empfehlungen anfragen', 'Leichter zu beantworten, wenn du sagst, worum es gehen soll.', null, null, 'easy', 'none', '{}', 5),
  ('Zwanzig echte Kontakte hinzufügen', 'Leute, mit denen du gearbeitet hast. Mit einem persönlichen Satz.', null, null, 'easy', 'none', '{}', 6),
  ('Sichtbarkeit einstellen', 'Wer darf sehen, dass du offen für Angebote bist? Den eigenen Arbeitgeber blendet LinkedIn nicht zuverlässig aus.', null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'online-profil';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('gut-kuendigen', 'pack', 'Einen Job sauber beenden', 'Von der Unterschrift woanders bis zum letzten Tag.', 'log-out', 'Arbeit', 'Neuer Job', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 113, 'Du hast etwas Neues oder weißt, dass es Zeit ist. Ohne neuen Job vorher mit der Agentur für Arbeit sprechen, sonst droht eine Sperrzeit.', 'Die Reihenfolge schützt dich: erst der neue Vertrag, dann die Kündigung, dann das Gespräch im Team.', null, '[]'::jsonb, 'Allgemeine Regeln des Arbeitsrechts. Im Streitfall helfen Gewerkschaft oder Fachanwält*innen.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'gut-kuendigen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Neuen Vertrag unterschrieben zurückhaben', 'Eine mündliche Zusage reicht nicht.', null, null, 'easy', 'none', '{}', 1),
  ('Kündigungsfrist nachlesen', 'Vertrag oder Tarifvertrag. Gesetzlich vier Wochen zum 15. oder zum Monatsende.', null, null, 'easy', 'none', '{}', 2),
  ('Führungskraft zuerst informieren', 'Persönlich, kurz, ohne Abrechnung: „Ich habe mich entschieden zu gehen.“', null, null, 'easy', 'none', '{}', 3),
  ('Schriftlich kündigen', 'Auf Papier mit Unterschrift. E-Mail ist unwirksam. Empfang bestätigen lassen.', null, null, 'easy', 'none', '{}', 4),
  ('Resturlaub und Überstunden klären', 'Schriftlich festhalten, was genommen und was ausgezahlt wird.', null, null, 'easy', 'none', '{}', 5),
  ('Qualifiziertes Zeugnis verlangen', 'Am besten gleich mit deiner Aufgabenliste. Auf Vollständigkeit prüfen.', null, null, 'easy', 'none', '{}', 6),
  ('Übergabe machen', 'Offene Themen, Zugänge, Ansprechpersonen auf zwei Seiten.', null, null, 'medium', 'none', '{}', 7),
  ('Arbeitsuchend melden, falls eine Lücke bleibt', 'Drei Monate vorher, sonst innerhalb von drei Tagen, nachdem du es weißt.', null, null, 'easy', 'none', '{}', 8)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'gut-kuendigen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('nebenbei-selbststaendig', 'pack', 'Nebenbei selbstständig machen', 'Vom Einfall zur ersten Rechnung, neben dem Job.', 'briefcase', 'Arbeit', 'Eigenes Projekt', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 114, 'Du willst etwas ausprobieren, ohne zu kündigen. Manche Berufe brauchen eine Erlaubnis, Beamt*innen eine Genehmigung.', 'Die Reihenfolge folgt der Gründerplattform: erst Arbeitgeber, dann Anmeldung, dann Finanzamt und Krankenkasse. Vorher ein kurzer Test, ob jemand bezahlen will.', null, '[{"label": "Gründerplattform, Nebengewerbe", "url": "https://gruenderplattform.de/ratgeber/nebengewerbe-anmelden?ppid=16287"}]'::jsonb, null, '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'nebenbei-selbststaendig');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Angebot in einem Satz', 'Für wen, welches Problem, zu welchem Preis.', null, null, 'easy', 'none', '{}', 1),
  ('Mit fünf möglichen Kund*innen sprechen', 'Nicht fragen, ob sie es gut fänden, sondern wie sie es heute lösen und was das kostet.', null, null, 'medium', 'none', '{}', 2),
  ('Arbeitsvertrag prüfen und Arbeitgeber informieren', 'Ablehnen darf er nur aus gutem Grund, etwa bei Konkurrenz.', null, null, 'easy', 'none', '{}', 3),
  ('Gewerbe oder freiberuflich klären', 'Freie Berufe melden sich nur beim Finanzamt, alle anderen auch beim Gewerbeamt.', null, null, 'easy', 'none', '{}', 4),
  ('Fragebogen beim Finanzamt einreichen', 'Über ELSTER, innerhalb eines Monats nach dem Start.', null, null, 'medium', 'none', '{}', 5),
  ('Kleinunternehmerregelung entscheiden', 'Möglich bis 25.000 Euro Umsatz im Vorjahr. Dann keine Umsatzsteuer auf der Rechnung, aber auch keine Erstattung.', null, null, 'easy', 'none', '{}', 6),
  ('Krankenkasse fragen', 'Als Richtwert gilt: höchstens 20 Stunden pro Woche und weniger Gewinn als Gehalt.', null, null, 'easy', 'none', '{}', 7),
  ('Eigenes Konto anlegen', 'Trennt privat und geschäftlich. Ein Teil jeder Zahlung geht gleich in die Steuerrücklage.', null, null, 'easy', 'none', '{}', 8),
  ('Erste Rechnung schreiben', 'Fortlaufende Nummer, Leistung, Datum, Steuernummer. Danach feiern.', null, null, 'easy', 'none', '{}', 9)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'nebenbei-selbststaendig';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('projektstunde', 'routine', 'Eine Stunde fürs eigene Projekt', 'Für das Buch, den Shop oder die App, die sonst immer verliert.', 'flame', 'Arbeit', 'Eigenes Projekt', 'weekly'::public.recurrence, '{2,6}'::smallint[], 'medium'::public.difficulty, 58, 115, 'Du hast ein Vorhaben neben Job und Alltag.', 'Zwei feste Stunden pro Woche sind hundert im Jahr. Der Zettel vom letzten Mal spart die ersten zwanzig Minuten.', 'Fünfzehn Minuten am kleinsten Schritt.', '[]'::jsonb, 'Bewährte Arbeitsweise bei Nebenprojekten.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'projektstunde');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Zettel vom letzten Mal lesen', 'Da steht der nächste Schritt.', 60, null, 'easy', 'none', '{}', 1),
  ('Bauen vor Planen', 'Erst 45 Minuten etwas herstellen: schreiben, zeichnen, verkaufen, programmieren.', 2700, null, 'easy', 'none', '{}', 2),
  ('Erst jetzt organisieren', 'Mails, Recherche, Einkauf.', 600, null, 'easy', 'none', '{}', 3),
  ('Nächsten Schritt notieren', 'So genau, dass du ihn müde verstehst.', 90, null, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'projektstunde';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('podcast', 'pack', 'Den eigenen Podcast starten', 'Drei Folgen in acht Wochen. Danach weißt du, ob es dir Spaß macht.', 'mic', 'Arbeit', 'Eigenes Projekt', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 116, 'Du hast ein Thema, über das du ohnehin dauernd redest.', 'Drei Folgen vor dem Start geben Luft, falls eine Woche dazwischenkommt. Der Ton ist wichtiger als die Kamera.', null, '[]'::jsonb, 'Übliche Praxis bei Podcast-Projekten.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'podcast');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Thema und Zielperson festlegen', 'Eine echte Person, die das hören würde. Schreib ihren Namen auf den ersten Zettel.', null, null, 'easy', 'none', '{}', 1),
  ('Zehn Folgentitel aufschreiben', 'Kommst du nicht auf zehn, ist das Thema zu eng.', null, null, 'easy', 'none', '{}', 2),
  ('Ton testen', 'Einfaches USB-Mikrofon, Zimmer mit Teppich und vollem Schrank. Kopfhörer tragen.', null, null, 'easy', 'none', '{}', 3),
  ('Probefolge aufnehmen', 'Nur für dich und zwei ehrliche Leute.', null, null, 'medium', 'none', '{}', 4),
  ('Drei Folgen aufnehmen und schneiden', 'Lange Pausen raus, Versprecher dürfen bleiben. 20 bis 30 Minuten pro Folge.', null, null, 'hard', 'none', '{}', 5),
  ('Rechte klären', 'Musik nur mit Lizenz. Gäste geben ihr Okay schriftlich. Ein Impressum gehört dazu.', null, null, 'easy', 'none', '{}', 6),
  ('Veröffentlichen', 'Über einen Podcast-Hoster, der an die großen Plattformen verteilt.', null, null, 'easy', 'none', '{}', 7),
  ('Nach Folge drei Bilanz ziehen', 'Hattest du Lust auf die vierte? Das zählt mehr als die Abrufe.', null, null, 'easy', 'none', '{}', 8)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'podcast';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('geld-im-griff', 'routine', 'Wochen-Geldcheck', 'Zehn Minuten, dann weißt du, was bis zum Monatsende noch da ist.', 'wallet', 'Finanzen', 'Überblick gewinnen', 'weekly'::public.recurrence, '{7}'::smallint[], 'easy'::public.difficulty, 10, 117, 'Am Monatsende ist weniger übrig, als du dachtest.', 'Die Verbraucherzentrale rät, einmal pro Woche einzutragen und mit einem Wochenbetrag zu rechnen: Einnahmen minus feste Ausgaben, geteilt durch vier.', 'Nur nachsehen, was vom Wochenbetrag übrig ist.', '[{"label": "Verbraucherzentrale, Haushaltsbuch führen", "url": "https://www.verbraucherzentrale.de/haushaltsbuch"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'geld-im-griff');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Buchungen durchgehen', 'Alles seit letztem Sonntag, auch Karte und kleine Beträge.', null, 240, 'easy', 'none', '{}', 1),
  ('Drei Töpfe', 'Essen und Trinken, Alltag, Vergnügen. Eine Summe pro Topf reicht.', null, 180, 'easy', 'none', '{}', 2),
  ('Mit dem Wochenbetrag vergleichen', 'Drüber oder drunter? Den Rest nimmst du mit in die neue Woche.', null, 60, 'easy', 'none', '{}', 3),
  ('Große Posten voraussehen', 'Was kommt in den nächsten zwei Wochen? Geburtstag, Werkstatt, Versicherung.', null, 90, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'geld-im-griff';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('geld-ueberblick', 'pack', 'Einen Monat Geld-Überblick', 'In vier Wochen von „keine Ahnung“ zu einer Zahl pro Woche, mit der du planen kannst.', 'list-checks', 'Finanzen', 'Überblick gewinnen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 118, 'Du weißt nicht genau, wofür dein Geld weggeht.', 'Das ist die Methode der Verbraucherzentrale in fünf Schritten. Die ersten beiden machst du nur einmal, danach laufen sie weiter, bis sich etwas ändert.', null, '[{"label": "Verbraucherzentrale, Haushaltsbuch führen", "url": "https://www.verbraucherzentrale.de/haushaltsbuch"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'geld-ueberblick');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Regelmäßige Einnahmen notieren', 'Lohn, Kindergeld, Unterhalt. Weihnachtsgeld und Geschenke bleiben draußen.', null, null, 'easy', 'none', '{}', 1),
  ('Feste Ausgaben auf einen Monat umrechnen', 'Miete, Energie, Verträge, Beiträge. Jährliches wie Kfz-Steuer oder Versicherung durch zwölf teilen.', null, null, 'medium', 'none', '{}', 2),
  ('Wochenbetrag ausrechnen', 'Einnahmen minus feste Ausgaben, geteilt durch vier.', null, null, 'easy', 'none', '{}', 3),
  ('Vier Wochen alle übrigen Ausgaben erfassen', 'Einmal pro Woche eintragen, zum Beispiel mit dem Wochen-Geldcheck. Auch den Kaffee.', null, null, 'hard', 'none', '{}', 4),
  ('Bilanz ziehen', 'Etwas übrig? Dann entscheide, wohin es geht. Im Minus? Dann such den größten Posten, der sich ändern lässt.', null, null, 'medium', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'geld-ueberblick';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('taschengeld', 'pack', 'Taschengeld einführen', 'Ein fester Betrag, ein fester Tag und die Freiheit, Fehler zu machen.', 'piggy-bank', 'Finanzen', 'Überblick gewinnen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 119, 'Dein Kind ist etwa im Grundschulalter und fragt im Laden nach allem.', 'Umgang mit Geld lernt man mit eigenem Geld. Darum gibt es keinen Abzug als Strafe und keinen Vorschuss.', null, '[]'::jsonb, 'Verbreitete Empfehlungen aus der Familienberatung. Tabellen mit Richtwerten veröffentlichen die Jugendämter.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'taschengeld');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Betrag nachsehen', 'Beim Jugendamt oder im Freundeskreis. Bis etwa zehn Jahre wöchentlich, danach monatlich.', null, null, 'easy', 'none', '{}', 1),
  ('Regeln gemeinsam festlegen', 'Was zahlt ihr, was das Kind? Schulsachen und Kleidung gehören nicht dazu.', null, null, 'easy', 'none', '{}', 2),
  ('Drei Gläser hinstellen', 'Ausgeben, sparen, verschenken. Die Aufteilung entscheidet das Kind.', null, null, 'easy', 'none', '{}', 3),
  ('Ersten Zahltag feiern', 'Immer derselbe Tag, ohne Erinnerung. Pünktlich zu sein ist eure Aufgabe.', null, null, 'easy', 'none', '{}', 4),
  ('Einen Fehlkauf aushalten', 'Nichts nachschießen, nicht kommentieren. Das ist der eigentliche Unterricht.', null, null, 'easy', 'none', '{}', 5),
  ('Einmal im Jahr neu verhandeln', 'Am besten rund um den Geburtstag.', null, null, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'taschengeld';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('notgroschen', 'pack', 'Notgroschen aufbauen', 'Ein Polster auf einem eigenen Konto, das automatisch wächst.', 'piggy-bank', 'Finanzen', 'Rücklage aufbauen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 120, 'Eine kaputte Waschmaschine würde dich ins Minus bringen.', 'Die Verbraucherzentrale nennt zwei bis drei Monatsgehälter als Faustregel und rechnet mit rund fünf Prozent vom Netto pro Monat. Bei teurem Dispo geht der Ausgleich vor.', null, '[{"label": "Verbraucherzentrale, Sparen für Notfälle", "url": "https://www.verbraucherzentrale.de/laura-zieht-aus/sparen"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'notgroschen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Dispo ausgleichen', 'Überspringen, wenn dein Konto im Plus ist. Dispozinsen kosten mehr, als Tagesgeld bringt.', null, null, 'medium', 'none', '{}', 1),
  ('Zielbetrag festlegen', 'Faustregel: zwei bis drei Monatsgehälter. Ein erstes Etappenziel von 500 Euro fängt schon vieles ab.', null, null, 'easy', 'none', '{}', 2),
  ('Tagesgeldkonto eröffnen', 'Getrennt vom Girokonto und jederzeit verfügbar. Achte auf den Zins nach dem Aktionszeitraum.', null, null, 'medium', 'none', '{}', 3),
  ('Dauerauftrag für den Tag nach dem Gehalt einrichten', 'Fünf Prozent vom Netto sind ein Anhaltspunkt. Lieber klein anfangen und nach drei Monaten erhöhen.', null, null, 'easy', 'none', '{}', 4),
  ('Die ersten 500 Euro erreichen', 'Schneller geht es mit einem Drittel von Weihnachtsgeld, Urlaubsgeld oder Geldgeschenken.', null, null, 'hard', 'none', '{}', 5),
  ('Festlegen, was ein Notfall ist', 'Reparatur, Jobverlust, Zahnersatz: ja. Urlaub und neues Handy: anderes Konto.', null, null, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'notgroschen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('sparen-52', 'pack', '52 Wochen sparen', 'Woche 1 ein Euro, Woche 52 zweiundfünfzig. Am Ende sind es 1.378 Euro.', 'piggy-bank', 'Finanzen', 'Rücklage aufbauen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 121, 'Du sparst lieber in kleinen Schritten als in einer großen Rate. Hast du teure Schulden, haben die Vorrang.', 'Der Anfang tut nicht weh, dafür wird der Schluss teuer: Im letzten Quartal sind es 598 Euro. Wem der Dezember zu voll ist, dreht die Reihenfolge um und beginnt mit 52.', null, '[]'::jsonb, 'Einfache Rechnung, bekanntes Challenge-Format.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'sparen-52');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Richtung wählen', 'Aufsteigend von 1 bis 52 oder absteigend. Absteigend ist der teure Teil zuerst geschafft.', null, null, 'easy', 'none', '{}', 1),
  ('Extra-Konto oder Glas festlegen', 'Getrennt vom Alltagsgeld. Ein kostenloses Tagesgeldkonto bringt nebenbei Zinsen.', null, null, 'easy', 'none', '{}', 2),
  ('Ziel aufschreiben', 'Wofür sind die 1.378 Euro? Ohne Antwort landen sie im Alltag.', null, null, 'easy', 'none', '{}', 3),
  ('Woche 1 bis 13 geschafft: 91 Euro', 'Fester Tag, zum Beispiel immer sonntags.', null, null, 'easy', 'none', '{}', 4),
  ('Woche 14 bis 26 geschafft: 351 Euro', 'Ausgelassen? Nächste Woche beide Beträge, nicht aufgeben.', null, null, 'medium', 'none', '{}', 5),
  ('Woche 27 bis 39 geschafft: 780 Euro', 'Halbzeit nach Wochen, aber erst gut die Hälfte des Geldes.', null, null, 'medium', 'none', '{}', 6),
  ('Woche 40 bis 52 geschafft: 1.378 Euro', 'Plane die 598 Euro früh ein, sie fallen auf Herbst und Weihnachten.', null, null, 'hard', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'sparen-52';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('sachen-verkaufen', 'pack', 'Zehn Dinge verkaufen', 'Zwei Wochen, zehn Anzeigen, ein leeres Regal.', 'package', 'Finanzen', 'Rücklage aufbauen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 122, 'In Keller und Schrank liegt Geld, das keiner benutzt.', 'Fotos an einem Tag, Texte an einem Tag: Im Block geht es deutlich schneller. Abholung nur zu einem festen Zeitfenster, sonst wird es ein Nebenjob.', null, '[]'::jsonb, 'Erfahrungswerte aus Verkaufsportalen. Privatverkäufe von Alltagsdingen sind in der Regel steuerfrei.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'sachen-verkaufen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Zehn Dinge zusammenstellen', 'Alles, was neu über 20 Euro gekostet hat. Darunter lohnt meist verschenken.', null, null, 'easy', 'none', '{}', 1),
  ('Preise nachsehen', 'Nach „verkauft“ filtern, nicht nach Wunschpreisen. Etwas Verhandlungsspielraum einrechnen.', null, null, 'easy', 'none', '{}', 2),
  ('Alles an einem Tag fotografieren', 'Tageslicht, heller Hintergrund, Mängel mit aufs Bild.', null, null, 'easy', 'none', '{}', 3),
  ('Anzeigen schreiben', 'Marke, Maße, Zustand, Abholort. „Privatverkauf, keine Gewährleistung oder Rücknahme“ ans Ende.', null, null, 'medium', 'none', '{}', 4),
  ('Sicher abwickeln', 'Bar bei Abholung oder Bezahlfunktion des Portals. Niemals Links aus Nachrichten öffnen, um „Geld zu empfangen“.', null, null, 'easy', 'none', '{}', 5),
  ('Rest verschenken oder spenden', 'Nach zwei Wochen ist Schluss. Zurück in den Keller zählt nicht.', null, null, 'easy', 'none', '{}', 6),
  ('Erlös überweisen', 'Auf Notgroschen oder ein Ziel, das einen Namen hat.', null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'sachen-verkaufen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('urlaubskasse', 'pack', 'Urlaub ansparen', 'Reise ausrechnen, durch die Monate teilen, automatisch zurücklegen.', 'plane', 'Finanzen', 'Rücklage aufbauen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 123, 'Du willst reisen, ohne danach drei Monate das Konto auszugleichen.', 'Die Nebenkosten vor Ort werden am häufigsten unterschätzt. Deshalb rechnet der Plan erst alles zusammen und bucht dann.', null, '[]'::jsonb, 'Einfache Budgetplanung.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'urlaubskasse');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Reise grob festlegen', 'Wohin, wie lange, wann. Eine Woche früher oder später macht oft den größten Preisunterschied.', null, null, 'easy', 'none', '{}', 1),
  ('Gesamtkosten schätzen', 'Anreise, Unterkunft, Essen, Ausflüge, Versicherung, dazu zehn Prozent Puffer.', null, null, 'easy', 'none', '{}', 2),
  ('Monatsrate ausrechnen', '1.200 Euro in acht Monaten sind 150 im Monat. Zu viel? Datum oder Ziel ändern.', null, null, 'easy', 'none', '{}', 3),
  ('Dauerauftrag einrichten', 'Am Tag nach dem Gehalt, auf ein eigenes Unterkonto.', null, null, 'easy', 'none', '{}', 4),
  ('Zur Halbzeit prüfen', 'Stimmen die Preise noch? Jetzt ist ein guter Moment zum Buchen.', null, null, 'easy', 'none', '{}', 5),
  ('Tagesbudget für unterwegs setzen', 'Restgeld durch Reisetage. Einen Tag davon frei lassen für etwas Ungeplantes.', null, null, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'urlaubskasse';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('geschenke-budget', 'pack', 'Geschenke übers Jahr planen', 'Einmal hinsetzen, dann überrascht dich kein Dezember mehr.', 'gift', 'Finanzen', 'Rücklage aufbauen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 124, 'Geburtstage und Weihnachten reißen jedes Jahr ein Loch.', 'Geschenke kommen unregelmäßig, aber nie überraschend. Verteilt auf zwölf Monate wird aus dem Loch eine kleine Rate.', null, '[]'::jsonb, 'Einfache Budgetplanung.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'geschenke-budget');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Alle Anlässe auflisten', 'Geburtstage, Weihnachten, Hochzeiten, Geburten, Abschiede.', null, null, 'easy', 'none', '{}', 1),
  ('Betrag je Person festlegen', 'Letztes Jahr nachsehen hilft. Kinderfreund*innen nicht vergessen.', null, null, 'easy', 'none', '{}', 2),
  ('Summe durch zwölf teilen', 'Per Dauerauftrag aufs Unterkonto „Geschenke“.', null, null, 'easy', 'none', '{}', 3),
  ('Ideenliste im Handy anlegen', 'Das ganze Jahr notieren, was jemand nebenbei erwähnt.', null, null, 'easy', 'none', '{}', 4),
  ('Mit der Familie über Wichteln sprechen', 'Im Sommer, nicht im Dezember. Ein gutes Geschenk statt acht kleiner.', null, null, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'geschenke-budget';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('einkauf-mit-plan', 'routine', 'Wocheneinkauf planen', 'Eine Viertelstunde vor dem Einkauf, damit du einmal gehst statt viermal.', 'shopping-cart', 'Finanzen', 'Kosten senken', 'weekly'::public.recurrence, '{5}'::smallint[], 'easy'::public.difficulty, 12, 125, 'Du kaufst oft spontan ein und wirfst Lebensmittel weg.', 'Zuerst kommt auf den Plan, was sonst verdirbt. Vier Gerichte statt sieben lassen Platz für Reste und spontane Abende.', 'Zwei Gerichte und das, was fehlt.', '[]'::jsonb, 'Bewährte Haushaltspraxis. Wie viel du sparst, siehst du nach vier Wochen im Geldcheck.', '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'einkauf-mit-plan');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Was muss weg', 'Kühlschrank und Gemüsefach: Was hält nur noch zwei, drei Tage?', null, 120, 'easy', 'none', '{}', 1),
  ('Vier Gerichte festlegen', 'Zwei davon mit dem, was wegmuss. Eins, das doppelt gekocht für zwei Tage reicht.', null, 300, 'easy', 'none', '{}', 2),
  ('Liste nach Regalen', 'Obst und Gemüse, Kühlregal, Trockenes, Drogerie. So läufst du nicht zurück.', null, 240, 'easy', 'none', '{}', 3),
  ('Vorräte abgleichen', 'Öl, Reis, Kaffee, Waschmittel: Was geht diese Woche aus?', null, 90, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'einkauf-mit-plan';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('fixkosten', 'pack', 'Fixkosten einmal senken', 'Abos, Strom, Handy: ein Nachmittag Arbeit, der jeden Monat wirkt.', 'scissors', 'Finanzen', 'Kosten senken', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 126, 'Du hast deine Verträge länger als ein Jahr nicht angesehen.', 'Die Reihenfolge geht von leicht nach aufwendig. Beim Strom ist der Wechsel selbst schnell, aufpassen musst du bei Laufzeit, Bonus und Kündigung.', null, '[{"label": "Verbraucherzentrale, Anbieterwechsel bei Strom und Gas", "url": "https://www.verbraucherzentrale.de/wechsel-des-energieversorgers"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'fixkosten');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Abbuchungen der letzten zwölf Monate auflisten', 'Zwölf, nicht drei: Sonst fehlen die Jahresabos. Preis pro Monat dahinter.', null, null, 'medium', 'none', '{}', 1),
  ('Abos kündigen, die du zwei Monate nicht genutzt hast', 'Auch im App-Store nachsehen. Bestätigung speichern.', null, null, 'easy', 'none', '{}', 2),
  ('Stromrechnung heraussuchen', 'Du brauchst Jahresverbrauch, Kündigungsfrist und die elfstellige Marktlokations-Nummer.', null, null, 'easy', 'none', '{}', 3),
  ('Stromtarif vergleichen', 'Preis im ersten Jahr mit und ohne Bonus ansehen, dann auf der Seite des Anbieters gegenprüfen. Screenshot der Bedingungen machen.', null, null, 'medium', 'none', '{}', 4),
  ('Stromanbieter wechseln', 'In der Grundversorgung gilt eine Frist von 14 Tagen. Eine Sonderkündigung nach Preiserhöhung schreibst du besser selbst.', null, null, 'medium', 'none', '{}', 5),
  ('Handy und Internet nachverhandeln', 'Mit einem konkreten Angebot der Konkurrenz anrufen. Gekündigte Verträge bekommen oft die besseren Preise.', null, null, 'medium', 'none', '{}', 6),
  ('Fristen in den Kalender eintragen', 'Pro Vertrag sechs Wochen vor Ende. Und die gesparte Summe ausrechnen.', null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'fixkosten';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('monat-ohne-extras', 'pack', 'Ein Monat nur das Nötige', 'Vier Wochen ohne Spontankäufe. Was nötig ist, legst du vorher fest.', 'wallet', 'Finanzen', 'Kosten senken', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 127, 'Du willst wissen, wohin das Geld wirklich geht. Nicht gedacht für Menschen, bei denen ohnehin nichts übrig ist.', 'Die Regeln stehen vorher fest, sonst wird im Laden verhandelt. Die Wunschliste ist wichtiger als der Verzicht: Nach vier Wochen ist die Hälfte meist egal.', null, '[]'::jsonb, 'Bekanntes Challenge-Format, keine Finanzberatung.', '2026-12-24'::date, '„No Spend“ gehört zu den beliebtesten Themen für 30-Tage-Challenges.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'monat-ohne-extras');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Erlaubt-Liste schreiben', 'Miete, Lebensmittel, Medikamente, Fahrten, Verabredetes. Alles andere wartet.', null, null, 'easy', 'none', '{}', 1),
  ('Shopping-Apps und gespeicherte Karten löschen', 'Jeder Klick mehr hilft.', null, null, 'easy', 'none', '{}', 2),
  ('Wunschliste anlegen', 'Mit Datum und Preis. Alles, was du sonst gekauft hättest.', null, null, 'easy', 'none', '{}', 3),
  ('Woche 1: Vorräte aufbrauchen', 'Gefrierfach und Regal zuerst, dann den Einkaufszettel schreiben.', null, null, 'easy', 'none', '{}', 4),
  ('Woche 2: umsonst verabreden', 'Spaziergang, Kochen zu Hause, Bibliothek, Museumstag ohne Eintritt.', null, null, 'easy', 'none', '{}', 5),
  ('Woche 3 und 4 halten', 'Ein Ausrutscher zählt als Ausrutscher, nicht als Ende.', null, null, 'medium', 'none', '{}', 6),
  ('Gesparte Summe überweisen', 'Am selben Tag auf ein eigenes Konto, sonst verschwindet sie.', null, null, 'easy', 'none', '{}', 7),
  ('Wunschliste durchgehen', 'Streichen, was dich nicht mehr interessiert. Eins davon darfst du mit gutem Gewissen kaufen.', null, null, 'easy', 'none', '{}', 8)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'monat-ohne-extras';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('umschlaege', 'routine', 'Umschläge für die Woche', 'Bargeld in drei Umschläge. Ist einer leer, ist Schluss.', 'wallet', 'Finanzen', 'Kosten senken', 'weekly'::public.recurrence, '{1}'::smallint[], 'easy'::public.difficulty, 6, 128, 'Mit Karte verlierst du das Gefühl dafür, wie viel weg ist.', 'Du siehst jederzeit, was noch da ist, ganz ohne App. Drei Umschläge reichen, für jeden Euro einen eigenen zu haben hält niemand durch.', 'Nur ein Umschlag für alles Spontane.', '[]'::jsonb, 'Alte Haushaltsmethode. Größere Bargeldmengen nicht zu Hause lagern.', '2026-12-24'::date, 'Online ist die Methode als „Cash Stuffing“ bekannt.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'umschlaege');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Beträge festlegen', 'Lebensmittel, Ausgehen, Kleinkram. Orientiere dich an den letzten vier Wochen.', 120, null, 'easy', 'none', '{}', 1),
  ('Geld einteilen', 'Einmal pro Woche abheben, mehr nicht.', 120, null, 'easy', 'none', '{}', 2),
  ('Letzte Woche ansehen', 'Welcher Umschlag war zuerst leer?', 60, null, 'easy', 'none', '{}', 3),
  ('Rest wegsparen', 'Was übrig ist, kommt ins Sparglas statt in die neue Woche.', 40, null, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'umschlaege';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('nebenkosten', 'pack', 'Nebenkostenabrechnung prüfen', 'Eine Stunde mit Mietvertrag und Taschenrechner.', 'file-text', 'Finanzen', 'Kosten senken', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 129, 'Du wohnst zur Miete und die Abrechnung ist gekommen.', 'Widersprechen kannst du innerhalb von zwölf Monaten nach Erhalt. Vermieter*innen müssen spätestens ein Jahr nach Ende des Abrechnungszeitraums abrechnen, sonst entfällt in der Regel die Nachzahlung.', null, '[{"label": "ZDFheute, Nebenkostenabrechnung", "url": "https://www.zdfheute.de/ratgeber/nebenkosten-nebenkostenabrechnung-frist-betriebskosten-100.html"}]'::jsonb, null, '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'nebenkosten');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Eingangsdatum notieren', 'Ab hier laufen deine zwölf Monate. Umschlag aufheben.', null, null, 'easy', 'none', '{}', 1),
  ('Zeitraum und Frist prüfen', 'Für das Jahr 2025 musste die Abrechnung bis zum 31. Dezember 2026 da sein.', null, null, 'easy', 'none', '{}', 2),
  ('Mit dem Mietvertrag vergleichen', 'Nur vereinbarte Posten dürfen drinstehen.', null, null, 'easy', 'none', '{}', 3),
  ('Unzulässiges markieren', 'Reparaturen, Bankgebühren und Miete für Rauchmelder gehören nicht hinein. Auch Verwaltungskosten nicht.', null, null, 'easy', 'none', '{}', 4),
  ('Verteilerschlüssel nachrechnen', 'Stimmen Quadratmeter, Personenzahl und deine Vorauszahlungen?', null, null, 'easy', 'none', '{}', 5),
  ('Belege ansehen', 'Darauf hast du ein Recht, auch auf Fotos davon. Termin schriftlich anfragen.', null, null, 'easy', 'none', '{}', 6),
  ('Schriftlich widersprechen', 'Konkret zu jedem Posten. Mieterverein oder Verbraucherzentrale prüfen vorher mit. Zahlungen nicht auf eigene Faust kürzen.', null, null, 'medium', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'nebenkosten';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('kfz-versicherung', 'pack', 'Autoversicherung wechseln', 'Im Oktober vergleichen, bis zum 30. November kündigen.', 'car', 'Finanzen', 'Kosten senken', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 130, 'Dein Vertrag verlängert sich zum Jahreswechsel, das ist bei den meisten so.', 'Die Verbraucherzentrale Hamburg rät, erst den neuen Vertrag abzuschließen und dann den alten zu kündigen. So stehst du nie ohne Versicherung da.', null, '[{"label": "Verbraucherzentrale Hamburg, Kfz-Versicherung", "url": "https://www.vzhh.de/themen/versicherungen/versicherungsbedarf/kfz-versicherung-wechseln-so-gehts"}]'::jsonb, null, '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'kfz-versicherung');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Alten Vertrag herauslegen', 'Schadenfreiheitsklasse, Kilometer pro Jahr, wer fährt, Selbstbeteiligung.', null, null, 'easy', 'none', '{}', 1),
  ('Angaben aktualisieren', 'Weniger Kilometer oder weniger Fahrer*innen? Schon das kann den Beitrag senken, auch ohne Wechsel.', null, null, 'easy', 'none', '{}', 2),
  ('Kasko überdenken', 'Bei älteren Autos ist Vollkasko oft teurer, als sie nützt.', null, null, 'easy', 'none', '{}', 3),
  ('Zwei Vergleiche nutzen', 'Kein Portal zeigt alle Versicherer. Eine unabhängige Quelle wie test.de dazunehmen.', null, null, 'easy', 'none', '{}', 4),
  ('Leistungen prüfen', '100 Millionen Euro Deckung, grobe Fahrlässigkeit mitversichert, Schutz bei Wild und Marderbiss.', null, null, 'easy', 'none', '{}', 5),
  ('Neuen Vertrag abschließen', 'Auf schriftliche Zusage warten. Jährliche Zahlung ist meist billiger als monatliche.', null, null, 'easy', 'none', '{}', 6),
  ('Alten Vertrag kündigen', 'Muss am 30. November angekommen sein. Bei Beitragserhöhung hast du auch danach noch einen Monat.', null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'kfz-versicherung';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('stromanbieter', 'pack', 'Stromanbieter wechseln', 'Eine Stunde mit der letzten Jahresabrechnung.', 'wallet', 'Finanzen', 'Kosten senken', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 131, 'Du hast noch nie oder seit Jahren nicht mehr gewechselt. Ohne Strom bist du dabei nie.', 'Die Schritte folgen der Checkliste der Verbraucherzentrale. Wichtig sind die richtigen Filter, sonst stehen Lockangebote mit Bonus oben.', null, '[{"label": "Verbraucherzentrale BW, Checkliste Anbieterwechsel", "url": "https://verbraucherzentrale-bawue.de/sites/default/files/2025-02/checkliste-anbieterwechsel_korrektur20250204.pdf"}]'::jsonb, null, '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'stromanbieter');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Jahresabrechnung heraussuchen', 'Verbrauch in Kilowattstunden, Kosten, Vertragsende, Kündigungsfrist.', null, null, 'easy', 'none', '{}', 1),
  ('Vergleichsportal richtig einstellen', 'Zwölf Monate Laufzeit mit Preisgarantie. „Mit Bonus“ und „Empfehlungen“ ausschalten.', null, null, 'easy', 'none', '{}', 2),
  ('Drei Angebote notieren', 'Arbeitspreis, Grundpreis, Jahreskosten. Dann auf der Seite des Anbieters gegenprüfen, dort gilt der Preis.', null, null, 'easy', 'none', '{}', 3),
  ('Anbieter kurz recherchieren', 'Häufen sich Beschwerden über Abschläge oder Kündigungen, nimm den nächsten.', null, null, 'easy', 'none', '{}', 4),
  ('Vertrag abschließen', 'Der neue Anbieter kündigt für dich. Nur bei knapper Frist oder Preiserhöhung kündigst du selbst.', null, null, 'easy', 'none', '{}', 5),
  ('Bestätigung prüfen', 'Preis, Lieferbeginn, Abschlag. 14 Tage Widerruf bei Abschluss im Internet.', null, null, 'easy', 'none', '{}', 6),
  ('Zähler am Wechseltag ablesen', 'Mit Foto. Meldung an alten und neuen Anbieter und den Netzbetreiber.', null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'stromanbieter';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('abos-ausmisten', 'pack', 'Abos ausmisten', 'Eine Stunde mit dem Kontoauszug. Jedes Abo muss sich neu bewerben.', 'scissors', 'Finanzen', 'Kosten senken', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 132, 'Streaming, Apps, Fitness, Zeitschriften: Du weißt nicht aus dem Kopf, was alles läuft.', 'Der Kontoauszug vergisst nichts. Einmal im Jahr alles aufs Papier ist wirksamer, als bei jedem einzelnen zu überlegen.', null, '[]'::jsonb, 'Bewährte Haushaltspraxis. Seit 2022 brauchen online geschlossene Abos einen Kündigungsknopf auf der Website.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'abos-ausmisten');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Zwölf Monate Kontoauszug durchsuchen', 'Auch Kreditkarte, PayPal und App-Store. Jahresabos sieht man sonst nicht.', null, null, 'easy', 'none', '{}', 1),
  ('Liste mit Jahreskosten schreiben', '12,99 im Monat klingt klein, 156 im Jahr nicht.', null, null, 'easy', 'none', '{}', 2),
  ('Nutzung ehrlich eintragen', 'Wann zuletzt? Über einen Monat her ist ein Kandidat.', null, null, 'easy', 'none', '{}', 3),
  ('Sofort kündigen', 'Über den Kündigungsknopf. Bestätigung speichern, Enddatum in den Kalender.', null, null, 'easy', 'none', '{}', 4),
  ('Rest günstiger machen', 'Familientarif, Jahreszahlung oder Streamingdienste im Wechsel statt gleichzeitig.', null, null, 'easy', 'none', '{}', 5),
  ('Ersparnis umleiten', 'Als Dauerauftrag auf ein Sparziel, ab dem nächsten Monat.', null, null, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'abos-ausmisten';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('konto-wechseln', 'pack', 'Girokonto wechseln', 'In vier Wochen zum günstigeren Konto, ohne dass eine Lastschrift platzt.', 'wallet', 'Finanzen', 'Kosten senken', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 133, 'Dein Konto kostet jeden Monat Gebühren, die du nicht brauchst.', 'Beide Konten laufen einige Wochen parallel, damit Jahreszahlungen nicht ins Leere gehen. Banken müssen beim Wechsel helfen, das regelt das Zahlungskontengesetz.', null, '[]'::jsonb, 'Übliches Vorgehen mit gesetzlicher Kontowechselhilfe.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'konto-wechseln');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Kosten zusammenrechnen', 'Grundgebühr, Karten, Bargeld, Dispozins. Letzte zwölf Monate.', null, null, 'easy', 'none', '{}', 1),
  ('Neues Konto auswählen', 'Bedingungen lesen: Mindesteingang, kostenloses Abheben, Preis der Karte.', null, null, 'easy', 'none', '{}', 2),
  ('Eröffnen und Karte testen', 'Einmal zahlen, einmal abheben.', null, null, 'easy', 'none', '{}', 3),
  ('Wechselhilfe beauftragen', 'Formular bei der neuen Bank. Sie informiert die Firmen, die abbuchen.', null, null, 'medium', 'none', '{}', 4),
  ('Gehalt und Online-Konten umstellen', 'Arbeitgeber, Finanzamt, Familienkasse, PayPal, Versandhäuser.', null, null, 'easy', 'none', '{}', 5),
  ('Zwei Monate parallel laufen lassen', 'Etwas Guthaben auf dem alten Konto stehen lassen.', null, null, 'easy', 'none', '{}', 6),
  ('Auszüge sichern und altes Konto kündigen', 'Als PDF. Nach der Schließung kommst du meist nicht mehr heran.', null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'konto-wechseln';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('etf-verstehen', 'pack', 'Mit ETFs anfangen', 'Erst Grundlagen und Rücklage, dann Depot. Ohne Produkttipps.', 'chart', 'Finanzen', 'Geld anlegen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 134, 'Du hast keine teuren Schulden, einen Notgroschen und Geld, das du viele Jahre nicht brauchst. Das ist Information und keine Anlageberatung.', 'Die Reihenfolge folgt der Verbraucherzentrale: breit streuen, Kosten niedrig halten, lange liegen lassen. Kurse können stark fallen, deshalb gehört kein Geld hinein, das du in wenigen Jahren brauchst.', null, '[{"label": "Verbraucherzentrale, ETF für Einsteiger", "url": "https://www.verbraucherzentrale.de/wissen/geld-versicherungen/altersvorsorge/etf-fuer-anfaenger-die-haeufigsten-fragen-einfach-erklaert-109444"}]'::jsonb, null, '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'etf-verstehen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Voraussetzungen prüfen', 'Dispo ausgeglichen, zwei bis drei Monatsausgaben auf dem Tagesgeld? Sonst zuerst dort anfangen.', null, null, 'easy', 'none', '{}', 1),
  ('Zweck und Zeit festlegen', 'Wofür und bis wann. Unter zehn Jahren sind Schwankungen schwer auszusitzen.', null, null, 'easy', 'none', '{}', 2),
  ('Eine Stunde lesen', 'Index, Streuung, laufende Kosten, thesaurierend oder ausschüttend. Verbraucherzentrale und Stiftung Warentest verkaufen nichts.', null, null, 'easy', 'none', '{}', 3),
  ('Verlust durchspielen', 'Wie fühlt es sich an, wenn aus 5.000 Euro 3.000 werden? Danach die Rate wählen.', null, null, 'easy', 'none', '{}', 4),
  ('Depots vergleichen', 'Depotgebühr, Kosten pro Sparplan. Du brauchst Ausweis und Steuer-ID.', null, null, 'easy', 'none', '{}', 5),
  ('Breit gestreuten Index auswählen', 'Weltweite Indizes umfassen Tausende Firmen. Laufende Kosten liegen oft um 0,2 Prozent.', null, null, 'medium', 'none', '{}', 6),
  ('Sparplan einrichten', 'Klein anfangen. Den Sparer-Pauschbetrag als Freistellungsauftrag eintragen.', null, null, 'easy', 'none', '{}', 7),
  ('Einmal im Jahr hinsehen', 'Öfter macht nur nervös. Finger weg von Tipps aus Chatgruppen und Werbeanrufen.', null, null, 'easy', 'none', '{}', 8)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'etf-verstehen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('geld-fuers-kind', 'pack', 'Für ein Kind sparen', 'Zuerst klären, wem das Geld gehören soll. Dann erst das Produkt.', 'baby', 'Finanzen', 'Geld anlegen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 135, 'Eltern, Großeltern oder Pat*innen, die etwas beiseitelegen wollen. Information, keine Anlageberatung.', 'Geld auf den Namen des Kindes gehört dem Kind, mit 18 entscheidet es allein. Das ist oft gewollt, aber nicht jedem bewusst.', null, '[{"label": "Verbraucherzentrale, ETF für Einsteiger", "url": "https://www.verbraucherzentrale.de/wissen/geld-versicherungen/altersvorsorge/etf-fuer-anfaenger-die-haeufigsten-fragen-einfach-erklaert-109444"}]'::jsonb, null, '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'geld-fuers-kind');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Eigene Absicherung zuerst', 'Notgroschen und wichtige Versicherungen der Eltern helfen dem Kind mehr als ein Sparplan.', null, null, 'easy', 'none', '{}', 1),
  ('Ziel und Zeitraum bestimmen', 'Führerschein mit 17 oder Start ins Leben mit 25 sind verschiedene Aufgaben.', null, null, 'easy', 'none', '{}', 2),
  ('Auf wessen Namen', 'Kind: eigene Steuerfreibeträge, Geld ist unwiderruflich seins. Eltern: flexibel, zählt aber zu ihrem Vermögen.', null, null, 'easy', 'none', '{}', 3),
  ('Form wählen', 'Bis etwa fünf Jahre Tages- oder Festgeld. Länger geht auch ein breit gestreuter ETF, mit Schwankungen.', null, null, 'medium', 'none', '{}', 4),
  ('Großeltern einbinden', 'Eine gemeinsame Kontonummer für Geburtstage statt zehn Sparbüchern.', null, null, 'easy', 'none', '{}', 5),
  ('Später mit dem Kind darüber reden', 'Ab etwa zwölf gemeinsam auf den Stand schauen. So wird aus Geld auch Wissen.', null, null, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'geld-fuers-kind';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('eigenheim', 'pack', 'Wohnung oder Haus kaufen', 'Vom ersten Rechnen bis zum Notartermin. Rechnen kommt vor Besichtigen.', 'house', 'Finanzen', 'Geld anlegen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 136, 'Du überlegst konkret in den nächsten Jahren. Der Plan ersetzt keine Finanzierungs- oder Rechtsberatung.', 'Die Verbraucherzentrale beginnt mit Lebensplanung und Rate, erst danach kommt der Kredit. Neben dem Kaufpreis fallen bis zu zehn Prozent und mehr an Steuern, Notar und Makler an.', null, '[{"label": "Verbraucherzentrale, Immobilienfinanzierung", "url": "https://www.verbraucherzentrale.de/faq-immobilienfinanzierung"}]'::jsonb, null, '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'eigenheim');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Mieten oder kaufen durchrechnen', 'Willst du mindestens zehn Jahre bleiben? Sonst frisst der Wechsel den Vorteil auf.', null, null, 'easy', 'none', '{}', 1),
  ('Monatliche Rate bestimmen', 'Was du dauerhaft tragen kannst, inklusive Rücklage für Reparaturen. Teste sie drei Monate als Sparrate.', null, null, 'easy', 'none', '{}', 2),
  ('Eigenkapital zusammenzählen', 'Banken wollen oft 20 Prozent der Gesamtkosten. Der Notgroschen bleibt außen vor.', null, null, 'easy', 'none', '{}', 3),
  ('Höchstpreis festlegen', 'Inklusive Grunderwerbsteuer, Notar, Grundbuch, Makler, Umzug und Renovierung.', null, null, 'easy', 'none', '{}', 4),
  ('Finanzierung vergleichen', 'Drei Angebote mit gleicher Zinsbindung. Nach kostenloser Sondertilgung fragen.', null, null, 'medium', 'none', '{}', 5),
  ('Besichtigen mit Liste', 'Dach, Heizung, Fenster, Feuchtigkeit. Bei Wohnungen: Protokolle und Rücklage der Eigentümergemeinschaft.', null, null, 'medium', 'none', '{}', 6),
  ('Gutachter*in mitnehmen', 'Vor der Zusage, nicht danach. Kostet einige Hundert Euro.', null, null, 'medium', 'none', '{}', 7),
  ('Kaufvertrag prüfen', 'Der Entwurf sollte zwei Wochen vor dem Termin da sein. Alles Mündliche muss hinein.', null, null, 'hard', 'none', '{}', 8),
  ('Finanzierung unterschreiben, dann zum Notar', 'In dieser Reihenfolge. Danach gibt es praktisch kein Zurück.', null, null, 'hard', 'none', '{}', 9)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'eigenheim';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('steuer-unterlagen', 'pack', 'Steuererklärung 2026 abgeben', 'Für Angestellte. Frist ist der 2. August 2027, freiwillig hast du bis Ende 2030 Zeit.', 'file-text', 'Finanzen', 'Steuer', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 137, 'Du bist angestellt und machst deine Steuer selbst.', 'Ob du abgeben musst, hängt unter anderem von Steuerklasse, Nebeneinkünften und Elterngeld oder Krankengeld ab. Freiwillig lohnt es sich vor allem bei hohen Werbungskosten, Jobwechsel oder Abfindung.', null, '[{"label": "Finanzverwaltung NRW, Pflichten und Fristen", "url": "https://www.finanzamt.nrw.de/steuerinfos/weitere-themen/steuererklaerung/abgabepflichten-und-fristen"}, {"label": "Vereinigte Lohnsteuerhilfe, Steuererklärung 2026", "url": "https://www.vlh.de/wissen-service/steuer-nachrichten/steuererklaerung-2026-fristen-tipps-hilfe.html"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'steuer-unterlagen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Prüfen, ob du abgeben musst', 'Pflicht zum Beispiel bei Steuerklasse III/V, zwei Jobs gleichzeitig oder mehr als 410 Euro Elterngeld, Kranken- oder Arbeitslosengeld.', null, null, 'easy', 'none', '{}', 1),
  ('Zugang bei ELSTER oder einer Steuer-App einrichten', 'Bei ELSTER kommt ein Teil der Zugangsdaten per Post. Plan dafür zwei Wochen ein.', null, null, 'easy', 'none', '{}', 2),
  ('Lohnsteuerbescheinigung bereitlegen', 'Kommt meist bis Ende Februar vom Arbeitgeber. ELSTER kann die Daten auch automatisch übernehmen.', null, null, 'easy', 'none', '{}', 3),
  ('Arbeitstage und Entfernung zusammenrechnen', 'Für 2026 gelten 38 Cent pro Kilometer einfacher Weg, ab dem ersten Kilometer. Tage zu Hause gesondert zählen.', null, null, 'medium', 'none', '{}', 4),
  ('Belege sammeln', 'Arbeitsmittel, Fortbildung, Spenden, Handwerksrechnungen, Kinderbetreuung, Nebenkostenabrechnung. Behalten, nicht mitschicken.', null, null, 'medium', 'none', '{}', 5),
  ('Formular ausfüllen und Erstattung berechnen lassen', 'Fällt die Rechnung freiwillig negativ aus, musst du nicht abgeben.', null, null, 'hard', 'none', '{}', 6),
  ('Abschicken', 'Bestätigung speichern. Den Bescheid später mit deiner Berechnung vergleichen, Einspruch geht einen Monat lang.', null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'steuer-unterlagen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('absichern', 'pack', 'Versicherungen sortieren', 'Zuerst das, was dich ruinieren könnte. Dann das streichen, was du nicht brauchst.', 'scale', 'Finanzen', 'Absichern', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 138, 'Du hast Policen, von denen du nicht mehr weißt, wofür sie sind.', 'Existenzielle Risiken gehen vor. Die Verbraucherzentrale rät, den Schutz alle zwei bis drei Jahre und nach großen Veränderungen zu prüfen. Das hier ist keine Beratung.', null, '[{"label": "Verbraucherzentrale, Versicherungs-Check", "url": "https://www.verbraucherzentrale.de/wissen/geld-versicherungen/weitere-versicherungen/check-welche-versicherungen-brauche-ich-113573"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'absichern');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Alle Policen auf eine Liste', 'Was, bei wem, Jahresbeitrag, Kündigungsfrist. Die Abbuchungen im Konto helfen.', null, null, 'medium', 'none', '{}', 1),
  ('Versicherungs-Check der Verbraucherzentrale machen', 'Kostenlos und online. Er zeigt, was in deiner Lage sinnvoll und was wohl überflüssig ist.', null, null, 'easy', 'none', '{}', 2),
  ('Private Haftpflicht prüfen', 'Hast du eine? Wer ist mitversichert? Wie alt ist der Vertrag?', null, null, 'easy', 'none', '{}', 3),
  ('Schutz bei Berufsunfähigkeit klären', 'Hier lohnt sich unabhängige Beratung, etwa bei der Verbraucherzentrale. Beantworte Gesundheitsfragen immer vollständig.', null, null, 'hard', 'none', '{}', 4),
  ('Überflüssiges kündigen', 'Erst kündigen, wenn ein Ersatz sicher zugesagt ist. Bei langen Verträgen vorher beraten lassen.', null, null, 'medium', 'none', '{}', 5),
  ('Nächste Prüfung in zwei Jahren eintragen', 'Früher bei Umzug, Heirat, Kind oder Jobwechsel.', null, null, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'absichern';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('rente-ueberblick', 'pack', 'Wissen, was du an Rente bekommst', 'Gesetzlich, betrieblich, privat: einmal alles nebeneinander.', 'sun', 'Finanzen', 'Absichern', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 139, 'Du weißt nicht, wie viel du im Alter ungefähr haben wirst.', 'Die Digitale Rentenübersicht des Bundes sammelt deine Ansprüche an einer Stelle. Sie zeigt keine Lücke und keine Steuern, darum folgt danach deine eigene Rechnung.', null, '[{"label": "Stiftung Warentest, Digitale Rentenübersicht", "url": "https://www.test.de/Digitale-Rentenuebersicht-Durchblick-bei-der-Altersvorsorge-5953909-0/"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'rente-ueberblick');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Steuer-ID und Online-Ausweis bereitlegen', 'Die Steuer-ID steht auf der Lohnabrechnung. Die PIN zum Personalausweis bekommst du im Bürgeramt neu.', null, null, 'easy', 'none', '{}', 1),
  ('Digitale Rentenübersicht abrufen', 'rentenuebersicht.de, kostenlos. Als Datei speichern, die Seite merkt sich nichts.', null, null, 'medium', 'none', '{}', 2),
  ('Fehlendes ergänzen', 'Nicht alle Anbieter sind dabei. Depots, Immobilien und Versorgungswerke trägst du selbst nach.', null, null, 'medium', 'none', '{}', 3),
  ('Ausgaben im Alter schätzen', 'Nimm deine heutigen Ausgaben. Was fällt weg, was kommt dazu? Von der Rente gehen noch Steuern und Krankenkasse ab.', null, null, 'medium', 'none', '{}', 4),
  ('Lücke ausrechnen und Beratung vereinbaren', 'Die Rentenversicherung berät kostenlos, die Verbraucherzentrale gegen Gebühr.', null, null, 'medium', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'rente-ueberblick';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('schulden-ordnen', 'pack', 'Schulden ordnen', 'Von ungeöffneten Briefen zu einem Plan. Zuerst Wohnung und Strom.', 'file-text', 'Finanzen', 'Schulden abbauen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 140, 'Du hast den Überblick verloren oder zahlst Raten mit neuen Raten.', 'Die Verbraucherzentrale Hamburg empfiehlt: erst Kassensturz, dann das Existenzielle sichern, dann mit einer Beratung verhandeln. Seriöse Stellen verlangen keine Vorkasse.', null, '[{"label": "Verbraucherzentrale, Unseriöse Schuldnerberatung erkennen", "url": "https://www.verbraucherzentrale.de/wissen/geld-versicherungen/kredit-schulden-insolvenz/schuldnerberatungen-so-erkennen-sie-unserioese-angebote-10475"}, {"label": "Verbraucherzentrale Hamburg, Schulden: Was tun?", "url": "https://www.vzhh.de/themen/schulden/schulden-was-tun-schuldnerberatung-hilft-kostenlos-weiter"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'schulden-ordnen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Alle Briefe öffnen und nach Absender sortieren', 'Nur öffnen und stapeln, noch nichts entscheiden. Gern mit einer Person, der du vertraust.', null, null, 'medium', 'none', '{}', 1),
  ('Liste machen: wem, wie viel, bis wann', 'Post vom Gericht zuerst, meist im gelben Umschlag. Darin stehen kurze Fristen, beim Mahnbescheid zwei Wochen.', null, null, 'medium', 'none', '{}', 2),
  ('Miete und Strom sichern', 'Bei Rückständen sofort anrufen und eine Rate anbieten, bevor gekündigt oder gesperrt wird.', null, null, 'hard', 'none', '{}', 3),
  ('Einnahmen und Ausgaben gegenüberstellen', 'Was bleibt im Monat wirklich übrig? Diese Zahl braucht auch die Beratung.', null, null, 'medium', 'none', '{}', 4),
  ('Schuldnerberatung vereinbaren', 'Verbraucherzentrale, Caritas, Diakonie oder Kommune. Wartezeiten sind üblich, also früh anmelden.', null, null, 'medium', 'none', '{}', 5),
  ('Mit der Beratung einen Plan festlegen', 'Vorher keine Raten zusagen, die du nicht halten kannst. Als letzter Weg befreit ein Insolvenzverfahren nach drei Jahren.', null, null, 'hard', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'schulden-ordnen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('abend-zu-zweit', 'routine', 'Zwanzig Minuten Tag erzählen', 'Zehn Minuten du, zehn Minuten ich. Über alles außer euch.', 'message-circle-heart', 'Partner', 'Im Gespräch bleiben', 'weekly'::public.recurrence, '{1,2,3,4,5}'::smallint[], 'easy'::public.difficulty, 20, 141, 'Ihr sprecht abends vor allem über Organisation.', 'Der Paarforscher John Gottman empfiehlt nach der Arbeit 20 Minuten Gespräch über den Stress von außen. Die wichtigste Regel: erst verstehen, keine Lösungen anbieten.', 'Fünf Minuten pro Person.', '[{"label": "Gottman Institute, Sechs Stunden pro Woche", "url": "https://www.gottman.com/blog/6-hours-a-week-to-a-better-relationship/"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'abend-zu-zweit');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Richtig begrüßen', 'Umarmung und ein Kuss von sechs Sekunden. Handys weg.', null, 30, 'easy', 'none', '{}', 1),
  ('Eine Person erzählt', 'Was war heute anstrengend oder schön? Die andere fragt nach und bleibt auf ihrer Seite.', 600, null, 'easy', 'none', '{}', 2),
  ('Tauschen', 'Gleiche Regel: kein Rat, außer jemand bittet darum.', 600, null, 'easy', 'none', '{}', 3)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'abend-zu-zweit';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('wochen-checkin', 'routine', 'Wochengespräch zu zweit', 'Gutes zuerst, dann genau ein Thema. Immer am selben Tag.', 'heart', 'Partner', 'Im Gespräch bleiben', 'weekly'::public.recurrence, '{7}'::smallint[], 'medium'::public.difficulty, 37, 142, 'Kleine Dinge stauen sich, bis es kracht.', 'Der Ablauf stammt vom Gottman Institute. Fünf Wertschätzungen am Anfang machen es leichter, danach über Schwieriges zu sprechen.', 'Je zwei Wertschätzungen und die Schlussfrage.', '[{"label": "Gottman Institute, State of the Union", "url": "https://www.gottman.com/blog/how-to-have-a-state-of-the-union-meeting/"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'wochen-checkin');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Fünf Dinge pro Person', 'Was hat die andere Person diese Woche getan, das dir gutgetan hat? Konkret: „Du hast am Dienstag die Kinder übernommen.“', null, 480, 'easy', 'none', '{}', 1),
  ('Was lief gut bei uns', 'Was wollt ihr beibehalten?', null, 300, 'easy', 'none', '{}', 2),
  ('Ein Thema', '„Ich fühle mich …, wenn …, und ich brauche …“. Die andere Person fasst zusammen, bevor sie antwortet.', null, 1200, 'easy', 'none', '{}', 3),
  ('Schlussfrage', '„Was kann ich nächste Woche tun, damit du dich geliebt fühlst?“ Beide antworten mit einer Sache.', null, 180, 'easy', 'none', '{}', 4),
  ('Eintragen', 'Die eine Sache kommt in den Kalender.', null, 60, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'wochen-checkin';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('sechsunddreissig', 'routine', '36 Fragen zu zweit', 'Drei Runden, die langsam persönlicher werden. Etwa 45 Minuten, ohne Handy.', 'message-circle-heart', 'Partner', 'Im Gespräch bleiben', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, 49, 143, 'Ihr wollt euch neu kennenlernen, frisch verliebt oder nach zwanzig Jahren. Geht auch mit Freund*innen.', 'In einer Studie von 1997 fühlten sich Fremde nach solchen Fragen einander näher als nach Smalltalk. Wichtig ist, dass beide abwechselnd antworten und es Stufe für Stufe persönlicher wird.', 'Eine Runde mit drei Fragen.', '[{"label": "Greater Good Science Center, 36 Fragen", "url": "https://ggia.berkeley.edu/practice/36_questions_for_increasing_closeness"}]'::jsonb, null, '2026-12-24'::date, 'Die „36 Fragen zum Verlieben“ gingen um die ganze Welt.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'sechsunddreissig');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Ort ohne Ablenkung', 'Handys in einen anderen Raum, etwas zu trinken auf den Tisch.', null, 120, 'easy', 'none', '{}', 1),
  ('Runde 1: leicht', 'Zum Beispiel: Wen würdest du gern zum Essen einladen? Wie sähe ein perfekter Tag aus? Abwechselnd antworten.', 900, null, 'easy', 'none', '{}', 2),
  ('Runde 2: persönlicher', 'Zum Beispiel: Welche Erinnerung ist dir am liebsten? Was bedeutet dir Freundschaft?', 900, null, 'easy', 'none', '{}', 3),
  ('Runde 3: nah', 'Zum Beispiel: Wann hast du zuletzt geweint? Was schätzt du an mir, das du selten sagst?', 900, null, 'easy', 'none', '{}', 4),
  ('Still nachklingen', 'Zwei Minuten ansehen oder Hand halten, ohne zu reden.', 120, null, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'sechsunddreissig';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('streit-klaeren', 'routine', 'Nach einem Streit', 'Zwanzig Minuten, wenn sich beide beruhigt haben. Es geht ums Verstehen, nicht ums Gewinnen.', 'handshake', 'Partner', 'Im Gespräch bleiben', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, 20, 144, 'Der Streit ist vorbei, aber etwas hängt noch in der Luft. Bei Angst oder Gewalt hilft das Hilfetelefon unter 116 016, rund um die Uhr und kostenlos.', 'Beide erzählen nacheinander, ohne Zwischenruf. Wer zuhört, fasst zuerst zusammen. Das klingt steif und verhindert genau deshalb die zweite Runde.', 'Jede*r sagt einen Satz: „Mein Anteil daran war …“', '[]'::jsonb, 'Angelehnt an Gesprächsregeln aus der Paarberatung.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'streit-klaeren');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Prüfen, ob beide bereit sind', 'Puls noch oben? Dann eine Uhrzeit vereinbaren, am selben oder nächsten Tag.', null, 60, 'easy', 'none', '{}', 1),
  ('Person A erzählt', 'Was habe ich erlebt und gefühlt. Sätze mit „ich“, nicht mit „du immer“.', 300, null, 'easy', 'none', '{}', 2),
  ('Person B fasst zusammen', '„Bei mir ist angekommen, dass …“ Erst danach wird getauscht.', 120, null, 'easy', 'none', '{}', 3),
  ('Person B erzählt', 'Gleiche Zeit, gleiche Regeln.', 300, null, 'easy', 'none', '{}', 4),
  ('Person A fasst zusammen', 'Nichts richtigstellen.', 120, null, 'easy', 'none', '{}', 5),
  ('Eigenen Anteil nennen', 'Jede Person einen Satz, ohne Aber.', 120, null, 'easy', 'none', '{}', 6),
  ('Eine Sache fürs nächste Mal', 'Zum Beispiel ein Wort, das „Pause“ bedeutet.', 180, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'streit-klaeren';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('paar-rueckblick', 'pack', 'Euer Jahr zu zweit ansehen', 'Ein Abend zwischen den Jahren oder an eurem Jahrestag.', 'calendar', 'Partner', 'Im Gespräch bleiben', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 145, 'Ihr wollt nicht nur in den nächsten Monat stolpern.', 'Erst zurück, dann nach vorn: Wer das Gute gesammelt hat, spricht leichter über das Schwierige. Schriftlich und getrennt, damit niemand nur zustimmt.', null, '[]'::jsonb, 'Angelehnt an Übungen aus Paarseminaren.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'paar-rueckblick');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Abend festlegen', 'Drei Stunden, kein Besuch, etwas Gutes zu essen.', null, null, 'easy', 'none', '{}', 1),
  ('Fotos und Kalender durchgehen', 'Monat für Monat. Pro Monat ein Stichwort auf einen Zettel.', null, null, 'easy', 'none', '{}', 2),
  ('Getrennt aufschreiben', 'Drei schöne Momente, eine schwere Zeit, ein Danke. Zehn Minuten Stille.', null, null, 'easy', 'none', '{}', 3),
  ('Vorlesen', 'Ohne Kommentar, erst am Ende reden.', null, null, 'easy', 'none', '{}', 4),
  ('Drei Dinge fürs nächste Jahr', 'Eins für dich, eins für mich, eins für uns. Daraus gleich den ersten Termin machen.', null, null, 'easy', 'none', '{}', 5),
  ('Zettel aufheben', 'In einen Umschlag mit Jahreszahl. In zehn Jahren ist das ein Schatz.', null, null, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'paar-rueckblick';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('date-abend', 'routine', 'Ein Abend nur für euch', 'Zwei Stunden pro Woche. Eine Person plant, nächste Woche die andere.', 'wine', 'Partner', 'Zeit zu zweit', 'weekly'::public.recurrence, '{6}'::smallint[], 'medium'::public.difficulty, 132, 146, 'Zeit zu zweit bleibt übrig, wenn alles andere fertig ist, also selten.', 'Zwei feste Stunden sind Teil der Gottman-Empfehlung. Fragen, die langsam persönlicher werden, schaffen in Studien spürbar Nähe. Dafür gibt es die 36 Fragen von Arthur Aron.', 'Eine Stunde zu Hause, eine Kerze, drei Fragen.', '[{"label": "Gottman Institute, Sechs Stunden pro Woche", "url": "https://www.gottman.com/blog/6-hours-a-week-to-a-better-relationship/"}, {"label": "Greater Good Science Center, 36 Fragen", "url": "https://ggia.berkeley.edu/practice/36_questions_for_increasing_closeness"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'date-abend');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Wer plant, entscheidet', 'Eine Person wählt und verrät nur, was die andere anziehen soll.', null, 300, 'easy', 'none', '{}', 1),
  ('Handys aus', 'Oder in die Schublade, falls ihr zu Hause seid.', null, null, 'easy', 'none', '{}', 2),
  ('Zeit zu zweit', 'Zwei Stunden. Kinder, Haushalt und Arbeit sind heute kein Thema.', null, 6300, 'easy', 'none', '{}', 3),
  ('Drei Fragen', 'Zum Beispiel: Was möchtest du nächstes Jahr ausprobieren? Wann hast du dich zuletzt stolz gefühlt? Was weiß ich noch nicht über dich?', null, 1200, 'easy', 'none', '{}', 4),
  ('Nächsten Termin festlegen', 'Und wer dann plant.', null, 60, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'date-abend';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('paar-spaziergang', 'routine', 'Sonntagsrunde zu zweit', 'Eine Stunde nebeneinander gehen. Reden wird im Gehen leichter.', 'footprints', 'Partner', 'Zeit zu zweit', 'weekly'::public.recurrence, '{7}'::smallint[], 'easy'::public.difficulty, 60, 147, 'Im Sitzen am Küchentisch wird aus Reden schnell Besprechen.', 'Nebeneinander statt gegenüber nimmt Druck raus, und Pausen fühlen sich nicht peinlich an. Organisation ist auf dem Hinweg erlaubt, auf dem Rückweg nicht.', 'Zwanzig Minuten um den Block.', '[]'::jsonb, 'Bewährte Gewohnheit.', '2026-12-24'::date, 'Spaziergänge zu zweit stehen auf Listen beliebter 30-Tage-Challenges für Paare.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'paar-spaziergang');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Handys bleiben zu Hause', 'Oder eins, lautlos, in der Tasche.', null, 20, 'easy', 'none', '{}', 1),
  ('Hinweg: was ansteht', 'Termine, Einkauf, Schwiegereltern. An der Hälfte ist Schluss damit.', 1500, null, 'easy', 'none', '{}', 2),
  ('Rückweg: alles andere', 'Worauf freust du dich? Was ging dir diese Woche nicht aus dem Kopf?', 1500, null, 'easy', 'none', '{}', 3),
  ('Etwas Warmes trinken', 'Zu Hause oder unterwegs.', null, 600, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'paar-spaziergang';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('kochabend', 'routine', 'Zusammen kochen', 'Ein neues Gericht, zwei Bretter, eine Playlist.', 'chef-hat', 'Partner', 'Zeit zu zweit', 'weekly'::public.recurrence, '{5}'::smallint[], 'easy'::public.difficulty, 81, 148, 'Eine Person kocht immer, die andere schaut aufs Handy.', 'Geteilte Rollen verhindern, dass eine Person dirigiert. Nächste Woche wird getauscht.', 'Zusammen Brot, Käse und Gemüse auf ein Brett legen.', '[]'::jsonb, 'Einfache Paargewohnheit.', '2026-12-24'::date, 'Zusammen kochen steht auf Listen beliebter 30-Tage-Challenges für Paare.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'kochabend');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Rollen verteilen', 'Eine Person Hauptsache, eine Person Beilage und Musik.', null, 60, 'easy', 'none', '{}', 1),
  ('Zusammen schnippeln', 'Erst alles vorbereiten, dann den Herd an.', null, 900, 'easy', 'none', '{}', 2),
  ('Kochen', 'Abschmecken macht die Person, die nicht am Herd steht.', null, 1500, 'easy', 'none', '{}', 3),
  ('Am Tisch essen', 'Mit Kerze, auch an einem Dienstag.', null, 1800, 'easy', 'none', '{}', 4),
  ('Zusammen aufräumen', 'Zehn Minuten, dann ist es für beide vorbei.', 600, null, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'kochabend';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('handyfrei-zu-zweit', 'routine', 'Ein Abend ohne Handys', 'Beide Geräte in die Schublade, von acht bis zum Schlafen.', 'bell-off', 'Partner', 'Zeit zu zweit', 'weekly'::public.recurrence, '{3}'::smallint[], 'easy'::public.difficulty, 67, 149, 'Ihr sitzt zusammen auf dem Sofa und seid beide woanders.', 'Gemeinsam ist es leichter, weil niemand allein aussteigt. Das Notwendige klärt ihr vorher, dann gibt es keinen Grund, doch nachzusehen.', 'Handyfrei beim Abendessen.', '[]'::jsonb, 'Bewährte Vereinbarung.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'handyfrei-zu-zweit');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Letzte Nachrichten beantworten', 'Fünf Minuten, dann ist Annahmeschluss.', 300, null, 'easy', 'none', '{}', 1),
  ('Beide Handys in eine Schublade', 'Klingelton laut, falls Kinder oder Eltern anrufen könnten.', null, 20, 'easy', 'none', '{}', 2),
  ('Etwas mit den Händen', 'Karten, Puzzle, Massage, ein Regal aufhängen. Fernsehen nur, wenn ihr beide denselben Film wollt.', null, 3600, 'easy', 'none', '{}', 3),
  ('Kurz bereden', 'Schön, komisch oder langweilig? Nächste Woche entsprechend ändern.', 120, null, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'handyfrei-zu-zweit';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('fernbeziehung', 'routine', 'Abend auf Distanz', 'Zusammen etwas tun, statt nur zu erzählen, was war.', 'phone', 'Partner', 'Zeit zu zweit', 'weekly'::public.recurrence, '{3,7}'::smallint[], 'easy'::public.difficulty, 77, 150, 'Ihr wohnt in verschiedenen Städten.', 'Nach dem dritten „und wie war dein Tag“ gehen die Themen aus. Eine gemeinsame Tätigkeit schafft neue.', 'Zehn Minuten Sprachnachricht statt Videoanruf.', '[]'::jsonb, 'Erfahrung aus Fernbeziehungen.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'fernbeziehung');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Gleiches Essen oder Getränk', 'Kurz absprechen, dann einschalten.', null, 300, 'easy', 'none', '{}', 1),
  ('Zusammen etwas machen', 'Film gleichzeitig starten, Online-Spiel, dasselbe Rezept kochen, vorlesen.', null, 3600, 'easy', 'none', '{}', 2),
  ('Eine Frage, die nichts mit Alltag zu tun hat', '„Worauf wärst du gern besser vorbereitet?“', 600, null, 'easy', 'none', '{}', 3),
  ('Nächstes Treffen nennen', 'Datum laut aussprechen. Gibt es keins, jetzt eins suchen.', null, 120, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'fernbeziehung';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('zwoelf-dates', 'pack', 'Zwölf Dates in einem Jahr', 'Eins pro Monat, abwechselnd geplant. Die meisten kosten unter 20 Euro.', 'heart', 'Partner', 'Zeit zu zweit', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 151, '„Wir müssten mal wieder“ steht seit Monaten im Raum.', 'Ein Date pro Monat ist wenig genug, dass es stattfindet. Wer plant, entscheidet allein und wird nicht kritisiert.', null, '[]'::jsonb, 'Ideenliste. Tauscht alles aus, was nicht zu euch passt.', '2026-12-24'::date, 'Date-Abende stehen auf Listen beliebter 30-Tage-Challenges für Paare.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'zwoelf-dates');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Zwölf Termine eintragen', 'Heute, alle auf einmal. Verschieben ist erlaubt, streichen nicht.', null, null, 'easy', 'none', '{}', 1),
  ('Januar: Museum mit Wette', 'Jede Person sucht das Bild, das der anderen am besten gefällt. Auflösung im Café.', null, null, 'easy', 'none', '{}', 2),
  ('Februar: Erstes Date nachspielen', 'Gleicher Ort oder gleiche Uhrzeit. Was wusstet ihr da noch nicht?', null, null, 'easy', 'none', '{}', 3),
  ('März: Tauschkurs', 'Jede Person bringt der anderen in 30 Minuten etwas bei.', null, null, 'easy', 'none', '{}', 4),
  ('April: Mit Zug ins Unbekannte', 'Würfeln, wie viele Stationen. Dort eine Stunde bleiben.', null, null, 'easy', 'none', '{}', 5),
  ('Mai: Picknick zum Sonnenaufgang', 'Thermoskanne, Decke. Danach darf man wieder ins Bett.', null, null, 'easy', 'none', '{}', 6),
  ('Juni bis August: draußen', 'Freiluftkino, Tretboot, Sterne schauen. Eins pro Monat.', null, null, 'easy', 'none', '{}', 7),
  ('September: Flohmarkt mit zehn Euro', 'Jede Person kauft ein Geschenk für die andere.', null, null, 'easy', 'none', '{}', 8),
  ('Oktober: Küche eines Landes', 'Bei beiden noch nie gekocht, Musik dazu.', null, null, 'easy', 'none', '{}', 9),
  ('November: Spieleabend mit Einsatz', 'Wer verliert, massiert die Füße.', null, null, 'easy', 'none', '{}', 10),
  ('Dezember: Fotos des Jahres', 'Jede Person wählt zwölf aus, dann vergleicht ihr.', null, null, 'easy', 'none', '{}', 11)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'zwoelf-dates';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('kleine-nachricht', 'routine', 'Eine kleine Nachricht am Tag', 'Eine Minute, ein konkreter Satz. Kein „Hey, wie läuft’s“.', 'message-circle-heart', 'Partner', 'Kleine Gesten', 'daily'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 2, 152, 'Eure Nachrichten bestehen aus Einkaufslisten.', 'Ein konkreter Satz zeigt, dass du etwas bemerkt hast. „Danke fürs Kaffeekochen, ich hab das gebraucht“ trägt weiter als ein Herz.', 'Ein Foto von etwas, das an sie oder ihn erinnert.', '[]'::jsonb, 'Alltagserfahrung vieler Paare.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'kleine-nachricht');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Kurz zurückdenken', 'Was hat dein Gegenüber in den letzten 24 Stunden getan, das dir gutgetan hat?', 30, null, 'easy', 'none', '{}', 1),
  ('Einen Satz schreiben', 'Konkret, ohne Frage und ohne Bitte.', 60, null, 'easy', 'none', '{}', 2),
  ('Abschicken und fertig', 'Keine Antwort nötig. Ein Zettel an der Kaffeemaschine geht genauso.', null, 10, 'easy', 'none', '{}', 3)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'kleine-nachricht';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('jahrestag', 'pack', 'Einen Jahrestag vorbereiten', 'Vier Wochen Vorlauf, damit es nicht die Tankstelle wird.', 'gift', 'Partner', 'Kleine Gesten', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 153, 'Das Datum kommt jedes Jahr und trotzdem plötzlich.', 'Aufmerksamkeit entsteht durch Erinnern, nicht durch den Preis. Deshalb startet der Plan mit einer Liste statt mit einem Laden.', null, '[]'::jsonb, 'Alltagspraxis.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'jahrestag');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Vier Wochen vorher: Erinnerungen sammeln', 'Fünf Momente aus dem letzten Jahr, je ein Satz oder Foto.', null, null, 'easy', 'none', '{}', 1),
  ('Drei Wochen vorher: Form wählen', 'Etwas erleben, etwas Selbstgemachtes oder ein Gegenstand mit Geschichte.', null, null, 'easy', 'none', '{}', 2),
  ('Tisch oder Tickets reservieren', 'An Wochenenden früh. Babysitter gleich mit.', null, null, 'easy', 'none', '{}', 3),
  ('Karte schreiben', 'Drei Sätze: was ich erinnere, was ich an dir mag, worauf ich mich freue.', null, null, 'easy', 'none', '{}', 4),
  ('Am Tag morgens anfangen', 'Zettel im Schuh oder Kaffee ans Bett. Der Abend ist dann schon Zugabe.', null, null, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'jahrestag';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('mental-load', 'pack', 'Haushalt neu aufteilen', 'Erst alles sichtbar machen, auch das Drandenken. Dann ganze Aufgaben übergeben.', 'scale', 'Partner', 'Haushalt fair teilen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 154, 'Eine Person muss immer daran denken, dass etwas gemacht wird.', 'Listen nur über Handgriffe übersehen die Hälfte. Darum zählt hier auch die Planung mit eigener Zeit, wie in der Checkliste der Pronova BKK.', null, '[{"label": "Pronova BKK, Checkliste Mental Load", "url": "https://www.pronovabkk.de/media/pdf-downloads/gesuender-leben/pronova-bkk-checkliste-mental-load.pdf"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'mental-load');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Eine Woche lang alles aufschreiben', 'Jede Person für sich. Auch: Geschenk überlegen, Arzttermin ausmachen, merken, dass Shampoo leer ist.', null, null, 'medium', 'none', '{}', 1),
  ('Listen zusammenlegen und Zeit schätzen', 'Pro Aufgabe zwei Zahlen: Planen und Machen, in Stunden pro Monat.', null, null, 'medium', 'none', '{}', 2),
  ('Streichen und senken', 'Was muss gar nicht sein? Was darf seltener oder weniger perfekt sein?', null, null, 'easy', 'none', '{}', 3),
  ('Aufgaben ganz übergeben', 'Wer „Wäsche“ hat, denkt auch an Waschmittel und Flecken. Kein Erinnern, kein Nachbessern.', null, null, 'hard', 'none', '{}', 4),
  ('Vier Wochen ausprobieren', 'Tragt die Aufgaben in eine gemeinsame Gruppe ein, dann muss niemand fragen.', null, null, 'medium', 'none', '{}', 5),
  ('Bilanz ziehen und tauschen', 'Vergleicht die freie Zeit, nicht nur die Aufgaben. Was nervt, wandert.', null, null, 'medium', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'mental-load';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('fairer-haushalt', 'pack', 'Haushalt zu zweit', 'Fünf Zuständigkeiten statt zwanzig Handgriffe. Jede gehört einer Person ganz.', 'house', 'Partner', 'Haushalt fair teilen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 155, 'Ihr wohnt zusammen und wollt klare Zuständigkeiten.', 'Jede Aufgabe enthält das Drandenken. Der Hinweis beschreibt, wann sie fertig ist, damit ihr dasselbe darunter versteht.', null, '[{"label": "Pronova BKK, Checkliste Mental Load", "url": "https://www.pronovabkk.de/media/pdf-downloads/gesuender-leben/pronova-bkk-checkliste-mental-load.pdf"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'fairer-haushalt');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Essen für die Woche planen und einkaufen', 'Fertig, wenn alles für vier Abendessen da ist, auch Öl und Gewürze.', null, null, 'medium', 'weekly', '{5}', 1),
  ('Wäsche waschen, trocknen, wegräumen', 'Fertig, wenn sie im Schrank liegt.', null, null, 'medium', 'weekly', '{3}', 2),
  ('Bad putzen', 'WC, Waschbecken, Dusche, Boden, Spiegel. Für das WC ein eigener Lappen.', null, null, 'medium', 'weekly', '{6}', 3),
  ('Böden saugen und wischen', 'Auch unter Tisch und Sofa.', null, null, 'medium', 'weekly', '{6}', 4),
  ('Termine, Post und Geschenke im Blick behalten', 'Zwei Wochen vorausschauen: Geburtstage, Arzttermine, Rechnungen, Besuch.', null, null, 'medium', 'weekly', '{1}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'fairer-haushalt';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('zusammenziehen', 'pack', 'Zusammenziehen', 'Die Gespräche vor dem Umzugswagen: Geld, Ordnung, Rückzug und was bei einer Trennung gilt.', 'key', 'Partner', 'Große Schritte', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 156, 'Ihr habt entschieden, dass ihr zusammenziehen wollt.', 'Die meisten Punkte lassen sich vor dem Mietvertrag leichter klären als danach. Der Umzug selbst hat einen eigenen Zielplan.', null, '[{"label": "Stiftung Warentest, Finanztipps fürs Zusammenziehen", "url": "https://www.test.de/Erste-gemeinsame-Wohnung-Finanztipps-fuers-Zusammenziehen-5849387-0/"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'zusammenziehen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Einen normalen Dienstag beschreiben', 'Jede Person für sich: aufstehen, essen, Besuch, Ruhe, Bett. Dann vorlesen. Die Unterschiede sind euer Gesprächsstoff.', null, null, 'easy', 'none', '{}', 1),
  ('Festlegen, wer was zahlt', 'Hälftig oder nach Einkommen? Ein gemeinsames Konto für Miete und Einkauf macht es einfacher.', null, null, 'medium', 'none', '{}', 2),
  ('Mietvertrag entscheiden', 'Beide unterschreiben heißt: gleiche Rechte, aber auch beide haften für die ganze Miete. Zieht jemand zu dir, frag vorher die Vermietung. Ablehnen darf sie in aller Regel nicht.', null, null, 'medium', 'none', '{}', 3),
  ('Möbelliste machen', 'Behalten, verkaufen, einlagern. Notiert, wem was gehört.', null, null, 'medium', 'none', '{}', 4),
  ('Doppelte Verträge auflösen', 'Internet, Strom, Hausrat. Haftpflicht lässt sich teilen, zahlt dann aber keine Schäden untereinander. Rundfunkbeitrag: einmal pro Wohnung.', null, null, 'easy', 'none', '{}', 5),
  ('Rückzugsort festlegen', 'Ein Zimmer, eine Ecke oder ein fester Abend allein.', null, null, 'easy', 'none', '{}', 6),
  ('Haushalt aufteilen', 'Dafür gibt es das Paket „Haushalt zu zweit“.', null, null, 'medium', 'none', '{}', 7),
  ('Nach drei Monaten nachbessern', 'Was funktioniert, was nervt? Eine Änderung pro Person.', null, null, 'easy', 'none', '{}', 8)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'zusammenziehen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('heiraten', 'pack', 'Hochzeit organisieren', 'Rückwärts vom Hochzeitstag: was früh weg ist, was Fristen hat, was warten kann.', 'party-popper', 'Partner', 'Große Schritte', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 157, 'Ihr plant etwa ein Jahr im Voraus und feiert mit Gästen.', 'Orte und Dienstleister sind früh ausgebucht, das Standesamt nimmt die Anmeldung aber erst sechs Monate vorher an. Dieser Widerspruch bestimmt die Reihenfolge.', null, '[{"label": "Stadt München, Anmeldung der Eheschließung", "url": "https://stadt.muenchen.de/service/suche/trauungstermin"}, {"label": "Stadt Nürnberg, Ausweis vor der Hochzeit", "url": "https://www.nuernberg.de/internet/stadtportal/behoerdenwegweiser/dienstleistung/vorzeitig_ausweisdokument_wegen_namensaenderung_durch_heirat_beantragen.html"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'heiraten');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('12 Monate vorher: Gästezahl und Budget festlegen', 'Erst die Zahl, dann der Ort. Jede Person mehr kostet Essen, Getränke und Platz.', null, null, 'medium', 'none', '{}', 1),
  ('12 Monate vorher: Ort und Datum sichern', 'Gleichzeitig beim Standesamt nach einer Vormerkung fragen. Sie ersetzt die Anmeldung nicht.', null, null, 'hard', 'none', '{}', 2),
  ('9 Monate vorher: Essen, Musik und Fotos buchen', 'Angebote schriftlich, mit Regeln für eine Absage.', null, null, 'hard', 'none', '{}', 3),
  ('8 Monate vorher: Unterlagen fürs Standesamt klären', 'Geburtsurkunde, Ausweis, bei früheren Ehen Nachweise über deren Ende. Aus dem Ausland dauert es oft Monate.', null, null, 'medium', 'none', '{}', 4),
  ('6 Monate vorher: Eheschließung anmelden', 'Frühestens sechs Monate vor dem Termin. Sprecht auch über den Namen.', null, null, 'medium', 'none', '{}', 5),
  ('4 Monate vorher: Einladungen verschicken', 'Mit Datum für die Rückmeldung, Frage nach Unverträglichkeiten und Übernachtung.', null, null, 'medium', 'none', '{}', 6),
  ('6 Wochen vorher: Zusagen zählen und Ablauf festlegen', 'Sitzplan, Ablauf mit Uhrzeiten und eine Person, die am Tag Fragen beantwortet. Nicht ihr.', null, null, 'medium', 'none', '{}', 7),
  ('6 Wochen vorher: Neuen Ausweis beantragen', 'Nur bei neuem Namen. Geht ab acht Wochen vorher mit einer Bescheinigung vom Standesamt. Abholen könnt ihr ihn nach der Hochzeit.', null, null, 'easy', 'none', '{}', 8),
  ('1 Woche vorher: Ringe, Papiere und Bargeld bereitlegen', 'Eine Vertrauensperson bekommt die Liste und alle Telefonnummern.', null, null, 'easy', 'none', '{}', 9),
  ('Danach: Namen, Steuerklasse und Verträge anpassen', 'Bank, Arbeitgeber, Krankenkasse, Versicherungen. Einen Wechsel der Steuerklasse müsst ihr beantragen.', null, null, 'medium', 'none', '{}', 10)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'heiraten';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('baby-fristen', 'pack', 'Baby: Anträge und Fristen', 'Was vor der Geburt erledigt sein kann und welche Fristen danach laufen.', 'baby', 'Partner', 'Große Schritte', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 158, 'Ihr erwartet ein Kind. Je früher ihr startet, desto ruhiger wird es.', 'Reihenfolge und Fristen stammen aus den Checklisten des Familienportals des Bundes. Wichtig: Elterngeld gibt es nur für drei Monate rückwirkend.', null, '[{"label": "Familienportal, Checkliste vor der Geburt", "url": "https://familienportal.de/resource/blob/197876/c37bb6faa55cde7bf9a774f9bf960b39/pdf-checkliste-vor-der-geburt-data.pdf"}, {"label": "Familienportal, Checkliste nach der Geburt", "url": "https://familienportal.de/resource/blob/197878/c22af0c8ed44ec6b2e060e0c0d64b87a/pdf-checkliste-nach-der-geburt-data.pdf"}, {"label": "Familienportal, Elternzeit anmelden", "url": "https://familienportal.de/familienportal/familienleistungen/elternzeit/faq/wann-und-wie-muss-ich-elternzeit-beantragen--124810"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'baby-fristen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Hebamme suchen', 'So früh wie möglich, viele sind schnell ausgebucht. Die Kasse zahlt bis acht Wochen nach der Geburt, bei Bedarf länger.', null, null, 'medium', 'none', '{}', 1),
  ('Arbeitgeber informieren', 'Erst dann greift der Mutterschutz am Arbeitsplatz.', null, null, 'easy', 'none', '{}', 2),
  ('Geburtsklinik oder Geburtshaus anmelden', 'Infoabend besuchen. Beliebte Häuser haben begrenzte Plätze.', null, null, 'medium', 'none', '{}', 3),
  ('Kitaplatz vormerken', 'In vielen Städten schon während der Schwangerschaft. Der Anspruch gilt ab dem ersten Geburtstag.', null, null, 'medium', 'none', '{}', 4),
  ('Vaterschaft und Sorgerecht beurkunden', 'Nur wenn ihr nicht verheiratet seid. Geht vor der Geburt bei Jugend- oder Standesamt, Termine sind knapp.', null, null, 'medium', 'none', '{}', 5),
  ('Elternzeit aufteilen und anmelden', 'Spätestens sieben Wochen vor Beginn, eine E-Mail reicht. Für den anderen Elternteil ab Geburt heißt das: sieben Wochen vor dem errechneten Termin.', null, null, 'hard', 'none', '{}', 6),
  ('Elterngeldantrag vorbereiten', 'Einkommensnachweise sammeln und Varianten durchrechnen. Abgeben könnt ihr ihn erst nach der Geburt.', null, null, 'medium', 'none', '{}', 7),
  ('Kinderarztpraxis suchen', 'Die U3 in der vierten bis fünften Lebenswoche ist meist der erste Termin dort.', null, null, 'easy', 'none', '{}', 8),
  ('Geburt beim Standesamt melden', 'Innerhalb einer Woche. Oft übernimmt das die Klinik, fragt nach. Lasst euch mehrere Urkunden geben.', null, null, 'easy', 'none', '{}', 9),
  ('Baby krankenversichern', 'Innerhalb von zwei Monaten, dann gilt der Schutz rückwirkend ab Geburt.', null, null, 'easy', 'none', '{}', 10),
  ('Elterngeld beantragen', 'Innerhalb von drei Monaten, sonst verfällt Geld.', null, null, 'medium', 'none', '{}', 11),
  ('Kindergeld beantragen', 'Innerhalb von sechs Monaten. Oft kommt vorher ein Schreiben der Familienkasse.', null, null, 'easy', 'none', '{}', 12)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'baby-fristen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('reise-zu-zweit', 'pack', 'Eine Reise zu zweit planen', 'Damit ihr euch vor Ort nicht über das Tempo streitet.', 'plane', 'Partner', 'Große Schritte', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 159, 'Ihr reist zum ersten Mal zusammen oder nach langer Zeit wieder ohne Kinder.', 'Die meisten Urlaubskonflikte drehen sich um Budget, Programm und Aufstehen. Die klärt ihr vor dem Buchen.', null, '[]'::jsonb, 'Bewährte Reisepraxis.', '2026-12-24'::date, 'Eine Reise planen steht auf Listen beliebter 30-Tage-Challenges für Paare.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'reise-zu-zweit');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Getrennt drei Wünsche aufschreiben', 'Dann vergleichen. Meist überschneidet sich mehr, als man denkt.', null, null, 'easy', 'none', '{}', 1),
  ('Budget aussprechen', 'Eine Gesamtzahl. Verdient ihr unterschiedlich, auch über die Aufteilung reden.', null, null, 'easy', 'none', '{}', 2),
  ('Tempo klären', 'Wie viele Programmpunkte pro Tag? Wann steht ihr auf? Ein freier Nachmittag pro Person ist kein schlechtes Zeichen.', null, null, 'easy', 'none', '{}', 3),
  ('Ziel und Datum festlegen', 'Einreise, Wetter und Ferienzeiten prüfen.', null, null, 'easy', 'none', '{}', 4),
  ('Buchen und aufteilen', 'Eine Person Anreise, eine Person Unterkunft. Stornofristen in den Kalender.', null, null, 'medium', 'none', '{}', 5),
  ('Je einen Tag planen', 'Überraschung erlaubt. Den Rest lasst ihr offen.', null, null, 'easy', 'none', '{}', 6),
  ('Unterlagen teilen', 'Ausweise, Buchungen und Versicherung auf beiden Handys, auch offline.', null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'reise-zu-zweit';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('gemeinsames-geld', 'pack', 'Geld zu zweit regeln', 'Zwei Abende für ein System, das beide fair finden.', 'scale', 'Partner', 'Große Schritte', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 160, 'Ihr wohnt zusammen oder habt es vor, und jede Rechnung wird einzeln geteilt.', 'Gleich ist nicht immer fair: Bei verschiedenen Einkommen fühlt sich halbe-halbe oft schief an. Ein drittes Konto für Gemeinsames lässt beiden etwas Eigenes.', null, '[]'::jsonb, 'Übliche Modelle aus der Haushaltsberatung. Ersetzt keinen Vertrag.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'gemeinsames-geld');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Jede Person macht ihren Überblick', 'Einkommen, feste Kosten, Schulden, Rücklagen.', null, null, 'easy', 'none', '{}', 1),
  ('Erster Abend: über Geld reden, nicht rechnen', 'Wie war das bei dir zu Hause? Was macht dich nervös? Wofür gibst du gern aus?', null, null, 'easy', 'none', '{}', 2),
  ('Gemeinsame Kosten auflisten', 'Miete, Strom, Essen, Versicherungen, Urlaub, Haustier.', null, null, 'easy', 'none', '{}', 3),
  ('Modell wählen', 'Halbe-halbe, nach Einkommen oder alles zusammen. Beispiel nach Einkommen: 2.000 und 3.000 Euro heißt 40 zu 60.', null, null, 'easy', 'none', '{}', 4),
  ('Gemeinschaftskonto eröffnen', 'Beide überweisen am Monatsanfang ihren Anteil.', null, null, 'easy', 'none', '{}', 5),
  ('Grenze für Absprachen festlegen', 'Ab welchem Betrag fragt ihr einander? Viele nehmen 100 bis 200 Euro.', null, null, 'easy', 'none', '{}', 6),
  ('Absichern', 'Unverheiratet erbt man gesetzlich nichts voneinander. Testament und Vollmachten ansehen.', null, null, 'easy', 'none', '{}', 7),
  ('In sechs Monaten nachjustieren', 'Vor allem nach Jobwechsel oder Elternzeit.', null, null, 'easy', 'none', '{}', 8)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'gemeinsames-geld';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('antrag', 'pack', 'Einen Heiratsantrag planen', 'Sechs Wochen, viele Geheimnisse und ein Plan B für Regen.', 'sparkle', 'Partner', 'Große Schritte', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 161, 'Du bist dir sicher, und ihr habt über Heiraten schon einmal gesprochen.', 'Die Frage sollte überraschen, die Antwort nicht. Der Ort zählt weniger als die zwei Sätze, die nur zu euch passen.', null, '[]'::jsonb, 'Alltagserfahrung.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'antrag');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Vorsichtig nachhören', 'Öffentlich oder allein? Ring selbst aussuchen oder Überraschung? Beste Freund*in weiß oft mehr.', null, null, 'easy', 'none', '{}', 1),
  ('Ringgröße herausfinden', 'Einen getragenen Ring ausleihen und innen messen lassen. Welcher Finger zählt.', null, null, 'easy', 'none', '{}', 2),
  ('Ring bestellen', 'Vier bis sechs Wochen einplanen. Nach Größenänderung und Umtausch fragen.', null, null, 'easy', 'none', '{}', 3),
  ('Ort und Moment wählen', 'Einer, der euch schon etwas bedeutet, schlägt den schicksten Aussichtspunkt.', null, null, 'easy', 'none', '{}', 4),
  ('Zwei Sätze überlegen', 'Warum du, warum jetzt. Nicht auswendig, aber einmal laut gesprochen.', null, null, 'easy', 'none', '{}', 5),
  ('Plan B für Wetter und Verspätung', 'Und das Kästchen passt in die Hosentasche, vorher testen.', null, null, 'easy', 'none', '{}', 6),
  ('Fragen', 'Danach nichts mehr planen. Der Abend gehört euch, die Familie erfährt es morgen.', null, null, 'hard', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'antrag';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('freundes-check', 'routine', 'Zwei Menschen schreiben', 'Fünf Minuten für Leute, von denen du länger nichts gehört hast.', 'message-square', 'Freunde & Familie', 'In Kontakt bleiben', 'weekly'::public.recurrence, '{3}'::smallint[], 'easy'::public.difficulty, 5, 162, 'Du denkst oft an jemanden und meldest dich dann doch nicht.', 'In Experimenten mit über 5.900 Menschen unterschätzten fast alle, wie sehr sich andere über eine Nachricht freuen. Am größten war die Freude, wenn sie unerwartet kam.', 'Eine Person, ein Satz.', '[{"label": "American Psychological Association, Sich melden", "url": "https://www.apa.org/news/press/releases/2022/07/friends-enjoy-being-reached"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'freundes-check');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Nach unten scrollen', 'Mit wem war der letzte Chat vor mehr als zwei Monaten?', null, 60, 'easy', 'none', '{}', 1),
  ('Zwei Nachrichten schicken', 'Kein „Na, wie geht''s?“. Besser ein Anlass: „Bin gerade an unserem alten Café vorbei.“', null, 180, 'easy', 'none', '{}', 2),
  ('Ein Treffen vorschlagen', 'Nur einer Person, mit Tag und Ort: „Donnerstag um sieben bei Luigi?“', null, 60, 'easy', 'none', '{}', 3)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'freundes-check';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('sonntags-anruf', 'routine', 'Der feste Anruf', 'Immer dieselbe Person, immer dieselbe Zeit. Zum Beispiel Eltern oder Großeltern.', 'phone', 'Freunde & Familie', 'In Kontakt bleiben', 'weekly'::public.recurrence, '{7}'::smallint[], 'easy'::public.difficulty, 21, 163, 'Jemand wohnt weit weg und ihr sprecht nur, wenn etwas ist.', 'Mit einer festen Zeit muss niemand überlegen, ob es gerade passt. Die Notiz vom letzten Mal macht aus Smalltalk ein Gespräch.', 'Zehn Minuten beim Spazieren oder Kochen.', '[]'::jsonb, 'Bewährte Gewohnheit. Eine Studie genau dazu haben wir nicht.', '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'sonntags-anruf');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Notiz ansehen', 'Was war letztes Mal offen? Arzttermin, Urlaub, Ärger mit den Nachbarn?', null, 30, 'easy', 'none', '{}', 1),
  ('Anrufen', 'Frag zuerst danach. Dann erzähl etwas, das nicht nur „alles gut“ ist.', null, 1200, 'easy', 'none', '{}', 2),
  ('Zwei Stichworte notieren', 'Wonach fragst du nächstes Mal?', null, 30, 'easy', 'none', '{}', 3)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'sonntags-anruf';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('feste-runde', 'pack', 'Eine feste Runde gründen', 'Spieleabend, Stammtisch oder Laufrunde: einmal organisieren, danach läuft es.', 'users', 'Freunde & Familie', 'In Kontakt bleiben', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 164, 'Treffen scheitern bei euch an der Terminsuche.', 'Ein fester Rhythmus ersetzt die Suche nach einem Termin. Es findet statt, auch wenn jemand fehlt. Das ist der ganze Trick.', null, '[]'::jsonb, 'So funktionieren Stammtische und Vereine seit jeher.', '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'feste-runde');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Anlass und Rhythmus wählen', 'Zum Beispiel jeder erste Donnerstag im Monat, 19 Uhr. Etwas, das auch zu zweit funktioniert.', null, null, 'easy', 'none', '{}', 1),
  ('Vier bis sechs Leute fragen', 'Persönlich, nicht im Gruppenchat. „Ich mache das, bist du beim ersten Mal dabei?“', null, null, 'medium', 'none', '{}', 2),
  ('Ort ohne Aufwand festlegen', 'Eine Kneipe mit Platz oder reihum zu Hause, ohne Essen kochen.', null, null, 'easy', 'none', '{}', 3),
  ('Erstes Treffen machen', 'Am Ende den nächsten Termin nennen, nicht zur Abstimmung stellen.', null, null, 'medium', 'none', '{}', 4),
  ('Dreimal hintereinander stattfinden lassen', 'Auch wenn nur zwei kommen. Nach dem dritten Mal gilt es als fest.', null, null, 'hard', 'none', '{}', 5),
  ('Eine zweite Person einladen, mitzuorganisieren', 'Sonst endet die Runde, wenn du mal keine Lust hast.', null, null, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'feste-runde';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('dankesbrief', 'routine', 'Einen Dankesbrief schreiben', 'Zehn Minuten schreiben, dann vorlesen oder abschicken.', 'pen-line', 'Freunde & Familie', 'In Kontakt bleiben', 'none'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 42, 165, 'Es gibt jemanden, dem du nie richtig gedankt hast.', 'In einer Studie von 2005 machte diese Übung von fünf getesteten die Teilnehmenden nach einem Monat am glücklichsten. Nach sechs Monaten war der Effekt verschwunden, also darf man sie wiederholen.', 'Drei Sätze als Nachricht.', '[{"label": "Greater Good Science Center, Dankesbrief", "url": "https://ggia.berkeley.edu/practice/gratitude_letter"}]'::jsonb, null, '2026-12-24'::date, 'Dankbarkeit gehört zu den beliebtesten Themen für 30-Tage-Challenges.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'dankesbrief');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Person wählen', 'Jemand, den du bald treffen oder anrufen könntest.', 60, null, 'easy', 'none', '{}', 1),
  ('Schreiben', 'Was hat die Person getan, was hat es bei dir verändert, woran merkst du es heute? Rechtschreibung ist egal.', 600, null, 'easy', 'none', '{}', 2),
  ('Laut lesen', 'Einmal für dich. Streich, was nach Glückwunschkarte klingt.', 90, null, 'easy', 'none', '{}', 3),
  ('Überbringen', 'Am schönsten persönlich vorlesen. Per Telefon oder Post geht auch.', null, 1800, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'dankesbrief';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('alte-freundschaft', 'pack', 'Eine alte Freundschaft aufwecken', 'Von „lange nichts gehört“ bis zum Wiedersehen in vier Wochen.', 'phone', 'Freunde & Familie', 'In Kontakt bleiben', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 166, 'Es gab keinen Streit, nur zu viel Leben dazwischen.', 'Die meisten überschätzen, wie seltsam eine Nachricht nach Jahren wirkt. Ein konkreter Anlass macht es beiden leicht, eine lange Entschuldigung macht es schwer.', null, '[]'::jsonb, 'Alltagserfahrung, auch Forschung zu Freundschaften deutet in diese Richtung.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'alte-freundschaft');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Eine Person auswählen', 'Bei wem freust du dich schon beim Gedanken?', null, null, 'easy', 'none', '{}', 1),
  ('Altes Foto oder Lied heraussuchen', 'Das ist dein Anlass.', null, null, 'easy', 'none', '{}', 2),
  ('Kurz schreiben', '„Bin gerade über das Bild gestolpert und musste an dich denken. Wie geht es dir?“ Keine Rechtfertigung.', null, null, 'easy', 'none', '{}', 3),
  ('Eine Woche warten', 'Keine Antwort heißt meistens Alltag. Einmal nachhaken ist in Ordnung, danach loslassen.', null, null, 'easy', 'none', '{}', 4),
  ('Telefonieren', '30 Minuten vereinbaren. Ein Ende macht das Anfangen leichter.', null, null, 'easy', 'none', '{}', 5),
  ('Treffen ausmachen', 'Etwas mit Bewegung oder Essen. Drei Stunden, nicht gleich ein Wochenende.', null, null, 'easy', 'none', '{}', 6),
  ('Nächsten Kontakt notieren', 'In acht Wochen, als Erinnerung nur für dich.', null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'alte-freundschaft';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('unter-leute', 'routine', 'Einmal die Woche unter Leute', 'Ein fester Abend an einem Ort, an dem du immer wieder dieselben Menschen triffst.', 'users', 'Freunde & Familie', 'Neue Leute finden', 'weekly'::public.recurrence, '{3}'::smallint[], 'easy'::public.difficulty, 96, 167, 'Du willst neue Leute kennenlernen, ohne daraus ein Projekt zu machen.', 'In einer US-Studie dauerte es im Schnitt etwa 50 gemeinsame Stunden bis zu einer lockeren Freundschaft und über 200 bis zu einer engen. Bei zwei Stunden pro Woche ist das erste halbe Jahr also normaler Anlauf.', 'Eine Stunde reicht. Kommen zählt.', '[{"label": "University of Kansas, Studie zu Freundschaft und Zeit", "url": "https://news.ku.edu/news/article/2018/03/06/study-reveals-number-hours-it-takes-make-friend"}]'::jsonb, null, '2026-12-25'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'unter-leute');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Hingehen', 'Verein, Chor, Spieletreff, Kurs oder Stammtisch. Hauptsache derselbe Ort wie letzte Woche.', null, 5400, 'easy', 'none', '{}', 1),
  ('Eine Frage stellen', '„Wie bist du hier gelandet?“ passt fast überall.', null, 300, 'easy', 'none', '{}', 2),
  ('Einen Namen notieren', 'Mit Stichwort: „Jana, Hund, zieht um“. Nächste Woche fragst du nach dem Umzug.', null, 60, 'easy', 'none', '{}', 3)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'unter-leute';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('verein-freunde', 'pack', 'Über einen Verein Leute finden', 'Drei Monate vom ersten Besuch bis zu den ersten Verabredungen außerhalb.', 'handshake', 'Freunde & Familie', 'Neue Leute finden', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 168, 'Neu in der Stadt, neue Lebensphase oder einfach Lust auf einen größeren Kreis.', 'Vereine lösen das schwerste Problem: Man sieht sich wieder, ohne es zu planen. Laut einer US-Studie zählt vor allem gemeinsame Freizeit, Arbeitsstunden deutlich weniger. Deshalb gehört das Danach zum Plan.', null, '[{"label": "University of Kansas, Studie zu Freundschaft und Zeit", "url": "https://news.ku.edu/news/article/2018/03/06/study-reveals-number-hours-it-takes-make-friend"}, {"label": "Apotheken Umschau, neue Freunde finden", "url": "https://www.apotheken-umschau.de/gesund-bleiben/psyche/als-erwachsener-neue-freunde-finden-718401.html"}]'::jsonb, null, '2026-12-25'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'verein-freunde');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Verein nach Gesprächszeit aussuchen', 'Volleyball, Chor, Theater, Garten oder Feuerwehr: Dort redet man nebenbei. Beim Bahnenschwimmen eher nicht.', null, null, 'easy', 'none', '{}', 1),
  ('Zwei Vereine zur Probe besuchen', 'Frag vorher, ob es einen Stammtisch oder ein Essen nach dem Training gibt.', null, null, 'medium', 'none', '{}', 2),
  ('Sechs Wochen am selben Tag kommen', 'Immer dieselbe Gruppe. Wer zwischen Terminen springt, bleibt länger fremd.', null, null, 'medium', 'none', '{}', 3),
  ('Eine kleine Aufgabe übernehmen', 'Kuchen, Aufbau, Fahrdienst. Wer mithilft, wird angesprochen.', null, null, 'easy', 'none', '{}', 4),
  ('Beim Danach dabei sein', 'Dreimal mitgehen, auch wenn du nur eine Schorle trinkst.', null, null, 'easy', 'none', '{}', 5),
  ('Zwei Leute außerhalb treffen', 'Mit Tag und Ort fragen: „Samstag auf den Flohmarkt, kommst du mit?“', null, null, 'medium', 'none', '{}', 6),
  ('Entscheiden, ob es dein Verein ist', 'Freust du dich auf den Abend? Wenn nicht, wechsle ohne schlechtes Gewissen.', null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'verein-freunde';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('danach-bleiben', 'routine', 'Nach dem Training noch bleiben', 'Eine halbe Stunde nach Kurs, Probe oder Training. Dort entstehen die Gespräche.', 'coffee', 'Freunde & Familie', 'Neue Leute finden', 'weekly'::public.recurrence, '{4}'::smallint[], 'easy'::public.difficulty, 26, 169, 'Du gehst schon irgendwo regelmäßig hin, kennst aber kaum jemanden.', 'Während des Trainings ist wenig Zeit zum Reden. In der Studie zu Freundschaft und Zeit zählten Stunden, in denen man zusammen herumhängt und Witze macht, besonders viel.', 'Fünf Minuten beim Abbauen helfen.', '[{"label": "University of Kansas, Studie zu Freundschaft und Zeit", "url": "https://news.ku.edu/news/article/2018/03/06/study-reveals-number-hours-it-takes-make-friend"}]'::jsonb, null, '2026-12-25'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'danach-bleiben');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Nicht als Erste*r gehen', 'Jacke langsam anziehen, Handy in der Tasche lassen.', null, 300, 'easy', 'none', '{}', 1),
  ('Dazustellen', '„Hallo“ und eine Frage reichen. Den anderen geht es am Anfang meist genauso.', null, 1200, 'easy', 'none', '{}', 2),
  ('Nächstes Mal ankündigen', '„Bis Donnerstag“ macht aus Zufall eine Verabredung.', null, 30, 'easy', 'none', '{}', 3)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'danach-bleiben';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('jemanden-einladen', 'routine', 'Eine Einladung pro Woche', 'Jede Woche fragst du einen Menschen, ob er bei etwas mitkommt, das du ohnehin machst.', 'message-square', 'Freunde & Familie', 'Neue Leute finden', 'weekly'::public.recurrence, '{4}'::smallint[], 'easy'::public.difficulty, 4, 170, 'Du kennst genug Leute vom Sehen, aber daraus wird nie ein Treffen.', 'Fachleute raten, selbst die Initiative zu ergreifen und Treffen fest einzutragen, weil lose Absprachen sich verlaufen. Ein Nein heißt meistens nur, dass der Tag nicht passt.', 'Eine Nachricht mit Tag, Uhrzeit und Ort.', '[{"label": "Apotheken Umschau, neue Freunde finden", "url": "https://www.apotheken-umschau.de/gesund-bleiben/psyche/als-erwachsener-neue-freunde-finden-718401.html"}]'::jsonb, null, '2026-12-25'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'jemanden-einladen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Etwas nehmen, das schon feststeht', 'Markt, Sport, Kino, Hunderunde. Dann findet es auch bei einer Absage statt.', null, 60, 'easy', 'none', '{}', 1),
  ('Eine Person fragen', '„Ich gehe Sonntag um elf auf den Markt, magst du mit?“ Mit Tag, sonst wird es ein Irgendwann.', null, 120, 'easy', 'none', '{}', 2),
  ('Termin eintragen', 'Sofort, für beide sichtbar. Bei einem Nein in drei Wochen noch einmal fragen.', null, 60, 'easy', 'none', '{}', 3)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'jemanden-einladen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('neu-in-der-stadt', 'pack', 'Neu in der Stadt ankommen', 'Die ersten acht Wochen, in denen aus Straßennamen ein paar bekannte Gesichter werden.', 'map', 'Freunde & Familie', 'Neue Leute finden', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 171, 'Umzug für Job, Studium oder Liebe, und abends ist es still.', 'Am Anfang helfen viele kleine Kontakte mehr als die Suche nach dem einen Menschen. Zwei feste Termine pro Woche geben dir Wiederholung, der Rest ist Ausprobieren.', null, '[]'::jsonb, 'Verbreitete Empfehlungen für Zugezogene, unter anderem aus Beratungsstellen und Hochschulen.', '2026-12-25'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'neu-in-der-stadt');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Ein Stammlokal wählen', 'Immer dasselbe Café oder derselbe Marktstand. Nach vier Besuchen wirst du erkannt.', null, null, 'easy', 'none', '{}', 1),
  ('Alle anschreiben, die jemanden dort kennen', '„Kennst du jemanden in Leipzig, den ich mal auf einen Kaffee treffen kann?“', null, null, 'easy', 'none', '{}', 2),
  ('Einen Sport- oder Kursabend belegen', 'Derselbe Tag jede Woche, möglichst nah an der Wohnung.', null, null, 'medium', 'none', '{}', 3),
  ('Ein offenes Treffen besuchen', 'Spieletreff, Sprachcafé, Nachbarschaftshaus. Dorthin kommen viele allein.', null, null, 'medium', 'none', '{}', 4),
  ('Bei den Nachbar*innen klingeln', 'Kurz vorstellen, zwei Minuten. Am besten in der ersten Woche.', null, null, 'easy', 'none', '{}', 5),
  ('Zweiten festen Termin suchen', 'Etwas ganz anderes als der erste, damit du zwei verschiedene Kreise kennenlernst.', null, null, 'easy', 'none', '{}', 6),
  ('Selbst einladen', 'Nach acht Wochen vier Leute zu Pizza. Sie müssen sich nicht kennen.', null, null, 'medium', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'neu-in-der-stadt';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('spieletreff', 'pack', 'Zu einem offenen Spieletreff gehen', 'Brettspiele mit Fremden. Man hat sofort etwas zu tun und muss nicht plaudern können.', 'dices', 'Freunde & Familie', 'Neue Leute finden', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 172, 'Smalltalk liegt dir nicht, Spiele schon.', 'Ein Spiel gibt Rollen, Regeln und Gesprächsstoff vor. Die meisten offenen Treffs finden regelmäßig statt, so siehst du dieselben Leute wieder.', null, '[]'::jsonb, 'Übliche Abläufe offener Spieletreffs in Cafés, Bibliotheken und Gemeindehäusern.', '2026-12-25'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'spieletreff');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Treff in der Nähe finden', 'Such nach „Spieletreff“ und deiner Stadt. Auch Bibliotheken und Spieleläden fragen.', null, null, 'easy', 'none', '{}', 1),
  ('Kurz anmelden', '„Ich komme allein und kenne wenig, passt das?“ Die Antwort sagt dir viel über die Runde.', null, null, 'easy', 'none', '{}', 2),
  ('Ersten Abend mitspielen', 'Pünktlich zum Anfang, da bilden sich die Tische. Sag, dass du Regeln erklärt brauchst.', null, null, 'medium', 'none', '{}', 3),
  ('Noch zweimal hingehen', 'Beim dritten Mal wirst du mit Namen begrüßt.', null, null, 'easy', 'none', '{}', 4),
  ('Ein eigenes Spiel mitbringen', 'Eins, das du in fünf Minuten erklären kannst.', null, null, 'easy', 'none', '{}', 5),
  ('Tischrunde zu dir einladen', 'Drei Leute, ein Abend, ein Spiel, das beim Treff zu lange dauert.', null, null, 'medium', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'spieletreff';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('sprachcafe', 'routine', 'Ins Sprachcafé gehen', 'Ein offener Tisch, an dem Menschen Sprachen üben und nebenbei ins Gespräch kommen.', 'languages', 'Freunde & Familie', 'Neue Leute finden', 'weekly'::public.recurrence, '{2}'::smallint[], 'easy'::public.difficulty, 81, 173, 'Du lernst eine Sprache oder willst mit Deutsch als deiner Stärke helfen.', 'Alle kommen, um zu reden, deshalb musst du niemanden erst ansprechen. Fehler gehören dazu und machen es locker.', 'Eine halbe Stunde zuhören.', '[]'::jsonb, 'Übliche Abläufe in Sprachcafés von Bibliotheken, Vereinen und Hochschulen.', '2026-12-25'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'sprachcafe');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Drei Fragen vorbereiten', 'In der Sprache, die du übst. „Was hat dich hierhergebracht?“ trägt lange.', null, 300, 'easy', 'none', '{}', 1),
  ('Mitreden', 'Die Hälfte der Zeit in deiner, die Hälfte in der anderen Sprache.', null, 4500, 'easy', 'none', '{}', 2),
  ('Fürs nächste Mal verabreden', '„Nächsten Dienstag wieder?“ Schon hast du ein bekanntes Gesicht.', null, 60, 'easy', 'none', '{}', 3)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'sprachcafe';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('mithelfen', 'routine', 'Regelmäßig mithelfen', 'Ein fester Einsatz bei Tafel, Tierheim, Feuerwehr oder im Verein.', 'heart', 'Freunde & Familie', 'Neue Leute finden', 'weekly'::public.recurrence, '{6}'::smallint[], 'medium'::public.difficulty, 122, 174, 'Du hast ein Ehrenamt gefunden oder hilfst schon ab und zu. Noch nichts gefunden? Dann passt „Ein Ehrenamt finden“.', 'Wer zusammen etwas trägt, kocht oder repariert, hat sofort ein Thema. Ein fester Dienst sorgt dafür, dass ihr euch wiederseht.', 'Eine Stunde statt drei, vorher angekündigt.', '[]'::jsonb, 'Alltagserfahrung aus Ehrenamt und Vereinsarbeit.', '2026-12-25'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'mithelfen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Dienst bestätigen', 'Am Vortag kurz melden, dass du kommst.', null, 60, 'easy', 'none', '{}', 1),
  ('Mithelfen', 'Such dir eine Aufgabe zu zweit, dabei redet es sich am besten.', null, 7200, 'easy', 'none', '{}', 2),
  ('Nächsten Einsatz eintragen', 'Direkt vor Ort in den Plan, solange noch passende Zeiten frei sind.', null, 60, 'easy', 'none', '{}', 3)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'mithelfen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('eltern-kennenlernen', 'pack', 'Andere Eltern kennenlernen', 'Vom Nicken an der Kita-Tür zum gemeinsamen Nachmittag auf dem Spielplatz.', 'baby', 'Freunde & Familie', 'Neue Leute finden', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 175, 'Mit Kind hat sich dein Alltag geändert und der alte Freundeskreis hat andere Zeiten.', 'Eltern haben denselben Takt und oft dieselben Fragen. Krabbelgruppe, Babyschwimmen und Spielplatz nennen auch Fachleute als gute Orte für den Anfang.', null, '[{"label": "Apotheken Umschau, neue Freunde finden", "url": "https://www.apotheken-umschau.de/gesund-bleiben/psyche/als-erwachsener-neue-freunde-finden-718401.html"}]'::jsonb, null, '2026-12-25'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'eltern-kennenlernen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Einen festen Termin mit Kind wählen', 'Krabbelgruppe, Turnen, Schwimmen. Familienzentren haben oft kostenlose Angebote.', null, null, 'easy', 'none', '{}', 1),
  ('Viermal hingehen', 'Das erste Mal ist meist Chaos. Ab dem dritten Mal kennst du die Kinder und damit die Eltern.', null, null, 'medium', 'none', '{}', 2),
  ('Nummern austauschen', '„Wir gehen Freitag auf den Spielplatz, soll ich dir schreiben?“', null, null, 'easy', 'none', '{}', 3),
  ('Zu zweit verabreden', 'Spielplatz mit Kaffee, höchstens zwei Stunden, vor dem Mittagsschlaf fertig.', null, null, 'easy', 'none', '{}', 4),
  ('Einmal ohne Kinder treffen', 'Mit Verabredung für einen Abend. Regel: Mindestens die halbe Zeit geht es nicht um Schlaf.', null, null, 'medium', 'none', '{}', 5),
  ('Gegenseitig aufpassen', 'Ein Nachmittag im Monat im Wechsel. Vorher Allergien, Notfallnummer und Abholzeit klären.', null, null, 'medium', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'eltern-kennenlernen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('leute-kennenlernen', 'pack', 'Neue Leute kennenlernen', 'Drei Monate, ein fester Termin pro Woche. Freundschaft braucht Wiederholung.', 'users', 'Freunde & Familie', 'Neue Leute finden', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 176, 'Neue Stadt, neue Lebensphase, oder der alte Kreis hat sich verlaufen.', 'Aus Bekannten werden Freund*innen, wenn man sich oft sieht, ohne sich jedes Mal zu verabreden. Deshalb zählt der wöchentliche Kurs mehr als das eine große Event.', null, '[]'::jsonb, 'Verbreitete Empfehlungen aus der Sozialpsychologie.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'leute-kennenlernen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Drei Interessen aufschreiben', 'Dinge, die du auch allein gern machst.', null, null, 'easy', 'none', '{}', 1),
  ('Zwei wöchentliche Angebote testen', 'Sportverein, Chor, Sprachcafé, Töpfern, Ehrenamt. Hauptsache, dieselben Leute kommen wieder.', null, null, 'easy', 'none', '{}', 2),
  ('Für eins entscheiden und sechsmal hingehen', 'Die ersten drei Male fühlen sich fast immer fremd an.', null, null, 'medium', 'none', '{}', 3),
  ('Namen merken', 'Nach jedem Treffen zwei Namen mit Stichwort ins Handy.', null, null, 'easy', 'none', '{}', 4),
  ('Erste Einladung aussprechen', 'Klein und konkret: „Ich hole mir danach noch was zu essen, kommst du mit?“', null, null, 'medium', 'none', '{}', 5),
  ('Zwei Leute zusammenbringen', 'Wer andere verbindet, ist schnell mittendrin.', null, null, 'easy', 'none', '{}', 6),
  ('Etwas Eigenes anbieten', 'Spieleabend, Suppe, Spaziergang. Fünf einladen, drei kommen.', null, null, 'medium', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'leute-kennenlernen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('nachbarschaft', 'pack', 'Die Nachbarschaft kennenlernen', 'Vom Nicken im Treppenhaus zum geliehenen Akkuschrauber.', 'home', 'Freunde & Familie', 'Neue Leute finden', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 177, 'Du wohnst seit Jahren da und kennst die Namen nur vom Klingelschild.', 'Um einen kleinen Gefallen zu bitten bricht das Eis schneller, als einen anzubieten.', null, '[]'::jsonb, 'Alltagserfahrung aus Hausgemeinschaften.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'nachbarschaft');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Drei Klingelnamen lernen', 'Beim nächsten Treffen mit Namen grüßen.', null, null, 'easy', 'none', '{}', 1),
  ('Um etwas Kleines bitten', 'Ein Ei, eine Leiter, eine Empfehlung für eine Ärztin.', null, null, 'easy', 'none', '{}', 2),
  ('Paket annehmen und kurz reden', 'Zwei Minuten an der Tür reichen.', null, null, 'easy', 'none', '{}', 3),
  ('Aushang machen', '„Sonntag 16 Uhr, Kaffee im Hof, jede*r bringt eine Tasse mit.“', null, null, 'easy', 'none', '{}', 4),
  ('Treffen im Hof oder Flur', 'Eine Stunde. Namensschilder klingen albern und helfen enorm.', null, null, 'medium', 'none', '{}', 5),
  ('Hausgruppe anlegen', 'Mit Regel: Ausleihen, Hilfe, Warnungen. Keine Kettenbriefe.', null, null, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'nachbarschaft';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('ehrenamt', 'pack', 'Ein Ehrenamt finden', 'In vier Wochen von „müsste man mal“ zum ersten Einsatz.', 'heart', 'Freunde & Familie', 'Neue Leute finden', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 178, 'Du hast regelmäßig oder nur ab und zu ein paar Stunden.', 'Die meisten hören auf, weil Aufgabe und Zeit nicht passen, nicht weil ihnen das Thema egal wird. Deshalb klärst du zuerst deinen Rahmen.', null, '[]'::jsonb, 'Verbreitete Empfehlungen von Freiwilligenagenturen.', '2026-12-24'::date, 'Ehrenamt gehört zu den dreißig beliebtesten Hobbys in Deutschland.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'ehrenamt');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Zeit ehrlich festlegen', 'Wie viele Stunden im Monat, welche Tage? Einmalige Einsätze zählen auch.', null, null, 'easy', 'none', '{}', 1),
  ('Mit Menschen, Tieren, Natur oder Papier', 'Was gibt dir Energie, was kostet sie?', null, null, 'easy', 'none', '{}', 2),
  ('Freiwilligenagentur ansprechen', 'Gibt es in den meisten größeren Städten, Beratung kostenlos.', null, null, 'easy', 'none', '{}', 3),
  ('Zwei Orte ansehen', 'Fragen: Wer leitet an? Bin ich versichert? Wie steige ich wieder aus?', null, null, 'easy', 'none', '{}', 4),
  ('Drei Einsätze zur Probe', 'Danach offen sagen, ob es passt.', null, null, 'medium', 'none', '{}', 5),
  ('Rahmen vereinbaren', 'Bei Arbeit mit Kindern brauchst du ein erweitertes Führungszeugnis, fürs Ehrenamt meist kostenlos.', null, null, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'ehrenamt';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('kind-zeit', 'routine', 'Zehn Minuten spielen, das Kind führt', 'Du folgst, kommentierst und fragst nichts. Klingt leicht, ist es am Anfang nicht.', 'baby', 'Freunde & Familie', 'Zeit mit Kindern', 'daily'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 12, 179, 'Für Kinder von etwa zwei bis vier Jahren, gern auch älter. Mit Geschwistern bekommt jedes Kind eigene zehn Minuten.', 'Die US-Gesundheitsbehörde CDC empfiehlt Eltern täglich 5 bis 15 Minuten, in denen das Kind bestimmt. Beschreiben und loben statt fragen und lenken.', 'Fünf Minuten reichen.', '[{"label": "CDC, Spielzeit, in der das Kind führt", "url": "https://www.cdc.gov/parents/essentials/toddlersandpreschoolers/communication/specialplaytime.html"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'kind-zeit');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Handy in einen anderen Raum', 'Fernseher aus. Sag: „Jetzt ist unsere Zeit. Du bestimmst.“', null, null, 'easy', 'none', '{}', 1),
  ('Mitspielen', 'Beschreib, was du siehst: „Du stellst den roten auf den blauen.“ Lob konkret. Keine Fragen, keine Verbesserungen. Am besten Bausteine, Figuren, Malen.', 600, null, 'easy', 'none', '{}', 2),
  ('Ankündigen und beenden', 'Eine Minute vorher Bescheid geben. Am besten jeden Tag zur selben Zeit.', null, 60, 'easy', 'none', '{}', 3)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'kind-zeit';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('familienrunde', 'routine', 'Familienrunde am Sonntag', 'Eine Viertelstunde am Tisch: Was war schön, was steht an, wer macht was.', 'users', 'Freunde & Familie', 'Zeit mit Kindern', 'weekly'::public.recurrence, '{7}'::smallint[], 'easy'::public.difficulty, 15, 180, 'Mit Kindern ab etwa fünf Jahren. Jede Woche leitet jemand anders.', 'Kinder halten sich eher an Absprachen, die sie mitgetroffen haben. Darum endet die Runde mit einer Sache, die sie entscheiden.', 'Nur Schönes und Termine.', '[]'::jsonb, 'Angelehnt an den Familienrat aus der Erziehungsberatung.', '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'familienrunde');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Schönster Moment', 'Reihum, alle hören zu.', null, 240, 'easy', 'none', '{}', 1),
  ('Woche ansehen', 'Wer hat wann was? Was braucht Vorbereitung?', null, 240, 'easy', 'none', '{}', 2),
  ('Eine Sache klären', 'Höchstens ein Problem. Alle schlagen etwas vor, ihr probiert eine Woche lang eine Lösung.', null, 300, 'easy', 'none', '{}', 3),
  ('Etwas Gemeinsames wählen', 'Heute entscheidet die jüngste Person, nächstes Mal die nächste.', null, 120, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'familienrunde';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('schulwoche', 'pack', 'Die Schulwoche organisieren', 'Fünf kleine Aufgaben, die morgens Hektik sparen. Kinder können mitmachen und eigene übernehmen.', 'calendar-check', 'Freunde & Familie', 'Zeit mit Kindern', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 181, 'Ihr habt ein Schulkind und morgens fehlt immer etwas.', 'Alles, was am Abend erledigt ist, fehlt am Morgen nicht. Ab der zweiten Klasse können Kinder die meisten Aufgaben selbst übernehmen.', null, '[]'::jsonb, 'Typischer Ablauf in Familien mit Schulkindern. Tage an euren Stundenplan anpassen.', '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'schulwoche');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Ranzen packen und Kleidung hinlegen', 'Fertig, wenn alles an der Tür steht. Das Kind packt, du schaust nur drüber.', null, null, 'easy', 'weekly', '{1,2,3,4,7}', 1),
  ('Brotdosen vorbereiten', 'Etwas zum Sattwerden, etwas Frisches, Wasser.', null, null, 'easy', 'weekly', '{1,2,3,4,7}', 2),
  ('Elternpost und Schul-App ansehen', 'Unterschreiben, Geld bereitlegen, Termine eintragen.', null, null, 'easy', 'weekly', '{1,4}', 3),
  ('Sportzeug waschen und wieder einpacken', 'Am Freitag, nicht am Sonntagabend.', null, null, 'easy', 'weekly', '{5}', 4),
  ('Woche besprechen: Tests, Verabredungen, Fahrten', 'Zehn Minuten mit allen, die fahren oder abholen.', null, null, 'easy', 'weekly', '{7}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'schulwoche';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('vorlesen', 'routine', 'Vorlesen vor dem Schlafen', 'Eine Viertelstunde, immer am selben Platz.', 'book-open', 'Freunde & Familie', 'Zeit mit Kindern', 'daily'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 15, 182, 'Kinder ab etwa einem Jahr, nach oben offen. Auch Zehnjährige hören noch gern zu.', 'Gut drei von vier Eltern lesen kleinen Kindern mehrmals pro Woche vor, Tendenz steigend. Die Stiftung Lesen sieht darin eine Grundlage für Sprache. Ihr braucht dafür nur ein Buch und einen festen Zeitpunkt.', 'Eine Seite oder ein Bild anschauen.', '[{"label": "ZDFheute, Vorlesemonitor 2026", "url": "https://www.zdfheute.de/panorama/vorlesen-buch-kinder-vorlesemonitor-2026-100.html"}]'::jsonb, null, '2026-12-24'::date, 'Vorlesen am Abend steht auf Listen beliebter 30-Tage-Challenges für Familien.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'vorlesen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Kind sucht aus', 'Auch zum zwanzigsten Mal dasselbe Buch. Wiederholung mögen Kinder.', null, 60, 'easy', 'none', '{}', 1),
  ('Zusammen hineinsehen', 'Titelbild anschauen: „Was glaubst du, was passiert?“', 60, null, 'easy', 'none', '{}', 2),
  ('Vorlesen', 'Langsamer, als es sich normal anfühlt. Fragen dürfen jederzeit dazwischen.', 720, null, 'easy', 'none', '{}', 3),
  ('Eine Frage zum Schluss', '„Was hättest du gemacht?“ Dann Licht aus.', 60, null, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'vorlesen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('kinder-abend', 'routine', 'Ins Bett ohne Verhandlung', 'Immer dieselbe Reihenfolge, gut eine halbe Stunde.', 'moon', 'Freunde & Familie', 'Zeit mit Kindern', 'daily'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, 33, 183, 'Kinder zwischen etwa zwei und acht, bei denen der Abend jedes Mal neu verhandelt wird.', 'Eine feste Reihenfolge nimmt dir das Antreiben ab: Nicht du sagst, was kommt, sondern der Plan. Bilder an der Wand helfen, solange Kinder noch nicht lesen.', 'Zähne, eine Geschichte, Licht aus.', '[]'::jsonb, 'Bewährte Praxis aus der Elternberatung.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'kinder-abend');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Ankündigen', '„Noch fünf Minuten, dann räumen wir auf.“ Bildschirme sind jetzt schon aus.', 300, null, 'easy', 'none', '{}', 1),
  ('Bad', 'Zähne, Waschen, Toilette. Zwei Schlafanzüge zur Wahl, nicht zehn.', null, 600, 'easy', 'none', '{}', 2),
  ('Kleidung für morgen', 'Das Kind legt sie selbst hin.', null, 120, 'easy', 'none', '{}', 3),
  ('Geschichte im Bett', 'Eine oder zwei, vorher ausmachen.', null, 720, 'easy', 'none', '{}', 4),
  ('Drei Sätze zum Tag', 'Was war schön, was war blöd, worauf freust du dich?', 180, null, 'easy', 'none', '{}', 5),
  ('Licht aus', 'Immer derselbe Satz. Letztes Wasser gab es schon im Bad.', null, 60, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'kinder-abend';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('kochen-mit-kindern', 'routine', 'Kochen mit Kindern', 'Mini-Pizzen, bei denen jedes Kind wirklich etwas tut.', 'pizza', 'Freunde & Familie', 'Zeit mit Kindern', 'weekly'::public.recurrence, '{6}'::smallint[], 'easy'::public.difficulty, 54, 184, 'Kinder ab etwa drei Jahren. Rechne mit Mehl auf dem Boden.', 'Kinder probieren eher, was sie selbst gemacht haben. Fertigteig ist erlaubt, denn es geht um das Belegen, nicht um das Kneten.', 'Obstspieße.', '[]'::jsonb, 'Bewährte Familienpraxis. Heißes und Scharfes bleibt bei Erwachsenen.', '2026-12-24'::date, 'Zusammen kochen steht auf Listen beliebter 30-Tage-Challenges für Familien.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'kochen-mit-kindern');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Hände waschen, Schürzen an', 'Stabiler Hocker an die Arbeitsplatte.', null, 180, 'easy', 'none', '{}', 1),
  ('Aufgaben verteilen', 'Ab 3: waschen, zupfen, rühren. Ab 5: mit kleinem Messer Weiches schneiden. Ab 8: mehr nach Übung.', null, 60, 'easy', 'none', '{}', 2),
  ('Teig ausstechen', 'Mit einer Schüssel, so groß wie eine Hand.', null, 480, 'easy', 'none', '{}', 3),
  ('Belegen', 'Schälchen mit fünf Sachen. Jedes Kind muss eine neue Zutat riechen, essen muss es sie nicht.', null, 600, 'easy', 'none', '{}', 4),
  ('Backen', '220 Grad, etwa zwölf Minuten. In der Zeit räumen alle zusammen auf.', null, 720, 'easy', 'none', '{}', 5),
  ('Zusammen essen', 'Das Kind stellt seine Pizza vor.', null, 1200, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'kochen-mit-kindern';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('kinder-bewegung', 'routine', 'Toben im Wohnzimmer', 'Zwanzig Minuten Sport mit Kindern, ohne Geräte und ohne Gewinner.', 'flame', 'Freunde & Familie', 'Zeit mit Kindern', 'weekly'::public.recurrence, '{1,3}'::smallint[], 'easy'::public.difficulty, 21, 185, 'Es regnet, und die Energie muss irgendwohin.', 'Kurze Spiele mit klarem Ende halten die Aufmerksamkeit. Zum Schluss wird es ruhig, sonst geht die Party beim Abendessen weiter.', 'Tierlauf und Stopptanz.', '[]'::jsonb, 'Klassische Spiele aus dem Kinderturnen.', '2026-12-24'::date, 'Sportstunden für Kinder stehen unter den meistgesehenen Workouts auf YouTube.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'kinder-bewegung');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Platz schaffen', 'Tisch zur Seite, Socken aus, damit niemand rutscht.', null, 120, 'easy', 'none', '{}', 1),
  ('Tierlauf', 'Bär, Frosch, Krebs, Känguru. Einmal quer durchs Zimmer, das Kind bestimmt das nächste Tier.', 240, null, 'easy', 'none', '{}', 2),
  ('Der Boden ist Lava', 'Kissen und Decken als Inseln.', 300, null, 'easy', 'none', '{}', 3),
  ('Stopptanz', 'Wer sich bewegt, macht eine Kniebeuge und bleibt dabei.', 240, null, 'easy', 'none', '{}', 4),
  ('Balancieren', 'Über ein Klebeband auf dem Boden, dann rückwärts, dann mit Kuscheltier auf dem Kopf.', 180, null, 'easy', 'none', '{}', 5),
  ('Pizza backen', 'Kind liegt auf dem Bauch, du knetest und belegst seinen Rücken.', 180, null, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'kinder-bewegung';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('regentag', 'routine', 'Regentag mit Kindern', 'Ein Nachmittag in vier Abschnitten, alles mit Sachen aus dem Haushalt.', 'palette', 'Freunde & Familie', 'Zeit mit Kindern', 'none'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 125, 186, '14 Uhr, Dauerregen, erste Frage nach dem Tablet.', 'Der Wechsel aus Bauen, Raus, Ruhe und Basteln trägt länger als eine große Aktion.', 'Höhle bauen.', '[]'::jsonb, 'Bewährte Ideen aus vielen Familien.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'regentag');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Höhle bauen', 'Decken, Stühle, Wäscheklammern. Taschenlampe und Snack hinein.', null, 2400, 'easy', 'none', '{}', 1),
  ('In den Regen', 'Gummistiefel, Pfützen, 20 Minuten. Danach fühlt sich drinnen wieder gut an.', null, 1500, 'easy', 'none', '{}', 2),
  ('Ruhe in der Höhle', 'Hörspiel oder Bücher.', null, 1800, 'easy', 'none', '{}', 3),
  ('Schatzsuche', 'Fünf Zettel mit Rätseln, jeder führt zum nächsten. Am Ende wartet Kakao.', null, 1800, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'regentag';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('einschulung', 'pack', 'Schulanfang vorbereiten', 'Vom Ranzen bis zur zweiten Schulwoche.', 'graduation-cap', 'Freunde & Familie', 'Zeit mit Kindern', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 187, 'Dein Kind kommt im Sommer in die erste Klasse.', 'Lesen muss noch niemand können. Selbst anziehen, den Weg kennen und eine Weile ohne euch zurechtkommen hilft am ersten Tag mehr.', null, '[]'::jsonb, 'Verbreitete Empfehlungen von Schulen und Kitas. Fristen für die Anmeldung setzt dein Bundesland.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'einschulung');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Betreuung nach der Schule klären', 'Hort und Ganztag haben oft Fristen im Frühjahr.', null, null, 'easy', 'none', '{}', 1),
  ('Ranzen aussuchen', 'Mit Kind und etwas Gewicht drin probieren. Breite Gurte, reflektierende Flächen.', null, null, 'easy', 'none', '{}', 2),
  ('Materialliste abwarten', 'Erst kaufen, wenn die Schule sie schickt. Namen auf jeden Stift.', null, null, 'easy', 'none', '{}', 3),
  ('Schulweg fünfmal gehen', 'Zur echten Uhrzeit. Das Kind führt und erklärt dir, wo es schaut.', null, null, 'easy', 'none', '{}', 4),
  ('Zeiten umstellen', 'Zwei Wochen vorher Schlafen und Aufstehen schrittweise vorziehen.', null, null, 'easy', 'none', '{}', 5),
  ('Schultüte füllen', 'Buntstifte, Trinkflasche, ein kleines Spiel. Leicht genug zum Tragen.', null, null, 'easy', 'none', '{}', 6),
  ('Einschulungstag', 'Wenig Programm, frühes Ende.', null, null, 'medium', 'none', '{}', 7),
  ('Zwei ruhige Wochen', 'Keine neuen Hobbys. Müde und gereizt ist jetzt normal.', null, null, 'easy', 'none', '{}', 8)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'einschulung';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('essen-einladen', 'pack', 'Sechs Leute zum Essen einladen', 'Ein Essen, das am Vortag fertig ist, damit du abends am Tisch sitzt.', 'utensils', 'Freunde & Familie', 'Zusammen feiern', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 188, 'Du würdest gern öfter einladen, aber der Aufwand schreckt dich ab.', 'Schmorgerichte, Chili und Curry schmecken aufgewärmt mindestens so gut. Alles, was am Abend selbst noch in der Pfanne liegt, hält dich vom Tisch fern.', null, '[{"label": "Bundesinstitut für Risikobewertung, Vorkochen", "url": "https://www.bfr.bund.de/fragen-und-antworten/thema/vorkochen-fuer-mehrere-tage/"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'essen-einladen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('3 Wochen vorher: Zwei Termine anbieten und einladen', 'Fünf Leute plus du. Gleich nach Allergien fragen und wer kein Fleisch isst.', null, null, 'easy', 'none', '{}', 1),
  ('1 Woche vorher: Gericht wählen', 'Eins, das du schon gekocht hast. Dazu Brot und Salat, Nachtisch bringt jemand mit.', null, null, 'easy', 'none', '{}', 2),
  ('2 Tage vorher: Einkaufen', 'Pro Person etwa 150 Gramm Hülsenfrüchte oder Fleisch, 250 Gramm Gemüse. Getränke und Eis nicht vergessen.', null, null, 'medium', 'none', '{}', 3),
  ('1 Tag vorher: Kochen und kühlen', 'In flache Behälter umfüllen, damit es schnell abkühlt. Dann in den Kühlschrank.', null, null, 'medium', 'none', '{}', 4),
  ('Am Tag: Bad, Tisch, Platz für Jacken', 'Mehr sieht niemand. Eine Stunde vorher bist du fertig.', null, null, 'easy', 'none', '{}', 5),
  ('Am Abend: Aufwärmen und hinsetzen', 'Langsam erhitzen, bis alles durch und durch heiß ist. Abwasch ist morgen.', null, null, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'essen-einladen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('kindergeburtstag', 'pack', 'Kindergeburtstag feiern', 'Von der Gästeliste bis zum Abholen, für Kinder von etwa vier bis zehn.', 'gift', 'Freunde & Familie', 'Zusammen feiern', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 189, 'Ihr feiert zu Hause, im Park oder an einem gebuchten Ort.', 'Kleine Gruppen und eine kurze Feier sind der größte Hebel. Faustregel: so viele Gäste, wie das Kind alt wird, höchstens zwei mehr.', null, '[{"label": "Familienleben.ch, Zeitplan Kindergeburtstag", "url": "https://www.familienleben.ch/freizeit/kindergeburtstag/kindergeburtstag-planen-zeitplan-und-checklisten-9827"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'kindergeburtstag');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('8 Wochen vorher: Ort und Gästezahl festlegen', 'Alter des Kindes plus höchstens zwei. Gebuchte Orte sind am Wochenende früh weg.', null, null, 'easy', 'none', '{}', 1),
  ('4 Wochen vorher: Einladungen verteilen', 'Mit Anfang und Ende. Nach Allergien, Telefonnummer und Abholung fragen.', null, null, 'easy', 'none', '{}', 2),
  ('3 Wochen vorher: Ablauf planen', 'Bis sechs Jahre etwa zwei Stunden, bis zehn höchstens drei. Bewegung, dann Höhepunkt, dann Essen, dann etwas Ruhiges.', null, null, 'medium', 'none', '{}', 3),
  ('2 Wochen vorher: Zweite erwachsene Person finden', 'Eine Person macht Programm, eine ist für Tränen, Toilette und Türklingel da.', null, null, 'easy', 'none', '{}', 4),
  ('1 Woche vorher: Einkaufen und Material packen', 'Preise, Pflaster, Müllbeutel. Bei Feiern draußen jetzt den Plan für Regen festlegen.', null, null, 'medium', 'none', '{}', 5),
  ('Am Vortag: Kuchen backen und Spiele aufbauen', 'Halte ein Spiel mehr bereit, als du brauchst.', null, null, 'medium', 'none', '{}', 6),
  ('Am Tag: Feiern', 'Kinder brauchen zehn Minuten zum Ankommen. Etwas hinlegen, das alle sofort machen können.', null, null, 'medium', 'none', '{}', 7),
  ('Danach: Bedanken und drei Notizen fürs nächste Jahr', 'Was war der Hit, was fiel durch, wie viele waren gut?', null, null, 'easy', 'none', '{}', 8)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'kindergeburtstag';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('spieleabend', 'routine', 'Spieleabend', 'Rund zwei Stunden, ein Spiel, das alle in zehn Minuten verstehen.', 'dices', 'Freunde & Familie', 'Zusammen feiern', 'weekly'::public.recurrence, '{5}'::smallint[], 'easy'::public.difficulty, 107, 190, 'Ihr seht euch und landet doch nur vor dem Fernseher.', 'Mit einem kurzen Spiel zum Aufwärmen warten Pünktliche nicht auf Verspätete. Danach reicht ein längeres, mehr schafft fast niemand.', 'Ein Kartenspiel, eine halbe Stunde.', '[]'::jsonb, 'Bewährte Gastgeberpraxis.', '2026-12-24'::date, 'Spieleabende stehen auf Listen beliebter 30-Tage-Challenges für Familien.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'spieleabend');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Spiel auswählen', 'Personenzahl und Dauer stehen auf der Schachtel. Regeln vorher selbst lesen.', null, 600, 'easy', 'none', '{}', 1),
  ('Tisch frei machen', 'Snacks, die nicht fetten: Brezeln und Weintrauben statt Chips.', null, 300, 'easy', 'none', '{}', 2),
  ('Aufwärmspiel', 'Zehn bis fünfzehn Minuten, Einstieg jederzeit möglich.', null, 900, 'easy', 'none', '{}', 3),
  ('Hauptspiel', 'Regeln in fünf Minuten erklären, Rest beim Spielen.', null, 4500, 'easy', 'none', '{}', 4),
  ('Nächsten Termin finden', 'Wer gewonnen hat, sucht das nächste Spiel aus.', null, 120, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'spieleabend';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('weihnachten', 'pack', 'Weihnachten ohne Endspurt', 'Von Anfang November bis zum ersten Feiertag, mit verteilten Rollen.', 'gift', 'Freunde & Familie', 'Zusammen feiern', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 191, 'Jedes Jahr bleibt alles an einer Person hängen.', 'Der Streit entsteht selten an Heiligabend, sondern in den Wochen davor. Wer wann wo feiert, wird deshalb zuerst geklärt.', null, '[]'::jsonb, 'Bewährte Familienpraxis.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'weihnachten');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Anfang November: klären, wer wann wo feiert', 'Alle Familien auf einmal fragen. Ein Nein ist im November leichter als im Dezember.', null, null, 'easy', 'none', '{}', 1),
  ('Geschenkeliste mit Budget', 'Wichteln unter Erwachsenen vorschlagen.', null, null, 'easy', 'none', '{}', 2),
  ('Aufgaben aufteilen', 'Baum, Essen, Geschenke, Karten, Deko. Jede Aufgabe hat einen Namen.', null, null, 'easy', 'none', '{}', 3),
  ('Bis zum zweiten Advent: Geschenke bestellen', 'Pakete ins Ausland müssen Anfang Dezember raus.', null, null, 'easy', 'none', '{}', 4),
  ('Essen festlegen', 'Ein Gericht, das man am Vortag vorbereiten kann. Allergien und Vegetarier*innen abfragen.', null, null, 'easy', 'none', '{}', 5),
  ('Einen Abend nur für euch', 'Plätzchen, Film, Markt. Fest im Kalender, sonst fällt er aus.', null, null, 'easy', 'none', '{}', 6),
  ('22. Dezember: letzter Einkauf', 'Früh am Morgen. Klebeband, Batterien und Backpapier nicht vergessen.', null, null, 'easy', 'none', '{}', 7),
  ('23. Dezember: vorkochen und einpacken', 'Mit Musik, zusammen.', null, null, 'easy', 'none', '{}', 8),
  ('Heiligabend', 'Kinder früh essen lassen. Es muss nicht alles an einem Abend stattfinden.', null, null, 'easy', 'none', '{}', 9)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'weihnachten';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('silvester', 'pack', 'Silvester zu Hause feiern', 'Zwei Wochen Vorlauf für einen Abend, an dem du selbst mitfeierst.', 'wine', 'Freunde & Familie', 'Zusammen feiern', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 192, 'Du hast Platz für sechs bis fünfzehn Leute.', 'Zwischen neun und Mitternacht zieht es sich. Eine Aktion pro Stunde trägt den Abend, ohne dass es nach Programm aussieht.', null, '[]'::jsonb, 'Bewährte Gastgeberpraxis.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'silvester');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Zwei Wochen vorher einladen', 'Mit Beginn und der Frage, wer übernachtet.', null, null, 'easy', 'none', '{}', 1),
  ('Essen verteilen', 'Raclette, Fondue oder Chili. Jede Person bringt eine Sache, du führst die Liste.', null, null, 'easy', 'none', '{}', 2),
  ('Eine Aktion pro Stunde überlegen', '21 Uhr Rückblick-Quiz mit Fotos, 22 Uhr Spiel, 23 Uhr Zettel an euch selbst fürs nächste Jahr.', null, null, 'easy', 'none', '{}', 3),
  ('Getränke rechnen', 'Pro Person ein Liter Wasser und genug Alkoholfreies, auch zum Anstoßen.', null, null, 'easy', 'none', '{}', 4),
  ('Nachbarn Bescheid sagen', 'Zettel im Flur mit deiner Nummer.', null, null, 'easy', 'none', '{}', 5),
  ('Draußen Platz prüfen', 'Verbotszonen für Feuerwerk ansehen. Wunderkerzen und Musik reichen vielen.', null, null, 'easy', 'none', '{}', 6),
  ('Neujahr: gemeinsam aufräumen', 'Wer übernachtet, spült. Danach Spaziergang.', null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'silvester';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('runder-geburtstag', 'pack', 'Einen runden Geburtstag feiern', 'Drei Monate für ein Fest mit dreißig bis achtzig Leuten.', 'party-popper', 'Freunde & Familie', 'Zusammen feiern', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 193, 'Dein eigener oder der von jemandem, den du überraschen willst.', 'Gästezahl und Ort bestimmen fast alles andere, vor allem den Preis. Deshalb stehen sie vorne.', null, '[]'::jsonb, 'Bewährte Praxis bei Familienfesten.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'runder-geburtstag');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Gästeliste und Budget', 'Zuerst die Zahl, dann der Ort. Essen und Trinken machen meist über die Hälfte der Kosten aus.', null, null, 'easy', 'none', '{}', 1),
  ('Drei Monate vorher: Ort reservieren', 'Vereinsheim, Gaststätte, Garten mit Zelt. Nach Stühlen, Küche und Ende der Musik fragen.', null, null, 'easy', 'none', '{}', 2),
  ('Zehn Wochen vorher: einladen', 'Mit Antwortfrist, Übernachtungstipps und Hinweis auf Allergien.', null, null, 'easy', 'none', '{}', 3),
  ('Sechs Wochen vorher: Essen und Musik', 'Buffet statt Menü ist entspannter. Playlist von mehreren Leuten füllen lassen.', null, null, 'medium', 'none', '{}', 4),
  ('Eine Überraschung planen', 'Fotowand nach Jahrzehnten oder Buch, in das jede Person eine Seite schreibt.', null, null, 'easy', 'none', '{}', 5),
  ('Zwei Wochen vorher: Ablauf', 'Nicht mehr als drei Reden. Eine Person hält die Uhr im Blick, nicht das Geburtstagskind.', null, null, 'easy', 'none', '{}', 6),
  ('Eine Woche vorher: Endzahl melden', 'Und Helfer*innen für Aufbau und Abbau einteilen.', null, null, 'easy', 'none', '{}', 7),
  ('Der Tag selbst', 'Zwei Stunden Puffer nach dem Aufbau. Duschen, essen, dann erst Gäste.', null, null, 'medium', 'none', '{}', 8)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'runder-geburtstag';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('hochzeitsrede', 'pack', 'Eine Rede für ein Fest schreiben', 'Hochzeit, Geburtstag, Abschied: vier Minuten, die hängen bleiben.', 'pen-line', 'Freunde & Familie', 'Zusammen feiern', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 194, 'Du bist Trauzeug*in, Kind oder Freund*in und hast noch nie eine gehalten.', 'Eine Geschichte schlägt zehn Eigenschaften. Vier Minuten sind etwa 500 Wörter, länger hört nach dem Hauptgang kaum jemand zu.', null, '[]'::jsonb, 'Übliche Praxis im Redenschreiben.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'hochzeitsrede');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Zehn Erinnerungen sammeln', 'Auch Kleinigkeiten. Frag zwei andere nach ihrer liebsten.', null, null, 'easy', 'none', '{}', 1),
  ('Eine Geschichte auswählen', 'Sie zeigt, wie die Person ist. Test: Würde die Oma auch lachen?', null, null, 'easy', 'none', '{}', 2),
  ('Gerüst schreiben', 'Wer bin ich, die Geschichte, was sie zeigt, Wunsch, Glas heben.', null, null, 'easy', 'none', '{}', 3),
  ('Ausschreiben', 'So, wie du sprichst. Keine Ex-Partner*innen, keine Insider ohne Erklärung.', null, null, 'medium', 'none', '{}', 4),
  ('Dreimal laut üben', 'Mit Stoppuhr. Was beim dritten Mal holpert, streichen.', null, null, 'easy', 'none', '{}', 5),
  ('Auf Karten übertragen', 'Stichworte groß, durchnummeriert. Handy ist nur die Reserve.', null, null, 'easy', 'none', '{}', 6),
  ('Halten', 'Vorher einen Schluck Wasser, eine Person im Raum ansehen, langsam anfangen.', null, null, 'hard', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'hochzeitsrede';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('junggesellenabschied', 'pack', 'Junggesell*innenabschied planen', 'Ein Tag, den die Hauptperson wirklich mag. Drei Monate Vorlauf.', 'party-popper', 'Freunde & Familie', 'Zusammen feiern', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 195, 'Du bist Trauzeug*in und sitzt mit neun Leuten in einem Chat.', 'Die Hauptperson sagt, was sie nicht will, du entscheidest den Rest. Das Budget fragst du anonym ab, weil in der Gruppe niemand „zu teuer“ sagt.', null, '[]'::jsonb, 'Bewährte Praxis.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'junggesellenabschied');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Drei Grenzen erfragen', 'Was auf keinen Fall? Verkleiden, Alkohol, Öffentlichkeit, bestimmte Leute.', null, null, 'easy', 'none', '{}', 1),
  ('Budget anonym abfragen', 'Kurze Umfrage. Der niedrigste Wert zählt, nicht der Durchschnitt.', null, null, 'easy', 'none', '{}', 2),
  ('Datum festlegen', 'Vier bis acht Wochen vor der Hochzeit, nie am Wochenende davor.', null, null, 'easy', 'none', '{}', 3),
  ('Programm wählen', 'Eine Aktivität, ein gutes Essen, ein offener Abend. Mehr passt nicht.', null, null, 'easy', 'none', '{}', 4),
  ('Buchen und Geld einsammeln', 'Erst überweisen lassen, dann buchen. Anteil der Hauptperson umlegen.', null, null, 'medium', 'none', '{}', 5),
  ('Aufgaben verteilen', 'Anreise, Musik, Fotos, Snacks. Du machst nicht alles.', null, null, 'easy', 'none', '{}', 6),
  ('Der Tag', 'Wasser und Pflaster einpacken. Heimweg vorher klären.', null, null, 'medium', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'junggesellenabschied';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('familientreffen', 'pack', 'Ein großes Familientreffen', 'Alle Cousins und Tanten an einem Tisch, einmal ohne traurigen Anlass.', 'users', 'Freunde & Familie', 'Zusammen feiern', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 196, '„Wir sehen uns nur noch auf Beerdigungen“ hast du schon zu oft gehört.', 'Ein kleines Team aus jedem Familienzweig verteilt die Arbeit und erreicht auch die, die du kaum kennst.', null, '[]'::jsonb, 'Bewährte Praxis.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'familientreffen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Zwei Verbündete suchen', 'Aus verschiedenen Zweigen der Familie.', null, null, 'easy', 'none', '{}', 1),
  ('Zwei Termine zur Abstimmung', 'Sechs bis neun Monate vorher. Nicht zehn Termine, das wird nie etwas.', null, null, 'easy', 'none', '{}', 2),
  ('Ort in der Mitte finden', 'Ebenerdig, mit Schatten und Spielfläche. An Ältere und Kleinkinder denken.', null, null, 'easy', 'none', '{}', 3),
  ('Kontaktliste anlegen', 'Dabei gleich Stammbaum ergänzen. Wer kennt noch wen?', null, null, 'easy', 'none', '{}', 4),
  ('Einladen und Kosten nennen', 'Betrag pro Erwachsenem, Kinder frei, wer nichts hat, sagt kurz Bescheid.', null, null, 'medium', 'none', '{}', 5),
  ('Alte Fotos mitbringen lassen', 'Namen auf die Rückseite, solange sie jemand weiß.', null, null, 'easy', 'none', '{}', 6),
  ('Namensschilder und Gruppenbild', 'Schild mit „Kind von …“. Das Foto vor dem Essen, danach sind die Ersten weg.', null, null, 'easy', 'none', '{}', 7),
  ('Bilder teilen und nächstes Jahr festlegen', 'In der Woche danach, sonst schläft es wieder ein.', null, null, 'easy', 'none', '{}', 8)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'familientreffen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('familienurlaub', 'pack', 'Familienurlaub planen', 'Vom ersten Wunsch bis zum gepackten Auto, für Kinder von null bis zwölf.', 'car', 'Freunde & Familie', 'Zusammen unterwegs', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 197, 'Alle wollen etwas anderes, und am Ende packt eine Person allein.', 'Weniger Orte, mehr Tage: Kinder erinnern sich an den Pool und das Eis, nicht an die dritte Stadt. Packen wird aufgeteilt, die Liste hebst du für nächstes Jahr auf.', null, '[]'::jsonb, 'Bewährte Familienpraxis.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'familienurlaub');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Jede Person nennt einen Wunsch', 'Auch die Kleinste. Ein Wunsch pro Person kommt sicher vor.', null, null, 'easy', 'none', '{}', 1),
  ('Budget und Zeitraum festlegen', 'Schulferien anderer Bundesländer beachten, sie treiben Preise und Staus.', null, null, 'easy', 'none', '{}', 2),
  ('Ausweise prüfen', 'Kinder brauchen ein eigenes Dokument. Beantragen dauert mehrere Wochen.', null, null, 'easy', 'none', '{}', 3),
  ('Unterkunft buchen', 'Küche, kurzer Weg zum Wasser oder Spielplatz, Stornofrist notieren.', null, null, 'medium', 'none', '{}', 4),
  ('Fahrt planen', 'Alle zwei Stunden Pause. Auf langen Strecken früh los oder mit Zwischenstopp.', null, null, 'easy', 'none', '{}', 5),
  ('Packliste aufteilen', 'Ab sechs packt jedes Kind selbst nach Bilderliste. Du schaust nur drüber.', null, null, 'medium', 'none', '{}', 6),
  ('Reiseapotheke packen', 'Fieber, Durchfall, Sonne, Zecken, Pflaster. Regelmäßige Medikamente ins Handgepäck.', null, null, 'easy', 'none', '{}', 7),
  ('Vor Ort: jeden zweiten Tag nichts planen', 'Das ist der Teil, der sich nach Urlaub anfühlt.', null, null, 'easy', 'none', '{}', 8)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'familienurlaub';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('familienausflug', 'pack', 'Ein Ausflug, der allen gefällt', 'Ein Tag draußen, geplant in dreißig Minuten.', 'map', 'Freunde & Familie', 'Zusammen unterwegs', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 198, 'Samstagmorgen, alle da, keiner hat eine Idee.', 'Ein Höhepunkt pro Tag reicht. Die Rückfahrt legst du vor die Müdigkeit, nicht dahinter.', null, '[]'::jsonb, 'Bewährte Familienpraxis.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'familienausflug');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Drei Ziele zur Wahl stellen', 'Höchstens eine Stunde Fahrt. Die Kinder stimmen ab.', null, null, 'easy', 'none', '{}', 1),
  ('Öffnungszeiten und Wetter prüfen', 'Dazu ein Plan B mit Dach in der gleichen Richtung.', null, null, 'easy', 'none', '{}', 2),
  ('Rucksack am Abend packen', 'Wasser, belegte Brote, Obst, Pflaster, Feuchttücher, ein Satz Wechselkleidung.', null, null, 'easy', 'none', '{}', 3),
  ('Früh losfahren', 'Vor zehn ist fast jeder Parkplatz leer.', null, null, 'easy', 'none', '{}', 4),
  ('Einen Höhepunkt machen', 'Danach nur noch Wiese, Bach oder Eis.', null, null, 'easy', 'none', '{}', 5),
  ('Auf der Rückfahrt sammeln', 'Jede Person nennt das Beste und das Komischste.', null, null, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'familienausflug';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('familiengeschichten', 'pack', 'Die Geschichten der Großeltern', 'Fünf Gespräche aufnehmen und bewahren, bevor es zu spät ist.', 'book-open', 'Freunde & Familie', 'Für Eltern und Großeltern', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 199, 'Es gibt noch jemanden, der erzählen kann, wie es früher war.', 'Kleine Fragen öffnen mehr als große. „Wie sah eure Küche aus?“ bringt eine Stunde, „Erzähl mal von früher“ oft nur ein Achselzucken.', null, '[]'::jsonb, 'Angelehnt an die Praxis der Oral History.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'familiengeschichten');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Fragen, ob es recht ist', 'Und wer die Aufnahme später hören darf. Themen, die nicht gewollt sind, bleiben zu.', null, null, 'easy', 'none', '{}', 1),
  ('Zwanzig kleine Fragen sammeln', 'Schulweg, erste Wohnung, erstes Geld, Lieblingslied, größter Unfug.', null, null, 'easy', 'none', '{}', 2),
  ('Aufnahme testen', 'Handy auf ein Kissen, einen Meter entfernt, Fernseher aus.', null, null, 'easy', 'none', '{}', 3),
  ('Erstes Gespräch', '45 Minuten, dann ist Schluss. Alte Fotos auf den Tisch legen.', null, null, 'easy', 'none', '{}', 4),
  ('Vier weitere Gespräche', 'Je ein Thema: Kindheit, Arbeit, Liebe, schwere Zeiten. Pausen aushalten.', null, null, 'medium', 'none', '{}', 5),
  ('Sichern', 'Dateien mit Name und Datum an zwei Orten speichern.', null, null, 'easy', 'none', '{}', 6),
  ('Etwas daraus machen', 'Zehn Seiten mit Fotos oder eine Audiodatei für alle. Zum nächsten Geburtstag.', null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'familiengeschichten';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('pflegegrad', 'pack', 'Einen Pflegegrad beantragen', 'Vom Anruf bei der Pflegekasse bis zum Bescheid, mit allen Fristen.', 'heart', 'Freunde & Familie', 'Für Eltern und Großeltern', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 200, 'Jemand in der Familie braucht im Alltag regelmäßig Hilfe. Kostenlose Beratung gibt es bei Pflegestützpunkten.', 'Leistungen gibt es ab dem Monat des Antrags, deshalb kommt der Anruf zuerst. Die Kasse hat 25 Arbeitstage Zeit für die Entscheidung, sonst zahlt sie in vielen Fällen 70 Euro pro angefangener Woche.', null, '[{"label": "Verbraucherzentrale, Fristen der Pflegekasse", "url": "https://www.verbraucherzentrale.de/wissen/gesundheit-pflege/pflegeantrag-und-leistungen/fristen-bei-der-pflegekasse-so-schnell-muss-die-versicherung-reagieren-21557"}]'::jsonb, null, '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'pflegegrad');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Antrag stellen', 'Formlos bei der Krankenkasse, ein Anruf oder Satz genügt. Datum notieren.', null, null, 'easy', 'none', '{}', 1),
  ('Beratungstermin annehmen', 'Die Kasse muss ihn innerhalb von zwei Wochen anbieten.', null, null, 'easy', 'none', '{}', 2),
  ('Pflegetagebuch führen', 'Zwei Wochen lang: wobei wird geholfen, wie lange, auch nachts. Auch Erinnern und Beaufsichtigen zählen.', null, null, 'medium', 'none', '{}', 3),
  ('Unterlagen zusammenlegen', 'Arztbriefe, Medikamentenplan, Hilfsmittel.', null, null, 'easy', 'none', '{}', 4),
  ('Begutachtung begleiten', 'Eine vertraute Person ist dabei. Den normalen Tag zeigen, nicht den besten.', null, null, 'medium', 'none', '{}', 5),
  ('Bescheid prüfen', 'Gutachten anfordern, falls es nicht beiliegt, und mit dem Tagebuch vergleichen.', null, null, 'easy', 'none', '{}', 6),
  ('Bei Bedarf widersprechen', 'Innerhalb eines Monats, die Begründung darf nachkommen.', null, null, 'easy', 'none', '{}', 7),
  ('Leistungen auswählen', 'Pflegegeld, Pflegedienst, Entlastungsbetrag, Umbau. Pflegestützpunkt hilft beim Kombinieren.', null, null, 'easy', 'none', '{}', 8)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'pflegegrad';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('eltern-technik', 'pack', 'Den Eltern beim Handy helfen', 'Drei Nachmittage, danach weniger Notrufe am Sonntagabend.', 'phone', 'Freunde & Familie', 'Für Eltern und Großeltern', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 201, '„Du, da ist so ein Fenster aufgegangen.“', 'Wer selbst tippt, lernt es. Darum fasst du das Gerät nur an, wenn es gar nicht anders geht.', null, '[]'::jsonb, 'Erfahrung aus Digital-Kursen für Ältere.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'eltern-technik');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Fragen sammeln lassen', 'Eine Woche lang ein Zettel neben dem Handy. Das ist euer Lehrplan.', null, null, 'easy', 'none', '{}', 1),
  ('Schrift größer, Töne lauter', 'Startseite auf acht Symbole kürzen. Notfallkontakte einrichten.', null, null, 'easy', 'none', '{}', 2),
  ('Drei Dinge üben', 'Videoanruf, Foto schicken, Fahrplan. Je dreimal selbst machen, du schaust zu.', null, null, 'medium', 'none', '{}', 3),
  ('Anleitung auf Papier', 'Große Schrift, ein Schritt pro Zeile, in den Worten deiner Eltern.', null, null, 'easy', 'none', '{}', 4),
  ('Betrugsmaschen besprechen', '„Hallo Mama, neue Nummer“, falsche Polizei, Paket-SMS. Regel: auflegen und dich unter der alten Nummer anrufen.', null, null, 'easy', 'none', '{}', 5),
  ('Updates und Sicherung einschalten', 'Automatisch. Passwörter gehören in ein Heft an einem festen Platz.', null, null, 'easy', 'none', '{}', 6),
  ('Fester Termin für Fragen', 'Zum Beispiel sonntags beim Telefonat, zehn Minuten.', null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'eltern-technik';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('vorsorge-dokumente', 'pack', 'Vollmacht und Patientenverfügung', 'Wer entscheidet, wenn du es nicht kannst? Für dich selbst oder gemeinsam mit deinen Eltern.', 'handshake', 'Freunde & Familie', 'Familie absichern', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 202, 'Für alle ab 18. Kinder oder Eltern dürfen ohne Vollmacht nicht einfach für dich entscheiden.', 'Gültig wird die Vollmacht mit deiner Unterschrift. Für Immobilien braucht es mehr, und viele Banken wollen ihr eigenes Formular. Bei größerem Vermögen gehört das zum Notar.', null, '[{"label": "Verbraucherzentrale, Vorsorgevollmacht", "url": "https://www.verbraucherzentrale.de/vorsorgevollmacht"}, {"label": "Verbraucherzentrale, Vorsorgedokumente online", "url": "https://www.verbraucherzentrale.de/selbstbestimmt-die-onlinevorsorgedokumente-der-verbraucherzentralen-76270"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'vorsorge-dokumente');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Vertrauensperson wählen und fragen', 'Wer kennt dich, ist erreichbar und hält Druck aus? Benenne auch eine Vertretung.', null, null, 'medium', 'none', '{}', 1),
  ('Über Wünsche sprechen', 'Was heißt für dich ein gutes Leben, was wäre schlimmer als sterben? Diese Sätze helfen später mehr als jedes Kreuz.', null, null, 'hard', 'none', '{}', 2),
  ('Vorsorgevollmacht erstellen', 'Kostenlos mit dem Online-Werkzeug der Verbraucherzentralen. Ausdrucken und unterschreiben, sonst gilt sie nicht.', null, null, 'medium', 'none', '{}', 3),
  ('Patientenverfügung erstellen', 'Beschreib konkrete Situationen und Behandlungen. In der Hausarztpraxis besprechen, wenn etwas unklar ist.', null, null, 'medium', 'none', '{}', 4),
  ('Bankvollmacht direkt bei der Bank erteilen', 'Am besten geht ihr zusammen hin. Viele Banken erkennen andere Formulare nicht an.', null, null, 'easy', 'none', '{}', 5),
  ('Beglaubigung klären', 'Nötig bei Grundstücken. Die Betreuungsbehörde macht das für 10 Euro.', null, null, 'easy', 'none', '{}', 6),
  ('Im Vorsorgeregister eintragen und Original ablegen', 'Eintrag 21 bis 26 Euro. Nur das Original zählt, also muss die bevollmächtigte Person wissen, wo es liegt.', null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'vorsorge-dokumente';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('lesestunde', 'routine', 'Zwanzig Minuten lesen', 'Ein Buch, ein fester Platz, ein Timer. Am Ende weißt du, wo es weitergeht.', 'book-open', 'Hobbys', 'Mehr lesen', 'daily'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 22, 203, 'Du kaufst Bücher schneller, als du sie liest.', 'Zwanzig Minuten sind etwa zehn bis fünfzehn Seiten, im Monat ein normales Buch. Dranbleiben scheitert oft am falschen Buch, darum darfst du abbrechen.', 'Fünf Seiten.', '[]'::jsonb, 'Bewährte Lesegewohnheiten. Die Seitenzahl ist ein grober Durchschnitt.', '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'lesestunde');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Buch holen, Handy weglegen', 'Das Buch liegt am besten schon dort, wo du sitzt.', null, null, 'easy', 'none', '{}', 1),
  ('Letzten Absatz noch einmal lesen', 'Dann bist du wieder drin.', null, 60, 'easy', 'none', '{}', 2),
  ('Lesen', 'Nach 50 Seiten immer noch zäh? Leg es weg und nimm ein anderes.', 1200, null, 'easy', 'none', '{}', 3),
  ('Lesezeichen und Stichwort', 'Ein Wort, worum es gerade geht.', null, 30, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'lesestunde';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('lesejahr', 'pack', 'Zwölf Bücher in einem Jahr', 'Eins pro Monat, bunt gemischt, mit Erlaubnis zum Abbrechen.', 'book-open', 'Hobbys', 'Mehr lesen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 204, 'Du kaufst mehr Bücher, als du liest.', 'Zwölf Bücher mit 300 Seiten sind rund zehn Seiten am Tag. Verschiedene Vorgaben bewahren dich davor, immer dasselbe zu lesen.', null, '[]'::jsonb, 'Einfache Rechnung, bekanntes Format.', '2026-12-24'::date, 'Lesen gehört zu den dreißig beliebtesten Hobbys in Deutschland.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'lesejahr');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Bibliotheksausweis holen', 'Oft unter 30 Euro im Jahr, E-Books inklusive.', null, null, 'easy', 'none', '{}', 1),
  ('Erstes Buch: eins, das schon im Regal steht', 'Kein Neukauf im Januar.', null, null, 'easy', 'none', '{}', 2),
  ('Regel für Abbrüche', 'Nach 50 Seiten darf es weg. Es zählt trotzdem als halbe Erfahrung.', null, null, 'easy', 'none', '{}', 3),
  ('Bücher 2 bis 4', 'Eine Empfehlung von jemandem, ein Krimi, ein Buch aus einem Land, das du nicht kennst.', null, null, 'medium', 'none', '{}', 4),
  ('Bücher 5 bis 7', 'Ein Sachbuch, ein Buch unter 150 Seiten, ein Klassiker, den alle kennen und keiner gelesen hat.', null, null, 'medium', 'none', '{}', 5),
  ('Bücher 8 bis 10', 'Eins aus deiner Kindheit, ein Comic, eine Biografie.', null, null, 'medium', 'none', '{}', 6),
  ('Bücher 11 und 12', 'Freie Wahl.', null, null, 'medium', 'none', '{}', 7),
  ('Liste mit je einem Satz', 'Drei davon empfiehlst du weiter.', null, null, 'easy', 'none', '{}', 8)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'lesejahr';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('buchclub', 'pack', 'Einen Buchclub gründen', 'Fünf bis acht Leute, alle sechs Wochen ein Buch.', 'users', 'Hobbys', 'Mehr lesen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 205, 'Du willst über Bücher reden und nicht nur Sterne vergeben.', 'Sechs Wochen sind lang genug, dass alle fertig werden. Wer das Buch vorschlägt, leitet das Gespräch, so verteilt sich die Arbeit.', null, '[]'::jsonb, 'Bewährte Praxis in Lesekreisen.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'buchclub');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Vier Leute fragen', 'Sie dürfen je eine Person mitbringen.', null, null, 'easy', 'none', '{}', 1),
  ('Regeln festlegen', 'Alle sechs Wochen, zwei Stunden, höchstens 350 Seiten. Kommen darf auch, wer nicht fertig ist.', null, null, 'easy', 'none', '{}', 2),
  ('Erstes Buch wählen', 'Drei Vorschläge, Abstimmung. Eins, das es in der Bibliothek und als Taschenbuch gibt.', null, null, 'easy', 'none', '{}', 3),
  ('Fragen vorbereiten', '„Welche Figur hättest du geschüttelt?“ Fünf Stück genügen.', null, null, 'easy', 'none', '{}', 4),
  ('Erstes Treffen', 'Anfang: Jede Person liest einen Satz vor, der hängen blieb.', null, null, 'medium', 'none', '{}', 5),
  ('Nächstes Buch und Datum sofort festlegen', 'Bevor alle Jacken anhaben.', null, null, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'buchclub';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('neues-rezept', 'routine', 'Jede Woche ein neues Rezept', 'Eins ausprobieren, bewerten, behalten oder vergessen.', 'chef-hat', 'Hobbys', 'Backen und Kochen', 'weekly'::public.recurrence, '{6}'::smallint[], 'easy'::public.difficulty, 49, 206, 'Du kochst seit Jahren dieselben sechs Gerichte.', 'Die Bewertung ist der Kern: Nach einem halben Jahr hast du eine eigene Sammlung aus Gerichten, die ihr wirklich mögt.', 'Ein bekanntes Gericht mit einem neuen Gewürz.', '[]'::jsonb, 'Einfache Kochgewohnheit.', '2026-12-24'::date, 'Kochen und Backen gehört zu den dreißig beliebtesten Hobbys in Deutschland.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'neues-rezept');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Rezept ganz lesen', 'Bis zum Ende, vor dem ersten Schnitt. Steht da irgendwo „über Nacht“?', 120, null, 'easy', 'none', '{}', 1),
  ('Alles bereitstellen', 'Abwiegen und schneiden, dann erst der Herd.', null, 900, 'easy', 'none', '{}', 2),
  ('Kochen wie im Rezept', 'Beim ersten Mal nichts ändern.', null, 1800, 'easy', 'none', '{}', 3),
  ('Zwischendurch probieren', 'Fehlt Salz, Säure oder Schärfe?', null, 60, 'easy', 'none', '{}', 4),
  ('Note geben', 'Eins bis fünf und ein Satz, was du änderst. Ab vier kommt es in die Sammlung.', null, 60, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'neues-rezept';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('zehn-gerichte', 'pack', 'Zehn Gerichte, die sitzen', 'Kochen lernen über Techniken, nicht über Rezepte.', 'utensils', 'Hobbys', 'Backen und Kochen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 207, 'Du kannst Nudeln und Rührei und willst mehr.', 'Jedes Gericht bringt eine Technik bei, die in zwanzig anderen steckt. Dreimal gekocht geht es ohne Rezept.', null, '[]'::jsonb, 'Üblicher Aufbau von Kochkursen.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'zehn-gerichte');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Ein gutes Messer und ein Brett besorgen', 'Mehr brauchst du nicht. Lass dir einmal den Krallengriff zeigen.', null, null, 'easy', 'none', '{}', 1),
  ('Tomatensoße', 'Zwiebeln langsam glasig werden lassen. Zehn Minuten, nicht zwei.', null, null, 'easy', 'none', '{}', 2),
  ('Ofengemüse mit Dip', 'Alles gleich groß schneiden, Platz auf dem Blech, 200 Grad.', null, null, 'easy', 'none', '{}', 3),
  ('Risotto oder Reis', 'Lernen, nach Biss statt nach Uhr zu kochen.', null, null, 'easy', 'none', '{}', 4),
  ('Gemüsecurry', 'Gewürze im Fett anrösten, dann ablöschen.', null, null, 'medium', 'none', '{}', 5),
  ('Pfannengericht mit Biss', 'Heiße Pfanne, kleine Portionen, nicht dauernd rühren.', null, null, 'medium', 'none', '{}', 6),
  ('Suppe aus Resten', 'Brühe, Gemüse, pürieren, Säure am Schluss.', null, null, 'easy', 'none', '{}', 7),
  ('Frikadellen oder Linsenbratlinge', 'Erst eine kleine Probe braten und abschmecken.', null, null, 'medium', 'none', '{}', 8),
  ('Vinaigrette', 'Drei Teile Öl, ein Teil Essig, Senf, Salz. Nie wieder Fertigdressing.', null, null, 'easy', 'none', '{}', 9),
  ('Hefeteig', 'Pizza oder Zimtschnecken. Zeit und Wärme erledigen die Arbeit.', null, null, 'medium', 'none', '{}', 10),
  ('Dein Sonntagsgericht', 'Eins, wofür du bekannt sein willst. Dreimal kochen, dann Gäste einladen.', null, null, 'medium', 'none', '{}', 11)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'zehn-gerichte';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('sauerteig', 'pack', 'Einen Sauerteig ansetzen', 'Mehl, Wasser, eine Woche Geduld. Danach backt er jahrelang mit.', 'wheat', 'Hobbys', 'Backen und Kochen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 208, 'Du magst Brot und hast täglich fünf Minuten.', 'Im Teig vermehren sich Hefen und Milchsäurebakterien, die mit dem Mehl kommen. Nach fünf bis sieben Tagen riecht er sauer und schlägt Blasen, dann ist er einsatzbereit.', null, '[{"label": "ZDFheute, Sauerteig ansetzen", "url": "https://www.zdfheute.de/ratgeber/sauerteig-ansetzen-sauerteigbrot-backen-100.html"}]'::jsonb, null, '2026-12-24'::date, 'Dem Brotbacken hat YouTube einen eigenen Trendbeitrag gewidmet.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'sauerteig');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Tag 1: ansetzen', '50 Gramm Roggenmehl Type 1150 und 50 Gramm lauwarmes Wasser im Glas verrühren. Deckel nur auflegen.', null, null, 'easy', 'none', '{}', 1),
  ('Tag 2 bis 4: täglich füttern', 'Je 50 Gramm Mehl und Wasser dazu. Wird es zu viel, vorher die Hälfte wegnehmen und in Pfannkuchen verarbeiten.', null, null, 'easy', 'none', '{}', 2),
  ('Zwischendurch nicht aufgeben', 'An Tag 3 passiert oft wenig, oder es riecht streng. Bunter Belag ist Schimmel, dann neu anfangen.', null, null, 'easy', 'none', '{}', 3),
  ('Tag 5 bis 7: Test', 'Nach dem Füttern sollte er in einigen Stunden deutlich wachsen und angenehm sauer riechen.', null, null, 'easy', 'none', '{}', 4),
  ('Erstes Brot backen', 'Mit einem Rezept, das zusätzlich etwas Hefe nimmt. Der junge Teig hat noch nicht volle Kraft.', null, null, 'medium', 'none', '{}', 5),
  ('In den Kühlschrank ziehen lassen', 'Verschlossen hält er ungefüttert etwa vier Wochen. Am Vorabend des Backens herausnehmen und füttern.', null, null, 'easy', 'none', '{}', 6),
  ('Glas verschenken', 'Ein Esslöffel reicht, und du hast eine Sicherung in fremden Kühlschränken.', null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'sauerteig';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('brot-backen', 'routine', 'Brot ohne Kneten', 'Abends rühren, morgens backen. Zehn Minuten echte Arbeit.', 'wheat', 'Hobbys', 'Backen und Kochen', 'weekly'::public.recurrence, '{6}'::smallint[], 'easy'::public.difficulty, 11, 209, 'Du willst frisches Brot, aber weder Maschine noch Sauerteig pflegen.', 'Zeit ersetzt Kneten: Über Nacht bildet sich das Teiggerüst von allein. Der heiße Topf hält den Dampf und macht die Kruste.', 'Teig nur ansetzen, backen morgen Abend.', '[]'::jsonb, 'Bekannte Grundmethode. Backzeiten hängen vom Ofen ab.', '2026-12-24'::date, 'Dem Brotbacken hat YouTube einen eigenen Trendbeitrag gewidmet.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'brot-backen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Abends mischen', '500 Gramm Mehl, 10 Gramm Salz, 1 Gramm Trockenhefe, 375 Gramm Wasser. Nur rühren, bis nichts mehr trocken ist.', null, 300, 'easy', 'none', '{}', 1),
  ('Abdecken', 'Zimmertemperatur, 12 bis 18 Stunden.', null, 10, 'easy', 'none', '{}', 2),
  ('Morgens falten', 'Auf bemehlter Fläche viermal zur Mitte schlagen, umdrehen, eine Stunde ruhen lassen.', null, 180, 'easy', 'none', '{}', 3),
  ('Topf vorheizen', 'Gusseisen mit Deckel, 240 Grad, 30 Minuten.', null, 60, 'easy', 'none', '{}', 4),
  ('Backen', '30 Minuten mit Deckel, 15 ohne. Klopfen: Klingt es hohl, ist es fertig. Der Topf ist sehr heiß.', null, 120, 'easy', 'none', '{}', 5),
  ('Auskühlen lassen', 'Eine Stunde. Warm angeschnitten wird es klebrig.', null, 10, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'brot-backen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('plaetzchen', 'pack', 'Drei Sorten Plätzchen', 'Ein Nachmittag, drei Dosen. Geht auch im Februar.', 'cookie', 'Hobbys', 'Backen und Kochen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 210, 'Du willst backen, ohne drei Tage in der Küche zu stehen.', 'Drei Teige mit gemeinsamer Zutatenliste, erst kühlen, dann backen. Kalter Teig läuft nicht auseinander.', null, '[]'::jsonb, 'Klassische Backpraxis.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'plaetzchen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Drei Sorten wählen', 'Eine zum Ausstechen, eine zum Formen, eine zum Tropfen vom Löffel.', null, null, 'easy', 'none', '{}', 1),
  ('Einkaufen', 'Butter, Mehl, Zucker, Eier, Nüsse, Schokolade. Backpapier doppelt so viel wie gedacht.', null, null, 'easy', 'none', '{}', 2),
  ('Teige am Vortag machen', 'Zusammen eine Stunde. In Folie, über Nacht in den Kühlschrank.', null, null, 'easy', 'none', '{}', 3),
  ('Backen', '175 Grad, acht bis zwölf Minuten. Herausnehmen, wenn die Ränder gerade Farbe bekommen.', null, null, 'medium', 'none', '{}', 4),
  ('Verzieren', 'Erst wenn alles kalt ist. Puderzucker mit Zitronensaft, dickflüssig.', null, null, 'easy', 'none', '{}', 5),
  ('Sorten getrennt in Dosen', 'Weiches zu Weichem, Knuspriges zu Knusprigem. Halten zwei bis vier Wochen.', null, null, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'plaetzchen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('zeichnen', 'routine', 'Ein Gegenstand, dreimal gezeichnet', 'Eine Minute, fünf Minuten, fünfzehn Minuten. Dasselbe Motiv, jedes Mal genauer.', 'palette', 'Hobbys', 'Kreativ sein', 'weekly'::public.recurrence, '{2,4}'::smallint[], 'medium'::public.difficulty, 23, 211, 'Du willst zeichnen, weißt aber nie, was. Talent ist nicht nötig, Papier und Stift reichen.', 'Die kurze Skizze zwingt dich zur großen Form, die lange zum genauen Hinsehen. Den Unterschied siehst du sofort nebeneinander.', 'Nur die ersten beiden.', '[]'::jsonb, 'Klassische Übung aus dem Zeichenunterricht.', '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'zeichnen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Gegenstand hinstellen', 'Tasse, Schuh, Paprika. Licht von einer Seite.', null, 60, 'easy', 'none', '{}', 1),
  ('Eine Minute', 'Nur Umriss und Neigung. Nicht radieren.', 60, null, 'easy', 'none', '{}', 2),
  ('Fünf Minuten', 'Neues Blatt. Miss mit dem Stift ab: Wie oft passt die Breite in die Höhe?', 300, null, 'easy', 'none', '{}', 3),
  ('Fünfzehn Minuten', 'Jetzt Schatten. Kneif die Augen zusammen, dann siehst du hell und dunkel besser.', 900, null, 'easy', 'none', '{}', 4),
  ('Datum drauf', 'Alle drei nebeneinander fotografieren. In einem Monat vergleichst du.', null, 60, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'zeichnen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('foto-runde', 'routine', 'Ein Motiv, zehn Bilder', 'Eine halbe Stunde draußen, in der du dich zwingst, näher ranzugehen.', 'camera', 'Hobbys', 'Kreativ sein', 'weekly'::public.recurrence, '{7}'::smallint[], 'easy'::public.difficulty, 28, 212, 'Du fotografierst viel, aber alles sieht aus wie von jedem.', 'Die ersten drei Bilder macht jede Person gleich. Interessant wird es, wenn die naheliegenden Ideen weg sind.', 'Fünf Bilder auf dem Weg nach Hause.', '[]'::jsonb, 'Übliche Übung aus Fotokursen. Das Handy reicht.', '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'foto-runde');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Ein Motiv wählen', 'Etwas Alltägliches, das stillhält: ein Fahrrad, eine Laterne, eine Hausecke.', null, 120, 'easy', 'none', '{}', 1),
  ('Zehn verschiedene Bilder', 'Von oben, von unten, ganz nah, gegen das Licht, nur der Schatten, nur ein Detail. Nicht zoomen, gehen.', null, 1200, 'easy', 'none', '{}', 2),
  ('Acht löschen', 'Behalte zwei. Was macht sie besser?', null, 300, 'easy', 'none', '{}', 3),
  ('Eins verschicken', 'An jemanden, der das Motiv kennt.', null, 60, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'foto-runde';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('fotobuch', 'pack', 'Das Fotobuch fertig machen', 'Ein Jahr oder eine Reise, höchstens 80 Bilder, in vier Abenden.', 'camera', 'Hobbys', 'Kreativ sein', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 213, 'Tausende Fotos liegen auf dem Handy und niemand sieht sie.', 'Fotobücher scheitern am Aussortieren, nicht am Gestalten. Darum gibt es hier zuerst eine Obergrenze und zwei schnelle Runden.', null, '[]'::jsonb, 'Bewährtes Vorgehen beim Auswählen von Bildern.', '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'fotobuch');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Thema und Obergrenze festlegen', 'Eine Reise oder ein Jahr. Höchstens 80 Bilder, sonst wird es nie fertig.', null, null, 'easy', 'none', '{}', 1),
  ('Erste Runde: schnell markieren', 'Pro Bild eine Sekunde, Herz oder weiter. Nicht löschen, nicht überlegen.', null, null, 'medium', 'none', '{}', 2),
  ('Zweite Runde: auf 80 kürzen', 'Von ähnlichen nur eins. Menschen vor Landschaft.', null, null, 'medium', 'none', '{}', 3),
  ('Bilder in ein Album legen und Anbieter wählen', 'Format und Papier entscheiden, auf eine Aktion musst du nicht warten.', null, null, 'easy', 'none', '{}', 4),
  ('Seiten füllen', 'Ein bis drei Bilder pro Seite, dazwischen mal eins ganz groß. Nur kurze Texte: Ort, Datum, ein Satz.', null, null, 'medium', 'none', '{}', 5),
  ('Korrektur ansehen lassen und bestellen', 'Namen und Daten prüft am besten jemand anders.', null, null, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'fotobuch';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('aquarell', 'pack', 'Aquarell anfangen', 'Sechs Bilder in sechs Wochen, von der Farbfläche zur kleinen Landschaft.', 'palette', 'Hobbys', 'Kreativ sein', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 214, 'Du malst gern, auch wenn du seit der Schule keinen Pinsel in der Hand hattest.', 'Wasser zu steuern ist das eigentliche Handwerk. Papier ist wichtiger als Farben: Dünnes wellt sich und verdirbt jeden Versuch.', null, '[]'::jsonb, 'Üblicher Aufbau von Aquarellkursen.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'aquarell');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Material kaufen', 'Block mit 300 Gramm pro Quadratmeter, kleiner Farbkasten, Rundpinsel Größe 8.', null, null, 'easy', 'none', '{}', 1),
  ('Farbkarte malen', 'Jede Farbe von kräftig bis fast durchsichtig. Das ist dein Nachschlageblatt.', null, null, 'easy', 'none', '{}', 2),
  ('Verlauf üben', 'Oben satt, nach unten immer mehr Wasser. Zehn Streifen.', null, null, 'easy', 'none', '{}', 3),
  ('Nass in nass', 'Farbe auf feuchtes Papier tupfen und zusehen. Ein Himmel ist fertig, wenn du aufhörst.', null, null, 'easy', 'none', '{}', 4),
  ('Eine Frucht malen', 'Erst hell, trocknen lassen, dann dunkler. Das Licht bleibt weißes Papier.', null, null, 'medium', 'none', '{}', 5),
  ('Kleine Landschaft', 'Postkartengröße: Himmel, Ferne, Vordergrund. Drei Schichten.', null, null, 'medium', 'none', '{}', 6),
  ('Bild verschicken', 'Als Postkarte. Dann hat es ein Zuhause.', null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'aquarell';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('fotokurs', 'pack', 'Vier Wochen Fotografieren lernen', 'Eine Aufgabe pro Woche, mit Handy oder Kamera.', 'camera', 'Hobbys', 'Kreativ sein', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 215, 'Du machst viele Bilder und wenige gute.', 'Erst Licht, dann Bildaufbau, dann Geschichte. Technik kommt zuletzt, weil sie die wenigsten Fotos rettet.', null, '[]'::jsonb, 'Üblicher Aufbau von Fotokursen.', '2026-12-24'::date, 'Fotografieren gehört zu den dreißig beliebtesten Hobbys in Deutschland.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'fotokurs');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Linse putzen, Raster einschalten', 'Beides dauert eine Minute und verbessert jedes Bild.', null, null, 'easy', 'none', '{}', 1),
  ('Woche 1: Licht', 'Dieselbe Person am Fenster, mittags draußen und am Abend. Vergleichen.', null, null, 'easy', 'none', '{}', 2),
  ('Woche 2: Aufbau', 'Motiv aus der Mitte rücken, Vordergrund mitnehmen, einen Schritt näher herangehen.', null, null, 'easy', 'none', '{}', 3),
  ('Woche 3: eine Geschichte in fünf Bildern', 'Zum Beispiel ein Marktbesuch: Übersicht, Person, Hände, Detail, Schluss.', null, null, 'medium', 'none', '{}', 4),
  ('Woche 4: nur zwölf Fotos am Tag', 'Wie früher auf Film. Du schaust länger, bevor du auslöst.', null, null, 'medium', 'none', '{}', 5),
  ('Auswählen und bearbeiten', 'Aus allem zehn. Helligkeit, Zuschnitt, fertig.', null, null, 'easy', 'none', '{}', 6),
  ('Zwei drucken', 'Auf Papier sehen sie anders aus.', null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'fotokurs';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('kurzgeschichte', 'pack', 'Eine Kurzgeschichte schreiben', 'Von der Idee bis zum Vorlesen in einem Monat. Etwa fünf Seiten.', 'pen-line', 'Hobbys', 'Kreativ sein', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 216, 'Du willst schreiben und hast schon drei erste Kapitel in der Schublade.', 'Fünf Seiten kann man zu Ende bringen, einen Roman meistens nicht. Fertig werden ist die Fähigkeit, die man übt.', null, '[]'::jsonb, 'Übliche Praxis in Schreibwerkstätten.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'kurzgeschichte');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Figur und Wunsch', 'Wer will was und warum bekommt er oder sie es nicht? Ein Satz.', null, null, 'easy', 'none', '{}', 1),
  ('Schluss festlegen', 'Er darf sich ändern, aber du brauchst eine Richtung.', null, null, 'easy', 'none', '{}', 2),
  ('Zehn Tage je eine halbe Seite', 'Nicht zurücklesen, nicht verbessern.', null, null, 'medium', 'none', '{}', 3),
  ('Eine Woche liegen lassen', 'Wirklich nicht anfassen.', null, null, 'easy', 'none', '{}', 4),
  ('Kürzen', 'Den ersten Absatz streichen und prüfen, ob er fehlt. Meistens nicht.', null, null, 'medium', 'none', '{}', 5),
  ('Laut lesen', 'Wo du stolperst, stimmt der Satz nicht.', null, null, 'easy', 'none', '{}', 6),
  ('Zwei Menschen zeigen', 'Frage: Wo hast du dich gelangweilt?', null, null, 'easy', 'none', '{}', 7),
  ('Titel und Schlussfassung', 'Danach vorlesen, einreichen oder verschenken.', null, null, 'easy', 'none', '{}', 8)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'kurzgeschichte';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('kurs-belegen', 'pack', 'Einen Kurs belegen', 'Töpfern, Malen, Fotografie oder Holz: von der Idee bis zum ersten Abend.', 'graduation-cap', 'Hobbys', 'Kreativ sein', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 217, 'Du willst etwas Neues ausprobieren und lernst lieber mit anderen als mit Videos.', 'Volkshochschulen boten 2019 über eine halbe Million Kurse an, von Sprachen bis Gestalten. Ein bezahlter Platz mit festem Tag zieht dich auch in müden Wochen hin.', null, '[{"label": "Bundeszentrale für politische Bildung, Volkshochschulen", "url": "https://www.bpb.de/kurz-knapp/zahlen-und-fakten/soziale-situation-in-deutschland/61675/volkshochschulen-vhs/"}]'::jsonb, null, '2026-12-25'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'kurs-belegen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Drei Kurse ansehen, die dich reizen', 'Volkshochschule, Kulturzentrum, Werkstatt. Viele Programme starten im Februar und im September.', null, null, 'easy', 'none', '{}', 1),
  ('Umfang prüfen', 'Ein Schnuppertag zeigt, ob dir das Handwerk liegt. Für neue Leute sind acht Abende besser.', null, null, 'easy', 'none', '{}', 2),
  ('Ermäßigung erfragen', 'Für Studierende, Rentner*innen oder bei wenig Einkommen oft möglich. Material kostet manchmal extra.', null, null, 'easy', 'none', '{}', 3),
  ('Anmelden', 'Töpfern und Nähen sind oft schnell voll. Setz dich sonst auf die Warteliste, es springt fast immer jemand ab.', null, null, 'easy', 'none', '{}', 4),
  ('Zum ersten Abend gehen', 'Zehn Minuten früher, dann kannst du dir den Platz aussuchen und bist schon im Gespräch.', null, null, 'medium', 'none', '{}', 5),
  ('Bis zum letzten Termin dranbleiben', 'Beim letzten Mal fragen, wer Lust hat, sich weiter zu treffen.', null, null, 'medium', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'kurs-belegen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('kursabend', 'routine', 'Zum Kursabend gehen', 'Ein Abend pro Woche, an dem du etwas mit den Händen oder dem Kopf lernst.', 'palette', 'Hobbys', 'Kreativ sein', 'weekly'::public.recurrence, '{2}'::smallint[], 'easy'::public.difficulty, 96, 218, 'Du hast einen Kurs gebucht oder gehst in eine offene Werkstatt.', 'Zwischen zwei Abenden vergisst man viel. Ein kurzer Blick auf das letzte Mal und ein Foto am Ende halten den Faden.', 'Hingehen und zusehen.', '[]'::jsonb, 'Alltagserfahrung aus Kursen für Erwachsene.', '2026-12-25'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'kursabend');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Material einpacken', 'Liste vom letzten Mal prüfen, dazu alte Kleidung, wenn es schmutzig wird.', null, 300, 'easy', 'none', '{}', 1),
  ('Mitmachen', 'Eine Frage stellen, die dich seit dem letzten Mal beschäftigt.', null, 5400, 'easy', 'none', '{}', 2),
  ('Stand fotografieren', 'Vom Stück und von den Notizen an der Tafel.', null, 60, 'easy', 'none', '{}', 3)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'kursabend';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('instrument-ueben', 'routine', 'Drei Stellen im Wechsel üben', '40 Minuten, in denen du nicht von vorn bis hinten durchspielst.', 'music', 'Hobbys', 'Instrument spielen', 'weekly'::public.recurrence, '{1,3,5}'::smallint[], 'medium'::public.difficulty, 37, 219, 'Du spielst Stücke immer wieder durch und dieselben Takte haken.', 'Wer zwischen mehreren Stellen wechselt, behält sie besser, als wer eine so lange wiederholt, bis sie sitzt. Es fühlt sich zuerst holpriger an.', 'Zwei Stellen, je fünf Minuten.', '[{"label": "Bulletproof Musician, Üben im Wechsel", "url": "https://bulletproofmusician.com/why-the-progress-you-make-in-the-practice-room-seems-to-disappear-overnight-part-2/"}, {"label": "NPR, Üben nach Stand der Forschung", "url": "https://www.npr.org/sections/deceptivecadence/2017/03/06/518777865/the-most-practical-tips-for-practicing-according-to-science"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'instrument-ueben');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Stimmen und warm werden', 'Lange Töne oder eine Tonleiter in der Tonart des Stücks.', 300, null, 'easy', 'none', '{}', 1),
  ('Drei Stellen markieren', 'Je zwei bis vier Takte, die nicht sicher sitzen.', null, 120, 'easy', 'none', '{}', 2),
  ('Erste Runde', 'Pro Stelle vier Minuten. So langsam, dass du keinen Fehler machst.', 720, null, 'easy', 'none', '{}', 3),
  ('Zweite Runde', 'Gleiche Reihenfolge, etwas schneller oder in anderem Rhythmus.', 720, null, 'easy', 'none', '{}', 4),
  ('Stück spielen', 'Einmal ganz, ohne anzuhalten, auch wenn etwas danebengeht.', null, 300, 'easy', 'none', '{}', 5),
  ('Tempo notieren', 'Stelle und Metronomzahl. Hier fängst du nächstes Mal an.', null, 60, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'instrument-ueben';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('gitarre', 'pack', 'Gitarre anfangen', 'Zwölf Wochen bis zum ersten Lied, das andere erkennen.', 'music', 'Hobbys', 'Instrument spielen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 220, 'Eine Gitarre steht herum oder du kannst eine leihen.', 'Vier Akkorde reichen für Hunderte Lieder. Das Umgreifen dauert am längsten, deshalb übst du es von Anfang an mit.', null, '[]'::jsonb, 'Üblicher Aufbau im Anfängerunterricht.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'gitarre');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Gitarre leihen oder prüfen lassen', 'Musikgeschäft fragen: neue Saiten, richtige Saitenlage. Eine schwer spielbare Gitarre verdirbt alles.', null, null, 'easy', 'none', '{}', 1),
  ('Stimmen lernen', 'Kostenlose App, jedes Mal vor dem Üben.', null, null, 'easy', 'none', '{}', 2),
  ('Em, G, D, C greifen', 'Jeder Ton soll klingen, nicht schnarren. Die Fingerkuppen tun etwa zwei Wochen weh.', null, null, 'easy', 'none', '{}', 3),
  ('Wechsel üben', 'Eine Minute zwischen zwei Akkorden hin und her, Wechsel zählen. Ziel: 30 in der Minute.', null, null, 'medium', 'none', '{}', 4),
  ('Ein Schlagmuster lernen', 'Nur Abschläge auf vier, dann abwechselnd ab und auf.', null, null, 'easy', 'none', '{}', 5),
  ('Erstes Lied langsam', 'Eins mit drei Akkorden, halbes Tempo. Mitsingen hilft, auch schief.', null, null, 'medium', 'none', '{}', 6),
  ('Jemandem vorspielen', 'Ein Lied, eine Person. Danach weißt du, warum du übst.', null, null, 'hard', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'gitarre';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('klavier', 'pack', 'Klavier anfangen', 'Drei Monate, erst eine Hand, dann beide.', 'music', 'Hobbys', 'Instrument spielen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 221, 'Du hast Zugang zu einem Klavier oder Keyboard mit mindestens 61 Tasten.', 'Beide Hände zusammen überfordern am Anfang fast jeden. Getrennt lernen und dann langsam zusammensetzen ist der Weg, den auch Lehrkräfte gehen.', null, '[]'::jsonb, 'Üblicher Aufbau im Anfängerunterricht.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'klavier');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Haltung einrichten', 'Unterarme waagerecht, Finger rund, Schultern unten. Höhe über den Hocker regeln.', null, null, 'easy', 'none', '{}', 1),
  ('Tasten finden', 'C liegt links von den zwei schwarzen Tasten. Alle C auf dem Klavier suchen.', null, null, 'easy', 'none', '{}', 2),
  ('Fünf-Finger-Übung', 'Zehn Minuten täglich, jede Hand für sich, gleichmäßig statt schnell.', null, null, 'easy', 'none', '{}', 3),
  ('Erste Melodie rechts', '„Freude schöner Götterfunken“ passt in fünf Tasten.', null, null, 'easy', 'none', '{}', 4),
  ('Links drei Akkorde', 'C, F, G. Damit lassen sich viele Lieder begleiten.', null, null, 'medium', 'none', '{}', 5),
  ('Zusammensetzen', 'Zwei Takte, ganz langsam, erst wenn es dreimal stimmt, die nächsten zwei.', null, null, 'medium', 'none', '{}', 6),
  ('Probestunde nehmen', 'Eine Stunde bei einer Lehrkraft räumt Haltungsfehler früh aus.', null, null, 'easy', 'none', '{}', 7),
  ('Ein Stück aufnehmen', 'Und in drei Monaten wieder anhören.', null, null, 'easy', 'none', '{}', 8)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'klavier';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('singen', 'routine', 'Zehn Minuten singen', 'Einsingen, ein Lied, fertig. Die Dusche zählt als Raum.', 'mic', 'Hobbys', 'Instrument spielen', 'weekly'::public.recurrence, '{2,4,7}'::smallint[], 'easy'::public.difficulty, 10, 222, 'Du singst gern und hältst dich für unmusikalisch. Bei Heiserkeit über drei Wochen zum Arzt.', 'Aufwärmen schont die Stimme, und der bequeme Tonbereich kommt vor dem hohen Ton.', 'Ein Lied beim Kochen.', '[]'::jsonb, 'Übliche Einsingübungen aus dem Chor.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'singen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Atem holen', 'Hände an die Rippen, einatmen, auf „fff“ langsam aus. Fünfmal.', 60, null, 'easy', 'none', '{}', 1),
  ('Summen', 'Bequeme Tonhöhe, langsam auf und ab.', 90, null, 'easy', 'none', '{}', 2),
  ('Lippen flattern', 'Wie ein Pferd, dabei die Tonleiter hoch und runter.', 60, null, 'easy', 'none', '{}', 3),
  ('Ein Lied', 'Zweimal: erst leise, dann so, wie du es meinst.', 420, null, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'singen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('chor-finden', 'pack', 'Einen Chor finden', 'Vier Wochen bis zur ersten festen Probe. Noten lesen ist oft keine Bedingung.', 'mic', 'Hobbys', 'Instrument spielen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 223, 'Du singst gern, bisher vor allem allein.', 'Ein Chor probt meist jede Woche und braucht jede Stimme. Bei der Woche der offenen Chöre im Herbst öffnen bundesweit viele Chöre ihre Proben zum Mitsingen, 2024 waren es rund 1.200.', null, '[{"label": "evangelisch.de, Woche der offenen Chöre", "url": "https://www.evangelisch.de/inhalte/235570/30-10-2024/choere-laden-zum-probe-singen-ein"}]'::jsonb, null, '2026-12-25'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'chor-finden');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Musik eingrenzen', 'Pop, Klassik, Gospel, Kirchenchor oder Kneipenchor. Das ist wichtiger als die Größe.', null, null, 'easy', 'none', '{}', 1),
  ('Drei Chöre anschreiben', 'Fragen: Gibt es ein Vorsingen? Muss ich Noten lesen? Welche Stimmen fehlen gerade?', null, null, 'easy', 'none', '{}', 2),
  ('Bei zwei Proben mitsingen', 'Stell dich neben jemanden mit sicherer Stimme und sing leise mit.', null, null, 'medium', 'none', '{}', 3),
  ('Stimmlage klären', 'Die Chorleitung hört das in zwei Minuten. Du musst es nicht vorher wissen.', null, null, 'easy', 'none', '{}', 4),
  ('Beitrag und Termine prüfen', 'Wie viele Wochenenden und Auftritte gibt es im Jahr?', null, null, 'easy', 'none', '{}', 5),
  ('Zusagen und Probentag eintragen', 'Danach übernimmst du „Zur Probe gehen“.', null, null, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'chor-finden';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('probe-gehen', 'routine', 'Zur Probe gehen', 'Chor, Band, Orchester oder Theater: ein fester Abend pro Woche.', 'music', 'Hobbys', 'Instrument spielen', 'weekly'::public.recurrence, '{3}'::smallint[], 'medium'::public.difficulty, 101, 224, 'Du spielst, singst oder stehst mit anderen auf der Bühne, oder fängst gerade damit an.', 'In einer Gruppe fällt auf, wenn jemand fehlt. Das hilft über die Abende hinweg, an denen das Sofa gewinnt.', 'Nur zur ersten Hälfte kommen und vorher Bescheid geben.', '[]'::jsonb, 'Bewährte Gewohnheit aus Chören, Bands und Theatergruppen.', '2026-12-25'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'probe-gehen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Schwere Stelle ansehen', 'Zehn Minuten davor, nur die eine Stelle vom letzten Mal.', 600, null, 'easy', 'none', '{}', 1),
  ('Proben', 'Bleistift mitnehmen und Absprachen sofort in die Noten oder den Text schreiben.', null, 5400, 'easy', 'none', '{}', 2),
  ('Hausaufgabe notieren', 'Welche Stelle, welches Tempo, bis wann.', null, 60, 'easy', 'none', '{}', 3)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'probe-gehen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('sprache-lernen', 'routine', 'Eine Viertelstunde Sprache', 'Abfragen, hören, sprechen. Von jedem etwas, damit es nicht bei Vokabeln bleibt.', 'languages', 'Hobbys', 'Sprache lernen', 'daily'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 14, 225, 'Deine App-Serie ist lang, aber einen Satz sagen fällt schwer.', 'Abfragen mit Abstand bringt viel mehr als Nachlesen. Sprechen übst du nur durch Sprechen, darum kommt es jeden Tag vor.', 'Nur abfragen und drei Sätze laut.', '[{"label": "Dunlosky u. a., Was beim Lernen wirkt", "url": "https://pepper-tmp.oise.utoronto.ca/data/note/221966/Dunlosky_SciAmMind.pdf"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'sprache-lernen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Vokabeln abfragen', 'Von Deutsch in die Fremdsprache, das ist die schwere Richtung. Laut sagen, dann aufdecken.', 300, null, 'easy', 'none', '{}', 1),
  ('Hören', 'Ein kurzer Podcast oder Dialog. Erst ohne Text, dann mit.', 360, null, 'easy', 'none', '{}', 2),
  ('Drei Sätze sprechen', 'Was hast du heute gemacht? Nimm dich auf. Was dir fehlt, wird eine neue Karte.', 180, null, 'easy', 'none', '{}', 3)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'sprache-lernen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('sprache-a2', 'pack', 'Eine Sprache bis A2', 'Einkaufen, sich vorstellen, nach dem Weg fragen. Realistisch in rund einem Jahr.', 'languages', 'Hobbys', 'Sprache lernen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 226, 'Du fängst neu an und kannst täglich etwa eine halbe Stunde einplanen.', 'Das Goethe-Institut rechnet für Deutsch mit 150 bis 260 Stunden bis A2. Bei einer halben Stunde am Tag sind das zehn bis siebzehn Monate, bei verwandten Sprachen oft weniger.', null, '[{"label": "Goethe-Institut London, Stunden pro Stufe", "url": "https://www.goethe.de/ins/gb/en/sta/lon/kur/faq.html"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'sprache-a2');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Anlass mit Datum festlegen', 'Eine Reise, ein Besuch, ein Kurs. „Irgendwann“ trägt kein Jahr.', null, null, 'easy', 'none', '{}', 1),
  ('Ein Lehrwerk wählen und dabei bleiben', 'Buch oder Kurs als roter Faden, die App nur zum Abfragen.', null, null, 'easy', 'none', '{}', 2),
  ('500 häufige Wörter können', 'Zehn neue pro Tag sind viel, fünf reichen. Immer im Satz lernen.', null, null, 'hard', 'none', '{}', 3),
  ('Erstes Gespräch führen, 15 Minuten', 'Tandem oder Online-Unterricht. Nicht warten, bis du bereit bist.', null, null, 'hard', 'none', '{}', 4),
  ('Lehrwerk A1 abschließen', 'Kostenlosen Einstufungstest machen und Lücken notieren.', null, null, 'hard', 'none', '{}', 5),
  ('Vier Wochen lang jede Woche ein Gespräch', 'Immer dasselbe Thema vertiefen, dann steigt der Wortschatz spürbar.', null, null, 'hard', 'none', '{}', 6),
  ('Lehrwerk A2 abschließen', 'Dazu ein Kinderbuch oder eine Serie, die du schon kennst.', null, null, 'hard', 'none', '{}', 7),
  ('Zum Anlass hinfahren und nur diese Sprache sprechen', 'Einen halben Tag lang, auch wenn alle Englisch anbieten.', null, null, 'hard', 'none', '{}', 8)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'sprache-a2';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('originalsprache', 'routine', 'Eine Folge in der Originalsprache', 'Zwanzig Minuten Serie, bei der du wirklich etwas lernst.', 'languages', 'Hobbys', 'Sprache lernen', 'weekly'::public.recurrence, '{2,4,7}'::smallint[], 'easy'::public.difficulty, 22, 227, 'Du verstehst schon einfache Sätze und willst dein Ohr trainieren.', 'Untertitel in der Fremdsprache verbinden Klang und Schrift. Deutsche Untertitel liest man und hört nicht mehr hin.', 'Eine Szene, zweimal.', '[]'::jsonb, 'Verbreitete Lernpraxis.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'originalsprache');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Folge wählen', 'Am besten eine, die du auf Deutsch kennst.', null, 60, 'easy', 'none', '{}', 1),
  ('Fünf Minuten ohne Untertitel', 'Du musst nicht alles verstehen.', 300, null, 'easy', 'none', '{}', 2),
  ('Zurück und mit Untertiteln', 'In der Originalsprache.', 300, null, 'easy', 'none', '{}', 3),
  ('Rest anschauen', 'Drei Ausdrücke notieren, mehr nicht.', 600, null, 'easy', 'none', '{}', 4),
  ('Drei Sätze laut nachsprechen', 'Betonung nachmachen, gern übertrieben.', 90, null, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'originalsprache';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('huettentour', 'pack', 'Die erste Hüttentour', 'Zwei bis drei Tage von Hütte zu Hütte, geplant nach der Checkliste des Alpenvereins.', 'map', 'Hobbys', 'Draußen sein', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 228, 'Du wanderst gern einen Tag und willst einmal oben schlafen.', 'Müdigkeit summiert sich über mehrere Tage. Darum misst du erst, was du an einem Tag schaffst, und planst dann etwas darunter.', null, '[{"label": "Deutscher Alpenverein, Checkliste Hüttentour", "url": "https://www.alpenverein.de/artikel/huettentour-checkliste-planung_31b06530-dd42-4d29-ad37-527ef742a2e9"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'huettentour');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Eine Tagestour als Test gehen', 'Notier Höhenmeter, Kilometer und wie es dir am nächsten Tag ging. Das ist dein Maß.', null, null, 'medium', 'none', '{}', 1),
  ('Route mit zwei Übernachtungen aussuchen', 'Pro Tag etwas weniger als bei der Testtour. Schwierigkeit prüfen und eine leichtere Ausweichroute wählen.', null, null, 'medium', 'none', '{}', 2),
  ('Hütten reservieren', 'Früh, besonders für Wochenenden und Ferien. Viele Alpenvereinshütten haben eine Online-Reservierung. Regeln für Absagen lesen.', null, null, 'easy', 'none', '{}', 3),
  ('Anreise mit Bahn und Bus planen', 'Praktisch, wenn Start und Ziel verschieden sind.', null, null, 'easy', 'none', '{}', 4),
  ('Ausrüstung ausleihen oder ergänzen', 'Rucksack mit 35 bis 50 Litern, eingelaufene Schuhe, Regenjacke, Hüttenschlafsack, Stirnlampe, Blasenpflaster.', null, null, 'medium', 'none', '{}', 5),
  ('Rucksack packen und eine Stunde tragen', 'Höchstens zwölf Kilo. Schweres nah an den Rücken, Jacke nach oben.', null, null, 'easy', 'none', '{}', 6),
  ('Am Vortag Wetter und Wege prüfen', 'Ruf auf der Hütte an, dort kennt man den Zustand der Wege. Notruf in den Bergen: 112.', null, null, 'easy', 'none', '{}', 7),
  ('Losgehen', 'Früh starten. Hüttenruhe ist meist um 22 Uhr. Bargeld mitnehmen, Karten gehen nicht überall.', null, null, 'hard', 'none', '{}', 8)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'huettentour';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('tageswanderung', 'pack', 'Die erste Tageswanderung', 'Zwölf Kilometer, richtig gerechnet und richtig gepackt.', 'map', 'Hobbys', 'Draußen sein', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 229, 'Du gehst gern spazieren und willst mehr. Für Mittelgebirge und leichte Wege.', 'Unterschätzt wird fast immer die Zeit. Der Alpenverein rechnet mit 4 Kilometern sowie 300 Höhenmetern Aufstieg pro Stunde: die kleinere Zahl halbieren und zur größeren addieren.', null, '[{"label": "Deutscher Alpenverein, Tourenplanung", "url": "https://www.alpenverein.de/artikel/tourenplanung-so-planst-du-deine-bergwanderung_33b4c02b-bb81-492e-be09-8213b2d00649"}]'::jsonb, null, '2026-12-24'::date, 'Wandern gehört zu den dreißig beliebtesten Hobbys in Deutschland.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'tageswanderung');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Strecke wählen', 'Rund 12 Kilometer, bis 400 Höhenmeter, mit Abkürzung und Einkehr.', null, null, 'easy', 'none', '{}', 1),
  ('Gehzeit ausrechnen', '12 Kilometer sind 3 Stunden, 300 Höhenmeter eine. Also 3 plus eine halbe, dazu Pausen.', null, null, 'easy', 'none', '{}', 2),
  ('Schuhe einlaufen', 'Mindestens dreimal vorher. Blasenpflaster trotzdem einpacken.', null, null, 'easy', 'none', '{}', 3),
  ('Rucksack packen', 'Anderthalb Liter Wasser, Essen, Regenjacke, warme Schicht, Erste-Hilfe-Set, Karte offline, volles Handy.', null, null, 'easy', 'none', '{}', 4),
  ('Wetter am Vorabend prüfen', 'Bei Gewitter verschieben. Tageslicht einplanen, vor allem im Herbst.', null, null, 'easy', 'none', '{}', 5),
  ('Jemandem die Route schicken', 'Mit Rückkehrzeit. Notruf ist die 112.', null, null, 'easy', 'none', '{}', 6),
  ('Losgehen', 'Langsam anfangen, alle zwei Stunden eine Viertelstunde Pause. Umkehren ist immer erlaubt.', null, null, 'medium', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'tageswanderung';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('camping', 'pack', 'Das erste Mal zelten', 'Zwei Nächte auf dem Campingplatz, mit geliehener Ausrüstung.', 'tent', 'Hobbys', 'Draußen sein', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 230, 'Du willst es ausprobieren, bevor du 500 Euro ausgibst.', 'Nachts frieren verdirbt es den meisten. Die Kälte kommt von unten, deshalb ist die Matte wichtiger als der Schlafsack.', null, '[]'::jsonb, 'Übliche Campingpraxis. Wildcampen ist in Deutschland fast überall verboten.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'camping');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Platz buchen', 'Höchstens zwei Stunden entfernt, mit Sanitärhaus. Zwei Nächte, eine ist nur Aufbau und Abbau.', null, null, 'easy', 'none', '{}', 1),
  ('Ausrüstung leihen', 'Zelt, Isomatte, Schlafsack. Freund*innen, Verleih oder Sportgeschäft fragen.', null, null, 'easy', 'none', '{}', 2),
  ('Zelt im Park oder Garten testen', 'Einmal auf- und abbauen. Fehlt ein Hering, merkst du es jetzt.', null, null, 'easy', 'none', '{}', 3),
  ('Essen planen', 'Erster Abend: vorgekochtes Chili. Kocher, Feuerzeug, Messer, Topf, Spülmittel.', null, null, 'easy', 'none', '{}', 4),
  ('Packen', 'Stirnlampe, Ohrstöpsel, dicke Socken, Mütze, Klappstuhl, Müllbeutel, Badelatschen.', null, null, 'medium', 'none', '{}', 5),
  ('Aufbauen bei Tageslicht', 'Eben, nicht in der Senke, Eingang weg vom Wind.', null, null, 'easy', 'none', '{}', 6),
  ('Zu Hause trocknen', 'Zelt noch am selben Tag aufhängen, sonst schimmelt es.', null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'camping';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('voegel', 'routine', 'Zehn Minuten Vögel beobachten', 'Am Fenster oder im Park. Still sitzen, schauen, einen Namen lernen.', 'bird', 'Hobbys', 'Draußen sein', 'weekly'::public.recurrence, '{6,7}'::smallint[], 'easy'::public.difficulty, 10, 231, 'Du willst draußen sein, ohne Sport daraus zu machen.', 'Eine neue Art pro Woche sind fünfzig im Jahr. Nach fünf Minuten Stille kommen auch die scheuen näher.', 'Eine Minute am offenen Fenster zuhören.', '[]'::jsonb, 'Verbreitetes Hobby. Kostenlose Apps erkennen Stimmen inzwischen recht zuverlässig.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'voegel');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Platz suchen', 'Rücken an Baum oder Wand, Hecke im Blick.', null, 60, 'easy', 'none', '{}', 1),
  ('Still sein', 'Erst hören, dann schauen.', 300, null, 'easy', 'none', '{}', 2),
  ('Eine Art bestimmen', 'Größe im Vergleich zum Spatz, Farbe, Schnabel, Verhalten.', 180, null, 'easy', 'none', '{}', 3),
  ('Notieren', 'Datum, Ort, Art. Die Liste wird mit den Jahren schön.', 60, null, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'voegel';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('wandergruppe', 'pack', 'Mit einer Gruppe wandern gehen', 'In vier Wochen zur ersten geführten Tour, ohne selbst zu planen.', 'compass', 'Hobbys', 'Draußen sein', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 232, 'Du gehst gern raus, aber ungern allein, oder traust dir die Planung noch nicht zu.', 'Beim Gehen redet es sich leicht, und jemand anderes kennt den Weg. Wandervereine und Alpenvereine haben eigene Gruppen nach Alter, Tempo und Interesse.', null, '[]'::jsonb, 'Übliche Angebote von Wander- und Alpenvereinen.', '2026-12-25'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'wandergruppe');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Gruppe in der Nähe suchen', 'Alpenverein, örtlicher Wanderverein, Naturfreunde. Auch Städte ohne Berge haben welche.', null, null, 'easy', 'none', '{}', 1),
  ('Tour nach Zahlen auswählen', 'Für den Anfang bis zwölf Kilometer und 300 Höhenmeter.', null, null, 'easy', 'none', '{}', 2),
  ('Bei der Tourenleitung melden', 'Sag ehrlich, wie fit du bist, und frag, ob Gäste mitdürfen.', null, null, 'easy', 'none', '{}', 3),
  ('Schuhe und Rucksack prüfen', 'Eingelaufene Schuhe, Regenjacke, anderthalb Liter Wasser, Brot, Blasenpflaster.', null, null, 'easy', 'none', '{}', 4),
  ('Erste Tour mitgehen', 'Lauf nicht nur neben einer Person. Nach jeder Pause wechseln.', null, null, 'medium', 'none', '{}', 5),
  ('Nächste Tour eintragen', 'Noch auf dem Rückweg. Nach zwei Touren entscheiden, ob du Mitglied wirst.', null, null, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'wandergruppe';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('balkon-gemuese', 'pack', 'Gemüse vom eigenen Balkon', 'Radieschen, Pflücksalat und eine Tomate. Von März bis August.', 'sprout', 'Hobbys', 'Pflanzen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 233, 'Du hast mindestens ein paar Stunden Sonne auf dem Balkon. Bei Schatten lieber Mangold, Rucola und Schnittlauch.', 'Radieschen sind nach rund vier Wochen fertig, das hält bei Laune. Tomaten dürfen erst nach den Eisheiligen Mitte Mai raus, darum die Reihenfolge.', null, '[{"label": "Öko-Test, Gemüse auf dem Balkon", "url": "https://www.oekotest.de/bauen-wohnen/Gemuese-auf-dem-Balkon-Diese-Sorten-sind-ideal-fuer-Einsteiger_13836_1.html"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'balkon-gemuese');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Februar: Einen Tag lang die Sonne beobachten', 'Morgens, mittags, nachmittags ein Foto. Danach weißt du, was wo wachsen kann.', null, null, 'easy', 'none', '{}', 1),
  ('März: Kübel, Erde und Samen besorgen', 'Für die Tomate mindestens 20 Liter, für Salat reicht ein Balkonkasten. Alle brauchen Löcher im Boden.', null, null, 'medium', 'none', '{}', 2),
  ('März: Pflücksalat säen', 'Dünn mit Erde bedecken und feucht halten.', null, null, 'easy', 'none', '{}', 3),
  ('April: Radieschen säen', 'Zwei Fingerbreit Abstand. Alle zwei Wochen ein paar neue, dann erntest du laufend.', null, null, 'easy', 'none', '{}', 4),
  ('Mai: Erste Ernte', 'Vom Salat nur die äußeren Blätter pflücken, dann wächst er weiter.', null, null, 'easy', 'none', '{}', 5),
  ('Ab 16. Mai: Eine Tomatenpflanze kaufen und einsetzen', 'Busch- oder Cocktailtomate. Tief pflanzen, stützen, sonnig und regengeschützt stellen.', null, null, 'medium', 'none', '{}', 6),
  ('Juni und Juli: Morgens gießen, alle zwei Wochen düngen', 'An die Erde, nicht auf die Blätter. An heißen Tagen auch abends. Leg dir dafür eine tägliche Aufgabe an.', null, null, 'medium', 'none', '{}', 7),
  ('August: Tomaten ernten und notieren, was gut lief', 'Sorte, Platz, Ertrag. Für das nächste Jahr.', null, null, 'easy', 'none', '{}', 8)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'balkon-gemuese';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('zimmerpflanzen', 'routine', 'Pflanzenrunde', 'Einmal pro Woche mit dem Finger in die Erde, dann erst gießen.', 'leaf', 'Hobbys', 'Pflanzen', 'weekly'::public.recurrence, '{6}'::smallint[], 'easy'::public.difficulty, 12, 234, 'Bei dir gehen Pflanzen ein, obwohl du dich kümmerst.', 'Zu viel Wasser ist der häufigste Fehler. Die meisten Zimmerpflanzen vertragen keine Staunässe und wollen erst wieder etwas, wenn die obere Erde angetrocknet ist.', 'Fingerprobe bei den drei durstigsten.', '[{"label": "ZDFheute, Pflegeleichte Zimmerpflanzen", "url": "https://www.zdfheute.de/ratgeber/pflegeleichte-zimmerpflanzen-tipps-anfaenger-100.html"}]'::jsonb, null, '2026-12-24'::date, 'Die Beschäftigung mit Pflanzen gehört zu den dreißig beliebtesten Hobbys in Deutschland.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'zimmerpflanzen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Fingerprobe', 'Zwei Zentimeter tief. Feucht heißt: stehen lassen.', null, 120, 'easy', 'none', '{}', 1),
  ('Gießen, wo es trocken ist', 'Bis es unten herausläuft, nach zehn Minuten den Untersetzer leeren.', null, 300, 'easy', 'none', '{}', 2),
  ('Blätter ansehen', 'Unterseite auch. Klebrig, weiß oder mit Spinnweben: Pflanze einzeln stellen und abduschen.', null, 120, 'easy', 'none', '{}', 3),
  ('Staub abwischen', 'Zwei Pflanzen pro Woche mit feuchtem Tuch.', null, 120, 'easy', 'none', '{}', 4),
  ('Eine Vierteldrehung', 'Dann wachsen sie gerade.', null, 30, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'zimmerpflanzen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('erste-pflanzen', 'pack', 'Die ersten fünf Zimmerpflanzen', 'Robuste Arten am richtigen Platz. In drei Monaten weißt du, ob du ein Händchen hast.', 'sprout', 'Hobbys', 'Pflanzen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 235, 'Du fängst bei null an oder nach mehreren Verlusten neu.', 'Der Platz entscheidet, nicht die Liebe. Darum misst du erst das Licht und kaufst dann.', null, '[{"label": "ZDFheute, Pflegeleichte Zimmerpflanzen", "url": "https://www.zdfheute.de/ratgeber/pflegeleichte-zimmerpflanzen-tipps-anfaenger-100.html"}]'::jsonb, null, '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'erste-pflanzen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Licht prüfen', 'Um die Mittagszeit: Wirft deine Hand einen scharfen Schatten? Hell. Kaum einen? Halbschatten.', null, null, 'easy', 'none', '{}', 1),
  ('Passende Arten aussuchen', 'Sonnig: Bogenhanf. Hell: Einblatt, Fensterblatt. Halbschatten: Glücksfeder, Efeutute.', null, null, 'easy', 'none', '{}', 2),
  ('Bei Tieren und Kleinkindern nachsehen', 'Viele Klassiker sind giftig, auch Efeutute, Einblatt und Fensterblatt.', null, null, 'easy', 'none', '{}', 3),
  ('Mit zwei Pflanzen anfangen', 'Topf mit Loch im Boden, Übertopf darum.', null, null, 'easy', 'none', '{}', 4),
  ('Vier Wochen beobachten', 'Gelbe weiche Blätter: zu nass. Braune Spitzen: zu trocken oder zu heiß.', null, null, 'easy', 'none', '{}', 5),
  ('Drei weitere dazunehmen', 'Oder Ableger tauschen: Efeutute wurzelt im Wasserglas.', null, null, 'easy', 'none', '{}', 6),
  ('Im Frühjahr umtopfen', 'Wenn Wurzeln unten herausschauen. Topf nur zwei Zentimeter größer.', null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'erste-pflanzen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('kraeuter', 'pack', 'Kräuter auf der Fensterbank', 'Drei Töpfe, die länger leben als der aus dem Supermarkt.', 'leaf', 'Hobbys', 'Pflanzen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 236, 'Dein Basilikum hält eine Woche.', 'Im Supermarkttopf stehen zwanzig Pflanzen auf dem Platz von vier. Geteilt haben sie genug Raum und Wasser.', null, '[]'::jsonb, 'Bewährte Gartenpraxis.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'kraeuter');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Drei Kräuter wählen', 'Basilikum und Schnittlauch mögen es feucht, Rosmarin und Thymian trocken. Nicht in einen Topf mischen.', null, null, 'easy', 'none', '{}', 1),
  ('Hellstes Fenster freiräumen', 'Süden oder Westen, im Winter nicht direkt über der Heizung.', null, null, 'easy', 'none', '{}', 2),
  ('Basilikum teilen', 'Ballen in vier Stücke, jedes in einen eigenen Topf mit frischer Erde.', null, null, 'easy', 'none', '{}', 3),
  ('Von unten gießen', 'Wasser in den Untersetzer, nach 20 Minuten Rest weg.', null, null, 'easy', 'none', '{}', 4),
  ('Richtig ernten', 'Ganze Triebspitze über einem Blattpaar abschneiden, nicht einzelne Blätter. Dann wird die Pflanze buschig.', null, null, 'easy', 'none', '{}', 5),
  ('Überschuss einfrieren', 'Gehackt mit etwas Öl in der Eiswürfelform.', null, null, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'kraeuter';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('gemeinschaftsgarten', 'pack', 'Im Gemeinschaftsgarten mitmachen', 'Gärtnern ohne eigenen Garten und mit Leuten, die wissen, wie es geht.', 'sprout', 'Hobbys', 'Pflanzen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 237, 'Du hast keinen Garten oder willst erst lernen, bevor du einen pachtest.', 'Beete, Werkzeug und Wissen sind schon da. An offenen Gartentagen arbeitet man nebeneinander, das macht den Einstieg leicht.', null, '[]'::jsonb, 'Übliche Abläufe in Gemeinschaftsgärten.', '2026-12-25'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'gemeinschaftsgarten');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Garten in der Nähe finden', 'Such nach „Gemeinschaftsgarten“ oder „Urban Gardening“ und deinem Stadtteil.', null, null, 'easy', 'none', '{}', 1),
  ('Offenen Gartentag besuchen', 'Alte Schuhe an, Handschuhe mit. Frag, was heute dran ist.', null, null, 'easy', 'none', '{}', 2),
  ('Regeln klären', 'Eigenes Beet oder alles gemeinsam? Wer gießt, wer erntet, was kostet es im Jahr?', null, null, 'easy', 'none', '{}', 3),
  ('Dreimal mithelfen', 'Unkraut und Kompost sind die besten Plätze zum Reden.', null, null, 'medium', 'none', '{}', 4),
  ('Feste Aufgabe übernehmen', 'Zum Beispiel jeden Donnerstag gießen, von Mai bis September.', null, null, 'easy', 'none', '{}', 5),
  ('Etwas Eigenes pflanzen', 'Radieschen sind nach etwa vier Wochen fertig und verzeihen viel.', null, null, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'gemeinschaftsgarten';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('haekeln', 'pack', 'Eine Mütze häkeln', 'Das erste Stück, das du wirklich trägst. Etwa vier Abende.', 'scissors', 'Hobbys', 'Handarbeit und Werken', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 238, 'Du willst abends etwas mit den Händen tun, das kein Bildschirm ist.', 'Dicke Wolle und eine große Nadel verzeihen Fehler und sind schnell fertig. Eine Mütze ist klein genug, um nicht als Projektleiche zu enden.', null, '[]'::jsonb, 'Übliche Einstiegsempfehlung.', '2026-12-24'::date, 'Handarbeit mit Wolle und Garn gehört zu den dreißig beliebtesten Hobbys in Deutschland.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'haekeln');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Material kaufen', 'Ein Knäuel dicke, helle, glatte Wolle und die Nadel, die auf der Banderole steht. Dunkle Wolle verbirgt die Maschen.', null, null, 'easy', 'none', '{}', 1),
  ('Luftmaschen üben', 'Eine Kette von 30 Stück, bis sie gleichmäßig wird. Dann wieder aufziehen.', null, null, 'easy', 'none', '{}', 2),
  ('Feste Maschen und Stäbchen', 'Ein Probestück von zehn mal zehn Zentimetern.', null, null, 'easy', 'none', '{}', 3),
  ('Kopf messen', 'Umfang minus etwa vier Zentimeter, Wolle dehnt sich.', null, null, 'easy', 'none', '{}', 4),
  ('Mütze häkeln', 'Mit Anleitung für Anfänger*innen, von oben nach unten. Jede Runde Maschen zählen.', null, null, 'medium', 'none', '{}', 5),
  ('Fäden vernähen', 'Mit stumpfer Nadel, hin und zurück.', null, null, 'easy', 'none', '{}', 6),
  ('Tragen oder verschenken', 'Schief ist egal, sie ist handgemacht.', null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'haekeln';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('naehen', 'pack', 'Nähen lernen', 'Erst gerade Nähte, dann eine Tasche, dann eine Hose kürzen.', 'scissors', 'Hobbys', 'Handarbeit und Werken', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 239, 'Eine Maschine steht im Keller oder lässt sich leihen.', 'Baumwolle ohne Dehnung ist am einfachsten. Jersey rutscht und frustriert am Anfang.', null, '[]'::jsonb, 'Üblicher Aufbau von Nähkursen.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'naehen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Maschine kennenlernen', 'Einfädeln, Unterfaden spulen, dreimal hintereinander. Anleitung gibt es für fast jedes Modell als PDF.', null, null, 'easy', 'none', '{}', 1),
  ('Auf Papier üben', 'Ohne Faden Linien nachfahren: gerade, Ecke, Kurve.', null, null, 'easy', 'none', '{}', 2),
  ('Kissenhülle nähen', 'Vier gerade Nähte, Verschluss durch Überlappen.', null, null, 'easy', 'none', '{}', 3),
  ('Stofftasche nähen', 'Henkel mit einem Kreuz annähen, dann hält sie einen Einkauf.', null, null, 'medium', 'none', '{}', 4),
  ('Hose kürzen', 'Vorher waschen, mit Schuhen abstecken, Saum bügeln, dann nähen.', null, null, 'medium', 'none', '{}', 5),
  ('Ein Kleidungsstück reparieren', 'Knopf, Naht, Loch mit Flicken. Das lohnt sich am meisten.', null, null, 'easy', 'none', '{}', 6),
  ('Offene Werkstatt besuchen', 'Viele Städte haben Nähcafés. Dort hilft jemand, wenn die Maschine streikt.', null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'naehen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('moebel-aufarbeiten', 'pack', 'Ein altes Möbelstück aufarbeiten', 'Ein Wochenende, ein Stuhl oder eine Kommode, ein großer Unterschied.', 'hammer', 'Hobbys', 'Handarbeit und Werken', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 240, 'Es ist aus Holz, steht stabil und gefällt dir von der Form.', 'Die Vorbereitung macht das Ergebnis: Auf Fett und altem Lack hält nichts. Bei sehr alten Farben kann Blei enthalten sein, dann nicht trocken schleifen.', null, '[]'::jsonb, 'Übliche Werkpraxis.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'moebel-aufarbeiten');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Stück auswählen und prüfen', 'Wackelt es, zuerst leimen. Kleine Löcher im Holz mit Staub darunter heißen Holzwurm, dann lieber nicht.', null, null, 'easy', 'none', '{}', 1),
  ('Beschläge abbauen', 'Schrauben in Tütchen, vorher ein Foto machen.', null, null, 'easy', 'none', '{}', 2),
  ('Reinigen und schleifen', 'Mit Spülmittel entfetten, dann 120er, danach 180er Papier. In Faserrichtung, mit Maske, draußen.', null, null, 'medium', 'none', '{}', 3),
  ('Entscheiden: Öl, Lasur oder Lack', 'Öl für schönes Holz, Lack für viel Gebrauch.', null, null, 'easy', 'none', '{}', 4),
  ('Erste Schicht dünn auftragen', 'Zwei dünne schlagen eine dicke. Trocknungszeit auf der Dose einhalten.', null, null, 'medium', 'none', '{}', 5),
  ('Zwischenschliff und zweite Schicht', '240er Papier, Staub abwischen.', null, null, 'medium', 'none', '{}', 6),
  ('Zusammenbauen', 'Neue Griffe wirken am meisten. Ölgetränkte Lappen ausgebreitet trocknen, sie können sich selbst entzünden.', null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'moebel-aufarbeiten';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('offene-werkstatt', 'pack', 'In einer offenen Werkstatt anfangen', 'Holz, Fahrrad, Nähen oder Elektronik, mit Maschinen, die du nicht kaufen musst.', 'hammer', 'Hobbys', 'Handarbeit und Werken', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 241, 'Du willst etwas bauen oder reparieren, hast aber weder Platz noch Werkzeug.', 'Neben dir steht jemand, der den Fehler schon einmal gemacht hat. Auch Repair-Cafés suchen Leute, die mithelfen oder es lernen wollen.', null, '[]'::jsonb, 'Übliche Abläufe in offenen Werkstätten und Repair-Cafés.', '2026-12-25'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'offene-werkstatt');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Werkstatt in der Nähe finden', 'Such nach „offene Werkstatt“, „Makerspace“ oder „Repair-Café“ und deiner Stadt.', null, null, 'easy', 'none', '{}', 1),
  ('Zum offenen Abend gehen', 'Erst umsehen, dann fragen, was Material und Nutzung kosten.', null, null, 'easy', 'none', '{}', 2),
  ('Einweisung machen', 'An Säge und Fräse ist sie Pflicht. Lange Haare zusammen, Schmuck ab, keine Handschuhe an drehenden Maschinen.', null, null, 'medium', 'none', '{}', 3),
  ('Kleines Projekt wählen', 'Ein Schneidebrett oder eine kaputte Lampe. Etwas, das an zwei Abenden fertig wird.', null, null, 'easy', 'none', '{}', 4),
  ('Fertig bauen', 'Lass vor dem ersten Schnitt jemanden auf deine Maße schauen.', null, null, 'medium', 'none', '{}', 5),
  ('Jemand anderem helfen', 'Sobald du eine Maschine kennst. Damit gehörst du dazu.', null, null, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'offene-werkstatt';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('schach', 'pack', 'Schach lernen', 'In sechs Wochen von den Regeln zur ersten Partie mit Plan.', 'puzzle', 'Hobbys', 'Spielen und Knobeln', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 242, 'Du kannst die Figuren ziehen oder nicht einmal das.', 'Anfängerpartien entscheiden sich durch übersehene Figuren, nicht durch Eröffnungen. Deshalb kommen Taktikaufgaben vor Theorie.', null, '[]'::jsonb, 'Üblicher Aufbau in Schachkursen.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'schach');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Regeln lernen', 'Auch Rochade, Umwandlung und Patt. Eine halbe Stunde.', null, null, 'easy', 'none', '{}', 1),
  ('Matt mit Dame und Turm üben', 'Gegen den Computer, bis es jedes Mal klappt.', null, null, 'easy', 'none', '{}', 2),
  ('Täglich fünf Taktikaufgaben', 'Auf einer kostenlosen Plattform. Langsam und richtig statt schnell.', null, null, 'medium', 'none', '{}', 3),
  ('Drei Grundregeln anwenden', 'Zentrum besetzen, Springer und Läufer entwickeln, früh rochieren.', null, null, 'easy', 'none', '{}', 4),
  ('Zehn Partien spielen', 'Mindestens zehn Minuten Bedenkzeit. Vor jedem Zug: Was droht?', null, null, 'medium', 'none', '{}', 5),
  ('Eine verlorene Partie ansehen', 'Wo kippte es? Ein Fehler pro Partie reicht zum Lernen.', null, null, 'easy', 'none', '{}', 6),
  ('Schachtreff besuchen', 'Vereine und Cafés freuen sich über Neue.', null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'schach';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('knobelpause', 'routine', 'Knobelpause', 'Ein Rätsel, ein Getränk, fünfzehn Minuten.', 'puzzle', 'Hobbys', 'Spielen und Knobeln', 'daily'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 16, 243, 'Du suchst eine Pause, die nicht im Endlos-Scrollen endet.', 'Ein Rätsel hat ein Ende, ein Feed nicht. Ob Gehirntraining im Alltag klüger macht, ist zweifelhaft. Spaß macht es trotzdem.', 'Eine Zeile Kreuzworträtsel.', '[]'::jsonb, 'Einfache Gewohnheit ohne Wirkversprechen.', '2026-12-24'::date, 'Puzzeln und Rätseln gehört zu den dreißig beliebtesten Hobbys in Deutschland.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'knobelpause');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Rätsel bereitlegen', 'Auf Papier. Sudoku, Kreuzwort, Logikrätsel oder zwanzig Puzzleteile.', null, 20, 'easy', 'none', '{}', 1),
  ('Getränk machen', 'Gehört dazu.', null, 180, 'easy', 'none', '{}', 2),
  ('Knobeln', 'Wecker an, Handy außer Reichweite.', 720, null, 'easy', 'none', '{}', 3),
  ('Aufhören, auch wenn es offen ist', 'Morgen findest du den Fehler sofort.', null, 10, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'knobelpause';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('spiele-regal', 'pack', 'Die ungespielten Spiele durchspielen', 'Videospiele oder Brettspiele: erst spielen, dann neu kaufen.', 'gamepad', 'Hobbys', 'Spielen und Knobeln', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 244, 'Dein Stapel wächst schneller, als du spielst.', 'Nur ein Spiel gleichzeitig und ein ehrlicher Abbruch nach zwei Stunden. Spielen soll keine zweite Aufgabenliste werden.', null, '[]'::jsonb, 'Verbreitete Praxis unter Spieler*innen.', '2026-12-24'::date, 'Gaming gehört zu den dreißig beliebtesten Hobbys in Deutschland.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'spiele-regal');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Liste schreiben', 'Alles, was ungespielt ist. Dahinter grob die Stunden.', null, null, 'easy', 'none', '{}', 1),
  ('Drei auswählen', 'Ein kurzes, ein langes, eins mit anderen zusammen.', null, null, 'easy', 'none', '{}', 2),
  ('Kaufpause vereinbaren', 'Bis alle drei durch oder aussortiert sind.', null, null, 'easy', 'none', '{}', 3),
  ('Erstes Spiel', 'Das kurze. Zwei Stunden testen, dann entscheiden: weiter oder weg.', null, null, 'easy', 'none', '{}', 4),
  ('Zweites Spiel', 'Feste Abende, damit der Rest der Woche frei bleibt.', null, null, 'medium', 'none', '{}', 5),
  ('Drittes Spiel mit anderen', 'Einen Termin ausmachen, bevor ihr das Regelheft öffnet.', null, null, 'medium', 'none', '{}', 6),
  ('Aussortiertes weitergeben', 'Verkaufen, tauschen, verschenken. Ein leeres Fach ist ein gutes Ende.', null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'spiele-regal';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('staedtetrip', 'pack', 'Ein Wochenende in einer Stadt', 'Zwei Nächte, ein Viertel pro Tag. Ohne Marathon durch die Top Ten.', 'compass', 'Hobbys', 'Reisen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 245, 'Du willst raus und hast wenig Zeit zum Planen.', 'Wer nach Vierteln plant statt nach Sehenswürdigkeiten, sitzt weniger in der Bahn. Eine Sache pro Tag ist fest, der Rest ergibt sich.', null, '[]'::jsonb, 'Bewährte Reisepraxis.', '2026-12-24'::date, 'Reisen gehört zu den dreißig beliebtesten Hobbys in Deutschland.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'staedtetrip');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Stadt nach Zugzeit wählen', 'Höchstens vier Stunden. Sechs bis acht Wochen vorher sind Bahntickets oft deutlich günstiger.', null, null, 'easy', 'none', '{}', 1),
  ('Unterkunft im richtigen Viertel', 'Dort, wo du abends sein willst, nicht neben dem Bahnhof.', null, null, 'easy', 'none', '{}', 2),
  ('Drei feste Punkte', 'Einer pro Tag: Museum, Markt, Konzert. Tickets vorher, wenn es Zeitfenster gibt.', null, null, 'easy', 'none', '{}', 3),
  ('Essen vormerken', 'Zwei Adressen pro Viertel auf der Karte speichern. Samstagabend reservieren.', null, null, 'easy', 'none', '{}', 4),
  ('Karte offline laden', 'Dazu Fahrkarten-App der Stadt.', null, null, 'easy', 'none', '{}', 5),
  ('Leicht packen', 'Ein Rucksack, eingelaufene Schuhe. Mehr brauchst du für zwei Nächte nicht.', null, null, 'easy', 'none', '{}', 6),
  ('Hinfahren', 'Erste Stunde ohne Ziel laufen. Danach weißt du, wo du morgen frühstückst.', null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'staedtetrip';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('fernreise', 'pack', 'Eine große Reise vorbereiten', 'Sechs Monate vom Reisepass bis zum Abflug.', 'plane', 'Hobbys', 'Reisen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 246, 'Drei Wochen oder länger, weit weg. Medizinische Fragen klärt eine reisemedizinische Praxis.', 'Pass, Visum und Impfungen haben die längsten Fristen und stehen deshalb vorn. Einreiseregeln ändern sich, das letzte Wort hat das Auswärtige Amt.', null, '[]'::jsonb, 'Übliche Reisevorbereitung.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'fernreise');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Reisepass prüfen', 'Viele Länder verlangen sechs Monate Gültigkeit nach der Einreise. Ein neuer dauert mehrere Wochen.', null, null, 'easy', 'none', '{}', 1),
  ('Reisehinweise lesen', 'Auswärtiges Amt: Sicherheit, Visum, Klima. Regenzeit nachsehen.', null, null, 'easy', 'none', '{}', 2),
  ('Impfberatung vereinbaren', 'Vier bis drei Monate vorher. Manche Impfungen brauchen mehrere Termine, viele Kassen zahlen mit.', null, null, 'easy', 'none', '{}', 3),
  ('Flug buchen', 'Beim Vergleichen Gepäck einrechnen. Buchung direkt bei der Airline macht Umbuchen leichter.', null, null, 'medium', 'none', '{}', 4),
  ('Auslandskrankenversicherung abschließen', 'Kostet für Urlaube oft unter 25 Euro im Jahr. Rücktransport muss drin sein.', null, null, 'easy', 'none', '{}', 5),
  ('Grobe Route', 'Nur erste und letzte Unterkunft fest. Drei Nächte pro Ort als Untergrenze.', null, null, 'medium', 'none', '{}', 6),
  ('Geld klären', 'Zwei verschiedene Karten, Limit fürs Ausland, etwas Bargeld in Dollar oder Euro.', null, null, 'easy', 'none', '{}', 7),
  ('Zu Hause regeln', 'Post, Pflanzen, Schlüssel, Kopien der Dokumente online und bei einer Person.', null, null, 'easy', 'none', '{}', 8),
  ('Packen', 'Eine Woche vorher auslegen, dann ein Drittel zurück in den Schrank.', null, null, 'easy', 'none', '{}', 9)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'fernreise';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('ruhiger-morgen', 'routine', 'Ein ruhiger Morgen', 'Gut zwanzig Minuten ohne Handy, bevor die Welt etwas von dir will.', 'coffee', 'Self-Care', 'Gut in den Tag', 'daily'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 22, 247, 'Dein Tag beginnt mit Nachrichten im Bett. Klappt auch mit fünfzehn Minuten.', 'Die Reihenfolge ist simpel: Licht, Wasser, etwas Bewegung, etwas Schönes. Entscheidend ist nur, dass das Handy bis zum Schluss wartet.', 'Vorhang auf, Glas Wasser, zwei Minuten aus dem Fenster schauen.', '[]'::jsonb, 'Bewährte Alltagspraxis. Dass Tageslicht am Morgen wach macht, ist gut untersucht.', '2026-12-24'::date, 'In der ersten Hälfte 2026 kamen auf YouTube über 450.000 neue Videos zu Morgenroutinen dazu.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'ruhiger-morgen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Handy bleibt liegen', 'Ein eigener Wecker macht das leicht.', null, 10, 'easy', 'none', '{}', 1),
  ('Vorhang auf, Glas Wasser', 'Tageslicht hilft beim Wachwerden, auch an grauen Tagen.', 120, null, 'easy', 'none', '{}', 2),
  ('Bett machen', 'Eine Sache ist schon erledigt.', 90, null, 'easy', 'none', '{}', 3),
  ('Fünf Minuten bewegen', 'Strecken, Sonnengruß oder Musik.', 300, null, 'easy', 'none', '{}', 4),
  ('Kaffee oder Tee im Sitzen', 'Ohne nebenbei etwas zu tun.', 600, null, 'easy', 'none', '{}', 5),
  ('Drei Zeilen schreiben', 'Wie geht es mir, was wird heute gut, was lasse ich weg?', 180, null, 'easy', 'none', '{}', 6),
  ('Jetzt erst das Handy', 'Mit einer Absicht: „Ich schaue nach dem Zug.“', null, 20, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'ruhiger-morgen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('schneller-morgen', 'routine', 'Fertig in zwanzig Minuten', 'Für alle, die lieber länger schlafen. Alles liegt schon bereit.', 'sunrise', 'Self-Care', 'Gut in den Tag', 'weekly'::public.recurrence, '{1,2,3,4,5}'::smallint[], 'easy'::public.difficulty, 18, 248, 'Fünf Uhr aufstehen ist nichts für dich, Hetzen aber auch nicht.', 'Zeit sparst du am Vorabend, nicht am Morgen. Wer nichts entscheiden muss, ist schneller, ohne sich zu beeilen.', 'Zähne, Kleidung, Banane.', '[]'::jsonb, 'Alltagspraxis.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'schneller-morgen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Aufstehen und lüften', 'Beim ersten Klingeln, die Schlummertaste zerstückelt nur die letzten Minuten.', 60, null, 'easy', 'none', '{}', 1),
  ('Bad', 'Waschen, Zähne, Gesicht.', 480, null, 'easy', 'none', '{}', 2),
  ('Anziehen', 'Liegt seit gestern bereit, auch die Socken.', 120, null, 'easy', 'none', '{}', 3),
  ('Frühstück greifen', 'Overnight Oats, Brot oder Obst. Im Sitzen, fünf Minuten.', 360, null, 'easy', 'none', '{}', 4),
  ('Türcheck', 'Schlüssel, Handy, Portemonnaie, Trinkflasche.', 60, null, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'schneller-morgen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('frueher-aufstehen', 'pack', 'Früher aufstehen', 'In vier Wochen eine Stunde früher, in Schritten von fünfzehn Minuten.', 'sunrise', 'Self-Care', 'Gut in den Tag', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 249, 'Du willst morgens Zeit für dich. Bist du eine Nachteule mit freien Zeiten, lohnt es sich vielleicht gar nicht.', 'Früher aufstehen heißt früher schlafen, sonst sammelst du nur Müdigkeit. Kleine Schritte geben der inneren Uhr Zeit, Licht am Morgen hilft ihr dabei.', null, '[]'::jsonb, 'Übliche Empfehlungen aus der Schlafberatung.', '2026-12-24'::date, 'Frühes Aufstehen gehört zu den beliebtesten Themen für 30-Tage-Challenges.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'frueher-aufstehen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Grund aufschreiben', 'Wofür ist die Stunde? „Weil man das so macht“ hält bis Mittwoch.', null, null, 'easy', 'none', '{}', 1),
  ('Schlafbedarf kennen', 'Die meisten Erwachsenen brauchen sieben bis neun Stunden. Rechne die Bettzeit rückwärts aus.', null, null, 'easy', 'none', '{}', 2),
  ('Woche 1: 15 Minuten früher', 'Morgens und abends. Auch am Wochenende.', null, null, 'easy', 'none', '{}', 3),
  ('Licht direkt nach dem Aufstehen', 'Fenster, Balkon oder kurz raus. Im Winter alle Lampen an.', null, null, 'easy', 'none', '{}', 4),
  ('Woche 2 und 3: je 15 Minuten', 'Bist du tagsüber dauernd müde, bleib eine Woche länger auf der Stufe.', null, null, 'medium', 'none', '{}', 5),
  ('Woche 4: letzte 15 Minuten', 'Die gewonnene Zeit für das nutzen, was oben steht. Nicht für Mails.', null, null, 'medium', 'none', '{}', 6),
  ('Ehrlich prüfen', 'Besser gelaunt oder nur früher müde? Zurückgehen ist auch ein Ergebnis.', null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'frueher-aufstehen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('sonntags-reset', 'routine', 'Sonntags alles auf Anfang', 'Etwa 80 Minuten, damit der Montag nicht überfällt.', 'calendar-check', 'Self-Care', 'Gut in den Tag', 'weekly'::public.recurrence, '{7}'::smallint[], 'medium'::public.difficulty, 78, 250, 'Sonntagabend wird dir beim Gedanken an die Woche schwer.', 'Haushalt, Kopf und Körper in dieser Reihenfolge: Erst wird es sichtbar ordentlich, dann im Kalender, dann kommt der angenehme Teil.', 'Kalender ansehen und Kleidung für Montag.', '[]'::jsonb, 'Bewährte Alltagspraxis.', '2026-12-24'::date, 'Als „Sunday Reset“ ist die Routine auf Videoplattformen ein eigener Trend.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'sonntags-reset');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Waschmaschine an', 'Läuft nebenbei. Montag muss nichts mehr trocknen.', null, 300, 'easy', 'none', '{}', 1),
  ('Runde durch die Wohnung', 'Ein Korb, alles hinein, was falsch liegt, dann verteilen.', 900, null, 'easy', 'none', '{}', 2),
  ('Küche und Kühlschrank', 'Spüle leer, Altes weg, Einkaufsliste schreiben.', 900, null, 'easy', 'none', '{}', 3),
  ('Bett frisch beziehen', 'Der beste Teil des Sonntagabends.', null, 480, 'easy', 'none', '{}', 4),
  ('Woche ansehen', 'Termine, drei wichtige Dinge, ein Abend ohne Plan.', 600, null, 'easy', 'none', '{}', 5),
  ('Montag bereitlegen', 'Kleidung, Tasche, Frühstück.', 300, null, 'easy', 'none', '{}', 6),
  ('Lange duschen oder baden', 'Danach ist Wochenende bis zum Einschlafen.', null, 1200, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'sonntags-reset';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('kalt-duschen', 'routine', 'Kalt zum Schluss', 'Dreißig Sekunden am Ende der warmen Dusche.', 'droplets', 'Self-Care', 'Gut in den Tag', 'daily'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, 6, 251, 'Du willst morgens wach werden. Nicht bei Herzkrankheiten, Bluthochdruck, Kälteallergie oder in der Schwangerschaft ohne ärztliches Okay.', 'Der Kältereiz macht wach, das ist gut spürbar. Größere Versprechen zu Immunsystem oder Stoffwechsel sind nicht sauber belegt.', 'Nur Beine und Arme.', '[]'::jsonb, 'Verbreitete Praxis aus der Wasseranwendung. Belege für Gesundheitseffekte sind dünn.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'kalt-duschen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Warm duschen wie immer', 'Nichts ändert sich bis zum Ende.', null, 240, 'easy', 'none', '{}', 1),
  ('Beine zuerst', 'Vom rechten Fuß hoch, dann links.', 10, null, 'easy', 'none', '{}', 2),
  ('Arme, Brust, Rücken', 'Lang ausatmen. Der Reflex, nach Luft zu schnappen, lässt nach.', 20, null, 'easy', 'none', '{}', 3),
  ('Abtrocknen und anziehen', 'Bewegung wärmt schneller als die Heizung.', null, 120, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'kalt-duschen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('pmr', 'routine', 'Muskeln anspannen, loslassen', 'Progressive Muskelentspannung in der Kurzform, im Sitzen oder Liegen.', 'wind', 'Self-Care', 'Stress abbauen', 'daily'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 9, 252, 'Du merkst Stress im Nacken, Kiefer oder Bauch. Bei frischen Verletzungen die Stelle auslassen.', 'Durch den Wechsel spürst du den Unterschied zwischen angespannt und locker. Der Ablauf folgt der Kurzform der AOK. Mit etwas Übung wirkt es schneller.', 'Nur Hände, Schultern, Gesicht. Geht auch am Schreibtisch.', '[{"label": "AOK, Progressive Muskelentspannung Kurzform", "url": "https://krebs.aok.de/fileadmin/user_upload/Progressive_Muskelentspannung_Kurzform.pdf"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'pmr');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Ankommen', 'Hinsetzen oder hinlegen, Augen zu, dreimal lang ausatmen.', 45, null, 'easy', 'none', '{}', 1),
  ('Hände und Arme', 'Fäuste ballen, Arme beugen, kurz halten. Beim Ausatmen loslassen und nachspüren. Zweimal.', 75, null, 'easy', 'none', '{}', 2),
  ('Gesicht', 'Stirn runzeln, Augen zusammenkneifen, Zähne leicht aufeinander. Loslassen. Zweimal.', 75, null, 'easy', 'none', '{}', 3),
  ('Schultern', 'Zu den Ohren ziehen, halten, fallen lassen. Zweimal.', 60, null, 'easy', 'none', '{}', 4),
  ('Beine', 'Fersen in den Boden, Zehen heranziehen, Oberschenkel und Po anspannen. Loslassen. Zweimal.', 75, null, 'easy', 'none', '{}', 5),
  ('Alles auf einmal', 'Einmal den ganzen Körper anspannen, dann alles lösen.', 45, null, 'easy', 'none', '{}', 6),
  ('Nachspüren', 'Von den Zehen bis zum Gesicht durchgehen.', 120, null, 'easy', 'none', '{}', 7),
  ('Zurückkommen', 'Arme und Beine bewegen, strecken, Augen auf.', 30, null, 'easy', 'none', '{}', 8)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'pmr';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('mini-meditation', 'routine', 'Fünf Minuten Atem zählen', 'Die einfachste Form von Meditation: zählen, verlieren, neu anfangen.', 'brain', 'Self-Care', 'Stress abbauen', 'daily'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 5, 253, 'Du willst Meditation ausprobieren, ohne App und Vorwissen.', 'Abschweifen gehört dazu. Das Bemerken und Zurückkommen ist die Übung, nicht der leere Kopf.', 'Zehn Atemzüge.', '[]'::jsonb, 'Klassische Atemübung aus der Meditation.', '2026-12-23'::date, 'Meditation gehört zu den beliebtesten Themen für 30-Tage-Challenges.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'mini-meditation');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Hinsetzen', 'Stuhl reicht. Füße am Boden, Hände auf den Beinen, Blick nach unten.', null, 20, 'easy', 'none', '{}', 1),
  ('Bis zehn zählen', 'Bei jedem Ausatmen eine Zahl. Bei zehn wieder von vorn. Vergessen, wo du warst? Bei eins weiter.', 240, null, 'easy', 'none', '{}', 2),
  ('Ohne Zählen', 'Nur noch den Atem spüren, wo du ihn am deutlichsten merkst.', 60, null, 'easy', 'none', '{}', 3)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'mini-meditation';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('atem-seufzen', 'routine', 'Fünf Minuten seufzen', 'Zweimal einatmen, lang ausatmen. Geht überall im Sitzen.', 'wind', 'Self-Care', 'Stress abbauen', 'daily'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 6, 254, 'Du bist angespannt und willst etwas, das ohne App funktioniert. Wird dir schwindelig, normal weiteratmen.', 'In einer Studie mit 111 Gesunden hob diese Atmung die Stimmung über einen Monat etwas stärker als Achtsamkeitsmeditation. Fünf Minuten am Tag genügten.', 'Drei Seufzer.', '[{"label": "Stanford Medicine, Seufzer-Atmung", "url": "https://med.stanford.edu/news/insights/2023/02/cyclic-sighing-can-help-breathe-away-anxiety.html"}]'::jsonb, null, '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'atem-seufzen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Aufrecht sitzen', 'Schultern fallen lassen.', 20, null, 'easy', 'none', '{}', 1),
  ('Durch die Nase einatmen', 'Bis die Lunge angenehm voll ist, dann noch ein kleiner Schluck Luft obendrauf. Langsam durch den Mund aus, bis alles leer ist.', 280, null, 'easy', 'none', '{}', 2),
  ('Normal weiteratmen', 'Kurz merken, was sich verändert hat.', 40, null, 'easy', 'none', '{}', 3)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'atem-seufzen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('box-atmung', 'routine', 'Vier mal vier atmen', 'Drei Minuten vor einem Gespräch, einer Prüfung oder im Stau.', 'wind', 'Self-Care', 'Stress abbauen', 'none'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 3, 255, 'Du brauchst jetzt einen ruhigen Kopf. Bei Asthma, Herzproblemen oder in der Schwangerschaft das Halten weglassen.', 'Das Zählen beschäftigt den Kopf, der langsame Takt beruhigt den Körper. Im Stehen genauso machbar wie im Sitzen.', 'Zwei Runden.', '[]'::jsonb, 'Klassische Atemübung. Eine ähnliche Variante wurde in kleineren Studien mit gutem Ergebnis geprüft.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'box-atmung');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Einmal ganz ausatmen', 'Damit fängt es an, nicht mit Luftholen.', 10, null, 'easy', 'none', '{}', 1),
  ('Vier Runden mitzählen', 'Vier ein, vier halten, vier aus, vier halten.', 64, null, 'easy', 'none', '{}', 2),
  ('Vier weitere Runden', 'Zu lang? Zähl nur bis drei.', 64, null, 'easy', 'none', '{}', 3),
  ('Normal weiteratmen', 'Füße auf dem Boden spüren.', 30, null, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'box-atmung';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('bodyscan', 'routine', 'Bodyscan im Liegen', 'Fünfzehn Minuten liegen und nacheinander alles spüren.', 'brain', 'Self-Care', 'Stress abbauen', 'weekly'::public.recurrence, '{2,4,7}'::smallint[], 'easy'::public.difficulty, 16, 256, 'Stillsitzen und Atem zählen ist nichts für dich. Wer Traumatisches erlebt hat, macht das besser begleitet.', 'Die Aufmerksamkeit hat eine feste Route, deshalb wandert der Kopf weniger. Der Bodyscan ist Teil bekannter Achtsamkeitskurse.', 'Nur Füße, Hände, Gesicht.', '[]'::jsonb, 'Klassische Übung aus der Achtsamkeitspraxis. Einschlafen ist erlaubt.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'bodyscan');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Hinlegen', 'Decke, Kissen unter die Knie, Licht aus.', 60, null, 'easy', 'none', '{}', 1),
  ('Füße und Beine', 'Warm, kalt, schwer, kribbelig? Nur bemerken.', 210, null, 'easy', 'none', '{}', 2),
  ('Becken, Bauch, Rücken', 'Wo liegst du auf, wo nicht?', 210, null, 'easy', 'none', '{}', 3),
  ('Hände, Arme, Schultern', 'Beim Ausatmen schwerer werden lassen.', 180, null, 'easy', 'none', '{}', 4),
  ('Gesicht', 'Kiefer lösen, Zunge locker, Stirn glatt.', 120, null, 'easy', 'none', '{}', 5),
  ('Alles zusammen', 'Den ganzen Körper atmen spüren.', 90, null, 'easy', 'none', '{}', 6),
  ('Langsam zurück', 'Finger bewegen, strecken, zur Seite rollen.', 60, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'bodyscan';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('abend-journal', 'routine', 'Drei gute Dinge', 'Eine Woche lang jeden Abend drei Dinge, die gut waren, und warum.', 'notebook-pen', 'Self-Care', 'Gedanken sortieren', 'daily'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 9, 257, 'Am Ende des Tages bleibt vor allem hängen, was schiefging.', 'In einer Studie von Martin Seligman und Kolleg*innen fühlten sich Menschen mit dieser Übung noch sechs Monate später etwas glücklicher. Zur Übung gehört das Warum, nicht nur die Liste.', 'Eine Sache mit Warum.', '[{"label": "Greater Good Science Center, Three Good Things", "url": "https://ggia.berkeley.edu/practice/three-good-things"}]'::jsonb, null, '2026-12-23'::date, 'Dankbarkeit gehört zu den beliebtesten Themen für 30-Tage-Challenges.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'abend-journal');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Drei Dinge aufschreiben', 'Von Hand, mit Überschrift. Klein ist völlig in Ordnung: „Die Bahn kam pünktlich.“', 180, null, 'easy', 'none', '{}', 1),
  ('Genauer werden', 'Was genau ist passiert, wer war dabei, wie ging es dir?', 180, null, 'easy', 'none', '{}', 2),
  ('Warum?', 'Wie kam es dazu? Was hattest du damit zu tun?', 180, null, 'easy', 'none', '{}', 3)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'abend-journal';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('vier-abende-schreiben', 'pack', 'Vier Abende schreiben', 'Je zwanzig Minuten über etwas, das dich beschäftigt. Vier Tage hintereinander, dann ist Schluss.', 'pen-line', 'Self-Care', 'Gedanken sortieren', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 258, 'Eine Trennung, ein Streit, eine Entscheidung lässt dich nicht los. Nicht direkt nach einem schweren Erlebnis und nicht, wenn es dich überwältigt. Dann sprich mit jemandem.', 'Das Verfahren geht auf den Psychologen James Pennebaker zurück. Direkt danach kann die Stimmung kurz sinken, das ist bekannt. Wie viel es hilft, ist von Mensch zu Mensch verschieden.', null, '[{"label": "Greater Good Science Center, Expressive Writing", "url": "https://ggia.berkeley.edu/practice/expressive_writing"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'vier-abende-schreiben');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Abend 1: Was ist passiert, und wie geht es dir damit?', '20 Minuten ohne Absetzen. Rechtschreibung ist egal, niemand liest es.', null, null, 'medium', 'none', '{}', 1),
  ('Abend 2: Was hat das mit deinem übrigen Leben zu tun?', 'Beziehungen, Arbeit, früher, morgen. Wiederholen ist erlaubt.', null, null, 'medium', 'none', '{}', 2),
  ('Abend 3: Noch einmal, aus einer anderen Sicht', 'Wie würde es jemand beschreiben, der nur zusieht?', null, null, 'medium', 'none', '{}', 3),
  ('Abend 4: Was nimmst du mit?', 'Danach entscheidest du: aufheben, wegwerfen oder mit jemandem darüber sprechen.', null, null, 'medium', 'none', '{}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'vier-abende-schreiben';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('gedanken-abladen', 'routine', 'Alles aus dem Kopf schreiben', 'Zehn Minuten schreiben, fünf Minuten sortieren.', 'notebook-pen', 'Self-Care', 'Gedanken sortieren', 'weekly'::public.recurrence, '{3,7}'::smallint[], 'easy'::public.difficulty, 17, 259, 'Du hast das Gefühl, tausend Dinge gleichzeitig im Kopf zu halten.', 'Auf Papier wird aus einer Wolke eine Liste, und Listen haben ein Ende. Das Sortieren danach ist der Teil, den viele auslassen.', 'Fünf Minuten schreiben, eine Sache tun.', '[]'::jsonb, 'Verbreitete Methode aus Selbstorganisation und Beratung.', '2026-12-24'::date, 'Schreiben gehört zu den beliebtesten Themen für 30-Tage-Challenges.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'gedanken-abladen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Blatt und Wecker', 'Papier ist besser als das Handy, da ploppt nichts auf.', null, 20, 'easy', 'none', '{}', 1),
  ('Ohne Pause schreiben', 'Termine, Sorgen, Einkauf, Gemeines. Kein Satz muss stimmen.', 600, null, 'easy', 'none', '{}', 2),
  ('Drei Zeichen setzen', 'Haken für „heute“, Kreis für „später“, Strich für „nicht mein Problem“.', 180, null, 'easy', 'none', '{}', 3),
  ('Eine Sache unter zwei Minuten sofort tun', 'Anruf, Überweisung, Nachricht.', 120, null, 'easy', 'none', '{}', 4),
  ('Rest übertragen', 'Aufgaben auf die Liste, Blatt in den Papierkorb.', 90, null, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'gedanken-abladen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('gruebelzeit', 'routine', 'Feste Zeit zum Grübeln', 'Fünfzehn Minuten am Nachmittag, damit der Abend frei bleibt.', 'brain', 'Self-Care', 'Gedanken sortieren', 'daily'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, 13, 260, 'Deine Sorgen melden sich am liebsten nachts. Wenn das seit Wochen Schlaf, Alltag oder Beziehungen belastet: ärztliche oder therapeutische Hilfe holen.', 'Sorgen lassen sich schlecht verbieten, aber vertagen. Die DAK empfiehlt zehn bis fünfzehn feste Minuten am Tag. Kommt abends ein Gedanke, hat er morgen einen Termin.', 'Sorge notieren, Termin für morgen setzen.', '[{"label": "DAK, Overthinking", "url": "https://www.dak.de/dak/gesundheit/koerper-seele/stress/overthinking_223182"}]'::jsonb, null, '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'gruebelzeit');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Hinsetzen, immer am selben Ort', 'Nicht im Bett und nicht nach 19 Uhr.', null, 20, 'easy', 'none', '{}', 1),
  ('Sorgen aufschreiben', 'Alles, was tagsüber vertagt wurde.', 300, null, 'easy', 'none', '{}', 2),
  ('Zwei Stapel', 'Kann ich etwas tun? Ja oder nein.', 120, null, 'easy', 'none', '{}', 3),
  ('Für „Ja“ den ersten Schritt notieren', 'Mit Datum.', 180, null, 'easy', 'none', '{}', 4),
  ('Für „Nein“ einen Satz', '„Das ist gerade offen, und das ist unangenehm.“', 120, null, 'easy', 'none', '{}', 5),
  ('Aufstehen und etwas tun', 'Wasser holen, Fenster auf, kurz raus. Die Zeit ist um.', 60, null, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'gruebelzeit';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('nein-sagen', 'pack', 'Öfter Nein sagen', 'Drei Wochen Übung mit steigender Schwierigkeit.', 'message-square', 'Self-Care', 'Gedanken sortieren', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 261, 'Du sagst zu und ärgerst dich auf dem Heimweg.', 'Der wichtigste Satz ist nicht das Nein, sondern „Ich sage dir morgen Bescheid“. Er verschafft dir Zeit, bevor der Reflex antwortet.', null, '[]'::jsonb, 'Angelehnt an Übungen aus Selbstsicherheitstrainings.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'nein-sagen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Eine Woche Ja-Tagebuch', 'Jede Zusage notieren und daneben: gern, geht so, eigentlich nicht.', null, null, 'easy', 'none', '{}', 1),
  ('Bedenkzeit-Satz üben', '„Ich schau in den Kalender und sag dir morgen Bescheid.“ Dreimal diese Woche benutzen.', null, null, 'easy', 'none', '{}', 2),
  ('Kleines Nein', 'An der Kasse, am Telefon, bei der Umfrage. Freundlich und ohne Grund.', null, null, 'easy', 'none', '{}', 3),
  ('Nein mit Alternative', '„Am Samstag schaffe ich es nicht, beim Tragen am Sonntag helfe ich eine Stunde.“', null, null, 'medium', 'none', '{}', 4),
  ('Ein Nein ohne Begründung', '„Danke, dass du an mich denkst. Diesmal nicht.“ Die Pause danach aushalten.', null, null, 'medium', 'none', '{}', 5),
  ('Das eine große Nein', 'Eine Verpflichtung, die dich seit Monaten drückt, mit Frist abgeben.', null, null, 'hard', 'none', '{}', 6),
  ('Frei gewordene Zeit eintragen', 'Mit etwas für dich. Sonst füllt sie jemand anderes.', null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'nein-sagen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('jahresrueckblick', 'pack', 'Das Jahr zurückblicken', 'Zwei ruhige Stunden zwischen den Jahren, mit Kalender und Fotos.', 'calendar', 'Self-Care', 'Gedanken sortieren', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 262, 'Du willst nicht nur Vorsätze, sondern wissen, was das letzte Jahr war.', 'Die Erinnerung bevorzugt Dezember. Kalender und Fotos bringen auch den März zurück.', null, '[]'::jsonb, 'Verbreitete Reflexionsübung.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'jahresrueckblick');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Zeit und Ort festlegen', 'Zwei Stunden, warmes Getränk, kein Besuch.', null, null, 'easy', 'none', '{}', 1),
  ('Kalender Monat für Monat', 'Pro Monat zwei Stichworte: Ereignis und Gefühl.', null, null, 'easy', 'none', '{}', 2),
  ('Zwölf Fotos aussuchen', 'Eins pro Monat. Nicht das schönste, sondern das wahrste.', null, null, 'easy', 'none', '{}', 3),
  ('Fünf Fragen beantworten', 'Was hat Kraft gegeben? Was hat gekostet? Was war neu? Wer war wichtig? Was lasse ich hier?', null, null, 'easy', 'none', '{}', 4),
  ('Einen Satz fürs neue Jahr', '„Mehr …, weniger …“ reicht.', null, null, 'easy', 'none', '{}', 5),
  ('Eine Sache in den Kalender eintragen', 'Im Januar, mit Uhrzeit. Der Rest darf wachsen.', null, null, 'easy', 'none', '{}', 6),
  ('Umschlag für nächstes Jahr', 'Blatt hinein, Datum drauf, an einen Ort, den du wiederfindest.', null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'jahresrueckblick';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('vision-board', 'pack', 'Ein Bild vom neuen Jahr', 'Collage basteln, dann in drei erste Schritte übersetzen.', 'palette', 'Self-Care', 'Gedanken sortieren', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 263, 'Listen langweilen dich, Bilder nicht.', 'Sich ein Ziel nur schön auszumalen kann den Antrieb sogar bremsen. Deshalb kommt nach der Collage die Frage, was im Weg steht und was du dann tust.', null, '[]'::jsonb, 'Bekanntes Format, ergänzt um die Idee von Hindernis und Plan aus der Motivationsforschung.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'vision-board');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Material sammeln', 'Alte Zeitschriften, Fotos, Schere, Kleber, Karton. Oder digital mit eigenen Bildern.', null, null, 'easy', 'none', '{}', 1),
  ('Dreißig Bilder ausschneiden', 'Schnell und ohne nachzudenken, was dich anzieht.', null, null, 'easy', 'none', '{}', 2),
  ('Zehn behalten', 'Frage: Will ich das, oder sieht es nur gut aus?', null, null, 'easy', 'none', '{}', 3),
  ('Aufkleben', 'In die Mitte kommt das, was am wichtigsten ist.', null, null, 'easy', 'none', '{}', 4),
  ('Zu drei Bildern je ein Hindernis', '„Ich will laufen, aber abends bin ich müde.“', null, null, 'easy', 'none', '{}', 5),
  ('Für jedes ein Wenn-dann', '„Wenn ich dienstags heimkomme, ziehe ich sofort die Laufschuhe an.“', null, null, 'easy', 'none', '{}', 6),
  ('Aufhängen, wo du es siehst', 'Innen an der Schranktür reicht.', null, null, 'easy', 'none', '{}', 7),
  ('Ein Ziel in Done anlegen', 'Nur eins. Die anderen dürfen erst mal Bilder bleiben.', null, null, 'easy', 'none', '{}', 8)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'vision-board';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('handy-zeit', 'pack', 'Drei Wochen, zwei Stunden Handy', 'Messen, begrenzen, danach entscheiden, was bleibt.', 'bell-off', 'Self-Care', 'Weniger Handy', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 264, 'Deine Bildschirmzeit liegt über drei Stunden am Tag und das stört dich.', 'In einer Studie mit 111 Studierenden schliefen die, die drei Wochen höchstens zwei Stunden am Tag am Handy waren, besser und waren etwas weniger gestresst. Danach stieg die Zeit schnell wieder. Darum endet der Plan mit einer festen Regel.', null, '[{"label": "Studie zu weniger Bildschirmzeit, BMC Medicine 2025", "url": "https://pmc.ncbi.nlm.nih.gov/articles/PMC11846175/"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'handy-zeit');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Eine Woche nur messen', 'Einstellungen, Bildschirmzeit. Notier den Schnitt und die drei größten Apps.', null, null, 'easy', 'none', '{}', 1),
  ('Festlegen, was nicht zählt', 'Navigation, Musik, Telefonieren und Arbeit kannst du ausnehmen. Aber vorher entscheiden, nicht währenddessen.', null, null, 'easy', 'none', '{}', 2),
  ('Limits einstellen und Apps verschieben', 'Zeitlimit für die drei größten. Vom Startbildschirm nehmen, Benachrichtigungen nur noch von Menschen.', null, null, 'easy', 'none', '{}', 3),
  ('Ersatz bereitlegen', 'Für Bett, Bahn und Sofa je eine Sache: Buch, Podcast, Strickzeug.', null, null, 'easy', 'none', '{}', 4),
  ('Erste Woche unter zwei Stunden im Schnitt', 'Der Schnitt zählt, nicht jeder Tag.', null, null, 'hard', 'none', '{}', 5),
  ('Zweite Woche', 'Wann greifst du trotzdem hin? Müde, gelangweilt, allein? Schreib es auf.', null, null, 'hard', 'none', '{}', 6),
  ('Dritte Woche', 'Vergleich Schlaf und Laune mit dem Anfang.', null, null, 'hard', 'none', '{}', 7),
  ('Eine Regel wählen, die bleibt', 'Zum Beispiel: kein Handy im Schlafzimmer oder keine sozialen Medien vor zwölf. Eine, die du halten kannst.', null, null, 'medium', 'none', '{}', 8)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'handy-zeit';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('handyfreies-wochenende', 'pack', 'Ein Wochenende ohne Smartphone', 'Von Freitagabend bis Sonntagabend, mit Vorbereitung, damit es klappt.', 'bell-off', 'Self-Care', 'Weniger Handy', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 265, 'Du greifst zum Handy, ohne zu wissen, warum.', 'In einer Bochumer Studie mit 619 Menschen half Weniger-Nutzen sogar länger als ganz verzichten. Sieh das Wochenende also als Test, aus dem eine kleine Dauerregel entsteht.', null, '[{"label": "Ruhr-Universität Bochum, Smartphone-Studie", "url": "https://news.rub.de/english/2022-04-20-psychology-fewer-smartphones-more-well-being"}]'::jsonb, null, '2026-12-24'::date, 'Digital Detox gehört zu den beliebtesten Themen für 30-Tage-Challenges.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'handyfreies-wochenende');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Wichtige Menschen informieren', '„Bin bis Sonntag 18 Uhr nur telefonisch erreichbar.“ Festnetz oder altes Handy nennen.', null, null, 'easy', 'none', '{}', 1),
  ('Ersatz bereitlegen', 'Wecker, Papierkarte, Bargeld, Kamera, Telefonnummern auf einem Zettel.', null, null, 'easy', 'none', '{}', 2),
  ('Drei Dinge planen', 'Mit Leuten verabreden, etwas mit den Händen, etwas draußen. Leere füllt sonst das Handy.', null, null, 'easy', 'none', '{}', 3),
  ('Freitag 18 Uhr: ausschalten', 'Und jemandem geben oder ins Auto legen.', null, null, 'easy', 'none', '{}', 4),
  ('Samstag aushalten', 'Vormittags greift die Hand noch ins Leere. Das lässt nach.', null, null, 'medium', 'none', '{}', 5),
  ('Sonntagabend: drei Sätze notieren', 'Was hat gefehlt? Was war schöner? Was war egal?', null, null, 'easy', 'none', '{}', 6),
  ('Eine Regel behalten', 'Zum Beispiel eine Stunde weniger am Tag oder nie im Schlafzimmer.', null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'handyfreies-wochenende';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('solo-date', 'routine', 'Verabredung mit dir selbst', 'Zwei Stunden allein, etwas, worauf sonst niemand Lust hat.', 'heart', 'Self-Care', 'Zeit für dich', 'weekly'::public.recurrence, '{6}'::smallint[], 'easy'::public.difficulty, 94, 266, 'Du bist immer für andere da oder ungern allein unterwegs.', 'Mit Termin wird aus „irgendwann“ eine Verabredung, die man nicht einfach überbucht.', 'Ein Kaffee allein, ohne Handy.', '[]'::jsonb, 'Verbreitete Gewohnheit.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'solo-date');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Etwas aussuchen', 'Kino, Ausstellung, Flohmarkt, Buchladen, See. Nichts Nützliches.', null, 120, 'easy', 'none', '{}', 1),
  ('Allein hingehen', 'Die ersten zehn Minuten fühlen sich komisch an, danach meist frei.', null, 5400, 'easy', 'none', '{}', 2),
  ('Etwas mitnehmen', 'Eintrittskarte, Kastanie, Satz im Notizbuch.', null, 60, 'easy', 'none', '{}', 3),
  ('Nächste Idee notieren', 'Solange du Lust hast.', null, 30, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'solo-date';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('auszeit-tag', 'pack', 'Ein Tag nur für dich', 'Wellness zu Hause, gut vorbereitet, für fast kein Geld.', 'bath', 'Self-Care', 'Zeit für dich', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 267, 'Ein Wellnesshotel ist gerade nicht drin.', 'Entspannung scheitert an der offenen Spülmaschine. Darum wird am Vortag alles erledigt, was dich sonst ruft.', null, '[]'::jsonb, 'Alltagspraxis.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'auszeit-tag');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Tag blocken', 'Kinder, Tiere und Bereitschaft abgeben. Kalendereintrag: „nicht da“.', null, null, 'easy', 'none', '{}', 1),
  ('Am Vortag vorbereiten', 'Aufräumen, einkaufen, Bett beziehen, Handtücher auf die Heizung.', null, null, 'easy', 'none', '{}', 2),
  ('Vormittag: Bewegung an der Luft', 'Eine Stunde gehen, ohne Ziel.', null, null, 'easy', 'none', '{}', 3),
  ('Mittag: vorgekocht essen', 'Suppe oder Ofengericht, mit Kerze.', null, null, 'easy', 'none', '{}', 4),
  ('Nachmittag: Wasser', 'Baden bei etwa 37 bis 38 Grad, höchstens zwanzig Minuten. Danach eincremen und liegen.', null, null, 'easy', 'none', '{}', 5),
  ('Abend: Buch statt Bildschirm', 'Handy aus seit mittags. Früh ins frische Bett.', null, null, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'auszeit-tag';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('haut-basis', 'routine', 'Hautpflege in drei Schritten', 'Reinigen, eincremen, Sonnenschutz. Mehr braucht es am Morgen nicht.', 'sparkle', 'Self-Care', 'Hautpflege', 'daily'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 2, 268, 'Du willst etwas für deine Haut tun, ohne ein Regal voller Produkte. Bei Ekzemen oder starker Akne hilft die Hautarztpraxis weiter.', 'Hautärzt*innen nennen genau diese drei Schritte als Minimum. Am meisten unterschätzt wird die Menge beim Sonnenschutz: fürs Gesicht ein Teelöffel.', 'Nur Sonnenschutz.', '[{"label": "Cleveland Clinic, Reihenfolge der Hautpflege", "url": "https://health.clevelandclinic.org/proper-skin-care-product-order"}, {"label": "American Academy of Dermatology, Sonnenschutz", "url": "https://www.aad.org/public/diseases/skin-cancer/prevent/sunscreen-apply"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'haut-basis');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Reinigen', 'Lauwarmes Wasser, mildes Waschgel, mit den Fingerspitzen. Trocken tupfen.', 45, null, 'easy', 'none', '{}', 1),
  ('Creme', 'Auf die noch leicht feuchte Haut.', 20, null, 'easy', 'none', '{}', 2),
  ('Sonnenschutz', 'Lichtschutzfaktor 30 oder mehr, ein Teelöffel fürs Gesicht. Ohren und Hals nicht vergessen. Etwa 15 Minuten, bevor du rausgehst.', 40, null, 'easy', 'none', '{}', 3)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'haut-basis';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('morgen-glow', 'routine', 'Koreanische Pflege in 7 Schritten', 'Dünne Schichten, von flüssig nach fest. Für alle, die das Ritual mögen.', 'moon-star', 'Self-Care', 'Hautpflege', 'daily'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, 4, 269, 'Du hast Spaß an Pflege und die Produkte schon da. Neues immer einzeln einführen, dann weißt du, was du nicht verträgst.', 'Ehrlich gesagt: Nötig sind nur Reinigung, Creme und Sonnenschutz. Toner, Essence, Serum und Augencreme sind Kür. Die Reihenfolge folgt der Regel „dünn vor dick“.', 'Reinigung, Creme, Sonnenschutz.', '[{"label": "Cleveland Clinic, Reihenfolge der Hautpflege", "url": "https://health.clevelandclinic.org/proper-skin-care-product-order"}, {"label": "American Academy of Dermatology, Sonnenschutz", "url": "https://www.aad.org/public/diseases/skin-cancer/prevent/sunscreen-apply"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'morgen-glow');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Reinigung', 'Mildes Waschgel mit lauwarmem Wasser einmassieren, abspülen, trocken tupfen.', 60, null, 'easy', 'none', '{}', 1),
  ('Toner', 'Ein paar Tropfen in die Hände geben und ins Gesicht drücken.', 20, null, 'easy', 'none', '{}', 2),
  ('Essence', 'Genauso, dünn. Kurz einziehen lassen.', 30, null, 'easy', 'none', '{}', 3),
  ('Serum', 'Zwei, drei Tropfen. Nur eins, nicht mehrere mischen.', 30, null, 'easy', 'none', '{}', 4),
  ('Augenpflege', 'Mit dem Ringfinger tupfen. Reizt es, reicht die normale Creme.', 15, null, 'easy', 'none', '{}', 5),
  ('Creme', 'Etwa eine Haselnuss, auch auf den Hals.', 30, null, 'easy', 'none', '{}', 6),
  ('Sonnenschutz', 'Lichtschutzfaktor 30 oder mehr, ein Teelöffel fürs Gesicht.', 40, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'morgen-glow';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('grosse-dusche', 'routine', 'Die große Dusche', 'Einmal pro Woche mit allem: Haare, Peeling, Rasur, Creme.', 'bath', 'Self-Care', 'Hautpflege', 'weekly'::public.recurrence, '{7}'::smallint[], 'easy'::public.difficulty, 17, 270, 'Du willst dir einmal in der Woche richtig Zeit nehmen. Bei Ekzemen oder gereizter Haut Peeling und Rasur weglassen.', 'Reihenfolge von oben nach unten, damit du Conditioner und Peeling mit abspülst. Eingecremt wird auf leicht feuchter Haut, das hält die Feuchtigkeit besser.', 'Haare waschen und danach eincremen.', '[]'::jsonb, 'Übliche Pflegereihenfolge. Lauwarm schont die Haut mehr als heiß.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'grosse-dusche');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Alles bereitlegen', 'Handtuch, Creme, frischer Schlafanzug. Haare trocken durchkämmen.', null, 120, 'easy', 'none', '{}', 1),
  ('Haare waschen', 'Shampoo nur auf die Kopfhaut.', 180, null, 'easy', 'none', '{}', 2),
  ('Conditioner in die Längen', 'Bleibt drin, bis der Rest fertig ist.', 60, null, 'easy', 'none', '{}', 3),
  ('Peeling', 'Sanft, kreisend, nicht im Gesicht.', 90, null, 'easy', 'none', '{}', 4),
  ('Rasieren, wer mag', 'Mit Schaum, in Wuchsrichtung, frische Klinge. Nicht auf frisch gepeelter gereizter Haut.', null, 240, 'easy', 'none', '{}', 5),
  ('Ausspülen', 'Zuletzt Conditioner, lauwarm.', 90, null, 'easy', 'none', '{}', 6),
  ('Innerhalb von drei Minuten eincremen', 'Erst abtupfen, dann Körper, Füße nicht vergessen.', 180, null, 'easy', 'none', '{}', 7),
  ('Frischer Schlafanzug, frisches Bett', 'Dafür macht man das.', null, 60, 'easy', 'none', '{}', 8)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'grosse-dusche';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('haare-pflegen', 'routine', 'Haare waschen, richtig', 'Fünf Handgriffe, die Haarbruch vermeiden.', 'droplets', 'Self-Care', 'Haare und Nägel', 'weekly'::public.recurrence, '{3,7}'::smallint[], 'easy'::public.difficulty, 14, 271, 'Haare sind trocken, spröde oder schnell fettig. Bei Haarausfall in Büscheln oder juckender Kopfhaut in die Hautarztpraxis.', 'Die US-Fachgesellschaft für Dermatologie rät: Shampoo auf die Kopfhaut, Conditioner nach jeder Wäsche, nicht trocken rubbeln. Wie oft du wäschst, hängt vom Haartyp ab.', 'Shampoo auf die Kopfhaut, Conditioner in die Spitzen.', '[{"label": "American Academy of Dermatology, Haarpflege", "url": "https://www.aad.org/public/everyday-care/hair-scalp-care/hair/healthy-hair-tips"}]'::jsonb, null, '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'haare-pflegen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Shampoo einmassieren', 'Nur auf die Kopfhaut, mit den Fingerkuppen. Die Längen werden beim Ausspülen sauber.', 90, null, 'easy', 'none', '{}', 1),
  ('Conditioner verteilen', 'Feines Haar: nur Spitzen. Trockenes oder lockiges: ganze Länge.', 90, null, 'easy', 'none', '{}', 2),
  ('Entwirren', 'Grober Kamm, unten anfangen. Locken unter der Dusche, glattes Haar erst leicht angetrocknet.', 90, null, 'easy', 'none', '{}', 3),
  ('In ein Handtuch oder T-Shirt wickeln', 'Drücken statt rubbeln.', 300, null, 'easy', 'none', '{}', 4),
  ('Lufttrocknen oder lauwarm föhnen', 'Mit Hitzeschutz und niedriger Stufe.', null, 300, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'haare-pflegen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('naegel', 'routine', 'Maniküre zu Hause', 'Fünfundzwanzig Minuten, mit oder ohne Farbe.', 'sparkle', 'Self-Care', 'Haare und Nägel', 'weekly'::public.recurrence, '{7}'::smallint[], 'easy'::public.difficulty, 24, 272, 'Nägel reißen oder sehen nie so aus wie beim Profi. Bei Diabetes an den Füßen lieber zur medizinischen Fußpflege.', 'Gefeilt wird trocken, weil nasse Nägel leichter einreißen. Nagelhaut wird geschoben, nicht geschnitten, sie schützt vor Entzündungen.', 'Feilen und eincremen.', '[]'::jsonb, 'Übliche Pflegepraxis.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'naegel');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Alten Lack entfernen', 'Wattepad auflegen, zehn Sekunden warten, abziehen.', null, 120, 'easy', 'none', '{}', 1),
  ('In Form feilen', 'In eine Richtung, nicht hin und her sägen.', 180, null, 'easy', 'none', '{}', 2),
  ('Hände in warmes Wasser', 'Drei Minuten, dann abtrocknen.', 180, null, 'easy', 'none', '{}', 3),
  ('Nagelhaut zurückschieben', 'Mit Holzstäbchen, sanft.', 120, null, 'easy', 'none', '{}', 4),
  ('Creme und Öl einmassieren', 'Vor dem Lackieren die Nägel wieder entfetten.', 120, null, 'easy', 'none', '{}', 5),
  ('Lackieren, wer mag', 'Unterlack, zwei dünne Schichten, Überlack. Je Schicht zwei Minuten warten.', null, 720, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'naegel';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('fusspflege', 'routine', 'Füße pflegen', 'Zwanzig Minuten für die Körperteile, die alles tragen.', 'footprints', 'Self-Care', 'Haare und Nägel', 'weekly'::public.recurrence, '{7}'::smallint[], 'easy'::public.difficulty, 18, 273, 'Raue Fersen, müde Füße. Bei Diabetes, Durchblutungsstörungen oder Wunden bitte nur medizinische Fußpflege.', 'Kurzes warmes Bad, dann feilen, dann cremen. Zu viel Hornhaut abzutragen regt nur neue an.', 'Eincremen und Socken an.', '[]'::jsonb, 'Übliche Pflegepraxis.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'fusspflege');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Fußbad', 'Etwa 37 Grad, höchstens zehn Minuten.', 600, null, 'easy', 'none', '{}', 1),
  ('Abtrocknen, auch zwischen den Zehen', 'Feuchtigkeit dort begünstigt Pilz.', 60, null, 'easy', 'none', '{}', 2),
  ('Hornhaut glätten', 'Bimsstein oder Feile, nicht hobeln. Etwas darf bleiben.', 120, null, 'easy', 'none', '{}', 3),
  ('Nägel gerade kürzen', 'Ecken nicht rund ausschneiden, sonst wachsen sie ein.', null, 180, 'easy', 'none', '{}', 4),
  ('Eincremen', 'Creme mit Urea für die Fersen, nicht zwischen die Zehen. Baumwollsocken darüber.', 120, null, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'fusspflege';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('therapieplatz', 'pack', 'Einen Therapieplatz finden', 'Schritt für Schritt, mit den Nummern, die weiterhelfen.', 'message-circle-heart', 'Self-Care', 'Hilfe holen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 274, 'Dir geht es seit Wochen nicht gut. In einer akuten Krise: 112 oder die Telefonseelsorge unter 0800 111 0 111, rund um die Uhr und kostenlos.', 'Der offizielle Weg beginnt mit der psychotherapeutischen Sprechstunde. Dafür brauchst du keine Überweisung, und die 116117 muss einen Termin innerhalb von vier Wochen vermitteln.', null, '[{"label": "Bundesgesundheitsministerium, Sprechstunde", "url": "https://www.bundesgesundheitsministerium.de/service/begriffe-von-a-z/p/psychotherapeutische-sprechstunde"}]'::jsonb, null, '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'therapieplatz');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Einer vertrauten Person Bescheid sagen', 'Sie kann mittelefonieren, wenn die Kraft fehlt.', null, null, 'easy', 'none', '{}', 1),
  ('116117 anrufen oder online buchen', '„Ich brauche einen Termin für eine psychotherapeutische Sprechstunde.“ Mehr musst du nicht erklären.', null, null, 'easy', 'none', '{}', 2),
  ('Hausarztpraxis einbeziehen', 'Körperliche Ursachen abklären, Krankschreibung besprechen, falls nötig.', null, null, 'easy', 'none', '{}', 3),
  ('Zur Sprechstunde gehen', 'Vorher drei Stichworte: was belastet, seit wann, was es im Alltag verändert. Nach dem Formular mit der Empfehlung fragen.', null, null, 'medium', 'none', '{}', 4),
  ('Bei akutem Bedarf nachfragen', 'Für eine Akutbehandlung darf das Warten höchstens zwei Wochen dauern.', null, null, 'easy', 'none', '{}', 5),
  ('Liste mit Praxen anlegen', 'Telefonsprechzeiten notieren, zwei Anrufe pro Tag. Datum und Antwort aufschreiben, auch Absagen.', null, null, 'medium', 'none', '{}', 6),
  ('Kennenlerntermine nutzen', 'Fühlst du dich ernst genommen? Wechseln ist in dieser Phase normal.', null, null, 'easy', 'none', '{}', 7),
  ('Plan B mit der Krankenkasse', 'Findest du nichts, frag schriftlich nach Kostenerstattung für eine Privatpraxis. Die Absagen sind dafür dein Nachweis.', null, null, 'medium', 'none', '{}', 8)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'therapieplatz';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('zehn-minuten-reset', 'routine', 'Zehn Minuten aufräumen', 'Immer dieselbe Runde, mit Timer. Wenn er klingelt, ist Schluss.', 'sparkles', 'Zuhause', 'Ordnung halten', 'daily'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 10, 275, 'Ihr räumt sonst am Samstag drei Stunden auf.', 'Die Reihenfolge ist Absicht: Der Korb sammelt alles, was woanders hingehört, dann läufst du nur einmal durch die Wohnung.', 'Nur Spüle und Tisch.', '[]'::jsonb, 'Bewährte Haushaltspraxis.', '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'zehn-minuten-reset');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Korb holen', 'Einmal durch das Wohnzimmer. Alles, was nicht hierher gehört, kommt rein.', 120, null, 'easy', 'none', '{}', 1),
  ('Korb ausräumen', 'Raum für Raum. Was keinen Platz hat, bekommt heute einen oder geht weg.', 120, null, 'easy', 'none', '{}', 2),
  ('Küche', 'Geschirr in die Maschine, Arbeitsfläche abwischen, Spüle leer.', 240, null, 'easy', 'none', '{}', 3),
  ('Boden', 'Nur Küche und Eingang fegen.', 90, null, 'easy', 'none', '{}', 4),
  ('Müll an die Tür', 'Er geht mit, wenn du das nächste Mal rausgehst.', null, 30, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'zehn-minuten-reset';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('waesche-runde', 'routine', 'Wäsche an einem Tag', 'Eine Ladung vom Korb bis in den Schrank. Bettwäsche und Handtücher im Wechsel dazu.', 'shirt', 'Zuhause', 'Ordnung halten', 'weekly'::public.recurrence, '{3}'::smallint[], 'medium'::public.difficulty, 24, 276, 'Saubere Wäsche wohnt bei dir auf dem Stuhl.', 'Handtücher, Lappen und Bettwäsche brauchen 60 Grad und Pulver-Vollwaschmittel, denn nur das enthält Bleiche gegen Keime. Alles andere wird auch kälter sauber.', 'Waschen und aufhängen. Falten beim nächsten Film.', '[{"label": "Apotheken Umschau, Wie oft waschen", "url": "https://www.apotheken-umschau.de/familie/freizeit-alltag/bettwaesche-handtuecher-lappen-waschen-so-oft-ist-es-richtig-1472533.html"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'waesche-runde');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Eine Ladung wählen', 'Duschtücher sind nach dem dritten Benutzen dran, Bettwäsche etwa alle zwei Wochen.', null, 120, 'easy', 'none', '{}', 1),
  ('Maschine an, Wecker stellen', 'Auf das Ende des Programms.', null, 60, 'easy', 'none', '{}', 2),
  ('Gleich aufhängen', 'Hemden einmal kräftig ausschütteln, dann sparst du dir das Bügeln oft.', null, 480, 'easy', 'none', '{}', 3),
  ('Trocken? Falten', 'Nach Personen stapeln, nicht nach Sorte.', null, 600, 'easy', 'none', '{}', 4),
  ('In den Schrank', 'Erst dann abhaken.', null, 180, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'waesche-runde';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('papierkram', 'routine', 'Papierkram-Viertelstunde', 'Alle Post, alle Mails mit Anhang, einmal pro Woche.', 'file-text', 'Zuhause', 'Ordnung halten', 'weekly'::public.recurrence, '{4}'::smallint[], 'medium'::public.difficulty, 15, 277, 'Briefe liegen bei dir länger als zwei Wochen.', 'Jeder Brief wird nur einmal angefasst und bekommt sofort eine von drei Entscheidungen. Teuer werden nur die, die liegen bleiben.', 'Nur öffnen und Fristen eintragen.', '[]'::jsonb, 'Bewährte Büropraxis für zu Hause.', '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'papierkram');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Alles öffnen', 'Umschläge und Werbung gleich weg.', null, 120, 'easy', 'none', '{}', 1),
  ('Sofort oder Termin', 'Unter zwei Minuten: jetzt machen. Länger: als Aufgabe mit Frist eintragen, drei Tage Puffer.', null, 420, 'easy', 'none', '{}', 2),
  ('Rechnungen überweisen', 'Zum Fälligkeitstag terminieren, dann ist es erledigt.', null, 180, 'easy', 'none', '{}', 3),
  ('Ablegen', 'Fünf Fächer reichen: Wohnen, Geld, Versicherung, Gesundheit, Arbeit. Neues nach vorn.', null, 180, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'papierkram';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('kueche-abends', 'routine', 'Küche am Abend', 'Zwölf Minuten, damit der Morgen freundlich anfängt.', 'utensils', 'Zuhause', 'Ordnung halten', 'daily'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 12, 278, 'Morgens begrüßt dich die Pfanne von gestern.', 'Die leere Spüle ist das Ziel, nicht die perfekte Küche. Wer nur sie schafft, hat schon gewonnen.', 'Spüle leer.', '[]'::jsonb, 'Bewährte Haushaltspraxis.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'kueche-abends');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Reste einpacken', 'Nach spätestens zwei Stunden in den Kühlschrank.', 90, null, 'easy', 'none', '{}', 1),
  ('Spülmaschine oder Abwasch', 'Große Teile zuerst einweichen.', 360, null, 'easy', 'none', '{}', 2),
  ('Flächen wischen', 'Herd, Arbeitsplatte, Tisch.', 120, null, 'easy', 'none', '{}', 3),
  ('Boden kurz fegen', 'Nur vor Herd und Tisch.', 60, null, 'easy', 'none', '{}', 4),
  ('Morgen vorbereiten', 'Kaffee füllen, Brotdosen hinstellen.', 90, null, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'kueche-abends';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('besuch-in-30', 'routine', 'Besuch kommt in 30 Minuten', 'Die Reihenfolge, in der Gäste es bemerken.', 'home', 'Zuhause', 'Ordnung halten', 'none'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 26, 279, '„Wir sind gerade in der Nähe.“', 'Gäste sehen Flur, Bad und Sofa. Schlafzimmer und Keller sehen sie nicht, also bleiben die Türen zu.', 'Bad und Kaffeetisch.', '[]'::jsonb, 'Alltagserfahrung.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'besuch-in-30');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Fenster auf', 'Überall, zehn Minuten.', 60, null, 'easy', 'none', '{}', 1),
  ('Ein Korb für alles', 'Durch Flur und Wohnzimmer, Korb ins Schlafzimmer, Tür zu.', 420, null, 'easy', 'none', '{}', 2),
  ('Bad', 'WC, Waschbecken, Spiegel, frisches Handtuch, Klopapier.', 420, null, 'easy', 'none', '{}', 3),
  ('Spüle leeren', 'Notfalls in die Spülmaschine stapeln, auch ungespült.', 240, null, 'easy', 'none', '{}', 4),
  ('Boden an sichtbaren Stellen', 'Saugen, nicht wischen.', 240, null, 'easy', 'none', '{}', 5),
  ('Licht und Getränk', 'Kleine Lampen statt Deckenlicht. Wasserkocher an, Fenster zu.', 180, null, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'besuch-in-30';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('betten-beziehen', 'routine', 'Betten frisch beziehen', 'Alle zwei Wochen reicht den meisten, im Sommer wöchentlich.', 'shirt', 'Zuhause', 'Ordnung halten', 'weekly'::public.recurrence, '{7}'::smallint[], 'easy'::public.difficulty, 20, 280, 'Du weißt nicht mehr genau, wann zuletzt.', 'Man schwitzt nachts mehr, als man denkt. Erst lüften, dann beziehen, damit die Feuchtigkeit hinaus kann.', 'Nur die Kissenbezüge.', '[]'::jsonb, 'Übliche Hygieneempfehlung. Bei Hausstaubmilben-Allergie öfter und bei 60 Grad.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'betten-beziehen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Abziehen und Fenster auf', 'Decke übers Fußende hängen.', null, 120, 'easy', 'none', '{}', 1),
  ('Waschmaschine an', '60 Grad für Weißes und bei Allergie, sonst reichen 40.', null, 120, 'easy', 'none', '{}', 2),
  ('Matratze lüften', 'Mindestens zehn Minuten offen, einmal im Quartal drehen und absaugen.', null, 600, 'easy', 'none', '{}', 3),
  ('Beziehen', 'Bezug auf links, Zipfel greifen, umstülpen, schütteln.', null, 300, 'easy', 'none', '{}', 4),
  ('Kissen aufschütteln', 'Heute Abend freust du dich.', null, 30, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'betten-beziehen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('bad-gruendlich', 'routine', 'Bad gründlich putzen', 'Vierzig Minuten in der richtigen Reihenfolge: einweichen, oben, unten, WC zuletzt.', 'bath', 'Zuhause', 'Gründlich putzen', 'weekly'::public.recurrence, '{6}'::smallint[], 'medium'::public.difficulty, 38, 281, 'Du putzt das Bad oft und es glänzt trotzdem nicht.', 'Kalk löst sich durch Zeit, nicht durch Kraft. Deshalb kommt der Essig- oder Zitronenreiniger zuerst drauf und arbeitet, während du oben anfängst.', 'Waschbecken, Armaturen, WC.', '[{"label": "Verbraucherzentrale, Putzmittel", "url": "https://www.verbraucherzentrale.de/putzmittel"}]'::jsonb, null, '2026-12-24'::date, '„Clean with me“-Videos kamen 2024 auf YouTube auf über 250 Millionen Aufrufe.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'bad-gruendlich');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Lüften und ausräumen', 'Alles von Ablagen und Wannenrand. Fenster auf.', null, 120, 'easy', 'none', '{}', 1),
  ('Kalk einweichen', 'Essigreiniger oder Zitronensäure auf Lappen geben, auf Armaturen und Glas legen. Nicht auf Marmor, nie mit Chlorreiniger mischen.', null, 180, 'easy', 'none', '{}', 2),
  ('Spiegel und Ablagen', 'Von oben nach unten, erst trocken abstauben.', null, 360, 'easy', 'none', '{}', 3),
  ('Waschbecken', 'Abfluss und Überlauf nicht vergessen.', null, 300, 'easy', 'none', '{}', 4),
  ('Dusche und Wanne', 'Kalk abwischen, nachspülen, abziehen.', null, 600, 'easy', 'none', '{}', 5),
  ('WC', 'Eigener Lappen. Außen von sauber nach schmutzig, innen unter dem Rand.', null, 300, 'easy', 'none', '{}', 6),
  ('Boden', 'Von hinten zur Tür.', null, 360, 'easy', 'none', '{}', 7),
  ('Handtücher wechseln', 'Bei 60 Grad waschen.', null, 60, 'easy', 'none', '{}', 8)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'bad-gruendlich';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('kueche-gruendlich', 'routine', 'Küche gründlich putzen', 'Eine Dreiviertelstunde für alles, was beim täglichen Abwischen übrig bleibt.', 'spray-can', 'Zuhause', 'Gründlich putzen', 'weekly'::public.recurrence, '{6}'::smallint[], 'medium'::public.difficulty, 47, 282, 'Die Arbeitsplatte ist sauber, die Griffe kleben.', 'Fett braucht Spülmittel, Eingebranntes braucht Wasser und Geduld. Vier Mittel reichen laut Verbraucherzentrale für die ganze Wohnung.', 'Herd, Spüle, Griffe.', '[{"label": "Verbraucherzentrale, Putzmittel", "url": "https://www.verbraucherzentrale.de/putzmittel"}]'::jsonb, null, '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'kueche-gruendlich');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Backblech einweichen', 'Heißes Wasser und Spülmittel, bleibt bis zum Schluss stehen.', null, 120, 'easy', 'none', '{}', 1),
  ('Fronten und Griffe', 'Warmes Wasser mit Spülmittel. Oberkanten der Schränke mitnehmen.', null, 600, 'easy', 'none', '{}', 2),
  ('Herd und Fliesen', 'Eingebranntes erst nass abdecken, dann Scheuerpulver nur auf robusten Flächen.', null, 600, 'easy', 'none', '{}', 3),
  ('Dunstabzug', 'Metallfilter in die Spülmaschine.', null, 180, 'easy', 'none', '{}', 4),
  ('Mikrowelle', 'Schale Wasser mit Zitrone drei Minuten erhitzen, zehn Minuten zu lassen, auswischen.', null, 240, 'easy', 'none', '{}', 5),
  ('Spüle und Mülleimer', 'Sieb reinigen, Eimer auswischen, neuer Schwamm.', null, 420, 'easy', 'none', '{}', 6),
  ('Boden', 'Auch unter der Sockelleiste und hinter dem Müll.', null, 480, 'easy', 'none', '{}', 7),
  ('Backblech abwischen', 'Löst sich jetzt fast von allein.', null, 180, 'easy', 'none', '{}', 8)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'kueche-gruendlich';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('kuehlschrank', 'routine', 'Kühlschrank aufräumen', 'Eine Viertelstunde, am besten vor dem Wocheneinkauf.', 'utensils', 'Zuhause', 'Gründlich putzen', 'weekly'::public.recurrence, '{5}'::smallint[], 'easy'::public.difficulty, 16, 283, 'Hinten steht etwas, das niemand mehr zuordnen kann.', 'Im Kühlschrank gibt es Zonen: unten auf der Glasplatte ist es mit 2 bis 3 Grad am kältesten, in der Tür am wärmsten. Richtig eingeräumt hält alles länger.', 'Nur ein Fach.', '[{"label": "Rossmann, Kühlschrank einräumen", "url": "https://www.rossmann.de/de/guides-inspiration/haushalt/reinigen-und-putzen/kuehlschrank-einraeumen"}]'::jsonb, null, '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'kuehlschrank');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Fach für Fach ausräumen', 'Riechen, schauen, dann entscheiden. Das Mindesthaltbarkeitsdatum ist kein Verfallsdatum.', null, 300, 'easy', 'none', '{}', 1),
  ('Auswischen', 'Warmes Wasser mit Spülmittel, trocken nachreiben. Ablaufloch hinten freimachen.', null, 300, 'easy', 'none', '{}', 2),
  ('Einräumen: unten Fleisch und Fisch', 'Auf der Glasplatte über dem Gemüsefach.', null, 90, 'easy', 'none', '{}', 3),
  ('Mitte Milchprodukte, oben Gekochtes', 'Kurze Haltbarkeit nach vorn.', null, 120, 'easy', 'none', '{}', 4),
  ('Tür: Getränke, Soßen, Butter', 'Milch hält in der Mitte länger.', null, 60, 'easy', 'none', '{}', 5),
  ('Kiste „Zuerst essen“', 'Alles, was weg muss, auf Augenhöhe. Daraus wird das nächste Abendessen.', null, 60, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'kuehlschrank';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('fenster', 'routine', 'Fenster putzen ohne Streifen', 'Zwei Fenster pro Woche statt alle an einem Samstag.', 'spray-can', 'Zuhause', 'Gründlich putzen', 'weekly'::public.recurrence, '{6}'::smallint[], 'medium'::public.difficulty, 16, 284, 'Fensterputzen schiebst du bis zum Besuch der Schwiegereltern.', 'Streifen entstehen, wenn Wasser in der Sonne zu schnell trocknet. An bewölkten Tagen und mit Abzieher klappt es fast von allein.', 'Ein Fenster, nur innen.', '[]'::jsonb, 'Bewährte Haushaltspraxis.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'fenster');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Rahmen zuerst', 'Staub absaugen oder trocken wischen, sonst wird es Matsch.', null, 240, 'easy', 'none', '{}', 1),
  ('Scheibe einwaschen', 'Warmes Wasser mit einem Spritzer Spülmittel.', null, 240, 'easy', 'none', '{}', 2),
  ('Abziehen', 'Von oben in Schlangenlinien, Gummilippe nach jeder Bahn abwischen.', null, 240, 'easy', 'none', '{}', 3),
  ('Kanten trocknen', 'Mit fusselfreiem Tuch.', null, 120, 'easy', 'none', '{}', 4),
  ('Fensterbrett', 'Nach außen lehnen ist tabu, im Zweifel Teleskopstange.', null, 120, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'fenster';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('fruehjahrsputz', 'pack', 'Frühjahrsputz in einer Woche', 'Jeden Tag ein Raum, höchstens anderthalb Stunden.', 'sparkles', 'Zuhause', 'Gründlich putzen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 285, 'Du willst einmal alles, aber nicht das ganze Wochenende dafür.', 'Raum für Raum fertig zu werden fühlt sich besser an als überall halb. In jedem Raum gilt: oben nach unten, trocken vor nass.', null, '[{"label": "Verbraucherzentrale, Putzmittel", "url": "https://www.verbraucherzentrale.de/putzmittel"}]'::jsonb, null, '2026-12-24'::date, '„Clean with me“-Videos kamen 2024 auf YouTube auf über 250 Millionen Aufrufe.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'fruehjahrsputz');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Vorbereiten', 'Vier Mittel genügen: Spülmittel, Allzweckreiniger, Scheuerpulver, Zitronensäure. Dazu Tücher und Musik.', null, null, 'easy', 'none', '{}', 1),
  ('Tag 1: Schlafzimmer', 'Matratze absaugen und wenden, unter dem Bett, Lampen, Vorhänge waschen.', null, null, 'medium', 'none', '{}', 2),
  ('Tag 2: Küche', 'Schränke auswischen, Vorräte durchsehen, Dunstabzug, Backofen.', null, null, 'medium', 'none', '{}', 3),
  ('Tag 3: Bad', 'Fugen, Duschkopf entkalken, Abflüsse, abgelaufene Kosmetik.', null, null, 'medium', 'none', '{}', 4),
  ('Tag 4: Wohnzimmer', 'Regale leer räumen, Polster absaugen, hinter dem Sofa, Heizkörper.', null, null, 'medium', 'none', '{}', 5),
  ('Tag 5: Flur und Eingang', 'Winterschuhe putzen und wegräumen, Garderobe leeren, Türen und Lichtschalter abwischen.', null, null, 'easy', 'none', '{}', 6),
  ('Tag 6: Fenster', 'Nicht in der Sonne. Innen und außen, dann Fensterbretter.', null, null, 'medium', 'none', '{}', 7),
  ('Tag 7: Reste und Feierabend', 'Glas, Papier, Spenden wegbringen. Blumen kaufen.', null, null, 'easy', 'none', '{}', 8)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'fruehjahrsputz';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('wg-wochenplan', 'pack', 'WG-Putzplan', 'Fünf Aufgaben mit klarer Antwort auf die Frage: Wann ist das fertig?', 'house', 'Zuhause', 'Gemeinsam putzen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 286, 'Ihr habt unterschiedliche Vorstellungen von sauber.', 'Streit gibt es selten darüber, ob geputzt wurde, sondern wie. Darum steht bei jeder Aufgabe, was dazugehört. Getrennte Lappen für Küche, Bad und WC empfiehlt auch gesund.bund.de.', null, '[{"label": "gesund.bund.de, Hygiene im Haushalt", "url": "https://gesund.bund.de/haushaltshygiene"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'wg-wochenplan');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Bad putzen', 'WC innen und außen, Waschbecken, Dusche, Spiegel, Boden. Eigener Lappen fürs WC. Haare aus dem Abfluss.', null, null, 'medium', 'weekly', '{6}', 1),
  ('Küche gründlich', 'Herd, Arbeitsfläche, Spüle, Griffe, Boden. Abgelaufenes aus dem Kühlschrank, Lappen bei 60 Grad waschen.', null, null, 'medium', 'weekly', '{3}', 2),
  ('Flur und Gemeinschaftsräume saugen', 'Auch unter dem Tisch und hinter der Tür.', null, null, 'medium', 'weekly', '{6}', 3),
  ('Müll, Papier und Glas wegbringen', 'Fertig, wenn ein neuer Beutel drin ist.', null, null, 'easy', 'weekly', '{1,4}', 4),
  ('Gemeinsame Vorräte einkaufen', 'Klopapier, Spülmittel, Müllbeutel, Öl, Salz. Bon fotografieren und teilen.', null, null, 'medium', 'weekly', '{5}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'wg-wochenplan';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('putzplan-solo', 'pack', 'Putzplan für eine Person', 'Ein bisschen pro Tag, dafür nie wieder ein verlorener Samstag.', 'house', 'Zuhause', 'Gemeinsam putzen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 287, 'Du wohnst allein und putzt bisher, wenn Besuch droht.', 'Jeder Wochentag hat genau eine Sache mit höchstens zwanzig Minuten. Fällt eine aus, wartet sie bis nächste Woche.', null, '[{"label": "Verbraucherzentrale, Putzmittel", "url": "https://www.verbraucherzentrale.de/putzmittel"}]'::jsonb, null, '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'putzplan-solo');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Bad putzen', 'WC, Waschbecken, Spiegel. Dusche reicht jede zweite Woche.', null, null, 'easy', 'weekly', '{1}', 1),
  ('Staub wischen', 'Von oben nach unten, auch Lampen und Bildschirme.', null, null, 'easy', 'weekly', '{2}', 2),
  ('Saugen', 'Ganze Wohnung. Unter dem Bett im Wechsel mit unter dem Sofa.', null, null, 'easy', 'weekly', '{3}', 3),
  ('Küche gründlich', 'Herd, Griffe, Spüle, Kühlschrankfach. Müll raus.', null, null, 'easy', 'weekly', '{4}', 4),
  ('Wäsche waschen', 'Waschen, aufhängen, wegräumen. Erst dann ist sie fertig.', null, null, 'easy', 'weekly', '{6}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'putzplan-solo';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('familien-aufgaben', 'pack', 'Aufgaben für die ganze Familie', 'Auch Kinder tragen bei, mit Aufgaben, die sie wirklich schaffen.', 'users', 'Zuhause', 'Gemeinsam putzen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 288, 'Kinder ab etwa vier Jahren. Am besten in einer gemeinsamen Gruppe anlegen und Aufgaben zuteilen.', 'Kinder helfen gern, wenn es eine echte Aufgabe ist und niemand hinterherputzt. Nehmt das Ergebnis an, auch wenn die Socken nicht passen.', null, '[]'::jsonb, 'Verbreitete Empfehlungen aus der Familienberatung.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'familien-aufgaben');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Tisch decken und abräumen', 'Ab vier Jahren. Alle bringen den eigenen Teller weg.', null, null, 'easy', 'daily', '{}', 1),
  ('Spielzeug zurück in die Kisten', 'Vor dem Abendessen, zehn Minuten mit Musik. Kisten mit Bild beschriften.', null, null, 'easy', 'daily', '{}', 2),
  ('Spülmaschine ausräumen', 'Ab sechs Jahren, scharfe Messer nehmen Erwachsene.', null, null, 'easy', 'daily', '{}', 3),
  ('Socken sortieren', 'Ab vier Jahren als Memory. Danach bringt jede Person den eigenen Stapel weg.', null, null, 'easy', 'weekly', '{3}', 4),
  ('Müll und Papier rausbringen', 'Ab acht Jahren. Dazu gehört, einen neuen Beutel einzusetzen.', null, null, 'easy', 'weekly', '{4}', 5),
  ('Eigenes Zimmer saugen', 'Ab etwa acht Jahren. Vorher alles vom Boden.', null, null, 'medium', 'weekly', '{6}', 6),
  ('Bad putzen', 'Erwachsene oder Jugendliche. Eigener Lappen fürs WC.', null, null, 'medium', 'weekly', '{6}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'familien-aufgaben';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('eine-ecke', 'routine', 'Eine Schublade ausmisten', 'Eine Viertelstunde, ein kleiner Ort. Nie die ganze Wohnung.', 'package', 'Zuhause', 'Ausmisten', 'weekly'::public.recurrence, '{6}'::smallint[], 'easy'::public.difficulty, 12, 289, 'Ausmisten fühlt sich zu groß an, um anzufangen.', 'Leer räumen dreht die Frage um: Du entscheidest, was zurückdarf, statt was wegmuss. Zweifelsfälle bekommen ein Datum statt einer Diskussion.', 'Fünf Dinge, die sofort wegkönnen.', '[]'::jsonb, 'Bewährtes Vorgehen beim Ausmisten.', '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'eine-ecke');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Ort wählen', 'Besteckschublade, Medizinschrank, ein Regalbrett. Klein genug für eine Viertelstunde.', null, 30, 'easy', 'none', '{}', 1),
  ('Alles raus', 'Auf einen freien Tisch. Schublade auswischen.', null, 120, 'easy', 'none', '{}', 2),
  ('Zurück darf nur', 'Was du im letzten Jahr benutzt hast. Von Doppeltem nur das Bessere.', 420, null, 'easy', 'none', '{}', 3),
  ('Zweifelskiste', 'Datum in sechs Monaten drauf. Was dann noch drin ist, geht weg.', null, 60, 'easy', 'none', '{}', 4),
  ('Rest raus aus der Wohnung', 'Spenden, verschenken, wegwerfen. Tüte gleich ins Auto oder an die Tür.', null, 120, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'eine-ecke';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('kleiderschrank', 'pack', 'Kleiderschrank ausmisten', 'Ein Nachmittag, vier Stapel, danach findest du alles.', 'shirt', 'Zuhause', 'Ausmisten', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 290, 'Der Schrank ist voll und du hast nichts anzuziehen.', 'Alles muss einmal raus, sonst rettet sich zu viel. Kaputtes gehört laut Verbraucherzentrale Hamburg in den Restmüll, gut Erhaltenes in Kleiderkammer, Verkauf oder geprüfte Container.', null, '[{"label": "Verbraucherzentrale Hamburg, Alte Kleidung", "url": "https://www.vzhh.de/themen/umwelt-nachhaltigkeit/kleidung-textilien/wohin-den-alten-klamotten"}]'::jsonb, null, '2026-12-24'::date, 'Ausmisten gehört zu den beliebtesten Themen für 30-Tage-Challenges.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'kleiderschrank');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Alles aufs Bett', 'Wirklich alles. Dann musst du bis abends fertig sein.', null, null, 'easy', 'none', '{}', 1),
  ('Vier Stapel bilden', 'Behalten, reparieren, weitergeben, weg. Pro Teil zehn Sekunden: Passt es heute, trage ich es gern?', null, null, 'medium', 'none', '{}', 2),
  ('Unsicheres in eine Kiste', 'Mit Datum auf dem Deckel. In sechs Monaten ungeöffnet weggeben.', null, null, 'easy', 'none', '{}', 3),
  ('Schrank auswischen', 'Und gegen Motten auf Löcher und Gespinste achten.', null, null, 'easy', 'none', '{}', 4),
  ('Einräumen nach Art', 'Hosen zu Hosen, Häufiges in Griffhöhe. Pullover gefaltet, nicht gehängt.', null, null, 'easy', 'none', '{}', 5),
  ('Weitergeben', 'Kleiderkammer, Verkauf oder Container mit FairWertung-, BVSE- oder DZI-Zeichen. Sauber und in Tüten.', null, null, 'easy', 'none', '{}', 6),
  ('Drei echte Lücken notieren', 'Nur die kaufst du nach.', null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'kleiderschrank';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('dreissig-tage-ausmisten', 'pack', '30 Tage ausmisten', 'Tag 1 ein Teil, Tag 30 dreißig. Zusammen sind das 465 Dinge.', 'package', 'Zuhause', 'Ausmisten', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 291, 'Du willst weniger besitzen, aber nicht an einem Wochenende.', 'Die ersten Tage sind lächerlich leicht und bringen dich in Schwung. Kategorien pro Woche verhindern, dass du dich im Keller verlierst.', null, '[]'::jsonb, 'Bekanntes Format, die Zahl ist einfache Rechnung.', '2026-12-24'::date, 'Ausmisten gehört zu den beliebtesten Themen für 30-Tage-Challenges.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'dreissig-tage-ausmisten');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Drei Kisten aufstellen', 'Verschenken, verkaufen, entsorgen. In den Flur, damit du drüberstolperst.', null, null, 'easy', 'none', '{}', 1),
  ('Tag 1 bis 7: 28 Dinge', 'Schubladen und Bad. Abgelaufenes, Doppeltes, Einzelsocken.', null, null, 'easy', 'none', '{}', 2),
  ('Tag 8 bis 14: 77 Dinge', 'Küche und Papier. Dosen ohne Deckel, Anleitungen, Stifte, die nicht schreiben.', null, null, 'medium', 'none', '{}', 3),
  ('Zwischenabgabe', 'Kisten wegbringen, sonst wandert alles zurück.', null, null, 'easy', 'none', '{}', 4),
  ('Tag 15 bis 21: 126 Dinge', 'Kleidung, Bücher, Kabel.', null, null, 'medium', 'none', '{}', 5),
  ('Tag 22 bis 28: 175 Dinge', 'Keller, Dachboden, Erinnerungen. Foto machen, Gegenstand gehen lassen.', null, null, 'hard', 'none', '{}', 6),
  ('Tag 29 und 30: 59 Dinge', 'Jetzt darfst du Schrauben zählen.', null, null, 'hard', 'none', '{}', 7),
  ('Eine Regel behalten', 'Kommt etwas Neues, geht etwas Altes.', null, null, 'easy', 'none', '{}', 8)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'dreissig-tage-ausmisten';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('keller', 'pack', 'Den Keller zurückerobern', 'Zwei Samstage und ein Termin beim Wertstoffhof.', 'package', 'Zuhause', 'Ausmisten', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 292, 'Man kommt nur noch seitlich hinein.', 'Der Abfuhrtermin steht zuerst fest. Mit Frist wird entschieden, ohne Frist wird umgestapelt.', null, '[]'::jsonb, 'Bewährtes Vorgehen beim Entrümpeln.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'keller');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Sperrmüll oder Transporter buchen', 'In zwei bis drei Wochen. In vielen Städten ist eine Abholung im Jahr kostenlos.', null, null, 'easy', 'none', '{}', 1),
  ('Eine freie Ecke schaffen', 'Alles aus einem Quadratmeter raus. Dort beginnt die Ordnung.', null, null, 'easy', 'none', '{}', 2),
  ('Samstag 1: sortieren', 'Behalten, verkaufen, verschenken, weg. Kartons öffnen, die seit dem letzten Umzug zu sind: Das meiste wird nicht vermisst.', null, null, 'hard', 'none', '{}', 3),
  ('Schadstoffe trennen', 'Farben, Akkus, alte Lampen und Elektrogeräte zum Wertstoffhof oder Händler.', null, null, 'easy', 'none', '{}', 4),
  ('Samstag 2: Regal und Kisten', 'Durchsichtig, beschriftet, 20 Zentimeter über dem Boden wegen Feuchtigkeit.', null, null, 'medium', 'none', '{}', 5),
  ('Lageplan an die Tür', 'Regal 1: Camping. Regal 2: Weihnachten. Zwei Minuten Arbeit, jahrelang Ruhe.', null, null, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'keller';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('fotos-ordnen', 'pack', 'Digitale Fotos ordnen', 'Vom Chaos aus 20.000 Bildern zu einer Sammlung, die du wiederfindest.', 'image', 'Zuhause', 'Digital aufräumen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 293, 'Dein Speicher ist voll und das eine Bild unauffindbar.', 'Erst sichern, dann löschen. Danach nach Jahren vorgehen, weil jede feinere Ordnung am Umfang scheitert.', null, '[]'::jsonb, 'Übliche Praxis, angelehnt an die 3-2-1-Regel für Sicherungen.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'fotos-ordnen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Alles an einen Ort', 'Altes Handy, Laptop, Cloud, Speicherkarten auf eine Festplatte kopieren.', null, null, 'easy', 'none', '{}', 1),
  ('Zweite Kopie anlegen', 'Auf ein anderes Gerät oder in die Cloud. Erst danach wird gelöscht.', null, null, 'easy', 'none', '{}', 2),
  ('Doppeltes und Screenshots löschen', 'Viele Foto-Apps finden Duplikate von allein.', null, null, 'easy', 'none', '{}', 3),
  ('Jahr für Jahr durchgehen', 'Zwanzig Minuten pro Abend. Aus zehn gleichen Bildern bleiben zwei.', null, null, 'medium', 'none', '{}', 4),
  ('Pro Jahr einen Ordner „Beste“', 'Höchstens fünfzig Bilder. Den schaut man sich wirklich an.', null, null, 'easy', 'none', '{}', 5),
  ('Automatische Sicherung einschalten', 'Und einmal testen, ob du ein Bild zurückholen kannst.', null, null, 'easy', 'none', '{}', 6),
  ('Ein Bild drucken', 'Das schönste, für die Wand oder die Großeltern.', null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'fotos-ordnen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('passwoerter', 'pack', 'Passwörter in Ordnung bringen', 'Zwei Abende, danach merkst du dir nur noch eins.', 'key', 'Zuhause', 'Digital aufräumen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 294, 'Du benutzt dasselbe Passwort mit wechselnder Zahl am Ende.', 'Ein Passwortmanager erzeugt für jedes Konto ein eigenes, langes Passwort. Zuerst kommt das E-Mail-Konto dran, weil sich darüber alle anderen zurücksetzen lassen.', null, '[{"label": "Verbraucherzentrale, Passwort-Manager", "url": "https://www.verbraucherzentrale.de/passwort-manager"}]'::jsonb, null, '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'passwoerter');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Passwortmanager auswählen', 'Mit Ende-zu-Ende-Verschlüsselung. Verbraucherzentrale NRW und BSI haben mehrere verglichen.', null, null, 'easy', 'none', '{}', 1),
  ('Hauptpasswort erfinden', 'Lang und nirgends sonst benutzt, etwa fünf zufällige Wörter. Auf Papier an einen sicheren Ort.', null, null, 'easy', 'none', '{}', 2),
  ('E-Mail-Konto absichern', 'Neues Passwort und Zwei-Faktor-Anmeldung. Wiederherstellungscodes ausdrucken.', null, null, 'easy', 'none', '{}', 3),
  ('Bank, Bezahldienste und Shops umstellen', 'Die mit deinem Geld zuerst.', null, null, 'medium', 'none', '{}', 4),
  ('Rest nach und nach', 'Immer wenn du dich irgendwo anmeldest, ein neues erzeugen lassen.', null, null, 'easy', 'none', '{}', 5),
  ('Alte Konten löschen', 'Im Postfach nach „Willkommen bei“ suchen.', null, null, 'easy', 'none', '{}', 6),
  ('Vertrauensperson einweihen', 'Wo liegt der Zettel, falls dir etwas passiert?', null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'passwoerter';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('handy-aufraeumen', 'pack', 'Handy aufräumen', 'Ein Abend gegen vollen Speicher und 87 Apps.', 'phone', 'Zuhause', 'Digital aufräumen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 295, '„Speicher fast voll“ ist deine häufigste Nachricht.', 'Videos und Chatverläufe brauchen am meisten Platz, nicht Apps. Deshalb geht es dort los.', null, '[]'::jsonb, 'Bewährtes Vorgehen.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'handy-aufraeumen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Sicherung prüfen', 'Letztes Backup nachsehen, notfalls jetzt starten.', null, null, 'easy', 'none', '{}', 1),
  ('Speicherliste öffnen', 'In den Einstellungen nach Größe sortieren. Die ersten fünf bringen fast alles.', null, null, 'easy', 'none', '{}', 2),
  ('Lange Videos und Chat-Medien löschen', 'Messenger zeigen große Dateien in ihren Einstellungen an.', null, null, 'easy', 'none', '{}', 3),
  ('Apps ausmisten', 'Drei Monate nicht benutzt: weg. Abo vorher separat kündigen, Löschen beendet es nicht.', null, null, 'easy', 'none', '{}', 4),
  ('Startseite neu bauen', 'Nur, was du bewusst öffnest. Alles andere in die Suche.', null, null, 'easy', 'none', '{}', 5),
  ('Berechtigungen prüfen', 'Standort, Mikrofon, Kontakte. Vieles davon braucht die App nicht.', null, null, 'easy', 'none', '{}', 6),
  ('Benachrichtigungen kürzen', 'Nur Menschen, keine Firmen.', null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'handy-aufraeumen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('energie-sparen', 'pack', 'Strom und Wärme sparen', 'Zehn Handgriffe in zwei Wochen, die meisten kosten nichts.', 'zap', 'Zuhause', 'Energie sparen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 296, 'Die Nachzahlung war unangenehm. Geht auch zur Miete.', 'Die Werte stammen von der Verbraucherzentrale: Beim Kühlschrank reichen 7 Grad im oberen Fach, jedes Grad kälter kostet rund sechs Prozent mehr Strom.', null, '[{"label": "Verbraucherzentrale, Strom sparen", "url": "https://www.verbraucherzentrale.de/wissen/energie/strom-sparen/strom-sparen-im-haushalt-einfache-tipps-10734"}]'::jsonb, null, '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'energie-sparen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Zählerstand notieren', 'Strom und, wenn möglich, Heizung. In vier Wochen wieder.', null, null, 'easy', 'none', '{}', 1),
  ('Kühlschrank auf 7, Gefrierfach auf minus 18 Grad', 'Mit Thermometer prüfen, die Zahlen am Regler sind keine Gradangaben.', null, null, 'easy', 'none', '{}', 2),
  ('Lampen tauschen', 'LED braucht bis zu 90 Prozent weniger als Halogen. Zuerst dort, wo lange Licht brennt.', null, null, 'easy', 'none', '{}', 3),
  ('Waschen umstellen', '30 Grad reichen oft, Maschine voll, Eco-Programm. Lufttrocknen statt Trockner.', null, null, 'easy', 'none', '{}', 4),
  ('Steckerleisten mit Schalter', 'Fernseher, Konsole, Büro. Vernetzte Geräte ziehen auch im Standby oft mehr als ein halbes Watt.', null, null, 'easy', 'none', '{}', 5),
  ('WLAN nachts abschalten', 'Per Zeitplan im Router, ohne Stecker zu ziehen.', null, null, 'easy', 'none', '{}', 6),
  ('Heizkörper freiräumen und entlüften', 'Kein Sofa davor, keine Vorhänge darüber.', null, null, 'easy', 'none', '{}', 7),
  ('Zweiter Zählerstand', 'Hochrechnen und mit dem Vorjahr vergleichen.', null, null, 'easy', 'none', '{}', 8)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'energie-sparen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('richtig-lueften', 'routine', 'Richtig lüften', 'Zwei bis drei Mal am Tag, ganz auf statt gekippt.', 'wind', 'Zuhause', 'Energie sparen', 'daily'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 6, 297, 'Beschlagene Fenster, muffige Luft oder Schimmel in der Ecke.', 'Kurz und weit offen tauscht die Luft, ohne dass Wände auskühlen. Dauerhaft gekippte Fenster kosten Wärme und fördern Schimmel am Rahmen.', 'Fünf Minuten im Schlafzimmer nach dem Aufstehen.', '[]'::jsonb, 'Übliche Empfehlung von Energieberatungen.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'richtig-lueften');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Heizung runter', 'Thermostat zu, solange das Fenster offen ist.', null, 30, 'easy', 'none', '{}', 1),
  ('Fenster ganz öffnen', 'Am besten gegenüberliegende zugleich. Im Winter reichen fünf Minuten, im Frühling eher fünfzehn.', 300, null, 'easy', 'none', '{}', 2),
  ('Schließen und Heizung zurück', 'Auf den Wert von vorher, nicht höher.', null, 30, 'easy', 'none', '{}', 3),
  ('Nach Dusche und Kochen sofort', 'Tür zum Rest der Wohnung zu, Fenster auf.', null, 20, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'richtig-lueften';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('zimmer-streichen', 'pack', 'Ein Zimmer streichen', 'Ein Wochenende, zwei Anstriche, keine Farbe auf dem Parkett.', 'paint', 'Zuhause', 'Reparieren und verschönern', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 298, 'Wände ohne Schimmel und ohne lose Tapete. Zur Miete vorher in den Vertrag sehen.', 'Abkleben und Abdecken dauern länger als das Streichen. Wer dort spart, bezahlt mit Terpentin und Laune.', null, '[]'::jsonb, 'Übliche Heimwerkerpraxis.', '2026-12-24'::date, 'Heimwerken gehört zu den dreißig beliebtesten Hobbys in Deutschland.')
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'zimmer-streichen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Fläche ausrechnen', 'Umfang mal Höhe. Reichweite steht auf dem Eimer, für zwei Anstriche verdoppeln.', null, null, 'easy', 'none', '{}', 1),
  ('Farbe testen', 'Probe auf Papier, einen Tag an verschiedenen Wänden ansehen. Trocken ist sie anders.', null, null, 'easy', 'none', '{}', 2),
  ('Raum vorbereiten', 'Möbel in die Mitte, Folie, Kreppband an Leisten, Rahmen und Schaltern. Sicherung für Steckdosen raus.', null, null, 'medium', 'none', '{}', 3),
  ('Löcher füllen', 'Spachtelmasse, trocknen lassen, glatt schleifen, Staub ab.', null, null, 'easy', 'none', '{}', 4),
  ('Decke, dann Ecken, dann Fläche', 'Ecken mit Pinsel vorstreichen und gleich nass in nass rollen, sonst sieht man Ränder.', null, null, 'medium', 'none', '{}', 5),
  ('Zweiter Anstrich', 'Nach der Trockenzeit auf dem Eimer, meist vier bis sechs Stunden.', null, null, 'medium', 'none', '{}', 6),
  ('Klebeband abziehen, solange die Farbe feucht ist', 'Schräg und langsam.', null, null, 'easy', 'none', '{}', 7),
  ('Rest aufheben', 'Im Glas mit Farbnamen und Raum. Für die Macke in zwei Jahren.', null, null, 'easy', 'none', '{}', 8)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'zimmer-streichen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('kleine-reparaturen', 'pack', 'Die Liste kleiner Reparaturen', 'Ein Samstag für alles, was seit Monaten tropft, quietscht und wackelt.', 'wrench', 'Zuhause', 'Reparieren und verschönern', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 299, 'Du weißt genau, welche Tür gemeint ist. Strom und Gas macht der Fachbetrieb.', 'Das Material auf einmal zu besorgen spart die drei Wege, an denen es bisher scheiterte.', null, '[]'::jsonb, 'Übliche Heimwerkerpraxis. In Mietwohnungen Mängel zuerst der Vermieterseite melden.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'kleine-reparaturen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Rundgang mit Zettel', 'Jeder Raum, jede Schublade, jede Türklinke. Foto von jedem Teil.', null, null, 'easy', 'none', '{}', 1),
  ('Aussortieren', 'Was ist Sache der Vermieterseite, was braucht Fachleute, was kannst du?', null, null, 'easy', 'none', '{}', 2),
  ('Einmal einkaufen', 'Dichtungen, Schrauben, Holzleim, Silikonspray, Filzgleiter, Glühlampen. Altes Teil mitnehmen.', null, null, 'easy', 'none', '{}', 3),
  ('Quietschen und Wackeln', 'Scharniere fetten, Schrauben nachziehen, Filzgleiter kleben.', null, null, 'easy', 'none', '{}', 4),
  ('Tropfenden Hahn abdichten', 'Vorher Wasser abdrehen und einmal öffnen, um zu prüfen, ob es wirklich zu ist.', null, null, 'medium', 'none', '{}', 5),
  ('Bilder aufhängen', 'Wasserwaage. Vor dem Bohren mit Ortungsgerät nach Leitungen suchen, nie senkrecht über Steckdosen.', null, null, 'easy', 'none', '{}', 6),
  ('Repair-Café besuchen', 'Für Toaster, Lampe und Rad. Hilfe ist kostenlos, Spenden sind willkommen.', null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'kleine-reparaturen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('umzug', 'pack', 'Umzug mit allen Fristen', 'Von der Kündigung bis zur Kaution, rückwärts vom Umzugstag geplant.', 'package', 'Zuhause', 'Umziehen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 300, 'Der neue Mietvertrag ist unterschrieben oder kurz davor.', 'Teuer werden vergessene Fristen: die Kündigung, die Anmeldung innerhalb von zwei Wochen und fehlende Zählerstände. Die stehen hier an der richtigen Stelle.', null, '[{"label": "Verbraucherzentrale, Umzugs-Checkliste", "url": "https://www.verbraucherzentrale.de/umzugs-checkliste"}, {"label": "Stadt Heidelberg, Wohnsitz anmelden", "url": "https://www.heidelberg.de/-/Verfahrensbeschreibung/wohnsitz-anmelden/vbid6022371"}, {"label": "Stiftung Warentest, Wohnung kündigen und zurückgeben", "url": "https://www.test.de/Mietvertrag-kuendigen-Wohnung-kuendigen-und-zurueckgeben-1734670-0/"}, {"label": "Haus & Grund, Übergabeprotokoll", "url": "https://www.hausundgrund.de/wohnungsuebergabeprotokoll"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'umzug');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('3 Monate vorher: Alte Wohnung kündigen', 'Schriftlich mit Unterschrift, eine E-Mail reicht nicht. Sie muss bis zum dritten Werktag ankommen, damit der Monat noch zählt.', null, null, 'medium', 'none', '{}', 1),
  ('2 Monate vorher: Helfende oder Umzugsfirma festmachen', 'Monatsende und Wochenende sind am teuersten. Bei Firmen drei Angebote mit Festpreis.', null, null, 'medium', 'none', '{}', 2),
  ('6 Wochen vorher: Internet und Strom ummelden', 'Internet zuerst, ein Anschluss dauert oft Wochen.', null, null, 'medium', 'none', '{}', 3),
  ('4 Wochen vorher: Ausmisten und Sperrmüll bestellen', 'Was du nicht einpackst, musst du nicht tragen.', null, null, 'hard', 'none', '{}', 4),
  ('2 Wochen vorher: Nachsendeauftrag stellen', 'Dazu Bank, Arbeitgeber, Krankenkasse, Versicherungen informieren.', null, null, 'easy', 'none', '{}', 5),
  ('2 Wochen vorher: Halteverbot und Schlüsselübergabe klären', 'Das Halteverbot beantragst du bei der Stadt.', null, null, 'easy', 'none', '{}', 6),
  ('1 Woche vorher: Kisten packen', 'Bücher in kleine Kisten, höchstens 20 Kilo. Raum und Inhalt auf die Seite schreiben. Ein Koffer für die ersten zwei Tage.', null, null, 'hard', 'none', '{}', 7),
  ('Einzug: Zählerstände und Mängel fotografieren', 'Raum für Raum ins Protokoll, beide unterschreiben. Gleichzeitig die Bestätigung der Vermietung fürs Amt geben lassen.', null, null, 'easy', 'none', '{}', 8),
  ('Auszug: Übergabeprotokoll machen', 'Zustand, Zählerstände, Zahl der Schlüssel, Unterschriften. Nichts unterschreiben, was du anders siehst.', null, null, 'medium', 'none', '{}', 9),
  ('Innerhalb von 2 Wochen: Wohnsitz anmelden', 'Mit Ausweis und Wohnungsgeberbestätigung, kostenlos. Termin schon vor dem Umzug buchen. In manchen Städten geht es online.', null, null, 'medium', 'none', '{}', 10),
  ('Nach dem Einzug: Rundfunkbeitrag ändern', 'Bei einer WG oder mit Partner*in zahlt nur eine Person.', null, null, 'easy', 'none', '{}', 11),
  ('Nach 6 Monaten: Nach der Kaution fragen', 'Gerichte geben der Vermietung meist zwei bis sechs Monate. Einen Teil darf sie für offene Nebenkosten länger behalten.', null, null, 'easy', 'none', '{}', 12)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'umzug';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('wohnung-finden', 'pack', 'Eine Mietwohnung finden', 'Alles bereitlegen, bevor die richtige Anzeige kommt. Dann zählt nur noch Tempo.', 'key', 'Zuhause', 'Umziehen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 301, 'Du suchst in einer Stadt, in der sich viele auf eine Wohnung bewerben.', 'Gute Anzeigen sind nach Stunden voll. Und du musst nicht alles preisgeben: Fragen nach Familienplanung, Religion oder Herkunft sind nicht erlaubt.', null, '[{"label": "Berliner MieterGemeinschaft, Wohnungsbewerbung", "url": "https://bmgev.de/mietrecht/tipps/wohnungsbewerbung"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'wohnung-finden');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Höchstmiete, Muss und Kann festlegen', 'Rechne mit der Warmmiete plus Strom und Internet. Höchstens drei Muss.', null, null, 'easy', 'none', '{}', 1),
  ('Mappe als PDF anlegen', 'Selbstauskunft, Einkommensnachweis, Bestätigung ohne Mietschulden oder Kontoauszüge mit geschwärzten übrigen Buchungen.', null, null, 'medium', 'none', '{}', 2),
  ('Schufa-Auskunft für Vermieter*innen besorgen', 'Nur den Teil weitergeben, der für die Vermietung gedacht ist, nicht die Seite mit Konten und Verträgen.', null, null, 'easy', 'none', '{}', 3),
  ('Kurze Vorstellung schreiben', 'Fünf Sätze: wer einzieht, Beruf, ab wann, warum diese Wohnung. Zwei persönliche Sätze pro Anzeige anpassen.', null, null, 'easy', 'none', '{}', 4),
  ('Suchaufträge mit Benachrichtigung einrichten', 'Auf den Portalen, dazu Genossenschaften und städtische Gesellschaften. Dort gibt es oft Wartelisten.', null, null, 'easy', 'none', '{}', 5),
  ('20 Menschen Bescheid sagen', 'Mit konkreter Angabe: Viertel, Zimmer, Preis, ab wann. Viele Wohnungen werden nie inseriert.', null, null, 'medium', 'none', '{}', 6),
  ('Zu fünf Besichtigungen gehen', 'Wasserdruck, Handynetz, Fenster, Schimmel in den Ecken. Unterlagen erst dort oder danach schicken, nie Geld vor der Besichtigung.', null, null, 'hard', 'none', '{}', 7),
  ('Mietvertrag prüfen und unterschreiben', 'Staffelmiete, Kündigungsverzicht, Kaution höchstens drei Kaltmieten. Im Zweifel zum Mieterverein.', null, null, 'medium', 'none', '{}', 8)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'wohnung-finden';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('erste-wohnung', 'pack', 'Die erste eigene Wohnung einrichten', 'Was du am ersten Abend brauchst und was drei Monate warten kann.', 'key', 'Zuhause', 'Umziehen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 302, 'Du ziehst zum ersten Mal allein aus.', 'Wer erst wohnt und dann kauft, kauft seltener falsch. Der Plan trennt deshalb nach Woche und nicht nach Raum.', null, '[]'::jsonb, 'Bewährte Praxis. Viele Dinge gibt es gebraucht oder geschenkt.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'erste-wohnung');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Ausmessen', 'Türen, Nischen, Fenster, Waschmaschinenanschluss. Mit Skizze ins Handy.', null, null, 'easy', 'none', '{}', 1),
  ('Erste Nacht', 'Matratze, Bettzeug, Lampe, Klopapier, Handtuch, Duschvorhang, Ladegerät.', null, null, 'easy', 'none', '{}', 2),
  ('Erste Woche: Küche', 'Topf, Pfanne, Messer, Brett, zwei Teller, Tassen, Besteck, Dosenöffner, Spülzeug.', null, null, 'easy', 'none', '{}', 3),
  ('Verträge', 'Strom anmelden, Internet mit Vorlauf bestellen, Rundfunkbeitrag, Privathaftpflicht.', null, null, 'medium', 'none', '{}', 4),
  ('Ummelden', 'Innerhalb von zwei Wochen nach dem Einzug, mit Bestätigung der Vermieterseite.', null, null, 'easy', 'none', '{}', 5),
  ('Werkzeugkiste', 'Schraubendreher, Hammer, Zange, Wasserwaage, Maßband, Dübel. Bohrmaschine leihen.', null, null, 'easy', 'none', '{}', 6),
  ('Erster Monat: Möbel', 'Tisch, Stuhl, Schrank. Gebraucht zuerst suchen.', null, null, 'medium', 'none', '{}', 7),
  ('Nach drei Monaten: der Rest', 'Bilder, Teppich, Regale. Jetzt weißt du, wie du dort lebst.', null, null, 'easy', 'none', '{}', 8)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'erste-wohnung';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('hund-versorgen', 'pack', 'Den Hund gemeinsam versorgen', 'Damit niemand doppelt füttert und niemand die letzte Runde vergisst.', 'paw', 'Zuhause', 'Tiere', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 303, 'Mehrere Menschen teilen sich einen Hund.', 'Die häufigste Frage ist: War schon jemand draußen? Mit einem Haken sehen es alle.', null, '[]'::jsonb, 'Typischer Alltag mit Hund. Futter und Pflege richten sich nach Tier und Tierarztpraxis.', '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'hund-versorgen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Morgenrunde', 'Fertig, wenn auch das große Geschäft erledigt ist. Sonst kurz Bescheid geben.', null, null, 'medium', 'daily', '{}', 1),
  ('Füttern und Wasser wechseln', 'Menge steht am besten auf einem Zettel am Futter.', null, null, 'easy', 'daily', '{}', 2),
  ('Letzte Runde am Abend', 'Kurz reicht.', null, null, 'easy', 'daily', '{}', 3),
  ('Fell, Ohren und Pfoten ansehen', 'Von März bis November auch nach Zecken suchen, am besten nach jedem Spaziergang.', null, null, 'easy', 'weekly', '{7}', 4),
  ('Futter und Beutel nachkaufen', 'Wenn die Packung noch für eine Woche reicht, nicht erst am letzten Tag.', null, null, 'easy', 'weekly', '{5}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'hund-versorgen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('katze-versorgen', 'pack', 'Katze versorgen', 'Alles, was täglich und wöchentlich anfällt, zum Aufteilen.', 'paw', 'Zuhause', 'Tiere', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 304, 'Katzen in der Wohnung und mehr als ein Mensch, der denkt, der andere habe schon gefüttert.', 'Katzen meiden schmutzige Toiletten. Der Tierschutzbund rät zu mindestens zwei Klos an ruhigen Orten und einem weiteren pro zusätzlicher Katze.', null, '[{"label": "Deutscher Tierschutzbund, Katzenhaltung", "url": "https://tierschutzbund.de/fileadmin/Seiten/Kampagne_Katzenschutz/Downloads/Broschuere_Katzen_Haltung.pdf"}]'::jsonb, null, '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'katze-versorgen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Morgens füttern und frisches Wasser', 'Nassfutter bei Zimmertemperatur, Reste vom Vortag weg.', null, null, 'easy', 'daily', '{}', 1),
  ('Abends füttern', 'Weit weg vom Katzenklo.', null, null, 'easy', 'daily', '{}', 2),
  ('Katzenklo sauber machen', 'Klumpen und Häufchen raus, Streu auffüllen.', null, null, 'easy', 'daily', '{}', 3),
  ('Mit der Katze spielen', 'Zweimal zehn Minuten. Spielzeug mit Schnur danach wegräumen, sie kann sich darin verfangen.', null, null, 'easy', 'daily', '{}', 4),
  ('Streu komplett wechseln', 'Mit warmem Wasser auswaschen, keine duftenden Reiniger.', null, null, 'medium', 'weekly', '{6}', 5),
  ('Kurz ansehen', 'Fell, Augen, Ohren, Zähne, Gewicht. Frisst oder versteckt sie sich anders als sonst: Tierarztpraxis.', null, null, 'easy', 'weekly', '{7}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'katze-versorgen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('katze-einzug', 'pack', 'Eine Katze zieht ein', 'Drei Wochen, vom Einkauf bis zum ersten Schnurren.', 'paw', 'Zuhause', 'Tiere', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 305, 'Du hast entschieden, dass jemand mit Fell kommt. Vorher Allergien, Mietvertrag und Kosten klären.', 'Ein einziges Zimmer am Anfang gibt Sicherheit. Der Rest der Wohnung kommt dazu, wenn sie frisst und die Toilette benutzt.', null, '[{"label": "Deutscher Tierschutzbund, Katzenhaltung", "url": "https://tierschutzbund.de/fileadmin/Seiten/Kampagne_Katzenschutz/Downloads/Broschuere_Katzen_Haltung.pdf"}]'::jsonb, null, '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'katze-einzug');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Im Tierheim beraten lassen', 'Alter, Freigang oder Wohnung, allein oder zu zweit. Junge Katzen fühlen sich zu zweit meist wohler.', null, null, 'easy', 'none', '{}', 1),
  ('Ausstattung besorgen', 'Zwei offene Toiletten, Streu ohne Duft, Näpfe, Kratzbaum, Transportbox.', null, null, 'easy', 'none', '{}', 2),
  ('Wohnung sichern', 'Kippfenster, Balkon, giftige Pflanzen wie Lilien, Schnüre, Medikamente.', null, null, 'easy', 'none', '{}', 3),
  ('Ankommen lassen', 'Box öffnen, Raum verlassen. Manche brauchen eine Stunde, manche drei Tage unter dem Sofa.', null, null, 'easy', 'none', '{}', 4),
  ('Erste Woche: ein Zimmer', 'Dasselbe Futter wie vorher. Sitzen, leise reden, nicht hinterherkriechen.', null, null, 'easy', 'none', '{}', 5),
  ('Tierarztpraxis kennenlernen', 'Impfungen, Chip, Kastration, Termin für die jährliche Kontrolle.', null, null, 'easy', 'none', '{}', 6),
  ('Registrieren', 'Kostenlos beim Deutschen Tierschutzbund oder TASSO, falls sie einmal wegläuft.', null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'katze-einzug';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('hund-einzug', 'pack', 'Ein Hund zieht ein', 'Vier Wochen Vorbereitung und Eingewöhnung.', 'paw', 'Zuhause', 'Tiere', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 306, 'Du hast Zeit für mehrere Spaziergänge am Tag, auch im Februar.', 'Die Betreuung bei Arbeit, Krankheit und Urlaub wird vorher geklärt, daran scheitert es später am häufigsten.', null, '[]'::jsonb, 'Verbreitete Empfehlungen aus Tierschutz und Hundetraining. Regeln zu Steuer und Haftpflicht hängen vom Wohnort ab.', '2026-12-24'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'hund-einzug');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Ehrlich rechnen', 'Futter, Tierarzt, Versicherung, Steuer. Rechne mit 100 Euro im Monat und mehr.', null, null, 'easy', 'none', '{}', 1),
  ('Betreuung klären', 'Wer übernimmt bei Dienstreise, Grippe, Urlaub? Zwei Namen aufschreiben.', null, null, 'easy', 'none', '{}', 2),
  ('Tierheim oder verantwortungsvolle Zucht besuchen', 'Mehrmals. Nie aus dem Kofferraum oder über Anzeigen mit Lieferung.', null, null, 'easy', 'none', '{}', 3),
  ('Grundausstattung', 'Decke, Näpfe, Leine, Geschirr, dasselbe Futter wie bisher.', null, null, 'easy', 'none', '{}', 4),
  ('Anmelden und versichern', 'Hundesteuer bei der Gemeinde, Haftpflicht, Chip registrieren.', null, null, 'easy', 'none', '{}', 5),
  ('Erste Tage ruhig', 'Kein Besuch, kurze Wege, ein fester Schlafplatz am Rand. Ankommen dauert Wochen.', null, null, 'easy', 'none', '{}', 6),
  ('Alleinbleiben üben', 'Mit einer Minute anfangen und langsam steigern.', null, null, 'medium', 'none', '{}', 7),
  ('Hundeschule beginnen', 'Belohnung statt Strafe. Eine Probestunde ohne Hund zeigt, wie dort gearbeitet wird.', null, null, 'medium', 'none', '{}', 8)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'hund-einzug';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('notvorrat', 'pack', 'Zehn Tage Vorrat zu Hause', 'Für Stromausfall oder Hochwasser. Nach und nach gekauft, mit Dingen, die du ohnehin isst.', 'package', 'Zuhause', 'Für den Notfall', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 307, 'Bei Stromausfall hättest du gerade eine Kerze und zwei Joghurts.', 'Die Mengen stammen vom Bundesamt für Bevölkerungsschutz. Weniger ist auch gut: Schon drei Tage Vorrat überbrücken die meisten Ausfälle.', null, '[{"label": "Bundesamt für Bevölkerungsschutz, Persönliche Checkliste", "url": "https://ov-hagen.thw.de/fileadmin/user_upload/LVNW/GBOC/OHAG/Downloads/Notfallinformationen/ratgeber-notfallvosorge-checkliste.pdf"}]'::jsonb, null, '2026-12-23'::date, null)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'notvorrat');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Wasser lagern', 'Zwei Liter pro Person und Tag, für zehn Tage also 20 Liter. Ein halber Liter davon ist zum Kochen.', null, null, 'easy', 'none', '{}', 1),
  ('Essen für drei Tage einkaufen', 'Dinge, die ohne Kochen gehen: Brot, Dosen, Nüsse, Obst im Glas. Dosenöffner nicht vergessen.', null, null, 'easy', 'none', '{}', 2),
  ('Licht, Radio und Batterien besorgen', 'Taschenlampe, Radio mit Batterie oder Kurbel, geladene Powerbank.', null, null, 'medium', 'none', '{}', 3),
  ('Hausapotheke prüfen', 'Eigene Medikamente, Schmerzmittel, Fieberthermometer, Mittel gegen Durchfall, Verbandszeug.', null, null, 'easy', 'none', '{}', 4),
  ('Dokumentenmappe anlegen', 'Ausweise, Urkunden, Verträge, Vollmachten. Originale in eine Mappe, Kopien verschlüsselt speichern.', null, null, 'medium', 'none', '{}', 5),
  ('Vorrat auf zehn Tage aufstocken', 'Pro Person etwa 3,5 Kilo Getreideprodukte, 4 Kilo Gemüse und Hülsenfrüchte, 2,5 Kilo Obst und Nüsse.', null, null, 'medium', 'none', '{}', 6),
  ('Zweimal im Jahr: Haltbarkeit prüfen', 'Neues nach hinten, Altes aufessen. Leg dir dafür eine wiederkehrende Aufgabe an.', null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'notvorrat';

-- Bereits übernommene Routinen: geschätzte Dauer nachtragen
update public.routine_steps s set estimate_sec = i.estimate_sec
from public.routines r join public.routine_template_items i on i.template_id = r.template_id
where s.routine_id = r.id and i.title = s.title and s.duration_sec is null and i.estimate_sec is not null;
