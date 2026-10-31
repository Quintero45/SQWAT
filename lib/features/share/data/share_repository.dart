import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/app_database.dart';
import '../../../core/db/db_providers.dart';
import '../../../core/utils/clock.dart';
import '../../streak/domain/streak.dart';
import '../../workout/data/workout_repository.dart';
import '../domain/share_models.dart';

/// Lee lo necesario para los artes y recuerda la última elección (share_prefs).
class ShareRepository {
  ShareRepository(this._db, this._workouts, {DateTime Function()? clock})
    : _now = clock ?? DateTime.now;
  final AppDatabase _db;
  final WorkoutRepository _workouts;
  final DateTime Function() _now;

  Future<SharePrefs> prefs() async {
    await _db.customStatement("INSERT OR IGNORE INTO share_prefs (id) VALUES ('me')");
    return (_db.select(_db.sharePrefsTable)..where((t) => t.id.equals('me'))).getSingle();
  }

  Future<void> saveStylePrefs({bool? showWeight, ShareInk? ink}) async {
    await prefs();
    await (_db.update(_db.sharePrefsTable)..where((t) => t.id.equals('me'))).write(
      SharePrefsTableCompanion(
        showWeight: showWeight == null ? const Value.absent() : Value(showWeight),
        inkColor: ink == null ? const Value.absent() : Value(ink.name),
      ),
    );
  }

  /// Fase 6 · último estilo elegido (app_meta `share.style`).
  Future<ShareStyle?> lastStyle() async {
    final r = await (_db.select(
      _db.appMetaTable,
    )..where((m) => m.key.equals('share.style'))).getSingleOrNull();
    if (r == null) return null;
    return ShareStyle.values.where((s) => s.name == r.value).firstOrNull;
  }

  Future<void> saveLastStyle(ShareStyle s) => _db
      .into(_db.appMetaTable)
      .insertOnConflictUpdate(
        AppMetaTableCompanion(key: const Value('share.style'), value: Value(s.name)),
      );

  Future<void> savePrefs({
    ShareTemplate? template,
    ShareFormat? format,
    bool? showWeight,
    bool? prBadge,
    ShareBg? background,
  }) async {
    await prefs();
    await (_db.update(_db.sharePrefsTable)..where((t) => t.id.equals('me'))).write(
      SharePrefsTableCompanion(
        template: template == null ? const Value.absent() : Value(template.name),
        format: format == null ? const Value.absent() : Value(format.code),
        showWeight: showWeight == null ? const Value.absent() : Value(showWeight),
        prBadge: prBadge == null ? const Value.absent() : Value(prBadge),
        background: background == null ? const Value.absent() : Value(background.name),
      ),
    );
  }

  /// Última sesión terminada (para compartir desde la notificación o Progreso).
  Future<String?> lastSessionId() async {
    final r = await _db
        .customSelect(
          'SELECT id FROM sessions WHERE ended_at IS NOT NULL ORDER BY started_at DESC LIMIT 1',
        )
        .getSingleOrNull();
    return r?.read<String>('id');
  }

  Future<WorkoutShareData> workout(String sessionId) async {
    final s = await _workouts.session(sessionId);
    final sum = await _workouts.summary(sessionId);
    // Mejor serie de trabajo de cada ejercicio, en el orden en que se hizo.
    final rows = await _db
        .customSelect(
          'SELECT l.exercise_id, e.name_es name, l.kg, l.reps, MIN(l.done_at) first, '
          '(SELECT COUNT(*) FROM set_logs y WHERE y.session_id = l.session_id '
          "AND y.exercise_id = l.exercise_id AND y.set_type != 'warmup') n "
          'FROM set_logs l JOIN exercises e ON e.id = l.exercise_id '
          "WHERE l.session_id = ? AND l.set_type != 'warmup' "
          'AND l.kg = (SELECT MAX(kg) FROM set_logs x WHERE x.session_id = l.session_id '
          "AND x.exercise_id = l.exercise_id AND x.set_type != 'warmup') "
          'GROUP BY l.exercise_id ORDER BY first',
          variables: [Variable.withString(sessionId)],
          readsFrom: {_db.setLogs, _db.exercises},
        )
        .get();
    final work = await _db
        .customSelect(
          "SELECT COUNT(*) c FROM set_logs WHERE session_id = ? AND set_type != 'warmup'",
          variables: [Variable.withString(sessionId)],
        )
        .getSingle();
    final top = sum.prs.isEmpty ? null : sum.prs.first;
    return WorkoutShareData(
      sessionId: sessionId,
      title: sum.routineName ?? 'Entreno libre',
      date: s.startedAt,
      minutes: sum.duration.inMinutes.clamp(1, 999),
      volumeKg: sum.volumeKg,
      sets: work.read<int>('c'),
      prCount: sum.prs.length,
      lines: [
        for (final r in rows)
          ShareLine(
            r.read<String>('name'),
            r.read<double>('kg'),
            r.read<int>('reps'),
            sets: r.read<int>('n'),
          ),
      ],
      pr: top == null
          ? null
          : SharePr(top.exerciseName, top.kg, top.reps, prevKg: await _prevKg(sessionId, top)),
    );
  }

