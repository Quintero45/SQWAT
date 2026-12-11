import 'package:drift/drift.dart';

import 'converters.dart';
import 'daos/exercises_dao.dart';
import 'daos/profile_dao.dart';
import 'daos/routines_dao.dart';
import 'daos/sessions_dao.dart';
import 'tables/exercise_tables.dart';
import 'tables/phase2_tables.dart';
import 'tables/phase3_tables.dart';
import 'tables/phase4_tables.dart';
import 'tables/phase5_tables.dart';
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
    Achievements,
    StreakFreezes,
    BodyWeights,
    Measurements,
    ProgressPhotos,
    NotificationPrefsTable,
    Plans,
    PlanWeeks,
    PlanSessions,
    PlanEnrollments,
    GymModeSettingsTable,
    ImportJobs,
    SharePrefsTable,
    SleepLogs,
    EnergyCheckins,
    WidgetConfigs,
    Injuries,
    PlanParams,
  ],
  daos: [ProfileDao, ExercisesDao, RoutinesDao, SessionsDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  @override
  int get schemaVersion => 10;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      // Filas únicas con valores por defecto.
      await into(userProfileTable).insert(UserProfileTableCompanion.insert());
      await into(settingsTable).insert(SettingsTableCompanion.insert());
      await into(notificationPrefsTable).insert(NotificationPrefsTableCompanion.insert());
      await into(gymModeSettingsTable).insert(GymModeSettingsTableCompanion.insert());
      await into(sharePrefsTable).insert(SharePrefsTableCompanion.insert());
      for (var d = 1; d <= 7; d++) {
        await into(weekPlanDays).insert(WeekPlanDaysCompanion.insert(weekday: Value(d)));
      }
    },
    // v1 → v2 (docs/03 actualizado): tipos de serie, RIR, ajustes nuevos y récords por tipo.
    // Aprenderás: NUNCA se borra la BD del usuario; se transforma paso a paso.
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await m.addColumn(settingsTable, settingsTable.showRir);
        await m.addColumn(settingsTable, settingsTable.suggestProgression);
        await m.addColumn(routineExercises, routineExercises.autoProgress);
        // set_logs: is_warmup (bool) → set_type (texto). alterTable copia la tabla
        // y transforma la columna con SQL.
        await m.alterTable(
          TableMigration(
            setLogs,
            columnTransformer: {
              setLogs.setType: const CustomExpression<String>(
                "CASE WHEN is_warmup = 1 THEN 'warmup' ELSE 'normal' END",
              ),
            },
            newColumns: [setLogs.setType, setLogs.rir, setLogs.swappedFromExerciseId],
          ),
        );
        // personal_records es una caché: cambiar su forma = recrearla.
        await m.deleteTable('personal_records');
        await m.createTable(personalRecords);
      }
      if (from < 3 && to >= 3) {
        // Fichas completas: respiración. El seed v2 rellena el contenido.
        await m.addColumn(exerciseContents, exerciseContents.breathingEs);
      }
      if (from < 4 && to >= 4) {
        // Fase 2: tablas nuevas + ajustes de tema y copia. Nada existente se toca.
        for (final TableInfo<Table, Object?> t in [
          achievements,
          streakFreezes,
          bodyWeights,
          measurements,
          progressPhotos,
          notificationPrefsTable,
        ]) {
          await m.createTable(t);
        }
        await m.createIndex(idxMeasurementsPartDate);
        for (final c in [
          settingsTable.accent,
          settingsTable.followSystemTheme,
          settingsTable.autoBackup,
          settingsTable.lastBackupAt,
          settingsTable.lastBackupName,
          settingsTable.lastBackupBytes,
        ]) {
          await m.addColumn(settingsTable, c);
        }
        await into(notificationPrefsTable).insert(NotificationPrefsTableCompanion.insert());
      }
      if (from < 5 && to >= 5) {
        // Fase 3: planes, modo gimnasio, importaciones. Los planes seed los carga
        // PlanSeeder al abrir la app (igual que la biblioteca).
        for (final TableInfo<Table, Object?> t in [
          plans,
          planWeeks,
          planSessions,
          planEnrollments,
          gymModeSettingsTable,
          importJobs,
        ]) {
          await m.createTable(t);
        }
        await m.createIndex(idxPlanEnrollmentsActive);
        await m.addColumn(sessions, sessions.planSessionId);
        await m.addColumn(sessions, sessions.importJobId);
        for (final c in [
          settingsTable.progressionRule,
          settingsTable.incUpperKg,
          settingsTable.incLowerKg,
          settingsTable.incDumbbellKg,
          settingsTable.deloadAfterFails,
        ]) {
          await m.addColumn(settingsTable, c);
        }
        await into(gymModeSettingsTable).insert(GymModeSettingsTableCompanion.insert());
      }
      if (from < 6 && to >= 6) {
        // Fase 4: compartir, sueño, energía y widgets. Solo tablas nuevas.
        // share_prefs con su forma de v6 (la columna v7 la añade el paso siguiente).
        await customStatement(
          'CREATE TABLE IF NOT EXISTS "share_prefs" ("id" TEXT NOT NULL DEFAULT \'me\', '
          '"template" TEXT NOT NULL DEFAULT \'poster\', "format" TEXT NOT NULL DEFAULT \'post4x5\', '
          '"show_weight" INTEGER NOT NULL DEFAULT 1 CHECK ("show_weight" IN (0, 1)), '
          '"background" TEXT NOT NULL DEFAULT \'volt\', '
          '"pr_badge" INTEGER NOT NULL DEFAULT 1 CHECK ("pr_badge" IN (0, 1)), PRIMARY KEY ("id"))',
        );
        await customStatement("INSERT INTO share_prefs (id) VALUES ('me')");
        for (final TableInfo<Table, Object?> t in [sleepLogs, energyCheckins, widgetConfigs]) {
          await m.createTable(t);
        }
      }
      if (from < 7 && to >= 7) {
        // Fase 5: perfil rápido, lesiones, tutorial y color de PNG. Solo se AÑADE.
        await m.createTable(injuries);
        for (final c in [
          userProfileTable.ageYears,
          userProfileTable.gender,
          userProfileTable.heightCm,
          userProfileTable.tutorialDone,
        ]) {
          await m.addColumn(userProfileTable, c);
        }
        await m.addColumn(sharePrefsTable, sharePrefsTable.inkColor);
        // Quien ya usaba la app no ve el tutorial de golpe (se repite desde Ajustes).
        await customStatement('UPDATE user_profile SET tutorial_done = onboarding_done');
      }
      if (from < 8 && to >= 8) {
        // Fase 7D: ficha ampliada (a quién conviene, ajustes, precauciones,
        // variantes). Solo se AÑADE; la rellena el seed v5.
        await m.addColumn(exerciseContents, exerciseContents.extrasJson);
      }
      if (from < 9 && to >= 9) {
        // Fichas en inglés: solo se AÑADE la columna; la rellena el seed v7.
        await m.addColumn(exerciseContents, exerciseContents.contentEnJson);
      }
      if (from < 10 && to >= 10) {
        // Fase 7C: rutinas adaptadas. Solo se AÑADE: patrón/rango/nivel (los
        // rellena el seed v8), equipo del usuario y tabla de parámetros del plan generado.
        // Los planes ya inscritos no se tocan.
        await m.addColumn(exercises, exercises.pattern);
        await m.addColumn(exercises, exercises.rank);
        await m.addColumn(exercises, exercises.level);
        await m.addColumn(userProfileTable, userProfileTable.equipmentProfile);
        await m.createTable(planParams);
      }
    },
    // SQLite trae las claves foráneas APAGADAS por defecto; las encendemos.
    beforeOpen: (details) async => customStatement('PRAGMA foreign_keys = ON'),
  );
}
