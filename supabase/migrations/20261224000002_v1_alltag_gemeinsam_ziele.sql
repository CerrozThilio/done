-- v1.0: Alltag ohne Lücken, Gemeinsam, Lebensziele, Rückblick
--
--  1. Rhythmus: alle X Tage/Wochen/Monate, fest oder ab dem letzten Mal
--  2. Verschieben (snoozed_until), Verpasstes bleibt offen
--  3. Einspringen: jedes Mitglied darf eine Gruppenaufgabe erledigen
--  4. Lebensziele, allein oder gemeinsam, Aufgaben können darauf einzahlen
--  5. Danke, Nachrichten aus der Gruppe (Push)
--  6. Einladungslink, Mitglied entfernen, Code erneuern, freiwilliger Vergleich aktiver Tage
--  7. Wochenrückblick, allein und gemeinsam
--  8. Eigene Routinen anlegen und bearbeiten
--  9. Konto löschen, Export, Nutzungsauswertung
--
-- Voraussetzung: 20261224000001 ist eingespielt.

-- ---------------------------------------------------------------------------
-- 1. + 2. Rhythmus und Verschieben
-- Intervall-Aufgaben tragen in due_date immer den nächsten Termin. Sie bleiben ab da offen, bis sie erledigt sind.
-- ---------------------------------------------------------------------------
alter table public.tasks
  add column if not exists interval_count smallint check (interval_count between 1 and 365),
  add column if not exists interval_unit text check (interval_unit in ('day', 'week', 'month')),
  -- true: X nach dem letzten Mal. false: fester Takt, z. B. immer am 1.
  add column if not exists interval_from_done boolean not null default true,
  -- Wunschtag im Monat, damit aus dem 31. nicht dauerhaft der 28. wird
  add column if not exists month_day smallint check (month_day between 1 and 31),
  -- Bis zu diesem Tag ausgeblendet
  add column if not exists snoozed_until date;

alter table public.tasks drop constraint if exists interval_complete;
alter table public.tasks add constraint interval_complete check (
  recurrence::text <> 'interval' or (interval_count is not null and interval_unit is not null and due_date is not null));

alter table public.task_completions
  add column if not exists prev_due date,
  add column if not exists next_due date;

create or replace function public._task_month_day()
returns trigger language plpgsql set search_path = public as $$
begin
  -- Nur wenn die Person selbst einen Termin setzt, nicht beim automatischen Weiterrücken
  if new.interval_unit = 'month' and new.due_date is not null
     and (tg_op = 'INSERT' or new.due_date is distinct from old.due_date or old.interval_unit is distinct from 'month')
     and (tg_op = 'INSERT' or current_user in ('authenticated', 'anon')) then
    new.month_day := extract(day from new.due_date)::smallint;
  end if;
  return new;
end $$;
drop trigger if exists tasks_month_day on public.tasks;
create trigger tasks_month_day before insert or update on public.tasks
  for each row execute function public._task_month_day();

create or replace function public._add_interval(p_from date, p_n integer, p_unit text, p_month_day integer default null)
returns date language sql immutable set search_path = public as $$
  select case p_unit
    when 'day' then p_from + p_n
    when 'week' then p_from + 7 * p_n
    else (
      select case when p_month_day is null then (p_from + make_interval(months => p_n))::date
        else m + least(p_month_day, extract(day from (m + interval '1 month' - interval '1 day'))::int) - 1 end
      from (select (date_trunc('month', p_from::timestamp) + make_interval(months => p_n))::date as m) x
    ) end
$$;

-- Nächster Termin nach einer Erledigung am Tag p_done
create or replace function public._next_due(t public.tasks, p_done date)
returns date language plpgsql stable set search_path = public as $$
declare d date := t.due_date;
begin
  if t.interval_from_done then
    -- Nachgetragenes darf den Termin nie nach vorn ziehen
    return greatest(t.due_date, public._add_interval(p_done, t.interval_count, t.interval_unit));
  end if;
  loop
    d := public._add_interval(d, t.interval_count, t.interval_unit, t.month_day);
    exit when d > p_done;
  end loop;
  return d;
end $$;

-- Letzter geplanter Wochentag vor p_day
create or replace function public._last_slot(p_weekdays smallint[], p_day date)
returns date language sql immutable set search_path = public as $$
  select max(p_day - i) from generate_series(1, 6) i where extract(isodow from p_day - i)::smallint = any(p_weekdays)
$$;

-- Offene Aufgaben einer Person an einem Tag (gleiche Logik wie dueState in src/lib/schedule.ts)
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
$$;

-- ---------------------------------------------------------------------------
-- 4. Lebensziele
-- sum:   sammelt Beiträge (500 km laufen, 12 Bücher)
-- level: ein Stand, der steigen oder fallen darf (5 km in 25 Minuten)
-- ---------------------------------------------------------------------------
create table if not exists public.goals (
  id uuid primary key default gen_random_uuid(),
  created_by uuid not null references auth.users(id) on delete cascade,
  group_id uuid references public.groups(id) on delete cascade,
  category_id uuid references public.categories(id) on delete set null,
  title text not null check (char_length(title) between 1 and 80),
  kind text not null default 'sum' check (kind in ('sum', 'level')),
  unit text not null default '' check (char_length(unit) <= 16),
  start_value numeric not null default 0,
  target_value numeric not null,
  due_date date,
  achieved_at timestamptz,
  archived_at timestamptz,
  created_at timestamptz not null default now(),
  constraint goal_has_way check (target_value <> start_value),
  constraint goal_sum_up check (kind <> 'sum' or target_value > start_value),
  constraint goal_personal_or_group check (group_id is null or category_id is null)
);
create index if not exists goals_owner_idx on public.goals(created_by);
create index if not exists goals_group_idx on public.goals(group_id);

