-- v1.2: Bibliothek mit Begründung und Quellen, Hinweise je Schritt
--
-- Jede Vorlage sagt, für wen sie passt, warum sie so aufgebaut ist und worauf das beruht.
-- Hinweise von Zielplänen und Paketen landen beim Übernehmen als Notiz an der Aufgabe.
--
-- Voraussetzung: 20261225000002 ist eingespielt.

alter table public.routine_templates
  add column if not exists fit text,
  add column if not exists why text,
  add column if not exists short_version text,
  add column if not exists sources jsonb not null default '[]',
  add column if not exists basis text,
  add column if not exists checked_on date;

-- Neuer Parameter p_notes. Aufrufe älterer App-Versionen ohne ihn funktionieren weiter.
drop function if exists public.create_step_goal(text, text[], date, uuid, uuid);
create or replace function public.create_step_goal(
  p_title text, p_steps text[], p_due_date date default null, p_category_id uuid default null, p_group_id uuid default null,
  p_notes text[] default null)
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
    insert into tasks (created_by, group_id, category_id, title, note, goal_id, step_order)
    values (auth.uid(), p_group_id, case when p_group_id is null then p_category_id end, trim(s), nullif(trim(p_notes[n]), ''), gid, n);
  end loop;
  return gid;
end $$;
revoke execute on function public.create_step_goal(text, text[], date, uuid, uuid, text[]) from public, anon;
grant execute on function public.create_step_goal(text, text[], date, uuid, uuid, text[]) to authenticated;

-- Wie bisher, zusätzlich: Hinweis der Vorlage als Notiz an der Aufgabe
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

  insert into public.tasks (created_by, group_id, category_id, title, note, difficulty, recurrence, weekdays)
  select auth.uid(), p_group_id, case when p_group_id is null then p_category_id end,
         i.title, i.instruction, i.difficulty, i.recurrence, i.weekdays
  from public.routine_template_items i where i.template_id = tpl.id order by i.sort_order;
  get diagnostics n = row_count;
  return jsonb_build_object('kind', 'pack', 'count', n);
end $$;
