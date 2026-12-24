-- Smoke-Test v1.3: Uhrzeiten (lokal, nach den Migrationen, läuft in einer Transaktion ohne Spuren)
begin;
insert into auth.users (id, email) values ('11111111-0000-4000-8000-000000000013', 'a13@x.de'), ('11111111-0000-4000-8000-000000000014', 'b13@x.de');
create or replace function pg_temp.act(u uuid) returns void language sql as $$
  select set_config('request.jwt.claims', json_build_object('sub', u, 'role', 'authenticated')::text, true), set_config('request.jwt.claim.sub', u::text, true) $$;
create or replace function pg_temp.ok(b boolean, m text) returns void language plpgsql as $$ begin if b is not true then raise exception 'FEHLER: %', m; end if; end $$;
create temp table ids (k text primary key, id uuid);
grant all on ids to authenticated;
grant execute on all functions in schema pg_temp to authenticated;
select pg_temp.act('11111111-0000-4000-8000-000000000013');
set local role authenticated;
do $$
declare me uuid := auth.uid(); cat uuid; one uuid; daily uuid; g groups; wg uuid; d date := current_date;
begin
  select id into cat from categories where user_id = me limit 1;
  insert into tasks (created_by, category_id, title) values (me, cat, 'Zahnarzt') returning id into one;
  insert into tasks (created_by, category_id, title, recurrence) values (me, cat, 'Lesen', 'daily') returning id into daily;

  perform plan_task(one, d, 600, 45);
  perform plan_task(one, d + 1, 660, 45);
  perform pg_temp.ok((select count(*) = 1 and min(start_min) = 660 from task_slots where task_id = one), 'Einmaliges hat nur eine Uhrzeit');
  update tasks set due_date = d + 3 where id = one;
  perform pg_temp.ok((select day = d + 3 and start_min = 660 from task_slots where task_id = one), 'Uhrzeit zieht mit dem Datum um');

  perform plan_task(daily, d, 420, 30, true);
  perform plan_task(daily, d, 480, 30);
  perform pg_temp.ok((select count(*) = 2 from task_slots where task_id = daily), 'Jedes Mal plus Ausnahme');
  perform plan_task(daily, d, null);
  perform pg_temp.ok((select start_min is null from task_slots where task_id = daily and day = d), 'Heute ohne Uhrzeit');
  perform plan_task(daily, d, 500, 30, true);
  perform pg_temp.ok((select count(*) = 1 and min(start_min) = 500 from task_slots where task_id = daily), 'Neu für jedes Mal ersetzt Ausnahmen');
  perform plan_task(daily, d, null, 30, true);
  perform pg_temp.ok(not exists (select 1 from task_slots where task_id = daily), 'Ganz ohne Uhrzeit');
  perform plan_task(daily, d, null);
  perform pg_temp.ok(not exists (select 1 from task_slots where task_id = daily), 'Nichts zu löschen, keine leere Zeile');

  update tasks set recurrence = 'daily', due_date = null where id = one;
  perform pg_temp.ok((select day is null and start_min = 660 from task_slots where task_id = one), 'Einmalig wird täglich: gilt jedes Mal');
  update tasks set recurrence = 'none' where id = one;
  perform pg_temp.ok(not exists (select 1 from task_slots where task_id = one), 'Wieder einmalig: ohne Uhrzeit');

  begin
    insert into task_slots (task_id, day, start_min) values (one, d, 60);
    perform pg_temp.ok(false, 'Direktes Schreiben erlaubt');
  exception when insufficient_privilege then null; end;
  begin
    perform plan_task(one, d, 1440);
    perform pg_temp.ok(false, 'Uhrzeit 24:00 erlaubt');
  exception when check_violation then null; end;

  g := create_group('WG', 'household');
  insert into tasks (created_by, group_id, title) values (me, g.id, 'Müll') returning id into wg;
  perform plan_task(wg, d, 1080);
  perform plan_task(one, d, 700);
  perform pg_temp.ok(jsonb_array_length(export_my_data()->'uhrzeiten') = 2, 'Export kennt Uhrzeiten');
  insert into ids values ('one', one), ('wg', wg);
  insert into ids select 'code:' || g.invite_code, g.id;
