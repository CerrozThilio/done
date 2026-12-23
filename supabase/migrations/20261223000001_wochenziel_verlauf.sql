-- v0.8.2: Wochenziele gelten ab der Woche, in der sie gesetzt wurden
--
-- Bisher rechnete _area_full_weeks() alle vergangenen Wochen mit dem HEUTIGEN Ziel nach:
-- Wer nach 12 vollen Wochen von 3 auf 4 erhöhte, fiel auf 0. Wer senkte, bekam alte Wochen geschenkt.
-- Jetzt merkt sich Done, welches Ziel in welcher Woche galt.

create table if not exists public.area_target_history (
  category_id uuid not null references public.categories(id) on delete cascade,
  week date not null,           -- Montag, ab dem das Ziel gilt
  target smallint,              -- null = kein Ziel
  primary key (category_id, week)
);
alter table public.area_target_history enable row level security;
drop policy if exists area_target_history_select on public.area_target_history;
create policy area_target_history_select on public.area_target_history for select using (
  exists (select 1 from public.categories c where c.id = category_id and c.user_id = auth.uid()));
-- Schreiben nur über den Trigger
revoke insert, update, delete on public.area_target_history from anon, authenticated;

create or replace function public._log_area_target()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  insert into area_target_history (category_id, week, target)
  values (new.id, date_trunc('week', current_date)::date, new.weekly_target)
  on conflict (category_id, week) do update set target = excluded.target;
  return new;
end $$;
drop trigger if exists categories_log_target on public.categories;
create trigger categories_log_target after update of weekly_target on public.categories
  for each row when (new.weekly_target is distinct from old.weekly_target)
  execute function public._log_area_target();

-- Bestehende Ziele: gelten für alle bisherigen Wochen, der Stand bleibt also wie er ist
insert into public.area_target_history (category_id, week, target)
select id, date '2000-01-03', weekly_target from public.categories where weekly_target is not null
on conflict do nothing;

-- Volle Wochen in Folge, jede Woche gemessen an ihrem eigenen Ziel.
-- Wochen vor dem ersten gesetzten Ziel zählen wie bisher mit diesem ersten Ziel.
create or replace function public._area_full_weeks(p_uid uuid, p_category uuid, p_target integer, p_today date)
returns integer language plpgsql stable security definer set search_path = public as $$
declare w date := date_trunc('week', p_today)::date; this_week date := w; n integer := 0; goal integer;
begin
  if p_target is null then return 0; end if;
  for i in 0..60 loop
    if w = this_week then
      goal := p_target;
    else
      select h.target into goal from area_target_history h
        where h.category_id = p_category
        order by (h.week <= w) desc, case when h.week <= w then h.week end desc, h.week
        limit 1;
      if not found then goal := p_target; end if;
    end if;
    if goal is null or public._area_week_count(p_uid, p_category, w) < goal then
      -- Die laufende Woche darf noch offen sein
      exit when w <> this_week;
    else
      n := n + 1;
    end if;
    w := w - 7;
  end loop;
  return n;
end $$;

revoke all on function public._log_area_target() from public, anon, authenticated;
revoke all on function public._area_full_weeks(uuid, uuid, integer, date) from public, anon, authenticated;
