import 'package:drift/drift.dart';

import '../../../core/db/app_database.dart';
import '../domain/plan_builder.dart';
import '../domain/plan_models.dart';

/// Fase 7C · Puente BD ↔ generador.

/// Biblioteca para el generador: ejercicios del seed con patrón (los propios no
/// tienen patrón y no entran). Incluye los músculos principales (lesiones).
Future<List<ExerciseMeta>> loadExerciseMetas(AppDatabase db) async {
  final rows = await (db.select(
    db.exercises,
  )..where((e) => e.pattern.isNotNull() & e.deletedAt.isNull() & e.isCustom.equals(false))).get();
  final prim = <String, List<String>>{};
  for (final m in await (db.select(
    db.exerciseMuscles,
  )..where((m) => m.role.equals('primary'))).get()) {
    prim.putIfAbsent(m.exerciseId, () => []).add(m.muscle);
  }
  return [
    for (final e in rows)
      ExerciseMeta(
        id: e.id,
        pattern: e.pattern!,
        rank: e.rank,
        level: e.level ?? 'intermedio',
        difficulty: e.difficulty,
        type: e.type,
        logType: e.logType,
        equipment: e.equipmentJson,
        primaries: prim[e.id] ?? const [],
      ),
  ];
}

/// Escribe [plan] como plan de 8 semanas (descarga en 4 y 8) con sus params.
/// Las sesiones guardan la CLAVE del día (`upper_a`), no el texto: la UI y los nombres de
/// las rutinas se traducen con el idioma del momento (`planDayLabel`).
Future<void> writeGeneratedPlan(
  AppDatabase db, {
  required String id,
  required String name,
  required GeneratedPlan plan,
  bool isSeed = false,
  String? tag,
  int position = 0,
  int weeks = 8,
  Set<int> deloadWeeks = const {4, 8},
}) async {
  await db
      .into(db.plans)
      .insert(
        PlansCompanion.insert(
          id: id,
          name: name,
          weeks: weeks,
          daysPerWeek: plan.days.length,
          progressionJson: const PlanProgression().toJson(),
          isSeed: Value(isSeed),
          tag: Value(tag),
          position: Value(position),
        ),
      );
  await db
      .into(db.planParams)
      .insert(PlanParamsCompanion.insert(planId: id, paramsJson: plan.request.toJson()));
  for (var w = 1; w <= weeks; w++) {
    final deload = deloadWeeks.contains(w);
    final wid = '$id:w$w';
    await db
        .into(db.planWeeks)
        .insert(
          PlanWeeksCompanion.insert(
            id: wid,
            planId: id,
            idx: w,
            loadPct: Value(deload ? 90 : 100),
            isDeload: Value(deload),
          ),
        );
    for (final d in plan.days) {
      await db
          .into(db.planSessions)
          .insert(
            PlanSessionsCompanion.insert(
              id: '$wid:d${d.weekday}',
              planWeekId: wid,
              weekday: d.weekday,
              name: d.key,
              payloadJson: PlanItem.listToJson([for (final e in d.entries) e.toItem()]),
            ),
          );
    }
  }
}
