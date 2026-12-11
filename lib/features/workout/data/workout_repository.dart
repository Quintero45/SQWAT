import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../core/db/app_database.dart';
import '../../../core/db/db_providers.dart';
import '../../../core/l10n/locale_resolver.dart';
import '../../recovery/data/recovery_repository.dart';
import '../domain/pr_detector.dart';
import '../domain/progression.dart';
import '../domain/set_type.dart';

/// Un ejercicio dentro de la sesión activa (lo que pinta el logger).
class PlannedExercise {
  const PlannedExercise({
    required this.exerciseId,
    required this.name,
    required this.sets,
    required this.reps,
    required this.restSec,
    this.kg,
    this.supersetGroup,
    this.notes,
    this.fromPlan = false,
    this.swappedFrom,
    this.position,
  });

  /// Posición en la rutina (null: ejercicio añadido/registrado fuera de la rutina).
  final int? position;

  /// Ejercicio original de la rutina si se cambió "solo hoy" (F17-08).
  final String? swappedFrom;

  /// El peso lo decide el plan (semana y descarga): no se aplica la sugerencia.
  final bool fromPlan;
  final String exerciseId;
  final String name;
  final int sets;
  final int reps;
  final int restSec;
  final double? kg;
  final int? supersetGroup;
  final String? notes;
}

/// Resultado de guardar una serie.
class LoggedSet {
  const LoggedSet({required this.id, required this.hits});
  final String id;
  final List<PrHit> hits;
}

/// Récord batido en una sesión, con nombre para el resumen.
class SessionPr {
  const SessionPr({
    required this.exerciseName,
    required this.kg,
    required this.reps,
    required this.e1rm,
    required this.previousE1rm,
  });
  final String exerciseName;
  final double kg;
  final int reps;
  final double e1rm;
  final double? previousE1rm;
}

class SessionSummary {
  const SessionSummary({
    required this.sessionId,
    required this.routineName,
    required this.duration,
    required this.volumeKg,
    required this.sets,
    required this.prs,
  });
  final String sessionId;
  final String? routineName;
  final Duration duration;
  final double volumeKg;
  final int sets;
  final List<SessionPr> prs;
}

/// Repositorio del entrenamiento activo (tareas 1.16–1.19).
///
/// Aprenderás:
/// - **Escritura incremental**: cada serie se guarda EN EL MOMENTO. Si el móvil se
///   apaga a mitad, no pierdes nada y Hoy ofrece "Continuar".
/// - Los récords son una caché: tras borrar una serie se reconstruyen desde set_logs.
/// - Ids deterministas en `personal_records` (`ejercicio:tipo:kg`) → upsert limpio.
class WorkoutRepository {
  WorkoutRepository(this._db, {Uuid uuid = const Uuid(), DateTime Function()? clock})
    : _uuid = uuid,
      _now = clock ?? DateTime.now;

  final AppDatabase _db;
  final Uuid _uuid;
  final DateTime Function() _now;

  DateTime now() => _now();

  Future<Session?> activeSession() => _db.sessionsDao.activeSession();

  Stream<Session?> watchActiveSession() =>
      (_db.select(_db.sessions)
            ..where((s) => s.endedAt.isNull())
            ..orderBy([(s) => OrderingTerm.desc(s.startedAt)])
            ..limit(1))
          .watchSingleOrNull();

  /// Empieza una sesión desde una rutina (o vacía). Si ya hay una en curso, la devuelve.
  /// [planSessionId]: la sesión viene de un plan (F11-03) → aplica su % de carga.
  Future<String> start(String? routineId, {String? planSessionId}) async {
    final active = await activeSession();
    if (active != null) return active.id;
    final id = _uuid.v4();
    await _db.sessionsDao.startSession(
      SessionsCompanion.insert(
        id: id,
        routineId: Value(routineId),
        startedAt: _now(),
        planSessionId: Value(planSessionId),
      ),
    );
    return id;
  }

  Future<Session> session(String id) =>
      (_db.select(_db.sessions)..where((s) => s.id.equals(id))).getSingle();

