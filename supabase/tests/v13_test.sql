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
select 'V1.3 OK' as ergebnis;
rollback;
