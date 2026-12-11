import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../core/db/app_database.dart';
import '../../../core/db/db_providers.dart';
import '../../../core/l10n/locale_resolver.dart';
import '../../../core/utils/clock.dart';
import '../../stats/domain/stats.dart';
import '../../workout/domain/progression.dart';
import '../../workout/domain/set_type.dart';
import '../domain/plan_builder.dart';
import '../domain/plan_engine.dart';
import '../domain/plan_models.dart';
import '../presentation/plan_labels.dart' show planDayLabel;
import 'plan_library.dart';

String ymd(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-'
    '${d.day.toString().padLeft(2, '0')}';

/// Fila de la lista F11-01.
class PlanListItem {
  const PlanListItem({
    required this.plan,
    required this.progression,
    this.activeWeek,
    this.request,
  });
  final Plan plan;
  final PlanProgression progression;

  /// Fase 7C: con qué se generó (null = plan antiguo de lista fija).
  final PlanRequest? request;

  /// Semana actual si es el plan activo.
  final int? activeWeek;
  bool get active => activeWeek != null;
}

/// Un día de la "semana tipo" (F11-02) o de la semana actual (F11-03).
class PlanDayRow {
  const PlanDayRow({
    required this.weekday,
    required this.planSessionId,
    required this.name,
    required this.mainName,
    required this.mainSets,
    required this.mainReps,
    required this.exerciseNames,
    this.routineId,
    this.mainKg,
    this.done = false,
  });

  final int weekday;
  final String planSessionId;
  final String name;
  final String mainName;
  final int mainSets;
  final int mainReps;
  final double? mainKg;
  final List<String> exerciseNames;
  final String? routineId;
  final bool done;
}

class PlanDetail {
  const PlanDetail({
    required this.plan,
    required this.progression,
    required this.weeks,
    required this.days,
  });
  final Plan plan;
  final PlanProgression progression;
  final List<PlanWeek> weeks;
  final List<PlanDayRow> days;
}

/// Estado de F11-03.
class ActivePlanView {
  const ActivePlanView({
    required this.plan,
    required this.enrollment,
    required this.week,
    required this.isDeload,
    required this.rows,
    required this.progress,
    required this.todayWeekday,
    this.lastProgress,
  });

  final Plan plan;
  final PlanEnrollment enrollment;
  final int week;
  final bool isDeload;
  final List<PlanDayRow> rows;

  /// Sesiones hechas / sesiones totales del plan (0…1).
  final double progress;
  final int todayWeekday;

  /// `{"week":2,"up":3,"kg":2.5}` de la última subida (o NULL).
  final Map<String, dynamic>? lastProgress;

  /// Siguiente sesión pendiente de esta semana (hoy o la próxima).
  PlanDayRow? get next {
    final pending = rows.where((r) => !r.done).toList();
    return pending.where((r) => r.weekday >= todayWeekday).firstOrNull ?? pending.firstOrNull;
  }
}

/// Planes (tareas 3.1 y 3.2).
///
/// Aprenderás: EMPEZAR PLAN "materializa" el plan en rutinas normales del
/// usuario (editables) y escribe el planificador semanal. El motor solo toca
/// `routine_exercises.weight_kg`: así el logger, Hoy y las notificaciones
/// funcionan sin saber nada de planes.
class PlanRepository {
  PlanRepository(this._db, {DateTime Function()? clock, Uuid uuid = const Uuid()})
    : _now = clock ?? DateTime.now,
      _uuid = uuid;

  final AppDatabase _db;
  final DateTime Function() _now;
  final Uuid _uuid;

  Future<PlanEnrollment?> activeEnrollment() =>
      (_db.select(_db.planEnrollments)..where((e) => e.active.equals(true))).getSingleOrNull();

  Stream<List<PlanListItem>> watchPlans() {
    final q = _db.select(_db.plans)..orderBy([(p) => OrderingTerm.asc(p.position)]);
    return q.watch().asyncMap((plans) async {
      final act = await activeEnrollment();
      final params = await paramsByPlan();
      return [
        for (final p in plans)
          PlanListItem(
            plan: p,
            progression: PlanProgression.fromJson(p.progressionJson),
            activeWeek: act?.planId == p.id ? act!.currentWeek : null,
            request: params[p.id],
          ),
      ]..sort((a, b) => (b.active ? 1 : 0) - (a.active ? 1 : 0));
    });
  }

  /// Fase 7C: planId → petición con la que se generó.
  Future<Map<String, PlanRequest>> paramsByPlan() async => {
    for (final r in await _db.select(_db.planParams).get())
      r.planId: PlanRequest.fromJson(r.paramsJson),
  };

  /// Fase 7C · «Tu plan»: guarda el plan generado (propio, no seed) y devuelve su id.
  /// No lo inscribe: eso lo hace [enroll], igual que con un plan del catálogo.
  Future<String> saveGenerated(GeneratedPlan plan, {required String name}) => _db.transaction(
    () async {
      final id = 'gen_${_uuid.v4()}';
      await writeGeneratedPlan(_db, id: id, name: name, plan: plan, tag: 'generated', position: -1);
      return id;
    },
  );

  Future<Plan> plan(String id) =>
      (_db.select(_db.plans)..where((p) => p.id.equals(id))).getSingle();

  Future<List<PlanWeek>> weeks(String planId) =>
      (_db.select(_db.planWeeks)
            ..where((w) => w.planId.equals(planId))
            ..orderBy([(w) => OrderingTerm.asc(w.idx)]))
          .get();

  Future<List<PlanSession>> sessionsOfWeek(String weekId) =>
      (_db.select(_db.planSessions)
            ..where((s) => s.planWeekId.equals(weekId))
            ..orderBy([(s) => OrderingTerm.asc(s.weekday)]))
          .get();

  Future<Map<String, String>> _names(Iterable<String> ids) async {
    final rows = await (_db.select(_db.exercises)..where((e) => e.id.isIn(ids.toSet()))).get();
    return {for (final e in rows) e.id: localizedName(e.nameEs, e.nameEn)};
  }

  Future<List<PlanDayRow>> _rows(List<PlanSession> sessions) async {
    final items = {for (final s in sessions) s.id: PlanItem.listFromJson(s.payloadJson)};
    final names = await _names(items.values.expand((l) => l.map((i) => i.exerciseId)));
    final out = <PlanDayRow>[];
    for (final s in sessions) {
      final list = items[s.id]!;
      var main = list.first;
      double? kg;
      var sets = main.sets;
      var reps = main.reps;
      if (s.routineId != null) {
        final re =
            await (_db.select(_db.routineExercises)
                  ..where((r) => r.routineId.equals(s.routineId!))
                  ..orderBy([(r) => OrderingTerm.asc(r.position)])
                  ..limit(1))
                .getSingleOrNull();
        if (re != null) {
          main = PlanItem(re.exerciseId, re.sets, re.reps, re.restSec);
          kg = re.weightKg;
          sets = re.sets;
          reps = re.reps;
          if (!names.containsKey(re.exerciseId)) names.addAll(await _names([re.exerciseId]));
        }
      }
      out.add(
        PlanDayRow(
          weekday: s.weekday,
          planSessionId: s.id,
          name: s.name,
          mainName: names[main.exerciseId] ?? main.exerciseId,
          mainSets: sets,
          mainReps: reps,
          mainKg: kg,
          exerciseNames: [for (final i in list) names[i.exerciseId] ?? i.exerciseId],
          routineId: s.routineId,
        ),
      );
    }
    return out;
  }

  Future<PlanDetail> detail(String id) async {
    final p = await plan(id);
    final w = await weeks(id);
    return PlanDetail(
      plan: p,
      progression: PlanProgression.fromJson(p.progressionJson),
      weeks: w,
      days: await _rows(await sessionsOfWeek(w.first.id)),
    );
  }

  Future<void> saveProgression(String planId, PlanProgression p) => (_db.update(
    _db.plans,
  )..where((x) => x.id.equals(planId))).write(PlansCompanion(progressionJson: Value(p.toJson())));

  /// EMPEZAR PLAN: crea las rutinas, rellena el planificador y abre la semana 1.
  /// Si había otro plan activo, lo cierra (solo uno activo).
  /// planId → ids de ejercicio de todas sus sesiones (para F18-06).
  Future<Map<String, Set<String>>> exerciseIdsByPlan() async {
    final weekPlan = {for (final w in await _db.select(_db.planWeeks).get()) w.id: w.planId};
    final out = <String, Set<String>>{};
    for (final s in await _db.select(_db.planSessions).get()) {
      final plan = weekPlan[s.planWeekId];
      if (plan == null) continue;
      out
          .putIfAbsent(plan, () => {})
          .addAll(PlanItem.listFromJson(s.payloadJson).map((i) => i.exerciseId));
    }
    return out;
  }

  /// [swaps] (F18-06): ejercicio → alternativa por tus molestias. Se aplican a las
  /// sesiones del plan para que el seguimiento de progreso siga cuadrando.
  Future<String> enroll(
    String planId, {
    Map<String, String> swaps = const {},
  }) => _db.transaction(() async {
    final today = _now();
    final prev = await activeEnrollment();
    if (prev != null) await _deactivate(prev.id);
    final allWeeks = await weeks(planId);
    var sessions = await (_db.select(
      _db.planSessions,
    )..where((s) => s.planWeekId.isIn(allWeeks.map((w) => w.id)))).get();
    if (swaps.isNotEmpty) {
      for (final s in sessions) {
        final items = [
          for (final i in PlanItem.listFromJson(s.payloadJson))
            PlanItem(swaps[i.exerciseId] ?? i.exerciseId, i.sets, i.reps, i.restSec),
        ];
        await (_db.update(_db.planSessions)..where((x) => x.id.equals(s.id))).write(
          PlanSessionsCompanion(payloadJson: Value(PlanItem.listToJson(items))),
        );
      }
      sessions = await (_db.select(
        _db.planSessions,
      )..where((s) => s.planWeekId.isIn(allWeeks.map((w) => w.id)))).get();
    }
    // Una rutina por nombre de sesión (Full body A, Torso B…).
    final first = await sessionsOfWeek(allWeeks.first.id);
    final routineByName = <String, String>{};
    final taken = {
      for (final r in await (_db.select(_db.routines)..where((r) => r.deletedAt.isNull())).get())
        r.name,
    };
    for (final s in first) {
      if (routineByName.containsKey(s.name)) continue;
      final id = _uuid.v4();
      // La sesión guarda la clave (`upper_a`); la rutina (editable) se nombra en el idioma actual.
      final label = planDayLabel(currentAppLocalizations(), s.name);
      var name = label;
      for (var n = 2; taken.contains(name); n++) {
        name = '$label ($n)';
      }
      taken.add(name);
      routineByName[s.name] = id;
      final items = PlanItem.listFromJson(s.payloadJson);
      final last = await _lastKg(items.map((i) => i.exerciseId));
      await _db
          .into(_db.routines)
          .insert(
            RoutinesCompanion.insert(id: id, name: name, sourceTemplateId: Value('plan:$planId')),
          );
      for (final (i, it) in items.indexed) {
        await _db
            .into(_db.routineExercises)
            .insert(
              RoutineExercisesCompanion.insert(
                id: _uuid.v4(),
                routineId: id,
                exerciseId: it.exerciseId,
                position: i,
                sets: Value(it.sets),
                reps: Value(it.reps),
                restSec: Value(it.restSec),
                weightKg: Value(last[it.exerciseId]),
              ),
            );
      }
    }
    for (final s in sessions) {
      await (_db.update(_db.planSessions)..where((x) => x.id.equals(s.id))).write(
        PlanSessionsCompanion(routineId: Value(routineByName[s.name])),
      );
    }
    // Escritura al planificador: días del plan → rutina; el resto, descanso.
    final before = await _db.select(_db.weekPlanDays).get();
    final planDays = {for (final s in first) s.weekday: routineByName[s.name]};
    for (var d = 1; d <= 7; d++) {
      await _db.routinesDao.assignDay(d, routineId: planDays[d], isRest: !planDays.containsKey(d));
    }
    final id = _uuid.v4();
    await _db
        .into(_db.planEnrollments)
        .insert(
          PlanEnrollmentsCompanion.insert(
            id: id,
            planId: planId,
            startDate: ymd(weekStart(today)),
            previousPlanJson: Value(
              jsonEncode([
                for (final d in before) {'w': d.weekday, 'r': d.routineId, 'rest': d.isRest},
              ]),
            ),
          ),
        );
    return id;
  });

  Future<Map<String, double>> _lastKg(Iterable<String> ids) async {
    final out = <String, double>{};
    for (final id in ids.toSet()) {
      final r = await _db
          .customSelect(
            'SELECT MAX(l.kg) kg FROM set_logs l WHERE l.exercise_id = ?1 '
            "AND l.set_type != 'warmup' AND l.session_id = (SELECT l2.session_id FROM set_logs l2 "
            'WHERE l2.exercise_id = ?1 ORDER BY l2.done_at DESC LIMIT 1)',
            variables: [Variable.withString(id)],
          )
          .getSingle();
      final kg = r.read<double?>('kg');
      if (kg != null && kg > 0) out[id] = kg;
    }
    return out;
  }

  Future<void> _deactivate(String id) =>
      (_db.update(_db.planEnrollments)..where((e) => e.id.equals(id))).write(
        PlanEnrollmentsCompanion(active: const Value(false), endedAt: Value(_now())),
      );

  /// Abandonar: cierra la inscripción y devuelve el planificador anterior.
  /// Devuelve el id para DESHACER.
  Future<String?> abandon() => _db.transaction(() async {
    final e = await activeEnrollment();
    if (e == null) return null;
    await _deactivate(e.id);
    final prev = e.previousPlanJson;
    if (prev != null) {
      for (final d in (jsonDecode(prev) as List<dynamic>).cast<Map<String, dynamic>>()) {
        await _db.routinesDao.assignDay(
          d['w'] as int,
          routineId: d['r'] as String?,
          isRest: d['rest'] as bool? ?? false,
        );
      }
    }
    return e.id;
  });

  /// DESHACER el abandono: reactiva y vuelve a escribir los días del plan.
  Future<void> undoAbandon(String enrollmentId) => _db.transaction(() async {
    if (await activeEnrollment() != null) return;
    await (_db.update(_db.planEnrollments)..where((e) => e.id.equals(enrollmentId))).write(
      const PlanEnrollmentsCompanion(active: Value(true), endedAt: Value(null)),
    );
    final e = (await activeEnrollment())!;
    final w = await weeks(e.planId);
    final first = await sessionsOfWeek(w.first.id);
    final days = {for (final s in first) s.weekday: s.routineId};
    for (var d = 1; d <= 7; d++) {
      await _db.routinesDao.assignDay(d, routineId: days[d], isRest: !days.containsKey(d));
    }
  });

  /// Series de trabajo hechas en sesiones TERMINADAS de [routineIds] entre [from] y [to].
  Future<Map<String, List<PrevSet>>> _setsBetween(
    Iterable<String> routineIds,
    DateTime from,
    DateTime to,
  ) async {
    final rows = await _db
        .customSelect(
          'SELECT l.exercise_id, l.kg, l.reps, l.set_type, s.routine_id FROM set_logs l '
          'JOIN sessions s ON s.id = l.session_id '
          'WHERE s.ended_at IS NOT NULL AND s.started_at >= ?1 AND s.started_at < ?2 '
          'AND s.routine_id IN (${List.filled(routineIds.length, '?').join(',')}) '
          'ORDER BY l.done_at',
          variables: [
            Variable.withDateTime(from),
            Variable.withDateTime(to),
            for (final r in routineIds) Variable.withString(r),
          ],
        )
        .get();
    final out = <String, List<PrevSet>>{};
    for (final r in rows) {
      final key = '${r.read<String>('routine_id')}|${r.read<String>('exercise_id')}';
      out
          .putIfAbsent(key, () => [])
          .add(
            PrevSet(
              kg: r.read<double>('kg'),
              reps: r.read<int>('reps'),
              type: SetType.fromCode(r.read<String>('set_type')),
            ),
          );
    }
    return out;
  }

  Future<List<String>> _planRoutines(String planId) async {
    final rows = await _db
        .customSelect(
          'SELECT DISTINCT ps.routine_id r FROM plan_sessions ps JOIN plan_weeks pw '
          'ON pw.id = ps.plan_week_id WHERE pw.plan_id = ? AND ps.routine_id IS NOT NULL',
          variables: [Variable.withString(planId)],
        )
        .get();
    return [for (final r in rows) r.read<String>('r')];
  }

  /// Avanza la semana según el calendario y aplica la progresión de las semanas
  /// cerradas (no retrocede nunca: una sesión saltada se queda saltada).
  /// Al pasar la última semana, el plan termina. Devuelve la semana actual.
  Future<int?> sync() => _db.transaction(() async {
    final e = await activeEnrollment();
    if (e == null) return null;
    final p = await plan(e.planId);
    final prog = PlanProgression.fromJson(p.progressionJson);
    final start = DateTime.parse(e.startDate);
    final target = PlanEngine.weekFor(start, _now());
    final allWeeks = {for (final w in await weeks(p.id)) w.idx: w};
    var week = e.currentWeek;
    Map<String, dynamic>? last;
    final routines = await _planRoutines(p.id);
    while (week < target && week <= p.weeks) {
      final w = allWeeks[week];
      if (prog.enabled && w != null && !w.isDeload && routines.isNotEmpty) {
        final sets = await _setsBetween(
          routines,
          PlanEngine.weekStartOf(start, week),
          PlanEngine.weekStartOf(start, week + 1),
        );
        var up = 0;
        for (final r in routines) {
          final items = await (_db.select(
            _db.routineExercises,
          )..where((x) => x.routineId.equals(r))).get();
          for (final it in items) {
            final done = sets['$r|${it.exerciseId}'];
            if (done == null) continue;
            final o = PlanEngine.evaluate(
              sets: done,
              targetSets: it.sets,
              targetReps: it.reps,
              incrementKg: prog.incrementKg,
              baseKg: it.weightKg,
            );
            if (o.bumped) up++;
            if (o.kg != it.weightKg || o.reps != it.reps) {
              await (_db.update(_db.routineExercises)..where((x) => x.id.equals(it.id))).write(
                RoutineExercisesCompanion(weightKg: Value(o.kg), reps: Value(o.reps)),
              );
            }
          }
        }
        last = {'week': week, 'up': up, 'kg': prog.incrementKg};
      }
      week++;
    }
    if (week > p.weeks) {
      await (_db.update(_db.planEnrollments)..where((x) => x.id.equals(e.id))).write(
        PlanEnrollmentsCompanion(
          currentWeek: Value(p.weeks),
          active: const Value(false),
          endedAt: Value(_now()),
        ),
      );
      return null;
    }
    if (week != e.currentWeek) {
      await (_db.update(_db.planEnrollments)..where((x) => x.id.equals(e.id))).write(
        PlanEnrollmentsCompanion(
          currentWeek: Value(week),
          lastProgressJson: last == null ? const Value.absent() : Value(jsonEncode(last)),
        ),
      );
    }
    return week;
  });

  /// Vista de F11-03 (llama a [sync] antes).
  Future<ActivePlanView?> activeView() async {
    await sync();
    final e = await activeEnrollment();
    if (e == null) return null;
    final p = await plan(e.planId);
    final w = (await weeks(p.id)).firstWhere((x) => x.idx == e.currentWeek);
    final start = DateTime.parse(e.startDate);
    final from = PlanEngine.weekStartOf(start, e.currentWeek);
    final to = PlanEngine.weekStartOf(start, e.currentWeek + 1);
    final doneRows = await _db
        .customSelect(
          'SELECT routine_id r, started_at t FROM sessions WHERE ended_at IS NOT NULL '
          'AND started_at >= ?1 AND routine_id IS NOT NULL',
          variables: [Variable.withDateTime(start)],
        )
        .get();
    final routines = (await _planRoutines(p.id)).toSet();
    final doneTotal = doneRows.where((r) => routines.contains(r.read<String>('r'))).length;
    final thisWeek = [
      for (final r in doneRows)
        if (!r.read<DateTime>('t').isBefore(from) && r.read<DateTime>('t').isBefore(to))
          r.read<String>('r'),
    ];
    final rows = <PlanDayRow>[];
    for (final r in await _rows(await sessionsOfWeek(w.id))) {
      final done = thisWeek.remove(r.routineId);
      final kg = r.mainKg == null || !w.isDeload
          ? r.mainKg
          : PlanEngine.deloadKg(r.mainKg!, PlanProgression.fromJson(p.progressionJson).deloadPct);
      rows.add(
        PlanDayRow(
          weekday: r.weekday,
          planSessionId: r.planSessionId,
          name: r.name,
          mainName: r.mainName,
          mainSets: r.mainSets,
          mainReps: r.mainReps,
          mainKg: kg,
          exerciseNames: r.exerciseNames,
          routineId: r.routineId,
          done: done,
        ),
      );
    }
    final total = p.weeks * p.daysPerWeek;
    return ActivePlanView(
      plan: p,
      enrollment: e,
      week: e.currentWeek,
      isDeload: w.isDeload,
      rows: rows,
      progress: total == 0 ? 0 : (doneTotal / total).clamp(0, 1).toDouble(),
      todayWeekday: _now().weekday,
      lastProgress: e.lastProgressJson == null
          ? null
          : jsonDecode(e.lastProgressJson!) as Map<String, dynamic>,
    );
  }

  /// % de carga de la semana de una sesión de plan (100 normal, 90 descarga).
  Future<double> loadPctOf(String planSessionId) async {
    final r = await _db
        .customSelect(
          'SELECT pw.load_pct p FROM plan_sessions ps JOIN plan_weeks pw ON pw.id = ps.plan_week_id '
          'WHERE ps.id = ?',
          variables: [Variable.withString(planSessionId)],
        )
        .getSingleOrNull();
    return r?.read<double>('p') ?? 100;
  }
}

final planRepositoryProvider = Provider<PlanRepository>(
  (ref) => PlanRepository(ref.watch(databaseProvider), clock: ref.watch(clockProvider)),
);

final plansProvider = StreamProvider<List<PlanListItem>>(
  (ref) => ref.watch(planRepositoryProvider).watchPlans(),
);

final planDetailProvider = FutureProvider.autoDispose.family<PlanDetail, String>(
  (ref, id) => ref.watch(planRepositoryProvider).detail(id),
);

/// Se refresca al volver a la pantalla (invalidate tras empezar/terminar).
final activePlanProvider = FutureProvider.autoDispose<ActivePlanView?>(
  (ref) => ref.watch(planRepositoryProvider).activeView(),
);

/// Para usar el % de carga sin pasar por Riverpod (WorkoutRepository).
double deloadFactor(double pct) => pct / 100;

/// "110" / "112,5".
String kgLabel(double? kg) => kg == null ? '' : fmtKg(kg);

/// Fase 7C: el generador con la biblioteca de la BD (se crea una vez).
final planBuilderProvider = FutureProvider<PlanBuilder>(
  (ref) async => PlanBuilder(await loadExerciseMetas(ref.watch(databaseProvider))),
);

/// Cuántos ejercicios cubre cada perfil de equipo (para «· N ejercicios»).
final equipmentCountsProvider = FutureProvider<Map<String, int>>((ref) async {
  final b = await ref.watch(planBuilderProvider.future);
  return {for (final p in EquipmentProfiles.all) p: b.countFor(p)};
});

final planExercisesProvider = FutureProvider.autoDispose<Map<String, Set<String>>>(
  (ref) => ref.watch(planRepositoryProvider).exerciseIdsByPlan(),
);
