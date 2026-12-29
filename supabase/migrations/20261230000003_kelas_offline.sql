-- PowerSync butuh kolom id tunggal di setiap tabel.
alter table public.class_members add column id uuid not null default gen_random_uuid();
alter table public.class_members drop constraint class_members_pkey;
alter table public.class_members add primary key (id), add unique (class_id, user_id);

alter publication powersync add table public.classes, public.class_members, public.class_tasks;

do $$
declare r record;
begin
  for r in select rolname from pg_roles where rolname like 'powersync%' loop
    execute format('grant select on public.classes, public.class_members, public.class_tasks to %I', r.rolname);
  end loop;
end $$;
