-- Done v0.4: Onboarding, Lebensrad-Selbsteinschätzung, Push-Erinnerungen
--
-- Prinzipien:
-- * Selbsteinschätzungen sind strikt privat (nur die Person selbst).
-- * Push-Abos gehören der Person; versendet wird nur serverseitig (Edge Function mit service_role).
-- * claim_due_reminders() trägt jede Erinnerung vor dem Versand ins Log ein: pro Person, Art und Tag höchstens eine.

-- ---------------------------------------------------------------------------
-- Profil: Onboarding-Status, Fokusbereiche, Erinnerungs-Einstellungen
-- ---------------------------------------------------------------------------
alter table public.profiles
  add column onboarded_at timestamptz,
  add column focus_category_ids uuid[] not null default '{}',
  add column timezone text not null default 'Europe/Berlin',
  add column reminder_enabled boolean not null default false,
  add column reminder_time time not null default '08:00',
  add column evening_enabled boolean not null default true,
  add column evening_time time not null default '20:00',
  add constraint focus_max_three check (cardinality(focus_category_ids) <= 3);

-- Ungültige Zeitzonen würden den Erinnerungs-Lauf für alle abbrechen: beim Schreiben prüfen
create or replace function public._check_timezone()
returns trigger language plpgsql set search_path = public as $$
begin
  if not exists (select 1 from pg_timezone_names where name = new.timezone) then
    raise exception 'invalid timezone';
  end if;
  return new;
end $$;
create trigger profiles_timezone_valid
  before insert or update of timezone on public.profiles
  for each row execute function public._check_timezone();

-- Wer schon Aufgaben hat, ist kein neuer Mensch: Onboarding überspringen
update public.profiles p set onboarded_at = p.created_at
where exists (select 1 from public.tasks t where t.created_by = p.id);

-- ---------------------------------------------------------------------------
-- Lebensrad-Selbsteinschätzung (Zufriedenheit 1 … 10 je Bereich)
-- ---------------------------------------------------------------------------
create table public.life_ratings (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  category_id uuid not null references public.categories(id) on delete cascade,
  score smallint not null check (score between 1 and 10),
  rated_on date not null default current_date,
  created_at timestamptz not null default now(),
  unique (user_id, category_id, rated_on)
);
create index life_ratings_user_idx on public.life_ratings(user_id, rated_on);

alter table public.life_ratings enable row level security;
create policy life_ratings_all on public.life_ratings for all
  using (user_id = auth.uid())
  with check (
    user_id = auth.uid()
    and exists (select 1 from public.categories c where c.id = category_id and c.user_id = auth.uid())
  );

-- Onboarding abschließen: Name, Einschätzung, Fokus und Zeitzone in einem Schritt
create or replace function public.complete_onboarding(
  p_display_name text,
  p_ratings jsonb,          -- [{ "category_id": "…", "score": 7 }, …]
  p_focus uuid[],
  p_timezone text default 'Europe/Berlin'
) returns void language plpgsql security definer set search_path = public as $$
declare r jsonb;
begin
  if auth.uid() is null then raise exception 'not authenticated'; end if;
  if exists (
    select 1 from unnest(coalesce(p_focus, '{}')) f
    where not exists (select 1 from public.categories c where c.id = f and c.user_id = auth.uid())
  ) then raise exception 'not allowed'; end if;

  for r in select * from jsonb_array_elements(coalesce(p_ratings, '[]'::jsonb)) loop
    if not exists (
      select 1 from public.categories c where c.id = (r->>'category_id')::uuid and c.user_id = auth.uid()
    ) then raise exception 'not allowed'; end if;
    insert into public.life_ratings (user_id, category_id, score)
    values (auth.uid(), (r->>'category_id')::uuid, (r->>'score')::smallint)
    on conflict (user_id, category_id, rated_on) do update set score = excluded.score;
  end loop;

  update public.profiles set
    display_name = coalesce(nullif(trim(p_display_name), ''), display_name),
    focus_category_ids = coalesce(p_focus, '{}'),
    timezone = case when exists (select 1 from pg_timezone_names where name = p_timezone) then p_timezone else timezone end,
    onboarded_at = coalesce(onboarded_at, now())
  where id = auth.uid();
