-- Done: Grundschema
-- Prinzip: XP entsteht ausschließlich serverseitig über complete_task().
-- Der Client kann keine XP, Level oder Erledigungen direkt schreiben.

-- ---------------------------------------------------------------------------
-- Typen
-- ---------------------------------------------------------------------------
create type public.difficulty as enum ('easy', 'medium', 'hard');
create type public.recurrence as enum ('none', 'daily', 'weekly');
create type public.group_kind as enum ('household', 'partner', 'friends', 'team');
create type public.group_role as enum ('owner', 'member');

-- XP pro Schwierigkeit: leicht 10, mittel 25, schwer 50
create or replace function public.xp_for(d public.difficulty)
returns integer language sql immutable as $$
  select case d when 'easy' then 10 when 'medium' then 25 when 'hard' then 50 end
$$;

-- ---------------------------------------------------------------------------
-- Profile & Kategorien
-- ---------------------------------------------------------------------------
create table public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text not null default 'Neu hier' check (char_length(display_name) between 1 and 40),
  created_at timestamptz not null default now()
);

create table public.categories (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  name text not null check (char_length(name) between 1 and 30),
  icon text not null default '⭐',
  color text not null default '#8b5cf6',
  show_in_radar boolean not null default true,
  sort_order integer not null default 0,
  archived_at timestamptz,
  created_at timestamptz not null default now()
);
create index categories_user_idx on public.categories(user_id) where archived_at is null;

-- ---------------------------------------------------------------------------
-- Gruppen (WG, Partner, Freunde, Team)
-- ---------------------------------------------------------------------------
create table public.groups (
  id uuid primary key default gen_random_uuid(),
  name text not null check (char_length(name) between 1 and 40),
  kind public.group_kind not null default 'household',
  invite_code text not null unique default upper(substr(md5(gen_random_uuid()::text), 1, 8)),
  created_by uuid not null references auth.users(id) on delete cascade,
  created_at timestamptz not null default now()
);

