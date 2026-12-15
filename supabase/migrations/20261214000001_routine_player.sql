-- Done v0.5: Routinen mit Schritten, Routinen-Player, Pakete auch für Gruppen
-- Prinzip bleibt: XP entsteht nur serverseitig. Eine Routine ist eine Aufgabe (tasks.routine_id),
-- ihr Durchlauf erzeugt eine normale Erledigung. So zählen Serie, Statistik und Lebensrad automatisch mit.

-- ---------------------------------------------------------------------------
-- Vorlagen: Routinen (Schritte für den Player) und Pakete (Aufgaben-Sets)
-- ---------------------------------------------------------------------------
alter table public.routine_templates
  add column if not exists kind text not null default 'pack' check (kind in ('routine', 'pack')),
  add column if not exists goal text,
  add column if not exists recurrence public.recurrence not null default 'daily',
  add column if not exists weekdays smallint[] not null default '{}',
  add column if not exists difficulty public.difficulty not null default 'medium',
  add column if not exists duration_min integer;

alter table public.routine_template_items
  add column if not exists instruction text check (char_length(instruction) <= 300),
  add column if not exists duration_sec integer check (duration_sec is null or duration_sec between 1 and 7200);

-- ---------------------------------------------------------------------------
-- Eigene Routinen
-- ---------------------------------------------------------------------------
create table public.routines (
  id uuid primary key default gen_random_uuid(),
  created_by uuid not null references auth.users(id) on delete cascade,
  template_id uuid references public.routine_templates(id) on delete set null,
  title text not null check (char_length(title) between 1 and 80),
  description text check (char_length(description) <= 300),
  icon text not null default 'sparkles',
  created_at timestamptz not null default now()
);
create index routines_owner_idx on public.routines(created_by);

create table public.routine_steps (
  id uuid primary key default gen_random_uuid(),
  routine_id uuid not null references public.routines(id) on delete cascade,
  title text not null check (char_length(title) between 1 and 80),
  instruction text check (char_length(instruction) <= 300),
  duration_sec integer check (duration_sec is null or duration_sec between 1 and 7200),
  sort_order integer not null default 0
);
create index routine_steps_routine_idx on public.routine_steps(routine_id, sort_order);

alter table public.tasks add column if not exists routine_id uuid references public.routines(id) on delete set null;
create unique index if not exists tasks_routine_uniq on public.tasks(routine_id) where routine_id is not null;

