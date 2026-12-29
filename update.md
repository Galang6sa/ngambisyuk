# Ngambisyuk 6: kelas lengkap dan perbaikan tampilan

Dibuat dari commit 84f8da6 sampai 71d7112. Upload file ini ke akar repo; workflow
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
  Table('class_schedules', [
    Column.text('class_id'),
    Column.text('subject'),
    Column.integer('day'),
    Column.text('start_time'),
    Column.text('room'),
  ]),
  Table('personal_todos', [Column.text('user_id'), Column.text('title'), Column.text('due'), Column.integer('done')]),
  Table('class_announcements', [Column.text('class_id'), Column.text('body'), Column.text('created_at')]),
  Table('class_attendance', [Column.text('user_id'), Column.text('schedule_id'), Column.text('date')]),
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
import '../services/reminders.dart';

const _days = ['Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat', 'Sabtu', 'Minggu'];
String? get _me => supabase.auth.currentUser?.id;
String _iso(DateTime d) => d.toIso8601String().substring(0, 10);

/// Tujuan pemakaian, disimpan per akun di HP.
class Pribadi {
  static Future<File> _file() async => File('${(await getApplicationDocumentsDirectory()).path}/pribadi_$_me.json');

  static Future<Map<String, dynamic>> load() async {
    final f = await _file();
    if (!await f.exists()) return {};
    return jsonDecode(await f.readAsString()) as Map<String, dynamic>;
  }

  static Future<void> save(Map<String, dynamic> data) async => (await _file()).writeAsString(jsonEncode(data));
}

Future<String?> _ask(BuildContext context, String title, [String initial = '']) {
  var value = initial;
  return showDialog<String>(
    context: context,
    builder: (c) => AlertDialog(
      title: Text(title),
      content: TextFormField(initialValue: initial, autofocus: true, onChanged: (v) => value = v),
      actions: [
        TextButton(onPressed: () => Navigator.pop(c), child: const Text('Batal')),
        FilledButton(onPressed: () => Navigator.pop(c, value.trim()), child: const Text('Simpan')),
      ],
    ),
  ).then((v) => (v ?? '').isEmpty ? null : v);
}

Future<bool> _sure(BuildContext context, String question) async =>
    await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(title: Text(question), actions: [
        TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Batal')),
        FilledButton(onPressed: () => Navigator.pop(c, true), child: const Text('Ya')),
      ]),
    ) ??
    false;

Future<DateTime?> _date(BuildContext context) => showDatePicker(
    context: context, firstDate: DateTime(2026), lastDate: DateTime(2035), helpText: 'Tenggat (boleh batal)');

PopupMenuButton<String> _menu(Map<String, (String, VoidCallback)> items) => PopupMenuButton<String>(
      onSelected: (v) => items[v]!.$2(),
      itemBuilder: (_) => [for (final e in items.entries) PopupMenuItem(value: e.key, child: Text(e.value.$1))],
    );

/// Kuliah hari ini, tugas seminggu ke depan, dan pengumuman terbaru di tab Hari ini.
class TodayClass extends StatelessWidget {
  const TodayClass({super.key});

  @override
  Widget build(BuildContext context) => StreamBuilder(
        stream: db.watch(
          '''
          SELECT 1 AS n, id, subject AS title, start_time || ' · ' || IFNULL(room, '-') AS info,
            EXISTS (SELECT 1 FROM class_attendance a WHERE a.schedule_id = s.id AND a.date = ? AND a.user_id = ?) AS hadir
          FROM class_schedules s WHERE day = ?
          UNION ALL SELECT 2, id, title, 'Tenggat ' || due, 0 FROM class_tasks WHERE due BETWEEN ? AND ?
          UNION ALL SELECT * FROM (SELECT 3, id, body, 'Pengumuman', 0 FROM class_announcements
            ORDER BY created_at IS NOT NULL, created_at DESC LIMIT 2)
          ''',
          parameters: [
            _iso(DateTime.now()),
            _me,
            DateTime.now().weekday,
            _iso(DateTime.now()),
            _iso(DateTime.now().add(const Duration(days: 7))),
          ],
        ),
        builder: (context, snap) {
          final rows = snap.data;
          if (rows == null || rows.isEmpty) return const SizedBox.shrink();
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: Column(children: [
              const ListTile(title: Text('Kelas hari ini', style: TextStyle(fontWeight: FontWeight.w700))),
              for (final r in rows)
                ListTile(
                  leading: Icon(switch (r['n']) { 1 => Icons.schedule, 2 => Icons.assignment_outlined, _ => Icons.campaign_outlined }),
                  title: Text(r['title'] as String),
                  subtitle: Text(r['info'] as String),
                  trailing: r['n'] != 1
                      ? null
                      : r['hadir'] == 1
                          ? const Chip(label: Text('Hadir'))
                          : OutlinedButton(
                              onPressed: () => db.execute(
                                  'INSERT INTO class_attendance (id, user_id, schedule_id, date) VALUES (uuid(), ?, ?, ?)',
                                  [_me, r['id'], _iso(DateTime.now())]),
                              child: const Text('Hadir'),
                            ),
                ),
            ]),
          );
        },
      );
}

class KelasScreen extends StatefulWidget {
  const KelasScreen({super.key});

  @override
  State<KelasScreen> createState() => _KelasScreenState();
}

class _KelasScreenState extends State<KelasScreen> {
  List<Map<String, dynamic>> _classes = [];
  List<Map<String, dynamic>> _todos = [];
  final _watches = <StreamSubscription<dynamic>>[];
  bool _personal = false;

  @override
  void initState() {
    super.initState();
    _start();
    _watches.add(db.watch('SELECT * FROM personal_todos ORDER BY done, due IS NULL, due').listen((rows) {
      if (mounted) setState(() => _todos = rows);
      unawaited(rescheduleReminders());
    }));
    Future<List<Map<String, dynamic>>> of(String sql, Object? id) => db.getAll(sql, [id]);
    _watches.add(db
        .watch('SELECT * FROM classes ORDER BY name', triggerOnTables: {
          'classes', 'class_members', 'class_tasks', 'class_schedules', 'class_announcements', 'class_attendance'
        })
        .asyncMap((classes) async => [
              for (final k in classes)
                <String, dynamic>{
                  ...k,
                  'members': await of('SELECT * FROM class_members WHERE class_id = ? ORDER BY group_no, display_name', k['id']),
                  'jadwal': await of(
                      'SELECT s.*, (SELECT COUNT(*) FROM class_attendance a WHERE a.schedule_id = s.id) AS hadir '
                      'FROM class_schedules s WHERE class_id = ? ORDER BY day, start_time',
                      k['id']),
                  'tugas': await of('SELECT * FROM class_tasks WHERE class_id = ? ORDER BY due IS NULL, due', k['id']),
                  'info': await of('SELECT * FROM class_announcements WHERE class_id = ? ORDER BY created_at DESC', k['id']),
                },
            ])
        .listen((rows) {
      if (mounted) setState(() => _classes = rows);
      unawaited(rescheduleReminders());
    }));
  }