create table if not exists public.goal_entries (
  id uuid primary key default gen_random_uuid(),
  goal_id uuid not null references public.goals(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  completion_id uuid unique references public.task_completions(id) on delete cascade,
  value numeric not null check (value between -1e9 and 1e9),
  note text check (char_length(note) <= 200),
  entry_date date not null default current_date,
  created_at timestamptz not null default now()
);
create index if not exists goal_entries_goal_idx on public.goal_entries(goal_id, entry_date);
create index if not exists goal_entries_user_idx on public.goal_entries(user_id);

alter table public.tasks
  add column if not exists goal_id uuid references public.goals(id) on delete set null,
  add column if not exists goal_amount numeric not null default 1 check (goal_amount > 0 and goal_amount <= 1e6);
create index if not exists tasks_goal_idx on public.tasks(goal_id) where goal_id is not null;

create or replace function public._can_see_goal(p_goal uuid)
returns boolean language sql stable security definer set search_path = public as $$
  select exists (select 1 from goals g where g.id = p_goal and (
    (g.group_id is null and g.created_by = auth.uid()) or (g.group_id is not null and public.is_group_member(g.group_id))))
$$;

alter table public.goals enable row level security;
alter table public.goal_entries enable row level security;
drop policy if exists goals_select on public.goals;
drop policy if exists goals_insert on public.goals;
drop policy if exists goals_update on public.goals;
drop policy if exists goals_delete on public.goals;
create policy goals_select on public.goals for select using (
  (group_id is null and created_by = auth.uid()) or (group_id is not null and public.is_group_member(group_id)));
create policy goals_insert on public.goals for insert with check (
  created_by = auth.uid() and achieved_at is null
  and (group_id is null or public.is_group_member(group_id))
  and (category_id is null or exists (select 1 from public.categories c where c.id = category_id and c.user_id = auth.uid())));
create policy goals_update on public.goals for update using (
  (group_id is null and created_by = auth.uid()) or (group_id is not null and public.is_group_member(group_id))
) with check (
  ((group_id is null and created_by = auth.uid()) or (group_id is not null and public.is_group_member(group_id)))
  and (category_id is null or exists (select 1 from public.categories c where c.id = category_id and c.user_id = auth.uid())));
-- Gemeinsame Ziele werden archiviert, nicht gelöscht
create policy goals_delete on public.goals for delete using (group_id is null and created_by = auth.uid());

drop policy if exists goal_entries_select on public.goal_entries;
drop policy if exists goal_entries_insert on public.goal_entries;
drop policy if exists goal_entries_delete on public.goal_entries;
create policy goal_entries_select on public.goal_entries for select using (public._can_see_goal(goal_id));
create policy goal_entries_insert on public.goal_entries for insert with check (
  user_id = auth.uid() and completion_id is null and public._can_see_goal(goal_id));
create policy goal_entries_delete on public.goal_entries for delete using (user_id = auth.uid() and completion_id is null);

create or replace function public._guard_goal()
returns trigger language plpgsql set search_path = public as $$
begin
  if current_user in ('authenticated', 'anon') and (
    new.created_by is distinct from old.created_by or new.group_id is distinct from old.group_id
    or new.kind is distinct from old.kind or new.achieved_at is distinct from old.achieved_at) then
    raise exception 'not allowed';
  end if;
  return new;
end $$;
drop trigger if exists goals_guard on public.goals;
create trigger goals_guard before update on public.goals for each row execute function public._guard_goal();

create or replace function public._goal_current(p_goal uuid)
returns numeric language sql stable security definer set search_path = public as $$
  select case g.kind
    when 'sum' then g.start_value + coalesce((select sum(e.value) from goal_entries e where e.goal_id = g.id), 0)
    else coalesce((select e.value from goal_entries e where e.goal_id = g.id order by e.entry_date desc, e.created_at desc limit 1), g.start_value)
  end from goals g where g.id = p_goal
$$;

create or replace function public._goal_refresh(p_goal uuid)
returns void language plpgsql security definer set search_path = public as $$
declare g public.goals; cur numeric; hit boolean;
begin
  select * into g from goals where id = p_goal for update;
  if g.id is null then return; end if;
  cur := public._goal_current(p_goal);
  hit := case when g.target_value > g.start_value then cur >= g.target_value else cur <= g.target_value end;
  if hit and g.achieved_at is null then
    update goals set achieved_at = now() where id = p_goal;
    if g.group_id is not null then
      perform public._notify(m.user_id, 'goal', g.group_id, auth.uid(), g.id, g.title, '/ziele/' || g.id)
        from group_members m where m.group_id = g.group_id and m.user_id is distinct from auth.uid();
    end if;
  elsif not hit and g.achieved_at is not null then
    update goals set achieved_at = null where id = p_goal;
  end if;
end $$;

create or replace function public._goal_entries_changed()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  perform public._goal_refresh(coalesce(new.goal_id, old.goal_id));
  return null;
end $$;
drop trigger if exists goal_entries_changed on public.goal_entries;
create trigger goal_entries_changed after insert or delete on public.goal_entries
  for each row execute function public._goal_entries_changed();

create or replace function public._goal_target_changed()
returns trigger language plpgsql security definer set search_path = public as $$
begin perform public._goal_refresh(new.id); return null; end $$;
drop trigger if exists goals_target_changed on public.goals;
create trigger goals_target_changed after update of target_value, start_value on public.goals
  for each row execute function public._goal_target_changed();

-- Eine Aufgabe zahlt nur auf ein passendes Ziel ein
create or replace function public._check_task_goal()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  if new.goal_id is not null and not exists (
    select 1 from goals g where g.id = new.goal_id and g.kind = 'sum' and (
      (g.group_id is null and new.group_id is null and g.created_by = new.created_by) or g.group_id = new.group_id)
  ) then raise exception 'goal not allowed'; end if;
  return new;
end $$;
drop trigger if exists tasks_goal_check on public.tasks;
create trigger tasks_goal_check before insert or update of goal_id, group_id on public.tasks
  for each row execute function public._check_task_goal();

-- Meine Ziele mit Stand, Bestwert, Beiträgen und den letzten Einträgen
create or replace function public.get_goals()
returns jsonb language plpgsql stable security definer set search_path = public as $$
declare uid uuid := auth.uid();
begin
  if uid is null then raise exception 'not authenticated'; end if;
  return coalesce((
    select jsonb_agg(to_jsonb(g) || jsonb_build_object(
      'current', public._goal_current(g.id),
      'best', case when g.kind = 'level' then (
        select case when g.target_value > g.start_value then max(e.value) else min(e.value) end from goal_entries e where e.goal_id = g.id) end,
      'by_user', coalesce((select jsonb_agg(jsonb_build_object('user_id', x.user_id, 'value', x.v))
        from (select e.user_id, sum(e.value) v from goal_entries e where e.goal_id = g.id group by 1) x), '[]'::jsonb),
      'entries', coalesce((select jsonb_agg(to_jsonb(e) order by e.entry_date desc, e.created_at desc)
        from (select * from goal_entries where goal_id = g.id order by entry_date desc, created_at desc limit 60) e), '[]'::jsonb)
    ) order by (g.achieved_at is not null), g.due_date nulls last, g.created_at)
    from goals g
    where g.archived_at is null and (
      (g.group_id is null and g.created_by = uid)
      or exists (select 1 from group_members m where m.group_id = g.group_id and m.user_id = uid))
  ), '[]'::jsonb);
end $$;

-- ---------------------------------------------------------------------------
-- 5. Nachrichten aus der Gruppe
-- ---------------------------------------------------------------------------
alter table public.profiles
  add column if not exists group_push boolean not null default true,
  add column if not exists week_enabled boolean not null default true;

create table if not exists public.push_outbox (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  kind text not null check (kind in ('assigned', 'helped', 'thanks', 'joined', 'goal')),
  group_id uuid not null references public.groups(id) on delete cascade,
  actor_id uuid references auth.users(id) on delete cascade,
  ref_id uuid not null,
  subject text not null,
  url text not null,
  created_at timestamptz not null default now(),
  claimed_at timestamptz,
  unique (user_id, kind, ref_id)
);
create index if not exists push_outbox_open_idx on public.push_outbox(created_at) where claimed_at is null;
alter table public.push_outbox enable row level security;
revoke all on public.push_outbox from anon, authenticated;

create or replace function public._notify(p_user uuid, p_kind text, p_group uuid, p_actor uuid, p_ref uuid, p_subject text, p_url text)
returns void language sql security definer set search_path = public as $$
  insert into push_outbox (user_id, kind, group_id, actor_id, ref_id, subject, url)
  select p_user, p_kind, p_group, p_actor, p_ref, left(p_subject, 120), p_url
  where exists (select 1 from push_subscriptions s where s.user_id = p_user)
  on conflict do nothing
$$;

create or replace function public._task_assigned()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  if new.group_id is not null and new.assignee_id is not null and new.archived_at is null
     and auth.uid() is not null and new.assignee_id <> auth.uid()
     and (tg_op = 'INSERT' or new.assignee_id is distinct from old.assignee_id) then
    perform public._notify(new.assignee_id, 'assigned', new.group_id, auth.uid(), new.id, new.title, '/gruppen/' || new.group_id);
  end if;
  return null;
end $$;
drop trigger if exists tasks_assigned on public.tasks;
create trigger tasks_assigned after insert or update of assignee_id on public.tasks
  for each row execute function public._task_assigned();

create or replace function public._member_joined()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  perform public._notify(m.user_id, 'joined', new.group_id, new.user_id, new.user_id, g.name, '/gruppen/' || new.group_id)
    from group_members m join groups g on g.id = m.group_id
    where m.group_id = new.group_id and m.user_id <> new.user_id;
  return null;
end $$;
drop trigger if exists group_members_joined on public.group_members;
create trigger group_members_joined after insert on public.group_members
  for each row execute function public._member_joined();

-- Danke für eine Erledigung
create table if not exists public.thanks (
  completion_id uuid not null references public.task_completions(id) on delete cascade,
  from_user uuid not null references auth.users(id) on delete cascade,
  to_user uuid not null references auth.users(id) on delete cascade,
  group_id uuid not null references public.groups(id) on delete cascade,
  created_at timestamptz not null default now(),
  seen_at timestamptz,
  primary key (completion_id, from_user)
);
create index if not exists thanks_to_idx on public.thanks(to_user) where seen_at is null;
create index if not exists thanks_group_idx on public.thanks(group_id, created_at);
alter table public.thanks enable row level security;
drop policy if exists thanks_select on public.thanks;
create policy thanks_select on public.thanks for select using (public.is_group_member(group_id));
revoke insert, update, delete on public.thanks from anon, authenticated;

create or replace function public.toggle_thanks(p_completion uuid)
returns boolean language plpgsql security definer set search_path = public as $$
declare c public.task_completions; ttl text;
begin
  if auth.uid() is null then raise exception 'not authenticated'; end if;
  select * into c from task_completions where id = p_completion;
  if c.group_id is null or c.user_id = auth.uid() or not public.is_group_member(c.group_id) then raise exception 'not allowed'; end if;
  delete from thanks where completion_id = c.id and from_user = auth.uid();
  if found then
    delete from push_outbox where kind = 'thanks' and ref_id = c.id and actor_id = auth.uid() and claimed_at is null;
    return false;
  end if;
  insert into thanks (completion_id, from_user, to_user, group_id) values (c.id, auth.uid(), c.user_id, c.group_id);
  select title into ttl from tasks where id = c.task_id;
  perform public._notify(c.user_id, 'thanks', c.group_id, auth.uid(), c.id, ttl, '/gruppen/' || c.group_id);
  return true;
end $$;

-- Neue Danke an mich, für die Karte auf Heute
create or replace function public.get_new_thanks()
returns jsonb language sql stable security definer set search_path = public as $$
  select coalesce(jsonb_agg(jsonb_build_object('completion_id', h.completion_id, 'from_name', p.display_name,
      'task_title', t.title, 'group_id', h.group_id) order by h.created_at desc), '[]'::jsonb)
  from thanks h join task_completions c on c.id = h.completion_id join tasks t on t.id = c.task_id
    left join profiles p on p.id = h.from_user
  where h.to_user = auth.uid() and h.seen_at is null and h.created_at > now() - interval '7 days'
$$;
create or replace function public.mark_thanks_seen()
returns void language sql security definer set search_path = public as $$
  update thanks set seen_at = now() where to_user = auth.uid() and seen_at is null
$$;

-- Nach jeder Erledigung (Aufgabe oder Routine): Intervall weiterrücken, auf Ziel einzahlen, Einspringen melden
create or replace function public._before_completion()
returns trigger language plpgsql security definer set search_path = public as $$
declare t public.tasks;
begin
  select * into t from tasks where id = new.task_id for update;
  if t.recurrence::text = 'interval' then
    new.prev_due := t.due_date;
    new.next_due := public._next_due(t, new.completed_on);
    update tasks set due_date = new.next_due, snoozed_until = null where id = t.id;
  elsif t.snoozed_until is not null and t.snoozed_until <= new.completed_on then
    update tasks set snoozed_until = null where id = t.id;
  end if;
  return new;
end $$;
drop trigger if exists completions_before on public.task_completions;
create trigger completions_before before insert on public.task_completions
  for each row execute function public._before_completion();

create or replace function public._after_completion()
returns trigger language plpgsql security definer set search_path = public as $$
declare t public.tasks;
begin
  select * into t from tasks where id = new.task_id;
  if t.goal_id is not null and exists (select 1 from goals where id = t.goal_id and archived_at is null) then
    insert into goal_entries (goal_id, user_id, completion_id, value, entry_date)
    values (t.goal_id, new.user_id, new.id, t.goal_amount, new.completed_on);
  end if;
  if t.group_id is not null and t.assignee_id is not null and t.assignee_id <> new.user_id then
    perform public._notify(t.assignee_id, 'helped', t.group_id, new.user_id, new.id, t.title, '/gruppen/' || t.group_id);
  end if;
  return null;
end $$;
drop trigger if exists completions_after on public.task_completions;
create trigger completions_after after insert on public.task_completions
  for each row execute function public._after_completion();

-- ---------------------------------------------------------------------------
-- 3. Einspringen: Zuweisung sagt, wer dran ist, sperrt aber niemanden aus
-- ---------------------------------------------------------------------------
create or replace function public.complete_task(p_task_id uuid, p_date date default current_date)
returns public.task_completions language plpgsql security definer set search_path = public as $$
declare t public.tasks; c public.task_completions; cat uuid;
begin
  if auth.uid() is null then raise exception 'not authenticated'; end if;
  if p_date > current_date + 1 or p_date < current_date - 7 then raise exception 'date out of range'; end if;

  select * into t from public.tasks where id = p_task_id and archived_at is null for update;
  if t.id is null then raise exception 'task not found'; end if;

  if t.group_id is null then
    if t.created_by <> auth.uid() then raise exception 'not allowed'; end if;
    cat := t.category_id;
  else
    if not public.is_group_member(t.group_id) then raise exception 'not allowed'; end if;
    select category_id into cat from public.group_members where group_id = t.group_id and user_id = auth.uid();
  end if;

  -- Einmalige Aufgaben können insgesamt nur einmal erledigt werden
  if t.recurrence = 'none' and exists (select 1 from public.task_completions where task_id = t.id) then
    raise exception 'already completed';
  end if;

  insert into public.task_completions (task_id, user_id, group_id, category_id, completed_on, xp)
  values (t.id, auth.uid(), t.group_id, cat, p_date, public.xp_for(t.difficulty))
  returning * into c;
  return c;
exception when unique_violation then
  raise exception 'already completed';
end $$;

create or replace function public.uncomplete_task(p_task_id uuid, p_date date default current_date)
returns void language plpgsql security definer set search_path = public as $$
declare c public.task_completions;
begin
  delete from public.task_completions
   where task_id = p_task_id and completed_on = p_date and user_id = auth.uid() returning * into c;
  if c.id is null then return; end if;
  -- Termin zurücksetzen, außer er wurde seitdem geändert
  if c.prev_due is not null then
    update public.tasks set due_date = c.prev_due where id = c.task_id and due_date = c.next_due;
  end if;
  delete from public.push_outbox where kind in ('helped', 'thanks') and ref_id = c.id and claimed_at is null;
end $$;

-- ---------------------------------------------------------------------------
-- 6. Einladen und Gruppe verwalten
-- ---------------------------------------------------------------------------
-- Vorschau für den Einladungslink. Zählt Fehlversuche wie join_group.
create or replace function public.peek_invite(p_code text)
returns jsonb language plpgsql security definer set search_path = public as $$
declare g public.groups;
begin
  if auth.uid() is null then raise exception 'not authenticated'; end if;
  if (select count(*) from join_attempts where user_id = auth.uid() and at > now() - interval '1 hour') >= 10 then
    raise exception 'too many attempts';
  end if;
  select * into g from groups where invite_code = upper(regexp_replace(coalesce(p_code, ''), '\s', '', 'g'));
  if g.id is null then
    insert into join_attempts (user_id) values (auth.uid());
    return null;
  end if;
  return jsonb_build_object('group_id', g.id, 'name', g.name, 'kind', g.kind,
    'member', exists (select 1 from group_members where group_id = g.id and user_id = auth.uid()),
    'names', coalesce((select jsonb_agg(p.display_name order by m.joined_at) from group_members m join profiles p on p.id = m.user_id where m.group_id = g.id), '[]'::jsonb));
end $$;

create or replace function public.rotate_invite_code(p_group uuid)
returns text language plpgsql security definer set search_path = public as $$
declare code text;
begin
  update groups set invite_code = upper(substr(md5(gen_random_uuid()::text), 1, 8))
   where id = p_group and created_by = auth.uid() and public.is_group_member(p_group) returning invite_code into code;
  if code is null then raise exception 'not allowed'; end if;
  return code;
end $$;

create or replace function public.remove_member(p_group uuid, p_user uuid)
returns void language plpgsql security definer set search_path = public as $$
begin
  if p_user = auth.uid() or not exists (select 1 from groups where id = p_group and created_by = auth.uid()) or not public.is_group_member(p_group) then
    raise exception 'not allowed';
  end if;
  delete from group_members where group_id = p_group and user_id = p_user;
  -- Der alte Code soll nicht zurückführen
  perform public.rotate_invite_code(p_group);
end $$;

-- Freiwilliger Vergleich: aktive Tage der letzten 4 Wochen, nur unter denen, die mitmachen
alter table public.group_members add column if not exists league boolean not null default false;
create or replace function public.set_league(p_group uuid, p_on boolean)
returns void language sql security definer set search_path = public as $$
  update group_members set league = p_on where group_id = p_group and user_id = auth.uid()
$$;
create or replace function public.get_league(p_group uuid, p_today date default current_date)
returns jsonb language plpgsql stable security definer set search_path = public as $$
begin
  if not exists (select 1 from group_members where group_id = p_group and user_id = auth.uid() and league) then return '[]'::jsonb; end if;
  return coalesce((select jsonb_agg(jsonb_build_object('user_id', x.user_id, 'days', x.days) order by x.days desc, x.user_id)
    from (select m.user_id, (select count(distinct c.completed_on) from task_completions c
            where c.user_id = m.user_id and c.completed_on > p_today - 28 and c.completed_on <= p_today) as days
          from group_members m where m.group_id = p_group and m.league) x), '[]'::jsonb);
end $$;

-- ---------------------------------------------------------------------------
-- 7. Wochenrückblick
-- group_id null: für mich allein (mit Notiz). Sonst: „Wie hat sich die Woche angefühlt?“ in der Gruppe.
-- ---------------------------------------------------------------------------
create table if not exists public.week_reviews (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  group_id uuid references public.groups(id) on delete cascade,
  week date not null check (extract(isodow from week) = 1),
  score smallint not null check (score between 1 and 5),
  note text check (char_length(note) <= 500),
  created_at timestamptz not null default now()
);
create unique index if not exists week_reviews_solo_uniq on public.week_reviews(user_id, week) where group_id is null;
create unique index if not exists week_reviews_group_uniq on public.week_reviews(user_id, group_id, week) where group_id is not null;
create index if not exists week_reviews_group_idx on public.week_reviews(group_id, week) where group_id is not null;
alter table public.week_reviews enable row level security;
drop policy if exists week_reviews_select on public.week_reviews;
create policy week_reviews_select on public.week_reviews for select using (user_id = auth.uid());
revoke insert, update, delete on public.week_reviews from anon, authenticated;

create or replace function public.save_week_review(p_week date, p_score integer, p_group uuid default null, p_note text default null)
returns void language plpgsql security definer set search_path = public as $$
begin
  if auth.uid() is null then raise exception 'not authenticated'; end if;
  if p_week > current_date + 1 or p_week < current_date - 14 then raise exception 'date out of range'; end if;
  if p_group is null then
    insert into week_reviews (user_id, week, score, note) values (auth.uid(), p_week, p_score, nullif(trim(p_note), ''))
    on conflict (user_id, week) where group_id is null do update set score = excluded.score, note = excluded.note;
  else
    if not public.is_group_member(p_group) then raise exception 'not allowed'; end if;
    -- Einmal beantwortet bleibt es dabei, sonst würde man sich an den anderen ausrichten
    insert into week_reviews (user_id, group_id, week, score) values (auth.uid(), p_group, p_week, p_score)
    on conflict do nothing;
  end if;
end $$;

-- Antworten der anderen gibt es erst nach der eigenen
create or replace function public.get_group_review(p_group uuid, p_week date)
returns jsonb language plpgsql stable security definer set search_path = public as $$
declare mine integer;
begin
  if not public.is_group_member(p_group) then raise exception 'not allowed'; end if;
  select score into mine from week_reviews where user_id = auth.uid() and group_id = p_group and week = p_week;
  return jsonb_build_object('mine', mine,
    'others', case when mine is null then '[]'::jsonb else coalesce((
      select jsonb_agg(jsonb_build_object('user_id', r.user_id, 'score', r.score)) from week_reviews r
        join group_members m on m.group_id = r.group_id and m.user_id = r.user_id
        where r.group_id = p_group and r.week = p_week and r.user_id <> auth.uid()), '[]'::jsonb) end);
end $$;

-- ---------------------------------------------------------------------------
-- Erinnerungen: dazu der Rückblick am Sonntagabend und die Nachrichten aus der Gruppe
-- ---------------------------------------------------------------------------
alter table public.reminder_log drop constraint if exists reminder_log_kind_check;
alter table public.reminder_log add constraint reminder_log_kind_check check (kind in ('morning', 'evening', 'week'));

create or replace function public.claim_due_reminders()
returns table (user_id uuid, kind text, open_count integer, display_name text)
language plpgsql security definer set search_path = public as $$
#variable_conflict use_column
begin
  return query
  with candidates as (
    select p.id, p.display_name, (now() at time zone p.timezone) as local_now,
           p.reminder_time, p.evening_enabled, p.evening_time, p.week_enabled
    from public.profiles p
    where p.reminder_enabled
      and exists (select 1 from public.push_subscriptions s where s.user_id = p.id)
  ),
  due as (
    select c.id, c.display_name, 'morning'::text as kind, c.local_now::date as day
    from candidates c
    where (c.local_now::time - c.reminder_time) >= interval '0' and (c.local_now::time - c.reminder_time) < interval '2 hours'
    union all
    select c.id, c.display_name, 'evening', c.local_now::date
    from candidates c
    where c.evening_enabled
      and (c.local_now::time - c.evening_time) >= interval '0' and (c.local_now::time - c.evening_time) < interval '2 hours'
      and not exists (select 1 from public.task_completions tc where tc.user_id = c.id and tc.completed_on = c.local_now::date)
      and public._open_tasks_on(c.id, c.local_now::date) > 0
    union all
    -- Sonntag ab 18 Uhr, nur wenn es etwas zum Zurückschauen gibt
    select c.id, c.display_name, 'week', c.local_now::date
    from candidates c
    where c.week_enabled and extract(isodow from c.local_now) = 7
      and c.local_now::time >= time '18:00' and c.local_now::time < time '20:00'
      and exists (select 1 from public.task_completions tc where tc.user_id = c.id and tc.completed_on > c.local_now::date - 7)
  ),
  claimed as (
    insert into public.reminder_log (user_id, kind, sent_on)
    select d.id, d.kind, d.day from due d
    on conflict do nothing
    returning reminder_log.user_id, reminder_log.kind, reminder_log.sent_on
  )
  select cl.user_id, cl.kind, public._open_tasks_on(cl.user_id, cl.sent_on), d.display_name
  from claimed cl join due d on d.id = cl.user_id and d.kind = cl.kind;
end $$;

-- Offene Gruppen-Nachrichten abholen: gebündelt je Person, Art und Gruppe, nur zwischen 8 und 21 Uhr Ortszeit
create or replace function public.claim_push_outbox()
returns table (ids uuid[], user_id uuid, title text, body text, url text, tag text)
language plpgsql security definer set search_path = public as $$
#variable_conflict use_column
begin
  delete from push_outbox o where o.created_at < now() - interval '24 hours';
  -- Überholtes nicht mehr melden
  delete from push_outbox o where o.claimed_at is null and o.kind = 'assigned' and not exists (
    select 1 from tasks t where t.id = o.ref_id and t.archived_at is null and t.assignee_id = o.user_id
      and not (t.recurrence = 'none' and exists (select 1 from task_completions c where c.task_id = t.id)));
  return query
  with ready as (
    update push_outbox o set claimed_at = now()
    from profiles p
    where p.id = o.user_id and o.claimed_at is null and p.reminder_enabled and p.group_push
      and (now() at time zone p.timezone)::time between time '08:00' and time '21:00'
      and exists (select 1 from push_subscriptions s where s.user_id = o.user_id)
      and exists (select 1 from group_members m where m.group_id = o.group_id and m.user_id = o.user_id)
    returning o.*
  ),
  bundled as (
    select array_agg(r.id) as ids, r.user_id, r.kind, r.group_id, count(*)::int as n,
      (array_agg(r.subject order by r.created_at desc))[1] as subject,
      (array_agg(r.url order by r.created_at desc))[1] as url,
      (array_agg(coalesce(a.display_name, 'Jemand') order by r.created_at desc))[1] as actor,
      count(distinct r.actor_id)::int as actors
    from ready r left join profiles a on a.id = r.actor_id
    group by r.user_id, r.kind, r.group_id
  )
  select b.ids, b.user_id,
    case b.kind
      when 'assigned' then case when b.n = 1 then 'Neu für dich: ' || b.subject else b.n || ' neue Aufgaben für dich' end
      when 'helped' then case when b.actors = 1 then b.actor || ' hat dir etwas abgenommen' else 'Dir wurde etwas abgenommen' end
      when 'thanks' then case when b.actors = 1 then b.actor || ' sagt Danke' else 'Danke von ' || b.actors || ' Menschen' end
      when 'joined' then case when b.n = 1 then b.actor || ' ist jetzt dabei' else b.n || ' Menschen sind jetzt dabei' end
      else 'Gemeinsam geschafft' end,
    case b.kind
      when 'assigned' then case when b.actors = 1 then b.actor || ' · ' else '' end || g.name
      when 'joined' then g.name
      when 'goal' then b.subject
      else case when b.n = 1 then b.subject else b.subject || ' und ' || (b.n - 1) || ' weitere' end end,
    b.url, 'done-' || b.kind || '-' || b.group_id
  from bundled b join groups g on g.id = b.group_id;
end $$;

create or replace function public.release_push_outbox(p_ids uuid[])
returns void language sql security definer set search_path = public as $$
  update push_outbox set claimed_at = null where id = any(p_ids)
$$;

-- ---------------------------------------------------------------------------
-- 8. Eigene Routinen
-- p_steps: [{ "title": "…", "instruction": "…", "duration_sec": 60 }, …]
-- ---------------------------------------------------------------------------
create or replace function public.save_routine(
  p_id uuid, p_title text, p_steps jsonb, p_category_id uuid default null,
  p_recurrence public.recurrence default 'daily', p_weekdays smallint[] default '{}')
returns uuid language plpgsql security definer set search_path = public as $$
declare rid uuid := p_id; n integer := coalesce(jsonb_array_length(p_steps), 0);
begin
  if auth.uid() is null then raise exception 'not authenticated'; end if;
  if n < 1 or n > 20 then raise exception 'routine needs 1 to 20 steps'; end if;
  if rid is null then
    if not exists (select 1 from categories where id = p_category_id and user_id = auth.uid()) then raise exception 'not allowed'; end if;
    insert into routines (created_by, title) values (auth.uid(), trim(p_title)) returning id into rid;
    insert into tasks (created_by, category_id, title, difficulty, recurrence, weekdays, routine_id)
    values (auth.uid(), p_category_id, trim(p_title), 'medium', p_recurrence,
            case when p_recurrence = 'weekly' then p_weekdays else '{}' end, rid);
  else
    update routines set title = trim(p_title) where id = rid and created_by = auth.uid();
    if not found then raise exception 'not allowed'; end if;
    update tasks set title = trim(p_title) where routine_id = rid;
    delete from routine_steps where routine_id = rid;
  end if;
  insert into routine_steps (routine_id, title, instruction, duration_sec, sort_order)
  select rid, trim(s.v->>'title'), nullif(trim(s.v->>'instruction'), ''), nullif(s.v->>'duration_sec', '')::int, s.i
  from jsonb_array_elements(p_steps) with ordinality s(v, i);
  return rid;
end $$;

-- ---------------------------------------------------------------------------
-- 9. Konto löschen, Export, Auswertung
-- ---------------------------------------------------------------------------
-- Gemeinsame Ziele bleiben für die anderen bestehen
create or replace function public._goals_heir()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  update goals g set created_by = coalesce(
      (select m.user_id from group_members m where m.group_id = g.group_id and m.user_id <> old.user_id order by m.joined_at limit 1), g.created_by)
   where g.group_id = old.group_id and g.created_by = old.user_id;
  return null;
end $$;
drop trigger if exists group_members_goals_heir on public.group_members;
create trigger group_members_goals_heir after delete on public.group_members
  for each row execute function public._goals_heir();

create or replace function public.export_my_data()
returns jsonb language sql stable security definer set search_path = public as $$
  select jsonb_build_object(
    'exportiert_am', now(),
    'konto', (select jsonb_build_object('id', u.id, 'email', u.email, 'erstellt', u.created_at, 'letzte_anmeldung', u.last_sign_in_at)
              from auth.users u where u.id = auth.uid()),
    'profil', (select to_jsonb(p) from public.profiles p where p.id = auth.uid()),
    'lebensbereiche', coalesce((select jsonb_agg(to_jsonb(c)) from public.categories c where c.user_id = auth.uid()), '[]'),
    'aufgaben', coalesce((select jsonb_agg(to_jsonb(t)) from public.tasks t where t.created_by = auth.uid()), '[]'),
    'erledigungen', coalesce((select jsonb_agg(to_jsonb(x) order by x.completed_on) from public.task_completions x where x.user_id = auth.uid()), '[]'),
    'gruppen', coalesce((select jsonb_agg(jsonb_build_object('gruppe', g.name, 'rolle', m.role, 'beigetreten', m.joined_at, 'xp_bereich', m.category_id, 'vergleich', m.league))
                from public.group_members m join public.groups g on g.id = m.group_id where m.user_id = auth.uid()), '[]'),
    'routinen', coalesce((select jsonb_agg(to_jsonb(r)) from public.routines r where r.created_by = auth.uid()), '[]'),
    'routinen_schritte', coalesce((select jsonb_agg(to_jsonb(st)) from public.routine_steps st
                join public.routines r on r.id = st.routine_id where r.created_by = auth.uid()), '[]'),
    'routinen_durchlaeufe', coalesce((select jsonb_agg(to_jsonb(r)) from public.routine_runs r where r.user_id = auth.uid()), '[]'),
    'etappenziele', coalesce((select jsonb_agg(to_jsonb(m)) from public.user_milestones m where m.user_id = auth.uid()), '[]'),
    'lebensrad_einschaetzungen', coalesce((select jsonb_agg(to_jsonb(l)) from public.life_ratings l where l.user_id = auth.uid()), '[]'),
    'bereichs_haken', coalesce((select jsonb_agg(to_jsonb(a)) from public.area_criteria_checks a where a.user_id = auth.uid()), '[]'),
    'bereichs_stufen', coalesce((select jsonb_agg(to_jsonb(a)) from public.area_levels a where a.user_id = auth.uid()), '[]'),
    'wochenziel_verlauf', coalesce((select jsonb_agg(to_jsonb(h)) from public.area_target_history h
                join public.categories c on c.id = h.category_id where c.user_id = auth.uid()), '[]'),
    'ziele', coalesce((select jsonb_agg(to_jsonb(g)) from public.goals g where g.created_by = auth.uid()), '[]'),
    'ziel_eintraege', coalesce((select jsonb_agg(to_jsonb(e)) from public.goal_entries e where e.user_id = auth.uid()), '[]'),
    'wochenrueckblicke', coalesce((select jsonb_agg(to_jsonb(w)) from public.week_reviews w where w.user_id = auth.uid()), '[]'),
    'danke', coalesce((select jsonb_agg(to_jsonb(d)) from public.thanks d where d.from_user = auth.uid() or d.to_user = auth.uid()), '[]'),
    'erinnerungs_protokoll', coalesce((select jsonb_agg(to_jsonb(l)) from public.reminder_log l where l.user_id = auth.uid()), '[]'),
    'push_geraete', coalesce((select jsonb_agg(jsonb_build_object('user_agent', s.user_agent, 'seit', s.created_at))
                from public.push_subscriptions s where s.user_id = auth.uid()), '[]')
  )
$$;

-- Kommen Menschen wieder? Nur Summen, nur im SQL-Editor: select * from usage_report();
create or replace function public.usage_report()
returns table (woche date, aktive_menschen integer, neue_konten integer, aktive_gruppen integer, gruppen_mit_zwei_aktiven integer, erledigt integer)
language sql stable security definer set search_path = public as $$
  with w as (select (date_trunc('week', current_date) - make_interval(weeks => i))::date as wk from generate_series(0, 11) i)
  select w.wk,
    (select count(distinct user_id)::int from task_completions c where c.completed_on >= w.wk and c.completed_on < w.wk + 7),
    (select count(*)::int from profiles p where p.created_at::date >= w.wk and p.created_at::date < w.wk + 7),
    (select count(distinct group_id)::int from task_completions c where c.completed_on >= w.wk and c.completed_on < w.wk + 7),
    (select count(*)::int from (select group_id from task_completions c where group_id is not null and c.completed_on >= w.wk and c.completed_on < w.wk + 7
       group by group_id having count(distinct user_id) >= 2) x),
    (select count(*)::int from task_completions c where c.completed_on >= w.wk and c.completed_on < w.wk + 7)
  from w order by w.wk desc
$$;

-- ---------------------------------------------------------------------------
-- Rechte
-- ---------------------------------------------------------------------------
do $$ declare f text; begin
  -- Intern
  foreach f in array array[
    '_task_month_day()', '_add_interval(date, integer, text, integer)', '_next_due(public.tasks, date)', '_last_slot(smallint[], date)',
    '_open_tasks_on(uuid, date)', '_guard_goal()', '_goal_current(uuid)', '_goal_refresh(uuid)', '_goal_entries_changed()', '_goal_target_changed()',
    '_check_task_goal()', '_notify(uuid, text, uuid, uuid, uuid, text, text)', '_task_assigned()', '_member_joined()', '_before_completion()',
    '_after_completion()', '_goals_heir()', 'claim_due_reminders()', 'claim_push_outbox()', 'release_push_outbox(uuid[])', 'usage_report()'
  ] loop execute format('revoke all on function public.%s from public, anon, authenticated', f); end loop;
  -- Für angemeldete Menschen (_can_see_goal wird in den Policies gebraucht)
  foreach f in array array[
    '_can_see_goal(uuid)', 'get_goals()', 'toggle_thanks(uuid)', 'get_new_thanks()', 'mark_thanks_seen()', 'complete_task(uuid, date)',
    'uncomplete_task(uuid, date)', 'peek_invite(text)', 'rotate_invite_code(uuid)', 'remove_member(uuid, uuid)', 'set_league(uuid, boolean)',
    'get_league(uuid, date)', 'save_week_review(date, integer, uuid, text)', 'get_group_review(uuid, date)', 'export_my_data()',
    'save_routine(uuid, text, jsonb, uuid, public.recurrence, smallint[])'
  ] loop
    execute format('revoke all on function public.%s from public, anon', f);
    execute format('grant execute on function public.%s to authenticated', f);
  end loop;
  if exists (select 1 from pg_roles where rolname = 'service_role') then
    grant execute on function public.claim_due_reminders(), public.claim_push_outbox(), public.release_push_outbox(uuid[]) to service_role;
  end if;
end $$;

-- Gruppen-Nachrichten sollen nicht 15 Minuten warten: Versand alle 5 Minuten
do $$ begin
  if exists (select 1 from pg_extension where extname = 'pg_cron') then
    perform cron.alter_job(jobid, schedule => '*/5 * * * *') from cron.job where jobname = 'done-reminders';
  end if;
end $$;
