import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/app_database.dart';
import '../../../core/db/db_providers.dart';
import '../../../core/utils/clock.dart';
import '../../achievements/domain/catalog.dart';
import '../../streak/domain/streak.dart';
import '../domain/stats.dart';

/// Rango del selector de Progreso (F06-01).
enum StatsRange { week, month, year }

/// Todo lo que pintan Hoy, Progreso y Logros, calculado de una vez.
class StatsSnapshot {
  const StatsSnapshot({
    required this.sessions,
    required this.streak,
    required this.bestStreak,
    required this.trainedThisWeek,
    required this.weekVolumeKg,
    required this.prevWeekVolumeKg,
    required this.lastPr,
    required this.prCount,
    required this.firstPrAt,
    required this.bestLifts,
    required this.dailyVolume,
    this.streakResult,
    this.streakAhead = const [],
    this.facts,
    this.stored = const {},
  });

  final List<SessionStat> sessions;
  final int streak;
  final int bestStreak;

  /// Días de la semana actual con entreno (1 = lunes … 7).
  final Set<int> trainedThisWeek;
  final double weekVolumeKg;
  final double prevWeekVolumeKg;
  final ({String name, double kg, double? delta})? lastPr;
  final int prCount;
  final DateTime? firstPrAt;
  final List<BestLift> bestLifts;

  /// Volumen por día de esta semana (lunes…domingo).
  final List<double> dailyVolume;

  /// Racha completa (días, comodín) para F08-02. NULL en estados de carga.
  final StreakResult? streakResult;

  /// Racha de hoy y de los 7 días siguientes si no se entrena (widget a medianoche).
  final List<int> streakAhead;

  int get sessionCount => sessions.length;

  /// Hechos para el catálogo de logros (NULL en estados de carga).
  final AchievementFacts? facts;

  /// Logros ya guardados en BD: id → fecha de desbloqueo.
  final Map<String, DateTime> stored;

  /// Catálogo completo con su estado (guardado manda; si no, lo calculado).
  List<Achievement> get achievements {
    final computed = facts == null ? const <String, DateTime>{} : evaluateAchievements(facts!);
    return [
      for (final d in achievementCatalog)
        Achievement(
          id: d.id,
          title: d.title,
          description: d.description,
          icon: d.icon,
          unlocked: stored.containsKey(d.id) || computed.containsKey(d.id),
          unlockedAt: stored[d.id] ?? computed[d.id],
        ),
    ];
  }

  int sessionsIn(DateTime from, DateTime to) =>
      sessions.where((s) => !s.startedAt.isBefore(from) && s.startedAt.isBefore(to)).length;
}

/// Lecturas agregadas para las pantallas de estadísticas (SQL hace las sumas).
class StatsRepository {
  StatsRepository(this._db, {DateTime Function()? clock}) : _now = clock ?? DateTime.now;

  final AppDatabase _db;
  final DateTime Function() _now;

  Stream<StatsSnapshot> watch() => _db
      .customSelect(
        'SELECT COUNT(*) c FROM sessions WHERE ended_at IS NOT NULL',
        readsFrom: {
          _db.sessions,
          _db.setLogs,
          _db.personalRecords,
          _db.weekPlanDays,
          _db.streakFreezes,
          _db.achievements,
          _db.bodyWeights,
          _db.measurements,
          _db.progressPhotos,
        },
      )
      .watch()
      .asyncMap((_) => load());