  /// Mejor peso de trabajo en ese ejercicio ANTES de esta sesión (F22-21).
  Future<double?> _prevKg(String sessionId, SessionPr pr) async {
    final r = await _db
        .customSelect(
          'SELECT MAX(l.kg) m FROM set_logs l JOIN exercises e ON e.id = l.exercise_id '
          "WHERE e.name_es = ? AND l.session_id != ? AND l.set_type != 'warmup' "
          'AND l.done_at < (SELECT MIN(done_at) FROM set_logs WHERE session_id = ?)',
          variables: [
            Variable.withString(pr.exerciseName),
            Variable.withString(sessionId),
            Variable.withString(sessionId),
          ],
          readsFrom: {_db.setLogs, _db.exercises},
        )
        .getSingleOrNull();
    return r?.read<double?>('m');
  }

  /// Fase 5 · datos de los estilos F20 (semana, mes, músculos y último logro).
  Future<StyleShareData> styleData(
    String sessionId, {
    required List<double> dailyKg,
    required double weekKg,
    required int weekSessions,
    required StreakResult? streak,
    String Function(String id)? achievementTitle,
  }) async {
    final w = await workout(sessionId);
    final rows = await _db
        .customSelect(
          'SELECT m.muscle, SUM(m.pct) score FROM set_logs l '
          'JOIN exercise_muscles m ON m.exercise_id = l.exercise_id '
          "WHERE l.session_id = ? AND l.set_type != 'warmup' "
          'GROUP BY m.muscle ORDER BY score DESC LIMIT 4',
          variables: [Variable.withString(sessionId)],
          readsFrom: {_db.setLogs, _db.exerciseMuscles},
        )
        .get();
    final top = rows.isEmpty ? 1 : rows.first.read<int>('score').clamp(1, 1 << 30);
    final month = DateTime(w.date.year, w.date.month);
    final days = <int>{
      for (final MapEntry(key: k, value: v) in (streak?.days ?? const {}).entries)
        if (k.date.year == month.year && k.date.month == month.month && v == DayStatus.trained)
          k.date.day,
    };
    final last =
        await (_db.select(_db.achievements)
              ..orderBy([(a) => OrderingTerm.desc(a.unlockedAt)])
              ..limit(1))
            .getSingleOrNull();
    final goal = await _db
        .customSelect("SELECT days_per_week d FROM user_profile WHERE id = 'me'")
        .getSingleOrNull();
    return StyleShareData(
      workout: w,
      weekNo: isoWeek(w.date),
      weekKg: weekKg,
      weekSessions: weekSessions,
      weekGoal: goal?.read<int>('d') ?? 3,
      dailyKg: dailyKg,
      streakDays: streak?.current ?? 0,
      month: month,
      monthDays: days,
      muscles: [for (final r in rows) (r.read<String>('muscle'), r.read<int>('score') / top)],
      achievement: last == null ? null : (achievementTitle?.call(last.id) ?? last.id),
      streakWeeks: weekStreak(
        streak?.days ?? const {},
        DayKey.of(_now()),
        goal?.read<int>('d') ?? 3,
      ),
      totalSessions:
          (await _db
                  .customSelect('SELECT COUNT(*) c FROM sessions WHERE ended_at IS NOT NULL')
                  .getSingle())
              .read<int>('c'),
      twoWeeks: twoWeeks(streak?.days ?? const {}, DayKey.of(_now())),
    );
  }

  /// Racha para F14-15: 3 semanas (lunes a domingo) que terminan en la actual.
  StreakShareData streak(StreakResult r) {
    final today = DayKey.of(_now());
    final monday = today.plus(-(today.weekday - 1) - 14);
    final grid = [
      for (var i = 0; i < 21; i++)
        switch (r.days[monday.plus(i)]) {
          DayStatus.trained || DayStatus.rest || DayStatus.frozen => true,
          _ => false,
        },
    ];
    return StreakShareData(days: r.current, record: r.best, week: isoWeek(_now()), grid: grid);
  }
}

/// F22-06/20 · Semanas seguidas con al menos [goal] días entrenados, contando
/// hacia atrás desde la semana de [today]. La semana actual suma si ya cumplió y,
/// si aún no, no rompe la racha (la semana sigue abierta).
int weekStreak(Map<DayKey, DayStatus> days, DayKey today, int goal) {
  final need = goal.clamp(1, 7);
  var monday = today.plus(-(today.weekday - 1));
  int trained(DayKey m) =>
      [for (var i = 0; i < 7; i++) days[m.plus(i)]].where((s) => s == DayStatus.trained).length;
  var n = 0;
  if (trained(monday) >= need) n++;
  for (var k = 0; k < 520; k++) {
    monday = monday.plus(-7);
    if (trained(monday) < need) break;
    n++;
  }
  return n;
}

/// F22-20 · 14 casillas: semana pasada y esta (lunes a domingo); true = entrenó.
List<bool> twoWeeks(Map<DayKey, DayStatus> days, DayKey today) {
  final monday = today.plus(-(today.weekday - 1) - 7);
  return [for (var i = 0; i < 14; i++) days[monday.plus(i)] == DayStatus.trained];
}

/// Semana ISO 8601 (la semana 1 contiene el primer jueves del año).
int isoWeek(DateTime d) {
  final day = DateTime(d.year, d.month, d.day);
  final thursday = day.add(Duration(days: 4 - day.weekday));
  final first = DateTime(thursday.year);
  return 1 + thursday.difference(first).inDays ~/ 7;
}

final shareRepositoryProvider = Provider(
  (ref) => ShareRepository(
    ref.watch(databaseProvider),
    ref.watch(workoutRepositoryProvider),
    clock: ref.watch(clockProvider),
  ),
);
