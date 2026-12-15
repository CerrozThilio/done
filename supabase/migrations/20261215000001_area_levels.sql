-- Done v0.7: Stufen pro Lebensbereich
--
-- Prinzipien:
-- * Jeder Bereich hat Stufen 1 (Startpunkt) bis 5 (Meisterhaft), beschrieben durch Verhalten, nicht durch Vergleich.
-- * Das Wochenziel je Bereich setzt die Person selbst (categories.weekly_target). Done schlägt keins vor.
-- * Aufsteigen nur mit Nachweis: Wochenziel N Wochen in Folge erreicht (misst Done)
--   plus die Kriterien der nächsten Stufe (bestätigt die Person per Häkchen, auf Vertrauen).
-- * Die Selbsteinstufung ist vorläufig, bis das Wochenziel 4 Wochen in Folge erreicht wurde.
-- * Stufen und Häkchen sind strikt privat. Beiträge zu Gruppenaufgaben zählen über
--   task_completions.category_id automatisch für die eigene Stufe mit.
-- * Gefühl bleibt in life_ratings (1 … 10). Die App zeigt es auf derselben Skala wie die Stufen (1 … 5, aufgerundet halbiert).

-- ---------------------------------------------------------------------------
-- Wochenziel je Bereich (Anzahl erledigter Aufgaben pro Woche)
-- ---------------------------------------------------------------------------
alter table public.categories
  add column if not exists weekly_target smallint check (weekly_target between 1 and 21);

-- ---------------------------------------------------------------------------
-- Inhalte: Beschreibung und Kriterien je Bereich und Stufe ('*' = eigene Bereiche)
-- ---------------------------------------------------------------------------
create table if not exists public.area_level_content (
  area text not null,
  level smallint not null check (level between 1 and 5),
  description text not null,
  criteria text[] not null default '{}',
  primary key (area, level)
);
alter table public.area_level_content enable row level security;
drop policy if exists area_level_content_select on public.area_level_content;
create policy area_level_content_select on public.area_level_content for select using (auth.uid() is not null);

