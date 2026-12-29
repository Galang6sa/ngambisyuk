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
