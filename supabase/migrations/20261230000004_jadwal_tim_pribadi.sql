create table public.class_schedules (
  id uuid primary key default gen_random_uuid(),
  class_id uuid not null references public.classes (id) on delete cascade,
  subject text not null check (length(trim(subject)) between 1 and 80),
  day int not null check (day between 1 and 7),
  start_time text not null check (start_time ~ '^([01][0-9]|2[0-3]):[0-5][0-9]$'),
  room text
);
create table public.personal_todos (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles (id) on delete cascade,
  title text not null,
  due date,
  done int not null default 0
);
alter table public.class_schedules enable row level security;
alter table public.personal_todos enable row level security;
create policy baca on public.class_schedules for select to authenticated using (public.is_class_member(class_id));
create policy komting on public.class_schedules for all to authenticated
  using (public.is_class_owner(class_id)) with check (public.is_class_owner(class_id));
create policy sendiri on public.personal_todos for all to authenticated
  using (user_id = auth.uid()) with check (user_id = auth.uid());
revoke all on public.class_schedules, public.personal_todos from anon, authenticated;
grant select, insert, delete on public.class_schedules to authenticated;
grant select, insert, update, delete on public.personal_todos to authenticated;

-- Kelompok hasil acak menjadi tim. Sekali per hasil acakan.
alter table public.classes add column teams_made boolean not null default false;
create function public.reset_teams_made() returns trigger
language plpgsql security definer set search_path = '' as $$
begin
  update public.classes set teams_made = false where id = new.class_id;
  return new;
end $$;
create trigger acak_ulang after update of group_no on public.class_members
  for each row execute function public.reset_teams_made();
create function public.class_teams(p_class uuid) returns void
language plpgsql security definer set search_path = '' as $$
declare k public.classes; g int; t uuid;
begin
  select * into k from public.classes where id = p_class and owner = auth.uid() for update;
  if not found then raise exception 'Hanya komting'; end if;
  if k.teams_made then raise exception 'Tim untuk acakan ini sudah dibuat'; end if;
  for g in select distinct group_no from public.class_members where class_id = p_class and group_no is not null order by 1 loop
    insert into public.teams (name, created_by, join_code)
    values (k.name || ' - Kelompok ' || g, auth.uid(), public.generate_join_code()) returning id into t;
    insert into public.team_members (team_id, user_id, role, status)
    select t, user_id, case when row_number() over (order by random()) = 1 then 'ketua' else 'anggota' end, 'aktif'
    from public.class_members where class_id = p_class and group_no = g;
  end loop;
  update public.classes set teams_made = true where id = p_class;
end $$;
revoke execute on function public.class_teams(uuid), public.reset_teams_made() from public, anon;
grant execute on function public.class_teams(uuid) to authenticated;

alter publication powersync add table public.class_schedules, public.personal_todos;
do $$
declare r record;
begin
  for r in select rolname from pg_roles where rolname like 'powersync%' loop
    execute format('grant select on public.class_schedules, public.personal_todos to %I', r.rolname);
  end loop;
end $$;
