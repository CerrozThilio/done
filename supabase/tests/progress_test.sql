-- Smoke-Test für Serien, Etappenziele und Statistik (lokal, nach rls_test.sql)
\set ON_ERROR_STOP 1
-- Historie für Person A direkt als Superuser anlegen (Clients können das nicht)
insert into tasks (id, created_by, category_id, title, difficulty, recurrence)
  select '10000000-0000-0000-0000-000000000001', '00000000-0000-0000-0000-00000000000a', id, 'Laufen', 'hard', 'daily'
  from categories where user_id = '00000000-0000-0000-0000-00000000000a' and name = 'Sport';
delete from task_completions where user_id = '00000000-0000-0000-0000-00000000000a';
-- Tage relativ zu heute: -20..-15 (6 Tage), Lücke -14, -13..-10 (4), Lücke -9, -8 (zweiter Ruhetag
-- innerhalb von 7 Tagen -> Bruch), -6..-2, gestern frei, heute offen
insert into task_completions (task_id, user_id, category_id, completed_on, xp, created_at)
select '10000000-0000-0000-0000-000000000001', '00000000-0000-0000-0000-00000000000a',
  (select category_id from tasks where id = '10000000-0000-0000-0000-000000000001'),
  current_date + o, 50, (current_date + o)::timestamp + interval '7 hours'
from unnest(array[-20,-19,-18,-17,-16,-15,-13,-12,-11,-10,-8,-6,-5,-4,-3,-2]) o;

set role authenticated;
select set_config('request.jwt.claim.sub', '00000000-0000-0000-0000-00000000000a', false);
-- -20..-10 mit Ruhetag -14 = 10 aktive Tage; -9 fehlt, nur 5 Tage nach Ruhetag -> Bruch bei -8.
-- -8, (-7 Ruhetag), -6..-2 = 6 aktive Tage; gestern fehlt, letzter Ruhetag -7 -> nur 6 Tage her -> keine Serie
select (s->>'longest')::int = 10 as longest_ok, (s->>'current')::int = 0 as current_broken_ok
  from (select (get_progress(current_date))->'streak' s) x;
-- Heute erledigen geht nicht mit Serie, aber neue Serie startet bei 1
select (complete_task('10000000-0000-0000-0000-000000000001', current_date)).id is not null as completed_today;
select (p->'streak'->>'current')::int = 1 as new_streak_one,
       (p->>'today_count')::int = 1 as today_count_ok,
       jsonb_array_length(p->'new') > 0 as got_milestones,
       exists (select 1 from jsonb_array_elements(p->'new') e where e->>'code' = 'streak_7') as streak7_from_longest,
       exists (select 1 from jsonb_array_elements(p->'new') e where e->>'kind' = 'area') as area_ok
  from (select claim_progress(current_date) p) x;
-- Zweites claim: nichts Neues mehr
select jsonb_array_length(claim_progress(current_date)->'new') = 0 as idempotent;
-- Clients dürfen keine Etappenziele schreiben
do $$ begin
  insert into user_milestones (user_id, code, kind, threshold) values (auth.uid(), 'tasks_2500', 'tasks', 2500);
  raise exception 'FAIL: direct milestone insert allowed';
exception when insufficient_privilege then null; when others then
  if sqlerrm like 'FAIL%' then raise; end if;
end $$;
do $$ begin
  perform _award_milestones(auth.uid(), current_date);
  raise exception 'FAIL: internal helper callable';
exception when insufficient_privilege then null; when others then
  if sqlerrm like 'FAIL%' then raise; end if;
end $$;

-- Statistik
select (s->'totals'->>'tasks')::int = 17 as stats_tasks_30d_ok,
       (select (e->>'tasks')::int from jsonb_array_elements(s->'by_hour') e where (e->>'hour')::int = 7) = 16 as hour7_ok,
       (s->'by_category'->0->>'name') = 'Sport' as top_area_ok,
       jsonb_array_length(s->'weekly') = 12 as weekly_ok,
       (s->'records'->>'longest_streak')::int = 10 as record_ok
  from (select get_stats(current_date - 29, current_date, 'UTC') s) x;
-- B sieht nichts von A
select set_config('request.jwt.claim.sub', '00000000-0000-0000-0000-00000000000b', false);
select count(*) = 0 as b_sees_no_a_milestones from user_milestones where user_id <> auth.uid();
select (get_stats(current_date - 6, current_date, 'Europe/Berlin')->'totals'->>'tasks')::int = 1 as b_stats_only_own;
reset role;

-- Ruhetag-Logik: Serie mit einem freien Tag läuft weiter
insert into auth.users (id, email) values ('00000000-0000-0000-0000-00000000000d', 'd@test.local');
insert into tasks (id, created_by, title, recurrence) values ('10000000-0000-0000-0000-000000000002', '00000000-0000-0000-0000-00000000000d', 'Lesen', 'daily');
insert into task_completions (task_id, user_id, completed_on, xp)
select '10000000-0000-0000-0000-000000000002', '00000000-0000-0000-0000-00000000000d', current_date + o, 10
from unnest(array[-5,-4,-3,-2]) o;
set role authenticated;
select set_config('request.jwt.claim.sub', '00000000-0000-0000-0000-00000000000d', false);
select (s->>'current')::int = 4 as rest_bridges_yesterday, jsonb_array_length(s->'rest_days') = 1 as rest_listed,
       (s->>'rest_available')::boolean = false as rest_used
  from (select get_progress(current_date)->'streak' s) x;
select (get_progress(current_date)->'counters'->>'level')::int = 1 as level_ok;
reset role;
select level_for_xp(99) = 1 and level_for_xp(100) = 2 and level_for_xp(225) = 3 and level_for_xp(1800) = 10 as level_curve_ok;
