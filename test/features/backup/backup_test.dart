import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/app/router.dart';
import 'package:sqwat/core/db/app_database.dart';
import 'package:sqwat/features/backup/data/backup_service.dart';
import 'package:sqwat/features/backup/presentation/restoring_page.dart';
import 'package:sqwat/features/body/data/photos_repository.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/test_db.dart';

Future<AppDatabase> _withData() async {
  final db = newTestDatabase();
  final ex = await db.select(db.exercises).get();
  final exId = ex.isEmpty ? null : ex.first.id;
  await db.into(db.routines).insert(RoutinesCompanion.insert(id: 'r1', name: 'Pierna; "pesada"'));
  final t0 = DateTime(2026, 10, 27, 18);
  await db.sessionsDao.startSession(
    SessionsCompanion.insert(id: 's1', startedAt: t0, routineId: const Value('r1')),
  );
  if (exId != null) {
    await db.sessionsDao.logSet(
      SetLogsCompanion.insert(
        id: 'l1',
        sessionId: 's1',
        exerciseId: exId,
        setIndex: 0,
        kg: 100,
        reps: 5,
        rir: const Value(2),
        setType: const Value('failure'),
        doneAt: t0,
      ),
    );
  }
  await db.sessionsDao.finishSession('s1', t0.add(const Duration(hours: 1)));
  await db.into(db.bodyWeights).insert(BodyWeightsCompanion.insert(date: '2026-10-27', kg: 82.4));
  return db;
}

void main() {
  late Directory tmp;
  setUp(() async => tmp = await Directory.systemTemp.createTemp('sqwat_bk'));
  tearDown(() async => tmp.delete(recursive: true));

  test('exporta, valida y restaura en una BD vacía (con fotos)', () async {
    final src = await _withData();
    final photos = PhotosRepository(src, () async => tmp);
    await photos.add(Uint8List.fromList([9, 8, 7]), DateTime(2026, 10, 27));
    final bytes = await BackupService(src, () async => tmp).export();
    expect(bytes.sublist(0, 2), [0x1f, 0x8b]); // gzip

    final tmp2 = await Directory.systemTemp.createTemp('sqwat_bk2');
    final dst = newTestDatabase();
    final steps = <RestoreStep>[];
    await BackupService(
      dst,
      () async => tmp2,
    ).restore(bytes, onProgress: (s, f, d, t) => steps.add(s));
    expect(steps.first, RestoreStep.verified);
    expect(steps.last, RestoreStep.body);
    expect((await dst.select(dst.sessions).get()).single.id, 's1');
    expect((await dst.select(dst.bodyWeights).get()).single.kg, 82.4);
    expect((await dst.select(dst.routines).get()).single.name, 'Pierna; "pesada"');
    final ph = (await dst.select(dst.progressPhotos).get()).single;
    expect(File('${tmp2.path}/photos/${ph.fileName}').readAsBytesSync(), [9, 8, 7]);
    await src.close();
    await dst.close();
    await tmp2.delete(recursive: true);
  });

  test('bloquea copias de una versión más nueva y archivos ajenos', () async {
    final db = newTestDatabase();
    final svc = BackupService(db, () async => tmp);
    final doc = jsonDecode(utf8.decode(gzip.decode(await svc.export()))) as Map<String, Object?>;
    doc['build'] = 99;
    final newer = Uint8List.fromList(gzip.encode(utf8.encode(jsonEncode(doc))));
    expect(
      () => svc.parse(newer),
      throwsA(isA<BackupException>().having((e) => e.kind, 'kind', 'tooNew')),
    );
    expect(
      () => svc.parse(Uint8List.fromList(utf8.encode('hola'))),
      throwsA(isA<BackupException>().having((e) => e.kind, 'kind', 'invalid')),
    );
    await db.close();
  });

  test('copia automática semanal: una vez por semana tras el domingo 22:00', () async {
    final db = newTestDatabase();
    Future<Directory> files() async => tmp;
    expect(await maybeAutoBackup(db, files, DateTime(2026, 11, 1, 23)), isNull); // apagada
    await db
        .into(db.appMetaTable)
        .insertOnConflictUpdate(
          const AppMetaTableCompanion(key: Value('auto_backup'), value: Value('1')),
        );
    expect(await maybeAutoBackup(db, files, DateTime(2026, 11, 1, 23)), isNotNull);
    expect(await maybeAutoBackup(db, files, DateTime(2026, 11, 4, 9)), isNull);
    expect(await maybeAutoBackup(db, files, DateTime(2026, 11, 8, 22, 5)), isNotNull);
    await db.close();
  });

  testWidgets('F09-03: crear copia, CSV y restaurar (F10-05)', (t) async {
    final db = await seededDb(t);
    final files = _FakeFiles();
    final c = await pumpSqwat(
      t,
      db,
      location: Routes.backup,
      now: DateTime(2026, 10, 27, 9, 12),
      overrides: [
        sqFilesProvider.overrideWithValue(files),
        appFilesDirProvider.overrideWithValue(() async => Directory.systemTemp),
      ],
    );
    expect(find.text('AÚN NO HAY COPIAS'), findsOneWidget);
    await t.runAsync(() async {
      await t.tap(find.byKey(const Key('backup-create')));
      await Future<void>.delayed(const Duration(milliseconds: 300));
    });
    await settle(t, rounds: 4);
    expect(files.saved.keys.single, 'sqwat_backup_2026-10-27.sqwat');
    expect(find.text('HOY · 09:12'), findsOneWidget);

    await t.runAsync(() async {
      await t.tap(find.byKey(const Key('backup-csv')));
      await Future<void>.delayed(const Duration(milliseconds: 300));
    });
    await settle(t, rounds: 4);
    final csv = utf8.decode(files.saved['sqwat_series_2026-10-27.csv']!);
    expect(csv, contains('tipo_serie'));
    expect(csv, contains('rir'));
    expect(csv, contains('fecha_sesion;'));

    files.toOpen = files.saved.values.first;
    await t.runAsync(() async {
      await t.tap(find.byKey(const Key('backup-restore')));
      await Future<void>.delayed(const Duration(milliseconds: 300));
    });
    await settle(t, rounds: 4);
    await t.tap(find.byKey(const Key('confirm-restore')));
    await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 300)));
    await settle(t);
    expect(find.byType(RestoringView), findsOneWidget);
    for (var i = 0; i < 40 && find.byType(RestoringView).evaluate().isNotEmpty; i++) {
      await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 100)));
      await t.pump(const Duration(milliseconds: 600));
    }
    await settle(t);
    expect(textCi('Copia restaurada'), findsOneWidget);
    await t.pump(const Duration(seconds: 6));
    await settle(t);
    await tearDownApp(t, c, db);
  });
}

class _FakeFiles extends SqFiles {
  final saved = <String, Uint8List>{};
  Uint8List? toOpen;
  @override
  Future<bool> save(String name, String mime, Uint8List bytes) async {
    saved[name] = bytes;
    return true;
  }

  @override
  Future<Uint8List?> open() async => toOpen;
}
