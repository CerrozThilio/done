-- v0.8: Stabilität & Datenschutz (Ergebnis der großen Testrunde vom 2026-12-16)
--  1. Gruppenaufgaben und Gruppen kann niemand mehr hart löschen (sonst verschwinden XP anderer Mitglieder).
--  2. Aufgaben-Update prüft dieselben Regeln wie Anlegen; created_by ist unveränderlich.
--  3. Austreten: eigene Zuweisungen werden freigegeben, Besitz geht an das nächste Mitglied,
--     beim letzten Austritt wird der Einladungscode erneuert.
--  4. Einladungscodes: höchstens 10 Fehlversuche pro Stunde.
--  5. Push-Endpunkte nur bei bekannten Push-Diensten.
--  6. Konto löschen (Art. 17 DSGVO) und Daten exportieren (Art. 15/20 DSGVO) per RPC.
--  7. Gesamt-XP serverseitig (statt Summe über max. 1000 Zeilen im Client).

-- ---------------------------------------------------------------------------
-- 1. Kein hartes Löschen von Gruppenaufgaben und Gruppen
-- ---------------------------------------------------------------------------
drop policy if exists tasks_delete on public.tasks;
create policy tasks_delete on public.tasks for delete using (group_id is null and created_by = auth.uid());

drop policy if exists groups_delete on public.groups;

-- ---------------------------------------------------------------------------
-- 2. Aufgaben-Update: gleiche Regeln wie beim Anlegen, created_by fix
-- ---------------------------------------------------------------------------
drop policy if exists tasks_update on public.tasks;
create policy tasks_update on public.tasks for update using (
  (group_id is null and created_by = auth.uid()) or (group_id is not null and public.is_group_member(group_id))
) with check (
  (group_id is null and created_by = auth.uid() and (category_id is null or exists (
    select 1 from public.categories c where c.id = category_id and c.user_id = auth.uid())))
  or (group_id is not null and public.is_group_member(group_id)
      and (assignee_id is null or exists (
        select 1 from public.group_members m where m.group_id = tasks.group_id and m.user_id = assignee_id)))
);

create or replace function public._guard_task_creator()
returns trigger language plpgsql set search_path = public as $$
begin
  -- Nur Client-Rollen werden gebremst; delete_my_account() überträgt Aufgaben bewusst
  if new.created_by is distinct from old.created_by and current_user in ('authenticated', 'anon') then
    raise exception 'not allowed';
  end if;
  return new;
end $$;
drop trigger if exists tasks_guard_creator on public.tasks;
create trigger tasks_guard_creator before update on public.tasks
  for each row execute function public._guard_task_creator();

-- ---------------------------------------------------------------------------
-- 3. Austreten aufräumen
-- ---------------------------------------------------------------------------
create or replace function public._after_member_leave()
returns trigger language plpgsql security definer set search_path = public as $$
declare next_owner uuid;
begin
  -- Zuweisungen an die ausgetretene Person freigeben ("wer zuerst kommt")
  update public.tasks set assignee_id = null
   where group_id = old.group_id and assignee_id = old.user_id;

  select user_id into next_owner from public.group_members
   where group_id = old.group_id order by (role = 'owner') desc, joined_at limit 1;

  if next_owner is null then
    -- Letzte Person: alter Code darf niemandem mehr Zugang geben
    update public.groups set invite_code = upper(substr(md5(gen_random_uuid()::text), 1, 8))
     where id = old.group_id;
  elsif exists (select 1 from public.groups where id = old.group_id and created_by = old.user_id) then
    update public.groups set created_by = next_owner where id = old.group_id;
    update public.group_members set role = 'owner' where group_id = old.group_id and user_id = next_owner;
  end if;
  return old;
end $$;
drop trigger if exists group_members_after_leave on public.group_members;
create trigger group_members_after_leave after delete on public.group_members
  for each row execute function public._after_member_leave();

-- Altlasten: Zuweisungen an Personen, die nicht mehr in der Gruppe sind
update public.tasks t set assignee_id = null
 where t.group_id is not null and t.assignee_id is not null
   and not exists (select 1 from public.group_members m where m.group_id = t.group_id and m.user_id = t.assignee_id);