create table public.group_members (
  group_id uuid not null references public.groups(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  role public.group_role not null default 'member',
  -- In welche EIGENE Kategorie die XP aus dieser Gruppe fließen (privat, nur für mich sichtbar)
  category_id uuid references public.categories(id) on delete set null,
  joined_at timestamptz not null default now(),
  primary key (group_id, user_id)
);
create index group_members_user_idx on public.group_members(user_id);

-- Hilfsfunktion ohne RLS-Rekursion
create or replace function public.is_group_member(gid uuid)
returns boolean language sql stable security definer set search_path = public as $$
  select exists (select 1 from public.group_members where group_id = gid and user_id = auth.uid())
$$;

-- ---------------------------------------------------------------------------
-- Aufgaben & Erledigungen
-- ---------------------------------------------------------------------------
create table public.tasks (
  id uuid primary key default gen_random_uuid(),
  created_by uuid not null references auth.users(id) on delete cascade,
  -- Persönliche Aufgabe: group_id ist null, category_id gehört created_by
  -- Gruppenaufgabe: group_id gesetzt, category_id ist null
  group_id uuid references public.groups(id) on delete cascade,
  category_id uuid references public.categories(id) on delete set null,
  assignee_id uuid references auth.users(id) on delete set null,
  title text not null check (char_length(title) between 1 and 120),
  note text check (char_length(note) <= 1000),
  difficulty public.difficulty not null default 'medium',
  recurrence public.recurrence not null default 'none',
  -- ISO-Wochentage 1 = Montag … 7 = Sonntag (nur bei weekly)
  weekdays smallint[] not null default '{}',
  due_date date,
  archived_at timestamptz,
  created_at timestamptz not null default now(),
  constraint personal_or_group check (group_id is null or category_id is null),
  constraint weekly_has_days check (recurrence <> 'weekly' or cardinality(weekdays) > 0),
  constraint weekdays_valid check (weekdays <@ array[1,2,3,4,5,6,7]::smallint[])
);
create index tasks_group_idx on public.tasks(group_id) where archived_at is null;
create index tasks_creator_idx on public.tasks(created_by) where archived_at is null;

create table public.task_completions (
  id uuid primary key default gen_random_uuid(),
  task_id uuid not null references public.tasks(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  group_id uuid references public.groups(id) on delete cascade,
  -- Kategorie der erledigenden Person (für ihr Radar)
  category_id uuid references public.categories(id) on delete set null,
  completed_on date not null,
  xp integer not null check (xp > 0),
  created_at timestamptz not null default now(),
  -- Eine Aufgabe kann pro Tag nur einmal erledigt werden
  unique (task_id, completed_on)
);
create index completions_user_idx on public.task_completions(user_id, completed_on);
create index completions_group_idx on public.task_completions(group_id, completed_on);

-- ---------------------------------------------------------------------------
-- Routinen-Vorlagen (eigene, kuratierte Inhalte)
-- ---------------------------------------------------------------------------
create table public.routine_templates (
  id uuid primary key default gen_random_uuid(),
  slug text not null unique,
  title text not null,
  description text not null,
  icon text not null default '✨',
  suggested_category text not null,
  sort_order integer not null default 0
);

create table public.routine_template_items (
  id uuid primary key default gen_random_uuid(),
  template_id uuid not null references public.routine_templates(id) on delete cascade,
  title text not null,
  difficulty public.difficulty not null default 'easy',
  recurrence public.recurrence not null default 'daily',
  weekdays smallint[] not null default '{}',
  sort_order integer not null default 0
);

-- ---------------------------------------------------------------------------
-- Neue Nutzer*innen: Profil + Standard-Kategorien
-- ---------------------------------------------------------------------------
create or replace function public.handle_new_user()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  insert into public.profiles (id, display_name)
  values (new.id, coalesce(nullif(new.raw_user_meta_data->>'display_name', ''), split_part(new.email, '@', 1)));

  insert into public.categories (user_id, name, icon, color, sort_order) values
    (new.id, 'Gesundheit',         '❤️', '#ef4444', 1),
    (new.id, 'Sport',              '🏃', '#f97316', 2),
    (new.id, 'Arbeit',             '💼', '#3b82f6', 3),
    (new.id, 'Finanzen',           '💰', '#10b981', 4),
    (new.id, 'Partner',            '💞', '#ec4899', 5),
    (new.id, 'Freunde & Familie',  '👥', '#f59e0b', 6),
    (new.id, 'Hobbys',             '🎨', '#8b5cf6', 7),
    (new.id, 'Self-Care',          '🧘', '#14b8a6', 8),
    (new.id, 'Zuhause',            '🏠', '#64748b', 9);
  return new;
end $$;

create trigger on_auth_user_created
  after insert on auth.users
  for each row execute function public.handle_new_user();

-- ---------------------------------------------------------------------------
-- RPCs
-- ---------------------------------------------------------------------------
create or replace function public.create_group(p_name text, p_kind public.group_kind default 'household')
returns public.groups language plpgsql security definer set search_path = public as $$
declare g public.groups; cat uuid;
begin
  if auth.uid() is null then raise exception 'not authenticated'; end if;
  insert into public.groups (name, kind, created_by) values (p_name, p_kind, auth.uid()) returning * into g;
  select id into cat from public.categories
    where user_id = auth.uid() and archived_at is null
      and name = case p_kind when 'partner' then 'Partner' when 'household' then 'Zuhause'
                             when 'team' then 'Sport' else 'Freunde & Familie' end
    limit 1;
  insert into public.group_members (group_id, user_id, role, category_id) values (g.id, auth.uid(), 'owner', cat);
  return g;
end $$;

create or replace function public.join_group(p_code text)
returns public.groups language plpgsql security definer set search_path = public as $$
declare g public.groups; cat uuid;
begin
  if auth.uid() is null then raise exception 'not authenticated'; end if;
  select * into g from public.groups where invite_code = upper(trim(p_code));
  if g.id is null then raise exception 'invalid invite code'; end if;
  select id into cat from public.categories
    where user_id = auth.uid() and archived_at is null
      and name = case g.kind when 'partner' then 'Partner' when 'household' then 'Zuhause'
                             when 'team' then 'Sport' else 'Freunde & Familie' end
    limit 1;
  insert into public.group_members (group_id, user_id, category_id) values (g.id, auth.uid(), cat)
    on conflict do nothing;
  return g;
end $$;

-- Einzige Stelle, an der XP entsteht
create or replace function public.complete_task(p_task_id uuid, p_date date default current_date)
returns public.task_completions language plpgsql security definer set search_path = public as $$
declare t public.tasks; c public.task_completions; cat uuid;
begin
  if auth.uid() is null then raise exception 'not authenticated'; end if;
  if p_date > current_date + 1 or p_date < current_date - 7 then
    raise exception 'date out of range';
  end if;

  select * into t from public.tasks where id = p_task_id and archived_at is null;
  if t.id is null then raise exception 'task not found'; end if;

  if t.group_id is null then
    if t.created_by <> auth.uid() then raise exception 'not allowed'; end if;
    cat := t.category_id;
  else
    if not public.is_group_member(t.group_id) then raise exception 'not allowed'; end if;
    if t.assignee_id is not null and t.assignee_id <> auth.uid() then
      raise exception 'task is assigned to someone else';
    end if;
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
returns void language sql security definer set search_path = public as $$
  delete from public.task_completions
  where task_id = p_task_id and completed_on = p_date and user_id = auth.uid()
$$;

-- Neue Kategorie-Zuordnung einer Gruppe nur auf eigene Kategorien
create or replace function public.set_group_category(p_group_id uuid, p_category_id uuid)
returns void language plpgsql security definer set search_path = public as $$
begin
  if p_category_id is not null and not exists (
    select 1 from public.categories where id = p_category_id and user_id = auth.uid()
  ) then raise exception 'not allowed'; end if;
  update public.group_members set category_id = p_category_id
  where group_id = p_group_id and user_id = auth.uid();
end $$;

-- Routinen-Vorlage übernehmen: legt persönliche Aufgaben an
create or replace function public.adopt_routine(p_template_id uuid, p_category_id uuid)
returns integer language plpgsql security definer set search_path = public as $$
declare n integer;
begin
  if not exists (select 1 from public.categories where id = p_category_id and user_id = auth.uid()) then
    raise exception 'not allowed';
  end if;
  insert into public.tasks (created_by, category_id, title, difficulty, recurrence, weekdays)
  select auth.uid(), p_category_id, i.title, i.difficulty, i.recurrence, i.weekdays
  from public.routine_template_items i where i.template_id = p_template_id order by i.sort_order;
  get diagnostics n = row_count;
  return n;
end $$;

-- ---------------------------------------------------------------------------
-- Row Level Security
-- ---------------------------------------------------------------------------
alter table public.profiles enable row level security;
alter table public.categories enable row level security;
alter table public.groups enable row level security;
alter table public.group_members enable row level security;
alter table public.tasks enable row level security;
alter table public.task_completions enable row level security;
alter table public.routine_templates enable row level security;
alter table public.routine_template_items enable row level security;

-- Profile: eigenes + Menschen aus gemeinsamen Gruppen (nur Anzeigename)
create policy profiles_select on public.profiles for select using (
  id = auth.uid() or exists (
    select 1 from public.group_members a join public.group_members b on a.group_id = b.group_id
    where a.user_id = auth.uid() and b.user_id = profiles.id
  )
);
create policy profiles_update on public.profiles for update using (id = auth.uid()) with check (id = auth.uid());

-- Kategorien: strikt privat
create policy categories_all on public.categories for all
  using (user_id = auth.uid()) with check (user_id = auth.uid());

-- Gruppen: nur Mitglieder sehen sie, Erstellen/Beitreten über RPC
create policy groups_select on public.groups for select using (public.is_group_member(id));
create policy groups_update on public.groups for update using (created_by = auth.uid()) with check (created_by = auth.uid());
create policy groups_delete on public.groups for delete using (created_by = auth.uid());

-- Mitglieder: Mitglieder sehen einander, man kann selbst austreten
create policy members_select on public.group_members for select using (public.is_group_member(group_id));
create policy members_delete on public.group_members for delete using (user_id = auth.uid());

-- Aufgaben
create policy tasks_select on public.tasks for select using (
  (group_id is null and created_by = auth.uid()) or (group_id is not null and public.is_group_member(group_id))
);
create policy tasks_insert on public.tasks for insert with check (
  created_by = auth.uid() and (
    (group_id is null and (category_id is null or exists (
      select 1 from public.categories c where c.id = category_id and c.user_id = auth.uid())))
    or (group_id is not null and public.is_group_member(group_id)
        and (assignee_id is null or exists (
          select 1 from public.group_members m where m.group_id = tasks.group_id and m.user_id = assignee_id)))
  )
);
create policy tasks_update on public.tasks for update using (
  (group_id is null and created_by = auth.uid()) or (group_id is not null and public.is_group_member(group_id))
) with check (
  (group_id is null and created_by = auth.uid()) or (group_id is not null and public.is_group_member(group_id))
);
create policy tasks_delete on public.tasks for delete using (
  (group_id is null and created_by = auth.uid()) or (group_id is not null and public.is_group_member(group_id))
);

-- Erledigungen: nur lesen (Schreiben nur über RPC). Eigene oder aus eigenen Gruppen.
-- Hinweis: category_id fremder Erledigungen ist nur eine ID; Kategorienamen bleiben privat.
create policy completions_select on public.task_completions for select using (
  user_id = auth.uid() or (group_id is not null and public.is_group_member(group_id))
);

-- Vorlagen: für alle Angemeldeten lesbar
create policy templates_select on public.routine_templates for select using (auth.uid() is not null);
create policy template_items_select on public.routine_template_items for select using (auth.uid() is not null);

-- Ausführungsrechte
revoke execute on function public.complete_task(uuid, date) from public, anon;
revoke execute on function public.uncomplete_task(uuid, date) from public, anon;
revoke execute on function public.create_group(text, public.group_kind) from public, anon;
revoke execute on function public.join_group(text) from public, anon;
revoke execute on function public.set_group_category(uuid, uuid) from public, anon;
revoke execute on function public.adopt_routine(uuid, uuid) from public, anon;
grant execute on function public.complete_task(uuid, date) to authenticated;
grant execute on function public.uncomplete_task(uuid, date) to authenticated;
grant execute on function public.create_group(text, public.group_kind) to authenticated;
grant execute on function public.join_group(text) to authenticated;
grant execute on function public.set_group_category(uuid, uuid) to authenticated;
grant execute on function public.adopt_routine(uuid, uuid) to authenticated;
