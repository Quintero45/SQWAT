import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/exercise_tables.dart';
import '../tables/routine_tables.dart';

part 'routines_dao.g.dart';

/// Una fila de rutina con su ejercicio (resultado de un JOIN).
typedef RoutineItem = ({RoutineExercise item, Exercise exercise});

/// Fila de la lista de rutinas (F03-02).
typedef RoutineSummary = ({Routine routine, int exerciseCount, int totalSets});

@DriftAccessor(tables: [Routines, RoutineExercises, Exercises, WeekPlanDays, Templates])
class RoutinesDao extends DatabaseAccessor<AppDatabase> with _$RoutinesDaoMixin {
  RoutinesDao(super.db);

  Stream<List<Routine>> watchRoutines() =>
      (select(routines)
            ..where((r) => r.deletedAt.isNull())
            ..orderBy([(r) => OrderingTerm.desc(r.updatedAt), (r) => OrderingTerm.asc(r.name)]))
          .watch();

  Future<void> insertRoutine(RoutinesCompanion r) => into(routines).insert(r);

  /// Inserta la rutina y sus ejercicios en UNA transacción: todo o nada.
  Future<void> insertRoutineWithItems(RoutinesCompanion r, List<RoutineExercisesCompanion> items) =>
      transaction(() async {
        await into(routines).insert(r);
        await batch((b) => b.insertAll(routineExercises, items));
      });

  /// Rutinas activas con cuántos ejercicios y series tienen (LEFT JOIN + GROUP BY).
  Stream<List<RoutineSummary>> watchSummaries() {
    final count = routineExercises.id.count();
    final totalSets = routineExercises.sets.sum();
    final q =
        select(routines).join([
            leftOuterJoin(routineExercises, routineExercises.routineId.equalsExp(routines.id)),
          ])
          ..addColumns([count, totalSets])
          ..where(routines.deletedAt.isNull())
          ..groupBy([routines.id])
          ..orderBy([OrderingTerm.desc(routines.updatedAt), OrderingTerm.asc(routines.name)]);
    return q
        .map(
          (r) => (
            routine: r.readTable(routines),
            exerciseCount: r.read(count) ?? 0,
            totalSets: r.read(totalSets) ?? 0,
          ),
        )
        .watch();
  }

  Stream<Routine?> watchRoutine(String id) =>
      (select(routines)..where((r) => r.id.equals(id))).watchSingleOrNull();

  Future<Routine?> routineById(String id) =>
      (select(routines)..where((r) => r.id.equals(id))).getSingleOrNull();

  Stream<List<RoutineItem>> watchItems(String routineId) =>
      _itemsQuery(routineId).watch().map((rows) => rows.map(_toItem).toList());

  Future<List<String>> activeNames() async => (await (select(
    routines,
  )..where((r) => r.deletedAt.isNull())).get()).map((r) => r.name).toList();

  /// Guarda rutina + ejercicios reemplazando los anteriores (todo o nada).
  Future<void> replaceRoutine(RoutinesCompanion r, List<RoutineExercisesCompanion> items) =>
      transaction(() async {
        await into(routines).insertOnConflictUpdate(r);
        final id = r.id.value;
        await (delete(routineExercises)..where((i) => i.routineId.equals(id))).go();
        await batch((b) => b.insertAll(routineExercises, items));
      });

  Future<void> appendItem(RoutineExercisesCompanion item) => transaction(() async {
    final maxPos = routineExercises.position.max();
    final q = selectOnly(routineExercises)
      ..addColumns([maxPos])
      ..where(routineExercises.routineId.equals(item.routineId.value));
    final next = ((await q.getSingle()).read(maxPos) ?? -1) + 1;
    await into(routineExercises).insert(item.copyWith(position: Value(next)));
    await (update(routines)..where((r) => r.id.equals(item.routineId.value))).write(
      RoutinesCompanion(updatedAt: Value(DateTime.now())),
    );
  });

  Stream<List<WeekPlanDay>> watchWeekPlan() =>
      (select(weekPlanDays)..orderBy([(d) => OrderingTerm.asc(d.weekday)])).watch();

  Future<List<int>> daysUsing(String routineId) async => (await (select(
    weekPlanDays,
  )..where((d) => d.routineId.equals(routineId))).get()).map((d) => d.weekday).toList();

  JoinedSelectStatement<HasResultSet, dynamic> _itemsQuery(String routineId) =>
      select(
          routineExercises,
        ).join([innerJoin(exercises, exercises.id.equalsExp(routineExercises.exerciseId))])
        ..where(routineExercises.routineId.equals(routineId))
        ..orderBy([OrderingTerm.asc(routineExercises.position)]);

  RoutineItem _toItem(TypedResult r) =>
      (item: r.readTable(routineExercises), exercise: r.readTable(exercises));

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