  /// Buka bagian sesuai tujuan, dan pindahkan to-do versi lama sekali saja.
  Future<void> _start() async {
    final data = await Pribadi.load();
    for (final t in data.remove('todos') as List<dynamic>? ?? const []) {
      await db.execute('INSERT INTO personal_todos (id, user_id, title, due, done) VALUES (uuid(), ?, ?, ?, ?)',
          [_me, t['text'], t['due'], t['done'] == true ? 1 : 0]);
    }
    await Pribadi.save(data);
    if (mounted) setState(() => _personal = data['goal'] == 'pribadi');
  }

  @override
  void dispose() {
    for (final w in _watches) {
      w.cancel();
    }
    super.dispose();
  }

  Future<void> _online(Future<dynamic> Function() action) async {
    try {
      await action();
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Gagal, cek internet: $e')));
    }
  }

  Future<void> _delete(String table, Object? id, String what) async {
    if (await _sure(context, 'Hapus $what?')) await db.execute('DELETE FROM $table WHERE id = ?', [id]);
  }

  Future<void> _enter(bool create) async {
    final first = await _ask(context, create ? 'Nama kelas' : 'Kode kelas');
    if (first == null || !mounted) return;
    final me = await _ask(context, 'Namamu di kelas');
    if (me == null) return;
    await _online(() async => supabase.rpc(create ? 'create_class' : 'join_class',
        params: {create ? 'p_name' : 'p_code': first, 'p_me': me}));
  }

  Future<void> _task(Object? classId, [Map<String, dynamic>? old]) async {
    final title = await _ask(context, 'Judul tugas', old?['title'] as String? ?? '');
    if (title == null || !mounted) return;
    final picked = await _date(context);
    final due = picked == null ? old?['due'] : _iso(picked);
    old == null
        ? await db.execute('INSERT INTO class_tasks (id, class_id, title, due) VALUES (uuid(), ?, ?, ?)', [classId, title, due])
        : await db.execute('UPDATE class_tasks SET title = ?, due = ? WHERE id = ?', [title, due, old['id']]);
  }

  Future<void> _schedule(Object? classId, [Map<String, dynamic>? old]) async {
    final subject = await _ask(context, 'Mata kuliah', old?['subject'] as String? ?? '');
    if (subject == null || !mounted) return;
    final day = await showDialog<int>(
      context: context,
      builder: (c) => SimpleDialog(title: const Text('Hari'), children: [
        for (var i = 0; i < 7; i++) SimpleDialogOption(onPressed: () => Navigator.pop(c, i + 1), child: Text(_days[i])),
      ]),
    );
    if (day == null || !mounted) return;
    final hm = (old?['start_time'] as String? ?? '08:00').split(':');
    final time = await showTimePicker(context: context, initialTime: TimeOfDay(hour: int.parse(hm[0]), minute: int.parse(hm[1])));
    if (time == null || !mounted) return;
    final room = await _ask(context, 'Ruang (isi - kalau belum ada)', old?['room'] as String? ?? '');
    final start = '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
    old == null
        ? await db.execute('INSERT INTO class_schedules (id, class_id, subject, day, start_time, room) VALUES (uuid(), ?, ?, ?, ?, ?)',
            [classId, subject, day, start, room])
        : await db.execute('UPDATE class_schedules SET subject = ?, day = ?, start_time = ?, room = ? WHERE id = ?',
            [subject, day, start, room, old['id']]);
  }

  Widget _head(String text, VoidCallback? add) => ListTile(
        dense: true,
        title: Text(text, style: const TextStyle(fontWeight: FontWeight.w700)),
        trailing: add == null ? null : IconButton(tooltip: 'Tambah $text', icon: const Icon(Icons.add), onPressed: add),
      );