  Future<String?> routineName(String? routineId) async =>
      routineId == null ? null : (await _db.routinesDao.routineById(routineId))?.name;

  /// Plan de la sesión a partir de la rutina, con la sugerencia ya aplicada como kg.
  Future<List<PlannedExercise>> plan(String sessionId) async {
    final s = await session(sessionId);
    if (s.routineId == null) return const [];
    final items = await _db.routinesDao.itemsOf(s.routineId!);
    // Semana de descarga de un plan: el peso planificado baja (−10 %), redondeado a 2,5.
    var pct = 100.0;
    if (s.planSessionId != null) {
      final r = await _db
          .customSelect(
            'SELECT pw.load_pct p FROM plan_sessions ps JOIN plan_weeks pw '
            'ON pw.id = ps.plan_week_id WHERE ps.id = ?',
            variables: [Variable.withString(s.planSessionId!)],
          )
          .getSingleOrNull();
      pct = r?.read<double>('p') ?? 100;
    }
    // Descarga aplicada desde Recuperación (F15-03): −40 % de series durante 7 días.
    final cut = await RecoveryRepository(_db, clock: _now).deloadPct();
    int sets(int n) => cut == 0 ? n : (n * (100 - cut) / 100).round().clamp(1, n);
    double? load(double? kg) =>
        kg == null || pct == 100 ? kg : ((kg * pct / 100) / 2.5).round() * 2.5;
    final swaps = await this.swaps(sessionId);
    final out = <PlannedExercise>[];
    for (final (pos, it) in items.indexed) {
      final sw = swaps[pos];
      if (sw == null) {
        out.add(
          PlannedExercise(
            exerciseId: it.exercise.id,
            name: localizedName(it.exercise.nameEs, it.exercise.nameEn),
            sets: sets(it.item.sets),
            reps: it.item.reps,
            restSec: it.item.restSec,
            kg: load(it.item.weightKg),
            supersetGroup: it.item.supersetGroup,
            notes: it.item.notes,
            fromPlan: s.planSessionId != null,
            position: pos,
          ),
        );
      } else {
        // Cambio "solo hoy": el peso sale del historial del nuevo ejercicio.
        out.add(
          PlannedExercise(
            exerciseId: sw.exerciseId,
            name: await exerciseName(sw.exerciseId),
            sets: sw.sets,
            reps: it.item.reps,
            restSec: it.item.restSec,
            supersetGroup: it.item.supersetGroup,
            swappedFrom: it.exercise.id,
            position: pos,
          ),
        );
      }
    }
    return out;
  }

  static String _swapKey(String sessionId) => 'session.swaps.$sessionId';

  /// Cambios "solo hoy" de la sesión: posición en la rutina → (ejercicio, series que quedan).
  Future<Map<int, ({String exerciseId, int sets})>> swaps(String sessionId) async {
    final v = await _db.profileDao.getMeta(_swapKey(sessionId));
    if (v == null) return const {};
    final m = jsonDecode(v) as Map<String, dynamic>;
    return {
      for (final e in m.entries)
        int.parse(e.key): (
          exerciseId: (e.value as Map<String, dynamic>)['ex'] as String,
          sets: (e.value as Map<String, dynamic>)['sets'] as int,
        ),
    };
  }

  /// Cambia el ejercicio en la posición [position] de la rutina de la sesión.
  /// - [always] = false: solo en esta sesión (app_meta).
  /// - [always] = true: también en la rutina (las próximas sesiones ya lo traen).
  /// Las series ya hechas se quedan con el ejercicio original.
  Future<void> swapExercise({
    required String sessionId,
    required int position,
    required String toExerciseId,
    required int remainingSets,
    required bool always,
  }) async {
    final s = await session(sessionId);
    final current = Map<int, ({String exerciseId, int sets})>.of(await swaps(sessionId));
    current[position] = (exerciseId: toExerciseId, sets: remainingSets);
    await _db.profileDao.setMeta(
      _swapKey(sessionId),
      jsonEncode({
        for (final e in current.entries)
          '${e.key}': {'ex': e.value.exerciseId, 'sets': e.value.sets},
      }),
    );
    if (always && s.routineId != null) {
      final items = await _db.routinesDao.itemsOf(s.routineId!);
      if (position < items.length) {
        await (_db.update(
          _db.routineExercises,
        )..where((r) => r.id.equals(items[position].item.id))).write(
          RoutineExercisesCompanion(exerciseId: Value(toExerciseId), weightKg: const Value(null)),
        );
      }
    }
  }

