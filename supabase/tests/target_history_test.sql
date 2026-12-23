-- Wochenziel ändern darf vergangene Wochen weder löschen noch verschenken. Erwartung: jede Zeile "t".
begin;
insert into auth.users (id, email) values ('00000000-0000-0000-0000-0000000000c1', 'ziel@test.de');
create temp table s as select id as cid from categories where user_id = '00000000-0000-0000-0000-0000000000c1' and name = 'Sport';
create temp view f as select _area_full_weeks('00000000-0000-0000-0000-0000000000c1', c.id, c.weekly_target, current_date) as n
  from categories c join s on s.cid = c.id;
insert into tasks (id, created_by, category_id, title, recurrence)
  select '00000000-0000-0000-0000-0000000000c2', '00000000-0000-0000-0000-0000000000c1', cid, 'Training', 'daily' from s;
-- 12 Wochen mit je 3 Erledigungen, davor 5 Wochen mit je 1
insert into task_completions (task_id, user_id, category_id, completed_on, xp)
  select '00000000-0000-0000-0000-0000000000c2', '00000000-0000-0000-0000-0000000000c1', cid, date_trunc('week', current_date)::date - 7 * w + d, 25
  from s, generate_series(1, 17) w, generate_series(0, 2) d where w <= 12 or d = 0;
update categories set weekly_target = 3 where id = (select cid from s);
select n = 12 as erstes_ziel_zaehlt_rueckwirkend from f;
-- so, als wäre das Ziel schon vor 12 Wochen gesetzt worden
update area_target_history set week = week - 84 where category_id = (select cid from s);
update categories set weekly_target = 4 where id = (select cid from s);
select n = 12 as erhoehen_behaelt_wochen from f;
update categories set weekly_target = 1 where id = (select cid from s);
select n = 12 as senken_verschenkt_nichts from f;
update categories set weekly_target = null where id = (select cid from s);
select n = 0 as ohne_ziel_null from f;
rollback;
