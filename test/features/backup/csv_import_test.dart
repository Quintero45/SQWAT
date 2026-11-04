import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/app/router.dart';
import 'package:sqwat/features/backup/data/backup_service.dart';
import 'package:sqwat/features/backup/data/csv_import.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/import_seed.dart';
import '../../helpers/test_db.dart';

Uint8List _b(String s) => Uint8List.fromList(utf8.encode(s));

void main() {
  test('parseCsv: comillas, ";" y saltos dentro de comillas', () {
    final r = parseCsv('a;b;c\n"x;1";"di ""hola""";"l1\nl2"\n');
    expect(r, [
      ['a', 'b', 'c'],
      ['x;1', 'di "hola"', 'l1\nl2'],
    ]);
    expect(parseCsv('\uFEFFa,b\r\n1,2'), [
      ['a', 'b'],
      ['1', '2'],
    ]);
  });

  test('detecta Strong, Hevy y otro CSV', () {
    final (s, cs) = CsvImporter.detect([
      'Date',
      'Workout Name',
      'Exercise Name',
      'Set Order',
      'Weight',
      'Reps',
      'RPE',
    ]);
    expect(s, ImportSource.strong);
    expect(cs['RPE'], ImportField.rpe);
    final (h, _) = CsvImporter.detect([
      'title',
      'start_time',
      'end_time',
      'exercise_title',
      'set_type',
      'weight_kg',
      'reps',
      'rpe',
    ]);
    expect(h, ImportSource.hevy);
    final (o, co) = CsvImporter.detect(['Fecha', 'Ejercicio', 'Peso', 'Repeticiones']);
    expect(o, ImportSource.csv);
    expect(co.values.toSet(), {
      ImportField.date,
      ImportField.exercise,
      ImportField.weight,
      ImportField.reps,
    });
  });

  test('fechas y RPE → RIR', () {
    expect(CsvImporter.parseDate('2019-05-12 18:03:11'), DateTime(2019, 5, 12, 18, 3, 11));
    expect(CsvImporter.parseDate('26 Oct 2026, 18:03'), DateTime(2026, 10, 26, 18, 3));
    expect(CsvImporter.parseDate('12/05/2019'), DateTime(2019, 5, 12));
    expect(CsvImporter.rpeToRir(10), 0);
    expect(CsvImporter.rpeToRir(8.5), 2);
    expect(CsvImporter.rpeToRir(6), 3);
    expect(CsvImporter.rpeToRir(null), isNull);
  });

  setUpAll(configureTestSqlite);

  testWidgets('Strong: vista previa, importa, récords, no duplica y deshace', (t) async {
    final db = await seededDb(t);
    final imp = CsvImporter(db, now: () => DateTime(2026, 10, 29));
    final p = (await t.runAsync(
      () => imp.preview('strong_export.csv', _b(strongCsv(workouts: 20))),
    ))!;
    expect(p.detected, ImportSource.strong);
    expect(p.workouts, 20);
    expect(p.since, 2019);
    expect(p.mapping['Squat (Barbell)'], 'squat_back');
    expect(p.mapping['Bench Press (Barbell)'], 'bench_press');
    expect(p.mapping['Bicep Curl (Dumbbell)'], 'biceps_curl_bar');
    expect(p.mapping['Lat Pulldown (Cable)'], 'lat_pulldown');
    expect(p.mapping['Sissy Squat'], 'sissy_squat'); // Fase 7A: ya está en la biblioteca
    expect(p.sets.where((s) => s.type == 'warmup'), hasLength(60));
    expect(p.sets.firstWhere((s) => s.type == 'normal').rir, 2); // RPE 8

    final r = (await t.runAsync(() => imp.run(p, ImportSource.strong)))!;
    expect(r.sessions, 20);
    expect(r.records, greaterThan(0));
    final sessions = (await t.runAsync(() => db.select(db.sessions).get()))!;
    expect(sessions, hasLength(20));
    expect(sessions.every((s) => s.importJobId == r.jobId && s.endedAt != null), isTrue);
    final custom = (await t.runAsync(
      () => (db.select(db.exercises)..where((e) => e.nameEs.equals('Sissy Squat'))).get(),
    ))!;
    expect(custom, isEmpty); // Fase 7A: se mapea a 'sissy_squat' de la biblioteca
    final prs = (await t.runAsync(
      () => (db.select(db.personalRecords)..where((x) => x.exerciseId.equals('squat_back'))).get(),
    ))!;
    expect(prs, isNotEmpty);

    // Segunda vez: mismas fechas → no duplica.
    final again = (await t.runAsync(() => imp.run(p, ImportSource.strong)))!;
    expect(again.sessions, 0);

    await t.runAsync(() => imp.undo(r.jobId));
    expect((await t.runAsync(() => db.select(db.sessions).get()))!, isEmpty);
    expect(
      (await t.runAsync(
        () =>
            (db.select(db.personalRecords)..where((x) => x.exerciseId.equals('squat_back'))).get(),
      ))!,
      isEmpty,
    );
    await t.runAsync(db.close);
  });

  testWidgets('Hevy: columnas propias y fecha "26 Oct 2026, 18:03"', (t) async {
    final db = await seededDb(t);
    const csv =
        '"title","start_time","end_time","description","exercise_title","superset_id","exercise_notes","set_index","set_type","weight_kg","reps","distance_km","duration_seconds","rpe"\n'
        '"Pierna","26 Oct 2026, 18:03","26 Oct 2026, 19:10","","Squat (Barbell)",,"",0,"warmup",60,8,,,\n'
        '"Pierna","26 Oct 2026, 18:03","26 Oct 2026, 19:10","","Squat (Barbell)",,"",1,"normal",100,5,,,9\n';
    final imp = CsvImporter(db);
    final p = (await t.runAsync(() => imp.preview('hevy.csv', _b(csv))))!;
    expect(p.detected, ImportSource.hevy);
    expect(p.sets.map((s) => s.type), ['warmup', 'normal']);
    expect(p.sets.last.rir, 1);
    await t.runAsync(() => imp.run(p, ImportSource.hevy));
    final s = (await t.runAsync(() => db.select(db.sessions).getSingle()))!;
    expect(s.endedAt, DateTime(2026, 10, 26, 19, 10));
    expect(s.volumeKg, 500);
    await t.runAsync(db.close);
  });

  test('archivo sin columnas útiles', () async {
    final db = newTestDatabase();
    await expectLater(
      CsvImporter(db).preview('x.csv', _b('foo,bar\n1,2\n')),
      throwsA(isA<ImportFormatException>()),
    );
    await db.close();
  });

  testWidgets('flujo: origen → vista previa → importado', (t) async {
    final db = await seededDb(t);
    final c = await pumpSqwat(
      t,
      db,
      location: Routes.importer,
      now: DateTime(2026, 10, 29, 10),
      overrides: [
        sqFilesProvider.overrideWithValue(
          FakeCsvFiles('strong_export.csv', strongCsv(workouts: 12)),
        ),
      ],
    );
    expect(find.byKey(const Key('import-source')), findsOneWidget);
    await t.tap(find.byKey(const Key('import-hevy')));
    await settle(t);
    await t.runAsync(() async {
      await t.tap(find.byKey(const Key('import-pick')));
      await Future<void>.delayed(const Duration(milliseconds: 300));
    });
    await settle(t, rounds: 4);
    expect(find.byKey(const Key('import-preview')), findsOneWidget);
    expect(find.textContaining('Detectado: Strong · '), findsOneWidget);
    expect(find.text('IMPORTAR 12 ENTRENOS'), findsOneWidget);
    await t.tap(find.byKey(const Key('import-run')));
    for (var i = 0; i < 20 && find.byKey(const Key('import-done')).evaluate().isEmpty; i++) {
      await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 100)));
      await t.pump(const Duration(milliseconds: 50));
    }
    await settle(t, rounds: 4);
    expect(find.byKey(const Key('import-done')), findsOneWidget);
    expect((await t.runAsync(() => db.select(db.sessions).get()))!, hasLength(12));
    await tearDownApp(t, c, db);
  });
}
