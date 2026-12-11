import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/app_database.dart';
import '../../../core/db/db_providers.dart';
import '../../../core/l10n/locale_resolver.dart';

/// Un ejercicio de una rutina del usuario (para "USAR EN MI RUTINA").
class RoutineExerciseRef {
  const RoutineExerciseRef({
    required this.id,
    required this.routineName,
    required this.exerciseId,
    required this.exerciseName,
    required this.sets,
    required this.reps,
    this.kg,
  });

  final String id;
  final String routineName;
  final String exerciseId;
  final String exerciseName;
  final int sets;
  final int reps;
  final double? kg;
}

/// Último cálculo de 1RM (F12-01 "ÚLTIMO CÁLCULO").
class LastCalc {
  const LastCalc({required this.kg, required this.reps, required this.oneRm, this.exercise});

  factory LastCalc.fromJson(Map<String, dynamic> j) => LastCalc(
    kg: (j['kg'] as num).toDouble(),
    reps: j['reps'] as int,
    oneRm: (j['rm'] as num).toDouble(),
    exercise: j['ex'] as String?,
  );

  final double kg;
  final int reps;
  final double oneRm;
  final String? exercise;

  Map<String, dynamic> toJson() => {'kg': kg, 'reps': reps, 'rm': oneRm, 'ex': exercise};
}

class ToolsRepository {
  ToolsRepository(this._db);

  final AppDatabase _db;
  static const _lastKey = 'tools.last_1rm';

  Future<LastCalc?> lastCalc() async {
    final v = await _db.profileDao.getMeta(_lastKey);
    return v == null ? null : LastCalc.fromJson(jsonDecode(v) as Map<String, dynamic>);
  }

  Future<void> saveLastCalc(LastCalc c) => _db.profileDao.setMeta(_lastKey, jsonEncode(c.toJson()));

  Future<List<RoutineExerciseRef>> routineExercises() async {
    final rows = await _db
        .customSelect(
          'SELECT re.id, r.name rn, e.id eid, e.name_es en, re.sets, re.reps, re.weight_kg kg '
          'FROM routine_exercises re JOIN routines r ON r.id = re.routine_id '
          'JOIN exercises e ON e.id = re.exercise_id '
          'WHERE r.deleted_at IS NULL ORDER BY r.name, re.position',
        )
        .get();
    return [
      for (final r in rows)
        RoutineExerciseRef(
          id: r.read<String>('id'),
          routineName: r.read<String>('rn'),
          exerciseId: r.read<String>('eid'),
          exerciseName: r.read<String>('en'),
          sets: r.read<int>('sets'),
          reps: r.read<int>('reps'),
          kg: r.read<double?>('kg'),
        ),
    ];
  }

  Future<void> setRoutineWeight(String routineExerciseId, double kg) =>
      (_db.update(_db.routineExercises)..where((r) => r.id.equals(routineExerciseId))).write(
        RoutineExercisesCompanion(weightKg: Value(kg)),
      );

  Future<void> savePlates(String json) =>
      _db.profileDao.updateSettings(SettingsTableCompanion(platesJson: Value(json)));

  Future<void> saveBar(double kg) =>
      _db.profileDao.updateSettings(SettingsTableCompanion(barKg: Value(kg)));

  Future<String> exerciseName(String id) async {
    final e = await (_db.select(_db.exercises)..where((e) => e.id.equals(id))).getSingleOrNull();
    return e == null ? id : localizedName(e.nameEs, e.nameEn);
  }
}

final toolsRepositoryProvider = Provider<ToolsRepository>(
  (ref) => ToolsRepository(ref.watch(databaseProvider)),
);

final lastCalcProvider = FutureProvider.autoDispose<LastCalc?>(
  (ref) => ref.watch(toolsRepositoryProvider).lastCalc(),
);