-- Durchläufe: für Dauer, Schritte und spätere Auswertungen
create table public.routine_runs (
  id uuid primary key default gen_random_uuid(),
  routine_id uuid not null references public.routines(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  completion_id uuid references public.task_completions(id) on delete set null,
  steps_done integer not null check (steps_done >= 0),
  steps_total integer not null check (steps_total > 0),
  duration_sec integer check (duration_sec between 0 and 86400),
  finished_on date not null,
  created_at timestamptz not null default now()
);
create index routine_runs_user_idx on public.routine_runs(user_id, finished_on);

alter table public.routines enable row level security;
alter table public.routine_steps enable row level security;
alter table public.routine_runs enable row level security;

create policy routines_select on public.routines for select using (created_by = auth.uid());
create policy routines_update on public.routines for update using (created_by = auth.uid()) with check (created_by = auth.uid());
create policy routines_delete on public.routines for delete using (created_by = auth.uid());

create policy routine_steps_select on public.routine_steps for select using (
  exists (select 1 from public.routines r where r.id = routine_id and r.created_by = auth.uid()));
create policy routine_steps_write on public.routine_steps for all using (
  exists (select 1 from public.routines r where r.id = routine_id and r.created_by = auth.uid())
) with check (
  exists (select 1 from public.routines r where r.id = routine_id and r.created_by = auth.uid()));

create policy routine_runs_select on public.routine_runs for select using (user_id = auth.uid());
-- Kein insert für Clients: nur über complete_routine()

-- Eine Aufgabe darf nur auf eine eigene Routine zeigen
create or replace function public._check_task_routine()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  if new.routine_id is not null and (
    new.group_id is not null or not exists (
      select 1 from public.routines r where r.id = new.routine_id and r.created_by = new.created_by)
  ) then
    raise exception 'routine not allowed';
  end if;
  return new;
end $$;
drop trigger if exists tasks_routine_check on public.tasks;
create trigger tasks_routine_check before insert or update of routine_id, group_id on public.tasks
  for each row execute function public._check_task_routine();

-- ---------------------------------------------------------------------------
-- Vorlage übernehmen
-- Routine: legt Routine + Schritte + eine wiederkehrende Aufgabe an (idempotent pro Vorlage)
-- Paket:   legt die Aufgaben an, für mich oder für eine Gruppe
-- ---------------------------------------------------------------------------
create or replace function public.adopt_template(p_template_id uuid, p_category_id uuid default null, p_group_id uuid default null)
returns jsonb language plpgsql security definer set search_path = public as $$
declare tpl public.routine_templates; rid uuid; tid uuid; n integer;
begin
  if auth.uid() is null then raise exception 'not authenticated'; end if;
  select * into tpl from public.routine_templates where id = p_template_id;
  if tpl.id is null then raise exception 'template not found'; end if;

  if p_group_id is not null then
    if tpl.kind = 'routine' then raise exception 'routines are personal'; end if;
    if not public.is_group_member(p_group_id) then raise exception 'not allowed'; end if;
  elsif p_category_id is null or not exists (
    select 1 from public.categories where id = p_category_id and user_id = auth.uid()
  ) then
    raise exception 'not allowed';
  end if;

  if tpl.kind = 'routine' then
    -- Schon übernommen und aktiv? Dann diese zurückgeben
    select r.id, t.id into rid, tid
    from public.routines r join public.tasks t on t.routine_id = r.id and t.archived_at is null
    where r.created_by = auth.uid() and r.template_id = tpl.id
    limit 1;
    if rid is not null then
      return jsonb_build_object('kind', 'routine', 'routine_id', rid, 'task_id', tid, 'count', 0);
    end if;

    insert into public.routines (created_by, template_id, title, description, icon)
    values (auth.uid(), tpl.id, tpl.title, tpl.description, tpl.icon) returning id into rid;
    insert into public.routine_steps (routine_id, title, instruction, duration_sec, sort_order)
    select rid, i.title, i.instruction, i.duration_sec, i.sort_order
    from public.routine_template_items i where i.template_id = tpl.id;
    insert into public.tasks (created_by, category_id, title, difficulty, recurrence, weekdays, routine_id)
    values (auth.uid(), p_category_id, tpl.title, tpl.difficulty, tpl.recurrence,
            case when tpl.recurrence = 'weekly' then tpl.weekdays else '{}' end, rid)
    returning id into tid;
    return jsonb_build_object('kind', 'routine', 'routine_id', rid, 'task_id', tid, 'count', 1);
  end if;

  insert into public.tasks (created_by, group_id, category_id, title, difficulty, recurrence, weekdays)
  select auth.uid(), p_group_id, case when p_group_id is null then p_category_id end,
         i.title, i.difficulty, i.recurrence, i.weekdays
  from public.routine_template_items i where i.template_id = tpl.id order by i.sort_order;
  get diagnostics n = row_count;
  return jsonb_build_object('kind', 'pack', 'count', n);
end $$;

-- Alte Signatur für bereits geöffnete App-Versionen
create or replace function public.adopt_routine(p_template_id uuid, p_category_id uuid)
returns integer language plpgsql security definer set search_path = public as $$
begin
  return greatest(1, (public.adopt_template(p_template_id, p_category_id, null)->>'count')::int);
end $$;

-- ---------------------------------------------------------------------------
-- Durchlauf abschließen: einzige Stelle, an der eine Routine XP bringt
-- XP = 5 pro erledigtem Schritt + 10 Bonus, wenn alle Schritte geschafft sind
-- ---------------------------------------------------------------------------
create or replace function public.routine_xp(p_done integer, p_total integer)
returns integer language sql immutable as $$
  select 5 * greatest(0, least(p_done, p_total)) + case when p_done >= p_total then 10 else 0 end
$$;

create or replace function public.complete_routine(p_routine_id uuid, p_steps_done integer, p_duration_sec integer default null, p_date date default current_date)
returns jsonb language plpgsql security definer set search_path = public as $$
declare t public.tasks; total integer; done integer; gained integer; c public.task_completions;
begin
  if auth.uid() is null then raise exception 'not authenticated'; end if;
  if p_date > current_date + 1 or p_date < current_date - 7 then raise exception 'date out of range'; end if;
  if not exists (select 1 from public.routines where id = p_routine_id and created_by = auth.uid()) then
    raise exception 'not allowed';
  end if;
  select * into t from public.tasks where routine_id = p_routine_id and archived_at is null;
  if t.id is null then raise exception 'task not found'; end if;

  select count(*) into total from public.routine_steps where routine_id = p_routine_id;
  if total = 0 then raise exception 'routine has no steps'; end if;
  done := greatest(0, least(coalesce(p_steps_done, 0), total));
  if done = 0 then raise exception 'no steps done'; end if;

  if t.recurrence = 'none' and exists (select 1 from public.task_completions where task_id = t.id) then
    raise exception 'already completed';
  end if;

  gained := public.routine_xp(done, total);
  insert into public.task_completions (task_id, user_id, group_id, category_id, completed_on, xp)
  values (t.id, auth.uid(), null, t.category_id, p_date, gained)
  returning * into c;

  insert into public.routine_runs (routine_id, user_id, completion_id, steps_done, steps_total, duration_sec, finished_on)
  values (p_routine_id, auth.uid(), c.id, done, total, least(greatest(coalesce(p_duration_sec, 0), 0), 86400), p_date);

  return jsonb_build_object('xp', gained, 'steps_done', done, 'steps_total', total, 'completion_id', c.id, 'task_id', t.id);
exception when unique_violation then
  raise exception 'already completed';
end $$;

revoke execute on function public.adopt_template(uuid, uuid, uuid) from public, anon;
revoke execute on function public.complete_routine(uuid, integer, integer, date) from public, anon;
revoke execute on function public._check_task_routine() from public, anon, authenticated;
grant execute on function public.adopt_template(uuid, uuid, uuid) to authenticated;
grant execute on function public.complete_routine(uuid, integer, integer, date) to authenticated;