  Widget _class(Map<String, dynamic> k) {
    final id = k['id'];
    final owner = k['owner'] == _me;
    final members = k['members'] as List<Map<String, dynamic>>;
    Widget? edit(VoidCallback onEdit, VoidCallback onDelete) =>
        owner ? _menu({'u': ('Ubah', onEdit), 'h': ('Hapus', onDelete)}) : null;
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ExpansionTile(
        initiallyExpanded: _classes.length == 1,
        title: Text(k['name'] as String),
        subtitle: Text('Kode ${k['code']} · ${members.length} anggota'),
        children: [
          _head('Pengumuman', owner ? () async {
            final body = await _ask(context, 'Pengumuman');
            if (body != null) {
              await db.execute('INSERT INTO class_announcements (id, class_id, body, created_at) VALUES (uuid(), ?, ?, ?)',
                  [id, body, DateTime.now().toUtc().toIso8601String()]);
            }
          } : null),
          for (final a in k['info'] as List<Map<String, dynamic>>)
            ListTile(
              title: Text(a['body'] as String),
              trailing: owner
                  ? IconButton(icon: const Icon(Icons.close), onPressed: () => _delete('class_announcements', a['id'], 'pengumuman'))
                  : null,
            ),
          _head('Jadwal', owner ? () => _schedule(id) : null),
          for (final j in k['jadwal'] as List<Map<String, dynamic>>)
            ListTile(
              title: Text(j['subject'] as String),
              subtitle: Text('${_days[(j['day'] as int) - 1]} ${j['start_time']} · ${j['room'] ?? '-'} · hadir ${j['hadir']}x'),
              trailing: edit(() => _schedule(id, j), () => _delete('class_schedules', j['id'], 'jadwal')),
            ),
          _head('Tugas', owner ? () => _task(id) : null),
          for (final t in k['tugas'] as List<Map<String, dynamic>>)
            ListTile(
              title: Text(t['title'] as String),
              subtitle: t['due'] == null ? null : Text('Tenggat ${t['due']}'),
              trailing: edit(() => _task(id, t), () => _delete('class_tasks', t['id'], 'tugas')),
            ),
          _head('Anggota', null),
          for (final m in members)
            ListTile(
              dense: true,
              title: Text(m['display_name'] as String),
              subtitle: Text(m['user_id'] == k['owner'] ? 'Komting' : m['group_no'] == null ? 'Belum ada kelompok' : 'Kelompok ${m['group_no']}'),
              trailing: !owner || m['user_id'] == _me
                  ? null
                  : _menu({
                      'k': ('Jadikan komting', () async {
                        if (await _sure(context, 'Jadikan ${m['display_name']} komting?')) {
                          await _online(() async => supabase.rpc('transfer_class', params: {'p_class': id, 'p_user': m['user_id']}));
                        }
                      }),
                      'x': ('Keluarkan', () async {
                        if (await _sure(context, 'Keluarkan ${m['display_name']}?')) {
                          await _online(() async => supabase.from('class_members').delete().eq('id', m['id'] as String));
                        }
                      }),
                    }),
            ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: owner
                ? Wrap(spacing: 8, children: [
                    FilledButton.tonal(
                        onPressed: () async {
                          final n = int.tryParse(await _ask(context, 'Jumlah kelompok') ?? '');
                          if (n != null) await _online(() async => supabase.rpc('shuffle_class', params: {'p_class': id, 'p_groups': n}));
                        },
                        child: const Text('Acak kelompok')),
                    OutlinedButton(
                        onPressed: () async {
                          if (await _sure(context, 'Buat tim dari kelompok ini?')) {
                            await _online(() async => supabase.rpc('class_teams', params: {'p_class': id}));
                          }
                        },
                        child: const Text('Jadikan tim')),
                    _menu({
                      'n': ('Ubah nama kelas', () async {
                        final name = await _ask(context, 'Nama kelas', k['name'] as String);
                        if (name != null) await db.execute('UPDATE classes SET name = ? WHERE id = ?', [name, id]);
                      }),
                      'h': ('Hapus kelas', () async {
                        if (await _sure(context, 'Hapus kelas ${k['name']}?')) {
                          await _online(() async => supabase.from('classes').delete().eq('id', id as String));
                        }
                      }),
                    }),
                  ])
                : TextButton(
                    onPressed: () async {
                      if (await _sure(context, 'Keluar dari ${k['name']}?')) {
                        await _online(() async => supabase.from('class_members').delete().eq('class_id', id as String).eq('user_id', _me!));
                      }
                    },
                    child: const Text('Keluar kelas'),
                  ),
          ),
        ],
      ),
    );
  }

  Future<void> _todo([Map<String, dynamic>? old]) async {
    final title = await _ask(context, 'To-do', old?['title'] as String? ?? '');
    if (title == null || !mounted) return;
    final picked = await _date(context);
    final due = picked == null ? old?['due'] : _iso(picked);
    old == null
        ? await db.execute('INSERT INTO personal_todos (id, user_id, title, due, done) VALUES (uuid(), ?, ?, ?, 0)', [_me, title, due])
        : await db.execute('UPDATE personal_todos SET title = ?, due = ? WHERE id = ?', [title, due, old['id']]);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
        children: [
          SegmentedButton<bool>(
            segments: const [
              ButtonSegment(value: false, label: Text('Kelas'), icon: Icon(Icons.school_outlined)),
              ButtonSegment(value: true, label: Text('Pribadi'), icon: Icon(Icons.check_circle_outline)),
            ],
            selected: {_personal},
            onSelectionChanged: (v) => setState(() => _personal = v.first),
          ),
          const SizedBox(height: 16),
          if (_personal) ...[
            FilledButton.icon(onPressed: _todo, icon: const Icon(Icons.add), label: const Text('Tambah to-do')),
            if (_todos.isEmpty) const ListTile(title: Text('Belum ada to-do. Catat tugas pertamamu.')),
            for (final t in _todos)
              CheckboxListTile(
                controlAffinity: ListTileControlAffinity.leading,
                title: Text(t['title'] as String),
                subtitle: t['due'] == null ? null : Text('Tenggat ${t['due']}'),
                value: t['done'] == 1,
                onChanged: (v) => db.execute('UPDATE personal_todos SET done = ? WHERE id = ?', [v! ? 1 : 0, t['id']]),
                secondary: _menu({
                  'u': ('Ubah', () => _todo(t)),
                  'h': ('Hapus', () => _delete('personal_todos', t['id'], 'to-do')),
                }),
              ),
          ] else ...[
            if (_classes.isEmpty) const ListTile(title: Text('Belum ada kelas. Komting membuat, anggota gabung pakai kode.')),
            for (final k in _classes) _class(k),
            Wrap(spacing: 8, children: [
              FilledButton(onPressed: () => _enter(true), child: const Text('Buat kelas')),
              OutlinedButton(onPressed: () => _enter(false), child: const Text('Gabung kelas')),
            ]),
          ],
          TextButton(
            onPressed: () async {
              final goal = await showDialog<String>(
                context: context,
                builder: (c) => SimpleDialog(title: const Text('Tujuan utama'), children: [
                  for (final o in const [('kelas', 'Urusan kelas'), ('pribadi', 'Tugas pribadi'), ('tim', 'Tim dan proyek')])
                    SimpleDialogOption(onPressed: () => Navigator.pop(c, o.$1), child: Text(o.$2)),
                ]),
              );
              if (goal != null) await Pribadi.save({...await Pribadi.load(), 'goal': goal});
            },
            child: const Text('Ubah tujuan pemakaian'),
          ),
        ],
      ),
    );
  }
}
```

### `lib/ui/today_screen.dart`
```dart
import 'dart:convert';

import 'package:flutter/material.dart';

import '../data/backend.dart';
import '../data/repositories.dart';
import '../domain/labels.dart';
import 'kelas_screen.dart';
import '../domain/schedule.dart';
import '../domain/stages.dart';
import '../update/update_check.dart';
import 'activity_screen.dart';
import 'flows.dart';
import 'kit.dart';
import 'lomba_files.dart';
import 'mascot.dart';
import 'parts.dart';
import 'search_screen.dart';
import 'timeline_screen.dart';
import 'task_sheet.dart';
import 'theme.dart';
import 'visuals.dart';
import 'widgets.dart';

