create table public.classes (
  id uuid primary key default gen_random_uuid(),
  name text not null check (length(trim(name)) between 1 and 60),
  code text not null unique,
  owner uuid references public.profiles (id) on delete set null,
  created_at timestamptz not null default now()
);
create table public.class_members (
  class_id uuid not null references public.classes (id) on delete cascade,
  user_id uuid not null references public.profiles (id) on delete cascade,
  display_name text not null check (length(trim(display_name)) between 1 and 60),
  group_no int,
  primary key (class_id, user_id)
);
create function public.is_class_member(c uuid) returns boolean
language sql stable security definer set search_path = '' as $$
  select exists (select 1 from public.class_members m where m.class_id = c and m.user_id = auth.uid())
$$;
alter table public.classes enable row level security;
alter table public.class_members enable row level security;
create policy baca on public.classes for select to authenticated using (public.is_class_member(id));
create policy baca on public.class_members for select to authenticated using (public.is_class_member(class_id));
create policy keluar on public.class_members for delete to authenticated using (user_id = auth.uid());
revoke all on public.classes, public.class_members from anon, authenticated;
grant select on public.classes to authenticated;
grant select, delete on public.class_members to authenticated;

create function public.create_class(p_name text, p_me text) returns uuid
language plpgsql security definer set search_path = '' as $$
declare c uuid;
begin
  insert into public.classes (name, code, owner)
  values (trim(p_name), upper(substr(replace(gen_random_uuid()::text, '-', ''), 1, 8)), auth.uid()) returning id into c;
  insert into public.class_members (class_id, user_id, display_name) values (c, auth.uid(), trim(p_me));
  return c;
end $$;
create function public.join_class(p_code text, p_me text) returns uuid
language plpgsql security definer set search_path = '' as $$
declare c uuid;
begin
  select id into c from public.classes where code = upper(trim(p_code));
  if c is null or auth.uid() is null then raise exception 'Kode kelas tidak ditemukan'; end if;
  insert into public.class_members (class_id, user_id, display_name) values (c, auth.uid(), trim(p_me))
  on conflict (class_id, user_id) do update set display_name = excluded.display_name;
  return c;
end $$;
create function public.shuffle_class(p_class uuid, p_groups int) returns void
language plpgsql security definer set search_path = '' as $$
begin
  if not exists (select 1 from public.classes where id = p_class and owner = auth.uid()) then
    raise exception 'Hanya komting yang bisa mengacak';
  end if;
  if p_groups is null or p_groups < 1 or p_groups > 50 then raise exception 'Jumlah kelompok 1 sampai 50'; end if;
  update public.class_members m set group_no = (r.n - 1) % p_groups + 1
  from (select user_id, row_number() over (order by random()) as n
        from public.class_members where class_id = p_class) r
  where m.class_id = p_class and m.user_id = r.user_id;
end $$;
revoke execute on function public.create_class(text, text), public.join_class(text, text), public.shuffle_class(uuid, int) from public, anon;
grant execute on function public.create_class(text, text), public.join_class(text, text), public.shuffle_class(uuid, int) to authenticated;
