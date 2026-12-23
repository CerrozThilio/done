-- v1.3: Aufgaben bekommen eine Uhrzeit (Kalender)
--
-- Eine Uhrzeit gehört immer einer Person, auch bei Gruppenaufgaben: Wann ich den Müll rausbringe, ist meine Planung.
-- day is null  = gilt jedes Mal (nur Wiederkehrendes)
-- day gesetzt  = gilt nur für diesen Tag und geht vor. start_min null heißt dann: an diesem Tag ohne Uhrzeit.
-- Einmal-Aufgaben haben höchstens eine Zeile, immer mit Tag.
-- Erst diese Migration einspielen, dann die App deployen. Mehrfaches Ausführen schadet nicht.

create table if not exists public.task_slots (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references public.profiles(id) on delete cascade,
  task_id uuid not null references public.tasks(id) on delete cascade,
  day date,
  -- Minuten seit Mitternacht, Ortszeit der Person
  start_min smallint check (start_min between 0 and 1439),
  minutes smallint not null default 30 check (minutes between 5 and 720),
  check (day is not null or start_min is not null),
  unique nulls not distinct (user_id, task_id, day)
);
create index if not exists task_slots_task on public.task_slots (task_id);

alter table public.task_slots enable row level security;
drop policy if exists task_slots_select on public.task_slots;
create policy task_slots_select on public.task_slots for select using (user_id = auth.uid());
-- Schreiben nur über plan_task()
revoke all on public.task_slots from anon;
revoke insert, update, delete on public.task_slots from authenticated;
grant select on public.task_slots to authenticated;

-- Uhrzeit setzen (p_start) oder wegnehmen (p_start null).
-- p_always: bei Wiederkehrendem für jedes Mal statt nur für p_day.
create or replace function public.plan_task(p_task_id uuid, p_day date, p_start integer, p_minutes integer default 30, p_always boolean default false)
returns void language plpgsql security definer set search_path = public as $$
declare uid uuid := auth.uid(); rec text;
begin
  if uid is null then raise exception 'not authenticated'; end if;
  if p_day is null then raise exception 'day required'; end if;
  select t.recurrence::text into rec from tasks t
   where t.id = p_task_id and ((t.group_id is null and t.created_by = uid) or (t.group_id is not null and is_group_member(t.group_id)));
  if rec is null then raise exception 'task not found'; end if;

  if rec = 'none' then
    delete from task_slots where user_id = uid and task_id = p_task_id;
    if p_start is not null then
      insert into task_slots (user_id, task_id, day, start_min, minutes) values (uid, p_task_id, p_day, p_start, p_minutes);
    end if;
  elsif p_always then
    delete from task_slots where user_id = uid and task_id = p_task_id;
    if p_start is not null then
      insert into task_slots (user_id, task_id, day, start_min, minutes) values (uid, p_task_id, null, p_start, p_minutes);
    end if;
  elsif p_start is null and not exists (select 1 from task_slots where user_id = uid and task_id = p_task_id and day is null) then
    delete from task_slots where user_id = uid and task_id = p_task_id and day = p_day;
  else
    insert into task_slots (user_id, task_id, day, start_min, minutes) values (uid, p_task_id, p_day, p_start, p_minutes)
    on conflict (user_id, task_id, day) do update set start_min = excluded.start_min, minutes = excluded.minutes;
  end if;

  -- Vergangene Einzeltage braucht niemand mehr
  delete from task_slots where user_id = uid and day < current_date - 30;
end $$;

-- Bekommt eine Einmal-Aufgabe ein anderes Datum, zieht die Uhrzeit mit um
create or replace function public._task_slots_follow()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  if new.recurrence is distinct from old.recurrence then
    if old.recurrence = 'none' then update task_slots set day = null where task_id = new.id;
    elsif new.recurrence = 'none' then delete from task_slots where task_id = new.id;
    end if;
  elsif new.recurrence = 'none' and new.due_date is not null and new.due_date is distinct from old.due_date then
    update task_slots set day = new.due_date where task_id = new.id;
  end if;
  return null;
end $$;
drop trigger if exists tasks_slots_follow on public.tasks;
create trigger tasks_slots_follow after update of due_date, recurrence on public.tasks
  for each row execute function public._task_slots_follow();

revoke execute on function public._task_slots_follow() from public, anon, authenticated;
revoke execute on function public.plan_task(uuid, date, integer, integer, boolean) from public, anon;
grant execute on function public.plan_task(uuid, date, integer, integer, boolean) to authenticated;

-- Datenexport kennt die Uhrzeiten
create or replace function public.export_my_data()
returns jsonb language sql stable security definer set search_path = public as $$
  select jsonb_build_object(
    'exportiert_am', now(),
    'konto', (select jsonb_build_object('id', u.id, 'email', u.email, 'erstellt', u.created_at, 'letzte_anmeldung', u.last_sign_in_at)
              from auth.users u where u.id = auth.uid()),
    'profil', (select to_jsonb(p) from public.profiles p where p.id = auth.uid()),
    'lebensbereiche', coalesce((select jsonb_agg(to_jsonb(c)) from public.categories c where c.user_id = auth.uid()), '[]'),
    'aufgaben', coalesce((select jsonb_agg(to_jsonb(t)) from public.tasks t where t.created_by = auth.uid()), '[]'),
    'uhrzeiten', coalesce((select jsonb_agg(to_jsonb(s)) from public.task_slots s where s.user_id = auth.uid()), '[]'),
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