  Future<String> exerciseName(String id) async {
    final e = await (_db.select(_db.exercises)..where((e) => e.id.equals(id))).getSingle();
    return localizedName(e.nameEs, e.nameEn);
  }

  /// Series de la ÚLTIMA sesión (terminada o no, distinta de la actual) con ese ejercicio.
  Future<List<PrevSet>> previousSets(String exerciseId, {String? excludeSession}) async {
    final rows = await _db
        .customSelect(
          'SELECT l.kg, l.reps, l.set_type FROM set_logs l '
          'WHERE l.exercise_id = ?1 AND l.session_id = ('
          '  SELECT l2.session_id FROM set_logs l2 '
          '  WHERE l2.exercise_id = ?1 AND l2.session_id != ?2 '
          '  ORDER BY l2.done_at DESC LIMIT 1) '
          'ORDER BY l.set_index',
          variables: [Variable.withString(exerciseId), Variable.withString(excludeSession ?? '')],
          readsFrom: {_db.setLogs},
        )
        .get();
    return [
      for (final r in rows)
        PrevSet(
          kg: r.read<double>('kg'),
          reps: r.read<int>('reps'),
          type: SetType.fromCode(r.read<String>('set_type')),
        ),
    ];
  }

  /// Series de las últimas [limit] sesiones del ejercicio, la más reciente primero
  /// (progresión automática F17-11).
  Future<List<List<PrevSet>>> recentSets(
    String exerciseId, {
    String? excludeSession,
    int limit = 2,
  }) async {
    final rows = await _db
        .customSelect(
          'SELECT l.session_id, l.kg, l.reps, l.set_type, l.rir FROM set_logs l '
          'WHERE l.exercise_id = ?1 AND l.session_id IN ('
          '  SELECT l2.session_id FROM set_logs l2 '
          '  WHERE l2.exercise_id = ?1 AND l2.session_id != ?2 '
          '  GROUP BY l2.session_id ORDER BY MAX(l2.done_at) DESC LIMIT ?3) '
          'ORDER BY l.done_at DESC, l.set_index',
          variables: [
            Variable.withString(exerciseId),
            Variable.withString(excludeSession ?? ''),
            Variable.withInt(limit),
          ],
          readsFrom: {_db.setLogs},
        )
        .get();
    final by = <String, List<PrevSet>>{};
    for (final r in rows) {
      by
          .putIfAbsent(r.read<String>('session_id'), () => [])
          .add(
            PrevSet(
              kg: r.read<double>('kg'),
              reps: r.read<int>('reps'),
              type: SetType.fromCode(r.read<String>('set_type')),
              rir: r.readNullable<int>('rir'),
            ),
          );
    }
    return by.values.toList();
  }

  /// Grupo para la subida: mancuernas, tren inferior o superior.
  Future<LiftGroup> liftGroup(String exerciseId) async {
    final r = await _db
        .customSelect(
          'SELECT e.equipment_json eq, (SELECT m.muscle FROM exercise_muscles m '
          "WHERE m.exercise_id = e.id AND m.role = 'primary' ORDER BY m.pct DESC LIMIT 1) mu "
          'FROM exercises e WHERE e.id = ?',
          variables: [Variable.withString(exerciseId)],
        )
        .getSingleOrNull();
    if (r == null) return LiftGroup.upper;
    final eq = (jsonDecode(r.read<String>('eq')) as List<dynamic>).cast<String>();
    return AutoProgression.group(equipment: eq, muscle: r.readNullable<String>('mu'));
  }

