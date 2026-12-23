-- v1.0: Rhythmus, Verpasstes, Verschieben, Einspringen, Ziele, Danke, Nachrichten, Rückblick, Einladen
\set ON_ERROR_STOP 1
create or replace function pg_temp.ok(b boolean, what text) returns void language plpgsql as $$ begin if b is not true then raise exception 'FAIL: %', what; end if; end $$;
create or replace function pg_temp.fails(q text, what text) returns void language plpgsql as $$
begin
  begin execute q; exception when others then return; end;
  raise exception 'FAIL (haette scheitern muessen): %', what;
end $$;
create or replace function pg_temp.me(n text) returns void language sql as $$ select set_config('request.jwt.claim.sub', '00000000-0000-0000-0000-0000000001' || n, false) $$;
insert into auth.users (id, email, raw_user_meta_data) values
  ('00000000-0000-0000-0000-0000000001a1', 'lea@v1.local', '{"display_name":"Lea"}'),
  ('00000000-0000-0000-0000-0000000001b1', 'tom@v1.local', '{"display_name":"Tom"}'),
  ('00000000-0000-0000-0000-0000000001c1', 'fremd@v1.local', '{"display_name":"Fremd"}');
insert into push_subscriptions (user_id, endpoint, p256dh, auth) select id, 'https://fcm.googleapis.com/' || id, 'k', 'a' from auth.users where email like '%@v1.local';
update profiles set reminder_enabled = true, timezone = (select name from pg_timezone_names where (now() at time zone name)::time between '10:00' and '18:00' and name like 'Etc/%' limit 1)
  where id in (select id from auth.users where email like '%@v1.local');
grant select, insert, update, delete on all tables in schema public to authenticated;
revoke all on push_outbox from authenticated; revoke insert, update, delete on thanks, week_reviews from authenticated;

-- Rechnen
select pg_temp.ok(_add_interval('2027-01-31', 1, 'month', 31) = '2027-02-28', 'Monatsende');
select pg_temp.ok(_add_interval('2027-02-28', 1, 'month', 31) = '2027-03-31', 'Monatsende driftet nicht');
select pg_temp.ok(_add_interval('2027-01-10', 2, 'week') = '2027-01-24', '2 Wochen');
select pg_temp.ok(_last_slot('{6}', '2026-12-20') = '2026-12-19', 'letzter Samstag');

set role authenticated;
select pg_temp.me('a1');
create temp table ids (k text primary key, v uuid); grant all on ids to public;

-- Intervall ab dem letzten Mal
with t as (insert into tasks (created_by, title, recurrence, interval_count, interval_unit, due_date)
  values (auth.uid(), 'Bettwäsche', 'interval', 2, 'week', current_date - 3) returning id) insert into ids select 'bett', id from t;
select complete_task((select v from ids where k = 'bett'));
select pg_temp.ok((select due_date = current_date + 14 from tasks where title = 'Bettwäsche'), 'ab heute 2 Wochen');
select uncomplete_task((select v from ids where k = 'bett'));
select pg_temp.ok((select due_date = current_date - 3 from tasks where title = 'Bettwäsche'), 'Undo holt Termin zurück');
-- Nachgetragen für gestern
select complete_task((select v from ids where k = 'bett'), current_date - 1);
select pg_temp.ok((select due_date = current_date + 13 from tasks where title = 'Bettwäsche'), 'ab gestern 2 Wochen');
-- Fester Takt, überfällig um mehrere Takte
with t as (insert into tasks (created_by, title, recurrence, interval_count, interval_unit, interval_from_done, due_date)
  values (auth.uid(), 'Miete', 'interval', 1, 'week', false, current_date - 10) returning id) insert into ids select 'miete', id from t;
