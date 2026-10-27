import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/app_database.dart';
import '../../../core/db/db_providers.dart';
import '../../../core/utils/normalize.dart';

class ExerciseRepository {
  ExerciseRepository(this._db);

  final AppDatabase _db;

  Stream<List<Exercise>> watchAll() => _db.exercisesDao.watchAll();

  Future<List<Exercise>> search(String query) =>
      _db.exercisesDao.searchBySlug(normalizeForSearch(query));
}

final exerciseRepositoryProvider = Provider<ExerciseRepository>(
  (ref) => ExerciseRepository(ref.watch(databaseProvider)),
);

/// Stream reactivo: cualquier widget que lo "watch" se redibuja al cambiar la BD.
final exercisesProvider = StreamProvider<List<Exercise>>(
  (ref) => ref.watch(exerciseRepositoryProvider).watchAll(),
);