/// Beranda "Hari ini": satu kalimat ringkasan dulu (yang paling penting di
/// posisi pertama, Serial Position Effect), lalu tugasku, deadline, dan card
/// yang di-pin. Setiap bagian dibatasi supaya mudah dipindai (Miller's Law).
class TodayScreen extends StatefulWidget {
  const TodayScreen({
    super.key,
    required this.update,
    required this.onUpdate,
    required this.onDismissUpdate,
    required this.onProfile,
  });

  final AvailableUpdate? update;
  final ValueChanged<AvailableUpdate> onUpdate;
  final VoidCallback onDismissUpdate;
  final VoidCallback onProfile;

  @override
  State<TodayScreen> createState() => _TodayScreenState();
}

class _TodayScreenState extends State<TodayScreen> {
  static const _taskLimit = 5;
  bool _allTasks = false;

  Future<void> _toggle(Map<String, dynamic> task, bool done, int openCount) async {
    final id = task['id'] as String;
    final ok = await runAction(context, () => taskRepo.setDone(id, done));
    if (!ok || !mounted || !done) return;
    if (openCount == 1) {
      // Tugas terakhir beres: momen puncak dirayakan (Peak-End Rule).
      await showCelebration(context,
          title: 'Tugasmu habis', message: 'Semua tugas yang dibagi ke kamu sudah selesai.', who: Cast.heksa);
    } else {
      showMessage(context, 'Tugas selesai', actionLabel: 'Batal', onAction: () => taskRepo.setDone(id, false));
    }
  }

  @override
  Widget build(BuildContext context) {
    final update = widget.update;
    return SafeArea(
      bottom: false,
      child: AppearScope(
        child: Live<String?>(
          stream: todayRepo.watchMyName,
          builder: (context, name) => Live<Rows>(
            stream: teamRepo.watchMyTeams,
            builder: (context, teams) => Live<int>(
              stream: todayRepo.watchActiveCount,
              builder: (context, activeCount) => Live<Rows>(
            stream: todayRepo.watchMyOpenTasks,
            builder: (context, tasks) => Live<Rows>(
              stream: todayRepo.watchUpcomingStages,
              builder: (context, stages) {
                final shown = _allTasks ? tasks : tasks.take(_taskLimit).toList();
                final top = <Widget>[
                  Appear(index: 0, child: const _Header()),
                  if (update != null) ...[
                    const SizedBox(height: 16),
                    _UpdateCard(
                      update: update,
                      onUpdate: () => widget.onUpdate(update),
                      onDismiss: widget.onDismissUpdate,
                    ),
                  ],
                  const _RejectedCard(),
                  const SizedBox(height: 16),
                ];
                // Belum punya tim: satu sambutan saja, tanpa bagian kosong.
                if (teams.isEmpty) {
                  return ListView(
                    padding: const EdgeInsets.fromLTRB(hPage, 8, hPage, hNavClearance),
                    children: [...top, const TodayClass(), const _ReviewQueue(), const Appear(index: 1, child: _Welcome())],
                  );
                }
                return ListView(
                  padding: const EdgeInsets.fromLTRB(hPage, 8, hPage, hNavClearance),
                  children: [
                    ...top,
                    const TodayClass(),
                    Appear(index: 1, child: _Hero(name: name, tasks: tasks, stages: stages, activeCount: activeCount)),
                    // Belum ada lomba berjalan: satu ajakan, bukan tiga bagian kosong.
                    if (activeCount == 0) ...[
                      const SizedBox(height: 12),
                      const Appear(index: 2, child: _StartLomba()),
                    ],
                    if (tasks.isNotEmpty) ...[
                      Appear(
                        index: 2,
                        child: SectionTitle(
                          'Tugasku',
                          count: tasks.length,
                          action: tasks.length > _taskLimit ? (_allTasks ? 'Ringkas' : 'Semua') : null,
                          onAction: () => setState(() => _allTasks = !_allTasks),
                        ),
                      ),
                      const SwipeTip(),
                      Appear(
                        index: 3,
                        child: FlatCard(
                          padding: const EdgeInsets.fromLTRB(6, 6, 14, 6),
                          child: Column(children: [
                            for (var i = 0; i < shown.length; i++) ...[
                              if (i > 0) Divider(height: 1, indent: 52, color: context.hc.line),
                              _myTaskRow(shown[i], tasks.length),
                            ],
                          ]),
                        ),
                      ),
                      if (!_allTasks && tasks.length > _taskLimit)
                        Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Text(
                            '+${tasks.length - _taskLimit} tugas lain',
                            textAlign: TextAlign.center,
                            style: context.tt.bodySmall?.copyWith(color: context.hc.ink3),
                          ),
                        ),
                    ],
                    const _ReviewQueue(),
                    // Tahap aktif tiap lomba: fokus tahap langsung terlihat.
                    const _StageNow(),
                    const _Unassigned(),
                    // Bagian tanpa isi disembunyikan.
                    if (stages.isNotEmpty) ...[
                      Appear(index: 4, child: const SectionTitle('Deadline terdekat')),
                      Appear(index: 5, child: _Deadlines(stages: stages)),
                    ],
                    const Appear(index: 6, child: _Pinned()),
                    const _Activity(),
                  ],
                );
              },
            ),
          ),
            ),
          ),
        ),
      ),
    );
  }


  Widget _myTaskRow(Map<String, dynamic> t, int openCount) {
    final needs = asInt(t['requires_attachment']) == 1;
    final attach = () => attachFlow(
          context,
          cardId: t['card_id'] as String,
          teamId: t['team_id'] as String,
          taskId: t['id'] as String,
          title: t['title'] as String? ?? '',
        );
    return SwipeTask(
      id: t['id'] as String,
      onRight: needs ? attach : () => _toggle(t, true, openCount),
      rightLabel: needs ? 'Lampirkan' : 'Selesai',
      rightIcon: needs ? Icons.attach_file_rounded : Icons.check_rounded,
      onLeft: () => postponeTaskFlow(context, t),
      leftLabel: postponeLabel(parseTime(t['due_at'])),
      child: TaskRow(
      title: t['title'] as String? ?? '',
      done: false,
      needsAttachment: needs,
      onToggle: (v) => _toggle(t, v, openCount),
      onAttach: attach,
      onTap: () => openCard(context, t['card_id'] as String),
      meta: [
        Text(
          t['card_title'] as String? ?? '',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: context.tt.bodySmall?.copyWith(color: context.hc.ink3),
        ),
        if (parseTime(t['due_at']) != null) dueTag(parseTime(t['due_at'])),
      ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final now = DateTime.now();
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        Expanded(child: Text('Hari ini', style: context.tt.displayLarge)),
        CircleIconButton(
          icon: Icons.search_rounded,
          tooltip: 'Cari',
          size: 44,
          onPressed: () => Navigator.push(context, MaterialPageRoute<void>(builder: (_) => const SearchScreen())),
        ),
        const SizedBox(width: 6),
        // Lonceng menggantikan ikon jadwal; jadwal dibuka dari judul "Tahap
        // sekarang" dan dari panel tombol +.
        const ActivityBell(),
        const SizedBox(width: 12),
        const ProfileButton(),
      ]),
      const SizedBox(height: 6),
      Row(children: [
        Dot(hc.tone(Tone.coral).strong),
        const SizedBox(width: 8),
        Expanded(child: Text(longDate(now), style: context.tt.titleSmall?.copyWith(color: hc.ink2))),
        const SyncChip(),
      ]),
    ]);
  }
}