end $$;
-- Andere: fremde Uhrzeiten unsichtbar, Gruppenaufgaben haben ihre eigene Zeit
select pg_temp.act('11111111-0000-4000-8000-000000000014');
do $$
declare wg uuid := (select id from ids where k = 'wg');
begin
  begin
    perform plan_task((select id from ids where k = 'one'), current_date, 600);
    perform pg_temp.ok(false, 'Fremde Aufgabe planbar');
  exception when raise_exception then if sqlerrm like 'FEHLER%' then raise; end if; end;
  begin
    perform plan_task(wg, current_date, 600);
    perform pg_temp.ok(false, 'Gruppenaufgabe ohne Mitgliedschaft planbar');
  exception when raise_exception then if sqlerrm like 'FEHLER%' then raise; end if; end;
  perform join_group((select substr(k, 6) from ids where k like 'code:%'));
  perform pg_temp.ok(not exists (select 1 from task_slots), 'Uhrzeiten anderer sind privat');
  perform plan_task(wg, current_date, 600);
  update tasks set due_date = current_date + 2 where id = wg;
end $$;
reset role;
select pg_temp.ok((select count(*) = 2 and bool_and(day = current_date + 2) and min(start_min) = 600 and max(start_min) = 1080
  from task_slots where task_id = (select id from ids where k = 'wg')), 'Neues Datum: beide behalten ihre Uhrzeit');

