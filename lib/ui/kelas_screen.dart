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
  String? _error;

  List<dynamic> get _todos => _local.putIfAbsent('todos', () => <dynamic>[]) as List<dynamic>;

  @override
  void initState() {
    super.initState();
    _reload();
  }

  Future<void> _reload() async {
    try {
      _local = await Pribadi.load();
      if (mounted) setState(() {});
      final rows = await supabase.from('classes').select('*, class_members(*)').order('created_at');
      if (mounted) {
        setState(() {
          _classes = rows;
          _error = null;
        });
      }
    } catch (e) {
      if (mounted) setState(() => _error = 'Kelas belum bisa dimuat (butuh internet).');
    }
  }

  Future<void> _run(Future<dynamic> Function() action) async {
    try {
      await action();
      await _reload();
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Gagal: $e')));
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
              trailing: Text(m['group_no'] == null ? '-' : 'Kelompok ${m['group_no']}'),
            ),
          if (k['owner'] == supabase.auth.currentUser?.id)
            TextButton(onPressed: () => _shuffle(k['id'] as String), child: const Text('Acak kelompok')),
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
      child: RefreshIndicator(
        onRefresh: _reload,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
          children: [
            Text('Kelas', style: Theme.of(context).textTheme.headlineSmall),
            if (_error != null) Text(_error!),
            for (final k in _classes) _class(k),
            Wrap(spacing: 8, children: [
              FilledButton(onPressed: () => _enter(create: true), child: const Text('Buat kelas')),
              OutlinedButton(onPressed: () => _enter(create: false), child: const Text('Gabung kelas')),
            ]),
            const SizedBox(height: 24),
            Text('Pribadi (hanya di HP ini)', style: Theme.of(context).textTheme.titleLarge),
            for (final t in _todos)
              CheckboxListTile(
                title: Text(t['text'] as String),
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
                if (text == null) return;
                _todos.add({'text': text, 'done': false});
                await _saveTodos();
              },
              child: const Text('Tambah to-do'),
            ),
          ],
        ),
      ),
    );
  }
}
