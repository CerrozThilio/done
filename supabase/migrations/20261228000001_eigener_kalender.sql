-- v1.4: Done-Uhrzeiten im eigenen Kalender
--
-- Zwei Wege, beide nur in eine Richtung (Done -> Kalender):
--   1. Kalender-Link (ICS) zum Abonnieren: Apple, Outlook und alle anderen. Der Kalender holt sich den Stand selbst.
--   2. Google direkt: Done legt einen eigenen Kalender „Done“ an und schreibt Änderungen sofort hinein.
-- _calendar_events() ist die gemeinsame Regel, was im Kalender steht. Sie entspricht planDay() in src/lib/dayplan.ts.
-- Reihenfolge: diese Migration, dann die Edge Function calendar, dann die App. Mehrfaches Ausführen schadet nicht.

-- ---------------------------------------------------------------------------
-- 1. Was im Kalender steht
-- Wiederkehrendes für die nächsten 28 Tage, Einmaliges und Intervalle immer mit ihrem nächsten Termin.
-- Heute Erledigtes bleibt stehen (done), p_past holt Erledigtes der letzten Tage dazu.
-- ---------------------------------------------------------------------------
create or replace function public._calendar_events(p_uid uuid, p_past integer default 0)
returns table (task_id uuid, day date, title text, done boolean, starts_at timestamptz, ends_at timestamptz)
language sql stable security definer set search_path = public as $$
  with me as (
    select p.timezone as tz, (now() at time zone p.timezone)::date as today from profiles p where p.id = p_uid
  ),
  mine as (
    select t.*, me.today,
      -- wie plannedDate(): der eine Tag, an dem die Aufgabe wieder auftaucht
      nullif(greatest(
        case when t.recurrence::text in ('none', 'interval') then t.due_date end,
        case when t.recurrence::text <> 'daily' then t.snoozed_until end, me.today), me.today) as planned
    from tasks t cross join me
    where t.archived_at is null and (
      (t.group_id is null and t.created_by = p_uid)
      or (t.group_id is not null and (t.assignee_id is null or t.assignee_id = p_uid)
          and exists (select 1 from group_members m where m.group_id = t.group_id and m.user_id = p_uid)))
  ),
  days as (
    select o.id, me.today as day, false as done from me cross join lateral public._open_task_ids_on(p_uid, me.today) o(id)
    union all
    select c.task_id, c.completed_on, true from task_completions c cross join me
     where c.user_id = p_uid and c.completed_on between me.today - p_past and me.today
    union all
    select m.id, d.day, false from mine m cross join lateral (
      select m.planned as day where m.planned is not null
      union
      select m.today + i from generate_series(1, 28) i
       where (m.recurrence::text = 'daily' and (m.snoozed_until is null or m.snoozed_until <= m.today + i))
          or (m.recurrence::text = 'weekly' and extract(isodow from m.today + i)::smallint = any(m.weekdays)
              and (m.planned is null or m.today + i > m.planned))
      union
      -- Ohne Datum, aber für einen kommenden Tag eingeplant
      select s.day from task_slots s
       where s.task_id = m.id and s.user_id = p_uid and m.recurrence::text = 'none' and m.due_date is null and m.planned is null and s.day > m.today
    ) d
    where not (m.recurrence::text = 'none' and exists (select 1 from task_completions c where c.task_id = m.id))
      and (m.step_order is null or not public._step_waits(m.id, d.day))
  )
  select t.id, x.day, t.title, x.done, b.at, b.at + make_interval(mins => sl.minutes::int)
  from days x
  join tasks t on t.id = x.id and t.archived_at is null
  cross join me
  -- Ein einzelner Tag geht vor „jedes Mal“, auch wenn er „ohne Uhrzeit“ sagt
  cross join lateral (
    select s.start_min, s.minutes from task_slots s
    where s.user_id = p_uid and s.task_id = x.id and (s.day = x.day or (s.day is null and t.recurrence::text <> 'none'))
    order by s.day nulls last limit 1
  ) sl
  cross join lateral (select (x.day + make_interval(mins => sl.start_min::int)) at time zone me.tz as at) b
  where sl.start_min is not null
