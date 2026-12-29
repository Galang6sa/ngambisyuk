# Ngambisyuk 2: Kelas, kelompok acak, Pribadi

Dibuat dari commit c86c594 sampai 1997a54. Upload file ini ke akar repo; workflow
"Terapkan update.md" menerapkannya, menggambar ulang maskot, lalu menjalankan build.

### `lib/ui/home_shell.dart`
```dart
import 'kelas_screen.dart';
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/repositories.dart';
import '../services/app_events.dart';
import '../services/push.dart';
import '../services/reminders.dart';
import '../services/upload_queue.dart';
import '../update/update_check.dart';
import 'account_screen.dart';
import 'action_panel.dart';
import 'card_screen.dart';
import 'cards_screen.dart';
import 'flows.dart';
import 'kit.dart';
import 'reminder_prompt.dart';
import 'parts.dart';
import 'share_intake.dart';
import 'teams_screen.dart';
import 'theme.dart';
import 'today_screen.dart';
import 'tutorial.dart';

/// Kerangka utama: tiga tab + tombol tambah, di nav mengambang bawah
/// (jangkauan jempol, Fitts's Law). Pola tab bawah dipakai karena sudah akrab
/// dari app lain (Jakob's Law).
class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

enum _Tab { today, cards, teams, kelas }

class _HomeShellState extends State<HomeShell> {
  _Tab _tab = _Tab.today;
  AvailableUpdate? _update;
  bool _menuOpen = false;

  /// Sekali saja: tujuan pemakaian menentukan tab pembuka.
  Future<void> _askGoal() async {
    final data = await Pribadi.load();
    var goal = data['goal'] as String?;
    if (goal == null && mounted) {
      goal = await showDialog<String>(
        context: context,
        builder: (c) => SimpleDialog(
          title: const Text('Mau pakai Ngambisyuk untuk apa?'),
          children: [
            for (final o in const [('kelas', 'Urusan kelas'), ('pribadi', 'Tugas pribadi'), ('tim', 'Tim dan lomba')])
              SimpleDialogOption(onPressed: () => Navigator.pop(c, o.$1), child: Text(o.$2)),
          ],
        ),
      );
      if (goal != null) await Pribadi.save({...data, 'goal': goal});
    }
    if (mounted && goal != null && goal != 'tim') setState(() => _tab = _Tab.kelas);
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _askGoal());
    checkForUpdate().then((update) {
      if (mounted && update != null) setState(() => _update = update);
    });
    pendingOpenCard.addListener(_handleOpenCard);
    pendingJoinCode.addListener(_handleJoinCode);
    openProfileHook = _openAccount;
    onReminderAction = showGlobalMessage;
    AvatarBook.listen(accountRepo.watchAvatars());
    unawaited(_startServices());
    // Notifikasi atau link yang membuka app sebelum layar ini siap.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _handleOpenCard();
      _handleJoinCode();
      unawaited(_firstPrompts());
    });
  }

  /// Setelah masuk: izin notifikasi (dengan penjelasan, sekali saja), baru
  /// push disambungkan, lalu tips gestur. Berurutan supaya dialog tidak bertumpuk.
  Future<void> _firstPrompts() async {
    await Future<void>.delayed(const Duration(milliseconds: 900));
    if (mounted && ModalRoute.of(context)?.isCurrent == true) await askReminderPermissionOnce(context);
    await startPush();
    if (mounted && ModalRoute.of(context)?.isCurrent == true) await showGestureTutorialOnce(context);
  }

  @override
  void dispose() {
    pendingOpenCard.removeListener(_handleOpenCard);
    pendingJoinCode.removeListener(_handleJoinCode);
    if (openProfileHook == _openAccount) openProfileHook = null;
    super.dispose();
  }

  /// Layanan yang butuh login: pengingat, push, dan pembersihan berkas offline.
  Future<void> _startServices() async {
    startReminderSync();
    unawaited(rescheduleReminders());
    unawaited(offlineFiles.cleanUp());
    // Antrean unggah: hasilnya diumumkan walau layar asalnya sudah ditutup.
    uploadQueue.onFinished = (job, error) => showGlobalMessage(error == null
        ? (job.taskId == null ? 'Terunggah: ${job.title}' : 'Terunggah: ${job.title}. Persyaratan ditandai selesai.')
        : 'Gagal mengunggah ${job.title}. Buka Berkas lomba untuk mencoba lagi.');
    unawaited(uploadQueue.start());
    // Push disambungkan di _firstPrompts, setelah izin notifikasi ditanyakan.
  }

  /// Notifikasi diketuk: buka lomba di tab yang tepat, dan tugas yang
  /// dimaksud langsung ditampilkan.
  void _handleOpenCard() {
    final target = OpenTarget.decode(pendingOpenCard.value);
    if (target == null || !mounted) return;
    pendingOpenCard.value = null;
    unawaited(openCard(
      context,
      target.cardId,
      tab: target.taskId != null ? cardTabTodo : (target.noteId != null ? cardTabNotes : cardTabSummary),
      focusTaskId: target.taskId,
    ));
  }

  void _handleJoinCode() {
    final code = pendingJoinCode.value;
    if (code == null || !mounted) return;
    pendingJoinCode.value = null;
    unawaited(joinFromLink(context, code));
  }

  void _openAccount() => Navigator.push(
        context,
        MaterialPageRoute<void>(
          builder: (_) => AccountScreen(
            onUpdate: (update) {
              setState(() => _update = update);
              unawaited(_openUpdate(update));
            },
          ),
        ),
      );

  Future<void> _openUpdate(AvailableUpdate update) async {
    final ok = await launchUrl(Uri.parse(update.url), mode: LaunchMode.externalApplication);
    if (!ok && mounted) showMessage(context, 'Tidak bisa membuka link unduhan');
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !_menuOpen,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _closeMenu();
      },
      child: ShareIntake(
      child: Scaffold(
        body: Stack(
          children: [
            Positioned.fill(
              child: IndexedStack(
                index: _tab.index,
                children: [
                  TodayScreen(
                    update: _update,
                    onUpdate: _openUpdate,
                    onDismissUpdate: () => setState(() => _update = null),
                    onProfile: _openAccount,
                  ),
                  const CardsScreen(),
                  const TeamsScreen(),
                  const KelasScreen(),
                ],
              ),
            ),
            // Layar diredupkan saat panel + terbuka; ketuk di luar untuk menutup.
            Positioned.fill(
              child: IgnorePointer(
                ignoring: !_menuOpen,
                child: AnimatedOpacity(
                  opacity: _menuOpen ? 1 : 0,
                  duration: const Duration(milliseconds: 200),
                  child: GestureDetector(
                    onTap: _closeMenu,
                    child: ColoredBox(color: Colors.black.withValues(alpha: 0.45)),
                  ),
                ),
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                  child: LayoutBuilder(builder: (context, box) {
                    final panelWidth = (box.maxWidth - 74).clamp(240.0, 420.0);
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        // Satu wadah gelap: tab bar yang sama tumbuh ke atas menjadi
                        // panel aksi, jadi mata mengikuti satu benda (opsi A).
                        _MorphBar(
                          open: _menuOpen,
                          panelWidth: panelWidth,
                          onPick: _pick,
                          nav: _FloatingNav(current: _tab, onSelect: (t) => setState(() => _tab = t)),
                        ),
                        const SizedBox(width: 10),
                        // Satu-satunya elemen lime di bar: aksi utama mudah ditemukan (Von Restorff).
                        // Tombol + berputar menjadi × selama panel terbuka.
                        AnimatedRotation(
                          turns: _menuOpen ? 0.125 : 0,
                          duration: const Duration(milliseconds: 260),
                          curve: Curves.easeOutBack,
                          child: CircleIconButton(
                            icon: Icons.add_rounded,
                            tooltip: _menuOpen ? 'Tutup' : 'Tambah',
                            size: 64,
                            background: Brand.lime,
                            foreground: Brand.ink,
                            onPressed: () => setState(() => _menuOpen = !_menuOpen),
                          ),
                        ),
                      ],
                    );
                  }),
                ),
              ),
            ),
          ],
        ),
      ),
      ),
    );
  }

  void _closeMenu() {
    if (_menuOpen) setState(() => _menuOpen = false);
  }

  Future<void> _pick(String action) async {
    _closeMenu();
    await runPanelAction(context, action);
  }
}

/// Wadah gelap tab bar. Saat tombol + ditekan, wadah yang sama melebar dan
/// meninggi; ubin aksi muncul berurutan di atas baris tab. Saat ditutup, ubin
/// memudar dulu, lalu wadah menyusut kembali.
class _MorphBar extends StatefulWidget {
  const _MorphBar({required this.open, required this.panelWidth, required this.onPick, required this.nav});

  final bool open;
  final double panelWidth;
  final ValueChanged<String> onPick;
  final Widget nav;

  @override
  State<_MorphBar> createState() => _MorphBarState();
}

class _MorphBarState extends State<_MorphBar> {
  static const _grow = Duration(milliseconds: 320);
  static const _fadeOut = Duration(milliseconds: 140);

  late bool _panel = widget.open;
  Timer? _hide;

  @override
  void didUpdateWidget(_MorphBar old) {
    super.didUpdateWidget(old);
    if (widget.open == old.open) return;
    _hide?.cancel();
    if (widget.open) {
      setState(() => _panel = true);
    } else {
      // Ubin memudar dulu, baru wadahnya menyusut.
      _hide = Timer(_fadeOut, () {
        if (mounted) setState(() => _panel = false);
      });
    }
  }

  @override
  void dispose() {
    _hide?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final reduce = MediaQuery.disableAnimationsOf(context);
    return AnimatedContainer(
      duration: reduce ? Duration.zero : const Duration(milliseconds: 260),
      curve: Curves.easeOutCubic,
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(color: hc.anchor, borderRadius: BorderRadius.circular(_panel ? 30 : 99)),
      child: AnimatedSize(
        duration: reduce ? Duration.zero : _grow,
        curve: Curves.easeOutCubic,
        alignment: Alignment.bottomCenter,
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          if (_panel)
            SizedBox(
              width: widget.panelWidth - 12,
              child: ActionPanel(visible: widget.open, onPick: widget.onPick),
            ),
          widget.nav,
        ]),
      ),
    );
  }
}

class _FloatingNav extends StatelessWidget {
  const _FloatingNav({required this.current, required this.onSelect});

  final _Tab current;
  final ValueChanged<_Tab> onSelect;

  static const _items = [
    (_Tab.today, 'Hari ini', Icons.today_rounded),
    (_Tab.cards, 'Proyek', Icons.emoji_events_rounded),
    (_Tab.teams, 'Tim', Icons.groups_rounded),
    (_Tab.kelas, 'Kelas', Icons.school_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    // Layar sempit atau huruf diperbesar: label disembunyikan supaya bar tidak meluber.
    final compact = MediaQuery.sizeOf(context).width < 370 || MediaQuery.textScalerOf(context).scale(14) > 16;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final item in _items) ...[
          if (item.$1 != _Tab.today) const SizedBox(width: 4),
          _NavItem(
            label: item.$2,
            icon: item.$3,
            selected: item.$1 == current,
            showLabel: !compact,
            onTap: () => onSelect(item.$1),
          ),
        ],
      ],
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.label,
    required this.icon,
    required this.selected,
    required this.showLabel,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final bool showLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final fg = selected ? hc.anchor : hc.onAnchorMuted;
    return Semantics(
      selected: selected,
      button: true,
      label: label,
      excludeSemantics: true,
      child: Pressable(
        onTap: onTap,
        haptic: true,
        scale: 0.92,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          height: 52,
          padding: EdgeInsets.symmetric(horizontal: selected ? 18 : 15),
          decoration: BoxDecoration(
            color: selected ? hc.onAnchor : Colors.transparent,
            borderRadius: BorderRadius.circular(99),
          ),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Icon(icon, size: 22, color: fg),
            // Label hanya pada tab aktif: posisi jelas tanpa memenuhi bar.
            AnimatedSize(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOutCubic,
              child: selected && showLabel
                  ? Padding(
                      padding: const EdgeInsets.only(left: 8),
                      child: Text(label, style: context.tt.labelLarge?.copyWith(color: fg)),
                    )
                  : const SizedBox.shrink(),
            ),
          ]),
        ),
      ),
    );
  }
}
```

