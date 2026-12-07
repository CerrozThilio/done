-- Eigene, kuratierte Routinen-Vorlagen (keine Creator-Inhalte)
with t as (
  insert into public.routine_templates (slug, title, description, icon, suggested_category, sort_order) values
    ('morgen-starter', 'Morgen-Starter', 'Fünf kleine Dinge, die den Tag in die richtige Richtung schubsen.', '🌅', 'Self-Care', 1),
    ('wg-wochenplan', 'WG-Wochenplan', 'Die Klassiker im Haushalt, fair über die Woche verteilt.', '🧽', 'Zuhause', 2),
    ('fit-in-30', 'Fit im Alltag', 'Bewegung ohne Fitnessstudio-Pflicht: dreimal pro Woche plus tägliche Schritte.', '💪', 'Sport', 3),
    ('geld-im-griff', 'Geld im Griff', 'Ein kurzer Finanz-Check pro Woche statt Schuhkarton-Panik am Jahresende.', '💶', 'Finanzen', 4),
    ('abend-runterfahren', 'Abends runterfahren', 'Besser schlafen mit einem ruhigen Abschluss des Tages.', '🌙', 'Gesundheit', 5)
  returning id, slug
)
insert into public.routine_template_items (template_id, title, difficulty, recurrence, weekdays, sort_order)
select t.id, i.title, i.difficulty::public.difficulty, i.recurrence::public.recurrence, i.weekdays::smallint[], i.sort_order
from t join (values
  ('morgen-starter', 'Ein großes Glas Wasser trinken', 'easy', 'daily', '{}', 1),
  ('morgen-starter', '5 Minuten Tageslicht oder frische Luft', 'easy', 'daily', '{}', 2),
  ('morgen-starter', 'Bett machen', 'easy', 'daily', '{}', 3),
  ('morgen-starter', 'Die eine wichtigste Aufgabe des Tages festlegen', 'easy', 'daily', '{}', 4),
  ('morgen-starter', '10 Minuten ohne Handy frühstücken', 'medium', 'daily', '{}', 5),
  ('wg-wochenplan', 'Bad putzen', 'medium', 'weekly', '{6}', 1),
  ('wg-wochenplan', 'Küche gründlich sauber machen', 'medium', 'weekly', '{3}', 2),
  ('wg-wochenplan', 'Staubsaugen', 'medium', 'weekly', '{6}', 3),
  ('wg-wochenplan', 'Müll rausbringen', 'easy', 'weekly', '{1,4}', 4),
  ('wg-wochenplan', 'Wocheneinkauf', 'medium', 'weekly', '{5}', 5),
  ('fit-in-30', '8.000 Schritte', 'medium', 'daily', '{}', 1),
  ('fit-in-30', '30 Minuten Training', 'hard', 'weekly', '{1,3,5}', 2),
  ('fit-in-30', '10 Minuten Dehnen', 'easy', 'weekly', '{2,4,6}', 3),
  ('geld-im-griff', 'Kontoauszüge der Woche durchgehen', 'medium', 'weekly', '{7}', 1),
  ('geld-im-griff', 'Sparbetrag zur Seite legen', 'easy', 'weekly', '{1}', 2),
  ('geld-im-griff', 'Ein Abo oder eine Ausgabe hinterfragen', 'medium', 'weekly', '{7}', 3),
  ('abend-runterfahren', 'Bildschirme 30 Minuten vor dem Schlafen weglegen', 'medium', 'daily', '{}', 1),
  ('abend-runterfahren', '3 gute Dinge des Tages aufschreiben', 'easy', 'daily', '{}', 2),
  ('abend-runterfahren', 'Kleidung und Tasche für morgen bereitlegen', 'easy', 'daily', '{}', 3)
) as i(slug, title, difficulty, recurrence, weekdays, sort_order) on i.slug = t.slug;
