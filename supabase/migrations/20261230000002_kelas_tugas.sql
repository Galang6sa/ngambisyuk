create table public.class_tasks (
  id uuid primary key default gen_random_uuid(),
  class_id uuid not null references public.classes (id) on delete cascade,
  title text not null check (length(trim(title)) between 1 and 120),
  due date,
  created_at timestamptz not null default now()
);
create function public.is_class_owner(c uuid) returns boolean
language sql stable security definer set search_path = '' as $$
  select exists (select 1 from public.classes k where k.id = c and k.owner = auth.uid())
$$;
alter table public.class_tasks enable row level security;
create policy baca on public.class_tasks for select to authenticated using (public.is_class_member(class_id));
create policy komting on public.class_tasks for all to authenticated
  using (public.is_class_owner(class_id)) with check (public.is_class_owner(class_id));
revoke all on public.class_tasks from anon, authenticated;
grant select, insert, delete on public.class_tasks to authenticated;

drop policy keluar on public.class_members;
-- Anggota keluar sendiri, komting mengeluarkan orang lain. Komting tidak bisa keluar.
create policy keluar on public.class_members for delete to authenticated
  using ((user_id = auth.uid()) <> public.is_class_owner(class_id));
create policy hapus on public.classes for delete to authenticated using (owner = auth.uid());
grant delete on public.classes to authenticated;

create function public.transfer_class(p_class uuid, p_user uuid) returns void
language plpgsql security definer set search_path = '' as $$
begin
  if not public.is_class_owner(p_class) or not exists
     (select 1 from public.class_members where class_id = p_class and user_id = p_user) then
    raise exception 'Tidak bisa mengganti komting';
  end if;
  update public.classes set owner = p_user where id = p_class;
end $$;
revoke execute on function public.transfer_class(uuid, uuid) from public, anon;
grant execute on function public.transfer_class(uuid, uuid) to authenticated;
