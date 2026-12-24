-- Smoke-Test v1.4: eigener Kalender (lokal, nach den Migrationen, läuft in einer Transaktion ohne Spuren)
begin;
insert into auth.users (id, email) values ('11111111-0000-4000-8000-000000000015', 'a14@x.de'), ('11111111-0000-4000-8000-000000000016', 'b14@x.de');
create or replace function pg_temp.act(u uuid) returns void language sql as $$
  select set_config('request.jwt.claims', json_build_object('sub', u, 'role', 'authenticated')::text, true), set_config('request.jwt.claim.sub', u::text, true) $$;
create or replace function pg_temp.ok(b boolean, m text) returns void language plpgsql as $$ begin if b is not true then raise exception 'FEHLER: %', m; end if; end $$;
grant execute on all functions in schema pg_temp to authenticated;
create temp table ids (k text primary key, id uuid, t text);
grant all on ids to authenticated;
-- Termine einer Aufgabe als Text: Abstand zu heute und Ortszeit
create or replace function pg_temp.ev(u uuid, t uuid, past int default 0) returns text[] language sql as $$
  select coalesce(array_agg((e.day - (now() at time zone p.timezone)::date) || '@' || to_char(e.starts_at at time zone p.timezone, 'HH24:MI') || case when e.done then '✓' else '' end order by e.day), '{}')
  from _calendar_events(u, past) e join profiles p on p.id = u where e.task_id = t $$;

do $$
declare me uuid := '11111111-0000-4000-8000-000000000015'; you uuid := '11111111-0000-4000-8000-000000000016';
  cat uuid; d date := (now() at time zone 'Europe/Berlin')::date; a uuid; b uuid; c uuid; e uuid; w uuid; g groups; wg uuid; h text; wd smallint;
begin
  perform pg_temp.act(me);
  select id into cat from categories where user_id = me limit 1;

  -- Einmaliges: mit Datum, weit in der Zukunft, ohne Datum für einen Tag eingeplant
  insert into tasks (created_by, category_id, title, due_date) values (me, cat, 'Zahnarzt', d + 90) returning id into a;
  perform pg_temp.ok(pg_temp.ev(me, a) = '{}', 'Ohne Uhrzeit nicht im Kalender');
  perform plan_task(a, d + 90, 840, 45);
  perform pg_temp.ok(pg_temp.ev(me, a) = '{90@14:00}', 'Einmaliges auch in drei Monaten');
  perform pg_temp.ok((select ends_at - starts_at = interval '45 minutes' from _calendar_events(me) where task_id = a), 'Dauer');
  insert into tasks (created_by, category_id, title) values (me, cat, 'Anruf') returning id into b;
  perform plan_task(b, d + 2, 600);
  perform pg_temp.ok(pg_temp.ev(me, b) = '{2@10:00}', 'Ohne Datum, aber eingeplant');
  perform plan_task(b, d, 1080);
  perform pg_temp.ok(pg_temp.ev(me, b) = '{0@18:00}', 'Heute eingeplant');

  -- Tägliches: jedes Mal, ein Tag verschoben, ein Tag ohne Uhrzeit
  insert into tasks (created_by, category_id, title, recurrence) values (me, cat, 'Lesen', 'daily') returning id into c;
  perform plan_task(c, d, 420, 30, true);
  perform pg_temp.ok(cardinality(pg_temp.ev(me, c)) = 29, 'Tägliches: heute und 28 Tage');
  perform plan_task(c, d + 1, 480);
  perform plan_task(c, d + 2, null);
  perform pg_temp.ok((pg_temp.ev(me, c))[1:3] = '{0@07:00,1@08:00,3@07:00}', 'Ausnahmen gehen vor');
  update tasks set snoozed_until = d + 1 where id = c;
  perform pg_temp.ok((pg_temp.ev(me, c))[1] = '1@08:00', 'Heute ausgelassen');
  update tasks set snoozed_until = null where id = c;

  -- Wöchentliches und Intervall
  wd := extract(isodow from d + 3)::smallint;
  insert into tasks (created_by, category_id, title, recurrence, weekdays) values (me, cat, 'Bad', 'weekly', array[wd]) returning id into w;
  perform plan_task(w, d + 3, 600, 30, true);
  perform pg_temp.ok(pg_temp.ev(me, w) = '{3@10:00,10@10:00,17@10:00,24@10:00}', 'Wöchentlich');
  update tasks set snoozed_until = d + 5 where id = w;
  perform pg_temp.ok(pg_temp.ev(me, w) = '{5@10:00,10@10:00,17@10:00,24@10:00}', 'Einmal verschoben, danach wie immer');
  insert into tasks (created_by, category_id, title, recurrence, interval_count, interval_unit, due_date) values (me, cat, 'Filter', 'interval', 2, 'month', d + 40) returning id into e;
  perform plan_task(e, d + 40, 600, 30, true);
  perform pg_temp.ok(pg_temp.ev(me, e) = '{40@10:00}', 'Intervall: der nächste Termin');

  -- Erledigt: heute mit Haken, der Rest bleibt. Vergangenes nur im Link.
  insert into task_completions (task_id, user_id, category_id, completed_on, xp) values (c, me, cat, d, 10), (c, me, cat, d - 3, 10), (c, me, cat, d - 20, 10), (b, me, cat, d, 10);
  perform pg_temp.ok((pg_temp.ev(me, c))[1:2] = '{0@07:00✓,1@08:00}', 'Heute erledigt bleibt stehen');
  perform pg_temp.ok((pg_temp.ev(me, c, 14))[1:2] = '{-3@07:00✓,0@07:00✓}', 'Erledigtes der letzten zwei Wochen');
  perform pg_temp.ok(pg_temp.ev(me, b) = '{0@18:00✓}', 'Einmaliges erledigt');
  update tasks set archived_at = now() where id = b;
  perform pg_temp.ok(pg_temp.ev(me, b) = '{}', 'Gelöschtes verschwindet');

  -- Gruppe: jede Person nur mit der eigenen Uhrzeit
  g := create_group('WG', 'household');
  insert into tasks (created_by, group_id, title, due_date) values (me, g.id, 'Müll', d + 1) returning id into wg;
  perform plan_task(wg, d + 1, 1200);
  perform pg_temp.act(you);
  perform join_group(g.invite_code);
  perform pg_temp.ok(pg_temp.ev(you, wg) = '{}', 'Fremde Uhrzeit taucht nicht auf');
  perform plan_task(wg, d + 1, 540);
  perform pg_temp.ok(pg_temp.ev(you, wg) = '{1@09:00}' and pg_temp.ev(me, wg) = '{1@20:00}', 'Jede Person ihre Uhrzeit');
  update tasks set assignee_id = you where id = wg;
  perform pg_temp.ok(pg_temp.ev(me, wg) = '{}', 'Jemand anderem zugewiesen');

  -- Sommerzeit: 7 Uhr bleibt 7 Uhr
  perform pg_temp.ok((select bool_and(to_char(starts_at at time zone 'Europe/Berlin', 'HH24:MI') = '07:00') from _calendar_events(me) where task_id = c and day > d + 2), 'Ortszeit');

  -- Google: nur bei Neuem und nie doppelt
  insert into google_calendars (user_id, refresh_token, calendar_id) values (me, 'r', 'c');
  perform pg_temp.ok((select count(*) = 1 from claim_google_sync()), 'Neu verbunden: übertragen');
  perform pg_temp.ok((select count(*) = 0 from claim_google_sync()), 'Gesperrt, solange ein Lauf arbeitet');
  h := google_sync_state(me)->>'hash';
  update google_calendars set synced_hash = h, locked_until = null where user_id = me;
  perform pg_temp.ok((select count(*) = 0 from claim_google_sync()), 'Nichts Neues');
  update tasks set title = 'Zahnärztin' where id = a;
  perform pg_temp.ok((select count(*) = 0 from claim_google_sync(you)), 'Nicht für andere');
  update google_calendars set problem = 'revoked' where user_id = me;
  perform pg_temp.ok((select count(*) = 0 from claim_google_sync(me)), 'Zugriff entzogen: Ruhe');
  update google_calendars set problem = null where user_id = me;
  perform pg_temp.ok((select count(*) = 1 from claim_google_sync(me)), 'Neuer Titel wird übertragen');
