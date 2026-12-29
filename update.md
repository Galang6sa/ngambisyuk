# Ngambisyuk 5: jadwal, tim dari kelompok, pribadi tersinkron

Dibuat dari commit 451605b sampai 55ce262. Upload file ini ke akar repo; workflow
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

### `lib/services/reminders.dart`
```dart
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

import '../data/backend.dart';
import '../data/repositories.dart';
import '../domain/labels.dart';
import '../domain/morning_summary.dart';
import '../domain/schedule.dart';
import 'app_events.dart';
import 'widget_sync.dart';

/// Pengingat deadline lokal: dijadwalkan di HP, jadi tetap jalan tanpa sinyal
/// dan tanpa server. Memakai jadwal tidak tepat waktu (bisa mundur beberapa
/// menit) supaya tidak perlu izin alarm tepat waktu.
///
/// Pengaturan (di layar Akun): nyala/mati, jam pengingat, dan berapa hari
/// sebelum deadline. Setiap tugasku dan tahap lomba yang bertanggal dapat dua
/// pengingat: H-n dan hari-H, pada jam yang dipilih.

const settingReminders = 'pengingat';
const settingReminderHour = 'pengingat_jam';
const settingReminderDays = 'pengingat_hari';

/// Jam ringkasan pagi ('5'..'9'), atau 'mati'. Bawaan: jam 6.
const settingMorningSummary = 'ringkasan_pagi';


const _maxScheduled = 60;

final _plugin = FlutterLocalNotificationsPlugin();
bool _ready = false;
StreamSubscription<Object?>? _watch;
Timer? _debounce;

/// Kanal notifikasi per jenis: tiap jenis bisa dimatikan sendiri di
/// pengaturan notifikasi HP. Push dari server memakai id kanal yang sama.
const _channels = <String, (String, String, String)>{
  'tugas': ('tugas', 'Tugas untukmu', 'Tugas baru yang ditugaskan kepadamu'),
  'review': ('review', 'Review dan masukan', 'Permintaan review dan masukan pembimbing'),
  'sebutan': ('sebutan', 'Sebutan di catatan', 'Saat namamu disebut di catatan tim'),
  'deadline': ('deadline', 'Pengingat deadline', 'Tugas dan tahap proyek yang mendekati deadline'),
  'kesiapan': ('kesiapan', 'Cek kesiapan', 'Persyaratan yang belum ada berkasnya, H-3'),
  'ringkasan': ('ringkasan', 'Ringkasan pagi', 'Satu ringkasan tugas setiap pagi'),
};

AndroidNotificationDetails _details(String kind, {String? group, bool taskActions = false}) {
  final c = _channels[kind] ?? _channels['tugas']!;
  final quiet = kind == 'ringkasan';
  return AndroidNotificationDetails(
    c.$1,
    c.$2,
    channelDescription: c.$3,
    importance: quiet ? Importance.defaultImportance : Importance.high,
    priority: quiet ? Priority.defaultPriority : Priority.high,
    // Dikelompokkan per lomba supaya tidak membanjiri layar.
    groupKey: group == null ? null : 'hihu.lomba.$group',
    actions: taskActions
        ? const [
            AndroidNotificationAction('selesai', 'Selesai', showsUserInterface: true),
            AndroidNotificationAction('tunda', 'Tunda besok', showsUserInterface: true),
          ]
        : null,
  );
}

/// Diisi HomeShell: pesan setelah tombol di notifikasi ditekan.
void Function(String message)? onReminderAction;

Future<void> _runAction(String action, String taskId) async {
  try {
    if (action == 'selesai') {
      await taskRepo.setDone(taskId, true);
      onReminderAction?.call('Tugas ditandai selesai');
    } else {
      final row = await db.getOptional('SELECT due_at FROM tasks WHERE id = ?', [taskId]);
      final next = postponeDue(parseTime(row?['due_at']));
      await taskRepo.setDue(taskId, next);
      onReminderAction?.call('Tugas ditunda ke ${formatDate(next, withTime: next.hour != 23)}');
    }
  } catch (e) {
    onReminderAction?.call('Aksi dari notifikasi gagal. Buka tugasnya di app.');
  }
}

void _onResponse(NotificationResponse response) {
  final target = OpenTarget.decode(response.payload);
  final action = response.actionId;
  if ((action == 'selesai' || action == 'tunda') && target?.taskId != null) {
    unawaited(_runAction(action!, target!.taskId!));
    return;
  }
  _openPayload(response.payload);
}

void _openPayload(String? payload) {
  if (payload != null && payload.isNotEmpty) pendingOpenCard.value = payload;
}

/// Dipanggil sekali saat app dibuka.
Future<void> initReminders() async {
  if (_ready) return;
  try {
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher_monochrome'),
      ),
      onDidReceiveNotificationResponse: _onResponse,
    );
    // Kanal dibuat di awal supaya push dari server langsung masuk kanal yang benar.
    for (final c in _channels.values) {
      await _android?.createNotificationChannel(AndroidNotificationChannel(
        c.$1,
        c.$2,
        description: c.$3,
        importance: c.$1 == 'ringkasan' ? Importance.defaultImportance : Importance.high,
      ));
    }
    await _android?.deleteNotificationChannel(channelId: 'aktivitas');
    final launch = await _plugin.getNotificationAppLaunchDetails();
    final response = launch?.notificationResponse;
    if ((launch?.didNotificationLaunchApp ?? false) && response != null) _onResponse(response);
    _ready = true;
  } catch (e) {
    debugPrint('Pengingat tidak aktif: $e');
  }
}

AndroidFlutterLocalNotificationsPlugin? get _android =>
    _plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();

/// Apakah notifikasi diizinkan di setelan HP.
Future<bool> notificationsAllowed() async => (await _android?.areNotificationsEnabled()) ?? false;

/// Meminta izin notifikasi (Android 13+). Mengembalikan true jika diizinkan.
Future<bool> requestNotificationPermission() async =>
    (await _android?.requestNotificationsPermission()) ?? false;

Future<void> openNotificationSettings() async {
  try {
    await _plugin.openAppNotificationSettings();
  } catch (_) {
    // Tidak didukung di HP ini.
  }
}

/// Menampilkan notifikasi segera (mis. push yang masuk saat app terbuka).
Future<void> showActivityNotification({required String title, required String body, OpenTarget? target, String? kind}) async {
  if (!_ready) return;
  await _plugin.show(
    id: DateTime.now().millisecondsSinceEpoch.remainder(1 << 30),
    title: title,
    body: body,
    notificationDetails: NotificationDetails(android: _details(kind ?? 'tugas', group: target?.cardId)),
    payload: target?.encode(),
  );
}

/// Mulai menyesuaikan jadwal pengingat setiap kali tugas, tahap, atau
/// pengaturannya berubah. Dipanggil setelah login.
void startReminderSync() {
  _watch?.cancel();
  _watch = db
      .watch('''
        SELECT (SELECT COUNT(*) || ':' || COALESCE(MAX(updated_at), '') FROM tasks) AS t,
               (SELECT COUNT(*) || ':' || COALESCE(MAX(updated_at), '') FROM card_stages) AS s,
               (SELECT COUNT(*) || ':' || COALESCE(MAX(updated_at), '') FROM cards) AS c,
               (SELECT COUNT(*) || ':' || COALESCE(MAX(updated_at), '') FROM files) AS f,
               (SELECT group_concat(id || '=' || value) FROM app_settings) AS g
      ''')
      .listen((_) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(seconds: 3), () => unawaited(rescheduleReminders()));
  });
}

/// Berhenti dan menghapus semua jadwal (saat logout).
Future<void> stopReminders() async {
  await _watch?.cancel();
  _watch = null;
  _debounce?.cancel();
  if (_ready) await _plugin.cancelAllPendingNotifications();
}

class _Item {
  const _Item(this.when, this.title, this.body, this.cardId, {this.taskId, this.kind = 'deadline', this.taskActions = false});

  final DateTime when;
  final String title;
  final String body;

  /// null untuk ringkasan pagi (ketukan membuka layar Hari ini).
  final String? cardId;
  final String? taskId;

  /// Kanal notifikasi: deadline, kesiapan, atau ringkasan.
  final String kind;

  /// Tombol "Selesai" dan "Tunda besok" (tugas tanpa wajib lampiran).
  final bool taskActions;
}

/// Menyusun ulang semua jadwal pengingat dari data di HP.
Future<void> rescheduleReminders() async {
  // Widget layar utama ikut diperbarui setiap data tugas berubah.
  unawaited(updateHomeWidget());
  if (!_ready || currentUserId == null) return;
  try {
    await _plugin.cancelAllPendingNotifications();
    final enabled = (await accountRepo.getSetting(settingReminders)) != 'mati';
    if (!enabled) return;
    final hour = int.tryParse(await accountRepo.getSetting(settingReminderHour) ?? '') ?? 7;
    final days = int.tryParse(await accountRepo.getSetting(settingReminderDays) ?? '') ?? 1;

    final tasks = await db.getAll('''
      SELECT t.id, t.title, t.due_at, t.card_id, t.requires_attachment, c.title AS card_title
      FROM tasks t JOIN cards c ON c.id = t.card_id
      WHERE t.assignee_id = ? AND t.done_at IS NULL AND t.deleted_at IS NULL AND t.due_at IS NOT NULL
        AND c.archived_at IS NULL AND c.deleted_at IS NULL
    ''', [currentUserId]);
    final stages = await db.getAll('''
      SELECT s.title, s.due_at, s.card_id, c.title AS card_title
      FROM card_stages s JOIN cards c ON c.id = s.card_id
      WHERE s.outcome IS NULL AND s.due_at IS NOT NULL
        AND c.archived_at IS NULL AND c.deleted_at IS NULL AND c.status != 'selesai'
    ''');

    final now = DateTime.now();
    final items = <_Item>[];
    void plan(String title, String lomba, Object? dueRaw, String cardId, String kind, {String? taskId, bool actions = false}) {
      final due = parseTime(dueRaw);
      if (due == null || due.isBefore(now)) return;
      final day = DateTime(due.year, due.month, due.day, hour);
      final early = day.subtract(Duration(days: days));
      for (final when in {if (days > 0) early, day}) {
        if (when.isAfter(now.add(const Duration(minutes: 1))) && when.isBefore(due)) {
          // Teks dihitung dari saat notifikasi muncul, bukan saat dijadwalkan.
          final gap = DateTime(due.year, due.month, due.day).difference(DateTime(when.year, when.month, when.day)).inDays;
          final rel = switch (gap) { 0 => 'Hari ini', 1 => 'Besok', _ => '$gap hari lagi' };
          items.add(_Item(when, '$kind: $title', '$rel, ${formatDate(due, withTime: true)} · $lomba', cardId,
              taskId: taskId, taskActions: actions));
        }
      }
    }

    for (final t in tasks) {
      plan(t['title'] as String? ?? 'Tugas', t['card_title'] as String? ?? 'Proyek', t['due_at'], t['card_id'] as String,
          'Tugas', taskId: t['id'] as String?, actions: (t['requires_attachment'] as int? ?? 0) == 0);
    }
    for (final s in stages) {
      plan(s['title'] as String? ?? 'Tahap', s['card_title'] as String? ?? 'Proyek', s['due_at'], s['card_id'] as String,
          'Tahap');
    }

    // Awal periode tahap: "Pendaftaran dibuka hari ini".
    final starts = await db.getAll('''
      SELECT s.title, s.starts_at, s.card_id, c.title AS card_title
      FROM card_stages s JOIN cards c ON c.id = s.card_id
      WHERE s.outcome IS NULL AND s.starts_at IS NOT NULL
        AND c.archived_at IS NULL AND c.deleted_at IS NULL AND c.status != 'selesai'
    ''');
    for (final s in starts) {
      final start = parseTime(s['starts_at']);
      if (start == null) continue;
      final when = DateTime(start.year, start.month, start.day, hour);
      if (when.isAfter(now.add(const Duration(minutes: 1)))) {
        items.add(_Item(when, 'Mulai hari ini: ${s['title'] ?? 'Tahap'}', s['card_title'] as String? ?? 'Proyek',
            s['card_id'] as String));
      }
    }

    // Cek kesiapan H-3: persyaratan yang belum ada berkasnya, ke PJ-nya
    // (yang belum ada PJ ke ketua tim).
    for (final r in await readinessRepo.mine()) {
      final deadline = r.deadline;
      if (deadline == null || deadline.isBefore(now)) continue;
      final h3 = DateTime(deadline.year, deadline.month, deadline.day - 3, hour);
      final when = h3.isAfter(now.add(const Duration(minutes: 1))) ? h3 : null;
      if (when == null) continue;
      final who = r.assigneeId == null ? ' (belum ada PJ)' : '';
      items.add(_Item(when, 'Cek kesiapan: ${r.title}$who',
          'Belum ada berkasnya, deadline 3 hari lagi · ${r.cardTitle}', r.cardId, taskId: r.taskId, kind: 'kesiapan'));
    }
    // Ringkasan pagi: satu notifikasi tenang per hari yang ada isinya, untuk
    // 7 hari ke depan. Isinya dihitung ulang setiap data berubah.
    final summary = await accountRepo.getSetting(settingMorningSummary);
    final summaryHour = summary == 'mati' ? null : (int.tryParse(summary ?? '') ?? 6);
    final morning = <_Item>[];
    if (summaryHour != null) {
      for (var i = 0; i < 7; i++) {
        final day = DateTime(now.year, now.month, now.day + i);
        final when = DateTime(day.year, day.month, day.day, summaryHour);
        if (!when.isAfter(now.add(const Duration(minutes: 1)))) continue;
        final text = morningSummary(
          day: day,
          tasks: [for (final t in tasks) (t['title'] as String? ?? 'Tugas', parseTime(t['due_at']))],
          stages: [for (final s in stages) (s['title'] as String? ?? 'Tahap', parseTime(s['due_at']))],
        );
        if (text != null) morning.add(_Item(when, text.$1, text.$2, null, kind: 'ringkasan'));
      }
    }
    // Tugas kelas dan to-do pribadi (tanggal saja): H-1 dan hari-H.
    final dated = await db.getAll('''
      SELECT title, due FROM class_tasks WHERE due IS NOT NULL
      UNION ALL SELECT title, due FROM personal_todos WHERE due IS NOT NULL AND done = 0 AND user_id = ?
    ''', [currentUserId]);
    for (final t in dated) {
      final due = DateTime.tryParse(t['due'] as String);
      if (due == null) continue;
      for (final before in [1, 0]) {
        final when = DateTime(due.year, due.month, due.day - before, hour);
        if (when.isAfter(now)) {
          items.add(_Item(when, '${before == 1 ? 'Besok' : 'Hari ini'}: ${t['title']}', 'Tenggat ${t['due']}', null));
        }
      }
    }
    // Kuliah 7 hari ke depan, diingatkan 30 menit sebelumnya.
    final lessons = await db.getAll('SELECT subject, day, start_time, room FROM class_schedules');
    for (var i = 0; i < 7; i++) {
      final date = DateTime(now.year, now.month, now.day + i);
      for (final l in lessons.where((l) => l['day'] == date.weekday)) {
        final hm = (l['start_time'] as String).split(':');
        final when = DateTime(date.year, date.month, date.day, int.parse(hm[0]), int.parse(hm[1]) - 30);
        if (when.isAfter(now)) {
          items.add(_Item(when, 'Kuliah ${l['subject']}', '${l['start_time']} · ${l['room'] ?? '-'}', null));
        }
      }
    }
    items.sort((a, b) => a.when.compareTo(b.when));

    var id = 1;
    for (final item in items.take(_maxScheduled)) {
      await _plugin.zonedSchedule(
        id: id++,
        scheduledDate: tz.TZDateTime.from(item.when.toUtc(), tz.UTC),
        notificationDetails: NotificationDetails(
          android: _details(item.kind, group: item.cardId, taskActions: item.taskActions),
        ),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        title: item.title,
        body: item.body,
        payload: item.cardId == null ? null : OpenTarget(item.cardId!, taskId: item.taskId).encode(),
      );
    }
    for (final item in morning) {
      await _plugin.zonedSchedule(
        id: 900 + item.when.difference(DateTime(now.year, now.month, now.day)).inDays,
        scheduledDate: tz.TZDateTime.from(item.when.toUtc(), tz.UTC),
        notificationDetails: NotificationDetails(android: _details('ringkasan')),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        title: item.title,
        body: item.body,
      );
    }
  } catch (e) {
    debugPrint('Gagal menjadwalkan pengingat: $e');
  }
}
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

  List<Map<String, dynamic>> _todos = [];
  StreamSubscription<dynamic>? _todoWatch;

  static const _days = ['Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat', 'Sabtu', 'Minggu'];

  /// To-do versi lama (tersimpan di berkas HP) dipindahkan ke database sekali saja.
  Future<void> _moveOldTodos() async {
    final data = await Pribadi.load();
    final old = data.remove('todos') as List<dynamic>?;
    if (old != null) {
      for (final t in old) {
        await db.execute('INSERT INTO personal_todos (id, user_id, title, due, done) VALUES (uuid(), ?, ?, ?, ?)',
            [_me, t['text'], t['due'], t['done'] == true ? 1 : 0]);
      }
      await Pribadi.save(data);
    }
    if (mounted) setState(() => _local = data);
  }

  Future<void> _addSchedule(String id) async {
    final subject = await _ask(context, 'Mata kuliah');
    if (subject == null || !mounted) return;
    final day = await showDialog<int>(
      context: context,
      builder: (c) => SimpleDialog(title: const Text('Hari'), children: [
        for (var i = 0; i < 7; i++) SimpleDialogOption(onPressed: () => Navigator.pop(c, i + 1), child: Text(_days[i])),
      ]),
    );
    if (day == null || !mounted) return;
    final time = await showTimePicker(context: context, initialTime: const TimeOfDay(hour: 8, minute: 0));
    if (time == null || !mounted) return;
    final room = await _ask(context, 'Ruang (isi - kalau belum ada)');
    final start = '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
    await _run(() async => supabase
        .from('class_schedules')
        .insert({'class_id': id, 'subject': subject, 'day': day, 'start_time': start, 'room': room}));
  }

  @override
  void initState() {
    super.initState();
    _moveOldTodos();
    _todoWatch = db.watch('SELECT * FROM personal_todos ORDER BY done, due IS NULL, due').listen((rows) {
      if (mounted) setState(() => _todos = rows);
      unawaited(rescheduleReminders());
    });
    // Dibaca dari database di HP, jadi tetap tampil tanpa internet.
    _watch = db
        .watch('SELECT * FROM classes ORDER BY created_at', triggerOnTables: {'classes', 'class_members', 'class_tasks', 'class_schedules'})
        .asyncMap((classes) async => [
              for (final k in classes)
                <String, dynamic>{
                  ...k,
                  'class_members':
                      await db.getAll('SELECT * FROM class_members WHERE class_id = ?', [k['id']]),
                  'class_schedules': await db
                      .getAll('SELECT * FROM class_schedules WHERE class_id = ? ORDER BY day, start_time', [k['id']]),
                  'class_tasks': await db
                      .getAll('SELECT * FROM class_tasks WHERE class_id = ? ORDER BY due IS NULL, due', [k['id']]),
                },
            ])
        .listen((rows) {
      if (mounted) setState(() => _classes = rows);
      unawaited(rescheduleReminders());
    });
  }

  @override
  void dispose() {
    _watch?.cancel();
    _todoWatch?.cancel();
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
          for (final j in k['class_schedules'] as List<dynamic>)
            ListTile(
              leading: const Icon(Icons.schedule),
              title: Text(j['subject'] as String),
              subtitle: Text('${_days[(j['day'] as int) - 1]} ${j['start_time']} · ${j['room'] ?? '-'}'),
              tileColor: j['day'] == DateTime.now().weekday ? Theme.of(context).colorScheme.secondaryContainer : null,
              trailing: k['owner'] != _me
                  ? null
                  : IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => _run(() => supabase.from('class_schedules').delete().eq('id', j['id'] as String)),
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
              TextButton(onPressed: () => _addSchedule(k['id'] as String), child: const Text('Tambah jadwal')),
              TextButton(
                onPressed: () async {
                  if (await _sure('Buat tim dari kelompok ini?')) {
                    await _run(() => supabase.rpc('class_teams', params: {'p_class': k['id']}));
                  }
                },
                child: const Text('Jadikan tim'),
              ),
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
            Text('Pribadi', style: Theme.of(context).textTheme.titleLarge),
            for (final t in _todos)
              CheckboxListTile(
                title: Text(t['title'] as String),
                subtitle: t['due'] == null ? null : Text('Tenggat ${t['due']}'),
                value: t['done'] == 1,
                onChanged: (v) => db.execute('UPDATE personal_todos SET done = ? WHERE id = ?', [v! ? 1 : 0, t['id']]),
                secondary: IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => db.execute('DELETE FROM personal_todos WHERE id = ?', [t['id']]),
                ),
              ),
            TextButton(
              onPressed: () async {
                final text = await _ask(context, 'To-do baru');
                if (text == null || !mounted) return;
                final due = await _date();
                await db.execute('INSERT INTO personal_todos (id, user_id, title, due, done) VALUES (uuid(), ?, ?, ?, 0)',
                    [_me, text, due?.toIso8601String().substring(0, 10)]);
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
      - SELECT * FROM class_schedules WHERE class_id IN my_classes
      - SELECT * FROM personal_todos WHERE user_id = auth.user_id()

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

### `supabase/migrations/20261230000004_jadwal_tim_pribadi.sql`
```sql
create table public.class_schedules (
  id uuid primary key default gen_random_uuid(),
  class_id uuid not null references public.classes (id) on delete cascade,
  subject text not null check (length(trim(subject)) between 1 and 80),
  day int not null check (day between 1 and 7),
  start_time text not null check (start_time ~ '^([01][0-9]|2[0-3]):[0-5][0-9]$'),
  room text
);
create table public.personal_todos (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles (id) on delete cascade,
  title text not null,
  due date,
  done int not null default 0
);
alter table public.class_schedules enable row level security;
alter table public.personal_todos enable row level security;
create policy baca on public.class_schedules for select to authenticated using (public.is_class_member(class_id));
create policy komting on public.class_schedules for all to authenticated
  using (public.is_class_owner(class_id)) with check (public.is_class_owner(class_id));
