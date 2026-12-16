-- v0.8: Gruppen-Schutz, Austreten, Konto löschen, Export, Code-Bremse, Push-Allowlist
\set ON_ERROR_STOP 1
insert into auth.users (id, email) values
  ('00000000-0000-0000-0000-0000000000a1', 'a@v08.local'),
  ('00000000-0000-0000-0000-0000000000b1', 'b@v08.local'),
  ('00000000-0000-0000-0000-0000000000c1', 'c@v08.local');
grant select, insert, update, delete on all tables in schema public to authenticated;
set role authenticated;

-- A legt Gruppe an, B tritt bei
select set_config('request.jwt.claim.sub', '00000000-0000-0000-0000-0000000000a1', false);
create temp table g8 as select * from create_group('WG v08', 'household');
grant select on g8 to public;
insert into tasks (created_by, group_id, title, difficulty, recurrence) select auth.uid(), id, 'Müll', 'easy', 'daily' from g8;
select set_config('request.jwt.claim.sub', '00000000-0000-0000-0000-0000000000b1', false);
select (join_group((select invite_code from g8))).id is not null as b_joined;
select xp = 10 as b_completed from complete_task((select id from tasks where title = 'Müll'));
insert into tasks (created_by, group_id, assignee_id, title) select auth.uid(), id, auth.uid(), 'Bad (B)' from g8;

-- A kann Gruppenaufgabe nicht hart löschen, Gruppe nicht löschen, created_by nicht ändern
select set_config('request.jwt.claim.sub', '00000000-0000-0000-0000-0000000000a1', false);
delete from tasks where title = 'Müll';
select count(*) = 1 as group_task_survives_delete from tasks where title = 'Müll';
delete from groups;
select count(*) = 1 as group_survives_delete from groups;
do $$ begin
  update tasks set created_by = auth.uid() where title = 'Bad (B)';
  raise exception 'FAIL: created_by changed';
exception when others then if sqlerrm like 'FAIL%' then raise; end if; end $$;
do $$ begin
  update tasks set assignee_id = '00000000-0000-0000-0000-0000000000c1' where title = 'Müll';
  raise exception 'FAIL: assigned non-member';
exception when others then if sqlerrm like 'FAIL%' then raise; end if; end $$;

-- B tritt aus: Zuweisung frei
select set_config('request.jwt.claim.sub', '00000000-0000-0000-0000-0000000000b1', false);
delete from group_members where user_id = auth.uid();
select set_config('request.jwt.claim.sub', '00000000-0000-0000-0000-0000000000a1', false);
select assignee_id is null as assignment_released from tasks where title = 'Bad (B)';

-- Code-Bremse: 10 Fehlversuche, dann Sperre
select set_config('request.jwt.claim.sub', '00000000-0000-0000-0000-0000000000c1', false);
select count(*) = 10 as ten_misses from generate_series(1, 10) i where (join_group('XXXXXXXX')).id is null;
do $$ begin
  perform join_group((select invite_code from g8));
  raise exception 'FAIL: no rate limit';
exception when others then if sqlerrm like 'FAIL%' then raise; end if; end $$;

-- Push nur bekannte Dienste
do $$ begin
  perform save_push_subscription('https://evil.example.com/x', 'k', 'a');
  raise exception 'FAIL: arbitrary endpoint';
exception when others then if sqlerrm like 'FAIL%' then raise; end if; end $$;
select count(*) = 1 as fcm_ok from (select save_push_subscription('https://fcm.googleapis.com/fcm/send/abc', 'k', 'a')) s;

-- Export
select set_config('request.jwt.claim.sub', '00000000-0000-0000-0000-0000000000b1', false);
select jsonb_array_length(export_my_data()->'erledigungen') = 1 as export_has_completion;
select get_total_xp() = 10 as total_xp;

-- A (Gründer, einziges Mitglied) löscht Konto: B hat Erledigungen -> Gruppe + Aufgabe bleiben, B erbt
select set_config('request.jwt.claim.sub', '00000000-0000-0000-0000-0000000000a1', false);
select count(*) = 1 as a_deleted from (select delete_my_account()) s;
reset role;
select count(*) = 0 as a_gone from auth.users where id = '00000000-0000-0000-0000-0000000000a1';
select created_by = '00000000-0000-0000-0000-0000000000b1' as b_inherits_task from tasks where title = 'Müll';
select count(*) = 1 as b_xp_kept from task_completions where user_id = '00000000-0000-0000-0000-0000000000b1';
select count(*) = 0 as a_data_gone from categories where user_id = '00000000-0000-0000-0000-0000000000a1';
