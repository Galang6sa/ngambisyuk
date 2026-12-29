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