/// Kartu jangkar gelap: satu kalimat yang merangkum hari ini (Chunking +
/// Selective Attention). Bagian penting ditulis terang, sisanya redup.
class _Hero extends StatelessWidget {
  const _Hero({required this.name, required this.tasks, required this.stages, required this.activeCount});

  final String? name;
  final Rows tasks;
  final Rows stages;

  /// Jumlah lomba yang masih berjalan.
  final int activeCount;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final now = DateTime.now();
    final open = tasks.length;
    final overdue = tasks.where((t) {
      final due = parseTime(t['due_at']);
      return due != null && due.isBefore(now);
    }).length;
    final next = stages.isEmpty ? null : stages.first;
    final nextDue = next == null ? null : parseTime(next['due_at']);

    final coral = hc.tone(Tone.coral).strong;
    TextSpan plain(String s) => TextSpan(text: s);
    TextSpan hi(String s, [Color? color]) =>
        TextSpan(text: s, style: TextStyle(color: color ?? hc.onAnchor, fontWeight: FontWeight.w800));

    // Fakta paling mendesak dulu: jumlah tugas dan yang lewat tenggat, lalu
    // tahap terdekat di baris sendiri. Tanpa sapaan supaya cepat dibaca.
    final spans = <InlineSpan>[];
    if (open == 0 && next == null) {
      if (activeCount == 0) {
        spans.addAll([hi('Belum ada proyek berjalan.'), plain(' Tambah proyek lewat tombol +.')]);
      } else {
        spans.addAll([hi('Belum ada tugas untukmu.'), plain(' Tugas yang dibagi ke kamu muncul di sini.')]);
      }
    } else {
      if (open > 0) {
        spans.addAll([hi('$open tugas', Brand.lime), plain(' untukmu')]);
        if (overdue > 0) spans.addAll([plain(', '), hi('$overdue lewat tenggat', coral)]);
        spans.add(plain('.'));
      } else {
        spans.add(plain('Tugasmu sudah beres.'));
      }
      if (next != null && nextDue != null) {
        spans.addAll([
          plain('\n'),
          hi(next['title'] as String? ?? 'Tahap berikutnya'),
          plain(' · ${next['card_title'] as String? ?? 'lomba'}, '),
          hi(relativeDays(nextDue), nextDue.isBefore(now) ? coral : null),
          plain('.'),
        ]);
      }
    }

    final Pose pose;
    if (open == 0 && next == null) {
      pose = Pose.tidur;
    } else {
      pose = poseFor(overdue: overdue, due: nextDue, done: 0, total: open == 0 ? 0 : open);
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(hRadius),
      child: Container(
        color: hc.anchor,
        child: Stack(children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 22, 22, 26),
            child: Padding(
              padding: const EdgeInsets.only(right: 84),
              child: Text.rich(
                TextSpan(children: spans),
                style: context.tt.headlineSmall?.copyWith(color: hc.onAnchorMuted, height: 1.35),
              ),
            ),
          ),
          Positioned(
            right: -14,
            bottom: -22,
            child: Mascot(pose == Pose.normal ? Pose.halo : pose, who: Cast.heksa, size: 112, onDark: true),
          ),
        ]),
      ),
    );
  }
}

class _Deadlines extends StatelessWidget {
  const _Deadlines({required this.stages});

  final Rows stages;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    if (stages.isEmpty) return const SizedBox.shrink();
    final scale = (MediaQuery.textScalerOf(context).scale(16) / 16).clamp(1.0, 1.6).toDouble();
    final items = stages.take(8).toList();
    return SizedBox(
      height: 168 * scale,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, i) {
          final s = items[i];
          final due = parseTime(s['due_at'])!;
          final tone = dueTone(due);
          final bg = tone == Tone.neutral ? hc.card : hc.tone(tone).strong;
          final (big, small) = countdownParts(due);
          return SizedBox(
            width: 176,
            child: FlatCard(
              color: bg,
              padding: const EdgeInsets.all(16),
              onTap: () => openCard(context, s['card_id'] as String),
              semanticLabel: '${s['title']}, ${relativeDays(due)}',
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(big, style: context.tt.displayMedium?.copyWith(color: onColor(bg), height: 1)),
                if (small.isNotEmpty) Text(small, style: context.tt.labelMedium?.copyWith(color: onColor(bg).withValues(alpha: 0.7))),
                const Spacer(),
                Text(s['title'] as String? ?? '', maxLines: 2, overflow: TextOverflow.ellipsis, style: context.tt.titleSmall?.copyWith(color: onColor(bg))),
                Text(
                  s['card_title'] as String? ?? '',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.tt.bodySmall?.copyWith(color: onColor(bg).withValues(alpha: 0.7)),
                ),
              ]),
            ),
          );
        },
      ),
    );
  }
}