  /// Acepta la subida (F17-11): la rutina guarda el peso nuevo.
  Future<void> acceptProgression({
    required String sessionId,
    required int position,
    required double kg,
  }) async {
    final s = await session(sessionId);
    if (s.routineId == null) return;
    await _db.customUpdate(
      'UPDATE routine_exercises SET weight_kg = ? WHERE routine_id = ? AND position = ?',
      variables: [
        Variable.withReal(kg),
        Variable.withString(s.routineId!),
        Variable.withInt(position),
      ],
      updates: {_db.routineExercises},
    );
  }

  /// Ejercicio de cardio (equipo `cardio`): no suma volumen, 1RM ni récords.
  Future<bool> isCardio(String exerciseId) async {
    final e = await (_db.select(
      _db.exercises,
    )..where((x) => x.id.equals(exerciseId))).getSingleOrNull();
    return e?.equipmentJson.contains('cardio') ?? false;
  }

  Stream<List<SetLog>> watchSets(String sessionId) => _db.sessionsDao.watchSets(sessionId);

  Future<List<PrRecord>> records(String exerciseId) async => [
    for (final r in await _db.sessionsDao.recordsFor(exerciseId))
      PrRecord(kind: PrKind.fromCode(r.kind), value: r.value, kg: r.kg),
  ];

  /// Guarda una serie, detecta récords y actualiza la caché (todo en una transacción).
  Future<LoggedSet> logSet({
    required String sessionId,
    required String exerciseId,
    required int setIndex,
    required double kg,
    required int reps,
    SetType type = SetType.normal,
    int? rir,
    int? supersetGroup,
    int? restTakenSec,
    String? swappedFrom,
  }) => _db.transaction(() async {
    // Cardio: sin récords, 1RM ni volumen (Fase 7A).
    final cardio = await isCardio(exerciseId);
    final current = await records(exerciseId);
    final hits = cardio
        ? const <PrHit>[]
        : PrDetector.detect(kg: kg, reps: reps, type: type, current: current);
    final id = _uuid.v4();
    final at = _now();
    await _db.sessionsDao.logSet(
      SetLogsCompanion.insert(
        id: id,
        sessionId: sessionId,
        exerciseId: exerciseId,
        setIndex: setIndex,
        kg: cardio ? 0 : kg,
        reps: reps,
        setType: Value(type.code),
        rir: Value(rir),
        isPr: Value(hits.isNotEmpty),
        e1rm: Value(type.countsForStats && !cardio ? Progression.e1rm(kg, reps) : 0),
        supersetGroup: Value(supersetGroup),
        restTakenSec: Value(restTakenSec),
        swappedFromExerciseId: Value(swappedFrom),
        doneAt: at,
      ),
    );
    if (!cardio) {
      for (final r in PrDetector.updated(kg: kg, reps: reps, type: type, current: current)) {
        await _upsertRecord(exerciseId, r, id, at);
      }
    }
    return LoggedSet(id: id, hits: hits);
  });

  Future<void> _upsertRecord(String exerciseId, PrRecord r, String? setId, DateTime at) =>
      _db.sessionsDao.upsertRecord(
        PersonalRecordsCompanion.insert(
          id: '$exerciseId:${r.kind.code}:${r.kg ?? ''}',
          exerciseId: exerciseId,
          kind: r.kind.code,
          value: r.value,
          kg: Value(r.kg),
          setLogId: Value(setId),
          achievedAt: at,
        ),
      );

  /// Cambia el RIR de una serie ya guardada (la tarjeta RIR aparece DESPUÉS del ✓).
  Future<void> setRir(String setId, int? rir) => (_db.update(
    _db.setLogs,
  )..where((l) => l.id.equals(setId))).write(SetLogsCompanion(rir: Value(rir)));

  Future<SetLog?> setById(String id) =>
      (_db.select(_db.setLogs)..where((l) => l.id.equals(id))).getSingleOrNull();

  /// Borra una serie (deslizar). Devuelve la fila para poder DESHACER.
  Future<SetLog?> deleteSet(String id) => _db.transaction(() async {
    final row = await setById(id);
    if (row == null) return null;
    await (_db.delete(_db.setLogs)..where((l) => l.id.equals(id))).go();
    await rebuildRecords(row.exerciseId);
    return row;
  });