-- ---------------------------------------------------------------------------
-- 4. Einladungscodes: Fehlversuche begrenzen
-- ---------------------------------------------------------------------------
create table if not exists public.join_attempts (
  user_id uuid not null references auth.users(id) on delete cascade,
  at timestamptz not null default now()
);
create index if not exists join_attempts_user_idx on public.join_attempts(user_id, at);
create index if not exists join_attempts_at_idx on public.join_attempts(at);
alter table public.join_attempts enable row level security;
-- keine Policies: nur security definer

-- Ungültiger Code liefert jetzt null statt Fehler, damit der Fehlversuch gespeichert bleibt
create or replace function public.join_group(p_code text)
returns public.groups language plpgsql security definer set search_path = public as $$
declare g public.groups; cat uuid;
begin
  if auth.uid() is null then raise exception 'not authenticated'; end if;
  if (select count(*) from public.join_attempts where user_id = auth.uid() and at > now() - interval '1 hour') >= 10 then
    raise exception 'too many attempts';
  end if;
  select * into g from public.groups where invite_code = upper(regexp_replace(coalesce(p_code, ''), '\s', '', 'g'));
  if g.id is null then
    insert into public.join_attempts (user_id) values (auth.uid());
    delete from public.join_attempts where at < now() - interval '1 day';
    return null;
  end if;
  select id into cat from public.categories
    where user_id = auth.uid() and archived_at is null
      and name = case g.kind when 'partner' then 'Partner' when 'household' then 'Zuhause'
                             when 'team' then 'Sport' else 'Freunde & Familie' end
    limit 1;
  insert into public.group_members (group_id, user_id, category_id) values (g.id, auth.uid(), cat)
    on conflict do nothing;
  return g;
end $$;

-- ---------------------------------------------------------------------------
-- 5. Push nur an bekannte Push-Dienste
-- ---------------------------------------------------------------------------
create or replace function public.save_push_subscription(p_endpoint text, p_p256dh text, p_auth text, p_user_agent text default null)
returns void language plpgsql security definer set search_path = public as $$
begin
  if auth.uid() is null then raise exception 'not authenticated'; end if;
  if p_endpoint !~ '^https://(fcm\.googleapis\.com|android\.googleapis\.com|updates\.push\.services\.mozilla\.com|[a-z0-9.-]+\.notify\.windows\.com|web\.push\.apple\.com|[a-z0-9.-]+\.push\.apple\.com)/' then
    raise exception 'unsupported push endpoint';
  end if;
  insert into public.push_subscriptions (user_id, endpoint, p256dh, auth, user_agent)
  values (auth.uid(), p_endpoint, p_p256dh, p_auth, left(p_user_agent, 300))
  on conflict (endpoint) do update set
    user_id = excluded.user_id, p256dh = excluded.p256dh, auth = excluded.auth,
    user_agent = excluded.user_agent, created_at = now();
end $$;

-- Bestehende Anmeldungen bei unbekannten Diensten entfernen
delete from public.push_subscriptions
 where endpoint !~ '^https://(fcm\.googleapis\.com|android\.googleapis\.com|updates\.push\.services\.mozilla\.com|[a-z0-9.-]+\.notify\.windows\.com|web\.push\.apple\.com|[a-z0-9.-]+\.push\.apple\.com)/';

-- ---------------------------------------------------------------------------
-- 6a. Konto löschen
-- Gruppen dürfen nicht still per Kaskade verschwinden, wenn ein Konto im Dashboard gelöscht wird:
-- dann schlägt das Löschen laut fehl. Konten bitte immer über delete_my_account() löschen.
-- ---------------------------------------------------------------------------
alter table public.groups drop constraint if exists groups_created_by_fkey;
alter table public.groups add constraint groups_created_by_fkey
  foreign key (created_by) references auth.users(id) on delete restrict;