/// Lomba yang sedang berjalan, digeser ke samping: beranda tidak kosong
/// walau belum ada tugas yang ditugaskan ke kamu.
/// Kartu "Tahap sekarang": satu baris per lomba berjalan berisi tahap aktif,
/// goal-nya, sisa hari, dan progres tugas tahap itu. Menggantikan carousel
/// lomba yang tinggi supaya Tugasku tetap di atas.
class _StageNow extends StatelessWidget {
  const _StageNow();

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    return Live<Rows>(
      stream: todayRepo.watchStageNow,
      builder: (context, rows) {
        final byCard = <String, List<Map<String, dynamic>>>{};
        for (final r in rows) {
          byCard.putIfAbsent(r['card_id'] as String, () => []).add(r);
        }
        final items = <CurrentStage>[];
        for (final stages in byCard.values) {
          final pick = pickCurrentStage(stages, manualId: stages.first['current_stage_id'] as String?);
          if (pick.stage != null) items.add(pick);
        }
        if (items.isEmpty) return const SizedBox.shrink();
        DateTime keyOf(CurrentStage c) => parseTime(c.stage!['due_at']) ?? DateTime(9999);
        items.sort((a, b) => keyOf(a).compareTo(keyOf(b)));
        final shown = items.take(4).toList();
        return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          SectionTitle(
            'Tahap sekarang',
            count: items.length,
            action: 'Jadwal',
            onAction: () => openTimeline(context, title: 'Jadwalku'),
          ),
          FlatCard(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: Column(children: [
              for (var i = 0; i < shown.length; i++) ...[
                if (i > 0) Divider(height: 1, color: hc.line),
                _stageRow(context, shown[i]),
              ],
            ]),
          ),
        ]);
      },
    );
  }

  Widget _stageRow(BuildContext context, CurrentStage pick) {
    final hc = context.hc;
    final s = pick.stage!;
    final kind = kindVisual(s['kind'] as String?);
    final done = asInt(s['done']);
    final total = asInt(s['total']);
    final goal = (s['goal'] as String? ?? '').trim();
    final due = parseTime(s['due_at']);
    return Pressable(
      onTap: () => openCard(context, s['card_id'] as String),
      semanticLabel: '${s['card_title'] ?? 'Lomba'}, tahap ${s['title'] ?? ''}',
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          IconTile(kind.icon, tone: kind.tone, size: 40),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(s['card_title'] as String? ?? 'Proyek',
                  maxLines: 1, overflow: TextOverflow.ellipsis, style: context.tt.titleSmall),
              const SizedBox(height: 2),
              Text(
                pick.waiting ? '${s['title'] ?? 'Tahap'} · menunggu hasil' : '${s['title'] ?? 'Tahap'}${total > 0 ? ' · $done/$total tugas' : ''}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.tt.bodySmall?.copyWith(color: hc.ink2),
              ),
              if (goal.isNotEmpty)
                Text('Goal: $goal', maxLines: 1, overflow: TextOverflow.ellipsis,
                    style: context.tt.bodySmall?.copyWith(color: hc.ink3)),
              if (total > 0) ...[
                const SizedBox(height: 6),
                ClipRRect(
                  borderRadius: BorderRadius.circular(99),
                  child: LinearProgressIndicator(
                    value: done / total,
                    minHeight: 5,
                    backgroundColor: hc.muted,
                    color: hc.tone(kind.tone).strong,
                  ),
                ),
              ],
            ]),
          ),
          const SizedBox(width: 8),
          if (!pick.waiting && due != null) dueTag(due),
        ]),
      ),
    );
  }
}

/// Tugas yang belum punya penanggung jawab: ajakan membagi tugas.
class _Unassigned extends StatelessWidget {
  const _Unassigned();

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    return Live<String?>(
      stream: () => accountRepo.watchSetting(_dismissKey),
      builder: (context, dismissedRaw) => Live<Rows>(
      stream: activityRepo.watchUnassigned,
      builder: (context, all) {
        // Ditutup per lomba; muncul lagi kalau jumlah tugas tanpa PJ bertambah.
        final dismissed = _decodeDismissed(dismissedRaw);
        final rows = all.where((r) => asInt(r['n']) > (dismissed[r['id']] ?? 0)).toList();
        if (rows.isEmpty) return const SizedBox.shrink();
        final total = rows.fold<int>(0, (s, r) => s + asInt(r['n']));
        return Padding(
          padding: const EdgeInsets.only(top: 12),
          child: FlatCard(
            color: hc.tone(Tone.coral).soft,
            padding: const EdgeInsets.all(14),
            onTap: () async {
              final cardId = rows.length == 1
                  ? rows.first['id'] as String
                  : await showOptionsSheet<String>(
                      context,
                      title: 'Bagi tugas di proyek mana?',
                      options: [
                        for (final r in rows)
                          SheetOption(r['id'] as String, r['title'] as String? ?? 'Proyek', Icons.emoji_events_rounded,
                              subtitle: '${asInt(r['n'])} tugas belum ada PJ', tone: Tone.coral),
                      ],
                    );
              if (cardId != null && context.mounted) await openCard(context, cardId);
            },
            child: Row(children: [
              const IconTile(Icons.person_search_rounded, tone: Tone.coral, size: 40, strong: true),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  '$total tugas belum ada penanggung jawab${rows.length > 1 ? ' di ${rows.length} lomba' : ''}. Bagi sekarang?',
                  style: context.tt.titleSmall?.copyWith(color: hc.tone(Tone.coral).ink),
                ),
              ),
              IconButton(
                tooltip: 'Tutup',
                icon: Icon(Icons.close_rounded, color: hc.tone(Tone.coral).ink),
                onPressed: () {
                  final next = {...dismissed, for (final r in rows) r['id'] as String: asInt(r['n'])};
                  accountRepo.setSetting(_dismissKey, jsonEncode(next));
                },
              ),
            ]),
          ),
        );
      },
      ),
    );
  }

  static const _dismissKey = 'tutup_tanpa_pj';

  static Map<String, int> _decodeDismissed(String? raw) {
    if (raw == null) return const {};
    try {
      final m = jsonDecode(raw);
      if (m is Map) return {for (final e in m.entries) '${e.key}': e.value is int ? e.value as int : 0};
    } catch (_) {}
    return const {};
  }
}

