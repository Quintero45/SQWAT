import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/app/router.dart';
import 'package:sqwat/core/db/app_database.dart';
import 'package:sqwat/features/body/data/photos_repository.dart';
import 'package:sqwat/features/body/domain/body_math.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/test_db.dart';

/// Repositorio que guarda solo en la BD (la E/S real de archivos no corre
/// dentro del reloj falso de testWidgets). Puede simular disco lleno.
class _FakePhotos extends PhotosRepository {
  _FakePhotos(this.db, {this.full = false}) : super(db, () async => Directory.systemTemp);
  final AppDatabase db;
  final bool full;
  var n = 0;

  @override
  Future<void> add(Uint8List bytes, DateTime day) async {
    if (full) throw const NoSpaceException();
    n++;
    await db
        .into(db.progressPhotos)
        .insert(ProgressPhotosCompanion.insert(id: 'p$n', date: ymd(day), fileName: 'p$n.jpg'));
  }

  @override
  Future<void> delete(ProgressPhoto p) =>
      (db.delete(db.progressPhotos)..where((x) => x.id.equals(p.id))).go();
}

void main() {
  test('repositorio real: escribe en el directorio privado y borra el archivo', () async {
    final db = newTestDatabase();
    final tmp = await Directory.systemTemp.createTemp('sqwat_photos');
    final repo = PhotosRepository(db, () async => tmp);
    await repo.add(Uint8List.fromList([1, 2, 3]), DateTime(2026, 10, 27));
    final list = await repo.watch().first;
    expect(list.single.date, '2026-10-27');
    final f = await repo.fileOf(list.single);
    expect(f.readAsBytesSync(), [1, 2, 3]);
    expect(f.path.startsWith('${tmp.path}/photos/'), isTrue);
    await repo.delete(list.single);
    expect(f.existsSync(), isFalse);
    expect(await repo.watch().first, isEmpty);
    await db.close();
    await tmp.delete(recursive: true);
  });

  testWidgets('fotos: añadir desde cámara, comparar y borrar', (t) async {
    final db = await seededDb(t);
    final c = await pumpSqwat(
      t,
      db,
      location: Routes.body('photos'),
      now: DateTime(2026, 10, 27, 9),
      overrides: [
        photosRepositoryProvider.overrideWithValue(_FakePhotos(db)),
        photoPickerProvider.overrideWithValue(({required camera}) async => Uint8List(4)),
      ],
    );
    expect(textCi('TODAS · 0'), findsOneWidget);
    await t.tap(find.byKey(const Key('add-photo')));
    await settle(t);
    await t.tap(find.byKey(const Key('photo-camera')));
    await settle(t, rounds: 4);
    expect(textCi('TODAS · 1'), findsOneWidget);
    expect(textCi('27/10'), findsOneWidget);

    await t.longPress(find.byKey(const Key('photo-p1')));
    await settle(t);
    await t.tap(find.byKey(const Key('confirm-delete-photo')));
    await settle(t, rounds: 4);
    expect(textCi('TODAS · 0'), findsOneWidget);
    await tearDownApp(t, c, db);
  });

  testWidgets('disco lleno → F10-04 y las series siguen', (t) async {
    final db = await seededDb(t);
    final c = await pumpSqwat(
      t,
      db,
      location: Routes.body('photos'),
      overrides: [
        photosRepositoryProvider.overrideWithValue(_FakePhotos(db, full: true)),
        photoPickerProvider.overrideWithValue(({required camera}) async => Uint8List(4)),
      ],
    );
    await t.tap(find.byKey(const Key('add-photo')));
    await settle(t);
    await t.tap(find.byKey(const Key('photo-gallery')));
    await settle(t, rounds: 4);
    expect(textCi('SIN ESPACIO.'), findsOneWidget);
    await t.tap(find.byKey(const Key('free-space')));
    await settle(t);
    expect(textCi('SIN ESPACIO.'), findsNothing);
    await tearDownApp(t, c, db);
  });
}
