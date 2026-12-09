-- Done: Serien, Etappenziele und Statistik
-- Prinzip wie bei XP: alles wird serverseitig aus task_completions berechnet.
-- Der Client kann weder Serien noch Etappenziele schreiben, nur abfragen.

-- ---------------------------------------------------------------------------
-- Level-Kurve auch in SQL (identisch zu src/lib/xp.ts):
-- Level L -> L+1 braucht 100 + 25 * (L - 1) XP
-- ---------------------------------------------------------------------------
create or replace function public.level_for_xp(p_xp integer)
returns integer language plpgsql immutable as $$
declare lvl integer := 1; n integer;
begin
  loop
    n := lvl; -- Start von Level lvl+1 = Summe k=1..n (100 + 25(k-1))
    exit when 100 * n + (25 * n * (n - 1)) / 2 > p_xp;
    lvl := lvl + 1;
  end loop;
  return lvl;
end $$;

-- ---------------------------------------------------------------------------
-- Serie (Streak) mit Ruhetag
-- Eine Serie zählt aktive Tage am Stück. Ein einzelner fehlender Tag pro
-- 7 Tage wird automatisch als Ruhetag überbrückt: kein Druck, kein Verlust
-- wegen eines einzigen freien Tages. Heute zählt erst, wenn etwas erledigt ist,
-- bricht aber nichts.
-- ---------------------------------------------------------------------------
create or replace function public._streak(p_uid uuid, p_today date)
returns jsonb language plpgsql stable security definer set search_path = public as $$
declare
  d date; prev date; cur integer := 0; best integer := 0;
  last_rest date; rests date[] := '{}';
  current_streak integer := 0; pending_rest date;
begin
  for d in
    select distinct completed_on from task_completions
    where user_id = p_uid and completed_on <= p_today order by 1
  loop
    if prev is null then
      cur := 1; last_rest := null; rests := '{}';
    elsif d - prev = 1 then
      cur := cur + 1;
    elsif d - prev = 2 and (last_rest is null or (prev + 1) - last_rest >= 7) then
      cur := cur + 1; last_rest := prev + 1; rests := rests || (prev + 1);
    else
      cur := 1; last_rest := null; rests := '{}';
    end if;
    best := greatest(best, cur);
    prev := d;
  end loop;

  if prev is null then
    current_streak := 0;
  elsif prev >= p_today - 1 then
    current_streak := cur;
  elsif prev = p_today - 2 and (last_rest is null or (p_today - 1) - last_rest >= 7) then
    -- Gestern frei: zählt als Ruhetag, solange heute noch etwas kommt
    current_streak := cur; pending_rest := p_today - 1;
  else
    current_streak := 0; rests := '{}';
  end if;

  if pending_rest is not null then rests := rests || pending_rest; end if;

  return jsonb_build_object(
    'current', current_streak,
    'longest', best,
    'active_today', prev is not null and prev >= p_today,
    'last_active', prev,
    'rest_days', to_jsonb(rests),
    -- Ist der nächste Ruhetag schon wieder frei?
    'rest_available', current_streak = 0 or coalesce(pending_rest, last_rest) is null
                      or p_today - coalesce(pending_rest, last_rest) >= 7
  );
end $$;

-- ---------------------------------------------------------------------------
-- Etappenziele
-- ---------------------------------------------------------------------------
create table public.user_milestones (
  user_id uuid not null references auth.users(id) on delete cascade,
  code text not null,
  kind text not null check (kind in ('tasks', 'streak', 'level', 'active_days', 'area')),
  threshold integer not null,
  category_id uuid references public.categories(id) on delete set null,
  achieved_at timestamptz not null default now(),
  primary key (user_id, code)
);
alter table public.user_milestones enable row level security;
create policy milestones_select on public.user_milestones for select using (user_id = auth.uid());
-- Kein insert/update/delete für Clients: nur über claim_progress()