select complete_task((select v from ids where k = 'miete'));
select pg_temp.ok((select due_date = current_date + 4 from tasks where title = 'Miete'), 'fester Takt bleibt im Takt');
select pg_temp.fails($$insert into tasks (created_by, title, recurrence) values (auth.uid(), 'kaputt', 'interval')$$, 'Intervall ohne Angaben');

-- Verpasst: gestern dran, nicht erledigt
insert into tasks (created_by, title, recurrence, weekdays, created_at)
  values (auth.uid(), 'Bad', 'weekly', array[extract(isodow from current_date - 1)::smallint], now() - interval '30 days');
reset role;
select pg_temp.ok(_open_tasks_on('00000000-0000-0000-0000-0000000001a1', current_date) = 1, 'Verpasstes bleibt offen');
update tasks set snoozed_until = current_date + 1 where title = 'Bad';
select pg_temp.ok(_open_tasks_on('00000000-0000-0000-0000-0000000001a1', current_date) = 0, 'Verschobenes ist weg');
select pg_temp.ok(_open_tasks_on('00000000-0000-0000-0000-0000000001a1', current_date + 1) = 1, 'und kommt morgen wieder');
update tasks set snoozed_until = null, created_at = now() where title = 'Bad';
select pg_temp.ok(_open_tasks_on('00000000-0000-0000-0000-0000000001a1', current_date) = 0, 'Neues gilt nicht als verpasst');
set role authenticated;

-- Einladen: Vorschau, Beitritt, Nachricht
insert into ids select 'g', (create_group('Wohnung', 'household')).id;
create temp table code as select invite_code c from groups; grant all on code to public;
select pg_temp.me('b1');
select pg_temp.ok((select peek_invite(c)->'names' = '["Lea"]' and not (peek_invite(c)->>'member')::boolean from code), 'Vorschau');
select pg_temp.ok(peek_invite('XXXXXXXX') is null, 'falscher Code');
select join_group(c) from code;

-- Zuweisen, Einspringen, Danke
select pg_temp.me('a1');
with t as (insert into tasks (created_by, group_id, assignee_id, title) values (auth.uid(), (select v from ids where k = 'g'), '00000000-0000-0000-0000-0000000001b1', 'Müll') returning id) insert into ids select 'muell', id from t;
insert into ids select 'c', (complete_task((select v from ids where k = 'muell'))).id;
select pg_temp.fails($$select toggle_thanks((select v from ids where k = 'c'))$$, 'Danke an mich selbst');
select pg_temp.me('c1');
select pg_temp.fails($$select complete_task((select v from ids where k = 'muell'))$$, 'Fremde erledigen nichts');
select pg_temp.fails($$select toggle_thanks((select v from ids where k = 'c'))$$, 'Fremde danken nicht');
select pg_temp.ok((select count(*) = 0 from thanks), 'Fremde sehen kein Danke');
select pg_temp.me('b1');
select pg_temp.ok(toggle_thanks((select v from ids where k = 'c')), 'Danke an');
select pg_temp.ok(not toggle_thanks((select v from ids where k = 'c')), 'Danke aus');
select pg_temp.ok(toggle_thanks((select v from ids where k = 'c')), 'Danke wieder an');
select pg_temp.fails($$select * from push_outbox$$, 'Outbox ist zu');
select pg_temp.fails($$select claim_push_outbox()$$, 'Versand nur für den Server');
select pg_temp.me('a1');
select pg_temp.ok(get_new_thanks()->0->>'from_name' = 'Tom', 'Danke kommt an');
select mark_thanks_seen();
select pg_temp.ok(get_new_thanks() = '[]', 'Danke gesehen');

