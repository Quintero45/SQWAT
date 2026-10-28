import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/exercise_tables.dart';

part 'exercises_dao.g.dart';

@DriftAccessor(tables: [Exercises, ExerciseContents, ExerciseMuscles])
class ExercisesDao extends DatabaseAccessor<AppDatabase> with _$ExercisesDaoMixin {
  ExercisesDao(super.db);

  SimpleSelectStatement<$ExercisesTable, Exercise> _active() =>
      select(exercises)..where((e) => e.deletedAt.isNull());

  /// Stream: la UI se actualiza sola cuando cambian los datos.
  Stream<List<Exercise>> watchAll() =>
      (_active()..orderBy([(e) => OrderingTerm.asc(e.nameEs)])).watch();

  Future<int> countActive() async {
    final c = exercises.id.count();
    final q = selectOnly(exercises)
      ..addColumns([c])
      ..where(exercises.deletedAt.isNull());
    return (await q.getSingle()).read(c) ?? 0;
  }

  /// Busca por slug normalizado (el llamador normaliza el texto: sin acentos, minúsculas).
  Future<List<Exercise>> searchBySlug(String normalized) =>
      (_active()..where((e) => e.slug.like('%$normalized%'))).get();

  /// Ejercicios que trabajan un músculo (JOIN con exercise_muscles).
  Future<List<Exercise>> byMuscle(String muscle, {bool primaryOnly = false}) {
    final q = select(exercises).join([
      innerJoin(exerciseMuscles, exerciseMuscles.exerciseId.equalsExp(exercises.id)),
    ])..where(exerciseMuscles.muscle.equals(muscle) & exercises.deletedAt.isNull());
    if (primaryOnly) q.where(exerciseMuscles.role.equals('primary'));
    return q.map((r) => r.readTable(exercises)).get();
  }

  /// Todas las relaciones músculo (para filtrar la biblioteca sin N consultas).
  Stream<List<ExerciseMuscle>> watchAllMuscles() => select(exerciseMuscles).watch();

  Stream<Exercise?> watchById(String id) =>
      (select(exercises)..where((e) => e.id.equals(id))).watchSingleOrNull();

  Future<void> insertCustom(ExercisesCompanion e) => into(exercises).insert(e);

  Future<bool> slugExists(String slug) async =>
      (await (select(exercises)..where((e) => e.slug.equals(slug))).getSingleOrNull()) != null;

  Future<Exercise?> byId(String id) =>
      (select(exercises)..where((e) => e.id.equals(id))).getSingleOrNull();

  Future<ExerciseContent?> contentFor(String id) =>
      (select(exerciseContents)..where((c) => c.exerciseId.equals(id))).getSingleOrNull();

  Future<List<ExerciseMuscle>> musclesFor(String id) =>
      (select(exerciseMuscles)
            ..where((m) => m.exerciseId.equals(id))
            ..orderBy([(m) => OrderingTerm.desc(m.pct)]))
          .get();

  Future<void> toggleFavorite(String id, {required bool value}) => (update(
    exercises,
  )..where((e) => e.id.equals(id))).write(ExercisesCompanion(isFavorite: Value(value)));

  /// Inserta o actualiza un ejercicio del seed SIN tocar favoritos ni personalizados.
  Future<void> upsertSeedExercise(
    ExercisesCompanion e,
    List<ExerciseMusclesCompanion> muscles,
    ExerciseContentsCompanion? content,
  ) async {
    await into(exercises).insert(
      e,
      onConflict: DoUpdate(
        (old) => e.copyWith(isFavorite: const Value.absent()),
        // Solo filas del seed (is_custom = 0).
        where: (old) => old.isCustom.equals(false),
      ),
    );
    final id = e.id.value;
    await (delete(exerciseMuscles)..where((m) => m.exerciseId.equals(id))).go();
    await batch((b) => b.insertAll(exerciseMuscles, muscles));
    if (content != null) {
      await into(exerciseContents).insertOnConflictUpdate(content);
    }
  }
}
