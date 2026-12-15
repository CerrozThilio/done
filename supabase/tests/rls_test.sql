-- Smoke-Test für XP-Logik und Gruppen-Privatsphäre (lokal, mit Auth-Attrappe)
\set ON_ERROR_STOP 1
insert into auth.users (id, email) values
  ('00000000-0000-0000-0000-00000000000a', 'matthias@test.local'),
  ('00000000-0000-0000-0000-00000000000b', 'partnerin@test.local'),
  ('00000000-0000-0000-0000-00000000000c', 'fremd@test.local');
grant select, insert, update, delete on all tables in schema public to authenticated;

set role authenticated;
-- A legt Gruppe + Aufgaben an
select set_config('request.jwt.claim.sub', '00000000-0000-0000-0000-00000000000a', false);
select count(*) = 9 as a_has_default_categories from categories;
create temp table g as select * from create_group('Unsere Wohnung', 'household');
insert into tasks (created_by, group_id, title, difficulty, recurrence, weekdays)
  select auth.uid(), id, 'Bad putzen', 'medium', 'weekly', '{1,2,3,4,5,6,7}' from g;
insert into tasks (created_by, category_id, title, difficulty)
  select auth.uid(), id, 'Steuer machen', 'hard' from categories where name = 'Finanzen';
select xp = 50 as personal_xp from complete_task((select id from tasks where title = 'Steuer machen'));
do $$ begin
  perform complete_task((select id from tasks where title = 'Steuer machen'));
  raise exception 'FAIL: double completion allowed';
exception when others then
  if sqlerrm like 'FAIL%' then raise; end if;
end $$;
do $$ begin
  insert into task_completions (task_id, user_id, completed_on, xp)
    select id, auth.uid(), current_date, 99999 from tasks limit 1;
  raise exception 'FAIL: direct xp insert allowed';
exception when insufficient_privilege then null; when others then
  if sqlerrm like 'FAIL%' then raise; end if;
end $$;

-- B tritt bei
select set_config('request.jwt.claim.sub', '00000000-0000-0000-0000-00000000000b', false);
select count(*) = 0 as b_sees_no_group_before from groups;
select join_group((select invite_code from g)) is not null as joined;
select count(*) = 1 as b_sees_group_task from tasks;
select count(*) = 0 as b_cannot_see_a_categories from categories where user_id <> auth.uid();
select xp = 25 as group_xp from complete_task((select id from tasks where title = 'Bad putzen'));
select c.name = 'Zuhause' as b_xp_goes_to_zuhause
  from task_completions t join categories c on c.id = t.category_id where t.user_id = auth.uid();
select count(*) = 1 as b_sees_only_group_completion from task_completions;

-- C ist fremd
select set_config('request.jwt.claim.sub', '00000000-0000-0000-0000-00000000000c', false);
select count(*) = 0 as c_sees_no_tasks from tasks;
select count(*) = 0 as c_sees_no_completions from task_completions;
select count(*) = 1 as c_sees_only_own_profile from profiles;
select count(*) >= 40 as templates_visible from routine_templates;
select adopt_routine((select id from routine_templates where slug = 'morgen-starter'),
                     (select id from categories where name = 'Self-Care')) = 1 as adopted;