-- Zuweisung melden
insert into tasks (created_by, group_id, assignee_id, title) select auth.uid(), v, '00000000-0000-0000-0000-0000000001b1', t from ids, unnest(array['Fenster', 'Flur']) t where k = 'g';
reset role;
create temp table sent as select * from claim_push_outbox();
select pg_temp.ok((select title = '2 neue Aufgaben für dich' and body = 'Lea · Wohnung' from sent where user_id::text like '%b1' and url like '/gruppen/%' and tag like 'done-assigned%'), 'gebündelt, erledigter Müll zählt nicht');
select pg_temp.ok((select title = 'Tom sagt Danke' and body = 'Müll' from sent where tag like 'done-thanks%'), 'Danke-Text');
select pg_temp.ok((select title = 'Tom ist jetzt dabei' and body = 'Wohnung' from sent where tag like 'done-joined%'), 'Beitritt-Text');
select pg_temp.ok((select title = 'Lea hat dir etwas abgenommen' from sent where tag like 'done-helped%'), 'Einspringen-Text');
select pg_temp.ok((select count(*) = 0 from claim_push_outbox()), 'nichts doppelt');
select release_push_outbox(ids) from sent where tag like 'done-thanks%';
select pg_temp.ok((select count(*) = 1 from claim_push_outbox()), 'nicht Zugestelltes erneut');
set role authenticated;

-- Ziele: Aufgabe zahlt ein, Undo nimmt zurück, erreicht und wieder nicht
select pg_temp.me('a1');
with g as (insert into goals (created_by, title, unit, target_value) values (auth.uid(), 'Laufen', 'km', 10) returning id) insert into ids select 'ziel', id from g;
with t as (insert into tasks (created_by, title, recurrence, goal_id, goal_amount) select auth.uid(), 'Runde', 'daily', v, 6 from ids where k = 'ziel' returning id) insert into ids select 'runde', id from t;
select complete_task((select v from ids where k = 'runde'));
select complete_task((select v from ids where k = 'runde'), current_date - 1);
select pg_temp.ok((select (g->>'current')::numeric = 12 and g->>'achieved_at' is not null from jsonb_array_elements(get_goals()) g), 'Ziel erreicht');
select uncomplete_task((select v from ids where k = 'runde'), current_date - 1);
select pg_temp.ok((select (g->>'current')::numeric = 6 and g->>'achieved_at' is null from jsonb_array_elements(get_goals()) g), 'Undo nimmt zurück');
insert into goal_entries (goal_id, user_id, value) select v, auth.uid(), 4 from ids where k = 'ziel';
select pg_temp.ok((select achieved_at is not null from goals), 'von Hand erreicht');
select pg_temp.fails($$update goals set achieved_at = null$$, 'Erreicht ist nicht schreibbar');
insert into goals (created_by, title, unit, kind, start_value, target_value) values (auth.uid(), '5 km', 'Min', 'level', 30, 25);
insert into goal_entries (goal_id, user_id, value, entry_date) select id, auth.uid(), x, current_date - 5 + x::int - 26 from goals, unnest(array[27, 26]) x where title = '5 km';
select pg_temp.ok((select (g->>'best')::numeric = 26 and (g->>'current')::numeric = 27 from jsonb_array_elements(get_goals()) g where g->>'title' = '5 km'), 'Bestwert und Stand');
-- Fremdes Ziel und gemeinsames Ziel
select pg_temp.me('b1');
select pg_temp.ok((select count(*) = 0 from goals), 'Persönliche Ziele sind privat');
select pg_temp.fails($$insert into goal_entries (goal_id, user_id, value) select v, auth.uid(), 1 from ids where k = 'ziel'$$, 'kein Eintrag auf fremdes Ziel');
select pg_temp.fails($$insert into tasks (created_by, title, goal_id) select auth.uid(), 'x', v from ids where k = 'ziel'$$, 'keine Aufgabe auf fremdes Ziel');
insert into goals (created_by, group_id, title, target_value) select auth.uid(), v, 'Urlaub', 2 from ids where k = 'g';
insert into goal_entries (goal_id, user_id, value) select id, auth.uid(), 1 from goals;
select pg_temp.me('a1');
insert into goal_entries (goal_id, user_id, value) select id, auth.uid(), 1 from goals where title = 'Urlaub';
select pg_temp.ok((select jsonb_array_length(g->'by_user') = 2 and g->>'achieved_at' is not null from jsonb_array_elements(get_goals()) g where g->>'title' = 'Urlaub'), 'gemeinsam erreicht');

