-- v1.1: Ziele in Schritten, ehrliche Routinen-Zeiten
--
-- Ein Ziel in Schritten ist ein Sammel-Ziel, dessen Zielwert die Zahl seiner Schritte ist.
-- Schritte sind normale Einmal-Aufgaben mit step_order. Auf Heute steht immer nur der nächste.
--
-- Voraussetzung: 20261224000002 ist eingespielt.

alter table public.goals add column if not exists by_steps boolean not null default false;
alter table public.goals drop constraint if exists goal_steps_sum;
alter table public.goals add constraint goal_steps_sum check (not by_steps or (kind = 'sum' and start_value = 0));
alter table public.tasks add column if not exists step_order integer;

-- Geschätzte Dauer für Schritte ohne Timer
alter table public.routine_template_items add column if not exists estimate_sec integer check (estimate_sec > 0);
alter table public.routine_steps add column if not exists estimate_sec integer check (estimate_sec > 0);

create or replace function public._guard_goal()
returns trigger language plpgsql set search_path = public as $$
begin
  if current_user in ('authenticated', 'anon') and (
    new.created_by is distinct from old.created_by or new.group_id is distinct from old.group_id
    or new.kind is distinct from old.kind or new.achieved_at is distinct from old.achieved_at
    or new.by_steps is distinct from old.by_steps) then
    raise exception 'not allowed';
  end if;
  return new;
end $$;

-- Eine Aufgabe zahlt nur auf ein passendes Ziel ein. Bei Zielen in Schritten wird sie der letzte Schritt.
create or replace function public._check_task_goal()
returns trigger language plpgsql security definer set search_path = public as $$
declare steps boolean;
begin
  if new.goal_id is null then
    new.step_order := null;
    return new;
  end if;
  select g.by_steps into steps from goals g where g.id = new.goal_id and g.kind = 'sum' and (
    (g.group_id is null and new.group_id is null and g.created_by = new.created_by) or g.group_id = new.group_id);
  if steps is null then raise exception 'goal not allowed'; end if;
  if not steps then
    new.step_order := null;
    return new;
  end if;
  if new.recurrence::text <> 'none' then raise exception 'steps are one-off'; end if;
  new.goal_amount := 1;
  if new.step_order is null or (tg_op = 'UPDATE' and new.goal_id is distinct from old.goal_id) then
    select coalesce(max(t.step_order), 0) + 1 into new.step_order from tasks t where t.goal_id = new.goal_id;
  end if;
  return new;
end $$;
drop trigger if exists tasks_goal_check on public.tasks;
create trigger tasks_goal_check before insert or update of goal_id, group_id, recurrence, step_order, goal_amount on public.tasks
  for each row execute function public._check_task_goal();

-- Zielwert = Zahl der Schritte. Gelöschte Schritte zählen nur, wenn sie erledigt waren.
create or replace function public._goal_count_steps(p_goal uuid)
returns void language sql security definer set search_path = public as $$
  update goals g set target_value = x.n
  from (select greatest(1, count(*)) n from tasks t where t.goal_id = p_goal and t.step_order is not null
          and (t.archived_at is null or exists (select 1 from goal_entries e join task_completions c on c.id = e.completion_id
                                                where e.goal_id = p_goal and c.task_id = t.id))) x
  where g.id = p_goal and g.by_steps and g.target_value <> x.n
$$;

create or replace function public._task_steps_changed()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  if tg_op <> 'INSERT' and old.goal_id is not null then perform public._goal_count_steps(old.goal_id); end if;
  if tg_op <> 'DELETE' and new.goal_id is not null and (tg_op = 'INSERT' or new.goal_id is distinct from old.goal_id) then
    perform public._goal_count_steps(new.goal_id);
  end if;
  return null;
end $$;
drop trigger if exists tasks_steps_changed on public.tasks;
create trigger tasks_steps_changed after insert or delete or update of goal_id, archived_at, step_order on public.tasks
  for each row execute function public._task_steps_changed();