-- Schwellen pro Art (eine Stelle, auch für "nächstes Ziel")
create or replace function public.milestone_thresholds(p_kind text)
returns integer[] language sql immutable as $$
  select case p_kind
    when 'tasks'       then array[1, 10, 25, 50, 100, 250, 500, 1000, 2500]
    when 'streak'      then array[3, 7, 14, 30, 50, 100, 200, 365]
    when 'level'       then array[2, 5, 10, 15, 20, 25, 30, 40, 50]
    when 'active_days' then array[7, 30, 60, 100, 200, 365]
    when 'area'        then array[250, 1000, 2500, 5000]
  end
$$;

-- Zählerstände einer Person
create or replace function public._progress_counters(p_uid uuid, p_today date)
returns jsonb language sql stable security definer set search_path = public as $$
  select jsonb_build_object(
    'tasks', count(*),
    'xp', coalesce(sum(xp), 0),
    'active_days', count(distinct completed_on),
    'level', public.level_for_xp(coalesce(sum(xp), 0)::integer)
  )
  from task_completions where user_id = p_uid and completed_on <= p_today + 1
$$;

-- Vergibt fehlende Etappenziele, gibt die neu erreichten zurück
create or replace function public._award_milestones(p_uid uuid, p_today date)
returns setof public.user_milestones language plpgsql security definer set search_path = public as $$
declare cnt jsonb; streak jsonb;
begin
  cnt := public._progress_counters(p_uid, p_today);
  streak := public._streak(p_uid, p_today);

  return query
  insert into user_milestones (user_id, code, kind, threshold, category_id)
  select p_uid, x.kind || '_' || x.t || coalesce('_' || x.cat, ''), x.kind, x.t, x.cat
  from (
    select 'tasks' as kind, t, null::uuid as cat from unnest(milestone_thresholds('tasks')) t
      where t <= (cnt->>'tasks')::int
    union all
    select 'streak', t, null from unnest(milestone_thresholds('streak')) t
      where t <= greatest((streak->>'current')::int, (streak->>'longest')::int)
    union all
    select 'level', t, null from unnest(milestone_thresholds('level')) t
      where t <= (cnt->>'level')::int
    union all
    select 'active_days', t, null from unnest(milestone_thresholds('active_days')) t
      where t <= (cnt->>'active_days')::int
    union all
    select 'area', t, a.category_id from (
        select c.category_id, sum(c.xp) as xp
        from task_completions c join categories k on k.id = c.category_id and k.user_id = p_uid
        where c.user_id = p_uid group by c.category_id
      ) a, unnest(milestone_thresholds('area')) t
      where t <= a.xp
  ) x
  on conflict (user_id, code) do nothing
  returning *;
end $$;

-- Überblick: Serie, Zähler, erreichte und nächste Etappenziele
create or replace function public.get_progress(p_today date default current_date)
returns jsonb language plpgsql stable security definer set search_path = public as $$
declare uid uuid := auth.uid(); cnt jsonb; streak jsonb;
begin
  if uid is null then raise exception 'not authenticated'; end if;
  if p_today > current_date + 1 or p_today < current_date - 1 then p_today := current_date; end if;
  cnt := public._progress_counters(uid, p_today);
  streak := public._streak(uid, p_today);
  return jsonb_build_object(
    'streak', streak,
    'counters', cnt,
    'milestones', coalesce((
      select jsonb_agg(jsonb_build_object(
        'code', m.code, 'kind', m.kind, 'threshold', m.threshold, 'achieved_at', m.achieved_at,
        'category_id', m.category_id, 'category_name', k.name, 'category_color', k.color
      ) order by m.achieved_at desc)
      from user_milestones m left join categories k on k.id = m.category_id
      where m.user_id = uid), '[]'::jsonb),
    'next', (
      select jsonb_agg(jsonb_build_object('kind', kind, 'threshold', nxt, 'current', cur))
      from (
        select k.kind,
          (select min(t) from unnest(milestone_thresholds(k.kind)) t where t > k.cur) as nxt,
          k.cur
        from (values
          ('tasks', (cnt->>'tasks')::int),
          ('streak', (streak->>'current')::int),
          ('level', (cnt->>'level')::int),
          ('active_days', (cnt->>'active_days')::int)
        ) as k(kind, cur)
      ) n where nxt is not null
    )
  );
