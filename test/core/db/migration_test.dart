import 'package:drift/drift.dart';
import 'package:drift_dev/api/migrations_native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/core/db/app_database.dart';

import '../../generated_migrations/schema.dart';
import '../../generated_migrations/schema_v1.dart' as v1;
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
}