-- Ziel und Schritte in einem Rutsch anlegen (RLS der Tabellen gilt)
create or replace function public.create_step_goal(
  p_title text, p_steps text[], p_due_date date default null, p_category_id uuid default null, p_group_id uuid default null)
returns uuid language plpgsql set search_path = public as $$
declare gid uuid; s text; n integer := 0;
begin
  if auth.uid() is null then raise exception 'not authenticated'; end if;
  if coalesce(cardinality(p_steps), 0) not between 1 and 40 then raise exception 'goal needs 1 to 40 steps'; end if;
  gid := gen_random_uuid();
  insert into goals (id, created_by, group_id, category_id, title, kind, by_steps, target_value, due_date)
  values (gid, auth.uid(), p_group_id, case when p_group_id is null then p_category_id end, trim(p_title), 'sum', true, cardinality(p_steps), p_due_date);
  foreach s in array p_steps loop
    n := n + 1;
    insert into tasks (created_by, group_id, category_id, title, goal_id, step_order)
    values (auth.uid(), p_group_id, case when p_group_id is null then p_category_id end, trim(s), gid, n);
  end loop;
  return gid;
end $$;

-- Wartet der Schritt noch auf einen früheren? Schritte mit eigenem Datum richten sich nur nach dem Datum.
create or replace function public._step_waits(p_task uuid, p_day date)
returns boolean language sql stable security definer set search_path = public as $$
  select exists (
    select 1 from tasks t join tasks e on e.goal_id = t.goal_id and e.step_order < t.step_order and e.archived_at is null
    where t.id = p_task and t.step_order is not null and t.due_date is null
      and not exists (select 1 from task_completions c where c.task_id = e.id and c.completed_on < p_day))
$$;

create or replace function public._open_tasks_on(p_uid uuid, p_day date)
returns integer language sql stable security definer set search_path = public as $$
  select count(*)::int from public.tasks t
  where t.archived_at is null
    and (
      (t.group_id is null and t.created_by = p_uid)
      or (t.group_id is not null
          and exists (select 1 from public.group_members m where m.group_id = t.group_id and m.user_id = p_uid)
          and (t.assignee_id is null or t.assignee_id = p_uid))
    )
    and (t.snoozed_until is null or t.snoozed_until <= p_day)
    and case t.recurrence::text
      when 'daily' then true
      when 'weekly' then extract(isodow from p_day)::smallint = any(t.weekdays) or (
        -- Verpasst: bleibt offen, bis es erledigt ist oder der nächste Termin kommt
        cardinality(t.weekdays) <= 3
        and t.created_at::date <= public._last_slot(t.weekdays, p_day)
        and not exists (select 1 from public.task_completions c
                        where c.task_id = t.id and c.completed_on >= public._last_slot(t.weekdays, p_day)))
      else t.due_date is null or t.due_date <= p_day
    end
    and not exists (select 1 from public.task_completions c where c.task_id = t.id and c.completed_on = p_day)
    and not (t.recurrence = 'none' and exists (select 1 from public.task_completions c where c.task_id = t.id))
    and (t.step_order is null or not public._step_waits(t.id, p_day))
$$;

-- Dauer beim Übernehmen und Bearbeiten mitnehmen
create or replace function public._step_estimate()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  if new.duration_sec is null and new.estimate_sec is null then
    select i.estimate_sec into new.estimate_sec
    from routines r join routine_template_items i on i.template_id = r.template_id
    where r.id = new.routine_id and i.title = new.title limit 1;
  end if;
  return new;
end $$;
drop trigger if exists routine_steps_estimate on public.routine_steps;
create trigger routine_steps_estimate before insert on public.routine_steps
  for each row execute function public._step_estimate();

revoke execute on function public._goal_count_steps(uuid), public._task_steps_changed(), public._step_waits(uuid, date), public._step_estimate()
  from public, anon, authenticated;
revoke execute on function public.create_step_goal(text, text[], date, uuid, uuid) from public, anon;
grant execute on function public.create_step_goal(text, text[], date, uuid, uuid) to authenticated;