/// Apa yang baru di tim: catatan, tugas selesai, dan berkas dari beberapa hari terakhir.
class _Activity extends StatelessWidget {
  const _Activity();

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    return Live<Rows>(
      stream: activityRepo.watchRecent,
      builder: (context, rows) {
        if (rows.isEmpty) return const SizedBox.shrink();
        return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          SectionTitle(
            'Aktivitas terbaru',
            action: 'Semua',
            onAction: () => Navigator.push(context, MaterialPageRoute<void>(builder: (_) => const ActivityScreen())),
          ),
          FlatCard(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
            child: Column(children: [
              for (var i = 0; i < rows.length; i++) ...[
                if (i > 0) Divider(height: 1, indent: 58, color: hc.line),
                InkWell(
                  onTap: () => openCard(context, rows[i]['card_id'] as String),
                  borderRadius: BorderRadius.circular(16),
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Avatar(rows[i]['who'] as String?, userId: rows[i]['who_id'] as String?, size: 36),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(_activityLine(rows[i]), maxLines: 2, overflow: TextOverflow.ellipsis, style: context.tt.bodyMedium),
                          Text(
                            '${rows[i]['card_title'] ?? ''} · ${relativeTime(parseTime(rows[i]['at']))}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: context.tt.bodySmall?.copyWith(color: hc.ink3),
                          ),
                        ]),
                      ),
                    ]),
                  ),
                ),
              ],
            ]),
          ),
        ]);
      },
    );
  }
}

String _activityLine(Map<String, dynamic> r) {
  final who = r['who_id'] == currentUserId ? 'Kamu' : (r['who'] as String? ?? 'Seseorang');
  final text = (r['text'] as String? ?? '').replaceAll('\n', ' ');
  return switch (r['type']) {
    'catatan' => switch (r['sub']) {
        'keputusan' => '$who memutuskan: $text',
        'masukan' => '$who memberi masukan: $text',
        _ => '$who menulis: $text',
      },
    'selesai' => '$who menyelesaikan "$text"',
    'berkas' => '$who menambah berkas "$text"',
    _ => text,
  };
}

/// "3 jam lalu", "kemarin", atau tanggal.
String relativeTime(DateTime? t) {
  if (t == null) return '';
  final diff = DateTime.now().difference(t);
  if (diff.inMinutes < 1) return 'baru saja';
  if (diff.inMinutes < 60) return '${diff.inMinutes} menit lalu';
  if (diff.inHours < 24) return '${diff.inHours} jam lalu';
  if (diff.inDays == 1) return 'kemarin';
  return '${diff.inDays} hari lalu';
}

/// Untuk pembimbing: tugas yang minta direview dan belum diberi masukan.
class _ReviewQueue extends StatelessWidget {
  const _ReviewQueue();

  @override
  Widget build(BuildContext context) {
    return Live<Rows>(
      stream: todayRepo.watchReviewQueue,
      builder: (context, rows) {
        if (rows.isEmpty) return const SizedBox.shrink();
        return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          SectionTitle('Minta review', count: rows.length),
          FlatCard(
            padding: EdgeInsets.zero,
            child: Column(children: [
              for (var i = 0; i < rows.length; i++) ...[
                if (i > 0) Divider(height: 1, indent: 66, color: context.hc.line),
                Pressable(
                  onTap: () => openCard(context, rows[i]['card_id'] as String),
                  semanticLabel: 'Review ${rows[i]['title']}',
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(14, 12, 12, 12),
                    child: Row(children: [
                      const IconTile(Icons.rate_review_rounded, tone: Tone.lavender, size: 40),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(rows[i]['title'] as String? ?? 'Tugas', style: context.tt.titleSmall),
                          Text(
                            '${rows[i]['card_title'] ?? 'Lomba'} · diminta ${rows[i]['requester_name'] ?? 'anggota'}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: context.tt.bodySmall?.copyWith(color: context.hc.ink3),
                          ),
                        ]),
                      ),
                      Icon(Icons.chevron_right_rounded, color: context.hc.ink3),
                    ]),
                  ),
                ),
              ],
            ]),
          ),
        ]);
      },
    );
  }
}

class _Pinned extends StatelessWidget {
  const _Pinned();

  @override
  Widget build(BuildContext context) {
    return Live<Rows>(
      stream: todayRepo.watchPinnedCards,
      builder: (context, cards) {
        // Kosong = tidak ditampilkan sama sekali; pin dikenalkan lewat ikonnya
        // di halaman lomba.
        if (cards.isEmpty) return const SizedBox.shrink();
        return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          SectionTitle('Di-pin', count: cards.length),
          TwoColumnGrid(children: [
            for (final c in cards) _PinnedFolder(card: c),
          ]),
        ]);
      },
    );
  }
}

/// Sambutan saat belum punya tim: satu ajakan dengan dua jalan.
class _Welcome extends StatelessWidget {
  const _Welcome();

  @override
  Widget build(BuildContext context) {
    return FlatCard(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        const Center(
          child: MascotGroup([(Cast.heksa, Pose.normal), (Cast.semi, Pose.halo), (Cast.koko, Pose.normal)], size: 130),
        ),
        const SizedBox(height: 16),
        Text('Mulai dari tim', textAlign: TextAlign.center, style: context.tt.titleLarge),
        const SizedBox(height: 6),
        Text(
          'Buat tim lalu bagikan kodenya, atau masukkan kode dari ketuamu. Proyek, tugas, dan deadline tim muncul di sini.',
          textAlign: TextAlign.center,
          style: context.tt.bodyLarge?.copyWith(color: context.hc.ink3),
        ),
        const SizedBox(height: 18),
        PillButton(
          label: 'Buat tim',
          icon: Icons.group_add_rounded,
          kind: PillKind.accent,
          large: true,
          expand: true,
          onPressed: () => createTeamFlow(context),
        ),
        const SizedBox(height: 10),
        PillButton(
          label: 'Gabung dengan kode',
          icon: Icons.key_rounded,
          kind: PillKind.soft,
          expand: true,
          onPressed: () => joinFlow(context),
        ),
      ]),
    );
  }
}

/// Sudah punya tim tapi belum ada lomba berjalan: satu tombol.
class _StartLomba extends StatelessWidget {
  const _StartLomba();

  @override
  Widget build(BuildContext context) {
    return FlatCard(
      padding: const EdgeInsets.fromLTRB(16, 14, 14, 14),
      child: Row(children: [
        const IconTile(Icons.emoji_events_rounded, tone: Tone.lime, size: 40),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            'Tahap, tugas, dan persyaratannya dibuat otomatis dari jenis lomba.',
            style: context.tt.bodyMedium?.copyWith(color: context.hc.ink2),
          ),
        ),
        const SizedBox(width: 10),
        PillButton(label: 'Tambah proyek', kind: PillKind.accent, onPressed: () => startNewCard(context)),
      ]),
    );
  }
}

