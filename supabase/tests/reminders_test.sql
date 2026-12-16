-- Smoke-Test für Onboarding, Selbsteinschätzung und Erinnerungen (lokal, nach progress_test.sql)
\set ON_ERROR_STOP 1
reset role;
grant select, insert, update, delete on all tables in schema public to authenticated;
-- Stellvertretend für die Edge Function (service_role gibt es lokal nicht)
do $$ begin if not exists (select 1 from pg_roles where rolname = 'reminder_runner') then create role reminder_runner; end if; end $$;
grant usage on schema public to reminder_runner;
grant execute on function claim_due_reminders() to reminder_runner;
grant select, insert on reminder_log to reminder_runner;

set role authenticated;
select set_config('request.jwt.claim.sub', '00000000-0000-0000-0000-00000000000c', false);

-- Onboarding: Name, Einschätzung, Fokus, Zeitzone
select complete_onboarding(
  'Chris',
  (select jsonb_agg(jsonb_build_object('category_id', id, 'score', 3 + sort_order % 5)) from categories),
  (select array_agg(id) from (select id from categories order by sort_order limit 2) x),
  'Europe/Berlin'
);
select display_name = 'Chris' as name_ok, onboarded_at is not null as onboarded_ok,
       cardinality(focus_category_ids) = 2 as focus_ok
  from profiles where id = auth.uid();
select count(*) = 9 as ratings_ok from life_ratings;
-- Zweimal am selben Tag überschreibt statt zu doppeln
select complete_onboarding('Chris', (select jsonb_agg(jsonb_build_object('category_id', id, 'score', 10)) from categories), '{}', 'Europe/Berlin');
select count(*) = 9 and min(score) = 10 as ratings_upsert_ok from life_ratings;

-- Fremde Kategorien sind tabu (B versucht, Cs Bereich als Fokus zu setzen)
reset role;
create temp table c_cat as select id from categories where user_id = '00000000-0000-0000-0000-00000000000c' limit 1;
grant select on c_cat to authenticated;
set role authenticated;
select set_config('request.jwt.claim.sub', '00000000-0000-0000-0000-00000000000b', false);
do $$ begin
  perform complete_onboarding('X', '[]', array[(select id from c_cat)], 'Europe/Berlin');
  raise exception 'FAIL: foreign focus allowed';
exception when others then
  if sqlerrm like 'FAIL%' then raise; end if;
end $$;
select set_config('request.jwt.claim.sub', '00000000-0000-0000-0000-00000000000c', false);

-- Ungültige Zeitzone wird abgelehnt
do $$ begin
  update profiles set timezone = 'Mars/Olympus' where id = auth.uid();
  raise exception 'FAIL: invalid timezone accepted';
exception when others then
  if sqlerrm like 'FAIL%' then raise; end if;
end $$;

-- Push-Abo speichern, wieder speichern (gleiches Gerät) bleibt ein Eintrag
select save_push_subscription('https://fcm.googleapis.com/fcm/send/abc', 'key', 'auth', 'Test');
select save_push_subscription('https://fcm.googleapis.com/fcm/send/abc', 'key2', 'auth2', 'Test');
select count(*) = 1 and min(p256dh) = 'key2' as push_upsert_ok from push_subscriptions;

-- Andere sehen fremde Abos nicht und dürfen den Versand nicht auslösen
select set_config('request.jwt.claim.sub', '00000000-0000-0000-0000-00000000000a', false);
select count(*) = 0 as push_private_ok from push_subscriptions;
select count(*) = 0 as ratings_private_ok from life_ratings;
do $$ begin
  perform claim_due_reminders();
  raise exception 'FAIL: client may claim reminders';
exception when others then
  if sqlerrm like 'FAIL%' then raise; end if;
end $$;

-- C: Morgen-Erinnerung vor 10 Minuten fällig; offen sind 5 Routinen-Aufgaben (rls_test) + 1 neue
select set_config('request.jwt.claim.sub', '00000000-0000-0000-0000-00000000000c', false);
insert into tasks (created_by, category_id, title, difficulty, recurrence)
  select auth.uid(), id, 'Wasser trinken', 'easy', 'daily' from categories order by sort_order limit 1;
update profiles set reminder_enabled = true,
  reminder_time = ((now() at time zone 'Europe/Berlin') - interval '10 minutes')::time,
  evening_enabled = true,
  evening_time = ((now() at time zone 'Europe/Berlin') - interval '5 minutes')::time
  where id = auth.uid();

reset role;
set role reminder_runner;
create temp table run1 as select * from claim_due_reminders();
select count(*) = 2 as both_due, bool_and(open_count = 2) as open_count_ok_routine_plus_one,
       bool_and(display_name = 'Chris') as name_in_payload from run1;
-- Zweiter Lauf: nichts doppelt
select count(*) = 0 as no_duplicates from claim_due_reminders();

-- Abend nur, wenn heute nichts erledigt ist
reset role;
delete from reminder_log;
set role authenticated;
select set_config('request.jwt.claim.sub', '00000000-0000-0000-0000-00000000000c', false);
select complete_task((select id from tasks where title = 'Wasser trinken' and created_by = auth.uid()));
reset role;
set role reminder_runner;
select array_agg(kind) = array['morning'] as evening_skipped_when_active from claim_due_reminders();

-- Uhrzeit noch nicht erreicht: nichts
reset role;
delete from reminder_log;
update profiles set reminder_time = ((now() at time zone 'Europe/Berlin') + interval '30 minutes')::time,
  evening_enabled = false where id = '00000000-0000-0000-0000-00000000000c';
set role reminder_runner;
select count(*) = 0 as not_yet_due from claim_due_reminders();
reset role;