-- ---------------------------------------------------------------------------
-- Stufe je Bereich (nur über die Funktionen unten schreibbar)
-- ---------------------------------------------------------------------------
create table if not exists public.area_levels (
  category_id uuid primary key references public.categories(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  level smallint not null check (level between 1 and 5),
  provisional boolean not null default true,
  level_since date not null default current_date,
  updated_at timestamptz not null default now()
);
create index if not exists area_levels_user_idx on public.area_levels(user_id);
alter table public.area_levels enable row level security;
drop policy if exists area_levels_select on public.area_levels;
create policy area_levels_select on public.area_levels for select using (user_id = auth.uid());

-- Häkchen für Kriterien („bestätigst du“): idx ist die Position in area_level_content.criteria (ab 1)
create table if not exists public.area_criteria_checks (
  category_id uuid not null references public.categories(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  level smallint not null check (level between 2 and 5),
  idx smallint not null check (idx between 1 and 10),
  checked_at timestamptz not null default now(),
  primary key (category_id, level, idx)
);
alter table public.area_criteria_checks enable row level security;
drop policy if exists area_checks_select on public.area_criteria_checks;
drop policy if exists area_checks_insert on public.area_criteria_checks;
drop policy if exists area_checks_delete on public.area_criteria_checks;
create policy area_checks_select on public.area_criteria_checks for select using (user_id = auth.uid());
create policy area_checks_insert on public.area_criteria_checks for insert with check (
  user_id = auth.uid()
  and exists (select 1 from public.categories c where c.id = category_id and c.user_id = auth.uid())
);
create policy area_checks_delete on public.area_criteria_checks for delete using (user_id = auth.uid());

-- ---------------------------------------------------------------------------
-- Hilfsfunktionen
-- ---------------------------------------------------------------------------
-- Inhalte eines Bereichs: Standardname, sonst die generischen Stufen
create or replace function public._area_key(p_category uuid)
returns text language sql stable security definer set search_path = public as $$
  select coalesce(
    (select c.name from categories c join area_level_content a on a.area = c.name and a.level = 1 where c.id = p_category),
    '*')
$$;

-- Wochen in Folge, die eine Stufe halten muss, bevor die nächste kommt
create or replace function public.area_weeks_for_next(p_level integer)
returns integer language sql immutable as $$
  select case p_level when 1 then 4 when 2 then 13 when 3 then 26 when 4 then 52 else null end
$$;

-- Erledigungen der Person in einem Bereich in der Woche ab Montag p_week
create or replace function public._area_week_count(p_uid uuid, p_category uuid, p_week date)
returns integer language sql stable security definer set search_path = public as $$
  select count(*)::int from task_completions
  where user_id = p_uid and category_id = p_category
    and completed_on >= p_week and completed_on < p_week + 7
$$;

-- Volle Wochen in Folge: zählt ab dieser Woche, wenn sie schon voll ist, sonst ab letzter Woche
create or replace function public._area_full_weeks(p_uid uuid, p_category uuid, p_target integer, p_today date)
returns integer language plpgsql stable security definer set search_path = public as $$
declare w date := date_trunc('week', p_today)::date; n integer := 0;
begin
  if p_target is null then return 0; end if;
  if public._area_week_count(p_uid, p_category, w) < p_target then w := w - 7; end if;
  for i in 1..60 loop
    exit when public._area_week_count(p_uid, p_category, w) < p_target;
    n := n + 1; w := w - 7;
  end loop;
  return n;
end $$;

-- ---------------------------------------------------------------------------
-- Selbsteinstufung: nur solange noch keine Stufe bestätigt ist
-- ---------------------------------------------------------------------------
create or replace function public.set_area_level(p_category uuid, p_level integer)
returns void language plpgsql security definer set search_path = public as $$
declare cur public.area_levels;
begin
  if auth.uid() is null then raise exception 'not authenticated'; end if;
  if p_level not between 1 and 5 then raise exception 'invalid level'; end if;
  if not exists (select 1 from categories c where c.id = p_category and c.user_id = auth.uid()) then
    raise exception 'not allowed';
  end if;
  select * into cur from area_levels where category_id = p_category;
  if found and not cur.provisional then raise exception 'level already confirmed'; end if;
  insert into area_levels (category_id, user_id, level, provisional, level_since, updated_at)
  values (p_category, auth.uid(), p_level, true, current_date, now())
  on conflict (category_id) do update set level = excluded.level, provisional = true,
    level_since = current_date, updated_at = now();
end $$;

-- ---------------------------------------------------------------------------
-- Stand aller eigenen Bereiche
-- ---------------------------------------------------------------------------
create or replace function public.get_area_levels(p_today date default current_date)
returns jsonb language plpgsql stable security definer set search_path = public as $$
declare uid uuid := auth.uid();
begin
  if uid is null then raise exception 'not authenticated'; end if;
  if p_today > current_date + 1 or p_today < current_date - 1 then p_today := current_date; end if;
  return coalesce((
    select jsonb_agg(jsonb_build_object(
      'category_id', c.id,
      'area', public._area_key(c.id),
      'level', l.level,
      'provisional', coalesce(l.provisional, true),
      'level_since', l.level_since,
      'weekly_target', c.weekly_target,
      'week_count', public._area_week_count(uid, c.id, date_trunc('week', p_today)::date),
      'full_weeks', public._area_full_weeks(uid, c.id, c.weekly_target, p_today),
      'weeks_for_next', public.area_weeks_for_next(l.level),
      'checks', coalesce((
        select jsonb_agg(jsonb_build_object('level', k.level, 'idx', k.idx) order by k.level, k.idx)
        from area_criteria_checks k where k.category_id = c.id), '[]'::jsonb)
    ) order by c.sort_order)
    from categories c left join area_levels l on l.category_id = c.id
    where c.user_id = uid and c.archived_at is null
  ), '[]'::jsonb);
end $$;

-- ---------------------------------------------------------------------------
-- Nach dem Abhaken oder einem Häkchen aufrufen: bestätigt Einstufungen und vergibt Aufstiege.
-- Höchstens ein Schritt pro Bereich und Aufruf.
-- ---------------------------------------------------------------------------
create or replace function public.claim_area_levels(p_today date default current_date)
returns jsonb language plpgsql security definer set search_path = public as $$
declare
  uid uuid := auth.uid();
  r record; weeks integer; need integer; total integer; checked integer;
  events jsonb := '[]'::jsonb;
begin
  if uid is null then raise exception 'not authenticated'; end if;
  if p_today > current_date + 1 or p_today < current_date - 1 then p_today := current_date; end if;
  for r in
    select l.*, c.name, c.color, c.weekly_target from area_levels l join categories c on c.id = l.category_id
    where l.user_id = uid and c.archived_at is null
    for update of l
  loop
    weeks := public._area_full_weeks(uid, r.category_id, r.weekly_target, p_today);
    if r.provisional then
      if weeks >= 4 then
        update area_levels set provisional = false, updated_at = now() where category_id = r.category_id;
        events := events || jsonb_build_object('kind', 'confirmed', 'category_id', r.category_id,
          'name', r.name, 'color', r.color, 'level', r.level);
      end if;
      continue;
    end if;
    if r.level >= 5 then continue; end if;
    need := public.area_weeks_for_next(r.level);
    if weeks < need then continue; end if;
    select coalesce(cardinality(a.criteria), 0) into total
      from area_level_content a where a.area = public._area_key(r.category_id) and a.level = r.level + 1;
    select count(*) into checked from area_criteria_checks k
      where k.category_id = r.category_id and k.level = r.level + 1 and k.idx <= coalesce(total, 0);
    if checked < coalesce(total, 0) then continue; end if;
    update area_levels set level = r.level + 1, level_since = p_today, updated_at = now()
      where category_id = r.category_id;
    events := events || jsonb_build_object('kind', 'up', 'category_id', r.category_id,
      'name', r.name, 'color', r.color, 'level', r.level + 1);
  end loop;
  return events;
end $$;

revoke all on function public._area_key(uuid) from public, anon, authenticated;
revoke all on function public._area_week_count(uuid, uuid, date) from public, anon, authenticated;
revoke all on function public._area_full_weeks(uuid, uuid, integer, date) from public, anon, authenticated;
revoke execute on function public.set_area_level(uuid, integer) from public, anon;
revoke execute on function public.get_area_levels(date) from public, anon;
revoke execute on function public.claim_area_levels(date) from public, anon;
grant execute on function public.set_area_level(uuid, integer) to authenticated;
grant execute on function public.get_area_levels(date) to authenticated;
grant execute on function public.claim_area_levels(date) to authenticated;

-- ---------------------------------------------------------------------------
-- Inhalte (Stufen-Beschreibungen und Kriterien). Bei Finanzen: Faustregeln, keine Beratung.
-- ---------------------------------------------------------------------------
insert into public.area_level_content (area, level, description, criteria) values
  ('Gesundheit', 1, 'Ich fange an, bewusster auf mich zu achten.', '{}'::text[]),
  ('Gesundheit', 2, 'Die Basics sitzen.', array['An mindestens 4 Nächten pro Woche rund 7 Stunden Schlaf', 'Ich trinke über den Tag verteilt genug']::text[]),
  ('Gesundheit', 3, 'Die Basics sind Alltag, Vorsorge ist im Blick.', array['Meine Vorsorge-Termine für mein Alter sind aktuell, z. B. Zahnarzt und Check-up']::text[]),
  ('Gesundheit', 4, 'Gesundheit gehört fest zu meinem Alltag.', array['Ich esse an den meisten Tagen bewusst, z. B. täglich Obst oder Gemüse', 'Meine Energie ist meistens stabil']::text[]),
  ('Gesundheit', 5, 'Gesundheit läuft als System.', array['Schlaf, Ernährung und Vorsorge laufen ohne großen Aufwand', 'Ich merke früh, wenn etwas nicht stimmt, und kümmere mich']::text[]),
  ('Sport', 1, 'Ich bewege mich, wie es gerade passt.', '{}'::text[]),
  ('Sport', 2, 'Regelmäßig in Bewegung.', array['Ich komme auf rund 150 Minuten Bewegung pro Woche (WHO-Empfehlung für Erwachsene)']::text[]),
  ('Sport', 3, 'Solide trainiert.', array['3 oder mehr Einheiten pro Woche', 'Kraft und Ausdauer sind beide dabei']::text[]),
  ('Sport', 4, 'Stark und mit Plan.', array['4 bis 5 Einheiten pro Woche', 'Ich trainiere nach einem Plan', 'Ich habe eine Bestleistung verbessert']::text[]),
  ('Sport', 5, 'Ich trainiere auf ein Leistungsziel hin.', array['Ich verfolge ein Leistungsziel, z. B. einen Wettkampf oder Halbmarathon']::text[]),
  ('Finanzen', 1, 'Ich fange an, auf mein Geld zu schauen.', '{}'::text[]),
  ('Finanzen', 2, 'Überblick und ein erster Puffer.', array['Ich kenne meine monatlichen Einnahmen und Ausgaben', 'Ich habe eine Rücklage von etwa einer Monatsausgabe']::text[]),
  ('Finanzen', 3, 'Solide aufgestellt.', array['Ich habe eine Rücklage von etwa drei Monatsausgaben', 'Eine Sparrate läuft automatisch']::text[]),
  ('Finanzen', 4, 'Langfristig unterwegs.', array['Ich sorge vor oder investiere regelmäßig', 'Ich prüfe meine Verträge mindestens einmal im Jahr', 'Ich habe keine Konsumschulden']::text[]),
  ('Finanzen', 5, 'Mein Geld arbeitet mit Plan.', array['Ich habe eine Rücklage von etwa sechs Monatsausgaben', 'Ich habe ein Vermögensziel mit Plan']::text[]),
  ('Arbeit', 1, 'Mein Tag bestimmt oft mich.', '{}'::text[]),
  ('Arbeit', 2, 'Ich plane meine Woche.', array['Ich plane meine Woche im Voraus', 'Ich blocke mir Zeit für fokussiertes Arbeiten']::text[]),
  ('Arbeit', 3, 'Klare Prioritäten.', array['Ich setze Prioritäten und schaue am Ende der Woche zurück', 'Ich lerne aktiv etwas Neues für meine Arbeit']::text[]),
  ('Arbeit', 4, 'Ich entwickle mich gezielt.', array['Ich habe ein Entwicklungsziel mit Plan', 'Ich hole mir regelmäßig Feedback']::text[]),
  ('Arbeit', 5, 'Ich gebe weiter, was ich kann.', array['Ich gebe mein Wissen an andere weiter', 'Ich habe ein Karriereziel erreicht und ein neues gesetzt']::text[]),
  ('Partner', 1, 'Unser Alltag läuft, Zeit für uns ergibt sich.', '{}'::text[]),
  ('Partner', 2, 'Bewusst Zeit füreinander.', array['Wir nehmen uns jede Woche bewusst Zeit zu zweit']::text[]),
  ('Partner', 3, 'Wir reden auch über uns.', array['Wir sprechen regelmäßig darüber, wie es uns miteinander geht']::text[]),
  ('Partner', 4, 'Gemeinsam unterwegs.', array['Wir haben gemeinsame Ziele oder Pläne, an denen wir arbeiten']::text[]),
  ('Partner', 5, 'Fest verankert.', array['Wir haben Rituale, die fest zu uns gehören']::text[]),
  ('Freunde & Familie', 1, 'Kontakt entsteht, wie es sich ergibt.', '{}'::text[]),
  ('Freunde & Familie', 2, 'Ich pflege meine Kontakte.', array['Ich weiß, wen ich regelmäßiger sehen oder sprechen möchte']::text[]),
  ('Freunde & Familie', 3, 'Lieblingsmenschen im Rhythmus.', array['Ich bin mit meinen wichtigsten Menschen regelmäßig in Kontakt']::text[]),
  ('Freunde & Familie', 4, 'Ich gehe auf andere zu.', array['Ich ergreife oft selbst die Initiative für Treffen', 'Geburtstage und wichtige Tage habe ich im Blick']::text[]),
  ('Freunde & Familie', 5, 'Feste Rituale.', array['Es gibt feste Rituale, z. B. einen Stammtisch oder ein Familienessen']::text[]),
  ('Hobbys', 1, 'Ich habe Lust, finde aber selten Zeit.', '{}'::text[]),
  ('Hobbys', 2, 'Feste Hobbyzeit.', array['Ich habe feste Zeit für mein Hobby']::text[]),
  ('Hobbys', 3, 'Ich bleibe dran.', array['Ich habe ein Projekt abgeschlossen, z. B. ein Buch, einen Song oder ein Werkstück']::text[]),
  ('Hobbys', 4, 'Messbar besser.', array['Ich bin messbar besser geworden, z. B. durch einen Kurs oder ein größeres Repertoire']::text[]),
  ('Hobbys', 5, 'Ich zeige, was ich kann.', array['Ich zeige mein Können, z. B. bei einem Auftritt, einer Ausstellung oder einem Wettkampf']::text[]),
  ('Self-Care', 1, 'Pausen kommen, wenn sie kommen.', '{}'::text[]),
  ('Self-Care', 2, 'Bewusste Auszeiten.', array['Ich nehme mir jede Woche bewusst eine Auszeit']::text[]),
  ('Self-Care', 3, 'Meine eigene Routine.', array['Ich habe eine Morgen- oder Abendroutine, die mir guttut']::text[]),
  ('Self-Care', 4, 'Ich kenne mich.', array['Ich kenne meine Warnzeichen und steuere früh gegen']::text[]),
  ('Self-Care', 5, 'Meine Balance hält.', array['Meine Balance hält auch in stressigen Phasen']::text[]),
  ('Zuhause', 1, 'Ordnung kommt und geht.', '{}'::text[]),
  ('Zuhause', 2, 'Ein fester Takt.', array['Ich habe einen festen Takt für die wichtigsten Aufgaben zu Hause']::text[]),
  ('Zuhause', 3, 'Alles im grünen Bereich.', array['Mein Zuhause ist meistens in Ordnung', 'Mein Papierkram ist geordnet']::text[]),
  ('Zuhause', 4, 'Läuft als System.', array['Der Haushalt läuft als System', 'Wenn ich mit anderen wohne, ist die Arbeit fair verteilt']::text[]),
  ('Zuhause', 5, 'Mehr als Alltag.', array['Ich gehe auch größere Projekte an, z. B. Ausmisten oder Renovieren']::text[]),
  ('*', 1, 'Ich fange gerade an.', '{}'::text[]),
  ('*', 2, 'Regelmäßig dran.', '{}'::text[]),
  ('*', 3, 'Fest im Alltag.', '{}'::text[]),
  ('*', 4, 'Stark und beständig.', '{}'::text[]),
  ('*', 5, 'Meisterhaft.', '{}'::text[])
on conflict (area, level) do update set description = excluded.description, criteria = excluded.criteria;
