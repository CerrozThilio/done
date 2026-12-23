-- v1.2: Hinweise je Schritt landen als Notiz an der Aufgabe. Läuft nach allen Migrationen, wird zurückgerollt.
\set ON_ERROR_STOP on
begin;
insert into auth.users (id, email, raw_user_meta_data) values ('00000000-0000-0000-0000-00000000c012', 'v12@test.de', '{"display_name":"V12"}');
select set_config('request.jwt.claims', '{"sub":"00000000-0000-0000-0000-00000000c012"}', true), set_config('request.jwt.claim.sub', '00000000-0000-0000-0000-00000000c012', true);
set local role authenticated;
do $$
declare uid uuid := '00000000-0000-0000-0000-00000000c012'; g uuid; cat uuid; n integer;
begin
  select id into cat from categories where user_id = uid limit 1;
  g := create_step_goal(p_title => 'Neu', p_steps => array['A', 'B', 'C'], p_category_id => cat, p_notes => array['Hinweis A', null, ' ']);
  assert (select array_agg(note order by step_order) from tasks where goal_id = g) = array['Hinweis A', null, null], 'Notizen je Schritt';
  -- Aufruf einer älteren App-Version
  g := create_step_goal(p_title => 'Alt', p_steps => array['A'], p_due_date => null, p_category_id => cat, p_group_id => null);
  assert (select note is null from tasks where goal_id = g), 'ohne Notizen';
  n := (adopt_template((select id from routine_templates where slug = 'fairer-haushalt'), cat)->>'count')::int;
  assert n = 5 and (select count(*) from tasks where created_by = uid and group_id is null and goal_id is null and note is not null) = 5, 'Paket mit Hinweisen';
  assert not exists (select 1 from routine_templates t where t.fit is null or t.why is null or t.checked_on is null or (t.sources = '[]' and t.basis is null)), 'jede Vorlage begründet';
  assert not exists (select 1 from routine_template_items where coalesce(instruction, '') = ''), 'jeder Schritt mit Hinweis';
  assert not exists (select 1 from routine_templates where slug = 'fest'), 'Zufälliges entfernt';
end $$;
rollback;
\echo v12 ok