  Future<StatsSnapshot> load() async {
    final now = _now();
    final rows = await _db
        .customSelect(
          'SELECT s.started_at, s.volume_kg, '
          '(SELECT COUNT(*) FROM set_logs l WHERE l.session_id = s.id) n '
          'FROM sessions s WHERE s.ended_at IS NOT NULL ORDER BY s.started_at',
          readsFrom: {_db.sessions, _db.setLogs},
        )
        .get();
    final sessions = [
      for (final r in rows)
        SessionStat(
          startedAt: _db.typeMapping.read(DriftSqlType.dateTime, r.data['started_at'])!,
          volumeKg: r.read<double>('volume_kg'),
          sets: r.read<int>('n'),
        ),
    ];
    final days = sessions.map((s) => s.startedAt);
    final ws = weekStart(now);
    final pws = ws.subtract(const Duration(days: 7));
    double vol(DateTime a, DateTime b) => sessions
        .where((s) => !s.startedAt.isBefore(a) && s.startedAt.isBefore(b))
        .fold(0, (x, s) => x + s.volumeKg);
    final daily = List<double>.filled(7, 0);
    for (final s in sessions.where((s) => !s.startedAt.isBefore(ws))) {
      daily[s.startedAt.weekday - 1] += s.volumeKg;
    }

    final best = await _db
        .customSelect(
          'SELECT r.exercise_id, e.name_es, r.value FROM personal_records r '
          "JOIN exercises e ON e.id = r.exercise_id WHERE r.kind = 'max_kg' "
          'ORDER BY r.value DESC',
          readsFrom: {_db.personalRecords, _db.exercises},
        )
        .get();
    final prAgg = await _db
        .customSelect(
          'SELECT COUNT(*) c, MIN(done_at) f FROM set_logs WHERE is_pr = 1',
          readsFrom: {_db.setLogs},
        )
        .getSingle();
    final last = await _db
        .customSelect(
          'SELECT e.name_es, l.kg, l.exercise_id, l.done_at FROM set_logs l '
          'JOIN exercises e ON e.id = l.exercise_id WHERE l.is_pr = 1 '
          'ORDER BY l.done_at DESC LIMIT 1',
          readsFrom: {_db.setLogs, _db.exercises},
        )
        .getSingleOrNull();
    ({String name, double kg, double? delta})? lastPr;
    if (last != null) {
      final prev = await _db
          .customSelect(
            "SELECT MAX(kg) m FROM set_logs WHERE exercise_id = ? AND set_type != 'warmup' "
            'AND done_at < ?',
            variables: [
              Variable.withString(last.read<String>('exercise_id')),
              Variable(last.data['done_at']),
            ],
          )
          .getSingle();
      final p = prev.read<double?>('m');
      final kg = last.read<double>('kg');
      lastPr = (name: last.read<String>('name_es'), kg: kg, delta: p == null ? null : kg - p);
    }
    final f = prAgg.data['f'];
    final (streak, ahead) = await _streak(days, now);
    DateTime dt(Object? v) => _db.typeMapping.read(DriftSqlType.dateTime, v)!;
    final prDates = [
      for (final r
          in await _db
              .customSelect(
                'SELECT done_at FROM set_logs WHERE is_pr = 1 ORDER BY done_at',
                readsFrom: {_db.setLogs},
              )
              .get())
        dt(r.data['done_at']),
    ];
    Future<int> count(String sql) async => (await _db.customSelect(sql).getSingle()).read<int>('c');
    final facts = AchievementFacts(
      sessions: sessions,
      now: now,
      prDates: prDates,
      maxKgByExercise: {
        for (final b in best.reversed) b.read<String>('exercise_id'): b.read<double>('value'),
      },
      bestStreak: streak.best,
      freezesUsed: await count('SELECT COUNT(*) c FROM streak_freezes'),
      bodyWeights: await count('SELECT COUNT(*) c FROM body_weights'),
      measurements: await count('SELECT COUNT(*) c FROM measurements'),
      photos: await count('SELECT COUNT(*) c FROM progress_photos'),
      distinctExercises: await count('SELECT COUNT(DISTINCT exercise_id) c FROM set_logs'),
      totalSets: await count('SELECT COUNT(*) c FROM set_logs'),
    );
    final stored = {for (final a in await _db.select(_db.achievements).get()) a.id: a.unlockedAt};
    return StatsSnapshot(
      sessions: sessions,
      streak: streak.current,
      bestStreak: streak.best,
      streakResult: streak,
      streakAhead: ahead,
      trainedThisWeek: {
        for (final s in sessions.where((s) => !s.startedAt.isBefore(ws))) s.startedAt.weekday,
      },
      weekVolumeKg: vol(ws, ws.add(const Duration(days: 7))),
      prevWeekVolumeKg: vol(pws, ws),
      lastPr: lastPr,
      prCount: prAgg.read<int>('c'),
      firstPrAt: f == null ? null : _db.typeMapping.read(DriftSqlType.dateTime, f),
      bestLifts: [
        for (final b in best)
          BestLift(
            exerciseId: b.read<String>('exercise_id'),
            name: b.read<String>('name_es'),
            maxKg: b.read<double>('value'),
          ),
      ],
      dailyVolume: daily,
      facts: facts,
      stored: stored,
    );
  }

