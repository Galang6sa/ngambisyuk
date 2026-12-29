# Ngambisyuk 4: Kelas bisa dibaca offline

Dibuat dari commit 655a097 sampai 7bd2fa6. Upload file ini ke akar repo; workflow
"Terapkan update.md" menerapkannya, menggambar ulang maskot, lalu menjalankan build.

### `lib/data/schema.dart`
```dart
import 'package:powersync/powersync.dart';

/// Skema database lokal di HP. Harus sejalan dengan tabel di
/// supabase/migrations dan aturan sinkron di powersync/sync-config.yaml.
///
/// Kolom `id` dibuat otomatis oleh PowerSync. Boolean disimpan sebagai
/// integer (0/1), waktu sebagai teks ISO 8601.
final schema = Schema([
  Table('profiles', [
    Column.text('display_name'),
    Column.text('avatar_url'),
    Column.text('avatar_data'),
    Column.text('avatar_preset'),
    Column.text('created_at'),
    Column.text('updated_at'),
  ]),
  Table('teams', [
    Column.text('name'),
    Column.text('join_code'),
    Column.text('logo_data'),
    Column.text('institution_name'),
    Column.text('institution_logo'),
    Column.text('report_signers'),
    Column.text('created_by'),
    Column.text('created_at'),
    Column.text('updated_at'),
  ]),
  Table('classes', [Column.text('name'), Column.text('code'), Column.text('owner'), Column.text('created_at')]),
  Table('class_members', [
    Column.text('class_id'),
    Column.text('user_id'),
    Column.text('display_name'),
    Column.integer('group_no'),
  ]),
  Table('class_tasks', [Column.text('class_id'), Column.text('title'), Column.text('due'), Column.text('created_at')]),
  Table('team_members', [
    Column.text('team_id'),
    Column.text('user_id'),
    Column.text('role'),
    Column.text('status'),
    Column.text('joined_at'),
    Column.text('left_at'),
    Column.text('created_at'),
    Column.text('updated_at'),
  ], indexes: [
    Index.ascending('team_members_user', ['user_id']),
    Index.ascending('team_members_team', ['team_id']),
  ]),
  Table('invites', [
    Column.text('team_id'),
    Column.text('card_id'),
    Column.text('kind'),
    Column.text('token'),
    Column.text('created_by'),
    Column.text('expires_at'),
    Column.text('revoked_at'),
    Column.integer('used_count'),
    Column.text('created_at'),
    Column.text('updated_at'),
  ]),
  Table('cards', [
    Column.text('team_id'),
    Column.text('title'),
    Column.text('organizer'),
    Column.text('guidebook_url'),
    Column.text('kind'),
    Column.text('status'),
    Column.text('result'),
    Column.integer('result_rank'),
    Column.text('target'),
    Column.text('criteria'),
    Column.text('main_idea'),
    Column.text('criteria_table'),
    Column.text('prizes_table'),
    Column.text('logo_data'),
    Column.text('budget_table'),
    Column.text('report_meta'),
    Column.text('current_stage_id'),
    Column.text('archived_at'),
    Column.text('deleted_at'),
    Column.text('created_by'),
    Column.text('updated_by'),
    Column.text('created_at'),
    Column.text('updated_at'),
  ], indexes: [
    Index.ascending('cards_team', ['team_id']),
  ]),
  Table('card_pins', [
    Column.text('user_id'),
    Column.text('card_id'),
    Column.text('team_id'),
    Column.text('created_at'),
  ]),
  Table('card_participants', [
    Column.text('card_id'),
    Column.text('team_id'),
    Column.text('user_id'),
    Column.text('created_at'),
  ]),
  // Akses khusus satu card: role 'pembimbing' (lihat + komentar) atau 'tamu'
  // (anggota khusus lomba ini, bisa menulis di card ini saja).
  Table('card_access', [
    Column.text('card_id'),
    Column.text('team_id'),
    Column.text('user_id'),
    Column.text('role'),
    Column.text('added_by'),
    Column.text('created_at'),
  ], indexes: [
    Index.ascending('card_access_user', ['user_id']),
  ]),
  Table('card_stages', [
    Column.text('card_id'),
    Column.text('team_id'),
    Column.text('title'),
    Column.text('starts_at'),
    Column.text('due_at'),
    Column.integer('position'),
    Column.text('outcome'),
    Column.text('goal'),
    Column.text('criteria_table'),
    Column.text('created_at'),
    Column.text('updated_at'),
  ], indexes: [
    Index.ascending('card_stages_card', ['card_id']),
  ]),
  Table('task_categories', [
    Column.text('card_id'),
    Column.text('team_id'),
    Column.text('name'),
    Column.integer('position'),
    Column.text('created_at'),
    Column.text('updated_at'),
  ], indexes: [
    Index.ascending('task_categories_card', ['card_id']),
  ]),
  Table('tasks', [
    Column.text('card_id'),
    Column.text('team_id'),
    Column.text('category_id'),
    Column.text('stage_id'),
    Column.text('title'),
    Column.text('description'),
    Column.text('assignee_id'),
    Column.text('starts_at'),
    Column.text('due_at'),
    Column.text('done_at'),
    Column.text('done_by'),
    Column.integer('requires_attachment'),
    Column.text('review_requested_at'),
    Column.text('review_requested_by'),
    Column.text('created_by'),
    Column.text('updated_by'),
    Column.text('deleted_at'),
    Column.text('created_at'),
    Column.text('updated_at'),
  ], indexes: [
    Index.ascending('tasks_card', ['card_id']),
    Index.ascending('tasks_assignee', ['assignee_id']),
  ]),
  Table('notes', [
    Column.text('card_id'),
    Column.text('team_id'),
    Column.text('task_id'),
    Column.text('kind'),
    Column.text('body'),
    Column.text('mentions'),
    Column.text('pinned_at'),
    Column.text('author_id'),
    Column.text('deleted_at'),
    Column.text('created_at'),
    Column.text('updated_at'),
  ], indexes: [
    Index.ascending('notes_card', ['card_id']),
  ]),
  Table('files', [
    Column.text('card_id'),
    Column.text('team_id'),
    Column.text('task_id'),
    Column.text('category'),
    Column.text('folder_id'),
    Column.text('title'),
    Column.text('kind'),
    Column.text('url'),
    Column.text('storage_path'),
    Column.integer('size_bytes'),
    Column.text('mime_type'),
    Column.text('thumb_data'),
    Column.text('uploaded_by'),
    Column.text('deleted_at'),
    Column.text('created_at'),
    Column.text('updated_at'),
  ], indexes: [
    Index.ascending('files_card', ['card_id']),
  ]),
  Table('team_templates', [
    Column.text('team_id'),
    Column.text('name'),
    Column.text('kind'),
    Column.text('data'),
    Column.text('created_by'),
    Column.text('created_at'),
    Column.text('updated_at'),
  ], indexes: [
    Index.ascending('team_templates_team', ['team_id']),
  ]),
  Table('file_folders', [
    Column.text('card_id'),
    Column.text('team_id'),
    Column.text('parent_id'),
    Column.text('name'),
    Column.integer('position'),
    Column.text('created_by'),
    Column.text('created_at'),
    Column.text('updated_at'),
  ], indexes: [
    Index.ascending('file_folders_card', ['card_id']),
  ]),
  Table('meeting_polls', [
    Column.text('team_id'),
    Column.text('card_id'),
    Column.text('title'),
    Column.text('closes_at'),
    Column.text('decided_option_id'),
    Column.text('created_by'),
    Column.text('created_at'),
    Column.text('updated_at'),
  ]),
  Table('meeting_poll_options', [
    Column.text('poll_id'),
    Column.text('team_id'),
    Column.text('starts_at'),
    Column.text('ends_at'),
    Column.text('created_at'),
  ]),
  Table('meeting_poll_votes', [
    Column.text('poll_id'),
    Column.text('option_id'),
    Column.text('team_id'),
    Column.text('user_id'),
    Column.text('created_at'),
  ]),
  // Hanya di HP: perubahan yang ditolak server, supaya pengguna diberi tahu
  // alih-alih perubahannya hilang diam-diam.
  Table.localOnly('rejected_changes', [
    Column.text('table_name'),
    Column.text('row_id'),
    Column.text('operation'),
    Column.text('message'),
    Column.text('created_at'),
  ]),
  // Pengaturan di HP ini saja (tema, pengingat). id = nama pengaturan.
  Table.localOnly('app_settings', [
    Column.text('value'),
  ]),
  // Berkas yang disimpan offline di HP ini. id = id baris files.
  Table.localOnly('offline_files', [
    Column.text('card_id'),
    Column.text('local_path'),
    Column.integer('size_bytes'),
    Column.text('saved_at'),
  ]),
]);
```

