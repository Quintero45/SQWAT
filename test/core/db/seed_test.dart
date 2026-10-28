import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/core/db/app_database.dart';
import 'package:sqwat/core/db/seed/seed_loader.dart';
import 'package:sqwat/core/utils/normalize.dart';

import '../../helpers/test_db.dart';

void main() {
  late AppDatabase db;
  final json = File('assets/seed/seed_v1.json').readAsStringSync();
  setUp(() => db = newTestDatabase());
  tearDown(() => db.close());

  test('carga 40 ejercicios, 3 fichas completas y 3 plantillas', () async {
    expect(await SeedLoader(db, () async => json).run(), isTrue);
    expect(await db.exercisesDao.countActive(), 40);
    for (final id in ['squat_back', 'bench_press', 'deadlift']) {
      final c = await db.exercisesDao.contentFor(id);
      expect(c, isNotNull, reason: id);
      expect(c!.stepsJson.length, inInclusiveRange(3, 6));
      expect((jsonDecode(c.mistakesJson) as List<dynamic>).length, inInclusiveRange(2, 4));
      expect(await db.exercisesDao.musclesFor(id), isNotEmpty);
    }
    expect(await db.routinesDao.allTemplates(), hasLength(3));
  });

  test('es idempotente y no pisa favoritos', () async {
    final loader = SeedLoader(db, () async => json);
    await loader.run();
    await db.exercisesDao.toggleFavorite('deadlift', value: true);
    expect(await loader.run(), isFalse); // misma versión: no hace nada
    expect(await db.exercisesDao.countActive(), 40);

    // Nueva versión del seed: se re-aplica, el favorito se conserva.
    final v2 = (jsonDecode(json) as Map<String, dynamic>)..['seedVersion'] = 3;
    expect(await SeedLoader(db, () async => jsonEncode(v2)).run(), isTrue);
    expect((await db.exercisesDao.byId('deadlift'))!.isFavorite, isTrue);
    expect(await db.profileDao.getMeta(SeedLoader.metaKey), '3');
  });

  test(
    'los 40 ejercicios tienen ficha completa (pasos, errores con por qué, 4 fotogramas)',
    () async {
      await SeedLoader(db, () async => json).run();
      for (final e in await db.select(db.exercises).get()) {
        final c = await db.exercisesDao.contentFor(e.id);
        expect(c, isNotNull, reason: e.id);
        expect(c!.stepsJson.length, greaterThanOrEqualTo(4), reason: e.id);
        expect(c.breathingEs, isNotEmpty, reason: e.id);
        final frames = jsonDecode(c.demoFramesJson) as List<dynamic>;
        expect(frames, hasLength(4), reason: e.id);
        for (final f in frames.cast<Map<String, dynamic>>()) {
          expect(File(f['asset'] as String).existsSync(), isTrue, reason: '${f['asset']}');
        }
        final mistakes = (jsonDecode(c.mistakesJson) as List<dynamic>).cast<Map<String, dynamic>>();
        expect(mistakes.every((m) => (m['why'] as String).isNotEmpty), isTrue, reason: e.id);
      }
    },
  );

  test('búsqueda sin acentos y por músculo', () async {
    await SeedLoader(db, () async => json).run();
    final r = await db.exercisesDao.searchBySlug(normalizeForSearch('Búlgara'));
    expect(r.single.id, 'split_squat_bulgarian');
    final chest = await db.exercisesDao.byMuscle('pecho', primaryOnly: true);
    expect(chest.map((e) => e.id), contains('bench_press'));
  });

  test('normalizeForSearch', () {
    expect(normalizeForSearch('  Extensión de Cuádriceps '), 'extension de cuadriceps');
  });
}