create or replace function public.delete_my_account()
returns void language plpgsql security definer set search_path = public as $$
declare uid uuid := auth.uid(); r record; heir uuid;
begin
  if uid is null then raise exception 'not authenticated'; end if;

  -- Aus allen Gruppen austreten (Trigger übergibt Besitz und gibt Zuweisungen frei)
  delete from public.group_members where user_id = uid;

  -- Gruppenaufgaben, die ich angelegt habe, bleiben für die anderen erhalten
  for r in select id, group_id from public.tasks where created_by = uid and group_id is not null loop
    select created_by into heir from public.groups where id = r.group_id and created_by <> uid;
    if heir is null then
      select user_id into heir from public.task_completions
       where task_id = r.id and user_id <> uid order by completed_on desc limit 1;
    end if;
    if heir is null then
      delete from public.tasks where id = r.id;
    else
      update public.tasks set created_by = heir where id = r.id;
    end if;
  end loop;

  -- Gruppen ohne Mitglieder, die ich angelegt habe: an jemanden mit Erledigungen übergeben, sonst löschen
  for r in select g.id from public.groups g where g.created_by = uid loop
    select user_id into heir from public.task_completions
     where group_id = r.id and user_id <> uid order by completed_on desc limit 1;
    if heir is null then
      delete from public.groups where id = r.id;
    else
      update public.groups set created_by = heir where id = r.id;
    end if;
  end loop;

  -- Alles Übrige hängt per on delete cascade am Konto
  delete from auth.users where id = uid;
end $$;

-- ---------------------------------------------------------------------------
-- 6b. Daten exportieren
-- ---------------------------------------------------------------------------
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
    'gruppen', coalesce((select jsonb_agg(jsonb_build_object('gruppe', g.name, 'rolle', m.role, 'beigetreten', m.joined_at, 'xp_bereich', m.category_id))
                from public.group_members m join public.groups g on g.id = m.group_id where m.user_id = auth.uid()), '[]'),
    'routinen', coalesce((select jsonb_agg(to_jsonb(r)) from public.routines r where r.created_by = auth.uid()), '[]'),
    'routinen_schritte', coalesce((select jsonb_agg(to_jsonb(st)) from public.routine_steps st
                join public.routines r on r.id = st.routine_id where r.created_by = auth.uid()), '[]'),
    'routinen_durchlaeufe', coalesce((select jsonb_agg(to_jsonb(r)) from public.routine_runs r where r.user_id = auth.uid()), '[]'),
    'etappenziele', coalesce((select jsonb_agg(to_jsonb(m)) from public.user_milestones m where m.user_id = auth.uid()), '[]'),
    'lebensrad_einschaetzungen', coalesce((select jsonb_agg(to_jsonb(l)) from public.life_ratings l where l.user_id = auth.uid()), '[]'),
    'bereichs_haken', coalesce((select jsonb_agg(to_jsonb(a)) from public.area_criteria_checks a where a.user_id = auth.uid()), '[]'),
    'erinnerungs_protokoll', coalesce((select jsonb_agg(to_jsonb(l)) from public.reminder_log l where l.user_id = auth.uid()), '[]'),
    'bereichs_stufen', coalesce((select jsonb_agg(to_jsonb(a)) from public.area_levels a where a.user_id = auth.uid()), '[]'),
    'push_geraete', coalesce((select jsonb_agg(jsonb_build_object('user_agent', s.user_agent, 'seit', s.created_at))
                from public.push_subscriptions s where s.user_id = auth.uid()), '[]')
  )
$$;

-- ---------------------------------------------------------------------------
-- 7. Gesamt-XP
-- ---------------------------------------------------------------------------
create or replace function public.get_total_xp()
returns integer language sql stable security definer set search_path = public as $$
  select coalesce(sum(xp), 0)::integer from public.task_completions where user_id = auth.uid()
$$;

-- ---------------------------------------------------------------------------
-- Rechte
-- ---------------------------------------------------------------------------
revoke execute on function public._after_member_leave() from public, anon, authenticated;
revoke execute on function public.join_group(text) from public, anon;
revoke execute on function public.save_push_subscription(text, text, text, text) from public, anon;
revoke execute on function public.delete_my_account() from public, anon;
revoke execute on function public.export_my_data() from public, anon;
revoke execute on function public.get_total_xp() from public, anon;
grant execute on function public.join_group(text) to authenticated;
grant execute on function public.save_push_subscription(text, text, text, text) to authenticated;
grant execute on function public.delete_my_account() to authenticated;
grant execute on function public.export_my_data() to authenticated;
grant execute on function public.get_total_xp() to authenticated;
