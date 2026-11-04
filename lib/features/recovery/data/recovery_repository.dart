import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/app_database.dart';
import '../../../core/db/db_providers.dart';
import '../../../core/l10n/labels.dart';
import '../../../core/utils/clock.dart';
import '../../share/data/share_repository.dart';
import '../../stats/data/muscle_volume.dart';
import '../domain/recovery.dart';

String ymd(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-'
    '${d.day.toString().padLeft(2, '0')}';

/// Todo lo que pinta el hub F15-01/03/04.
class RecoveryData {
  const RecoveryData({
    required this.sessions,
    required this.states,
    required this.sleep,
    required this.energy,
    required this.suggestion,
    required this.load,
    required this.deloadActive,
    required this.defaults,
  });
  final int sessions;
  final Map<String, MuscleState> states;
  final SleepLog? sleep;
  final int? energy;
  final RoutineSuggestion? suggestion;
  final WeeklyLoad load;
  final bool deloadActive;
  final SleepDefaults defaults;

  bool get empty => sessions < Recovery.minSessions;
  bool get showDeload => load.suggestDeload && !deloadActive;
}

/// Descarga aplicada (app_meta `recovery.deload`).
class DeloadInfo {
  const DeloadInfo({required this.until, required this.pct, this.planWeekId, this.prevLoad});
  final String until;
  final int pct;
  final String? planWeekId;
  final double? prevLoad;

  Map<String, Object?> toJson() => {
    'until': until,
    'pct': pct,
    'planWeekId': planWeekId,
    'prevLoad': prevLoad,
  };
  static DeloadInfo fromJson(Map<String, dynamic> m) => DeloadInfo(
    until: m['until'] as String,
    pct: m['pct'] as int,
    planWeekId: m['planWeekId'] as String?,
    prevLoad: (m['prevLoad'] as num?)?.toDouble(),
  );
}

class RecoveryRepository {
  RecoveryRepository(this._db, {DateTime Function()? clock}) : _now = clock ?? DateTime.now;
  final AppDatabase _db;
  final DateTime Function() _now;

  static const deloadKey = 'recovery.deload';

  DateTime now() => _now();

  // ---------- Sueño y energía (tarea 4.4: 1 toque) ----------

  /// Guarda el sueño de HOY (fecha del despertar). Si ya había, lo reemplaza.
  Future<void> logSleep({required int quality, required int bed, required int wake}) => _db
      .into(_db.sleepLogs)
      .insert(
        SleepLogsCompanion.insert(
          date: ymd(_now()),
          hours: SleepDefaults.between(bed, wake),
          quality: quality,
          bedTime: Value(bed),
          wakeTime: Value(wake),
        ),
        onConflict: DoUpdate.withExcluded(
          (o, e) => SleepLogsCompanion.custom(
            hours: e.hours,
            quality: e.quality,
            bedTime: e.bedTime,
            wakeTime: e.wakeTime,
          ),
          target: [_db.sleepLogs.date],
        ),
      );

  Future<void> logEnergy(int level) => _db
      .into(_db.energyCheckins)
      .insert(
        EnergyCheckinsCompanion.insert(date: ymd(_now()), level: level),
        onConflict: DoUpdate.withExcluded(
          (o, e) => EnergyCheckinsCompanion.custom(level: e.level),
          target: [_db.energyCheckins.date],
        ),
      );

  Future<SleepLog?> sleepToday() =>
      (_db.select(_db.sleepLogs)..where((t) => t.date.equals(ymd(_now())))).getSingleOrNull();

  Future<int?> energyToday() async => (await (_db.select(
    _db.energyCheckins,
  )..where((t) => t.date.equals(ymd(_now())))).getSingleOrNull())?.level;

  /// Media de los últimos 14 registros (prellenado "con tu media").
  Future<SleepDefaults> sleepDefaults() async {
    final rows =
        await (_db.select(_db.sleepLogs)
              ..orderBy([(t) => OrderingTerm.desc(t.date)])
              ..limit(14))
            .get();
    if (rows.isEmpty) return SleepDefaults.fallback;
    int avgMin(Iterable<int> xs) {
      // Media circular simple: las horas de acostarse tras medianoche suman 24 h.
      final l = xs.map((x) => x < 12 * 60 ? x + 24 * 60 : x).toList();
      return (l.reduce((a, b) => a + b) / l.length).round() % (24 * 60);
    }

    final beds = [for (final r in rows) ?r.bedTime];
    final wakes = [for (final r in rows) ?r.wakeTime];
    final q = (rows.map((r) => r.quality).reduce((a, b) => a + b) / rows.length).round();
    final hours = (rows.map((r) => r.hours).reduce((a, b) => a + b) / rows.length).round();
    final bed = beds.isEmpty ? SleepDefaults.fallback.bed : (avgMin(beds) / 5).round() * 5 % 1440;
    final wake = wakes.isEmpty
        ? SleepDefaults.fallback.wake
        : ((wakes.reduce((a, b) => a + b) / wakes.length) / 5).round() * 5;
    return SleepDefaults(hours: hours.clamp(5, 9), quality: q.clamp(1, 4), bed: bed, wake: wake);
  }

  // ---------- Recuperación ----------

  Future<int> finishedSessions() async =>
      (await _db
              .customSelect('SELECT COUNT(*) c FROM sessions WHERE ended_at IS NOT NULL')
              .getSingle())
          .read<int>('c');

  Future<List<Stimulus>> stimuli() async {
    final from = _now().subtract(const Duration(days: 6));
    final rows = await _db
        .customSelect(
          'SELECT m.muscle, m.role, l.done_at, '
          "(e.equipment_json LIKE '%\"cardio\"%') AS cardio FROM set_logs l "
          'JOIN exercise_muscles m ON m.exercise_id = l.exercise_id '
          'LEFT JOIN exercises e ON e.id = l.exercise_id '
          "WHERE l.set_type != 'warmup' AND l.done_at >= ?",
          variables: [Variable<DateTime>(from)],
          readsFrom: {_db.setLogs, _db.exerciseMuscles, _db.exercises},
        )
        .get();
    return [
      for (final r in rows)
        Stimulus(
          r.read<String>('muscle'),
          // Cardio pesa poco en la recuperación (Fase 7A).
          (r.read<String>('role') == 'primary' ? 1 : 0.5) *
              ((r.read<int?>('cardio') ?? 0) == 1 ? 0.25 : 1),
          r.read<DateTime>('done_at'),
        ),
    ];
  }

  Future<List<RoutineCandidate>> candidates() async {
    final rows = await _db
        .customSelect(
          'SELECT r.id, r.name, m.muscle, SUM(re.sets) n, '
          '(SELECT MAX(s.started_at) FROM sessions s WHERE s.routine_id = r.id) last '
          'FROM routines r JOIN routine_exercises re ON re.routine_id = r.id '
          "JOIN exercise_muscles m ON m.exercise_id = re.exercise_id AND m.role = 'primary' "
          'WHERE r.deleted_at IS NULL GROUP BY r.id, m.muscle ORDER BY r.id, n DESC',
        )
        .get();
    final out = <String, (String, DateTime?, List<String>)>{};
    for (final r in rows) {
      final id = r.read<String>('id');
      final e = out[id] ??= (r.read<String>('name'), r.readNullable<DateTime>('last'), []);
      e.$3.add(r.read<String>('muscle'));
    }
    return [
      for (final e in out.entries)
        RoutineCandidate(id: e.key, name: e.value.$1, primary: e.value.$3, lastDone: e.value.$2),
    ];
  }

  Future<WeeklyLoad> weeklyLoad() async {
    final start = weekStart(_now()).subtract(const Duration(days: 7 * 7));
    final rows = await _db
        .customSelect(
          'SELECT kg, reps, done_at FROM set_logs '
          "WHERE set_type != 'warmup' AND done_at >= ?",
          variables: [Variable<DateTime>(start)],
          readsFrom: {_db.setLogs},
        )
        .get();
    final weeks = List<double>.filled(8, 0);
    for (final r in rows) {
      final d = r.read<DateTime>('done_at');
      final i = weekStart(d).difference(start).inDays ~/ 7;
      if (i >= 0 && i < 8) weeks[i] += r.read<double>('kg') * r.read<int>('reps');
    }
    return WeeklyLoad(weeks, [
      for (var i = 0; i < 8; i++) isoWeek(start.add(Duration(days: 7 * i + 3))),
    ], weekday: _now().weekday);
  }

  Future<DeloadInfo?> deload() async {
    final v = await _db.profileDao.getMeta(deloadKey);
    if (v == null || v.isEmpty) return null;
    final d = DeloadInfo.fromJson(jsonDecode(v) as Map<String, dynamic>);
    return d.until.compareTo(ymd(_now())) >= 0 ? d : null;
  }

  /// Reducción de series de la descarga activa (0 = ninguna).
  Future<int> deloadPct() async => (await deload())?.pct ?? 0;

  /// APLICAR (F15-03): 7 días con −40 % de series; si sigues un plan, su semana
  /// actual pasa a ser de descarga (peso −10 % del plan). Devuelve lo previo para DESHACER.
  Future<String?> applyDeload() async {
    final prev = await _db.profileDao.getMeta(deloadKey);
    String? weekId;
    double? prevLoad;
    final e = await (_db.select(
      _db.planEnrollments,
    )..where((t) => t.active.equals(true))).getSingleOrNull();
    if (e != null) {
      final w = await (_db.select(
        _db.planWeeks,
      )..where((t) => t.planId.equals(e.planId) & t.idx.equals(e.currentWeek))).getSingleOrNull();
      if (w != null && !w.isDeload) {
        weekId = w.id;
        prevLoad = w.loadPct;
        await (_db.update(_db.planWeeks)..where((t) => t.id.equals(w.id))).write(
          const PlanWeeksCompanion(isDeload: Value(true), loadPct: Value(90)),
        );
      }
    }
    final info = DeloadInfo(
      until: ymd(_now().add(const Duration(days: 6))),
      pct: WeeklyLoad.deloadPct,
      planWeekId: weekId,
      prevLoad: prevLoad,
    );
    await _db.profileDao.setMeta(deloadKey, jsonEncode(info.toJson()));
    return prev;
  }

  Future<void> undoDeload(String? prev) async {
    final d = await deload();
    if (d?.planWeekId != null) {
      await (_db.update(_db.planWeeks)..where((t) => t.id.equals(d!.planWeekId!))).write(
        PlanWeeksCompanion(isDeload: const Value(false), loadPct: Value(d!.prevLoad ?? 100)),
      );
    }
    await _db.profileDao.setMeta(deloadKey, prev ?? '');
  }

  Future<RecoveryData> load() async {
    final sleep = await sleepToday();
    final energy = await energyToday();
    final f = Recovery.factor(
      sleepHours: sleep?.hours,
      sleepQuality: sleep?.quality,
      energy: energy,
    );
    final states = Recovery.map(await stimuli(), _now(), muscles: DomainLabels.muscles, factor: f);
    return RecoveryData(
      sessions: await finishedSessions(),
      states: states,
      sleep: sleep,
      energy: energy,
      suggestion: Recovery.suggest(await candidates(), states),
      load: await weeklyLoad(),
      deloadActive: await deload() != null,
      defaults: await sleepDefaults(),
    );
  }
}

final recoveryRepositoryProvider = Provider(
  (ref) => RecoveryRepository(ref.watch(databaseProvider), clock: ref.watch(clockProvider)),
);

/// Se recalcula al guardar series, sueño, energía o la descarga.
final recoveryProvider = StreamProvider.autoDispose<RecoveryData>((ref) {
  final db = ref.watch(databaseProvider);
  final repo = ref.watch(recoveryRepositoryProvider);
  return db
      .customSelect(
        'SELECT (SELECT COUNT(*) FROM set_logs) + (SELECT COUNT(*) FROM sleep_logs) + '
        '(SELECT COUNT(*) FROM energy_checkins) + (SELECT COUNT(*) FROM app_meta) c',
        readsFrom: {db.setLogs, db.sleepLogs, db.energyCheckins, db.appMetaTable, db.sessions},
      )
      .watch()
      .asyncMap((_) => repo.load());
});
