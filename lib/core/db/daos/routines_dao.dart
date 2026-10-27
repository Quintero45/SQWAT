import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/exercise_tables.dart';
import '../tables/routine_tables.dart';

part 'routines_dao.g.dart';

/// Una fila de rutina con su ejercicio (resultado de un JOIN).
typedef RoutineItem = ({RoutineExercise item, Exercise exercise});

@DriftAccessor(tables: [Routines, RoutineExercises, Exercises, WeekPlanDays, Templates])
class RoutinesDao extends DatabaseAccessor<AppDatabase> with _$RoutinesDaoMixin {
  RoutinesDao(super.db);

  Stream<List<Routine>> watchRoutines() =>
      (select(routines)
            ..where((r) => r.deletedAt.isNull())
            ..orderBy([(r) => OrderingTerm.desc(r.updatedAt)]))
          .watch();

  Future<void> insertRoutine(RoutinesCompanion r) => into(routines).insert(r);

  /// Inserta la rutina y sus ejercicios en UNA transacción: todo o nada.
  Future<void> insertRoutineWithItems(RoutinesCompanion r, List<RoutineExercisesCompanion> items) =>
      transaction(() async {
        await into(routines).insert(r);
        await batch((b) => b.insertAll(routineExercises, items));
      });

  Future<List<RoutineItem>> itemsOf(String routineId) {
    final q =
        select(
            routineExercises,
          ).join([innerJoin(exercises, exercises.id.equalsExp(routineExercises.exerciseId))])
          ..where(routineExercises.routineId.equals(routineId))
          ..orderBy([OrderingTerm.asc(routineExercises.position)]);
    return q
        .map((r) => (item: r.readTable(routineExercises), exercise: r.readTable(exercises)))
        .get();
  }

  Future<void> softDelete(String id) => (update(
    routines,
  )..where((r) => r.id.equals(id))).write(RoutinesCompanion(deletedAt: Value(DateTime.now())));

  Future<void> restore(String id) => (update(
    routines,
  )..where((r) => r.id.equals(id))).write(const RoutinesCompanion(deletedAt: Value(null)));

  Future<List<WeekPlanDay>> weekPlan() =>
      (select(weekPlanDays)..orderBy([(d) => OrderingTerm.asc(d.weekday)])).get();

  Future<void> assignDay(int weekday, {String? routineId, bool isRest = false}) =>
      (update(weekPlanDays)..where((d) => d.weekday.equals(weekday))).write(
        WeekPlanDaysCompanion(routineId: Value(routineId), isRest: Value(isRest)),
      );

  Future<List<Template>> allTemplates() => select(templates).get();

  Future<void> upsertTemplate(TemplatesCompanion t) => into(templates).insertOnConflictUpdate(t);
}
