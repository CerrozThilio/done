-- Smoke-Test für Routinen-Player und Pakete (lokal, nach rls_test.sql)
\set ON_ERROR_STOP 1
set role authenticated;
select set_config('request.jwt.claim.sub', '00000000-0000-0000-0000-00000000000b', false);

-- Routine übernehmen: eine Routine, ihre Schritte, genau eine Aufgabe
create temp table r1 as select adopt_template(
  (select id from routine_templates where slug = 'morgen-glow'),
  (select id from categories where name = 'Self-Care')) j;
select (j->>'kind') = 'routine' and (j->>'count')::int = 1 as routine_adopted from r1;
select count(*) = 7 as steps_copied from routine_steps where routine_id = (select (j->>'routine_id')::uuid from r1);
select count(*) = 1 as one_task from tasks where routine_id = (select (j->>'routine_id')::uuid from r1);

-- Nochmal übernehmen: idempotent
select (adopt_template((select id from routine_templates where slug = 'morgen-glow'),
  (select id from categories where name = 'Self-Care'))->>'count')::int = 0 as adopt_idempotent;

-- Durchlauf: alle 7 Schritte = 7*5 + 10 = 45 XP, landet als Erledigung
select (complete_routine((select (j->>'routine_id')::uuid from r1), 7, 540)->>'xp')::int = 45 as full_run_xp;
select count(*) = 1 as completion_written from task_completions
  where task_id = (select (j->>'task_id')::uuid from r1) and completed_on = current_date;
select steps_done = 7 and duration_sec = 540 as run_logged from routine_runs;

-- Gleicher Tag nochmal: abgelehnt
do $$ begin
  perform complete_routine((select (j->>'routine_id')::uuid from r1), 7, 100);
  raise exception 'should fail';
exception when others then
  if sqlerrm <> 'already completed' then raise; end if;
end $$;

-- Teilweise gestern: 3 Schritte = 15 XP, ohne Bonus; zu viele Schritte werden gekappt
select (complete_routine((select (j->>'routine_id')::uuid from r1), 3, 100, current_date - 1)->>'xp')::int = 15 as partial_xp;
select routine_xp(99, 7) = 45 as clamp_ok;

-- Null Schritte: keine XP
do $$ begin
  perform complete_routine((select (j->>'routine_id')::uuid from r1), 0, 10, current_date - 2);
  raise exception 'should fail';
exception when others then
  if sqlerrm <> 'no steps done' then raise; end if;
end $$;

-- Paket für eine Gruppe: B ist Mitglied in A''s Wohnung (aus rls_test)
create temp table g as select group_id from group_members where user_id = auth.uid() limit 1;
select (adopt_template((select id from routine_templates where slug = 'wg-wochenplan'), null, (select group_id from g))->>'count')::int = 5 as pack_for_group;
select count(*) >= 5 as group_tasks_created from tasks where group_id = (select group_id from g) and category_id is null;

-- Routine in Gruppe: nicht erlaubt
do $$ begin
  perform adopt_template((select id from routine_templates where slug = 'morgen-glow'), null, (select group_id from g));
  raise exception 'should fail';
exception when others then
  if sqlerrm <> 'routines are personal' then raise; end if;
end $$;

-- C sieht B''s Routinen, Schritte und Durchläufe nicht und kann sie nicht abschließen
select set_config('request.jwt.claim.sub', '00000000-0000-0000-0000-00000000000c', false);
select count(*) = 0 as c_no_routines from routines where created_by = '00000000-0000-0000-0000-00000000000b';
select count(*) = 0 as c_no_steps from routine_steps s join r1 on s.routine_id = (r1.j->>'routine_id')::uuid;
select count(*) = 0 as c_no_runs from routine_runs where user_id = '00000000-0000-0000-0000-00000000000b';
do $$ begin
  perform complete_routine((select (j->>'routine_id')::uuid from r1), 7, 100, current_date - 3);
  raise exception 'should fail';
exception when others then
  if sqlerrm <> 'not allowed' then raise; end if;
end $$;
-- C kann keine eigene Aufgabe an B''s Routine hängen
do $$ begin
  insert into tasks (created_by, title, routine_id) values (auth.uid(), 'Hack', (select (j->>'routine_id')::uuid from r1));
  raise exception 'should fail';
exception when others then
  if sqlerrm <> 'routine not allowed' then raise; end if;
end $$;
-- C kann keine Durchläufe direkt schreiben
do $$ begin
  insert into routine_runs (routine_id, user_id, steps_done, steps_total, finished_on)
  values ((select (j->>'routine_id')::uuid from r1), auth.uid(), 1, 1, current_date);
  raise exception 'should fail';
exception when insufficient_privilege then null;
  when others then if sqlerrm not like '%row-level security%' then raise; end if;
end $$;
reset role;
select 'routine_player_test ok' as done;