  /// Mejor serie (kg) por sesión de un ejercicio dentro del rango (para la gráfica).
  Future<List<({DateTime at, double kg})>> bestSetSeries(String exerciseId, DateTime from) async {
    final rows = await _db
        .customSelect(
          'SELECT s.started_at, MAX(l.kg) kg FROM set_logs l JOIN sessions s ON s.id = l.session_id '
          "WHERE l.exercise_id = ? AND l.set_type != 'warmup' AND s.started_at >= ? "
          'GROUP BY s.id ORDER BY s.started_at',
          variables: [Variable.withString(exerciseId), Variable<DateTime>(from)],
          readsFrom: {_db.setLogs, _db.sessions},
        )
        .get();
    return [
      for (final r in rows)
        (
          at: _db.typeMapping.read(DriftSqlType.dateTime, r.data['started_at'])!,
          kg: r.read<double>('kg'),
        ),
    ];
  }

  /// Ejercicio con más series registradas (protagonista de la gráfica).
  Future<({String id, String name})?> topExercise() async {
    final r = await _db
        .customSelect(
          'SELECT l.exercise_id, e.name_es FROM set_logs l JOIN exercises e ON e.id = l.exercise_id '
          "WHERE l.set_type != 'warmup' GROUP BY l.exercise_id ORDER BY COUNT(*) DESC LIMIT 1",
          readsFrom: {_db.setLogs},
        )
        .getSingleOrNull();
    return r == null ? null : (id: r.read<String>('exercise_id'), name: r.read<String>('name_es'));
  }

  /// Racha con el plan semanal y los comodines (2.4). Guarda los comodines que
  /// el cálculo gaste (idempotente: la PK por mes impide gastar dos).
  Future<(StreakResult, List<int>)> _streak(Iterable<DateTime> sessionStarts, DateTime now) async {
    final plan = {
      for (final d in await _db.select(_db.weekPlanDays).get())
        d.weekday: d.routineId != null
            ? PlanKind.train
            : d.isRest
            ? PlanKind.rest
            : PlanKind.none,
    };
    final used = {
      for (final f in await _db.select(_db.streakFreezes).get()) f.month: DayKey.parse(f.date),
    };
    final settings = await _db.profileDao.getSettings();
    final trained = sessionStarts.map(DayKey.of).toSet();
    final r = computeStreak(
      trainedDays: trained,
      plan: plan,
      usedFreezes: used,
      today: DayKey.of(now),
      freezesPerMonth: settings.streakFreezesMonth,
    );
    for (final e in r.newFreezes.entries) {
      await _db
          .into(_db.streakFreezes)
          .insert(
            StreakFreezesCompanion.insert(month: e.key, date: e.value),
            mode: InsertMode.insertOrIgnore,
          );
    }
    final ahead = streakAhead(
      trainedDays: trained,
      plan: plan,
      usedFreezes: {...used, ...r.newFreezes},
      today: DayKey.of(now),
      freezesPerMonth: settings.streakFreezesMonth,
    );
    return (r, ahead);
  }

  DateTime now() => _now();
}

final statsRepositoryProvider = Provider<StatsRepository>(
  (ref) => StatsRepository(ref.watch(databaseProvider), clock: ref.watch(clockProvider)),
);

final statsProvider = StreamProvider<StatsSnapshot>(
  (ref) => ref.watch(statsRepositoryProvider).watch(),
);
