import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../core/db/app_database.dart';
import '../../../core/db/db_providers.dart';

class RoutineRepository {
  RoutineRepository(this._db, {Uuid uuid = const Uuid()}) : _uuid = uuid;

  final AppDatabase _db;
  final Uuid _uuid;

  Stream<List<Routine>> watchRoutines() => _db.routinesDao.watchRoutines();

  Future<List<Template>> templates() => _db.routinesDao.allTemplates();

  /// "Usar plantilla" = copiar sus rutinas a `routines` (1 toque, tarea 1.13).
  Future<List<String>> createFromTemplate(String templateId) async {
    final t = (await templates()).firstWhere((t) => t.id == templateId);
    final routines = (jsonDecode(t.payloadJson) as List<dynamic>).cast<Map<String, dynamic>>();
    final ids = <String>[];
    for (final r in routines) {
      final id = _uuid.v4();
      ids.add(id);
      final items = (r['items'] as List<dynamic>).cast<Map<String, dynamic>>();
      await _db.routinesDao.insertRoutineWithItems(
        RoutinesCompanion.insert(
          id: id,
          name: r['name'] as String,
          sourceTemplateId: Value(templateId),
        ),
        [
          for (final (i, it) in items.indexed)
            RoutineExercisesCompanion.insert(
              id: _uuid.v4(),
              routineId: id,
              exerciseId: it['exerciseId'] as String,
              position: i,
              sets: Value(it['sets'] as int),
              reps: Value(it['reps'] as int),
              restSec: Value(it['restSec'] as int),
            ),
        ],
      );
    }
    return ids;
  }
}

final routineRepositoryProvider = Provider<RoutineRepository>(
  (ref) => RoutineRepository(ref.watch(databaseProvider)),
);

final routinesProvider = StreamProvider<List<Routine>>(
  (ref) => ref.watch(routineRepositoryProvider).watchRoutines(),
);