-- Rückblick: Antworten der anderen erst nach der eigenen, eigene bleibt stehen
select save_week_review(date_trunc('week', current_date)::date, 2, (select v from ids where k = 'g'));
select save_week_review(date_trunc('week', current_date)::date, 5, (select v from ids where k = 'g'));
select pg_temp.ok(get_group_review((select v from ids where k = 'g'), date_trunc('week', current_date)::date)->>'mine' = '2', 'Antwort bleibt');
select pg_temp.me('b1');
select pg_temp.ok(get_group_review((select v from ids where k = 'g'), date_trunc('week', current_date)::date) = '{"mine": null, "others": []}', 'erst antworten');
select pg_temp.ok((select count(*) = 0 from week_reviews), 'auch nicht direkt lesbar');
select save_week_review(date_trunc('week', current_date)::date, 4, (select v from ids where k = 'g'));
select pg_temp.ok(jsonb_array_length(get_group_review((select v from ids where k = 'g'), date_trunc('week', current_date)::date)->'others') = 1, 'dann sichtbar');
select save_week_review(date_trunc('week', current_date)::date, 4, null, 'Gute Woche');
select save_week_review(date_trunc('week', current_date)::date, 5, null, 'Doch super');
select pg_temp.ok((select note = 'Doch super' from week_reviews where group_id is null), 'eigener Rückblick änderbar');

-- Vergleich nur unter denen, die mitmachen
select pg_temp.ok(get_league((select v from ids where k = 'g')) = '[]', 'ohne Mitmachen nichts');
select set_league((select v from ids where k = 'g'), true);
select pg_temp.ok(jsonb_array_length(get_league((select v from ids where k = 'g'))) = 1, 'nur Teilnehmende');

-- Eigene Routine
insert into ids select 'r', save_routine(null, 'Meine Runde', '[{"title":"A","duration_sec":60},{"title":"B"}]', (select id from categories limit 1));
select complete_routine((select v from ids where k = 'r'), 2, 60);
select save_routine((select v from ids where k = 'r'), 'Neue Runde', '[{"title":"B"}]');
select pg_temp.ok((select title = 'Neue Runde' from tasks where routine_id = (select v from ids where k = 'r')), 'Aufgabe heißt mit');
select pg_temp.fails($$select save_routine((select v from ids where k = 'r'), 'x', '[]')$$, 'leere Routine');
select pg_temp.me('a1');
select pg_temp.fails($$select save_routine((select v from ids where k = 'r'), 'x', '[{"title":"B"}]')$$, 'fremde Routine');

-- Entfernen, Code
select pg_temp.me('b1');
select pg_temp.fails($$select remove_member((select v from ids where k = 'g'), '00000000-0000-0000-0000-0000000001a1')$$, 'nur wer die Gruppe führt');
select pg_temp.me('a1');
select remove_member((select v from ids where k = 'g'), '00000000-0000-0000-0000-0000000001b1');
select pg_temp.ok((select count(*) = 1 from group_members) and (select invite_code <> c from groups, code), 'entfernt, Code neu');
select pg_temp.ok((select created_by = auth.uid() from goals where title = 'Urlaub'), 'gemeinsames Ziel bleibt');
select pg_temp.ok(jsonb_array_length(export_my_data()->'ziele') = 3, 'Export kennt Ziele');
select pg_temp.fails($$select usage_report()$$, 'Auswertung nicht für alle');
select delete_my_account();
select pg_temp.me('b1');
select delete_my_account();
reset role;
select pg_temp.ok((select count(*) = 12 from usage_report()), 'Auswertung');
\echo V1 OK
