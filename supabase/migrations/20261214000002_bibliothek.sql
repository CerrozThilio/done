-- Erzeugt von scripts/gen-bibliothek.py aus content/bibliothek.txt. Nicht von Hand ändern.
-- 39 Routinen, 10 Pakete

delete from public.routine_templates where slug not in ('abend-runterfahren', 'bildschirm-pause', 'kopf-frei', 'mittagstief', 'gesund-check', 'mobility-morgen', 'bodyweight-basics', 'lauf-ritual', 'schreibtisch-stretch', 'fit-im-alltag', 'team-saison', 'deep-work', 'tagesstart-job', 'feierabend', 'wochenplanung', 'postfach-reset', 'geld-im-griff', 'abo-detox', 'einkauf-mit-plan', 'notgroschen', 'steuer-unterlagen', 'wochen-checkin', 'kleine-gesten', 'date-abend', 'fair-streiten', 'fairer-haushalt', 'sonntags-anruf', 'freundes-check', 'familienabend', 'danke-nachricht', 'geburtstag', 'kreativ-session', 'lesestunde', 'instrument-ueben', 'sprache-lernen', 'ausflug-planen', 'morgen-glow', 'abend-glow', 'morgen-starter', 'me-time', 'abend-journal', 'digital-detox', 'zehn-minuten-reset', 'waesche-runde', 'sonntags-vorbereitung', 'kueche-nach-dem-kochen', 'wg-wochenplan', 'fruehjahrsputz', 'umzug');

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('abend-runterfahren', 'routine', 'Abends runterfahren', 'Ein ruhiger Abschluss, damit der Kopf leiser wird, bevor du das Licht ausmachst.', 'moon', 'Gesundheit', 'Besser schlafen', 'daily'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, 5, 1)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'abend-runterfahren');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Handy weglegen', 'Lade es außerhalb des Schlafzimmers oder schalte den Flugmodus ein.', null, 'easy', 'none', '{}', 1),
  ('Licht dimmen', 'Große Lampen aus, warmes Licht an. Dein Körper versteht das Signal.', null, 'easy', 'none', '{}', 2),
  ('Morgen vorbereiten', 'Kleidung und Tasche für morgen bereitlegen. Eine Entscheidung weniger am Morgen.', null, 'easy', 'none', '{}', 3),
  ('Drei gute Dinge', 'Schreib drei Dinge auf, die heute gut waren. Klein zählt auch.', null, 'easy', 'none', '{}', 4),
  ('4-7-8-Atmung', '4 Sekunden einatmen, 7 halten, 8 ausatmen. Wiederhole das ruhig.', 120, 'easy', 'none', '{}', 5),
  ('Ab ins Bett', 'Gut gemacht. Der Rest des Abends gehört dir.', null, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'abend-runterfahren';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('bildschirm-pause', 'routine', 'Bildschirm-Pause', 'Zwei Minuten, die Augen, Nacken und Kopf zwischendurch durchatmen lassen.', 'eye', 'Gesundheit', 'Mehr Energie', 'daily'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 3, 2)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'bildschirm-pause');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Aufstehen', 'Steh auf und streck dich einmal lang nach oben.', null, 'easy', 'none', '{}', 1),
  ('In die Ferne schauen', 'Schau aus dem Fenster auf etwas, das weit weg ist.', 20, 'easy', 'none', '{}', 2),
  ('Schultern kreisen', 'Langsam nach hinten kreisen, dann nach vorn.', 30, 'easy', 'none', '{}', 3),
  ('Ein Glas Wasser', 'Trink ein Glas Wasser, bevor du dich wieder setzt.', null, 'easy', 'none', '{}', 4),
  ('Drei tiefe Atemzüge', 'Tief in den Bauch atmen, lang ausatmen.', 30, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'bildschirm-pause';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('kopf-frei', 'routine', 'Kopf frei in 5 Minuten', 'Wenn alles gleichzeitig zu viel ist: kurz sortieren, dann weitermachen.', 'wind', 'Gesundheit', 'Weniger Stress', 'daily'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 5, 3)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'kopf-frei');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Box-Atmung', '4 Sekunden ein, 4 halten, 4 aus, 4 halten.', 60, 'easy', 'none', '{}', 1),
  ('Alles rausschreiben', 'Schreib auf, was dir gerade im Kopf herumgeht. Ohne Ordnung, ohne Bewertung.', 120, 'easy', 'none', '{}', 2),
  ('Eine Sache wählen', 'Markiere die eine Sache, die jetzt am meisten hilft.', null, 'easy', 'none', '{}', 3),
  ('Schultern lockern', 'Schultern hochziehen, halten, fallen lassen. Dreimal.', 20, 'easy', 'none', '{}', 4),
  ('Los', 'Fang mit der markierten Sache an, nur fünf Minuten.', null, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'kopf-frei';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('mittagstief', 'routine', 'Mittagstief-Reset', 'Fünf Minuten gegen das Loch nach dem Mittagessen.', 'sun', 'Gesundheit', 'Mehr Energie', 'weekly'::public.recurrence, '{1,2,3,4,5}'::smallint[], 'easy'::public.difficulty, 7, 4)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'mittagstief');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Fenster auf', 'Frische Luft rein, kurz tief durchatmen.', null, 'easy', 'none', '{}', 1),
  ('Kurz gehen', 'Ein paar Minuten gehen, Treppe statt Aufzug zählt doppelt.', 300, 'easy', 'none', '{}', 2),
  ('Wasser trinken', 'Ein großes Glas Wasser.', null, 'easy', 'none', '{}', 3),
  ('Augen schließen', 'Eine Minute einfach nur sitzen und atmen.', 60, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'mittagstief';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('gesund-check', 'pack', 'Gesundheits-Check im Jahr', 'Die Termine, die man gern vor sich herschiebt, einmal sauber erledigt.', 'stethoscope', 'Gesundheit', 'Vorsorge', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 5)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'gesund-check');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Hausarzt-Check-up vereinbaren', null, null, 'medium', 'none', '{}', 1),
  ('Zahnarzt-Kontrolle vereinbaren', null, null, 'easy', 'none', '{}', 2),
  ('Impfpass prüfen', null, null, 'easy', 'none', '{}', 3),
  ('Augen oder Haut checken lassen', null, null, 'medium', 'none', '{}', 4),
  ('Medikamente und Hausapotheke durchsehen', null, null, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'gesund-check';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('mobility-morgen', 'routine', 'Mobility am Morgen', 'Sieben Minuten, die den Körper aufwecken, bevor der Tag losgeht.', 'stretch', 'Sport', 'Beweglich bleiben', 'daily'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 4, 6)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'mobility-morgen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Nacken kreisen', 'Langsam und klein, erst rechts, dann links herum.', 30, 'easy', 'none', '{}', 1),
  ('Katze-Kuh', 'Im Vierfüßlerstand Rücken rund machen, dann sanft durchhängen lassen.', 45, 'easy', 'none', '{}', 2),
  ('Hüftöffner', 'Großer Ausfallschritt, hinteres Knie am Boden, Hüfte nach vorn schieben. Seite wechseln.', 60, 'easy', 'none', '{}', 3),
  ('Tiefe Hocke', 'Füße hüftbreit, tief in die Hocke, Ellbogen drücken die Knie sanft nach außen.', 45, 'easy', 'none', '{}', 4),
  ('Brustöffner', 'Unterarm an den Türrahmen, Oberkörper leicht wegdrehen. Seite wechseln.', 45, 'easy', 'none', '{}', 5),
  ('Vorbeuge', 'Knie leicht gebeugt, Oberkörper locker hängen lassen.', 45, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'mobility-morgen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('bodyweight-basics', 'routine', 'Bodyweight-Basics', 'Ein Ganzkörper-Workout ohne Geräte, das in jedes Wohnzimmer passt.', 'dumbbell', 'Sport', 'Kraft aufbauen', 'weekly'::public.recurrence, '{1,3,5}'::smallint[], 'hard'::public.difficulty, 5, 7)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'bodyweight-basics');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Aufwärmen', 'Hampelmänner oder auf der Stelle laufen.', 60, 'easy', 'none', '{}', 1),
  ('Kniebeugen', '15 Wiederholungen. Gewicht auf den Fersen, Brust aufrecht.', null, 'easy', 'none', '{}', 2),
  ('Liegestütze', '10 Wiederholungen. Auf den Knien ist genauso gut.', null, 'easy', 'none', '{}', 3),
  ('Ausfallschritte', '10 pro Seite, langsam und kontrolliert.', null, 'easy', 'none', '{}', 4),
  ('Unterarmstütz', 'Körper gerade wie ein Brett, ruhig weiteratmen.', 40, 'easy', 'none', '{}', 5),
  ('Glute Bridge', '15 Wiederholungen, oben kurz halten.', null, 'easy', 'none', '{}', 6),
  ('Ausschütteln', 'Arme und Beine locker ausschütteln. Stark.', 20, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'bodyweight-basics';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('lauf-ritual', 'routine', 'Lauf-Ritual', 'Vom Sofa zur Haustür, ohne lange zu verhandeln.', 'footprints', 'Sport', 'Ausdauer', 'weekly'::public.recurrence, '{2,4,6}'::smallint[], 'medium'::public.difficulty, 6, 8)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'lauf-ritual');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Umziehen', 'Laufsachen an, Schuhe zu. Der schwerste Schritt ist geschafft.', null, 'easy', 'none', '{}', 1),
  ('Mobilisieren', 'Fußgelenke kreisen, Knie heben, Arme schwingen.', 60, 'easy', 'none', '{}', 2),
  ('Laufen', 'Starte deine Uhr oder App. Locker genug, dass du noch reden könntest.', null, 'easy', 'none', '{}', 3),
  ('Auslaufen', 'Die letzten Minuten ganz langsam gehen.', 120, 'easy', 'none', '{}', 4),
  ('Waden dehnen', 'An einer Wand abstützen, jede Seite.', 60, 'easy', 'none', '{}', 5),
  ('Trinken', 'Wasser auffüllen und kurz notieren, wie es sich angefühlt hat.', null, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'lauf-ritual';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('schreibtisch-stretch', 'routine', 'Schreibtisch-Stretch', 'Für alle, die zu lange sitzen: fünf Dehnungen direkt am Platz.', 'armchair', 'Sport', 'Beweglich bleiben', 'weekly'::public.recurrence, '{1,2,3,4,5}'::smallint[], 'easy'::public.difficulty, 2, 9)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'schreibtisch-stretch');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Seitliche Dehnung', 'Arm über den Kopf, sanft zur Seite neigen. Dann wechseln.', 30, 'easy', 'none', '{}', 1),
  ('Nacken', 'Ohr Richtung Schulter, die andere Schulter bleibt unten. Seite wechseln.', 30, 'easy', 'none', '{}', 2),
  ('Brust öffnen', 'Hände hinter dem Rücken verschränken, Brust nach vorn.', 20, 'easy', 'none', '{}', 3),
  ('Drehsitz', 'Aufrecht sitzen, Oberkörper zur Stuhllehne drehen. Beide Seiten.', 30, 'easy', 'none', '{}', 4),
  ('Handgelenke', 'Finger sanft nach hinten ziehen, dann nach unten.', 20, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'schreibtisch-stretch';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('fit-im-alltag', 'pack', 'Fit im Alltag', 'Bewegung ohne Fitnessstudio-Pflicht: Schritte jeden Tag, Training dreimal pro Woche.', 'dumbbell', 'Sport', 'Bewegung', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 10)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'fit-im-alltag');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('8.000 Schritte', null, null, 'medium', 'daily', '{}', 1),
  ('30 Minuten Training', null, null, 'hard', 'weekly', '{1,3,5}', 2),
  ('10 Minuten Dehnen', null, null, 'easy', 'weekly', '{2,4,6}', 3)
) as v(title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'fit-im-alltag';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('team-saison', 'pack', 'Team-Saison', 'Für Vereine und Teams: die kleinen Aufgaben rund ums Training fair verteilt.', 'trophy', 'Sport', 'Gemeinsam', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 11)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'team-saison');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Trikots waschen', null, null, 'medium', 'weekly', '{1}', 1),
  ('Fahrgemeinschaft fürs Wochenende klären', null, null, 'easy', 'weekly', '{4}', 2),
  ('Getränke und Bälle mitbringen', null, null, 'easy', 'weekly', '{6}', 3),
  ('Trainingszeiten im Gruppenchat bestätigen', null, null, 'easy', 'weekly', '{1}', 4)
) as v(title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'team-saison';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('deep-work', 'routine', 'Deep-Work-Block', '25 Minuten echte Konzentration auf eine Sache. Danach fühlt sich der Tag anders an.', 'target', 'Arbeit', 'Fokus', 'weekly'::public.recurrence, '{1,2,3,4,5}'::smallint[], 'hard'::public.difficulty, 33, 12)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'deep-work');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Ziel in einem Satz', 'Schreib auf, was nach diesem Block fertig sein soll.', null, 'easy', 'none', '{}', 1),
  ('Störungen aus', 'Handy umdrehen, Nicht stören an, Benachrichtigungen aus.', null, 'easy', 'none', '{}', 2),
  ('Nur ein Fenster', 'Schließ alles, was du für die Aufgabe nicht brauchst.', null, 'easy', 'none', '{}', 3),
  ('Fokus', 'Nur diese eine Sache. Wenn dir etwas einfällt, notier es und mach weiter.', 1500, 'easy', 'none', '{}', 4),
  ('Pause', 'Aufstehen, Wasser holen, aus dem Fenster schauen.', 300, 'easy', 'none', '{}', 5),
  ('Stand festhalten', 'Notier in einem Satz, wo du stehst und was als Nächstes kommt.', null, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'deep-work';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('tagesstart-job', 'routine', 'Tagesstart im Job', 'Zehn Minuten Planung, die dir den restlichen Tag Hektik sparen.', 'sunrise', 'Arbeit', 'Klarer Kopf', 'weekly'::public.recurrence, '{1,2,3,4,5}'::smallint[], 'easy'::public.difficulty, 12, 13)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'tagesstart-job');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Kalender ansehen', 'Welche Termine stehen an, wo ist freie Zeit?', null, 'easy', 'none', '{}', 1),
  ('Top 3 festlegen', 'Drei Dinge, die heute zählen. Nicht mehr.', null, 'easy', 'none', '{}', 2),
  ('Postfach in Ruhe', 'Nur sichten und sortieren, nicht alles beantworten.', 600, 'easy', 'none', '{}', 3),
  ('Mit Nummer 1 anfangen', 'Starte die wichtigste Aufgabe, bevor der Tag dich übernimmt.', null, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'tagesstart-job';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('feierabend', 'routine', 'Feierabend-Ritual', 'Ein sauberer Schnitt zwischen Arbeit und Freizeit.', 'log-out', 'Arbeit', 'Abschalten', 'weekly'::public.recurrence, '{1,2,3,4,5}'::smallint[], 'easy'::public.difficulty, 4, 14)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'feierabend');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Offene Punkte notieren', 'Alles, was noch im Kopf hängt, kommt auf eine Liste.', null, 'easy', 'none', '{}', 1),
  ('Morgen vorbereiten', 'Leg die erste Aufgabe für morgen fest.', null, 'easy', 'none', '{}', 2),
  ('Platz aufräumen', 'Schreibtisch frei, Tassen weg.', 120, 'easy', 'none', '{}', 3),
  ('Laut abschließen', 'Laptop zu und einmal „Feierabend“ sagen. Ernsthaft, es hilft.', null, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'feierabend';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('wochenplanung', 'routine', 'Wochenplanung', 'Freitags die Woche abschließen, montags entspannt starten.', 'calendar', 'Arbeit', 'Überblick', 'weekly'::public.recurrence, '{5}'::smallint[], 'medium'::public.difficulty, 3, 15)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'wochenplanung');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Erfolge der Woche', 'Schreib drei Dinge auf, die geklappt haben.', null, 'easy', 'none', '{}', 1),
  ('Offenes einsammeln', 'Was ist liegen geblieben? Alles auf eine Liste.', null, 'easy', 'none', '{}', 2),
  ('Nächste Woche ansehen', 'Termine prüfen, Engpässe erkennen.', null, 'easy', 'none', '{}', 3),
  ('Drei Wochenziele', 'Was soll nächsten Freitag erledigt sein?', null, 'easy', 'none', '{}', 4),
  ('Zeit blocken', 'Trag dir Zeitfenster für die Wochenziele in den Kalender.', null, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'wochenplanung';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('postfach-reset', 'routine', 'Postfach-Reset', 'Einmal pro Woche das Postfach entrümpeln, statt jeden Tag darin zu ertrinken.', 'inbox', 'Arbeit', 'Ordnung', 'weekly'::public.recurrence, '{3}'::smallint[], 'medium'::public.difficulty, 12, 16)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'postfach-reset');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Newsletter abbestellen', 'Drei Newsletter, die du nie liest, abbestellen.', null, 'easy', 'none', '{}', 1),
  ('Schnell-Antworten', 'Alles, was unter zwei Minuten dauert, sofort erledigen.', 600, 'easy', 'none', '{}', 2),
  ('Rest einplanen', 'Größere Mails als Aufgabe eintragen und archivieren.', null, 'easy', 'none', '{}', 3),
  ('Postfach leer', 'Genieß den Anblick.', null, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'postfach-reset';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('geld-im-griff', 'routine', 'Wochen-Geldcheck', 'Ein kurzer Blick pro Woche statt Schuhkarton-Panik am Jahresende.', 'wallet', 'Finanzen', 'Überblick', 'weekly'::public.recurrence, '{7}'::smallint[], 'medium'::public.difficulty, 3, 17)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'geld-im-griff');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Kontostand ansehen', 'Einmal ehrlich hinschauen. Das ist schon die halbe Miete.', null, 'easy', 'none', '{}', 1),
  ('Ausgaben durchgehen', 'Scroll durch die Buchungen der Woche.', null, 'easy', 'none', '{}', 2),
  ('Eine Ausgabe hinterfragen', 'Gibt es etwas, das du nächste Woche lassen würdest?', null, 'easy', 'none', '{}', 3),
  ('Sparbetrag zur Seite legen', 'Auch 10 Euro zählen.', null, 'easy', 'none', '{}', 4),
  ('Kurz notieren', 'Wie fühlt sich dein Geld gerade an? Ein Wort reicht.', null, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'geld-im-griff';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('abo-detox', 'routine', 'Abo-Detox', 'Einmal alle Abos durchgehen und behalten, was dir wirklich etwas bringt.', 'scissors', 'Finanzen', 'Geld sparen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, 3, 18)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'abo-detox');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Auszüge durchsuchen', 'Die letzten drei Monate nach wiederkehrenden Abbuchungen durchsuchen.', null, 'easy', 'none', '{}', 1),
  ('Liste machen', 'Alle Abos mit Preis pro Monat aufschreiben.', null, 'easy', 'none', '{}', 2),
  ('Jedes bewerten', 'Hast du es im letzten Monat genutzt? Ja oder nein.', null, 'easy', 'none', '{}', 3),
  ('Kündigen', 'Was du nicht nutzt, jetzt kündigen.', null, 'easy', 'none', '{}', 4),
  ('Gesparte Summe', 'Rechne aus, was du pro Jahr sparst. Feier das.', null, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'abo-detox';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('einkauf-mit-plan', 'routine', 'Einkauf mit Plan', 'Weniger Spontankäufe, weniger Weggeworfenes.', 'shopping-cart', 'Finanzen', 'Geld sparen', 'weekly'::public.recurrence, '{5}'::smallint[], 'easy'::public.difficulty, 3, 19)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'einkauf-mit-plan');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Vorräte checken', 'Kühlschrank und Schränke kurz durchsehen.', null, 'easy', 'none', '{}', 1),
  ('Drei Gerichte planen', 'Was kochst du diese Woche?', null, 'easy', 'none', '{}', 2),
  ('Liste schreiben', 'Nur was auf der Liste steht, kommt in den Wagen.', null, 'easy', 'none', '{}', 3),
  ('Budget festlegen', 'Ein Betrag für diesen Einkauf.', null, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'einkauf-mit-plan';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('notgroschen', 'pack', 'Notgroschen aufbauen', 'Ein Polster für Unvorhergesehenes, Schritt für Schritt.', 'piggy-bank', 'Finanzen', 'Sicherheit', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 20)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'notgroschen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Zielbetrag festlegen (z. B. drei Monatsausgaben)', null, null, 'medium', 'none', '{}', 1),
  ('Tagesgeldkonto auswählen und eröffnen', null, null, 'hard', 'none', '{}', 2),
  ('Dauerauftrag einrichten', null, null, 'medium', 'none', '{}', 3),
  ('Überschuss der Woche aufs Polster schieben', null, null, 'easy', 'weekly', '{7}', 4)
) as v(title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'notgroschen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('steuer-unterlagen', 'pack', 'Steuer ohne Drama', 'Alles für die Steuererklärung an einem Ort, bevor die Frist drückt.', 'file-text', 'Finanzen', 'Ordnung', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 21)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'steuer-unterlagen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Lohnsteuerbescheinigung herunterladen', null, null, 'easy', 'none', '{}', 1),
  ('Belege für Arbeitsmittel sammeln', null, null, 'medium', 'none', '{}', 2),
  ('Fahrten zur Arbeit zusammenrechnen', null, null, 'medium', 'none', '{}', 3),
  ('Spendenquittungen und Versicherungen sammeln', null, null, 'easy', 'none', '{}', 4),
  ('Steuererklärung abschicken', null, null, 'hard', 'none', '{}', 5)
) as v(title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'steuer-unterlagen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('wochen-checkin', 'routine', 'Wochen-Check-in zu zweit', 'Zwanzig Minuten, in denen ihr euch wirklich zuhört.', 'heart', 'Partner', 'Näher sein', 'weekly'::public.recurrence, '{7}'::smallint[], 'medium'::public.difficulty, 4, 22)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'wochen-checkin');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Handys weg', 'Beide Handys in einen anderen Raum.', null, 'easy', 'none', '{}', 1),
  ('Was lief gut', 'Jede*r erzählt eine Sache, die diese Woche schön war.', null, 'easy', 'none', '{}', 2),
  ('Was war schwer', 'Zuhören, nicht lösen. Einfach da sein.', null, 'easy', 'none', '{}', 3),
  ('Was brauchst du', 'Was würde dir nächste Woche helfen?', null, 'easy', 'none', '{}', 4),
  ('Termine abgleichen', 'Wer hat wann was vor?', null, 'easy', 'none', '{}', 5),
  ('Etwas Schönes planen', 'Eine gemeinsame Sache für die nächste Woche festlegen.', null, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'wochen-checkin';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('kleine-gesten', 'routine', 'Kleine Gesten', 'Drei winzige Dinge, die eine Beziehung jeden Tag ein bisschen wärmer machen.', 'sparkles', 'Partner', 'Näher sein', 'daily'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 1, 23)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'kleine-gesten');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Wertschätzung schicken', 'Schreib eine Sache, die du heute an deinem Menschen schätzt.', null, 'easy', 'none', '{}', 1),
  ('Lange Umarmung', 'Mindestens sechs Sekunden. Länger ist erlaubt.', 6, 'easy', 'none', '{}', 2),
  ('Eine echte Frage', 'Frag nach dem Tag und hör bis zum Ende zu.', null, 'easy', 'none', '{}', 3)
) as v(title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'kleine-gesten';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('date-abend', 'routine', 'Date-Abend', 'Einmal pro Woche bewusst Zeit nur zu zweit, auch zu Hause.', 'wine', 'Partner', 'Zeit zu zweit', 'weekly'::public.recurrence, '{6}'::smallint[], 'medium'::public.difficulty, 3, 24)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'date-abend');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Idee aussuchen', 'Kochen, Spaziergang, Kino oder etwas Neues.', null, 'easy', 'none', '{}', 1),
  ('Planen', 'Reservieren, einkaufen oder Route raussuchen.', null, 'easy', 'none', '{}', 2),
  ('Schön machen', 'Umziehen, Kerze an, Musik.', null, 'easy', 'none', '{}', 3),
  ('Handys lautlos', 'Ab jetzt nur ihr zwei.', null, 'easy', 'none', '{}', 4),
  ('Danke sagen', 'Am Ende sagen, was dir heute gefallen hat.', null, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'date-abend';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('fair-streiten', 'routine', 'Fair klären', 'Wenn es gekracht hat: ein Weg zurück zueinander.', 'handshake', 'Partner', 'Gut streiten', 'none'::public.recurrence, '{}'::smallint[], 'hard'::public.difficulty, 13, 25)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'fair-streiten');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Pause machen', 'Erst runterkommen. Vereinbart, wann ihr weiterredet.', 600, 'easy', 'none', '{}', 1),
  ('Ich-Botschaft', '„Ich habe mich … gefühlt, weil …“ statt Vorwürfen.', null, 'easy', 'none', '{}', 2),
  ('Zuhören', 'Fass zusammen, was du gehört hast, bevor du antwortest.', null, 'easy', 'none', '{}', 3),
  ('Gemeinsame Lösung', 'Was macht jede*r beim nächsten Mal anders?', null, 'easy', 'none', '{}', 4),
  ('Versöhnen', 'Eine Umarmung, ein Danke, ein Lachen.', null, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'fair-streiten';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('fairer-haushalt', 'pack', 'Fairer Haushalt zu zweit', 'Auch die unsichtbare Arbeit sichtbar machen: Planen zählt genauso wie Putzen.', 'scale', 'Partner', 'Gemeinsam', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 26)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'fairer-haushalt');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Wocheneinkauf planen', null, null, 'medium', 'weekly', '{5}', 1),
  ('Essensplan für die Woche', null, null, 'medium', 'weekly', '{7}', 2),
  ('Wäsche waschen und wegräumen', null, null, 'medium', 'weekly', '{3}', 3),
  ('Termine und Geschenke im Blick behalten', null, null, 'medium', 'weekly', '{1}', 4),
  ('Bad putzen', null, null, 'medium', 'weekly', '{6}', 5)
) as v(title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'fairer-haushalt';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('sonntags-anruf', 'routine', 'Sonntags-Anruf', 'Ein Anruf pro Woche bei jemandem, der dir wichtig ist.', 'phone', 'Freunde & Familie', 'In Kontakt bleiben', 'weekly'::public.recurrence, '{7}'::smallint[], 'easy'::public.difficulty, 3, 27)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'sonntags-anruf');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Wen anrufen', 'Wähl eine Person, von der du länger nichts gehört hast.', null, 'easy', 'none', '{}', 1),
  ('Eine Frage überlegen', 'Was möchtest du wirklich wissen?', null, 'easy', 'none', '{}', 2),
  ('Anrufen', 'Einfach durchklingeln, ohne Vorwarnung ist es oft am schönsten.', null, 'easy', 'none', '{}', 3),
  ('Nächstes Treffen', 'Halte fest, wann ihr euch seht oder wieder sprecht.', null, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'sonntags-anruf';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('freundes-check', 'routine', 'Freund*innen-Check', 'Fünf Minuten, damit Freundschaften nicht einschlafen.', 'users', 'Freunde & Familie', 'In Kontakt bleiben', 'weekly'::public.recurrence, '{3}'::smallint[], 'easy'::public.difficulty, 3, 28)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'freundes-check');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Chats durchscrollen', 'Wer ist lange nach unten gerutscht?', null, 'easy', 'none', '{}', 1),
  ('Drei Menschen schreiben', 'Eine kurze Nachricht, ein Foto, ein Insider.', null, 'easy', 'none', '{}', 2),
  ('Treffen vorschlagen', 'Mach einen konkreten Vorschlag mit Tag und Ort.', null, 'easy', 'none', '{}', 3),
  ('Geburtstage checken', 'Wer hat in den nächsten zwei Wochen Geburtstag?', null, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'freundes-check';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('familienabend', 'routine', 'Familienabend', 'Ein Abend in der Woche, an dem alle wirklich da sind.', 'home', 'Freunde & Familie', 'Zeit zusammen', 'weekly'::public.recurrence, '{6}'::smallint[], 'medium'::public.difficulty, 3, 29)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'familienabend');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Handys in den Korb', 'Alle, auch die Großen.', null, 'easy', 'none', '{}', 1),
  ('Aktivität wählen', 'Spiel, Film, Kochen oder Puzzle. Reihum darf jemand anders wählen.', null, 'easy', 'none', '{}', 2),
  ('Snacks', 'Etwas Leckeres auf den Tisch.', null, 'easy', 'none', '{}', 3),
  ('Highlight der Woche', 'Jede*r erzählt, was diese Woche am schönsten war.', null, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'familienabend';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('danke-nachricht', 'routine', 'Danke-Nachricht', 'Einmal pro Woche jemandem sagen, wofür du dankbar bist.', 'message-circle-heart', 'Freunde & Familie', 'Wertschätzung', 'weekly'::public.recurrence, '{4}'::smallint[], 'easy'::public.difficulty, 2, 30)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'danke-nachricht');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Person wählen', 'Wer hat dir in letzter Zeit gutgetan?', null, 'easy', 'none', '{}', 1),
  ('Moment erinnern', 'An welchen konkreten Moment denkst du?', null, 'easy', 'none', '{}', 2),
  ('Schicken', 'Als Text oder Sprachnachricht. Kurz und ehrlich.', null, 'easy', 'none', '{}', 3)
) as v(title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'danke-nachricht';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('geburtstag', 'pack', 'Geburtstag vorbereiten', 'Nie wieder Last-Minute-Geschenke an der Tankstelle.', 'gift', 'Freunde & Familie', 'Freude machen', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 31)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'geburtstag');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Geschenkidee notieren', null, null, 'easy', 'none', '{}', 1),
  ('Geschenk besorgen', null, null, 'medium', 'none', '{}', 2),
  ('Karte schreiben', null, null, 'easy', 'none', '{}', 3),
  ('Am Tag anrufen oder vorbeigehen', null, null, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'geburtstag';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('kreativ-session', 'routine', 'Kreativ-Session', 'Zeichnen, Schreiben, Basteln: eine feste Zeit nur für deine Ideen.', 'palette', 'Hobbys', 'Kreativ sein', 'weekly'::public.recurrence, '{2,4}'::smallint[], 'medium'::public.difficulty, 33, 32)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'kreativ-session');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Platz vorbereiten', 'Material raus, Tisch frei.', null, 'easy', 'none', '{}', 1),
  ('Musik an', 'Etwas, das dich in Stimmung bringt.', null, 'easy', 'none', '{}', 2),
  ('Aufwärmen', 'Fünf Minuten ohne Ziel kritzeln oder schreiben.', 300, 'easy', 'none', '{}', 3),
  ('Hauptsession', 'Jetzt an deinem Projekt. Fertig muss es nicht werden.', 1500, 'easy', 'none', '{}', 4),
  ('Foto vom Ergebnis', 'Halte fest, was entstanden ist.', null, 'easy', 'none', '{}', 5),
  ('Aufräumen', 'Damit es beim nächsten Mal sofort losgehen kann.', null, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'kreativ-session';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('lesestunde', 'routine', 'Lesestunde', 'Zwanzig Minuten mit einem Buch statt mit dem Feed.', 'book-open', 'Hobbys', 'Mehr lesen', 'daily'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 22, 33)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'lesestunde');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Handy weglegen', 'Am besten in einen anderen Raum.', null, 'easy', 'none', '{}', 1),
  ('Tee oder Wasser', 'Mach es dir gemütlich.', null, 'easy', 'none', '{}', 2),
  ('Lesen', 'Einfach lesen. Wenn du abschweifst, kurz zurück zur letzten Zeile.', 1200, 'easy', 'none', '{}', 3),
  ('Ein Satz', 'Merk dir einen Satz, der hängen geblieben ist.', null, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'lesestunde';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('instrument-ueben', 'routine', 'Instrument üben', 'Kurz und regelmäßig schlägt lang und selten.', 'music', 'Hobbys', 'Dranbleiben', 'weekly'::public.recurrence, '{1,3,5}'::smallint[], 'medium'::public.difficulty, 26, 34)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'instrument-ueben');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Stimmen', 'Instrument stimmen, Noten bereitlegen.', null, 'easy', 'none', '{}', 1),
  ('Aufwärmen', 'Tonleitern oder einfache Übungen.', 300, 'easy', 'none', '{}', 2),
  ('Schwierige Stelle', 'Die eine Stelle, die noch hakt. Langsam.', 900, 'easy', 'none', '{}', 3),
  ('Lieblingsstück', 'Zum Schluss etwas, das einfach Spaß macht.', 300, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'instrument-ueben';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('sprache-lernen', 'routine', 'Sprache lernen', 'Jeden Tag ein kleines Stück, damit es hängen bleibt.', 'languages', 'Hobbys', 'Neues lernen', 'daily'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 11, 35)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'sprache-lernen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Vokabeln', 'Wiederholen, was fällig ist.', 300, 'easy', 'none', '{}', 1),
  ('Hören', 'Ein Podcast, ein Lied oder ein kurzes Video in der Sprache.', 300, 'easy', 'none', '{}', 2),
  ('Laut sprechen', 'Sag drei Sätze über deinen Tag. Laut.', null, 'easy', 'none', '{}', 3)
) as v(title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'sprache-lernen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('ausflug-planen', 'routine', 'Ausflug planen', 'Damit das Wochenende nicht einfach so verschwindet.', 'map', 'Hobbys', 'Rauskommen', 'weekly'::public.recurrence, '{4}'::smallint[], 'easy'::public.difficulty, 3, 36)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'ausflug-planen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Idee aussuchen', 'Wandern, Museum, See, Stadt. Irgendwo, wo du noch nicht warst.', null, 'easy', 'none', '{}', 1),
  ('Wetter checken', 'Plan B für Regen überlegen.', null, 'easy', 'none', '{}', 2),
  ('Leute fragen', 'Wer kommt mit?', null, 'easy', 'none', '{}', 3),
  ('Vorbereiten', 'Tickets, Proviant, Abfahrtszeit.', null, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'ausflug-planen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('morgen-glow', 'routine', 'Morgen-Glow', 'Koreanisch inspirierte Pflege in sieben Schritten. Ruhig, gründlich, wach.', 'sparkle', 'Self-Care', 'Glow-Haut', 'daily'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, 3, 37)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'morgen-glow');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Sanfte Reinigung', 'Mit lauwarmem Wasser und wenig Schaum einmassieren, dann abspülen.', 60, 'easy', 'none', '{}', 1),
  ('Toner', 'Ein paar Tropfen in die Handflächen geben und sanft ins Gesicht drücken.', 20, 'easy', 'none', '{}', 2),
  ('Essence', 'Dünn auftragen und einziehen lassen. Atme dabei ruhig durch.', 30, 'easy', 'none', '{}', 3),
  ('Serum', 'Zwei, drei Tropfen auf Stirn, Wangen und Kinn verteilen.', 30, 'easy', 'none', '{}', 4),
  ('Augenpflege', 'Mit dem Ringfinger leicht um die Augen tupfen, nicht reiben.', 15, 'easy', 'none', '{}', 5),
  ('Feuchtigkeitscreme', 'Eine erbsengroße Menge gleichmäßig einarbeiten.', 30, 'easy', 'none', '{}', 6),
  ('Sonnenschutz', 'Großzügig auftragen, auch an Ohren und Hals. Fertig für den Tag.', 20, 'easy', 'none', '{}', 7)
) as v(title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'morgen-glow';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('abend-glow', 'routine', 'Abend-Glow', 'Den Tag abwaschen: doppelte Reinigung und Pflege für die Nacht.', 'moon-star', 'Self-Care', 'Glow-Haut', 'daily'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, 4, 38)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'abend-glow');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Ölreinigung', 'Reinigungsöl auf die trockene Haut, sanft einmassieren, mit Wasser emulgieren.', 60, 'easy', 'none', '{}', 1),
  ('Schaumreinigung', 'Zweite Reinigung mit mildem Schaum, gut abspülen.', 45, 'easy', 'none', '{}', 2),
  ('Toner', 'In die Haut drücken, nicht reiben.', 20, 'easy', 'none', '{}', 3),
  ('Serum', 'Dein Nacht-Serum dünn verteilen.', 30, 'easy', 'none', '{}', 4),
  ('Nachtcreme', 'Großzügig auftragen, Hals nicht vergessen.', 30, 'easy', 'none', '{}', 5),
  ('Lippenpflege', 'Zum Schluss die Lippen. Gute Nacht.', null, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'abend-glow';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('morgen-starter', 'routine', 'Morgen-Starter', 'Fünf kleine Dinge, die den Tag in die richtige Richtung schubsen.', 'sunrise', 'Self-Care', 'Guter Start', 'daily'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 17, 39)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'morgen-starter');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Ein großes Glas Wasser', 'Noch vor dem Kaffee.', null, 'easy', 'none', '{}', 1),
  ('Tageslicht', 'Fenster auf oder kurz raus. Licht macht wach.', 300, 'easy', 'none', '{}', 2),
  ('Bett machen', 'Die erste erledigte Sache des Tages.', null, 'easy', 'none', '{}', 3),
  ('Die eine wichtige Sache', 'Was soll heute auf jeden Fall passieren?', null, 'easy', 'none', '{}', 4),
  ('Frühstück ohne Handy', 'Zehn Minuten nur für dich.', 600, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'morgen-starter';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('me-time', 'routine', 'Me-Time am Sonntag', 'Eine Stunde, die nur dir gehört. Ohne schlechtes Gewissen.', 'bath', 'Self-Care', 'Auftanken', 'weekly'::public.recurrence, '{7}'::smallint[], 'easy'::public.difficulty, 22, 40)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'me-time');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Musik an', 'Deine Lieblingsplaylist.', null, 'easy', 'none', '{}', 1),
  ('Warm duschen oder baden', 'Lass dir Zeit.', null, 'easy', 'none', '{}', 2),
  ('Gesichtsmaske', 'Hinlegen, Augen zu, einwirken lassen.', 600, 'easy', 'none', '{}', 3),
  ('Journaling', 'Wie war deine Woche? Was nimmst du mit?', 600, 'easy', 'none', '{}', 4),
  ('Etwas Schönes', 'Ein Kapitel lesen, eine Folge schauen, ein Tee. Du entscheidest.', null, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'me-time';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('abend-journal', 'routine', 'Abend-Journal', 'Fünf Fragen, die den Tag sortieren und den Kopf leiser machen.', 'notebook-pen', 'Self-Care', 'Klarer Kopf', 'daily'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 3, 41)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'abend-journal');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Drei gute Dinge', 'Was war heute schön?', null, 'easy', 'none', '{}', 1),
  ('Was hat gestresst', 'Schreib es auf, dann darf es da liegen bleiben.', null, 'easy', 'none', '{}', 2),
  ('Worauf bist du stolz', 'Auch Kleinigkeiten zählen.', null, 'easy', 'none', '{}', 3),
  ('Was lässt du los', 'Was nimmst du nicht mit in den nächsten Tag?', null, 'easy', 'none', '{}', 4),
  ('Morgen freue ich mich auf', 'Eine Sache reicht.', null, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'abend-journal';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('digital-detox', 'routine', 'Digitale Stunde Pause', 'Eine Stunde offline, die sich länger anfühlt als jeder Feed.', 'bell-off', 'Self-Care', 'Abschalten', 'weekly'::public.recurrence, '{6}'::smallint[], 'medium'::public.difficulty, 3, 42)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'digital-detox');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Ankündigen', 'Sag Bescheid, dass du eine Stunde offline bist.', null, 'easy', 'none', '{}', 1),
  ('Handy aus', 'Wirklich aus, nicht nur lautlos. In eine Schublade.', null, 'easy', 'none', '{}', 2),
  ('Etwas Analoges', 'Spazieren, lesen, kochen, Musik hören.', null, 'easy', 'none', '{}', 3),
  ('Zurück', 'Wie fühlt es sich an? Ein Satz ins Journal.', null, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'digital-detox';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('zehn-minuten-reset', 'routine', '10-Minuten-Reset', 'Zehn Minuten, und die Wohnung fühlt sich wieder nach dir an.', 'sparkles', 'Zuhause', 'Ordnung', 'daily'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 9, 43)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'zehn-minuten-reset');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Geschirr', 'Alles in die Spülmaschine oder ins Becken.', 120, 'easy', 'none', '{}', 1),
  ('Flächen frei', 'Tisch und Arbeitsfläche freiräumen.', 120, 'easy', 'none', '{}', 2),
  ('Kissen und Decken', 'Sofa aufschütteln, Decke falten.', 60, 'easy', 'none', '{}', 3),
  ('Müll raus', 'Volle Beutel gleich mitnehmen.', 60, 'easy', 'none', '{}', 4),
  ('Boden', 'Einmal kurz durchfegen oder saugen, wo man es sieht.', 120, 'easy', 'none', '{}', 5),
  ('Genießen', 'Einmal umschauen. Sieht gut aus.', null, 'easy', 'none', '{}', 6)
) as v(title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'zehn-minuten-reset';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('waesche-runde', 'routine', 'Wäsche-Runde', 'Von Wäscheberg zu Schrank, ohne dass es eine Woche dauert.', 'shirt', 'Zuhause', 'Ordnung', 'weekly'::public.recurrence, '{3}'::smallint[], 'medium'::public.difficulty, 3, 44)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'waesche-runde');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Sortieren', 'Hell, dunkel, Handtücher.', null, 'easy', 'none', '{}', 1),
  ('Waschen', 'Maschine starten.', null, 'easy', 'none', '{}', 2),
  ('Aufhängen', 'Gleich nach dem Ende, dann knittert nichts.', null, 'easy', 'none', '{}', 3),
  ('Zusammenlegen', 'Musik oder Podcast an und los.', null, 'easy', 'none', '{}', 4),
  ('Wegräumen', 'Direkt in den Schrank, nicht auf den Stuhl.', null, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'waesche-runde';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('sonntags-vorbereitung', 'routine', 'Sonntags-Vorbereitung', 'Eine halbe Stunde am Sonntag spart dir die Hektik unter der Woche.', 'calendar-check', 'Zuhause', 'Entspannte Woche', 'weekly'::public.recurrence, '{7}'::smallint[], 'medium'::public.difficulty, 3, 45)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'sonntags-vorbereitung');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Essensplan', 'Was gibt es Montag bis Freitag?', null, 'easy', 'none', '{}', 1),
  ('Einkaufsliste', 'Alles, was dafür fehlt.', null, 'easy', 'none', '{}', 2),
  ('Kleidung', 'Outfits für die ersten Tage vorbereiten.', null, 'easy', 'none', '{}', 3),
  ('Kalender', 'Termine der Woche ansehen und mit den Mitbewohnenden teilen.', null, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'sonntags-vorbereitung';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('kueche-nach-dem-kochen', 'routine', 'Küche nach dem Kochen', 'Fünf Minuten direkt nach dem Essen statt einer Stunde am nächsten Tag.', 'chef-hat', 'Zuhause', 'Ordnung', 'daily'::public.recurrence, '{}'::smallint[], 'easy'::public.difficulty, 3, 46)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'kueche-nach-dem-kochen');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Herd abwischen', 'Solange er noch warm ist, geht es am leichtesten.', null, 'easy', 'none', '{}', 1),
  ('Geschirr', 'Spülmaschine einräumen oder abwaschen.', null, 'easy', 'none', '{}', 2),
  ('Arbeitsfläche', 'Einmal komplett abwischen.', null, 'easy', 'none', '{}', 3),
  ('Lappen auswaschen', 'Und zum Trocknen aufhängen.', null, 'easy', 'none', '{}', 4)
) as v(title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'kueche-nach-dem-kochen';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('wg-wochenplan', 'pack', 'WG-Wochenplan', 'Die Klassiker im Haushalt, fair über die Woche verteilt. Ideal für WG oder Familie.', 'house', 'Zuhause', 'Gemeinsam', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 47)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'wg-wochenplan');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Bad putzen', null, null, 'medium', 'weekly', '{6}', 1),
  ('Küche gründlich sauber machen', null, null, 'medium', 'weekly', '{3}', 2),
  ('Staubsaugen', null, null, 'medium', 'weekly', '{6}', 3),
  ('Müll rausbringen', null, null, 'easy', 'weekly', '{1,4}', 4),
  ('Wocheneinkauf', null, null, 'medium', 'weekly', '{5}', 5)
) as v(title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'wg-wochenplan';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('fruehjahrsputz', 'pack', 'Frühjahrsputz', 'Einmal alles, was sonst liegen bleibt.', 'spray-can', 'Zuhause', 'Frischer Start', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 48)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'fruehjahrsputz');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Fenster putzen', null, null, 'hard', 'none', '{}', 1),
  ('Kühlschrank ausräumen und auswischen', null, null, 'medium', 'none', '{}', 2),
  ('Kleiderschrank ausmisten', null, null, 'hard', 'none', '{}', 3),
  ('Backofen reinigen', null, null, 'medium', 'none', '{}', 4),
  ('Matratze lüften und wenden', null, null, 'easy', 'none', '{}', 5)
) as v(title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'fruehjahrsputz';

insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order) values ('umzug', 'pack', 'Umzug ohne Chaos', 'Die wichtigsten Schritte rund um den Umzug, damit nichts vergessen wird.', 'package', 'Zuhause', 'Neuer Abschnitt', 'none'::public.recurrence, '{}'::smallint[], 'medium'::public.difficulty, null, 49)
  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order;
delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = 'umzug');
insert into public.routine_template_items (template_id, title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order
from public.routine_templates t, (values
  ('Umzugstermin und Helfende festlegen', null, null, 'medium', 'none', '{}', 1),
  ('Kartons besorgen', null, null, 'easy', 'none', '{}', 2),
  ('Nachsendeauftrag einrichten', null, null, 'easy', 'none', '{}', 3),
  ('Strom, Internet und Versicherungen ummelden', null, null, 'medium', 'none', '{}', 4),
  ('Wohnsitz beim Bürgeramt ummelden', null, null, 'medium', 'none', '{}', 5)
) as v(title, instruction, duration_sec, difficulty, recurrence, weekdays, sort_order)
where t.slug = 'umzug';
