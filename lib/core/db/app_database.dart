import 'package:drift/drift.dart';

import 'converters.dart';
import 'daos/exercises_dao.dart';
import 'daos/profile_dao.dart';
import 'daos/routines_dao.dart';
import 'daos/sessions_dao.dart';
import 'tables/exercise_tables.dart';
import 'tables/profile_tables.dart';
import 'tables/routine_tables.dart';
import 'tables/session_tables.dart';

part 'app_database.g.dart';

/// Base de datos local (SQLite vía Drift).
///
/// Aprenderás:
/// - Drift genera código tipado (`app_database.g.dart`) a partir de las tablas:
///   `dart run build_runner build --delete-conflicting-outputs`.
/// - El [QueryExecutor] se inyecta: en la app es un archivo en el teléfono,
///   en los tests es una BD EN MEMORIA (rápida y desechable).
/// - `schemaVersion` sube cada vez que cambies tablas; las migraciones van en
///   `onUpgrade` (docs/03 §4).
@DriftDatabase(
  tables: [
    UserProfileTable,
    SettingsTable,
    AppMetaTable,
    Exercises,
    ExerciseContents,
    ExerciseMuscles,
    Routines,
    RoutineExercises,
    WeekPlanDays,
    Templates,
    Sessions,
    SetLogs,
    PersonalRecords,
  ],
  daos: [ProfileDao, ExercisesDao, RoutinesDao, SessionsDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      // Filas únicas con valores por defecto.
      await into(userProfileTable).insert(UserProfileTableCompanion.insert());
      await into(settingsTable).insert(SettingsTableCompanion.insert());
      for (var d = 1; d <= 7; d++) {
        await into(weekPlanDays).insert(WeekPlanDaysCompanion.insert(weekday: Value(d)));
      }
    },
    // SQLite trae las claves foráneas APAGADAS por defecto; las encendemos.
    beforeOpen: (details) async => customStatement('PRAGMA foreign_keys = ON'),
  );
}