### `lib/ui/kelas_screen.dart`
```dart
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
```

### `supabase/migrations/20261230000001_kelas.sql`
```sql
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
```

### `supabase/tests/03_kelas_test.sql`
```sql
do $$ begin
  assert not has_table_privilege('anon', 'public.classes', 'select'), 'anon tidak boleh baca kelas';
  assert not has_table_privilege('authenticated', 'public.class_members', 'update'), 'kelompok hanya lewat RPC';
  assert not has_function_privilege('anon', 'public.join_class(text,text)', 'execute'), 'anon tidak boleh gabung';
end $$;
```

### `supabase/tests/run_local.sh`
```bash
#!/usr/bin/env bash
# Menjalankan semua migration + tes izin di Postgres lokal sementara.
# Kebutuhan: Postgres 15+ terpasang (initdb, pg_ctl, psql).
# Pemakaian: bash supabase/tests/run_local.sh
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
PGBIN="${PGBIN:-$(dirname "$(command -v initdb 2>/dev/null || ls /usr/lib/postgresql/*/bin/initdb | tail -1)")}"
WORK="$(mktemp -d)"
PORT="${PORT:-54329}"
RUN=()
if [ "$(id -u)" = "0" ]; then
  # Postgres menolak berjalan sebagai root.
  chown -R postgres "$WORK"
  RUN=(runuser -u postgres --)
fi

cleanup() { "${RUN[@]}" "$PGBIN/pg_ctl" -D "$WORK/data" -m immediate stop >/dev/null 2>&1 || true; rm -rf "$WORK"; }
trap cleanup EXIT

"${RUN[@]}" "$PGBIN/initdb" -D "$WORK/data" -U postgres -A trust >/dev/null
"${RUN[@]}" "$PGBIN/pg_ctl" -D "$WORK/data" -o "-p $PORT -k $WORK -c listen_addresses=''" -l "$WORK/log" start >/dev/null

PSQL=("${RUN[@]}" "$PGBIN/psql" -h "$WORK" -p "$PORT" -U postgres -v ON_ERROR_STOP=1 -q)
"${PSQL[@]}" -d postgres -c "create database hihu_test" >/dev/null

"${PSQL[@]}" -d hihu_test -f "$ROOT/supabase/tests/00_stub_supabase.sql"
for f in "$ROOT"/supabase/migrations/*.sql; do
  echo "migration: $(basename "$f")"
  "${PSQL[@]}" -d hihu_test -f "$f"
done
"${PSQL[@]}" -d hihu_test -f "$ROOT/supabase/tests/01_rls_test.sql"
"${PSQL[@]}" -d hihu_test -f "$ROOT/supabase/tests/03_kelas_test.sql"

echo "--- membandingkan aturan sinkron PowerSync dengan RLS ---"
PSQL_CMD="$(printf '%s\x1f' "${PSQL[@]}")"
export PSQL_CMD="${PSQL_CMD%$'\x1f'}"
python3 "$ROOT/supabase/tests/02_sync_vs_rls.py"
```
