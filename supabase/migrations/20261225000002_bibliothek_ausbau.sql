-- Erzeugt von scripts/gen-bibliothek.py aus content/bibliothek.txt. Nicht von Hand ändern.
-- 66 Routinen, 19 Pakete

delete from public.routine_templates where slug not in ('abend-runterfahren', 'bildschirm-pause', 'kopf-frei', 'mittagstief', 'sanft-aufwachen', 'ruecken-pause', 'spaziergang', 'gesund-vorkochen', 'gesund-check', 'mobility-morgen', 'bodyweight-basics', 'lauf-ritual', 'schreibtisch-stretch', 'kraft-einstieg', 'kraft-zirkel', 'yoga-abend', 'intervall-lauf', 'fit-im-alltag', 'team-saison', 'fuenf-km', 'deep-work', 'tagesstart-job', 'feierabend', 'wochenplanung', 'postfach-reset', 'lernblock', 'gespraech-vorbereiten', 'erfolge-sammeln', 'jobwechsel', 'pruefung', 'geld-im-griff', 'abo-detox', 'einkauf-mit-plan', 'zahltag', 'vertrags-check', 'wunschliste', 'notgroschen', 'steuer-unterlagen', 'wochen-checkin', 'kleine-gesten', 'date-abend', 'fair-streiten', 'abend-zu-zweit', 'zukunft-zu-zweit', 'fairer-haushalt', 'zusammenziehen', 'sonntags-anruf', 'freundes-check', 'familienabend', 'danke-nachricht', 'kind-zeit', 'freunde-einladen', 'neue-leute', 'geburtstag', 'fest-feiern', 'kreativ-session', 'lesestunde', 'instrument-ueben', 'sprache-lernen', 'ausflug-planen', 'foto-runde', 'schreibzeit', 'etwas-neues', 'reise-planen', 'hobby-starten', 'morgen-glow', 'abend-glow', 'morgen-starter', 'me-time', 'abend-journal', 'digital-detox', 'mini-meditation', 'sorgen-parken', 'auszeit', 'zehn-minuten-reset', 'waesche-runde', 'sonntags-vorbereitung', 'kueche-nach-dem-kochen', 'eine-ecke', 'papierkram', 'pflanzen-runde', 'wg-wochenplan', 'fruehjahrsputz', 'umzug', 'wohnung-finden');

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('abend-runterfahren', 'routine', 'Abends runterfahren', 'Ein ruhiger Abschluss, damit der Kopf leiser wird, bevor du das Licht ausmachst.', 'moon', 'Gesundheit', 'Besser schlafen', 'daily'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, 9, 1)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'abend-runterfahren');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Handy weglegen', 'Lade es außerhalb des Schlafzimmers oder schalte den Flugmodus ein.', null, null, 'easy', 'none', '{}', 1),
  ('Licht dimmen', 'Große Lampen aus, warmes Licht an. Dein Körper versteht das Signal.', null, null, 'easy', 'none', '{}', 2),
  ('Morgen vorbereiten', 'Kleidung und Tasche für morgen bereitlegen. Eine Entscheidung weniger am Morgen.', null, 180, 'easy', 'none', '{}', 3),
  ('Drei gute Dinge', 'Schreib drei Dinge auf, die heute gut waren. Klein zählt auch.', null, 120, 'easy', 'none', '{}', 4),
  ('4-7-8-Atmung', '4 Sekunden einatmen, 7 halten, 8 ausatmen. Wiederhole das ruhig.', 120, null, 'easy', 'none', '{}', 5),
  ('Ab ins Bett', 'Gut gemacht. Der Rest des Abends gehört dir.', null, null, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'abend-runterfahren';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('bildschirm-pause', 'routine', 'Bildschirm-Pause', 'Zwei Minuten, die Augen, Nacken und Kopf zwischendurch durchatmen lassen.', 'eye', 'Gesundheit', 'Mehr Energie', 'daily'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 3, 2)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'bildschirm-pause');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Aufstehen', 'Steh auf und streck dich einmal lang nach oben.', null, null, 'easy', 'none', '{}', 1),
  ('In die Ferne schauen', 'Schau aus dem Fenster auf etwas, das weit weg ist.', 20, null, 'easy', 'none', '{}', 2),
  ('Schultern kreisen', 'Langsam nach hinten kreisen, dann nach vorn.', 30, null, 'easy', 'none', '{}', 3),
  ('Ein Glas Wasser', 'Trink ein Glas Wasser, bevor du dich wieder setzt.', null, null, 'easy', 'none', '{}', 4),
  ('Drei tiefe Atemzüge', 'Tief in den Bauch atmen, lang ausatmen.', 30, null, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'bildschirm-pause';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('kopf-frei', 'routine', 'Kopf frei in 5 Minuten', 'Wenn alles gleichzeitig zu viel ist: kurz sortieren, dann weitermachen.', 'wind', 'Gesundheit', 'Weniger Stress', 'daily'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 5, 3)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'kopf-frei');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Box-Atmung', '4 Sekunden ein, 4 halten, 4 aus, 4 halten.', 60, null, 'easy', 'none', '{}', 1),
  ('Alles rausschreiben', 'Schreib auf, was dir gerade im Kopf herumgeht. Ohne Ordnung, ohne Bewertung.', 120, null, 'easy', 'none', '{}', 2),
  ('Eine Sache wählen', 'Markiere die eine Sache, die jetzt am meisten hilft.', null, null, 'easy', 'none', '{}', 3),
  ('Schultern lockern', 'Schultern hochziehen, halten, fallen lassen. Dreimal.', 20, null, 'easy', 'none', '{}', 4),
  ('Los', 'Fang mit der markierten Sache an, nur fünf Minuten.', null, null, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'kopf-frei';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('mittagstief', 'routine', 'Mittagstief-Reset', 'Fünf Minuten gegen das Loch nach dem Mittagessen.', 'sun', 'Gesundheit', 'Mehr Energie', 'weekly'::public.recurrence, '{1,2,3,4,5}'::smallint[], 'easy'::public.difficulty, 7, 4)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'mittagstief');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Fenster auf', 'Frische Luft rein, kurz tief durchatmen.', null, null, 'easy', 'none', '{}', 1),
  ('Kurz gehen', 'Ein paar Minuten gehen, Treppe statt Aufzug zählt doppelt.', 300, null, 'easy', 'none', '{}', 2),
  ('Wasser trinken', 'Ein großes Glas Wasser.', null, null, 'easy', 'none', '{}', 3),
  ('Augen schließen', 'Eine Minute einfach nur sitzen und atmen.', 60, null, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'mittagstief';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('sanft-aufwachen', 'routine', 'Sanft aufwachen', 'Vom Wecker zum wachen Kopf, ohne Handy als erste Amtshandlung.', 'sunrise', 'Gesundheit', 'Besser aufwachen', 'daily'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 6, 5)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'sanft-aufwachen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Einmal aufsetzen', 'Füße auf den Boden, sobald der Wecker klingelt.', null, null, 'easy', 'none', '{}', 1),
  ('Strecken', 'Arme lang nach oben, dann zu beiden Seiten.', 30, null, 'easy', 'none', '{}', 2),
  ('Licht rein', 'Vorhang auf oder Lampe an.', null, null, 'easy', 'none', '{}', 3),
  ('Wasser trinken', 'Ein Glas, das du dir abends schon hingestellt hast.', null, null, 'easy', 'none', '{}', 4),
  ('Handy später', 'Erst anziehen, dann Nachrichten.', null, 240, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'sanft-aufwachen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('ruecken-pause', 'routine', 'Rücken-Pause', 'Fünf ruhige Bewegungen am Boden. Nur so weit, wie es sich gut anfühlt.', 'stretch', 'Gesundheit', 'Rücken entlasten', 'daily'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 4, 6)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'ruecken-pause');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Knie zur Brust', 'Auf dem Rücken liegen, beide Knie sanft heranziehen.', 40, null, 'easy', 'none', '{}', 1),
  ('Becken kippen', 'Unteren Rücken in den Boden drücken, wieder lösen. Langsam.', 45, null, 'easy', 'none', '{}', 2),
  ('Beine zur Seite', 'Knie zusammen nach rechts sinken lassen, Schultern bleiben liegen. Dann links.', 60, null, 'easy', 'none', '{}', 3),
  ('Stellung des Kindes', 'Auf die Fersen setzen, Arme nach vorn, Stirn ablegen.', 60, null, 'easy', 'none', '{}', 4),
  ('Langsam aufrollen', 'Über die Seite aufstehen, ohne Schwung.', 20, null, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'ruecken-pause';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('spaziergang', 'routine', 'Spaziergang ohne Ziel', 'Zwanzig Minuten draußen. Kein Training, kein Podcast, einfach gehen.', 'footprints', 'Gesundheit', 'Mehr Energie', 'weekly'::public.recurrence, '{2,4,7}'::smallint[], 'easy'::public.difficulty, 23, 7)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'spaziergang');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Schuhe an', 'Jacke, Schlüssel, los.', null, 120, 'easy', 'none', '{}', 1),
  ('Gehen', 'Bieg ab, wo du sonst nie abbiegst.', 1200, null, 'easy', 'none', '{}', 2),
  ('Drei Dinge bemerken', 'Was hast du gesehen, gehört, gerochen?', null, null, 'easy', 'none', '{}', 3)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'spaziergang';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('gesund-vorkochen', 'routine', 'Vorkochen für drei Tage', 'Einmal kochen, dreimal gut essen.', 'salad', 'Gesundheit', 'Besser essen', 'weekly'::public.recurrence, '{7}'::smallint[], 'medium'::public.difficulty, 54, 8)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'gesund-vorkochen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Gericht wählen', 'Etwas, das sich aufwärmen lässt: Curry, Suppe, Ofengemüse.', null, 180, 'easy', 'none', '{}', 1),
  ('Zutaten bereitstellen', 'Alles auf die Arbeitsfläche, bevor der Herd angeht.', null, 300, 'easy', 'none', '{}', 2),
  ('Kochen', 'Gleich die dreifache Menge.', null, 2400, 'easy', 'none', '{}', 3),
  ('Portionieren', 'In Dosen füllen und abkühlen lassen.', null, 300, 'easy', 'none', '{}', 4),
  ('Beschriften', 'Datum drauf, ab in den Kühlschrank.', null, 60, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'gesund-vorkochen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('gesund-check', 'pack', 'Gesundheits-Check im Jahr', 'Die Termine, die man gern vor sich herschiebt, einmal sauber erledigt.', 'stethoscope', 'Gesundheit', 'Vorsorge', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 9)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'gesund-check');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Hausarzt-Check-up vereinbaren', null, null, null, 'medium', 'none', '{}', 1),
  ('Zahnarzt-Kontrolle vereinbaren', null, null, null, 'easy', 'none', '{}', 2),
  ('Impfpass prüfen', null, null, null, 'easy', 'none', '{}', 3),
  ('Augen oder Haut checken lassen', null, null, null, 'medium', 'none', '{}', 4),
  ('Medikamente und Hausapotheke durchsehen', null, null, null, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'gesund-check';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('mobility-morgen', 'routine', 'Mobility am Morgen', 'Sieben Minuten, die den Körper aufwecken, bevor der Tag losgeht.', 'stretch', 'Sport', 'Beweglich bleiben', 'daily'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 4, 10)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'mobility-morgen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Nacken kreisen', 'Langsam und klein, erst rechts, dann links herum.', 30, null, 'easy', 'none', '{}', 1),
  ('Katze-Kuh', 'Im Vierfüßlerstand Rücken rund machen, dann sanft durchhängen lassen.', 45, null, 'easy', 'none', '{}', 2),
  ('Hüftöffner', 'Großer Ausfallschritt, hinteres Knie am Boden, Hüfte nach vorn schieben. Seite wechseln.', 60, null, 'easy', 'none', '{}', 3),
  ('Tiefe Hocke', 'Füße hüftbreit, tief in die Hocke, Ellbogen drücken die Knie sanft nach außen.', 45, null, 'easy', 'none', '{}', 4),
  ('Brustöffner', 'Unterarm an den Türrahmen, Oberkörper leicht wegdrehen. Seite wechseln.', 45, null, 'easy', 'none', '{}', 5),
  ('Vorbeuge', 'Knie leicht gebeugt, Oberkörper locker hängen lassen.', 45, null, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'mobility-morgen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('bodyweight-basics', 'routine', 'Bodyweight-Basics', 'Ein Ganzkörper-Workout ohne Geräte, das in jedes Wohnzimmer passt.', 'dumbbell', 'Sport', 'Kraft aufbauen', 'weekly'::public.recurrence, '{1,3,5}'::smallint[], 'hard'::public.difficulty, 8, 11)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'bodyweight-basics');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Aufwärmen', 'Hampelmänner oder auf der Stelle laufen.', 60, null, 'easy', 'none', '{}', 1),
  ('Kniebeugen', '15 Wiederholungen. Gewicht auf den Fersen, Brust aufrecht.', null, 90, 'easy', 'none', '{}', 2),
  ('Liegestütze', '10 Wiederholungen. Auf den Knien ist genauso gut.', null, 90, 'easy', 'none', '{}', 3),
  ('Ausfallschritte', '10 pro Seite, langsam und kontrolliert.', null, 120, 'easy', 'none', '{}', 4),
  ('Unterarmstütz', 'Körper gerade wie ein Brett, ruhig weiteratmen.', 40, null, 'easy', 'none', '{}', 5),
  ('Glute Bridge', '15 Wiederholungen, oben kurz halten.', null, 90, 'easy', 'none', '{}', 6),
  ('Ausschütteln', 'Arme und Beine locker ausschütteln. Stark.', 20, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'bodyweight-basics';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('lauf-ritual', 'routine', 'Lauf-Ritual', 'Vom Sofa zur Haustür, ohne lange zu verhandeln.', 'footprints', 'Sport', 'Ausdauer', 'weekly'::public.recurrence, '{2,4,6}'::smallint[], 'medium'::public.difficulty, 35, 12)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'lauf-ritual');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Umziehen', 'Laufsachen an, Schuhe zu. Der schwerste Schritt ist geschafft.', null, 300, 'easy', 'none', '{}', 1),
  ('Mobilisieren', 'Fußgelenke kreisen, Knie heben, Arme schwingen.', 60, null, 'easy', 'none', '{}', 2),
  ('Laufen', 'Starte deine Uhr oder App. Locker genug, dass du noch reden könntest.', null, 1500, 'easy', 'none', '{}', 3),
  ('Auslaufen', 'Die letzten Minuten ganz langsam gehen.', 120, null, 'easy', 'none', '{}', 4),
  ('Waden dehnen', 'An einer Wand abstützen, jede Seite.', 60, null, 'easy', 'none', '{}', 5),
  ('Trinken', 'Wasser auffüllen und kurz notieren, wie es sich angefühlt hat.', null, 60, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'lauf-ritual';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('schreibtisch-stretch', 'routine', 'Schreibtisch-Stretch', 'Für alle, die zu lange sitzen: fünf Dehnungen direkt am Platz.', 'armchair', 'Sport', 'Beweglich bleiben', 'weekly'::public.recurrence, '{1,2,3,4,5}'::smallint[], 'easy'::public.difficulty, 2, 13)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'schreibtisch-stretch');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Seitliche Dehnung', 'Arm über den Kopf, sanft zur Seite neigen. Dann wechseln.', 30, null, 'easy', 'none', '{}', 1),
  ('Nacken', 'Ohr Richtung Schulter, die andere Schulter bleibt unten. Seite wechseln.', 30, null, 'easy', 'none', '{}', 2),
  ('Brust öffnen', 'Hände hinter dem Rücken verschränken, Brust nach vorn.', 20, null, 'easy', 'none', '{}', 3),
  ('Drehsitz', 'Aufrecht sitzen, Oberkörper zur Stuhllehne drehen. Beide Seiten.', 30, null, 'easy', 'none', '{}', 4),
  ('Handgelenke', 'Finger sanft nach hinten ziehen, dann nach unten.', 20, null, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'schreibtisch-stretch';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('kraft-einstieg', 'routine', 'Kraft für den Einstieg', 'Zehn Minuten für alle, die gerade erst oder wieder anfangen.', 'dumbbell', 'Sport', 'Kraft aufbauen', 'weekly'::public.recurrence, '{1,4}'::smallint[], 'easy'::public.difficulty, 9, 14)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'kraft-einstieg');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Auf der Stelle gehen', 'Arme mitnehmen, warm werden.', 60, null, 'easy', 'none', '{}', 1),
  ('Aufstehen und hinsetzen', 'Zehnmal vom Stuhl hoch und langsam zurück.', null, 90, 'easy', 'none', '{}', 2),
  ('Liegestütze an der Wand', 'Zehn Stück. Je weiter die Füße weg, desto schwerer.', null, 60, 'easy', 'none', '{}', 3),
  ('Pause', 'Durchatmen, etwas trinken.', 45, null, 'easy', 'none', '{}', 4),
  ('Hüfte heben', 'Auf dem Rücken liegen, Hüfte zehnmal anheben.', null, 60, 'easy', 'none', '{}', 5),
  ('Arm und Bein', 'Im Vierfüßlerstand rechten Arm und linkes Bein strecken, dann wechseln.', 60, null, 'easy', 'none', '{}', 6),
  ('Noch eine Runde?', 'Wenn es sich gut anfühlt, die drei Übungen noch einmal.', null, 180, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'kraft-einstieg';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('kraft-zirkel', 'routine', 'Kraft-Zirkel', 'Drei Runden für alle, denen die Basics zu leicht geworden sind.', 'flame', 'Sport', 'Kraft aufbauen', 'weekly'::public.recurrence, '{1,3,5}'::smallint[], 'hard'::public.difficulty, 20, 15)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'kraft-zirkel');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Aufwärmen', 'Hampelmänner, Armkreisen, tiefe Hocke.', 120, null, 'easy', 'none', '{}', 1),
  ('Runde 1', '15 Ausfallschritte pro Seite, 15 Liegestütze, 40 Sekunden Unterarmstütz.', null, 240, 'easy', 'none', '{}', 2),
  ('Pause', 'Locker gehen, trinken.', 90, null, 'easy', 'none', '{}', 3),
  ('Runde 2', 'Gleiche Übungen, sauber vor schnell.', null, 240, 'easy', 'none', '{}', 4),
  ('Pause', 'Locker gehen, trinken.', 90, null, 'easy', 'none', '{}', 5),
  ('Runde 3', 'Letzte Runde. Weniger Wiederholungen sind völlig in Ordnung.', null, 240, 'easy', 'none', '{}', 6),
  ('Ausdehnen', 'Oberschenkel, Brust, Hüfte.', 180, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'kraft-zirkel';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('yoga-abend', 'routine', 'Yoga am Abend', 'Eine ruhige Viertelstunde, um aus dem Kopf in den Körper zu kommen.', 'flower', 'Sport', 'Beweglich bleiben', 'weekly'::public.recurrence, '{2,5}'::smallint[], 'easy'::public.difficulty, 14, 16)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'yoga-abend');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Ankommen', 'Im Schneidersitz sitzen, ruhig atmen.', 90, null, 'easy', 'none', '{}', 1),
  ('Katze-Kuh', 'Mit dem Atem den Rücken runden und strecken.', 90, null, 'easy', 'none', '{}', 2),
  ('Herabschauender Hund', 'Hüfte hoch, Knie dürfen gebeugt bleiben.', 60, null, 'easy', 'none', '{}', 3),
  ('Tiefer Ausfallschritt', 'Hinteres Knie am Boden. Beide Seiten.', 120, null, 'easy', 'none', '{}', 4),
  ('Sitzende Vorbeuge', 'Lang werden, dann nach vorn sinken.', 90, null, 'easy', 'none', '{}', 5),
  ('Drehung im Liegen', 'Knie zur Seite, Blick zur anderen. Beide Seiten.', 120, null, 'easy', 'none', '{}', 6),
  ('Endentspannung', 'Flach liegen, nichts tun.', 240, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'yoga-abend';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('intervall-lauf', 'routine', 'Laufen und Gehen', 'Für den Einstieg ins Laufen: kurze Laufstücke, dazwischen gehen.', 'footprints', 'Sport', 'Ausdauer', 'weekly'::public.recurrence, '{2,4,6}'::smallint[], 'medium'::public.difficulty, 20, 17)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'intervall-lauf');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Einlaufen', 'Zügig gehen.', 300, null, 'easy', 'none', '{}', 1),
  ('Erstes Laufstück', 'Langsam genug, dass du noch reden kannst.', 60, null, 'easy', 'none', '{}', 2),
  ('Gehen', 'Puls runterkommen lassen.', 120, null, 'easy', 'none', '{}', 3),
  ('Zweites Laufstück', 'Gleiches Tempo.', 60, null, 'easy', 'none', '{}', 4),
  ('Gehen', 'Weiteratmen.', 120, null, 'easy', 'none', '{}', 5),
  ('Drittes Laufstück', 'Noch einmal.', 60, null, 'easy', 'none', '{}', 6),
  ('Gehen', 'Schultern locker.', 120, null, 'easy', 'none', '{}', 7),
  ('Viertes Laufstück', 'Das letzte.', 60, null, 'easy', 'none', '{}', 8),
  ('Auslaufen', 'Ruhig nach Hause gehen.', 300, null, 'easy', 'none', '{}', 9)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'intervall-lauf';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('fit-im-alltag', 'pack', 'Fit im Alltag', 'Bewegung ohne Fitnessstudio-Pflicht: Schritte jeden Tag, Training dreimal pro Woche.', 'dumbbell', 'Sport', 'Bewegung', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 18)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'fit-im-alltag');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('8.000 Schritte', null, null, null, 'medium', 'daily', '{}', 1),
  ('30 Minuten Training', null, null, null, 'hard', 'weekly', '{1,3,5}', 2),
  ('10 Minuten Dehnen', null, null, null, 'easy', 'weekly', '{2,4,6}', 3)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'fit-im-alltag';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('team-saison', 'pack', 'Team-Saison', 'Für Vereine und Teams: die kleinen Aufgaben rund ums Training fair verteilt.', 'trophy', 'Sport', 'Gemeinsam', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 19)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'team-saison');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Trikots waschen', null, null, null, 'medium', 'weekly', '{1}', 1),
  ('Fahrgemeinschaft fürs Wochenende klären', null, null, null, 'easy', 'weekly', '{4}', 2),
  ('Getränke und Bälle mitbringen', null, null, null, 'easy', 'weekly', '{6}', 3),
  ('Trainingszeiten im Gruppenchat bestätigen', null, null, null, 'easy', 'weekly', '{1}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'team-saison';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('fuenf-km', 'pack', 'Von null auf 5 Kilometer', 'In acht Etappen vom Spaziergang zum ersten 5-km-Lauf. Du bestimmst, wie lange eine Etappe dauert.', 'footprints', 'Sport', 'Ausdauer', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 20)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'fuenf-km');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Laufschuhe raussuchen und Strecke festlegen', null, null, null, 'easy', 'none', '{}', 1),
  ('Dreimal: 1 Minute laufen, 2 Minuten gehen, 6 Runden', null, null, null, 'medium', 'none', '{}', 2),
  ('Dreimal: 2 Minuten laufen, 2 Minuten gehen, 6 Runden', null, null, null, 'medium', 'none', '{}', 3),
  ('Dreimal: 4 Minuten laufen, 2 Minuten gehen, 5 Runden', null, null, null, 'medium', 'none', '{}', 4),
  ('Dreimal: 8 Minuten laufen, 2 Minuten gehen, 3 Runden', null, null, null, 'hard', 'none', '{}', 5),
  ('Zweimal: 15 Minuten am Stück laufen', null, null, null, 'hard', 'none', '{}', 6),
  ('Zweimal: 25 Minuten am Stück laufen', null, null, null, 'hard', 'none', '{}', 7),
  ('5 Kilometer laufen', null, null, null, 'hard', 'none', '{}', 8)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'fuenf-km';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('deep-work', 'routine', 'Deep-Work-Block', '25 Minuten echte Konzentration auf eine Sache. Danach fühlt sich der Tag anders an.', 'target', 'Arbeit', 'Fokus', 'weekly'::public.recurrence, '{1,2,3,4,5}'::smallint[], 'hard'::public.difficulty, 33, 21)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'deep-work');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Ziel in einem Satz', 'Schreib auf, was nach diesem Block fertig sein soll.', null, null, 'easy', 'none', '{}', 1),
  ('Störungen aus', 'Handy umdrehen, Nicht stören an, Benachrichtigungen aus.', null, null, 'easy', 'none', '{}', 2),
  ('Nur ein Fenster', 'Schließ alles, was du für die Aufgabe nicht brauchst.', null, null, 'easy', 'none', '{}', 3),
  ('Fokus', 'Nur diese eine Sache. Wenn dir etwas einfällt, notier es und mach weiter.', 1500, null, 'easy', 'none', '{}', 4),
  ('Pause', 'Aufstehen, Wasser holen, aus dem Fenster schauen.', 300, null, 'easy', 'none', '{}', 5),
  ('Stand festhalten', 'Notier in einem Satz, wo du stehst und was als Nächstes kommt.', null, null, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'deep-work';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('tagesstart-job', 'routine', 'Tagesstart im Job', 'Eine gute Viertelstunde, die dir den restlichen Tag Hektik sparen.', 'sunrise', 'Arbeit', 'Klarer Kopf', 'weekly'::public.recurrence, '{1,2,3,4,5}'::smallint[], 'easy'::public.difficulty, 14, 22)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'tagesstart-job');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Kalender ansehen', 'Welche Termine stehen an, wo ist freie Zeit?', null, 60, 'easy', 'none', '{}', 1),
  ('Top 3 festlegen', 'Drei Dinge, die heute zählen. Nicht mehr.', null, 120, 'easy', 'none', '{}', 2),
  ('Postfach in Ruhe', 'Nur sichten und sortieren, nicht alles beantworten.', 600, null, 'easy', 'none', '{}', 3),
  ('Mit Nummer 1 anfangen', 'Starte die wichtigste Aufgabe, bevor der Tag dich übernimmt.', null, null, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'tagesstart-job';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('feierabend', 'routine', 'Feierabend-Ritual', 'Ein sauberer Schnitt zwischen Arbeit und Freizeit.', 'log-out', 'Arbeit', 'Abschalten', 'weekly'::public.recurrence, '{1,2,3,4,5}'::smallint[], 'easy'::public.difficulty, 7, 23)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'feierabend');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Offene Punkte notieren', 'Alles, was noch im Kopf hängt, kommt auf eine Liste.', null, 120, 'easy', 'none', '{}', 1),
  ('Morgen vorbereiten', 'Leg die erste Aufgabe für morgen fest.', null, 120, 'easy', 'none', '{}', 2),
  ('Platz aufräumen', 'Schreibtisch frei, Tassen weg.', 120, null, 'easy', 'none', '{}', 3),
  ('Laut abschließen', 'Laptop zu und einmal „Feierabend“ sagen. Ernsthaft, es hilft.', null, null, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'feierabend';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('wochenplanung', 'routine', 'Wochenplanung', 'Freitags die Woche abschließen, montags entspannt starten.', 'calendar', 'Arbeit', 'Überblick', 'weekly'::public.recurrence, '{5}'::smallint[], 'medium'::public.difficulty, 25, 24)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'wochenplanung');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Erfolge der Woche', 'Schreib drei Dinge auf, die geklappt haben.', null, 180, 'easy', 'none', '{}', 1),
  ('Offenes einsammeln', 'Was ist liegen geblieben? Alles auf eine Liste.', null, 420, 'easy', 'none', '{}', 2),
  ('Nächste Woche ansehen', 'Termine prüfen, Engpässe erkennen.', null, 300, 'easy', 'none', '{}', 3),
  ('Drei Wochenziele', 'Was soll nächsten Freitag erledigt sein?', null, 300, 'easy', 'none', '{}', 4),
  ('Zeit blocken', 'Trag dir Zeitfenster für die Wochenziele in den Kalender.', null, 300, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'wochenplanung';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('postfach-reset', 'routine', 'Postfach-Reset', 'Einmal pro Woche das Postfach entrümpeln, statt jeden Tag darin zu ertrinken.', 'inbox', 'Arbeit', 'Ordnung', 'weekly'::public.recurrence, '{3}'::smallint[], 'medium'::public.difficulty, 21, 25)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'postfach-reset');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Newsletter abbestellen', 'Drei Newsletter, die du nie liest, abbestellen.', null, 180, 'easy', 'none', '{}', 1),
  ('Schnell-Antworten', 'Alles, was unter zwei Minuten dauert, sofort erledigen.', 600, null, 'easy', 'none', '{}', 2),
  ('Rest einplanen', 'Größere Mails als Aufgabe eintragen und archivieren.', null, 420, 'easy', 'none', '{}', 3),
  ('Postfach leer', 'Genieß den Anblick.', null, null, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'postfach-reset';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('lernblock', 'routine', 'Lernblock', 'Vierzig Minuten für eine Fähigkeit, die dich weiterbringt.', 'graduation-cap', 'Arbeit', 'Weiterkommen', 'weekly'::public.recurrence, '{2,4}'::smallint[], 'medium'::public.difficulty, 36, 26)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'lernblock');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Frage aufschreiben', 'Was willst du nach diesem Block können oder verstehen?', null, 60, 'easy', 'none', '{}', 1),
  ('Ablenkung weg', 'Handy außer Reichweite.', null, null, 'easy', 'none', '{}', 2),
  ('Lernen', 'Lesen, schauen oder üben. Nur ein Thema.', 1500, null, 'easy', 'none', '{}', 3),
  ('Ohne Vorlage erklären', 'Schreib in eigenen Worten auf, was hängen geblieben ist.', null, 420, 'easy', 'none', '{}', 4),
  ('Lücke notieren', 'Was ist noch unklar? Damit startest du beim nächsten Mal.', null, 120, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'lernblock';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('gespraech-vorbereiten', 'routine', 'Wichtiges Gespräch vorbereiten', 'Für Gehalt, Feedback oder Konflikt: mit einem klaren Kopf hineingehen.', 'message-square', 'Arbeit', 'Weiterkommen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, 19, 27)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'gespraech-vorbereiten');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Ziel in einem Satz', 'Was soll nach dem Gespräch anders sein?', null, 120, 'easy', 'none', '{}', 1),
  ('Drei Belege', 'Konkrete Beispiele, Zahlen oder Situationen.', null, 480, 'easy', 'none', '{}', 2),
  ('Andere Seite', 'Was ist der anderen Person wichtig?', null, 240, 'easy', 'none', '{}', 3),
  ('Ersten Satz üben', 'Laut, zwei- oder dreimal.', null, 180, 'easy', 'none', '{}', 4),
  ('Plan B', 'Was wäre ein gutes Zwischenergebnis?', null, 120, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'gespraech-vorbereiten';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('erfolge-sammeln', 'routine', 'Erfolge sammeln', 'Fünf Minuten, für die du dir beim nächsten Jahresgespräch danken wirst.', 'trophy', 'Arbeit', 'Weiterkommen', 'weekly'::public.recurrence, '{5}'::smallint[], 'easy'::public.difficulty, 5, 28)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'erfolge-sammeln');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Woche durchgehen', 'Kalender und Mails kurz überfliegen.', null, 120, 'easy', 'none', '{}', 1),
  ('Drei Ergebnisse', 'Was ist durch dich besser geworden?', null, 120, 'easy', 'none', '{}', 2),
  ('Lob festhalten', 'Gab es ein gutes Feedback? Wörtlich notieren.', null, 60, 'easy', 'none', '{}', 3)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'erfolge-sammeln';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('jobwechsel', 'pack', 'Neuer Job', 'Vom ersten Gedanken bis zur Zusage, ohne alles auf einmal zu machen.', 'briefcase', 'Arbeit', 'Weiterkommen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 29)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'jobwechsel');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Aufschreiben, was der neue Job haben muss und was nicht', null, null, null, 'medium', 'none', '{}', 1),
  ('Lebenslauf auf den neuesten Stand bringen', null, null, null, 'hard', 'none', '{}', 2),
  ('Online-Profil aktualisieren', null, null, null, 'medium', 'none', '{}', 3),
  ('Fünf spannende Stellen oder Firmen sammeln', null, null, null, 'medium', 'none', '{}', 4),
  ('Mit zwei Menschen aus der Branche sprechen', null, null, null, 'medium', 'none', '{}', 5),
  ('Erste Bewerbung abschicken', null, null, null, 'hard', 'none', '{}', 6),
  ('Vorstellungsgespräch üben', null, null, null, 'medium', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'jobwechsel';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('pruefung', 'pack', 'Prüfung bestehen', 'Großer Stoff, kleine Portionen.', 'graduation-cap', 'Arbeit', 'Lernen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 30)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'pruefung');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Termin und Themenliste besorgen', null, null, null, 'easy', 'none', '{}', 1),
  ('Themen auf die Wochen bis zur Prüfung verteilen', null, null, null, 'medium', 'none', '{}', 2),
  ('Erste Hälfte durcharbeiten', null, null, null, 'hard', 'none', '{}', 3),
  ('Zweite Hälfte durcharbeiten', null, null, null, 'hard', 'none', '{}', 4),
  ('Eine alte Prüfung unter echten Bedingungen lösen', null, null, null, 'hard', 'none', '{}', 5),
  ('Lücken gezielt wiederholen', null, null, null, 'medium', 'none', '{}', 6),
  ('Tasche packen und früh schlafen', null, null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'pruefung';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('geld-im-griff', 'routine', 'Wochen-Geldcheck', 'Ein kurzer Blick pro Woche statt Schuhkarton-Panik am Jahresende.', 'wallet', 'Finanzen', 'Überblick', 'weekly'::public.recurrence, '{7}'::smallint[], 'medium'::public.difficulty, 11, 31)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'geld-im-griff');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Kontostand ansehen', 'Einmal ehrlich hinschauen. Das ist schon die halbe Miete.', null, 60, 'easy', 'none', '{}', 1),
  ('Ausgaben durchgehen', 'Scroll durch die Buchungen der Woche.', null, 300, 'easy', 'none', '{}', 2),
  ('Eine Ausgabe hinterfragen', 'Gibt es etwas, das du nächste Woche lassen würdest?', null, 120, 'easy', 'none', '{}', 3),
  ('Sparbetrag zur Seite legen', 'Auch 10 Euro zählen.', null, 120, 'easy', 'none', '{}', 4),
  ('Kurz notieren', 'Wie fühlt sich dein Geld gerade an? Ein Wort reicht.', null, null, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'geld-im-griff';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('abo-detox', 'routine', 'Abo-Detox', 'Einmal alle Abos durchgehen und behalten, was dir wirklich etwas bringt.', 'scissors', 'Finanzen', 'Geld sparen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, 47, 32)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'abo-detox');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Auszüge durchsuchen', 'Die letzten drei Monate nach wiederkehrenden Abbuchungen durchsuchen.', null, 900, 'easy', 'none', '{}', 1),
  ('Liste machen', 'Alle Abos mit Preis pro Monat aufschreiben.', null, 600, 'easy', 'none', '{}', 2),
  ('Jedes bewerten', 'Hast du es im letzten Monat genutzt? Ja oder nein.', null, 300, 'easy', 'none', '{}', 3),
  ('Kündigen', 'Was du nicht nutzt, jetzt kündigen.', null, 900, 'easy', 'none', '{}', 4),
  ('Gesparte Summe', 'Rechne aus, was du pro Jahr sparst. Feier das.', null, 120, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'abo-detox';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('einkauf-mit-plan', 'routine', 'Einkauf mit Plan', 'Weniger Spontankäufe, weniger Weggeworfenes.', 'shopping-cart', 'Finanzen', 'Geld sparen', 'weekly'::public.recurrence, '{5}'::smallint[], 'easy'::public.difficulty, 12, 33)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'einkauf-mit-plan');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Vorräte checken', 'Kühlschrank und Schränke kurz durchsehen.', null, 180, 'easy', 'none', '{}', 1),
  ('Drei Gerichte planen', 'Was kochst du diese Woche?', null, 300, 'easy', 'none', '{}', 2),
  ('Liste schreiben', 'Nur was auf der Liste steht, kommt in den Wagen.', null, 240, 'easy', 'none', '{}', 3),
  ('Budget festlegen', 'Ein Betrag für diesen Einkauf.', null, 30, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'einkauf-mit-plan';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('zahltag', 'routine', 'Zahltag-Routine', 'Am Tag, an dem Geld kommt: erst sortieren, dann ausgeben.', 'piggy-bank', 'Finanzen', 'Geld sparen', 'none'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 8, 34)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'zahltag');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Eingang prüfen', 'Stimmt der Betrag?', null, 60, 'easy', 'none', '{}', 1),
  ('Zuerst zur Seite legen', 'Der Betrag, den du dir vorgenommen hast.', null, 120, 'easy', 'none', '{}', 2),
  ('Fixkosten abziehen', 'Was bleibt nach Miete, Strom und Verträgen?', null, 180, 'easy', 'none', '{}', 3),
  ('Wochenbudget', 'Den Rest durch die Wochen des Monats teilen.', null, 120, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'zahltag';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('vertrags-check', 'routine', 'Vertrags-Check', 'Einen Vertrag vornehmen statt alle auf einmal.', 'file-text', 'Finanzen', 'Geld sparen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, 32, 35)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'vertrags-check');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Einen auswählen', 'Strom, Internet, Handy oder Versicherung.', null, 60, 'easy', 'none', '{}', 1),
  ('Preis und Laufzeit', 'Was zahlst du, und bis wann läuft er?', null, 300, 'easy', 'none', '{}', 2),
  ('Vergleichen', 'Zwei, drei aktuelle Angebote ansehen.', null, 900, 'easy', 'none', '{}', 3),
  ('Handeln oder wechseln', 'Beim Anbieter nachfragen oder kündigen.', null, 600, 'easy', 'none', '{}', 4),
  ('Frist eintragen', 'Nächsten Kündigungstermin in den Kalender.', null, 60, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'vertrags-check';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('wunschliste', 'routine', 'Wunschliste statt Warenkorb', 'Was du nach einer Woche noch willst, willst du wirklich.', 'list-checks', 'Finanzen', 'Bewusst ausgeben', 'weekly'::public.recurrence, '{6}'::smallint[], 'easy'::public.difficulty, 5, 36)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'wunschliste');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Wünsche aufschreiben', 'Alles, was du diese Woche fast gekauft hättest.', null, 120, 'easy', 'none', '{}', 1),
  ('Alte Wünsche ansehen', 'Was reizt dich immer noch?', null, 60, 'easy', 'none', '{}', 2),
  ('Streichen', 'Den Rest durchstreichen.', null, 30, 'easy', 'none', '{}', 3),
  ('Einen Wunsch behalten', 'Rechne aus, wann er drin ist.', null, 90, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'wunschliste';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('notgroschen', 'pack', 'Notgroschen aufbauen', 'Ein Polster für Unvorhergesehenes, Schritt für Schritt.', 'piggy-bank', 'Finanzen', 'Sicherheit', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 37)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'notgroschen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Zielbetrag festlegen (z. B. drei Monatsausgaben)', null, null, null, 'medium', 'none', '{}', 1),
  ('Tagesgeldkonto auswählen und eröffnen', null, null, null, 'hard', 'none', '{}', 2),
  ('Dauerauftrag einrichten', null, null, null, 'medium', 'none', '{}', 3),
  ('Überschuss der Woche aufs Polster schieben', null, null, null, 'easy', 'weekly', '{7}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'notgroschen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('steuer-unterlagen', 'pack', 'Steuer ohne Drama', 'Alles für die Steuererklärung an einem Ort, bevor die Frist drückt.', 'file-text', 'Finanzen', 'Ordnung', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 38)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'steuer-unterlagen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Lohnsteuerbescheinigung herunterladen', null, null, null, 'easy', 'none', '{}', 1),
  ('Belege für Arbeitsmittel sammeln', null, null, null, 'medium', 'none', '{}', 2),
  ('Fahrten zur Arbeit zusammenrechnen', null, null, null, 'medium', 'none', '{}', 3),
  ('Spendenquittungen und Versicherungen sammeln', null, null, null, 'easy', 'none', '{}', 4),
  ('Steuererklärung abschicken', null, null, null, 'hard', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'steuer-unterlagen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('wochen-checkin', 'routine', 'Wochen-Check-in zu zweit', 'Zwanzig Minuten, in denen ihr euch wirklich zuhört.', 'heart', 'Partner', 'Näher sein', 'weekly'::public.recurrence, '{7}'::smallint[], 'medium'::public.difficulty, 23, 39)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'wochen-checkin');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Handys weg', 'Beide Handys in einen anderen Raum.', null, null, 'easy', 'none', '{}', 1),
  ('Was lief gut', 'Jede*r erzählt eine Sache, die diese Woche schön war.', null, 300, 'easy', 'none', '{}', 2),
  ('Was war schwer', 'Zuhören, nicht lösen. Einfach da sein.', null, 420, 'easy', 'none', '{}', 3),
  ('Was brauchst du', 'Was würde dir nächste Woche helfen?', null, 240, 'easy', 'none', '{}', 4),
  ('Termine abgleichen', 'Wer hat wann was vor?', null, 180, 'easy', 'none', '{}', 5),
  ('Etwas Schönes planen', 'Eine gemeinsame Sache für die nächste Woche festlegen.', null, 180, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'wochen-checkin';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('kleine-gesten', 'routine', 'Kleine Gesten', 'Drei winzige Dinge, die eine Beziehung jeden Tag ein bisschen wärmer machen.', 'sparkles', 'Partner', 'Näher sein', 'daily'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 6, 40)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'kleine-gesten');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Wertschätzung schicken', 'Schreib eine Sache, die du heute an deinem Menschen schätzt.', null, null, 'easy', 'none', '{}', 1),
  ('Lange Umarmung', 'Mindestens sechs Sekunden. Länger ist erlaubt.', 6, null, 'easy', 'none', '{}', 2),
  ('Eine echte Frage', 'Frag nach dem Tag und hör bis zum Ende zu.', null, 300, 'easy', 'none', '{}', 3)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'kleine-gesten';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('date-abend', 'routine', 'Date-Abend', 'Einmal pro Woche bewusst Zeit nur zu zweit, auch zu Hause.', 'wine', 'Partner', 'Zeit zu zweit', 'weekly'::public.recurrence, '{6}'::smallint[], 'medium'::public.difficulty, 156, 41)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'date-abend');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Idee aussuchen', 'Kochen, Spaziergang, Kino oder etwas Neues.', null, 300, 'easy', 'none', '{}', 1),
  ('Planen', 'Reservieren, einkaufen oder Route raussuchen.', null, 900, 'easy', 'none', '{}', 2),
  ('Schön machen', 'Umziehen, Kerze an, Musik.', null, 900, 'easy', 'none', '{}', 3),
  ('Handys lautlos', 'Ab jetzt nur ihr zwei.', null, 7200, 'easy', 'none', '{}', 4),
  ('Danke sagen', 'Am Ende sagen, was dir heute gefallen hat.', null, null, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'date-abend';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('fair-streiten', 'routine', 'Fair klären', 'Wenn es gekracht hat: ein Weg zurück zueinander.', 'handshake', 'Partner', 'Gut streiten', 'none'::public.recurrence, '{}'::smallint[], 'hard'::public.difficulty, 36, 42)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'fair-streiten');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Pause machen', 'Erst runterkommen. Vereinbart, wann ihr weiterredet.', 600, null, 'easy', 'none', '{}', 1),
  ('Ich-Botschaft', '„Ich habe mich … gefühlt, weil …“ statt Vorwürfen.', null, 300, 'easy', 'none', '{}', 2),
  ('Zuhören', 'Fass zusammen, was du gehört hast, bevor du antwortest.', null, 600, 'easy', 'none', '{}', 3),
  ('Gemeinsame Lösung', 'Was macht jede*r beim nächsten Mal anders?', null, 600, 'easy', 'none', '{}', 4),
  ('Versöhnen', 'Eine Umarmung, ein Danke, ein Lachen.', null, 60, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'fair-streiten';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('abend-zu-zweit', 'routine', 'Zehn Minuten nur wir', 'Ein kleiner Moment am Abend, bevor der Fernseher gewinnt.', 'heart', 'Partner', 'Näher sein', 'daily'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 10, 43)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'abend-zu-zweit');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Hinsetzen', 'Nebeneinander, Handys außer Sicht.', null, null, 'easy', 'none', '{}', 1),
  ('Dein Tag', 'Eine*r erzählt, eine*r hört zu.', 240, null, 'easy', 'none', '{}', 2),
  ('Tauschen', 'Jetzt andersherum.', 240, null, 'easy', 'none', '{}', 3),
  ('Eine Sache für morgen', 'Womit könnt ihr euch den Tag leichter machen?', null, 60, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'abend-zu-zweit';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('zukunft-zu-zweit', 'routine', 'Wohin wollen wir?', 'Ein Gespräch über das, was ihr zusammen erreichen möchtet.', 'map', 'Partner', 'Gemeinsam planen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, 28, 44)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'zukunft-zu-zweit');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Jede*r für sich', 'Drei Wünsche für das nächste Jahr aufschreiben.', 300, null, 'easy', 'none', '{}', 1),
  ('Vorlesen', 'Erst alles hören, dann reden.', null, 300, 'easy', 'none', '{}', 2),
  ('Gemeinsames finden', 'Wo überschneidet es sich?', null, 600, 'easy', 'none', '{}', 3),
  ('Eine Sache wählen', 'Ein gemeinsames Ziel reicht.', null, 300, 'easy', 'none', '{}', 4),
  ('Erster Schritt', 'Was passiert schon diese Woche?', null, 180, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'zukunft-zu-zweit';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('fairer-haushalt', 'pack', 'Fairer Haushalt zu zweit', 'Auch die unsichtbare Arbeit sichtbar machen: Planen zählt genauso wie Putzen.', 'scale', 'Partner', 'Gemeinsam', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 45)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'fairer-haushalt');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Wocheneinkauf planen', null, null, null, 'medium', 'weekly', '{5}', 1),
  ('Essensplan für die Woche', null, null, null, 'medium', 'weekly', '{7}', 2),
  ('Wäsche waschen und wegräumen', null, null, null, 'medium', 'weekly', '{3}', 3),
  ('Termine und Geschenke im Blick behalten', null, null, null, 'medium', 'weekly', '{1}', 4),
  ('Bad putzen', null, null, null, 'medium', 'weekly', '{6}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'fairer-haushalt';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('zusammenziehen', 'pack', 'Zusammenziehen', 'Die Gespräche und Handgriffe, bevor aus zwei Wohnungen eine wird.', 'key', 'Partner', 'Neuer Abschnitt', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 46)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'zusammenziehen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Über Erwartungen, Ordnung und Rückzug sprechen', null, null, null, 'medium', 'none', '{}', 1),
  ('Gemeinsames Budget festlegen', null, null, null, 'medium', 'none', '{}', 2),
  ('Entscheiden, welche Möbel mitkommen', null, null, null, 'medium', 'none', '{}', 3),
  ('Haushaltsaufgaben aufteilen', null, null, null, 'medium', 'none', '{}', 4),
  ('Mietvertrag und Versicherungen klären', null, null, null, 'hard', 'none', '{}', 5),
  ('Ersten Abend in der gemeinsamen Wohnung feiern', null, null, null, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'zusammenziehen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('sonntags-anruf', 'routine', 'Sonntags-Anruf', 'Ein Anruf pro Woche bei jemandem, der dir wichtig ist.', 'phone', 'Freunde & Familie', 'In Kontakt bleiben', 'weekly'::public.recurrence, '{7}'::smallint[], 'easy'::public.difficulty, 22, 47)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'sonntags-anruf');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Wen anrufen', 'Wähl eine Person, von der du länger nichts gehört hast.', null, null, 'easy', 'none', '{}', 1),
  ('Eine Frage überlegen', 'Was möchtest du wirklich wissen?', null, null, 'easy', 'none', '{}', 2),
  ('Anrufen', 'Einfach durchklingeln, ohne Vorwarnung ist es oft am schönsten.', null, 1200, 'easy', 'none', '{}', 3),
  ('Nächstes Treffen', 'Halte fest, wann ihr euch seht oder wieder sprecht.', null, 60, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'sonntags-anruf';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('freundes-check', 'routine', 'Freund*innen-Check', 'Fünf Minuten, damit Freundschaften nicht einschlafen.', 'users', 'Freunde & Familie', 'In Kontakt bleiben', 'weekly'::public.recurrence, '{3}'::smallint[], 'easy'::public.difficulty, 7, 48)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'freundes-check');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Chats durchscrollen', 'Wer ist lange nach unten gerutscht?', null, null, 'easy', 'none', '{}', 1),
  ('Drei Menschen schreiben', 'Eine kurze Nachricht, ein Foto, ein Insider.', null, 240, 'easy', 'none', '{}', 2),
  ('Treffen vorschlagen', 'Mach einen konkreten Vorschlag mit Tag und Ort.', null, 120, 'easy', 'none', '{}', 3),
  ('Geburtstage checken', 'Wer hat in den nächsten zwei Wochen Geburtstag?', null, null, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'freundes-check';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('familienabend', 'routine', 'Familienabend', 'Ein Abend in der Woche, an dem alle wirklich da sind.', 'home', 'Freunde & Familie', 'Zeit zusammen', 'weekly'::public.recurrence, '{6}'::smallint[], 'medium'::public.difficulty, 111, 49)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'familienabend');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Handys in den Korb', 'Alle, auch die Großen.', null, null, 'easy', 'none', '{}', 1),
  ('Aktivität wählen', 'Spiel, Film, Kochen oder Puzzle. Reihum darf jemand anders wählen.', null, 5400, 'easy', 'none', '{}', 2),
  ('Snacks', 'Etwas Leckeres auf den Tisch.', null, 600, 'easy', 'none', '{}', 3),
  ('Highlight der Woche', 'Jede*r erzählt, was diese Woche am schönsten war.', null, 600, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'familienabend';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('danke-nachricht', 'routine', 'Danke-Nachricht', 'Einmal pro Woche jemandem sagen, wofür du dankbar bist.', 'message-circle-heart', 'Freunde & Familie', 'Wertschätzung', 'weekly'::public.recurrence, '{4}'::smallint[], 'easy'::public.difficulty, 4, 50)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'danke-nachricht');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Person wählen', 'Wer hat dir in letzter Zeit gutgetan?', null, null, 'easy', 'none', '{}', 1),
  ('Moment erinnern', 'An welchen konkreten Moment denkst du?', null, null, 'easy', 'none', '{}', 2),
  ('Schicken', 'Als Text oder Sprachnachricht. Kurz und ehrlich.', null, 180, 'easy', 'none', '{}', 3)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'danke-nachricht';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('kind-zeit', 'routine', 'Zeit nur mit dir', 'Zwanzig Minuten, in denen ein Kind bestimmt, was gespielt wird.', 'baby', 'Freunde & Familie', 'Zeit zusammen', 'weekly'::public.recurrence, '{3,6}'::smallint[], 'easy'::public.difficulty, 22, 51)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'kind-zeit');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Handy weg', 'In einen anderen Raum.', null, null, 'easy', 'none', '{}', 1),
  ('Kind wählt', 'Spiel, Buch oder Quatsch. Du machst mit.', 1200, null, 'easy', 'none', '{}', 2),
  ('Lieblingsmoment', 'Erzählt euch, was am schönsten war.', null, 60, 'easy', 'none', '{}', 3)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'kind-zeit';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('freunde-einladen', 'routine', 'Freund*innen einladen', 'Ein Abend mit Menschen, die du magst. Perfekt muss er nicht sein.', 'utensils', 'Freunde & Familie', 'Zeit zusammen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, 64, 52)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'freunde-einladen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Termin vorschlagen', 'Zwei Tage zur Auswahl, dann festlegen.', null, 180, 'easy', 'none', '{}', 1),
  ('Einfaches Essen', 'Ein Gericht, das du sicher kannst.', null, 300, 'easy', 'none', '{}', 2),
  ('Einkaufen', 'Liste, Getränke, etwas zum Knabbern.', null, 2400, 'easy', 'none', '{}', 3),
  ('Kurz aufräumen', 'Bad und Tisch reichen.', null, 900, 'easy', 'none', '{}', 4),
  ('Musik an', 'Und dann bist du auch Gast.', null, null, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'freunde-einladen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('neue-leute', 'routine', 'Neue Leute kennenlernen', 'Ein kleiner Schritt pro Woche aus dem gewohnten Kreis.', 'users', 'Freunde & Familie', 'Kontakte knüpfen', 'weekly'::public.recurrence, '{1}'::smallint[], 'medium'::public.difficulty, 12, 53)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'neue-leute');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Ort suchen', 'Kurs, Verein, Lauftreff oder Spieleabend in deiner Nähe.', null, 420, 'easy', 'none', '{}', 1),
  ('Anmelden', 'Zusagen, bevor du es zerdenkst.', null, 120, 'easy', 'none', '{}', 2),
  ('Eine offene Frage', 'Überleg dir etwas, das du wirklich wissen willst.', null, 60, 'easy', 'none', '{}', 3),
  ('Dranbleiben', 'Schreib jemandem, den du zuletzt nett fandest.', null, 120, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'neue-leute';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('geburtstag', 'pack', 'Geburtstag vorbereiten', 'Nie wieder Last-Minute-Geschenke an der Tankstelle.', 'gift', 'Freunde & Familie', 'Freude machen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 54)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'geburtstag');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Geschenkidee notieren', null, null, null, 'easy', 'none', '{}', 1),
  ('Geschenk besorgen', null, null, null, 'medium', 'none', '{}', 2),
  ('Karte schreiben', null, null, null, 'easy', 'none', '{}', 3),
  ('Am Tag anrufen oder vorbeigehen', null, null, null, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'geburtstag';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('fest-feiern', 'pack', 'Ein Fest feiern', 'Geburtstag, Einweihung oder einfach so.', 'party-popper', 'Freunde & Familie', 'Freude machen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 55)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'fest-feiern');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Datum, Ort und Gästezahl festlegen', null, null, null, 'easy', 'none', '{}', 1),
  ('Einladungen verschicken', null, null, null, 'easy', 'none', '{}', 2),
  ('Budget und Essen planen', null, null, null, 'medium', 'none', '{}', 3),
  ('Aufgaben an Helfende verteilen', null, null, null, 'easy', 'none', '{}', 4),
  ('Einkaufen und Getränke besorgen', null, null, null, 'medium', 'none', '{}', 5),
  ('Playlist machen und aufbauen', null, null, null, 'medium', 'none', '{}', 6),
  ('Danke sagen und Fotos teilen', null, null, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'fest-feiern';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('kreativ-session', 'routine', 'Kreativ-Session', 'Zeichnen, Schreiben, Basteln: eine feste Zeit nur für deine Ideen.', 'palette', 'Hobbys', 'Kreativ sein', 'weekly'::public.recurrence, '{2,4}'::smallint[], 'medium'::public.difficulty, 37, 56)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'kreativ-session');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Platz vorbereiten', 'Material raus, Tisch frei.', null, 180, 'easy', 'none', '{}', 1),
  ('Musik an', 'Etwas, das dich in Stimmung bringt.', null, null, 'easy', 'none', '{}', 2),
  ('Aufwärmen', 'Fünf Minuten ohne Ziel kritzeln oder schreiben.', 300, null, 'easy', 'none', '{}', 3),
  ('Hauptsession', 'Jetzt an deinem Projekt. Fertig muss es nicht werden.', 1500, null, 'easy', 'none', '{}', 4),
  ('Foto vom Ergebnis', 'Halte fest, was entstanden ist.', null, null, 'easy', 'none', '{}', 5),
  ('Aufräumen', 'Damit es beim nächsten Mal sofort losgehen kann.', null, 180, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'kreativ-session';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('lesestunde', 'routine', 'Lesestunde', 'Zwanzig Minuten mit einem Buch statt mit dem Feed.', 'book-open', 'Hobbys', 'Mehr lesen', 'daily'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 22, 57)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'lesestunde');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Handy weglegen', 'Am besten in einen anderen Raum.', null, null, 'easy', 'none', '{}', 1),
  ('Tee oder Wasser', 'Mach es dir gemütlich.', null, null, 'easy', 'none', '{}', 2),
  ('Lesen', 'Einfach lesen. Wenn du abschweifst, kurz zurück zur letzten Zeile.', 1200, null, 'easy', 'none', '{}', 3),
  ('Ein Satz', 'Merk dir einen Satz, der hängen geblieben ist.', null, null, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'lesestunde';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('instrument-ueben', 'routine', 'Instrument üben', 'Kurz und regelmäßig schlägt lang und selten.', 'music', 'Hobbys', 'Dranbleiben', 'weekly'::public.recurrence, '{1,3,5}'::smallint[], 'medium'::public.difficulty, 27, 58)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'instrument-ueben');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Stimmen', 'Instrument stimmen, Noten bereitlegen.', null, 120, 'easy', 'none', '{}', 1),
  ('Aufwärmen', 'Tonleitern oder einfache Übungen.', 300, null, 'easy', 'none', '{}', 2),
  ('Schwierige Stelle', 'Die eine Stelle, die noch hakt. Langsam.', 900, null, 'easy', 'none', '{}', 3),
  ('Lieblingsstück', 'Zum Schluss etwas, das einfach Spaß macht.', 300, null, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'instrument-ueben';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('sprache-lernen', 'routine', 'Sprache lernen', 'Jeden Tag ein kleines Stück, damit es hängen bleibt.', 'languages', 'Hobbys', 'Neues lernen', 'daily'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 12, 59)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'sprache-lernen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Vokabeln', 'Wiederholen, was fällig ist.', 300, null, 'easy', 'none', '{}', 1),
  ('Hören', 'Ein Podcast, ein Lied oder ein kurzes Video in der Sprache.', 300, null, 'easy', 'none', '{}', 2),
  ('Laut sprechen', 'Sag drei Sätze über deinen Tag. Laut.', null, 90, 'easy', 'none', '{}', 3)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'sprache-lernen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('ausflug-planen', 'routine', 'Ausflug planen', 'Damit das Wochenende nicht einfach so verschwindet.', 'map', 'Hobbys', 'Rauskommen', 'weekly'::public.recurrence, '{4}'::smallint[], 'easy'::public.difficulty, 24, 60)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'ausflug-planen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Idee aussuchen', 'Wandern, Museum, See, Stadt. Irgendwo, wo du noch nicht warst.', null, 600, 'easy', 'none', '{}', 1),
  ('Wetter checken', 'Plan B für Regen überlegen.', null, null, 'easy', 'none', '{}', 2),
  ('Leute fragen', 'Wer kommt mit?', null, 180, 'easy', 'none', '{}', 3),
  ('Vorbereiten', 'Tickets, Proviant, Abfahrtszeit.', null, 600, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'ausflug-planen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('foto-runde', 'routine', 'Foto-Runde', 'Mit offenen Augen durch die eigene Gegend.', 'camera', 'Hobbys', 'Kreativ sein', 'weekly'::public.recurrence, '{7}'::smallint[], 'easy'::public.difficulty, 30, 61)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'foto-runde');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Thema wählen', 'Eine Farbe, Schatten, Türen oder Menschen von hinten.', null, 30, 'easy', 'none', '{}', 1),
  ('Losgehen', 'Zehn Bilder, mehr nicht.', 1500, null, 'easy', 'none', '{}', 2),
  ('Aussuchen', 'Such das eine Bild, das bleiben darf.', null, 240, 'easy', 'none', '{}', 3),
  ('Teilen', 'Schick es jemandem, dem es gefallen könnte.', null, 60, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'foto-runde';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('schreibzeit', 'routine', 'Schreibzeit', 'Zwanzig Minuten schreiben, ohne zu löschen.', 'pen-line', 'Hobbys', 'Kreativ sein', 'weekly'::public.recurrence, '{2,6}'::smallint[], 'medium'::public.difficulty, 22, 62)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'schreibzeit');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Letzten Satz lesen', 'Steig dort ein, wo du aufgehört hast.', null, 60, 'easy', 'none', '{}', 1),
  ('Schreiben', 'Nicht korrigieren, nur weiter.', 1200, null, 'easy', 'none', '{}', 2),
  ('Nächsten Einstieg notieren', 'Ein Stichwort, damit es leicht weitergeht.', null, 60, 'easy', 'none', '{}', 3)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'schreibzeit';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('etwas-neues', 'routine', 'Etwas zum ersten Mal', 'Jede Woche eine Kleinigkeit, die du noch nie gemacht hast.', 'compass', 'Hobbys', 'Neues lernen', 'weekly'::public.recurrence, '{6}'::smallint[], 'easy'::public.difficulty, 48, 63)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'etwas-neues');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Idee ziehen', 'Ein Gericht, ein Weg, ein Sport, ein Museum.', null, 120, 'easy', 'none', '{}', 1),
  ('Machen', 'Neugier reicht, Können ist nicht nötig.', null, 2700, 'easy', 'none', '{}', 2),
  ('Behalten?', 'Einmal reicht, oder willst du mehr davon?', null, 30, 'easy', 'none', '{}', 3)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'etwas-neues';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('reise-planen', 'pack', 'Die nächste Reise', 'Von „man müsste mal“ zum gepackten Koffer.', 'plane', 'Hobbys', 'Rauskommen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 64)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'reise-planen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Ziel und Zeitraum festlegen', null, null, null, 'medium', 'none', '{}', 1),
  ('Budget festlegen', null, null, null, 'easy', 'none', '{}', 2),
  ('Urlaub eintragen lassen', null, null, null, 'easy', 'none', '{}', 3),
  ('Anreise buchen', null, null, null, 'medium', 'none', '{}', 4),
  ('Unterkunft buchen', null, null, null, 'medium', 'none', '{}', 5),
  ('Ausweis, Versicherung und Impfungen prüfen', null, null, null, 'medium', 'none', '{}', 6),
  ('Drei Dinge aussuchen, auf die du dich freust', null, null, null, 'easy', 'none', '{}', 7),
  ('Packen', null, null, null, 'medium', 'none', '{}', 8)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'reise-planen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('hobby-starten', 'pack', 'Neues Hobby starten', 'Ausprobieren, bevor du die Profi-Ausrüstung kaufst.', 'compass', 'Hobbys', 'Neues lernen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 65)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'hobby-starten');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Drei Ideen aufschreiben und eine wählen', null, null, null, 'easy', 'none', '{}', 1),
  ('Schnupperstunde oder Anleitung suchen', null, null, null, 'easy', 'none', '{}', 2),
  ('Ausrüstung leihen statt kaufen', null, null, null, 'medium', 'none', '{}', 3),
  ('Das erste Mal machen', null, null, null, 'medium', 'none', '{}', 4),
  ('Viermal dranbleiben', null, null, null, 'hard', 'none', '{}', 5),
  ('Entscheiden, ob es bleibt', null, null, null, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'hobby-starten';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('morgen-glow', 'routine', 'Morgen-Glow', 'Koreanisch inspirierte Pflege in sieben Schritten. Ruhig, gründlich, wach.', 'sparkle', 'Self-Care', 'Glow-Haut', 'daily'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, 3, 66)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'morgen-glow');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Sanfte Reinigung', 'Mit lauwarmem Wasser und wenig Schaum einmassieren, dann abspülen.', 60, null, 'easy', 'none', '{}', 1),
  ('Toner', 'Ein paar Tropfen in die Handflächen geben und sanft ins Gesicht drücken.', 20, null, 'easy', 'none', '{}', 2),
  ('Essence', 'Dünn auftragen und einziehen lassen. Atme dabei ruhig durch.', 30, null, 'easy', 'none', '{}', 3),
  ('Serum', 'Zwei, drei Tropfen auf Stirn, Wangen und Kinn verteilen.', 30, null, 'easy', 'none', '{}', 4),
  ('Augenpflege', 'Mit dem Ringfinger leicht um die Augen tupfen, nicht reiben.', 15, null, 'easy', 'none', '{}', 5),
  ('Feuchtigkeitscreme', 'Eine erbsengroße Menge gleichmäßig einarbeiten.', 30, null, 'easy', 'none', '{}', 6),
  ('Sonnenschutz', 'Großzügig auftragen, auch an Ohren und Hals. Fertig für den Tag.', 20, null, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'morgen-glow';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('abend-glow', 'routine', 'Abend-Glow', 'Den Tag abwaschen: doppelte Reinigung und Pflege für die Nacht.', 'moon-star', 'Self-Care', 'Glow-Haut', 'daily'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, 4, 67)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'abend-glow');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Ölreinigung', 'Reinigungsöl auf die trockene Haut, sanft einmassieren, mit Wasser emulgieren.', 60, null, 'easy', 'none', '{}', 1),
  ('Schaumreinigung', 'Zweite Reinigung mit mildem Schaum, gut abspülen.', 45, null, 'easy', 'none', '{}', 2),
  ('Toner', 'In die Haut drücken, nicht reiben.', 20, null, 'easy', 'none', '{}', 3),
  ('Serum', 'Dein Nacht-Serum dünn verteilen.', 30, null, 'easy', 'none', '{}', 4),
  ('Nachtcreme', 'Großzügig auftragen, Hals nicht vergessen.', 30, null, 'easy', 'none', '{}', 5),
  ('Lippenpflege', 'Zum Schluss die Lippen. Gute Nacht.', null, null, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'abend-glow';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('morgen-starter', 'routine', 'Morgen-Starter', 'Fünf kleine Dinge, die den Tag in die richtige Richtung schubsen.', 'sunrise', 'Self-Care', 'Guter Start', 'daily'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 18, 68)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'morgen-starter');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Ein großes Glas Wasser', 'Noch vor dem Kaffee.', null, null, 'easy', 'none', '{}', 1),
  ('Tageslicht', 'Fenster auf oder kurz raus. Licht macht wach.', 300, null, 'easy', 'none', '{}', 2),
  ('Bett machen', 'Die erste erledigte Sache des Tages.', null, 90, 'easy', 'none', '{}', 3),
  ('Die eine wichtige Sache', 'Was soll heute auf jeden Fall passieren?', null, null, 'easy', 'none', '{}', 4),
  ('Frühstück ohne Handy', 'Zehn Minuten nur für dich.', 600, null, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'morgen-starter';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('me-time', 'routine', 'Me-Time am Sonntag', 'Eine gute Stunde, die nur dir gehört. Ohne schlechtes Gewissen.', 'bath', 'Self-Care', 'Auftanken', 'weekly'::public.recurrence, '{7}'::smallint[], 'easy'::public.difficulty, 61, 69)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'me-time');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Musik an', 'Deine Lieblingsplaylist.', null, null, 'easy', 'none', '{}', 1),
  ('Warm duschen oder baden', 'Lass dir Zeit.', null, 1200, 'easy', 'none', '{}', 2),
  ('Gesichtsmaske', 'Hinlegen, Augen zu, einwirken lassen.', 600, null, 'easy', 'none', '{}', 3),
  ('Journaling', 'Wie war deine Woche? Was nimmst du mit?', 600, null, 'easy', 'none', '{}', 4),
  ('Etwas Schönes', 'Ein Kapitel lesen, eine Folge schauen, ein Tee. Du entscheidest.', null, 1200, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'me-time';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('abend-journal', 'routine', 'Abend-Journal', 'Fünf Fragen, die den Tag sortieren und den Kopf leiser machen.', 'notebook-pen', 'Self-Care', 'Klarer Kopf', 'daily'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 7, 70)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'abend-journal');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Drei gute Dinge', 'Was war heute schön?', null, 120, 'easy', 'none', '{}', 1),
  ('Was hat gestresst', 'Schreib es auf, dann darf es da liegen bleiben.', null, 120, 'easy', 'none', '{}', 2),
  ('Worauf bist du stolz', 'Auch Kleinigkeiten zählen.', null, 90, 'easy', 'none', '{}', 3),
  ('Was lässt du los', 'Was nimmst du nicht mit in den nächsten Tag?', null, 60, 'easy', 'none', '{}', 4),
  ('Morgen freue ich mich auf', 'Eine Sache reicht.', null, null, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'abend-journal';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('digital-detox', 'routine', 'Digitale Stunde Pause', 'Eine Stunde offline, die sich länger anfühlt als jeder Feed.', 'bell-off', 'Self-Care', 'Abschalten', 'weekly'::public.recurrence, '{6}'::smallint[], 'medium'::public.difficulty, 62, 71)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'digital-detox');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Ankündigen', 'Sag Bescheid, dass du eine Stunde offline bist.', null, null, 'easy', 'none', '{}', 1),
  ('Handy aus', 'Wirklich aus, nicht nur lautlos. In eine Schublade.', null, null, 'easy', 'none', '{}', 2),
  ('Etwas Analoges', 'Spazieren, lesen, kochen, Musik hören.', null, 3600, 'easy', 'none', '{}', 3),
  ('Zurück', 'Wie fühlt es sich an? Ein Satz ins Journal.', null, null, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'digital-detox';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('mini-meditation', 'routine', 'Fünf Minuten Stille', 'Meditieren ohne Vorkenntnisse und ohne Räucherstäbchen.', 'brain', 'Self-Care', 'Weniger Stress', 'daily'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 6, 72)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'mini-meditation');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Bequem sitzen', 'Rücken gerade, Hände ablegen.', null, null, 'easy', 'none', '{}', 1),
  ('Atem zählen', 'Bis zehn, dann von vorn.', 120, null, 'easy', 'none', '{}', 2),
  ('Einfach sitzen', 'Gedanken kommen. Zurück zum Atem, so oft es nötig ist.', 180, null, 'easy', 'none', '{}', 3),
  ('Augen auf', 'Einen Moment warten, bevor du aufstehst.', null, null, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'mini-meditation';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('sorgen-parken', 'routine', 'Sorgen parken', 'Wenn etwas im Kopf kreist: aufschreiben und bewusst beiseitelegen.', 'notebook-pen', 'Self-Care', 'Klarer Kopf', 'none'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 12, 73)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'sorgen-parken');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Aufschreiben', 'Was genau beschäftigt dich?', 180, null, 'easy', 'none', '{}', 1),
  ('Sortieren', 'Kannst du daran etwas ändern? Ja oder nein.', null, 60, 'easy', 'none', '{}', 2),
  ('Bei Ja', 'Der kleinste nächste Schritt, mit Tag.', null, 120, 'easy', 'none', '{}', 3),
  ('Bei Nein', 'Zettel falten und weglegen.', null, 30, 'easy', 'none', '{}', 4),
  ('Etwas mit den Händen', 'Tee kochen, Blumen gießen, abwaschen.', null, 300, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'sorgen-parken';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('auszeit', 'pack', 'Eine echte Auszeit', 'Ein freier Tag oder ein Wochenende, das wirklich dir gehört.', 'leaf', 'Self-Care', 'Auftanken', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 74)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'auszeit');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Termin im Kalender blocken', null, null, null, 'easy', 'none', '{}', 1),
  ('Vertretung oder Betreuung organisieren', null, null, null, 'medium', 'none', '{}', 2),
  ('Entscheiden, was du nicht tun wirst', null, null, null, 'easy', 'none', '{}', 3),
  ('Eine Sache aussuchen, auf die du dich freust', null, null, null, 'easy', 'none', '{}', 4),
  ('Abwesenheit einrichten und offline gehen', null, null, null, 'medium', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'auszeit';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('zehn-minuten-reset', 'routine', '10-Minuten-Reset', 'Zehn Minuten, und die Wohnung fühlt sich wieder nach dir an.', 'sparkles', 'Zuhause', 'Ordnung', 'daily'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 9, 75)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'zehn-minuten-reset');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Geschirr', 'Alles in die Spülmaschine oder ins Becken.', 120, null, 'easy', 'none', '{}', 1),
  ('Flächen frei', 'Tisch und Arbeitsfläche freiräumen.', 120, null, 'easy', 'none', '{}', 2),
  ('Kissen und Decken', 'Sofa aufschütteln, Decke falten.', 60, null, 'easy', 'none', '{}', 3),
  ('Müll raus', 'Volle Beutel gleich mitnehmen.', 60, null, 'easy', 'none', '{}', 4),
  ('Boden', 'Einmal kurz durchfegen oder saugen, wo man es sieht.', 120, null, 'easy', 'none', '{}', 5),
  ('Genießen', 'Einmal umschauen. Sieht gut aus.', null, null, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'zehn-minuten-reset';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('waesche-runde', 'routine', 'Wäsche-Runde', 'Von Wäscheberg zu Schrank, ohne dass es eine Woche dauert.', 'shirt', 'Zuhause', 'Ordnung', 'weekly'::public.recurrence, '{3}'::smallint[], 'medium'::public.difficulty, 34, 76)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'waesche-runde');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Sortieren', 'Hell, dunkel, Handtücher.', null, 180, 'easy', 'none', '{}', 1),
  ('Waschen', 'Maschine starten.', null, null, 'easy', 'none', '{}', 2),
  ('Aufhängen', 'Gleich nach dem Ende, dann knittert nichts.', null, 600, 'easy', 'none', '{}', 3),
  ('Zusammenlegen', 'Musik oder Podcast an und los.', null, 900, 'easy', 'none', '{}', 4),
  ('Wegräumen', 'Direkt in den Schrank, nicht auf den Stuhl.', null, 300, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'waesche-runde';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('sonntags-vorbereitung', 'routine', 'Sonntags-Vorbereitung', 'Eine halbe Stunde am Sonntag spart dir die Hektik unter der Woche.', 'calendar-check', 'Zuhause', 'Entspannte Woche', 'weekly'::public.recurrence, '{7}'::smallint[], 'medium'::public.difficulty, 29, 77)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'sonntags-vorbereitung');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Essensplan', 'Was gibt es Montag bis Freitag?', null, 600, 'easy', 'none', '{}', 1),
  ('Einkaufsliste', 'Alles, was dafür fehlt.', null, 420, 'easy', 'none', '{}', 2),
  ('Kleidung', 'Outfits für die ersten Tage vorbereiten.', null, 420, 'easy', 'none', '{}', 3),
  ('Kalender', 'Termine der Woche ansehen und mit den Mitbewohnenden teilen.', null, 300, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'sonntags-vorbereitung';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('kueche-nach-dem-kochen', 'routine', 'Küche nach dem Kochen', 'Ein paar Minuten direkt nach dem Essen statt einer Stunde am nächsten Tag.', 'chef-hat', 'Zuhause', 'Ordnung', 'daily'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 7, 78)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'kueche-nach-dem-kochen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Herd abwischen', 'Solange er noch warm ist, geht es am leichtesten.', null, null, 'easy', 'none', '{}', 1),
  ('Geschirr', 'Spülmaschine einräumen oder abwaschen.', null, 240, 'easy', 'none', '{}', 2),
  ('Arbeitsfläche', 'Einmal komplett abwischen.', null, 90, 'easy', 'none', '{}', 3),
  ('Lappen auswaschen', 'Und zum Trocknen aufhängen.', null, null, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'kueche-nach-dem-kochen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('eine-ecke', 'routine', 'Eine Ecke pro Woche', 'Eine Schublade, ein Regal, ein Fach. Nie die ganze Wohnung.', 'package', 'Zuhause', 'Ausmisten', 'weekly'::public.recurrence, '{6}'::smallint[], 'easy'::public.difficulty, 14, 79)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'eine-ecke');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Ecke wählen', 'Klein genug für eine Viertelstunde.', null, 30, 'easy', 'none', '{}', 1),
  ('Alles raus', 'Wirklich alles.', null, 120, 'easy', 'none', '{}', 2),
  ('Drei Stapel', 'Bleibt, geht weg, gehört woanders hin.', 480, null, 'easy', 'none', '{}', 3),
  ('Einräumen', 'Nur, was bleibt.', null, 180, 'easy', 'none', '{}', 4),
  ('Weg damit', 'Tüte direkt an die Tür stellen.', null, 60, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'eine-ecke';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('papierkram', 'routine', 'Papierkram-Viertelstunde', 'Briefe öffnen, bevor sie einen Stapel bilden.', 'file-text', 'Zuhause', 'Ordnung', 'weekly'::public.recurrence, '{4}'::smallint[], 'medium'::public.difficulty, 14, 80)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'papierkram');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Alles öffnen', 'Umschläge gleich ins Altpapier.', null, 120, 'easy', 'none', '{}', 1),
  ('Sofort erledigen', 'Was unter zwei Minuten dauert.', null, 300, 'easy', 'none', '{}', 2),
  ('Fristen eintragen', 'Rechnungen und Termine in Done oder den Kalender.', null, 180, 'easy', 'none', '{}', 3),
  ('Ablegen', 'Fotografieren oder abheften.', null, 240, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'papierkram';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('pflanzen-runde', 'routine', 'Pflanzen-Runde', 'Einmal durch die Wohnung zu allem, was grün ist.', 'sprout', 'Zuhause', 'Schöner wohnen', 'weekly'::public.recurrence, '{3,7}'::smallint[], 'easy'::public.difficulty, 5, 81)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'pflanzen-runde');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Finger in die Erde', 'Trocken? Dann gießen.', null, 180, 'easy', 'none', '{}', 1),
  ('Drehen', 'Eine Vierteldrehung zum Licht.', null, 30, 'easy', 'none', '{}', 2),
  ('Trockenes ab', 'Gelbe Blätter entfernen.', null, 90, 'easy', 'none', '{}', 3)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'pflanzen-runde';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('wg-wochenplan', 'pack', 'WG-Wochenplan', 'Die Klassiker im Haushalt, fair über die Woche verteilt. Ideal für WG oder Familie.', 'house', 'Zuhause', 'Gemeinsam', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 82)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'wg-wochenplan');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Bad putzen', null, null, null, 'medium', 'weekly', '{6}', 1),
  ('Küche gründlich sauber machen', null, null, null, 'medium', 'weekly', '{3}', 2),
  ('Staubsaugen', null, null, null, 'medium', 'weekly', '{6}', 3),
  ('Müll rausbringen', null, null, null, 'easy', 'weekly', '{1,4}', 4),
  ('Wocheneinkauf', null, null, null, 'medium', 'weekly', '{5}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'wg-wochenplan';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('fruehjahrsputz', 'pack', 'Frühjahrsputz', 'Einmal alles, was sonst liegen bleibt.', 'spray-can', 'Zuhause', 'Frischer Start', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 83)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'fruehjahrsputz');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Fenster putzen', null, null, null, 'hard', 'none', '{}', 1),
  ('Kühlschrank ausräumen und auswischen', null, null, null, 'medium', 'none', '{}', 2),
  ('Kleiderschrank ausmisten', null, null, null, 'hard', 'none', '{}', 3),
  ('Backofen reinigen', null, null, null, 'medium', 'none', '{}', 4),
  ('Matratze lüften und wenden', null, null, null, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'fruehjahrsputz';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('umzug', 'pack', 'Umzug ohne Chaos', 'Die wichtigsten Schritte rund um den Umzug, damit nichts vergessen wird.', 'package', 'Zuhause', 'Neuer Abschnitt', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 84)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'umzug');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Umzugstermin und Helfende festlegen', null, null, null, 'medium', 'none', '{}', 1),
  ('Kartons besorgen', null, null, null, 'easy', 'none', '{}', 2),
  ('Nachsendeauftrag einrichten', null, null, null, 'easy', 'none', '{}', 3),
  ('Strom, Internet und Versicherungen ummelden', null, null, null, 'medium', 'none', '{}', 4),
  ('Wohnsitz beim Bürgeramt ummelden', null, null, null, 'medium', 'none', '{}', 5)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'umzug';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('wohnung-finden', 'pack', 'Wohnung finden', 'Vorbereitet sein, wenn die richtige Anzeige kommt.', 'key', 'Zuhause', 'Neuer Abschnitt', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 85)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'wohnung-finden');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Muss, Kann und Höchstmiete festlegen', null, null, null, 'medium', 'none', '{}', 1),
  ('Unterlagen zusammenstellen (Gehalt, Schufa, Ausweis)', null, null, null, 'hard', 'none', '{}', 2),
  ('Kurzen Vorstellungstext schreiben', null, null, null, 'medium', 'none', '{}', 3),
  ('Suchaufträge auf den Portalen einrichten', null, null, null, 'easy', 'none', '{}', 4),
  ('Freund*innen und Kolleg*innen Bescheid geben', null, null, null, 'easy', 'none', '{}', 5),
  ('Fünf Besichtigungen machen', null, null, null, 'hard', 'none', '{}', 6),
  ('Mietvertrag in Ruhe prüfen', null, null, null, 'medium', 'none', '{}', 7)
) as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'wohnung-finden';

-- Bereits übernommene Routinen: geschätzte Dauer nachtragen
update public.routine_steps s set estimate_sec = i.estimate_sec
from public.routines r join public.routine_template_items i on i.template_id = r.template_id
where s.routine_id = r.id and i.title = s.title and s.duration_sec is null and i.estimate_sec is not null;