end $$;

-- ---------------------------------------------------------------------------
-- Push-Abos (ein Eintrag pro Gerät/Browser)
-- ---------------------------------------------------------------------------
create table public.push_subscriptions (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  endpoint text not null unique check (endpoint like 'https://%'),
  p256dh text not null,
  auth text not null,
  user_agent text,
  created_at timestamptz not null default now(),
  last_sent_at timestamptz
);
create index push_subscriptions_user_idx on public.push_subscriptions(user_id);

alter table public.push_subscriptions enable row level security;
create policy push_select on public.push_subscriptions for select using (user_id = auth.uid());
create policy push_delete on public.push_subscriptions for delete using (user_id = auth.uid());
-- Anlegen nur über save_push_subscription(): ein Gerät, das den Account wechselt, wandert sauber mit

create or replace function public.save_push_subscription(p_endpoint text, p_p256dh text, p_auth text, p_user_agent text default null)
returns void language plpgsql security definer set search_path = public as $$
begin
  if auth.uid() is null then raise exception 'not authenticated'; end if;
  insert into public.push_subscriptions (user_id, endpoint, p256dh, auth, user_agent)
  values (auth.uid(), p_endpoint, p_p256dh, p_auth, left(p_user_agent, 300))
  on conflict (endpoint) do update set
    user_id = excluded.user_id, p256dh = excluded.p256dh, auth = excluded.auth,
    user_agent = excluded.user_agent, created_at = now();
end $$;

-- ---------------------------------------------------------------------------
-- Erinnerungen: was ist heute für wen fällig?
-- ---------------------------------------------------------------------------
create table public.reminder_log (
  user_id uuid not null references auth.users(id) on delete cascade,
  kind text not null check (kind in ('morning', 'evening')),
  sent_on date not null,
  created_at timestamptz not null default now(),
  primary key (user_id, kind, sent_on)
);
alter table public.reminder_log enable row level security;
-- keine Policies: nur service_role / security definer

-- Offene Aufgaben einer Person an einem Tag (gleiche Logik wie isDueOn im Client)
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
    and case t.recurrence
      when 'daily' then true
      when 'weekly' then extract(isodow from p_day)::smallint = any(t.weekdays)
      else t.due_date is null or t.due_date <= p_day
    end
    -- heute schon erledigt (von irgendwem, z. B. Gruppenaufgabe)?
    and not exists (select 1 from public.task_completions c where c.task_id = t.id and c.completed_on = p_day)
    -- Einmalige Aufgaben, die früher erledigt wurden, sind weg
    and not (t.recurrence = 'none' and exists (select 1 from public.task_completions c where c.task_id = t.id))
$$;

-- Wird alle 15 Minuten von der Edge Function aufgerufen.
-- Fenster von 2 Stunden ab der eingestellten Uhrzeit (endet spätestens um Mitternacht),
-- damit ein ausgefallener Lauf nachgeholt wird.
-- Abend: nur, wenn heute noch nichts erledigt ist und etwas offen ist.
create or replace function public.claim_due_reminders()
returns table (user_id uuid, kind text, open_count integer, display_name text)
language plpgsql security definer set search_path = public as $$
#variable_conflict use_column
begin
  return query
  with candidates as (
    select p.id, p.display_name, (now() at time zone p.timezone) as local_now,
           p.reminder_enabled, p.reminder_time, p.evening_enabled, p.evening_time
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

revoke all on function public.claim_due_reminders() from public, anon, authenticated;
revoke all on function public._open_tasks_on(uuid, date) from public, anon, authenticated;
do $$ begin
  if exists (select 1 from pg_roles where rolname = 'service_role') then
    grant execute on function public.claim_due_reminders() to service_role;
  end if;
end $$;