class _PinnedFolder extends StatelessWidget {
  const _PinnedFolder({required this.card});

  final Map<String, dynamic> card;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final kind = kindVisual(card['kind'] as String?);
    final bg = hc.tone(kind.tone).strong;
    final fg = onColor(bg);
    final done = asInt(card['task_done']);
    final total = asInt(card['task_total']);
    final nextDue = parseTime(card['next_due']);
    return FolderCard(
      color: bg,
      onTap: () => openCard(context, card['id'] as String),
      semanticLabel: 'Buka ${card['title']}',
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(color: fg.withValues(alpha: 0.14), borderRadius: BorderRadius.circular(12)),
          child: Icon(kind.icon, size: 20, color: fg),
        ),
        const SizedBox(height: 12),
        Text(card['title'] as String? ?? '', maxLines: 2, overflow: TextOverflow.ellipsis, style: context.tt.titleMedium?.copyWith(color: fg)),
        const SizedBox(height: 2),
        Text(
          card['next_stage'] == null
              ? (cardStatusLabels[card['status']] ?? '')
              : '${card['next_stage']}${nextDue == null ? '' : ' · ${relativeDays(nextDue)}'}',
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: context.tt.bodySmall?.copyWith(color: fg.withValues(alpha: 0.75)),
        ),
        const Spacer(),
        const SizedBox(height: 12),
        ProgressSegments(done: done, total: total, fill: fg, track: fg.withValues(alpha: 0.18), height: 6),
      ]),
    );
  }
}

class _UpdateCard extends StatelessWidget {
  const _UpdateCard({required this.update, required this.onUpdate, required this.onDismiss});

  final AvailableUpdate update;
  final VoidCallback onUpdate;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    return FlatCard(
      color: Brand.blue,
      padding: const EdgeInsets.all(16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          const IconTile(Icons.system_update_rounded, tone: Tone.lime, size: 40, strong: true),
          const SizedBox(width: 12),
          Expanded(
            child: Text('Versi baru siap dipasang (${update.tag})', style: context.tt.titleSmall?.copyWith(color: Brand.white)),
          ),
        ]),
        const SizedBox(height: 12),
        Row(children: [
          PillButton(label: 'Unduh', icon: Icons.download_rounded, kind: PillKind.accent, onPressed: onUpdate),
          const SizedBox(width: 8),
          PillButton(label: 'Nanti', kind: PillKind.onAnchor, onPressed: onDismiss),
        ]),
      ]),
    );
  }
}

/// Perubahan yang ditolak server (mis. dikeluarkan dari tim saat offline).
class _RejectedCard extends StatelessWidget {
  const _RejectedCard();

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    return Live<Rows>(
      stream: rejectedRepo.watch,
      builder: (context, rows) {
        if (rows.isEmpty) return const SizedBox.shrink();
        return Padding(
          padding: const EdgeInsets.only(top: 16),
          child: FlatCard(
            color: hc.tone(Tone.coral).soft,
            padding: const EdgeInsets.fromLTRB(10, 12, 16, 14),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                const Mascot(Pose.panik, who: Cast.koko, size: 60),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '${rows.length} perubahan ditolak server dan tidak tersimpan.',
                    style: context.tt.titleSmall?.copyWith(color: hc.tone(Tone.coral).ink),
                  ),
                ),
              ]),
              const SizedBox(height: 10),
              Row(children: [
                PillButton(label: 'Lihat', kind: PillKind.soft, onPressed: () => _showDetails(context, rows)),
                const SizedBox(width: 8),
                PillButton(label: 'Mengerti', onPressed: rejectedRepo.clear),
              ]),
            ]),
          ),
        );
      },
    );
  }

  void _showDetails(BuildContext context, Rows rows) {
    showHihuSheet<void>(
      context,
      builder: (sheetContext) => SheetBody(
        title: 'Perubahan yang ditolak',
        message: 'Biasanya karena aksesmu berubah saat HP offline, atau lombanya sudah diarsipkan orang lain.',
        children: [
          for (final r in rows)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: FlatCard(
                padding: const EdgeInsets.all(14),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('${r['message'] ?? 'Ditolak'}', style: sheetContext.tt.bodyMedium),
                  const SizedBox(height: 4),
                  Text(
                    '${r['table_name']} · ${r['operation']}',
                    style: sheetContext.tt.bodySmall?.copyWith(color: sheetContext.hc.ink3),
                  ),
                ]),
              ),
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
      - SELECT * FROM class_schedules WHERE class_id IN my_classes
      - SELECT * FROM personal_todos WHERE user_id = auth.user_id()
      - SELECT * FROM class_announcements WHERE class_id IN my_classes
      - SELECT * FROM class_attendance WHERE user_id = auth.user_id()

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

### `supabase/migrations/20261230000005_kelas_lengkap.sql`
```sql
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
insert into public.class_schedules (class_id, subject, day, start_time)
  values ('00000000-0000-0000-0000-0000000000c1', 'Basis Data', 1, '08:00');
insert into public.personal_todos (user_id, title) select id, 'pribadi' from public.profiles order by id limit 1;
begin;
update public.class_members set group_no = 1 where class_id = '00000000-0000-0000-0000-0000000000c1';
select set_config('request.jwt.claim.sub', owner::text, true) from public.classes where code = 'SINKRON1';
set local role authenticated;
select public.class_teams('00000000-0000-0000-0000-0000000000c1');
do $$ begin
  assert (select count(*) from public.teams where name = 'TI B - Kelompok 1') = 1, 'tim kelompok terbentuk';
  begin
    perform public.class_teams('00000000-0000-0000-0000-0000000000c1');
    raise exception 'dobel';
  exception when raise_exception then assert sqlerrm like '%sudah dibuat%', sqlerrm;
  end;
end $$;
rollback;
insert into public.class_announcements (class_id, body) values ('00000000-0000-0000-0000-0000000000c1', 'Halo');
insert into public.class_attendance (user_id, schedule_id, date)
  select p.id, s.id, current_date from public.class_schedules s, (select id from public.profiles order by id limit 1) p;
begin;
update public.profiles set display_name = 'Pengguna terhapus' where id = (select owner from public.classes where code = 'SINKRON1');
do $$ begin
  assert (select count(*) from public.classes k join public.class_members m on m.class_id = k.id and m.user_id = k.owner
          where k.code = 'SINKRON1') = 1, 'komting harus berpindah';
end $$;
rollback;
```