end $$;

-- Nach dem Abhaken aufrufen: vergibt neue Etappenziele und liefert den Stand
create or replace function public.claim_progress(p_today date default current_date)
returns jsonb language plpgsql security definer set search_path = public as $$
declare uid uuid := auth.uid(); fresh jsonb;
begin
  if uid is null then raise exception 'not authenticated'; end if;
  if p_today > current_date + 1 or p_today < current_date - 1 then p_today := current_date; end if;
  select coalesce(jsonb_agg(jsonb_build_object(
      'code', m.code, 'kind', m.kind, 'threshold', m.threshold, 'achieved_at', m.achieved_at,
      'category_id', m.category_id, 'category_name', k.name, 'category_color', k.color)), '[]'::jsonb)
    into fresh
  from public._award_milestones(uid, p_today) m left join categories k on k.id = m.category_id;
  return public.get_progress(p_today) || jsonb_build_object(
    'new', fresh,
    'today_count', (select count(*) from task_completions where user_id = uid and completed_on = p_today)
  );
end $$;

-- ---------------------------------------------------------------------------
-- Statistik: aggregiert serverseitig (kein 1000-Zeilen-Limit, Zeitzone korrekt)
-- ---------------------------------------------------------------------------
create or replace function public.get_stats(p_from date, p_to date, p_tz text default 'Europe/Berlin')
returns jsonb language plpgsql stable security definer set search_path = public as $$
declare uid uuid := auth.uid(); len integer; prev_from date; result jsonb;
begin
  if uid is null then raise exception 'not authenticated'; end if;
  if p_to < p_from or p_to - p_from > 400 then raise exception 'invalid range'; end if;
  if not exists (select 1 from pg_timezone_names where name = p_tz) then p_tz := 'Europe/Berlin'; end if;
  len := p_to - p_from + 1;
  prev_from := p_from - len;

  with mine as (
    select c.*, t.title, t.difficulty, t.recurrence, (t.group_id is not null) as is_group,
      -- Uhrzeit nur, wenn am selben Tag abgehakt (nachgetragene Tage verfälschen sonst)
      case when (c.created_at at time zone p_tz)::date = c.completed_on
        then extract(hour from c.created_at at time zone p_tz)::int end as hour
    from task_completions c join tasks t on t.id = c.task_id
    where c.user_id = uid and c.completed_on between prev_from and p_to
  ),
  cur as (select * from mine where completed_on >= p_from),
  prv as (select * from mine where completed_on < p_from)
  select jsonb_build_object(
    'range', jsonb_build_object('from', p_from, 'to', p_to, 'days', len),
    'totals', jsonb_build_object(
      'tasks', (select count(*) from cur),
      'xp', (select coalesce(sum(xp), 0) from cur),
      'active_days', (select count(distinct completed_on) from cur),
      'prev_tasks', (select count(*) from prv),
      'prev_xp', (select coalesce(sum(xp), 0) from prv)
    ),
    'by_weekday', (
      select jsonb_agg(jsonb_build_object('dow', w, 'tasks', coalesce(n, 0), 'xp', coalesce(x, 0),
        'days', (select count(*) from generate_series(p_from, p_to, '1 day') g where extract(isodow from g)::int = w)) order by w)
      from generate_series(1, 7) w
      left join (select extract(isodow from completed_on)::int as dow, count(*) n, sum(xp) x from cur group by 1) a on a.dow = w
    ),
    'by_hour', (
      select jsonb_agg(jsonb_build_object('hour', h, 'tasks', coalesce(n, 0)) order by h)
      from generate_series(0, 23) h
      left join (select hour, count(*) n from cur where hour is not null group by 1) a on a.hour = h
    ),
    'by_category', coalesce((
      select jsonb_agg(jsonb_build_object('category_id', k.id, 'name', k.name, 'color', k.color,
        'tasks', coalesce(a.n, 0), 'xp', coalesce(a.x, 0), 'prev_xp', coalesce(b.x, 0)) order by coalesce(a.x, 0) desc, k.sort_order)
      from categories k
      left join (select category_id, count(*) n, sum(xp) x from cur group by 1) a on a.category_id = k.id
      left join (select category_id, sum(xp) x from prv group by 1) b on b.category_id = k.id
      where k.user_id = uid and (k.archived_at is null or a.n is not null)
    ), '[]'::jsonb),
    'by_difficulty', (
      select jsonb_agg(jsonb_build_object('difficulty', d, 'tasks', coalesce(n, 0)) order by d)
      from unnest(enum_range(null::difficulty)) d
      left join (select difficulty, count(*) n from cur group by 1) a on a.difficulty = d
    ),
    'by_kind', jsonb_build_object(
      'routine', (select count(*) from cur where recurrence <> 'none'),
      'once', (select count(*) from cur where recurrence = 'none'),
      'personal', (select count(*) from cur where not is_group),
      'group', (select count(*) from cur where is_group)
    ),
    'top_tasks', coalesce((
      select jsonb_agg(x) from (
        select jsonb_build_object('title', title, 'tasks', count(*), 'xp', sum(xp)) x
        from cur group by task_id, title order by count(*) desc, sum(xp) desc limit 5
      ) s
    ), '[]'::jsonb),
    'daily', coalesce((
      select jsonb_agg(jsonb_build_object('date', completed_on, 'tasks', n, 'xp', x) order by completed_on)
      from (select completed_on, count(*) n, sum(xp) x from task_completions
            where user_id = uid and completed_on between p_to - 181 and p_to group by 1) s
    ), '[]'::jsonb),
    'weekly', (
      select jsonb_agg(jsonb_build_object('week', w::date, 'tasks', coalesce(n, 0), 'xp', coalesce(x, 0)) order by w)
      from generate_series(date_trunc('week', p_to::timestamp) - interval '11 weeks', date_trunc('week', p_to::timestamp), '1 week') w
      left join (select date_trunc('week', completed_on::timestamp) wk, count(*) n, sum(xp) x
                 from task_completions where user_id = uid and completed_on >= p_to - 90 group by 1) a on a.wk = w
    ),
    'records', jsonb_build_object(
      'best_day', (select jsonb_build_object('date', completed_on, 'xp', sum(xp), 'tasks', count(*))
                   from task_completions where user_id = uid group by completed_on order by sum(xp) desc, completed_on desc limit 1),
      'most_tasks_day', (select jsonb_build_object('date', completed_on, 'tasks', count(*))
                   from task_completions where user_id = uid group by completed_on order by count(*) desc, completed_on desc limit 1),
      'best_week', (select jsonb_build_object('week', wk::date, 'xp', sum(xp), 'tasks', count(*))
                   from (select date_trunc('week', completed_on::timestamp) wk, xp from task_completions where user_id = uid) w
                   group by wk order by sum(xp) desc, wk desc limit 1),
      'longest_streak', (public._streak(uid, p_to)->>'longest')::int
    )
  ) into result;
  return result;
end $$;

-- ---------------------------------------------------------------------------
-- Rechte: interne Helfer nicht von außen aufrufbar
-- ---------------------------------------------------------------------------
revoke execute on function public._streak(uuid, date) from public, anon, authenticated;
revoke execute on function public._progress_counters(uuid, date) from public, anon, authenticated;
revoke execute on function public._award_milestones(uuid, date) from public, anon, authenticated;
revoke execute on function public.get_progress(date) from public, anon;
revoke execute on function public.claim_progress(date) from public, anon;
revoke execute on function public.get_stats(date, date, text) from public, anon;
grant execute on function public.get_progress(date) to authenticated;
grant execute on function public.claim_progress(date) to authenticated;
grant execute on function public.get_stats(date, date, text) to authenticated;

-- Bestehende Konten: bisher erreichte Etappenziele still nachtragen,
-- damit beim ersten Abhaken nach dem Update kein Feuerwerk aus Altlasten kommt.
do $$ declare u uuid; begin
  for u in select distinct user_id from public.task_completions loop
    perform public._award_milestones(u, current_date);
  end loop;
end $$;