end $$;

-- Der Link: anlegen, lesen, erneuern, abschalten. Schlüssel bleiben auf dem Server.
select pg_temp.act('11111111-0000-4000-8000-000000000015');
set local role authenticated;
do $$ begin
  insert into ids values ('alt', null, calendar_feed_link('America/New_York'));
  perform pg_temp.ok((select t ~ '^[0-9a-f]{64}$' and t = calendar_feed_link('Gibt/Es/Nicht') from ids where k = 'alt'), 'Gleicher Link beim zweiten Mal');
  perform pg_temp.ok((select timezone = 'America/New_York' from profiles where id = auth.uid()), 'Zeitzone übernommen, Unsinn ignoriert');
  perform pg_temp.ok(calendar_status()->'feed'->>'token' = (select t from ids where k = 'alt'), 'Stand kennt den Link');
  perform pg_temp.ok(not calendar_status()->'google' ? 'refresh_token', 'Google-Schlüssel bleibt geheim');
  perform pg_temp.ok(not (export_my_data()::text like '%' || (select t from ids where k = 'alt') || '%') and export_my_data()->'kalender_link' ? 'seit', 'Export ohne Schlüssel');
  begin perform 1 from google_calendars; perform pg_temp.ok(false, 'Google-Tabelle lesbar'); exception when insufficient_privilege then null; end;
  begin perform 1 from calendar_feeds; perform pg_temp.ok(false, 'Link-Tabelle lesbar'); exception when insufficient_privilege then null; end;
  begin perform read_calendar_feed('x'); perform pg_temp.ok(false, 'Link-Funktion offen'); exception when insufficient_privilege then null; end;
  begin perform _calendar_events(auth.uid()); perform pg_temp.ok(false, 'Termine anderer lesbar'); exception when insufficient_privilege then null; end;
  begin perform claim_google_sync(); perform pg_temp.ok(false, 'Übertragung für alle offen'); exception when insufficient_privilege then null; end;
end $$;
reset role;
do $$ begin
  perform pg_temp.ok(jsonb_array_length(read_calendar_feed((select t from ids where k = 'alt'))) > 0, 'Link liefert Termine');
  perform pg_temp.ok(read_calendar_feed('falsch') is null, 'Falscher Link');
  perform pg_temp.ok(calendar_status()->'feed'->>'last_read_at' is not null, 'Abruf vermerkt');
  perform pg_temp.ok(calendar_feed_link(null, true) <> (select t from ids where k = 'alt'), 'Erneuert');
  perform pg_temp.ok(read_calendar_feed((select t from ids where k = 'alt')) is null, 'Alter Link gilt nicht mehr');
  perform calendar_feed_off();
  perform pg_temp.ok(calendar_status()->>'feed' is null, 'Abgeschaltet');
  perform delete_my_account();
  perform pg_temp.ok(not exists (select 1 from google_calendars where user_id = '11111111-0000-4000-8000-000000000015'), 'Konto gelöscht, Zugang auch');
end $$;
select 'V1.4 OK' as ergebnis;
rollback;
