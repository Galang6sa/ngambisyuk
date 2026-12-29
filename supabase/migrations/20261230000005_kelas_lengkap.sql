create table public.class_announcements (
  id uuid primary key default gen_random_uuid(),
  class_id uuid not null references public.classes (id) on delete cascade,
  body text not null check (length(trim(body)) between 1 and 1000),
  created_at timestamptz not null default now()
);
create table public.class_attendance (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles (id) on delete cascade,
  schedule_id uuid not null references public.class_schedules (id) on delete cascade,
  date date not null,
  unique (user_id, schedule_id, date)
);
alter table public.class_announcements enable row level security;
alter table public.class_attendance enable row level security;
create policy baca on public.class_announcements for select to authenticated using (public.is_class_member(class_id));
create policy komting on public.class_announcements for all to authenticated
  using (public.is_class_owner(class_id)) with check (public.is_class_owner(class_id));
create policy sendiri on public.class_attendance for all to authenticated
  using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy ubah on public.classes for update to authenticated using (owner = auth.uid()) with check (owner = auth.uid());
revoke all on public.class_announcements, public.class_attendance from anon, authenticated;
grant select, insert, update, delete on public.class_announcements, public.class_attendance to authenticated;
grant update on public.class_tasks, public.class_schedules to authenticated;
grant update (name) on public.classes to authenticated;

-- Akun dihapus (profil dianonimkan): komting pindah ke anggota lain, kelas kosong dihapus.
create function public.release_classes() returns trigger
language plpgsql security definer set search_path = '' as $$
begin
  update public.classes k set owner = (select m.user_id from public.class_members m
    where m.class_id = k.id and m.user_id <> new.id limit 1) where k.owner = new.id;
  delete from public.class_members where user_id = new.id;
  delete from public.classes k where not exists (select 1 from public.class_members m where m.class_id = k.id);
  delete from public.personal_todos where user_id = new.id;
  delete from public.class_attendance where user_id = new.id;
  return new;
end $$;
revoke execute on function public.release_classes() from public, anon, authenticated;
create trigger lepas_kelas after update of display_name on public.profiles
  for each row when (new.display_name = 'Pengguna terhapus') execute function public.release_classes();

alter publication powersync add table public.class_announcements, public.class_attendance;
do $$
declare r record;
begin
  for r in select rolname from pg_roles where rolname like 'powersync%' loop
    execute format('grant select on public.class_announcements, public.class_attendance to %I', r.rolname);
  end loop;
end $$;
