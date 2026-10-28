import 'package:drift/drift.dart';
import 'package:drift_dev/api/migrations_native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/core/db/app_database.dart';

import '../../generated_migrations/schema.dart';
import '../../generated_migrations/schema_v1.dart' as v1;
import '../../generated_migrations/schema_v3.dart' as v3;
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
}