  Future<void> restoreSet(SetLog row) => _db.transaction(() async {
    await _db.into(_db.setLogs).insert(row);
    await rebuildRecords(row.exerciseId);
  });

  /// Reconstruye los récords de un ejercicio desde cero (sin calentamiento).
  Future<void> rebuildRecords(String exerciseId) async {
    await (_db.delete(_db.personalRecords)..where((r) => r.exerciseId.equals(exerciseId))).go();
    if (await isCardio(exerciseId)) return;
    final sets =
        await (_db.select(_db.setLogs)
              ..where((l) => l.exerciseId.equals(exerciseId) & l.setType.equals('warmup').not())
              ..orderBy([(l) => OrderingTerm.asc(l.doneAt)]))
            .get();
    var current = <PrRecord>[];
    for (final s in sets) {
      final up = PrDetector.updated(
        kg: s.kg,
        reps: s.reps,
        type: SetType.fromCode(s.setType),
        current: current,
      );
      for (final r in up) {
        current = [...current.where((c) => !(c.kind == r.kind && c.kg == r.kg)), r];
        await _upsertRecord(exerciseId, r, s.id, s.doneAt);
      }
    }
  }

  /// Termina la sesión y prepara el resumen (F04-02 / F17-07).
  Future<SessionSummary> finish(String sessionId) async {
    final end = _now();
    final volume = await _db.sessionsDao.finishSession(sessionId, end);
    return summary(sessionId, volumeKg: volume);
  }

  Future<SessionSummary> summary(String sessionId, {double? volumeKg}) async {
    final s = await session(sessionId);
    final sets = await (_db.select(_db.setLogs)..where((l) => l.sessionId.equals(sessionId))).get();
    final prs = <SessionPr>[];
    final byExercise = <String, SetLog>{};
    for (final l in sets.where((l) => l.isPr)) {
      final b = byExercise[l.exerciseId];
      if (b == null || l.e1rm > b.e1rm) byExercise[l.exerciseId] = l;
    }
    for (final l in byExercise.values) {
      final prev = await _db
          .customSelect(
            'SELECT MAX(e1rm) m FROM set_logs WHERE exercise_id = ? AND session_id != ? '
            "AND set_type != 'warmup'",
            variables: [Variable.withString(l.exerciseId), Variable.withString(sessionId)],
          )
          .getSingle();
      prs.add(
        SessionPr(
          exerciseName: await exerciseName(l.exerciseId),
          kg: l.kg,
          reps: l.reps,
          e1rm: l.e1rm,
          previousE1rm: prev.read<double?>('m'),
        ),
      );
    }
    prs.sort((a, b) => (b.e1rm - (b.previousE1rm ?? 0)).compareTo(a.e1rm - (a.previousE1rm ?? 0)));
    return SessionSummary(
      sessionId: sessionId,
      routineName: await routineName(s.routineId),
      duration: (s.endedAt ?? _now()).difference(s.startedAt),
      volumeKg:
          volumeKg ??
          sets
              .where((l) => SetType.fromCode(l.setType).countsForStats)
              .fold<double>(0, (a, l) => a + l.kg * l.reps),
      sets: sets.length,
      prs: prs,
    );
  }

  Future<void> saveNotes(String sessionId, String notes) => (_db.update(
    _db.sessions,
  )..where((s) => s.id.equals(sessionId))).write(SessionsCompanion(notes: Value(notes)));

  /// Descarta una sesión sin series (o si el usuario lo pide).
  Future<void> discard(String sessionId) =>
      (_db.delete(_db.sessions)..where((s) => s.id.equals(sessionId))).go();
}

final workoutRepositoryProvider = Provider<WorkoutRepository>(
  (ref) => WorkoutRepository(ref.watch(databaseProvider)),
);

final activeSessionProvider = StreamProvider<Session?>(
  (ref) => ref.watch(workoutRepositoryProvider).watchActiveSession(),
);