### `lib/ui/kelas_screen.dart`
```dart
import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';

import '../data/backend.dart';

/// Data lokal per akun: tujuan pemakaian dan to-do pribadi (tidak disinkron).
class Pribadi {
  static Future<File> _file() async => File(
      '${(await getApplicationDocumentsDirectory()).path}/pribadi_${supabase.auth.currentUser?.id}.json');

  static Future<Map<String, dynamic>> load() async {
    final f = await _file();
    if (!await f.exists()) return {};
    return jsonDecode(await f.readAsString()) as Map<String, dynamic>;
  }

  static Future<void> save(Map<String, dynamic> data) async => (await _file()).writeAsString(jsonEncode(data));
}

Future<String?> _ask(BuildContext context, String title) {
  var value = '';
  return showDialog<String>(
    context: context,
    builder: (c) => AlertDialog(
      title: Text(title),
      content: TextField(autofocus: true, onChanged: (v) => value = v),
      actions: [FilledButton(onPressed: () => Navigator.pop(c, value.trim()), child: const Text('Simpan'))],
    ),
  ).then((v) => (v ?? '').isEmpty ? null : v);
}

class KelasScreen extends StatefulWidget {
  const KelasScreen({super.key});

  @override
  State<KelasScreen> createState() => _KelasScreenState();
}

class _KelasScreenState extends State<KelasScreen> {
  List<Map<String, dynamic>> _classes = [];
  Map<String, dynamic> _local = {};
  StreamSubscription<dynamic>? _watch;

  List<dynamic> get _todos => _local.putIfAbsent('todos', () => <dynamic>[]) as List<dynamic>;

  @override
  void initState() {
    super.initState();
    Pribadi.load().then((data) {
      if (mounted) setState(() => _local = data);
    });
    // Dibaca dari database di HP, jadi tetap tampil tanpa internet.
    _watch = db
        .watch('SELECT * FROM classes ORDER BY created_at', triggerOnTables: {'classes', 'class_members', 'class_tasks'})
        .asyncMap((classes) async => [
              for (final k in classes)
                <String, dynamic>{
                  ...k,
                  'class_members':
                      await db.getAll('SELECT * FROM class_members WHERE class_id = ?', [k['id']]),
                  'class_tasks': await db
                      .getAll('SELECT * FROM class_tasks WHERE class_id = ? ORDER BY due IS NULL, due', [k['id']]),
                },
            ])
        .listen((rows) {
      if (mounted) setState(() => _classes = rows);
    });
  }

  @override
  void dispose() {
    _watch?.cancel();
    super.dispose();
  }

  Future<void> _run(Future<dynamic> Function() action) async {
    try {
      await action();
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Gagal (perubahan kelas butuh internet): $e')));
    }
  }

  Future<void> _enter({required bool create}) async {
    final first = await _ask(context, create ? 'Nama kelas' : 'Kode kelas');
    if (first == null || !mounted) return;
    final me = await _ask(context, 'Namamu di kelas');
    if (me == null) return;
    await _run(() => supabase.rpc(create ? 'create_class' : 'join_class',
        params: {create ? 'p_name' : 'p_code': first, 'p_me': me}));
  }

  Future<void> _shuffle(String id) async {
    final n = int.tryParse(await _ask(context, 'Jumlah kelompok') ?? '');
    if (n == null) return;
    await _run(() => supabase.rpc('shuffle_class', params: {'p_class': id, 'p_groups': n}));
  }

  String? get _me => supabase.auth.currentUser?.id;

  Future<dynamic> _remove(Map<String, dynamic> k, String user) async =>
      supabase.from('class_members').delete().eq('class_id', k['id'] as String).eq('user_id', user);

  Future<bool> _sure(String question) async =>
      await showDialog<bool>(
        context: context,
        builder: (c) => AlertDialog(title: Text(question), actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Batal')),
          FilledButton(onPressed: () => Navigator.pop(c, true), child: const Text('Ya')),
        ]),
      ) ??
      false;

  Future<DateTime?> _date() => showDatePicker(
      context: context, firstDate: DateTime(2026), lastDate: DateTime(2035), helpText: 'Tenggat (boleh batal)');

  Future<void> _addTask(String id) async {
    final title = await _ask(context, 'Judul tugas');
    if (title == null || !mounted) return;
    final due = await _date();
    await _run(() async => supabase
        .from('class_tasks')
        .insert({'class_id': id, 'title': title, 'due': due?.toIso8601String().substring(0, 10)}));
  }

  Widget _class(Map<String, dynamic> k) {
    final members = [...k['class_members'] as List<dynamic>]
      ..sort((a, b) => ((a['group_no'] ?? 0) as int).compareTo((b['group_no'] ?? 0) as int));
    return Card(
      child: ExpansionTile(
        title: Text(k['name'] as String),
        subtitle: Text('Kode ${k['code']} · ${members.length} anggota'),
        children: [
          for (final m in members)
            ListTile(
              dense: true,
              title: Text(m['display_name'] as String),
              subtitle: Text(m['user_id'] == k['owner']
                  ? 'Komting'
                  : m['group_no'] == null
                      ? 'Belum ada kelompok'
                      : 'Kelompok ${m['group_no']}'),
              trailing: k['owner'] != _me || m['user_id'] == _me
                  ? null
                  : PopupMenuButton<String>(
                      onSelected: (v) async {
                        if (!await _sure('${v == 'komting' ? 'Jadikan komting' : 'Keluarkan'}: ${m['display_name']}?')) return;
                        await _run(() => v == 'komting'
                            ? supabase.rpc('transfer_class', params: {'p_class': k['id'], 'p_user': m['user_id']})
                            : _remove(k, m['user_id'] as String));
                      },
                      itemBuilder: (_) => const [
                        PopupMenuItem(value: 'komting', child: Text('Jadikan komting')),
                        PopupMenuItem(value: 'keluarkan', child: Text('Keluarkan')),
                      ],
                    ),
            ),
          for (final t in k['class_tasks'] as List<dynamic>)
            ListTile(
              leading: const Icon(Icons.assignment_outlined),
              title: Text(t['title'] as String),
              subtitle: t['due'] == null ? null : Text('Tenggat ${t['due']}'),
              trailing: k['owner'] != _me
                  ? null
                  : IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => _run(() => supabase.from('class_tasks').delete().eq('id', t['id'] as String)),
                    ),
            ),
          if (k['owner'] == _me)
            Wrap(children: [
              TextButton(onPressed: () => _addTask(k['id'] as String), child: const Text('Tambah tugas')),
              TextButton(onPressed: () => _shuffle(k['id'] as String), child: const Text('Acak kelompok')),
              TextButton(
                onPressed: () async {
                  if (await _sure('Hapus kelas ${k['name']}?')) {
                    await _run(() => supabase.from('classes').delete().eq('id', k['id'] as String));
                  }
                },
                child: const Text('Hapus kelas'),
              ),
            ])
          else
            TextButton(
              onPressed: () async {
                if (await _sure('Keluar dari ${k['name']}?')) await _run(() => _remove(k, _me!));
              },
              child: const Text('Keluar kelas'),
            ),
        ],
      ),
    );
  }

  Future<void> _saveTodos() async {
    setState(() {});
    await Pribadi.save(_local);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
          children: [
            Text('Kelas', style: Theme.of(context).textTheme.headlineSmall),
            for (final k in _classes) _class(k),
            Wrap(spacing: 8, children: [
              FilledButton(onPressed: () => _enter(create: true), child: const Text('Buat kelas')),
              OutlinedButton(onPressed: () => _enter(create: false), child: const Text('Gabung kelas')),
            ]),
            TextButton(
              onPressed: () async {
                final goal = await showDialog<String>(
                  context: context,
                  builder: (c) => SimpleDialog(title: const Text('Tab pembuka'), children: [
                    for (final o in const [('kelas', 'Kelas dan pribadi'), ('tim', 'Hari ini')])
                      SimpleDialogOption(onPressed: () => Navigator.pop(c, o.$1), child: Text(o.$2)),
                  ]),
                );
                if (goal == null) return;
                _local['goal'] = goal;
                await Pribadi.save(_local);
              },
              child: const Text('Ubah tujuan pemakaian'),
            ),
            const SizedBox(height: 24),
            Text('Pribadi (hanya di HP ini)', style: Theme.of(context).textTheme.titleLarge),
            for (final t in _todos)
              CheckboxListTile(
                title: Text(t['text'] as String),
                subtitle: t['due'] == null ? null : Text('Tenggat ${t['due']}'),
                value: t['done'] as bool,
                onChanged: (v) {
                  t['done'] = v;
                  _saveTodos();
                },
                secondary: IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () {
                    _todos.remove(t);
                    _saveTodos();
                  },
                ),
              ),
            TextButton(
              onPressed: () async {
                final text = await _ask(context, 'To-do baru');
                if (text == null || !mounted) return;
                final due = await _date();
                _todos.add({'text': text, 'done': false, 'due': due?.toIso8601String().substring(0, 10)});
                await _saveTodos();
              },
              child: const Text('Tambah to-do'),
            ),
          ],
      ),
    );
  }
}
```

