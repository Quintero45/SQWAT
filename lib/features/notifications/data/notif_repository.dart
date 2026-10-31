import 'dart:async';
import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart' show debugPrint;
import 'package:flutter/widgets.dart' show Locale;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/app_database.dart';
import '../../../core/db/db_providers.dart';
import '../../../core/notifications/notifications.dart';
import '../../../core/utils/clock.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../routines/data/routine_repository.dart';
import '../../stats/data/stats_repository.dart';
import '../domain/notif_plan.dart';

/// Preferencias de notificaciones (tabla `notification_prefs`, 1 fila).
class NotifPrefsRepository {
  NotifPrefsRepository(this._db);
  final AppDatabase _db;

  static NotifPrefsData fromRow(NotificationPrefs r) => NotifPrefsData(
    types: {
      for (final t in (jsonDecode(r.typesJson) as List).cast<String>())
        ...NotifType.values.where((e) => e.name == t),
    },
    reminderDays: {...(jsonDecode(r.reminderDaysJson) as List).cast<int>()},
    reminderTime: parseHm(r.reminderTime),
    quietEnabled: r.quietEnabled,
    quietStart: parseHm(r.quietStart),
    quietEnd: parseHm(r.quietEnd),
  );

  Future<NotifPrefsData> load() => watch().first;

  Stream<NotifPrefsData> watch() => _db
      .select(_db.notificationPrefsTable)
      .watchSingleOrNull()
      .map((r) => r == null ? NotifPrefsData(types: presetTypes[NotifPreset.normal]!) : fromRow(r));

  Future<void> _update(NotificationPrefsTableCompanion c) async {
    final n = await (_db.update(
      _db.notificationPrefsTable,
    )..where((t) => t.id.equals('me'))).write(c);
    if (n == 0) await _db.into(_db.notificationPrefsTable).insert(c);
  }

  Future<void> setTypes(Set<NotifType> types) => _update(
    NotificationPrefsTableCompanion(
      typesJson: Value(
        jsonEncode([
          for (final t in NotifType.values)
            if (types.contains(t)) t.name,
        ]),
      ),
      preset: Value(presetFor(types).name),
    ),
  );

  Future<void> setPreset(NotifPreset p) => setTypes(presetTypes[p]!);

  Future<void> toggle(NotifPrefsData cur, NotifType t, bool on) =>
      setTypes(on ? {...cur.types, t} : ({...cur.types}..remove(t)));

  Future<void> setReminderTime(Hm m) =>
      _update(NotificationPrefsTableCompanion(reminderTime: Value(fmtHm(m))));

  Future<void> setQuiet({bool? enabled, Hm? start, Hm? end}) => _update(
    NotificationPrefsTableCompanion(
      quietEnabled: enabled == null ? const Value.absent() : Value(enabled),
      quietStart: start == null ? const Value.absent() : Value(fmtHm(start)),
      quietEnd: end == null ? const Value.absent() : Value(fmtHm(end)),
    ),
  );
}

final notifPrefsRepositoryProvider = Provider(
  (ref) => NotifPrefsRepository(ref.watch(databaseProvider)),
);

final notifPrefsProvider = StreamProvider<NotifPrefsData>(
  (ref) => ref.watch(notifPrefsRepositoryProvider).watch(),
);

/// Reprograma los avisos cada vez que cambian preferencias, plan o estadísticas.
/// Se activa con `ref.watch(notificationSchedulerProvider)` en la app.
final notificationSchedulerProvider = Provider<void>((ref) {
  final prefs = ref.watch(notifPrefsProvider).value;
  final plan = ref.watch(weekPlanProvider).value;
  final stats = ref.watch(statsProvider).value;
  final n = ref.read(notificationsProvider);
  if (prefs == null) return;
  n.restEnabled = prefs.has(NotifType.rest);
  if (plan == null) return;
  final db = ref.read(databaseProvider);
  final now = ref.read(clockProvider);
  final timer = Timer(const Duration(milliseconds: 400), () async {
    try {
      await rescheduleNotifications(db, n, prefs, plan, stats?.streak ?? 0, now());
    } on Object catch (e) {
      debugPrint('reschedule: $e');
    }
  });
  ref.onDispose(timer.cancel);
});

Future<List<SqScheduled>> rescheduleNotifications(
  AppDatabase db,
  SqNotifications n,
  NotifPrefsData prefs,
  List<WeekPlanDay> plan,
  int streak,
  DateTime now,
) async {
  final l = lookupAppLocalizations(const Locale('es'));
  final today = DateTime(now.year, now.month, now.day);
  final trained =
      await (db.select(db.sessions)
            ..where((s) => s.startedAt.isBiggerOrEqualValue(today) & s.endedAt.isNotNull())
            ..limit(1))
          .get();
  final byDay = {
    for (final d in plan)
      if (d.routineId != null && !d.isRest) d.weekday: d.routineId!,
  };
  final routines = {
    for (final r in await (db.select(db.routines)..where((r) => r.deletedAt.isNull())).get())
      r.id: r.name,
  };
  final counts = <String, int>{};
  for (final e in await db.select(db.routineExercises).get()) {
    counts[e.routineId] = (counts[e.routineId] ?? 0) + 1;
  }
  final planned = planNotifications(
    now: now,
    prefs: prefs,
    planDays: byDay.keys.toSet(),
    streak: streak,
    trainedToday: trained.isNotEmpty,
  );
  final time = fmtHm(prefs.reminderTime);
  final items = [
    for (final p in planned)
      switch (p.kind) {
        PlannedKind.reminder => () {
          final rid = byDay[p.weekday];
          final name = rid == null ? null : routines[rid];
          return SqScheduled(
            id: p.id,
            at: p.at,
            title: name == null ? l.notifRemTitleGeneric : l.notifRemTitle(name),
            body: name == null
                ? l.notifRemBodyGeneric(time)
                : l.notifRemBody(time, '${counts[rid] ?? 0}'),
            actions: [l.notifActStart],
            snoozeLabel: l.notifActSnooze,
          );
        }(),
        PlannedKind.streak => SqScheduled(
          id: p.id,
          at: p.at,
          title: l.notifStreakTitle,
          body: l.notifStreakBody('$streak'),
          actions: [l.notifActTrain],
        ),
        PlannedKind.weekly => SqScheduled(
          id: p.id,
          at: p.at,
          title: l.notifWeeklyTitle,
          body: l.notifWeeklyBody,
          actions: [l.notifActWeekly],
        ),
      },
  ];
  await n.schedule(items, cancelIds: plannedIds);
  return items;
}
