import 'package:drift/drift.dart';
import 'package:drift_dev/api/migrations_native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/core/db/app_database.dart';

import '../../generated_migrations/schema.dart';
import '../../generated_migrations/schema_v1.dart' as v1;
import '../../generated_migrations/schema_v3.dart' as v3;
import '../../generated_migrations/schema_v4.dart' as v4;
import '../../generated_migrations/schema_v5.dart' as v5;
import '../../generated_migrations/schema_v6.dart' as v6;
import '../../generated_migrations/schema_v7.dart' as v7;
import '../../generated_migrations/schema_v8.dart' as v8;
import '../../generated_migrations/schema_v9.dart' as v9;
import '../../helpers/test_db.dart';

/// Aprenderás: los esquemas de cada versión se guardan en `drift_schemas/`
/// (`dart run drift_dev schema dump ...`). Este test crea una BD v1 REAL,
/// la migra a v2 y comprueba que el resultado es idéntico a una BD v2 nueva
/// y que los datos del usuario sobreviven.
void main() {
  late SchemaVerifier verifier;

  setUpAll(() {
    configureTestSqlite();
    verifier = SchemaVerifier(GeneratedHelper());
  });

  test('v1 → v2: el esquema migrado coincide con el esquema nuevo', () async {
    final connection = await verifier.startAt(1);
    final db = AppDatabase(connection);
    await verifier.migrateAndValidate(db, 2);
    await db.close();
  });

  test('v2 → v3: el esquema migrado coincide con el esquema nuevo', () async {
    final connection = await verifier.startAt(2);
    final db = AppDatabase(connection);
    await verifier.migrateAndValidate(db, 3);
    await db.close();
  });

  test('v1 → v2: una serie de calentamiento pasa a set_type = warmup', () async {
    final schema = await verifier.schemaAt(1);
    final old = v1.DatabaseAtV1(schema.newConnection());
    await old.customStatement(
      'INSERT INTO exercises (id, name_es, name_en, slug, type) '
      "VALUES ('squat_back', 'Sentadilla', 'Squat', 'sentadilla', 'compuesto')",
    );
    await old.customStatement("INSERT INTO sessions (id, started_at) VALUES ('s1', 0)");
    await old.customStatement(
      'INSERT INTO set_logs (id, session_id, exercise_id, set_index, kg, reps, is_warmup, done_at) '
      "VALUES ('a', 's1', 'squat_back', 0, 40, 10, 1, 0), "
      "('b', 's1', 'squat_back', 1, 100, 5, 0, 0)",
    );
    await old.customStatement("INSERT INTO settings (id) VALUES ('me')");
    await old.close();

    final db = AppDatabase(schema.newConnection());
    final rows = await (db.select(
      db.setLogs,
    )..orderBy([(l) => OrderingTerm.asc(l.setIndex)])).get();
    expect(rows.map((r) => r.setType), ['warmup', 'normal']);
    expect(rows.every((r) => r.rir == null), isTrue);
    final settings = await db.profileDao.getSettings();
    expect(settings.showRir, isTrue);
    await db.close();
  });

  test('v3 → v4: el esquema migrado coincide con el esquema nuevo', () async {
    final connection = await verifier.startAt(3);
    final db = AppDatabase(connection);
    await verifier.migrateAndValidate(db, 4);
    await db.close();
  });

  test('v3 → v4: conserva rutinas, plan, sesiones, series y ajustes', () async {
    final schema = await verifier.schemaAt(3);
    final old = v3.DatabaseAtV3(schema.newConnection());
    await old.customStatement(
      'INSERT INTO exercises (id, name_es, name_en, slug, type) '
      "VALUES ('squat_back', 'Sentadilla', 'Squat', 'sentadilla', 'compuesto')",
    );
    await old.customStatement("INSERT INTO routines (id, name) VALUES ('r1', 'Pierna pesada')");
    await old.customStatement(
      'INSERT INTO routine_exercises (id, routine_id, exercise_id, position) '
      "VALUES ('re1', 'r1', 'squat_back', 0)",
    );
    await old.customStatement("INSERT INTO week_plan_days (weekday, routine_id) VALUES (1, 'r1')");
    await old.customStatement(
      'INSERT INTO sessions (id, routine_id, started_at, ended_at, volume_kg) '
      "VALUES ('s1', 'r1', 1761580800, 1761584400, 2500)",
    );
    await old.customStatement(
      'INSERT INTO set_logs (id, session_id, exercise_id, set_index, kg, reps, set_type, rir, done_at) '
      "VALUES ('a', 's1', 'squat_back', 0, 100, 5, 'failure', 0, 1761581000)",
    );
    await old.customStatement("INSERT INTO settings (id, default_rest_sec) VALUES ('me', 120)");
    await old.close();

    final db = AppDatabase(schema.newConnection());
    expect((await db.select(db.routines).get()).single.name, 'Pierna pesada');
    expect((await db.select(db.routineExercises).get()).single.exerciseId, 'squat_back');
    final plan = await (db.select(db.weekPlanDays)..where((d) => d.weekday.equals(1))).getSingle();
    expect(plan.routineId, 'r1');
    final s = (await db.select(db.sessions).get()).single;
    expect(s.volumeKg, 2500);
    final l = (await db.select(db.setLogs).get()).single;
    expect((l.setType, l.rir, l.kg, l.reps), ('failure', 0, 100.0, 5));
    final settings = await db.profileDao.getSettings();
    expect(settings.defaultRestSec, 120);
    expect(settings.accent, 'volt');
    expect(settings.autoBackup, isFalse);
    // Tablas nuevas: vacías y la fila única de notificaciones con sus valores por defecto.
    expect(await db.select(db.achievements).get(), isEmpty);
    final prefs = await db.select(db.notificationPrefsTable).getSingle();
    expect(
      (prefs.preset, prefs.reminderTime, prefs.quietStart, prefs.quietEnd),
      ('normal', '18:30', '22:30', '07:00'),
    );
    await db.close();
  });

  test('v4 → v5: el esquema migrado coincide con el esquema nuevo', () async {
    final connection = await verifier.startAt(4);
    final db = AppDatabase(connection);
    await verifier.migrateAndValidate(db, 5);
    await db.close();
  });

  test('v4 → v5: conserva rutinas, sesiones, series y ajustes; añade planes y modo gym', () async {
    final schema = await verifier.schemaAt(4);
    final old = v4.DatabaseAtV4(schema.newConnection());
    await old.customStatement(
      'INSERT INTO exercises (id, name_es, name_en, slug, type) '
      "VALUES ('bench_press', 'Press banca', 'Bench press', 'press-banca', 'compuesto')",
    );
    await old.customStatement("INSERT INTO routines (id, name) VALUES ('r1', 'Torso')");
    await old.customStatement(
      'INSERT INTO routine_exercises (id, routine_id, exercise_id, position, auto_progress) '
      "VALUES ('re1', 'r1', 'bench_press', 0, 1)",
    );
    await old.customStatement("INSERT INTO week_plan_days (weekday, routine_id) VALUES (3, 'r1')");
    await old.customStatement(
      'INSERT INTO sessions (id, routine_id, started_at, ended_at, volume_kg) '
      "VALUES ('s1', 'r1', 1761580800, 1761584400, 3200)",
    );
    await old.customStatement(
      'INSERT INTO set_logs (id, session_id, exercise_id, set_index, kg, reps, set_type, done_at) '
      "VALUES ('a', 's1', 'bench_press', 0, 80, 8, 'normal', 1761581000)",
    );
    await old.customStatement(
      "INSERT INTO settings (id, default_rest_sec, accent) VALUES ('me', 150, 'ember')",
    );
    await old.close();

    final db = AppDatabase(schema.newConnection());
    expect((await db.select(db.routines).get()).single.name, 'Torso');
    expect((await db.select(db.routineExercises).get()).single.autoProgress, isTrue);
    final day = await (db.select(db.weekPlanDays)..where((d) => d.weekday.equals(3))).getSingle();
    expect(day.routineId, 'r1');
    final s = (await db.select(db.sessions).get()).single;
    expect((s.volumeKg, s.planSessionId, s.importJobId), (3200.0, null, null));
    final l = (await db.select(db.setLogs).get()).single;
    expect((l.kg, l.reps, l.swappedFromExerciseId), (80.0, 8, null));
    final st = await db.profileDao.getSettings();
    expect((st.defaultRestSec, st.accent), (150, 'ember'));
    // Ajustes nuevos de progresión (F17-12): conservadores por defecto.
    expect(
      (st.progressionRule, st.incUpperKg, st.incLowerKg, st.incDumbbellKg),
      ('all_reps', 2.5, 5.0, 2.0),
    );
    expect(st.deloadAfterFails, isTrue);
    // Tablas nuevas: vacías (los planes semilla los pone PlanSeeder al arrancar).
    expect(await db.select(db.plans).get(), isEmpty);
    expect(await db.select(db.planEnrollments).get(), isEmpty);
    expect(await db.select(db.importJobs).get(), isEmpty);
    final gym = (await db.select(db.gymModeSettingsTable).get()).single;
    expect((gym.keepScreenOn, gym.autoLock, gym.hand), (true, true, 'right'));
    await db.close();
  });

  test('v5 → v6: el esquema migrado coincide con el esquema nuevo', () async {
    final connection = await verifier.startAt(5);
    final db = AppDatabase(connection);
    await verifier.migrateAndValidate(db, 6);
    await db.close();
  });

  test('v5 → v6: conserva sesiones, planes y modo gym; añade compartir, sueño y widgets', () async {
    final schema = await verifier.schemaAt(5);
    final old = v5.DatabaseAtV5(schema.newConnection());
    await old.customStatement(
      'INSERT INTO exercises (id, name_es, name_en, slug, type) '
      "VALUES ('squat', 'Sentadilla', 'Squat', 'sentadilla', 'compuesto')",
    );
    await old.customStatement("INSERT INTO routines (id, name) VALUES ('r1', 'Pierna')");
    await old.customStatement(
      'INSERT INTO sessions (id, routine_id, started_at, ended_at, volume_kg) '
      "VALUES ('s1', 'r1', 1761580800, 1761584400, 12400)",
    );
    await old.customStatement(
      'INSERT INTO set_logs (id, session_id, exercise_id, set_index, kg, reps, set_type, done_at) '
      "VALUES ('a', 's1', 'squat', 0, 125, 5, 'normal', 1761581000)",
    );
    await old.customStatement(
      'INSERT INTO plans (id, name, weeks, days_per_week, progression_json) '
      "VALUES ('p1', 'Fuerza', 8, 3, '{}')",
    );
    await old.customStatement("INSERT INTO gym_mode_settings (id, hand) VALUES ('me', 'left')");
    await old.close();

    final db = AppDatabase(schema.newConnection());
    expect((await db.select(db.sessions).get()).single.volumeKg, 12400);
    expect((await db.select(db.setLogs).get()).single.kg, 125);
    expect((await db.select(db.plans).get()).single.name, 'Fuerza');
    expect((await db.select(db.gymModeSettingsTable).get()).single.hand, 'left');
    // share_prefs: una fila con los valores de Miller (peso visible por defecto).
    final sp = (await db.select(db.sharePrefsTable).get()).single;
    expect(
      (sp.template, sp.format, sp.showWeight, sp.background, sp.prBadge),
      ('poster', 'post4x5', true, 'volt', true),
    );
    expect(await db.select(db.sleepLogs).get(), isEmpty);
    expect(await db.select(db.energyCheckins).get(), isEmpty);
    expect(await db.select(db.widgetConfigs).get(), isEmpty);
    await db.close();
  });

  test('v6 → v7: el esquema migrado coincide con el esquema nuevo', () async {
    final connection = await verifier.startAt(6);
    final db = AppDatabase(connection);
    await verifier.migrateAndValidate(db, 7);
    await db.close();
  });

  test('v6 → v7: conserva perfil, sesiones y compartir; añade lesiones y perfil rápido', () async {
    final schema = await verifier.schemaAt(6);
    final old = v6.DatabaseAtV6(schema.newConnection());
    await old.customStatement(
      'INSERT INTO user_profile (id, name, goal, days_per_week, bodyweight_kg, onboarding_done) '
      "VALUES ('me', 'Miller', 'fuerza', 4, 78, 1)",
    );
    await old.customStatement(
      'INSERT INTO exercises (id, name_es, name_en, slug, type) '
      "VALUES ('squat', 'Sentadilla', 'Squat', 'sentadilla', 'compuesto')",
    );
    await old.customStatement("INSERT INTO routines (id, name) VALUES ('r1', 'Pierna')");
    await old.customStatement(
      'INSERT INTO sessions (id, routine_id, started_at, ended_at, volume_kg) '
      "VALUES ('s1', 'r1', 1761580800, 1761584400, 8240)",
    );
    await old.customStatement("INSERT INTO share_prefs (id, template) VALUES ('me', 'streak')");
    await old.close();

    final db = AppDatabase(schema.newConnection());
    final p = (await db.select(db.userProfileTable).get()).single;
    expect((p.name, p.goal, p.daysPerWeek, p.bodyweightKg), ('Miller', 'fuerza', 4, 78));
    expect((p.ageYears, p.gender, p.heightCm), (null, null, null));
    // Quien ya tenía la app no ve el tutorial de golpe.
    expect(p.tutorialDone, isTrue);
    expect((await db.select(db.sessions).get()).single.volumeKg, 8240);
    final sp = (await db.select(db.sharePrefsTable).get()).single;
    expect((sp.template, sp.inkColor), ('streak', 'volt'));
    expect(await db.select(db.injuries).get(), isEmpty);
    await db.close();
  });

  test('v7 → v8: el esquema migrado coincide con el esquema nuevo', () async {
    final connection = await verifier.startAt(7);
    final db = AppDatabase(connection);
    await verifier.migrateAndValidate(db, 8);
    await db.close();
  });

  test('v7 → v8: conserva ficha, favoritos e historial; la ficha ampliada empieza vacía', () async {
    final schema = await verifier.schemaAt(7);
    final old = v7.DatabaseAtV7(schema.newConnection());
    await old.customStatement(
      'INSERT INTO exercises (id, name_es, name_en, slug, type, is_favorite) '
      "VALUES ('pike_pushup', 'Flexión pica', 'Pike push-up', 'flexion pica', 'compuesto', 1)",
    );
    await old.customStatement(
      'INSERT INTO exercise_content (exercise_id, description_es, purpose_es, steps_json, '
      'benefits_json, mistakes_json, breathing_es) '
      "VALUES ('pike_pushup', 'Desc', 'Para', '[\"a\"]', '[\"b\"]', '[]', 'Aire')",
    );
    await old.customStatement("INSERT INTO sessions (id, started_at) VALUES ('s1', 0)");
    await old.customStatement(
      'INSERT INTO set_logs (id, session_id, exercise_id, set_index, kg, reps, set_type, done_at) '
      "VALUES ('a', 's1', 'pike_pushup', 0, 0, 12, 'normal', 0)",
    );
    await old.close();

    final db = AppDatabase(schema.newConnection());
    expect((await db.exercisesDao.byId('pike_pushup'))!.isFavorite, isTrue);
    final c = (await db.exercisesDao.contentFor('pike_pushup'))!;
    expect((c.descriptionEs, c.breathingEs, c.extrasJson), ('Desc', 'Aire', null));
    expect((await db.select(db.setLogs).get()).single.reps, 12);
    await db.close();
  });

  test('v8 → v9: el esquema migrado coincide con el esquema nuevo', () async {
    final connection = await verifier.startAt(8);
    final db = AppDatabase(connection);
    await verifier.migrateAndValidate(db, 9);
    await db.close();
  });

  test('v8 → v9: conserva la ficha en español; la ficha en inglés empieza vacía', () async {
    final schema = await verifier.schemaAt(8);
    final old = v8.DatabaseAtV8(schema.newConnection());
    await old.customStatement(
      'INSERT INTO exercises (id, name_es, name_en, slug, type) '
      "VALUES ('pike_pushup', 'Flexión pike', 'Pike push-up', 'flexion-pike', 'compuesto')",
    );
    await old.customStatement(
      'INSERT INTO exercise_content (exercise_id, description_es, purpose_es, steps_json, benefits_json, mistakes_json, breathing_es) '
      "VALUES ('pike_pushup', 'Desc', 'Prop', '[]', '[]', '[]', 'Aire')",
    );
    await old.close();

    final db = AppDatabase(schema.newConnection());
    final c = (await db.exercisesDao.contentFor('pike_pushup'))!;
    expect((c.descriptionEs, c.breathingEs, c.contentEnJson), ('Desc', 'Aire', null));
    await db.close();
  });

  test('v9 → v10: el esquema migrado coincide con el esquema nuevo', () async {
    final connection = await verifier.startAt(9);
    final db = AppDatabase(connection);
    await verifier.migrateAndValidate(db, 10);
    await db.close();
  });

  test(
    'v9 → v10: conserva perfil, plan inscrito y ejercicios; añade patrón, nivel y equipo',
    () async {
      final schema = await verifier.schemaAt(9);
      final old = v9.DatabaseAtV9(schema.newConnection());
      await old.customStatement(
        'INSERT INTO exercises (id, name_es, name_en, slug, type, is_favorite) '
        "VALUES ('back_squat', 'Sentadilla', 'Back squat', 'sentadilla', 'compuesto', 1)",
      );
      await old.customStatement(
        'INSERT INTO user_profile (id, name, goal, level, days_per_week, units, tutorial_done, '
        'onboarding_done, created_at, updated_at) '
        "VALUES (1, 'Miller', 'fuerza', 'avanzado', 4, 'kg', 1, 1, 0, 0)",
      );
      await old.customStatement(
        'INSERT INTO plans (id, name, weeks, days_per_week, progression_json, is_seed, position) '
        "VALUES ('upper_lower_4', 'Torso / Pierna', 8, 4, '{}', 1, 0)",
      );
      await old.customStatement(
        'INSERT INTO plan_enrollments (id, plan_id, start_date, current_week, active) '
        "VALUES ('e1', 'upper_lower_4', 0, 3, 1)",
      );
      await old.close();

      final db = AppDatabase(schema.newConnection());
      final ex = (await db.exercisesDao.byId('back_squat'))!;
      expect((ex.isFavorite, ex.pattern, ex.rank, ex.level), (true, null, 3, null));
      final p = await db.select(db.userProfileTable).getSingle();
      expect(
        (p.name, p.level, p.daysPerWeek, p.equipmentProfile),
        ('Miller', 'avanzado', 4, 'gym'),
      );
      final plan = await db.select(db.plans).getSingle();
      expect(plan.name, 'Torso / Pierna');
      expect(await db.select(db.planParams).get(), isEmpty); // plan antiguo: sin params
      final en = await db.select(db.planEnrollments).getSingle();
      expect((en.planId, en.currentWeek, en.active), ('upper_lower_4', 3, true));
      await db.close();
    },
  );
}