-- Erinnerung zur Uhrzeit.
create or replace function pg_temp.ran() returns setof text language sql as $$ select title || '|' || body || '|' || url from claim_due_slots() $$;
do $$
declare me uuid := '11111111-0000-4000-8000-000000000013'; cat uuid; a uuid; b uuid; c uuid; tz text; d date; m int; r uuid;
begin
  -- Zeitzone wählen, in der es weder kurz vor noch kurz nach Mitternacht ist
  tz := case when extract(hour from now() at time zone 'UTC') between 2 and 21 then 'UTC' else 'Asia/Tokyo' end;
  d := (now() at time zone tz)::date;
  m := extract(hour from now() at time zone tz) * 60 + extract(minute from now() at time zone tz);
  update profiles set timezone = tz, reminder_enabled = true where id = me;
  delete from task_slots where user_id = me;
  select id into cat from categories where user_id = me limit 1;
  insert into tasks (created_by, category_id, title, created_at) values (me, cat, 'Anruf', now() - interval '3 days') returning id into a;
  insert into tasks (created_by, category_id, title, recurrence, created_at) values (me, cat, 'Tee', 'daily', now() - interval '2 days') returning id into b;
  insert into task_slots (user_id, task_id, day, start_min, updated_at) values (me, a, d, m - 1, now() - interval '1 hour');
  perform pg_temp.ok(not exists (select 1 from claim_due_slots()), 'Ohne Gerät keine Erinnerung');
  insert into push_subscriptions (user_id, endpoint, p256dh, auth) values (me, 'https://fcm.googleapis.com/fcm/send/v13', 'k', 'a');
  update profiles set slot_push = false where id = me;
  perform pg_temp.ok(not exists (select 1 from claim_due_slots()), 'Abgeschaltet');
  update profiles set slot_push = true where id = me;
  perform pg_temp.ok((select array_agg(x) from pg_temp.ran() x) = array['Anruf|Geplant für ' || to_char(make_interval(mins => m - 1), 'HH24:MI') || ' Uhr|/planen'], 'Einzelne Aufgabe');
  perform pg_temp.ok(not exists (select 1 from claim_due_slots()), 'Nicht doppelt');
  perform release_due_slot(me, array[a], d, m - 1);
  perform pg_temp.ok((select count(*) = 1 from claim_due_slots()), 'Nicht Zugestelltes erneut');

  -- Auf später gezogen: neue Erinnerung, zusammen mit Gleichzeitigem. Zwei Minuten voraus zählt schon.
  delete from task_slots where user_id = me;
  insert into task_slots (user_id, task_id, day, start_min, updated_at) values (me, a, d, m + 2, now() - interval '1 hour'), (me, b, null, m + 2, now() - interval '1 day');
  perform pg_temp.ok((select array_agg(x) from pg_temp.ran() x) = array['2 Sachen um ' || to_char(make_interval(mins => m + 2), 'HH24:MI') || '|Anruf, Tee|/planen'], 'Gleichzeitiges gebündelt');

  delete from slot_reminders; delete from task_slots where user_id = me;
  insert into task_slots (user_id, task_id, day, start_min, updated_at) values (me, a, d, m + 5, now() - interval '1 hour');
  perform pg_temp.ok(not exists (select 1 from claim_due_slots()), 'Noch nicht dran');
  update task_slots set start_min = m - 40 where task_id = a;
  perform pg_temp.ok(not exists (select 1 from claim_due_slots()), 'Zu lange her');
  update task_slots set start_min = m - 5 where task_id = a;
  perform pg_temp.ok(not exists (select 1 from claim_due_slots()), 'Rückwirkend eingetragen');

  -- „Heute ohne Uhrzeit“ und einzelne Verschiebungen gehen vor „jedes Mal“
  delete from task_slots where user_id = me;
  insert into task_slots (user_id, task_id, day, start_min, updated_at) values (me, b, null, m - 1, now() - interval '1 day'), (me, b, d, null, now() - interval '1 hour');
  perform pg_temp.ok(not exists (select 1 from claim_due_slots()), 'Heute ohne Uhrzeit');
  delete from task_slots where task_id = b and day = d;
  insert into task_completions (task_id, user_id, category_id, completed_on, xp) values (b, me, cat, d, 10);
  perform pg_temp.ok(not exists (select 1 from claim_due_slots()), 'Schon erledigt');
  delete from task_completions where task_id = b;
  update tasks set snoozed_until = d + 1 where id = b;
  perform pg_temp.ok(not exists (select 1 from claim_due_slots()), 'Verschoben');
  update tasks set snoozed_until = null where id = b;
  perform pg_temp.ok((select count(*) = 1 from claim_due_slots()), 'Jedes Mal');

  -- Routine öffnet den Player
  delete from task_slots where user_id = me;
  r := (select (adopt_template((select id from routine_templates where kind = 'routine' limit 1), cat)->>'routine_id')::uuid from (select pg_temp.act(me)) x);
  select id into c from tasks where routine_id = r;
  update tasks set recurrence = 'daily', weekdays = '{}' where id = c;
  insert into task_slots (user_id, task_id, day, start_min, updated_at) values (me, c, null, m, now() - interval '1 day');
  perform pg_temp.ok((select url = '/spielen/' || r from claim_due_slots()), 'Routine öffnet den Player');
end $$;
-- Zugewiesen an andere oder ausgetreten: keine Erinnerung
do $$
declare me uuid := '11111111-0000-4000-8000-000000000013'; wg uuid := (select id from ids where k = 'wg'); tz text; m int; d date;
begin
  select timezone into tz from profiles where id = me;
  d := (now() at time zone tz)::date;
  m := extract(hour from now() at time zone tz) * 60 + extract(minute from now() at time zone tz);
  update tasks set due_date = null, assignee_id = '11111111-0000-4000-8000-000000000014' where id = wg;
  delete from task_slots where user_id = me;
  insert into task_slots (user_id, task_id, day, start_min, updated_at) values (me, wg, d, m, now() - interval '1 hour');
  perform pg_temp.ok(not exists (select 1 from claim_due_slots()), 'Aufgabe gehört jetzt jemand anderem');
  update tasks set assignee_id = null where id = wg;
  perform pg_temp.ok((select title = 'Müll' from claim_due_slots()), 'Gruppenaufgabe');
end $$;
select pg_temp.act('11111111-0000-4000-8000-000000000013');
set local role authenticated;
do $$ begin
  perform claim_due_slots();
  raise exception 'FEHLER: Versand für alle offen';
exception when insufficient_privilege then null; end $$;
reset role;
select 'V1.3 OK' as ergebnis;
rollback;