### `powersync/sync-config.yaml`
```yaml
# Aturan sinkron PowerSync (Sync Streams, edition 3).
# Tempel isi file ini di dashboard PowerSync (bagian Sync Streams / sync config).
#
# PENTING: aturan ini harus sejalan dengan RLS di supabase/migrations.
# Keduanya memakai sumber izin yang sama:
#   - team_members (status 'aktif')  -> semua data tim
#   - card_access (pembimbing/tamu)  -> data satu card saja + daftar anggota tim
# Saat seseorang keluar tim atau aksesnya dicabut, barisnya berubah/hilang,
# sehingga data itu otomatis terhapus dari HP-nya pada sinkron berikutnya.
#
# Setiap perubahan di sini: jalankan bash supabase/tests/run_local.sh
# (membandingkan aturan ini dengan RLS untuk semua jenis pengguna), lalu
# validasi di dashboard PowerSync sebelum deploy.

config:
  edition: 3

with:
  my_teams: SELECT team_id FROM team_members WHERE user_id = auth.user_id() AND status = 'aktif'
  my_card_access: SELECT card_id FROM card_access WHERE user_id = auth.user_id()
  my_card_access_teams: SELECT team_id FROM card_access WHERE user_id = auth.user_id()
  my_classes: SELECT class_id FROM class_members WHERE user_id = auth.user_id()

streams:
  data_kelas:
    auto_subscribe: true
    queries:
      - SELECT * FROM classes WHERE id IN my_classes
      - SELECT * FROM class_members WHERE class_id IN my_classes
      - SELECT * FROM class_tasks WHERE class_id IN my_classes

  # Data pribadi: profil sendiri, card yang di-pin, dan keanggotaan sendiri
  # (termasuk yang sudah "keluar", supaya app tahu statusnya).
  milik_saya:
    auto_subscribe: true
    queries:
      - SELECT * FROM profiles WHERE id = auth.user_id()
      - SELECT * FROM card_pins WHERE user_id = auth.user_id()
      - SELECT * FROM team_members WHERE user_id = auth.user_id()

  # Semua data tim tempat pengguna menjadi anggota aktif.
  data_tim:
    auto_subscribe: true
    queries:
      - SELECT * FROM teams WHERE id IN my_teams
      - SELECT * FROM team_members WHERE team_id IN my_teams
      - SELECT * FROM invites WHERE team_id IN my_teams
      - SELECT * FROM cards WHERE team_id IN my_teams
      - SELECT * FROM card_participants WHERE team_id IN my_teams
      - SELECT * FROM card_access WHERE team_id IN my_teams
      - SELECT * FROM card_stages WHERE team_id IN my_teams
      - SELECT * FROM task_categories WHERE team_id IN my_teams
      - SELECT * FROM tasks WHERE team_id IN my_teams
      - SELECT * FROM notes WHERE team_id IN my_teams
      - SELECT * FROM files WHERE team_id IN my_teams
      - SELECT * FROM file_folders WHERE team_id IN my_teams
      - SELECT * FROM team_templates WHERE team_id IN my_teams
      - SELECT * FROM meeting_polls WHERE team_id IN my_teams
      - SELECT * FROM meeting_poll_options WHERE team_id IN my_teams
      - SELECT * FROM meeting_poll_votes WHERE team_id IN my_teams

  # Nama dan foto rekan setim (termasuk mantan anggota) serta pembimbing/tamu tim.
  profil_rekan:
    auto_subscribe: true
    queries:
      - SELECT profiles.* FROM profiles INNER JOIN team_members ON team_members.user_id = profiles.id WHERE team_members.team_id IN my_teams
      - SELECT profiles.* FROM profiles INNER JOIN card_access ON card_access.user_id = profiles.id WHERE card_access.team_id IN my_teams

  # Pembimbing dan tamu: hanya card yang diberikan, plus nama tim dan daftar
  # anggotanya (untuk nama dan penugasan). Tanpa undangan dan ajakan ketemu tim.
  card_khusus:
    auto_subscribe: true
    queries:
      - SELECT * FROM teams WHERE id IN my_card_access_teams
      - SELECT * FROM team_members WHERE team_id IN my_card_access_teams
      - SELECT * FROM cards WHERE id IN my_card_access
      - SELECT * FROM card_participants WHERE card_id IN my_card_access
      - SELECT * FROM card_access WHERE card_id IN my_card_access
      - SELECT * FROM card_stages WHERE card_id IN my_card_access
      - SELECT * FROM task_categories WHERE card_id IN my_card_access
      - SELECT * FROM tasks WHERE card_id IN my_card_access
      - SELECT * FROM notes WHERE card_id IN my_card_access
      - SELECT * FROM files WHERE card_id IN my_card_access
      - SELECT * FROM file_folders WHERE card_id IN my_card_access
      - SELECT profiles.* FROM profiles INNER JOIN team_members ON team_members.user_id = profiles.id WHERE team_members.team_id IN my_card_access_teams
      - SELECT profiles.* FROM profiles INNER JOIN card_access ON card_access.user_id = profiles.id WHERE card_access.card_id IN my_card_access
```

### `supabase/migrations/20261230000003_kelas_offline.sql`
```sql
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
```

### `supabase/tests/03_kelas_test.sql`
```sql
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
```
