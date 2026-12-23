-- Smoke-Test v1.1: Ziele in Schritten (lokal, nach den Migrationen, läuft in einer Transaktion ohne Spuren)
begin;
insert into auth.users (id, email) values ('11111111-0000-4000-8000-000000000011', 'a11@x.de'), ('11111111-0000-4000-8000-000000000012', 'b11@x.de');
create or replace function pg_temp.act(u uuid) returns void language sql as $$
  select set_config('request.jwt.claims', json_build_object('sub', u, 'role', 'authenticated')::text, true), set_config('request.jwt.claim.sub', u::text, true) $$;
create or replace function pg_temp.ok(b boolean, m text) returns void language plpgsql as $$ begin if b is not true then raise exception 'FEHLER: %', m; end if; end $$;
grant execute on all functions in schema pg_temp to authenticated;
select pg_temp.act('11111111-0000-4000-8000-000000000011');
set local role authenticated;
do $$
declare g uuid; s1 uuid; s2 uuid; s3 uuid; cat uuid; me uuid := auth.uid(); other_cat uuid; tid uuid;
begin
  select id into cat from categories where user_id = me limit 1;
  g := create_step_goal('Umzug', array['Kartons', ' Helfer fragen ', 'Schlüssel'], null, cat);
  perform pg_temp.ok((select target_value = 3 and by_steps and category_id = cat from goals where id = g), 'Ziel hat drei Schritte');
  select id into s1 from tasks where goal_id = g and step_order = 1;
  select id into s2 from tasks where goal_id = g and step_order = 2;
  select id into s3 from tasks where goal_id = g and step_order = 3;
  perform pg_temp.ok((select title = 'Helfer fragen' from tasks where id = s2), 'Titel getrimmt');

  insert into tasks (created_by, category_id, title, goal_id, goal_amount) values (me, cat, 'Einweihung', g, 5) returning id into tid;
  perform pg_temp.ok((select step_order = 4 and goal_amount = 1 from tasks where id = tid), 'Neue Aufgabe wird letzter Schritt');
  perform pg_temp.ok((select target_value = 4 from goals where id = g), 'Zielwert wächst mit');
  update tasks set archived_at = now() where id = tid;
  perform pg_temp.ok((select target_value = 3 from goals where id = g), 'Zielwert schrumpft mit');

  begin
    insert into tasks (created_by, category_id, title, goal_id, recurrence) values (me, cat, 'Täglich', g, 'daily');
    perform pg_temp.ok(false, 'Wiederkehrender Schritt erlaubt');
  exception when raise_exception then if sqlerrm like 'FEHLER%' then raise; end if; end;
  begin
    update goals set by_steps = false where id = g;
    perform pg_temp.ok(false, 'by_steps änderbar');
  exception when raise_exception then if sqlerrm like 'FEHLER%' then raise; end if; end;
  begin
    perform create_step_goal('Leer', '{}');
    perform pg_temp.ok(false, 'Ziel ohne Schritte erlaubt');
  exception when raise_exception then if sqlerrm like 'FEHLER%' then raise; end if; end;

  perform complete_task(s1, current_date - 1);
  perform complete_task(s2, current_date);
  perform complete_task(s3, current_date);
  perform pg_temp.ok((select achieved_at is not null from goals where id = g), 'Alle Schritte erledigt: Ziel erreicht');
  insert into tasks (created_by, category_id, title, goal_id) values (me, cat, 'Doch noch etwas', g);
  perform pg_temp.ok((select achieved_at is null and target_value = 4 from goals where id = g), 'Neuer Schritt öffnet das Ziel wieder');
  update tasks set archived_at = now() where id = s1;
  perform pg_temp.ok((select target_value = 4 from goals where id = g), 'Erledigter, gelöschter Schritt zählt weiter');
  perform pg_temp.ok((select (x->>'by_steps')::boolean and (x->>'current')::numeric = 3 from jsonb_array_elements(get_goals()) x where x->>'id' = g::text), 'get_goals liefert Stand');
end $$;
reset role;
-- Nur der nächste Schritt zählt als offen
do $$
declare me uuid := '11111111-0000-4000-8000-000000000011'; g uuid;
begin
  update tasks set archived_at = now() where created_by = me;
  g := create_step_goal('Reise', array['Ziel wählen', 'Buchen', 'Packen']);
  perform pg_temp.ok(_open_tasks_on(me, current_date) = 1, 'nur ein Schritt offen');
  perform complete_task((select id from tasks where goal_id = g and step_order = 1), current_date);
  perform pg_temp.ok(_open_tasks_on(me, current_date) = 0, 'heute kommt keiner nach');
  perform pg_temp.ok(_open_tasks_on(me, current_date + 1) = 1, 'morgen der nächste');
end $$;
-- Fremde kommen nicht heran
select pg_temp.act('11111111-0000-4000-8000-000000000012');
set local role authenticated;
do $$ begin
  perform pg_temp.ok(not exists (select 1 from goals where title in ('Umzug', 'Reise')), 'fremde Ziele unsichtbar');
  begin
    perform create_step_goal('Fremd', array['x'], null, (select id from categories where user_id <> auth.uid() limit 1), gen_random_uuid());
    perform pg_temp.ok(false, 'Ziel in fremder Gruppe erlaubt');
  exception when insufficient_privilege or foreign_key_violation then null; end;
end $$;
reset role;
-- Übernommene Routine bringt ihre geschätzte Dauer mit, auch nach dem Bearbeiten
do $$
declare uid uuid := '11111111-0000-4000-8000-000000000012'; r uuid;
begin
  r := (adopt_template((select id from routine_templates where slug = 'wochenplanung'), (select id from categories where user_id = uid limit 1))->>'routine_id')::uuid;
  perform pg_temp.ok((select sum(coalesce(duration_sec, estimate_sec)) = 1500 from routine_steps where routine_id = r), 'Schätzung übernommen');
  perform save_routine(r, 'Meine Woche', (select jsonb_agg(jsonb_build_object('title', title, 'instruction', instruction)) from routine_steps where routine_id = r));
  perform pg_temp.ok((select sum(estimate_sec) = 1500 from routine_steps where routine_id = r), 'Schätzung überlebt Bearbeiten');
end $$;
select 'V1.1 OK' as ergebnis;
rollback;
