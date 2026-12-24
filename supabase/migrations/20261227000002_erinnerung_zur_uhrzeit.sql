-- v1.3: Erinnerung zur geplanten Uhrzeit
--
-- claim_due_slots() liefert, was gerade dran ist, gebündelt je Person und Uhrzeit, und merkt es sich vorher (keine Doppelten).
-- Der Versand läuft alle 5 Minuten: Uhrzeiten auf dem 5-Minuten-Raster kommen pünktlich, alle anderen höchstens 3 Minuten daneben.
-- Reihenfolge: diese Migration, dann die Edge Function send-reminders, dann die App.

alter table public.profiles add column if not exists slot_push boolean not null default true;
alter table public.task_slots add column if not exists updated_at timestamptz not null default now();

create or replace function public._touch_task_slot()
returns trigger language plpgsql set search_path = public as $$
begin new.updated_at := now(); return new; end $$;
drop trigger if exists task_slots_touch on public.task_slots;
create trigger task_slots_touch before update on public.task_slots for each row execute function public._touch_task_slot();

-- Schon erinnert: wird eine Aufgabe auf später gezogen, gilt sie als neu. Nach zwei Tagen gelöscht.
create table if not exists public.slot_reminders (
  user_id uuid not null references public.profiles(id) on delete cascade,
  task_id uuid not null references public.tasks(id) on delete cascade,
  day date not null,
  start_min smallint not null,
  primary key (user_id, task_id, day, start_min)
);
create index if not exists slot_reminders_task on public.slot_reminders (task_id);
alter table public.slot_reminders enable row level security;
revoke all on public.slot_reminders from anon, authenticated;

-- Eine Regel für „an diesem Tag offen“: für die Zahl in der Morgen-Erinnerung und für die Uhrzeiten
create or replace function public._open_task_ids_on(p_uid uuid, p_day date)
returns setof uuid language sql stable security definer set search_path = public as $$
  select t.id from public.tasks t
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
create or replace function public._open_tasks_on(p_uid uuid, p_day date)
returns integer language sql stable security definer set search_path = public as $$
  select count(*)::int from public._open_task_ids_on(p_uid, p_day)
$$;

create or replace function public.claim_due_slots()
returns table (user_id uuid, task_ids uuid[], day date, start_min smallint, title text, body text, url text, tag text)
language plpgsql security definer set search_path = public as $$
#variable_conflict use_column
begin
  delete from slot_reminders r where r.day < current_date - 2;
  return query
  with people as (
    -- Zwei Minuten voraus: 14:02 kommt lieber um 14:00 als um 14:05
    select p.id, p.timezone, (now() at time zone p.timezone) + interval '2 minutes' as local_now
    from profiles p
    where p.reminder_enabled and p.slot_push and exists (select 1 from push_subscriptions s where s.user_id = p.id)
  ),
  slots as (
    -- Ein einzelner Tag geht vor „jedes Mal“, auch wenn er „ohne Uhrzeit“ sagt
    select distinct on (pe.id, s.task_id) pe.id as uid, s.task_id, pe.local_now::date as day, s.start_min, s.updated_at, pe.timezone,
      extract(hour from pe.local_now)::int * 60 + extract(minute from pe.local_now)::int as now_min
    from people pe
    join task_slots s on s.user_id = pe.id and (s.day = pe.local_now::date or s.day is null)
    join tasks t on t.id = s.task_id and (s.day is not null or t.recurrence <> 'none')
    order by pe.id, s.task_id, s.day nulls last
  ),
  due as (
    select sl.* from slots sl
    where sl.start_min <= sl.now_min and sl.start_min > sl.now_min - 30
      -- Rückwirkend Eingetragenes braucht keine Erinnerung
      and sl.updated_at < (sl.day + make_interval(mins => sl.start_min::int)) at time zone sl.timezone
      and sl.task_id in (select public._open_task_ids_on(sl.uid, sl.day))
  ),
  claimed as (
    insert into slot_reminders (user_id, task_id, day, start_min)
    select d.uid, d.task_id, d.day, d.start_min from due d
    on conflict do nothing
    returning slot_reminders.user_id, slot_reminders.task_id, slot_reminders.day, slot_reminders.start_min
  )
  select c.user_id, array_agg(c.task_id order by t.created_at), c.day, c.start_min,
    case when count(*) = 1 then min(t.title) else count(*) || ' Sachen um ' || x.clock end,
    case when count(*) = 1 then 'Geplant für ' || x.clock || ' Uhr' else left(string_agg(t.title, ', ' order by t.created_at), 200) end,
    case when count(*) = 1 and min(t.routine_id::text) is not null then '/spielen/' || min(t.routine_id::text) else '/planen' end,
    'done-slot-' || c.day || '-' || c.start_min
  from claimed c join tasks t on t.id = c.task_id
  cross join lateral (select to_char(make_interval(mins => c.start_min::int), 'HH24:MI') as clock) x
  group by c.user_id, c.day, c.start_min, x.clock;
end $$;

-- Nicht zugestellt: der nächste Lauf versucht es noch einmal
create or replace function public.release_due_slot(p_user uuid, p_tasks uuid[], p_day date, p_start integer)
returns void language sql security definer set search_path = public as $$
  delete from slot_reminders where user_id = p_user and task_id = any(p_tasks) and day = p_day and start_min = p_start
$$;

revoke execute on function public._touch_task_slot(), public._open_task_ids_on(uuid, date), public._open_tasks_on(uuid, date),
  public.claim_due_slots(), public.release_due_slot(uuid, uuid[], date, integer) from public, anon, authenticated;
do $$ begin
  if exists (select 1 from pg_roles where rolname = 'service_role') then
    grant execute on function public.claim_due_slots(), public.release_due_slot(uuid, uuid[], date, integer) to service_role;
  end if;
end $$;
