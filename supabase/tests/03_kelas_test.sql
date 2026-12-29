do $$ begin
  assert not has_table_privilege('anon', 'public.classes', 'select'), 'anon tidak boleh baca kelas';
  assert not has_table_privilege('authenticated', 'public.class_members', 'update'), 'kelompok hanya lewat RPC';
  assert not has_function_privilege('anon', 'public.join_class(text,text)', 'execute'), 'anon tidak boleh gabung';
end $$;

-- Alur fungsional: buat, gabung, acak, tugas, ganti komting, keluar, hapus.
begin;
insert into auth.users (id, email) values
  ('00000000-0000-0000-0000-0000000000a1', 'k@x.id'), ('00000000-0000-0000-0000-0000000000a2', 'a@x.id');
set local role authenticated;
do $$
declare c uuid; kode text; n int;
  k uuid := '00000000-0000-0000-0000-0000000000a1';
  a uuid := '00000000-0000-0000-0000-0000000000a2';
begin
  perform set_config('request.jwt.claim.sub', k::text, true);
  c := public.create_class('TI A', 'Komting');
  select code into kode from public.classes where id = c;
  insert into public.class_tasks (class_id, title) values (c, 'Laporan');

  perform set_config('request.jwt.claim.sub', a::text, true);
  perform public.join_class(lower(kode), 'Ani');
  assert (select count(*) from public.class_tasks) = 1, 'anggota harus lihat tugas';
  begin
    insert into public.class_tasks (class_id, title) values (c, 'x');
    assert false, 'anggota tidak boleh menambah tugas';
  exception when insufficient_privilege then null;
  end;

  perform set_config('request.jwt.claim.sub', k::text, true);
  perform public.shuffle_class(c, 2);
  assert (select count(distinct group_no) from public.class_members where class_id = c) = 2, 'acak';
  delete from public.class_members where class_id = c and user_id = k;
  get diagnostics n = row_count;
  assert n = 0, 'komting tidak boleh keluar';
  perform public.transfer_class(c, a);
  delete from public.class_members where class_id = c and user_id = k;
  get diagnostics n = row_count;
  assert n = 1, 'mantan komting boleh keluar';

  perform set_config('request.jwt.claim.sub', a::text, true);
  delete from public.classes where id = c;
  get diagnostics n = row_count;
  assert n = 1, 'komting boleh hapus';
end $$;
rollback;

-- Data tetap untuk 02_sync_vs_rls.py: satu kelas, dua anggota, sisanya orang luar.
insert into public.classes (id, name, code, owner)
  select '00000000-0000-0000-0000-0000000000c1', 'TI B', 'SINKRON1', id from public.profiles order by id limit 1;
insert into public.class_members (class_id, user_id, display_name)
  select '00000000-0000-0000-0000-0000000000c1', id, 'uji' from public.profiles order by id limit 2;
insert into public.class_tasks (class_id, title) values ('00000000-0000-0000-0000-0000000000c1', 'Uji sinkron');