$$;

-- ---------------------------------------------------------------------------
-- 2. Kalender-Link
-- Der Link ist der Schlüssel: Wer ihn hat, sieht Titel und Uhrzeiten. Deshalb lang, zufällig und erneuerbar.
-- ---------------------------------------------------------------------------
create table if not exists public.calendar_feeds (
  user_id uuid primary key references public.profiles(id) on delete cascade,
  token text not null unique default replace(gen_random_uuid()::text || gen_random_uuid()::text, '-', ''),
  created_at timestamptz not null default now(),
  last_read_at timestamptz
);
alter table public.calendar_feeds enable row level security;
revoke all on public.calendar_feeds from anon, authenticated;

-- Link holen, beim ersten Mal anlegen. p_renew: der alte Link gilt ab sofort nicht mehr.
create or replace function public.calendar_feed_link(p_timezone text default null, p_renew boolean default false)
returns text language plpgsql security definer set search_path = public as $$
declare uid uuid := auth.uid(); tok text;
begin
  if uid is null then raise exception 'not authenticated'; end if;
  update profiles set timezone = p_timezone
   where id = uid and timezone <> p_timezone and exists (select 1 from pg_timezone_names where name = p_timezone);
  if p_renew then delete from calendar_feeds where user_id = uid; end if;
  insert into calendar_feeds (user_id) values (uid) on conflict (user_id) do nothing;
  select token into tok from calendar_feeds where user_id = uid;
  return tok;
end $$;

create or replace function public.calendar_feed_off()
returns void language sql security definer set search_path = public as $$
  delete from calendar_feeds where user_id = auth.uid()
$$;

-- Für die Edge Function: Termine zu einem Link, null wenn es ihn nicht (mehr) gibt
create or replace function public.read_calendar_feed(p_token text)
returns jsonb language plpgsql security definer set search_path = public as $$
declare uid uuid;
begin
  update calendar_feeds set last_read_at = now() where token = p_token returning user_id into uid;
  if uid is null then return null; end if;
  return coalesce((select jsonb_agg(to_jsonb(e) order by e.starts_at, e.task_id) from _calendar_events(uid, 14) e), '[]');
end $$;

-- ---------------------------------------------------------------------------
-- 3. Google direkt
-- Der Zugang gilt nur für Kalender, die Done selbst angelegt hat. Die Schlüssel liest nur die Edge Function.
-- ---------------------------------------------------------------------------
create table if not exists public.google_calendars (
  user_id uuid primary key references public.profiles(id) on delete cascade,
  refresh_token text not null,
  calendar_id text not null,
  connected_at timestamptz not null default now(),
  -- Fingerabdruck des letzten vollständig übertragenen Stands
  synced_hash text,
  synced_at timestamptz,
  locked_until timestamptz,
  -- revoked: Zugriff bei Google entzogen. gone: Kalender dort gelöscht. Beides löst nur neu verbinden.
  problem text check (problem in ('revoked', 'gone'))
);
-- Was gerade bei Google liegt, damit nur Änderungen übertragen werden
create table if not exists public.google_events (
  user_id uuid not null references public.google_calendars(user_id) on delete cascade,
  event_id text not null,
  day date not null,
  sig text not null,
  primary key (user_id, event_id)
);
create table if not exists public.google_oauth_states (
  state text primary key default replace(gen_random_uuid()::text || gen_random_uuid()::text, '-', ''),
  user_id uuid not null references public.profiles(id) on delete cascade,
  created_at timestamptz not null default now()
);
create index if not exists google_oauth_states_user on public.google_oauth_states (user_id);
alter table public.google_calendars enable row level security;
alter table public.google_events enable row level security;
alter table public.google_oauth_states enable row level security;
revoke all on public.google_calendars, public.google_events, public.google_oauth_states from anon, authenticated;

