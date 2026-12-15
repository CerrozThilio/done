-- Smoke-Test für Stufen pro Lebensbereich (lokal, nach rls_test.sql)
\set ON_ERROR_STOP 1
-- Person D bekommt eine Sport-Historie: 5 volle Wochen à 3 Einheiten (vorletzte bis 5 Wochen zurück)
insert into auth.users (id, email) values ('00000000-0000-0000-0000-0000000000d1', 'stufen@test.local')
  on conflict do nothing;
insert into tasks (id, created_by, category_id, title, difficulty, recurrence)
  select '20000000-0000-0000-0000-000000000001', '00000000-0000-0000-0000-0000000000d1', id, 'Training', 'medium', 'daily'
  from categories where user_id = '00000000-0000-0000-0000-0000000000d1' and name = 'Sport';
insert into task_completions (task_id, user_id, category_id, completed_on, xp)
select '20000000-0000-0000-0000-000000000001', '00000000-0000-0000-0000-0000000000d1',
  (select category_id from tasks where id = '20000000-0000-0000-0000-000000000001'),
  date_trunc('week', current_date)::date - 7 * w + d, 25
from generate_series(1, 5) w, generate_series(0, 2) d;

select set_config('t.cat', (select id::text from categories
  where user_id = '00000000-0000-0000-0000-0000000000d1' and name = 'Sport'), false) is not null as cat_ok;

set role authenticated;
select set_config('request.jwt.claim.sub', '00000000-0000-0000-0000-0000000000d1', false);
select count(*) = 5 as content_has_levels from area_level_content where area = 'Sport';
-- Ohne Wochenziel gibt es keine vollen Wochen
select (e->>'full_weeks')::int = 0 as no_target_no_weeks, e->>'level' is null as unrated
  from jsonb_array_elements(get_area_levels()) e where e->>'area' = 'Sport';
-- Selbst einstufen und Wochenziel setzen
select set_area_level((select id from categories where name = 'Sport'), 2);
update categories set weekly_target = 3 where name = 'Sport';
select (e->>'level')::int = 2 as level_two, (e->>'provisional')::boolean as provisional,
       (e->>'full_weeks')::int = 5 as five_full_weeks, (e->>'weeks_for_next')::int = 13 as needs_13
  from jsonb_array_elements(get_area_levels()) e where e->>'area' = 'Sport';
-- Umentscheiden geht, solange vorläufig
select set_area_level((select id from categories where name = 'Sport'), 1);
-- Claim bestätigt die Einstufung (5 >= 4 Wochen), aber steigt im selben Schritt nicht auf
select jsonb_array_length(x) = 1 and x->0->>'kind' = 'confirmed' as confirmed
  from (select claim_area_levels() x) y;
-- Jetzt nicht mehr änderbar
do $$ begin
  perform set_area_level((select id from categories where name = 'Sport'), 4);
  raise exception 'FAIL: confirmed level changed';
exception when others then if sqlerrm like 'FAIL%' then raise; end if;
end $$;
-- Ohne Häkchen kein Aufstieg
select jsonb_array_length(claim_area_levels()) = 0 as no_up_without_checks;
-- Häkchen für Stufe 2 setzen: Aufstieg auf 2 (Stufe 1 braucht 4 Wochen, 5 sind da)
insert into area_criteria_checks (category_id, user_id, level, idx)
  select c.id, auth.uid(), 2, i from categories c,
    generate_series(1, (select cardinality(criteria) from area_level_content where area = 'Sport' and level = 2)) i
  where c.name = 'Sport';
select x->0->>'kind' = 'up' and (x->0->>'level')::int = 2 as leveled_up
  from (select claim_area_levels() x) y;
-- Stufe 2 braucht 13 Wochen, also nichts mehr
select jsonb_array_length(claim_area_levels()) = 0 as no_double_up;
-- Direkt schreiben ist verboten
do $$ begin
  update area_levels set level = 5;
  if found then raise exception 'FAIL: direct update allowed'; end if;
exception when insufficient_privilege then null; when others then if sqlerrm like 'FAIL%' then raise; end if;
end $$;
-- Fremde sehen nichts und können keine Häkchen für fremde Bereiche setzen
select set_config('request.jwt.claim.sub', '00000000-0000-0000-0000-00000000000b', false);
select count(*) = 0 as b_sees_no_foreign_levels from area_levels;
select count(*) = 0 as b_sees_no_foreign_checks from area_criteria_checks;
do $$ begin
  insert into area_criteria_checks (category_id, user_id, level, idx)
    values (current_setting('t.cat')::uuid, auth.uid(), 3, 1);
  raise exception 'FAIL: foreign check allowed';
exception when others then if sqlerrm like 'FAIL%' then raise; end if;
end $$;
do $$ begin
  perform set_area_level(current_setting('t.cat')::uuid, 3);
  raise exception 'FAIL: foreign level allowed';
exception when others then if sqlerrm like 'FAIL%' then raise; end if;
end $$;
reset role;