create policy sendiri on public.personal_todos for all to authenticated
  using (user_id = auth.uid()) with check (user_id = auth.uid());
revoke all on public.class_schedules, public.personal_todos from anon, authenticated;
grant select, insert, delete on public.class_schedules to authenticated;
grant select, insert, update, delete on public.personal_todos to authenticated;

-- Kelompok hasil acak menjadi tim. Sekali per hasil acakan.
alter table public.classes add column teams_made boolean not null default false;
create function public.reset_teams_made() returns trigger
language plpgsql security definer set search_path = '' as $$
begin
  update public.classes set teams_made = false where id = new.class_id;
  return new;
end $$;
create trigger acak_ulang after update of group_no on public.class_members
  for each row execute function public.reset_teams_made();
create function public.class_teams(p_class uuid) returns void
language plpgsql security definer set search_path = '' as $$
declare k public.classes; g int; t uuid;
begin
  select * into k from public.classes where id = p_class and owner = auth.uid() for update;
  if not found then raise exception 'Hanya komting'; end if;
  if k.teams_made then raise exception 'Tim untuk acakan ini sudah dibuat'; end if;
  for g in select distinct group_no from public.class_members where class_id = p_class and group_no is not null order by 1 loop
    insert into public.teams (name, created_by, join_code)
    values (k.name || ' - Kelompok ' || g, auth.uid(), public.generate_join_code()) returning id into t;
    insert into public.team_members (team_id, user_id, role, status)
    select t, user_id, case when row_number() over (order by random()) = 1 then 'ketua' else 'anggota' end, 'aktif'
    from public.class_members where class_id = p_class and group_no = g;
  end loop;
  update public.classes set teams_made = true where id = p_class;
end $$;
revoke execute on function public.class_teams(uuid), public.reset_teams_made() from public, anon;
grant execute on function public.class_teams(uuid) to authenticated;

alter publication powersync add table public.class_schedules, public.personal_todos;
do $$
declare r record;
begin
  for r in select rolname from pg_roles where rolname like 'powersync%' loop
    execute format('grant select on public.class_schedules, public.personal_todos to %I', r.rolname);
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
```