create or replace function public._google_hash(p_uid uuid)
returns text language sql stable security definer set search_path = public as $$
  select md5(coalesce(string_agg(concat_ws('|', task_id, day, title, done, extract(epoch from starts_at), extract(epoch from ends_at)), chr(10) order by day, task_id), ''))
  from _calendar_events(p_uid)
$$;

-- Wer hat etwas Neues? Sperrt für drei Minuten, damit App und Cron nicht gleichzeitig schreiben.
create or replace function public.claim_google_sync(p_user uuid default null)
returns table (user_id uuid, refresh_token text, calendar_id text)
language sql security definer set search_path = public as $$
  update google_calendars g set locked_until = now() + interval '3 minutes'
  where g.user_id in (
    select c.user_id from google_calendars c
    where (p_user is null or c.user_id = p_user) and c.problem is null
      and (c.locked_until is null or c.locked_until < now())
      and c.synced_hash is distinct from _google_hash(c.user_id)
    order by c.synced_at nulls first limit 10
    for update skip locked)
  returning g.user_id, g.refresh_token, g.calendar_id
$$;

-- Soll- und Ist-Stand in einem Zug, damit der Fingerabdruck genau zu diesen Terminen gehört
create or replace function public.google_sync_state(p_user uuid)
returns jsonb language sql stable security definer set search_path = public as $$
  select jsonb_build_object(
    'hash', _google_hash(p_user),
    'today', (select (now() at time zone timezone)::date from profiles where id = p_user),
    'events', coalesce((select jsonb_agg(to_jsonb(e)) from _calendar_events(p_user) e), '[]'),
    'known', coalesce((select jsonb_agg(jsonb_build_object('event_id', k.event_id, 'day', k.day, 'sig', k.sig)) from google_events k where k.user_id = p_user), '[]'))
$$;

-- ---------------------------------------------------------------------------
-- 4. Stand für die App, ohne Schlüssel
-- ---------------------------------------------------------------------------
create or replace function public.calendar_status()
returns jsonb language sql stable security definer set search_path = public as $$
  select jsonb_build_object(
    'feed', (select jsonb_build_object('token', f.token, 'last_read_at', f.last_read_at) from calendar_feeds f where f.user_id = auth.uid()),
    'google', (select jsonb_build_object('synced_at', g.synced_at, 'problem', g.problem) from google_calendars g where g.user_id = auth.uid()))
$$;

-- Datenexport kennt die Kalender-Verbindungen (ohne Schlüssel)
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
    'kalender_link', (select jsonb_build_object('seit', f.created_at, 'zuletzt_abgerufen', f.last_read_at) from public.calendar_feeds f where f.user_id = auth.uid()),
    'google_kalender', (select jsonb_build_object('seit', g.connected_at, 'zuletzt_abgeglichen', g.synced_at) from public.google_calendars g where g.user_id = auth.uid()),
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

revoke execute on function public._calendar_events(uuid, integer), public._google_hash(uuid), public.read_calendar_feed(text),
  public.claim_google_sync(uuid), public.google_sync_state(uuid) from public, anon, authenticated;
revoke execute on function public.calendar_feed_link(text, boolean), public.calendar_feed_off(), public.calendar_status() from public, anon;
grant execute on function public.calendar_feed_link(text, boolean), public.calendar_feed_off(), public.calendar_status() to authenticated;
do $$ begin
  if exists (select 1 from pg_roles where rolname = 'service_role') then
    grant all on public.google_calendars, public.google_events, public.google_oauth_states to service_role;
    grant execute on function public.read_calendar_feed(text), public.claim_google_sync(uuid), public.google_sync_state(uuid) to service_role;
  end if;
  -- Gleicher Takt und gleiches Geheimnis wie die Erinnerungen, nur eine andere Funktion
  if exists (select 1 from pg_extension where extname = 'pg_cron') then
    perform cron.schedule('done-calendar', '*/5 * * * *', replace(command, '/send-reminders', '/calendar')) from cron.job where jobname = 'done-reminders';
  end if;
end $$;
