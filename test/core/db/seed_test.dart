import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/core/db/app_database.dart';
import 'package:sqwat/core/db/seed/seed_loader.dart';
import 'package:sqwat/core/utils/normalize.dart';

import '../../helpers/test_db.dart';

bool c0(String s) => s.trim().isNotEmpty;

void main() {
  late AppDatabase db;
  final json = File('assets/seed/seed_v1.json').readAsStringSync();
  setUp(() => db = newTestDatabase());
  tearDown(() => db.close());

  test('carga 364 ejercicios, 3 fichas completas y 3 plantillas', () async {
    expect(await SeedLoader(db, () async => json).run(), isTrue);
    expect(await db.exercisesDao.countActive(), 364);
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
    expect(await db.exercisesDao.countActive(), 364);

    // Nueva versión del seed: se re-aplica, el favorito se conserva.
    final v2 = (jsonDecode(json) as Map<String, dynamic>)..['seedVersion'] = 7;
    expect(await SeedLoader(db, () async => jsonEncode(v2)).run(), isTrue);
    expect((await db.exercisesDao.byId('deadlift'))!.isFavorite, isTrue);
    expect(await db.profileDao.getMeta(SeedLoader.metaKey), '7');
  });

  test(
    'los 364 ejercicios tienen ficha completa (pasos, errores con por qué, 4 fotogramas)',
    () async {
      await SeedLoader(db, () async => json).run();
      final all = await db.select(db.exercises).get();
      expect(all, hasLength(364));
      for (final e in all) {
        final muscles = await db.exercisesDao.musclesFor(e.id);
        expect(muscles.where((m) => m.role == 'primary'), isNotEmpty, reason: e.id);
        expect(muscles.fold<int>(0, (a, m) => a + m.pct), 100, reason: e.id);
        expect(c0(e.nameEs), isTrue, reason: e.id);
        final c = await db.exercisesDao.contentFor(e.id);
        expect(c, isNotNull, reason: e.id);
        expect(c!.stepsJson.length, greaterThanOrEqualTo(4), reason: e.id);
        expect(c.breathingEs, isNotEmpty, reason: e.id);
        final frames = jsonDecode(c.demoFramesJson) as List<dynamic>;
        // Fase 7A: sin fotogramas (muñeco) o los 4 de siempre.
        expect(frames.length, anyOf(0, 4), reason: e.id);
        for (final f in frames.cast<Map<String, dynamic>>()) {
          expect(File(f['asset'] as String).existsSync(), isTrue, reason: '${f['asset']}');
        }
        final mistakes = (jsonDecode(c.mistakesJson) as List<dynamic>).cast<Map<String, dynamic>>();
        expect(mistakes.every((m) => (m['why'] as String).isNotEmpty), isTrue, reason: e.id);
      }
    },
  );

  test('seed v3: los 20 ejercicios de Fase 3 y migración desde v2', () async {
    const f3 = [
      'deadlift_romanian_db',
      'walking_lunge',
      'calf_raise_seated',
      'bench_press_incline',
      'preacher_curl',
      'overhead_triceps_extension',
      'cable_crunch',
      'arnold_press',
      'good_morning',
      'pullover_db',
      'step_up',
      'glute_bridge',
      'inverted_row',
      'upright_row',
      'triceps_kickback',
      'chin_up',
      'bench_dip',
      'bench_press_close_grip',
      'front_raise',
      'ab_wheel_rollout',
    ];
    final raw = jsonDecode(json) as Map<String, dynamic>;
    expect(raw['seedVersion'], 6);
    // Usuario con seed v2 (40 ejercicios y un favorito): al actualizar recibe los 20 nuevos.
    final v2 = Map<String, dynamic>.of(raw)
      ..['seedVersion'] = 2
      ..['exercises'] = (raw['exercises'] as List<dynamic>).take(40).toList();
    await SeedLoader(db, () async => jsonEncode(v2)).run();
    expect(await db.exercisesDao.countActive(), 40);
    await db.exercisesDao.toggleFavorite('squat_back', value: true);
    expect(await SeedLoader(db, () async => json).run(), isTrue);
    expect(await db.exercisesDao.countActive(), 364);
    expect((await db.exercisesDao.byId('squat_back'))!.isFavorite, isTrue);
    for (final id in f3) {
      expect(await db.exercisesDao.contentFor(id), isNotNull, reason: id);
    }
    final chin = await db.exercisesDao.searchBySlug(normalizeForSearch('dominadas supinas'));
    expect(chin.map((e) => e.id), contains('chin_up'));
  });

  test('seed v4 (Fase 7A): migración con datos y choque de slug con un propio', () async {
    final raw = jsonDecode(json) as Map<String, dynamic>;
    final all = (raw['exercises'] as List<dynamic>).cast<Map<String, dynamic>>();
    final v3 = Map<String, dynamic>.of(raw)
      ..['seedVersion'] = 3
      ..['exercises'] = all.take(60).toList();
    await SeedLoader(db, () async => jsonEncode(v3)).run();
    expect(await db.exercisesDao.countActive(), 60);
    await db.exercisesDao.toggleFavorite('squat_back', value: true);
    // Un ejercicio propio con el MISMO slug que uno nuevo del seed v4.
    final nuevo = all.firstWhere((e) => e['id'] == 'hack_squat');
    await db.customStatement(
      'INSERT INTO exercises (id, slug, name_es, name_en, type, is_custom, equipment_json, log_type) '
      "VALUES ('mine_1', ?, 'Mi hack', 'My hack', 'compuesto', 1, '[\"maquina\"]', 'peso_reps')",
      [nuevo['slug']],
    );
    await db.customStatement(
      'INSERT INTO exercises (id, slug, name_es, name_en, type, is_custom, equipment_json, log_type) '
      "VALUES ('mine_2', ?, 'Mi hack 2', 'My hack 2', 'compuesto', 1, '[\"maquina\"]', 'peso_reps')",
      ['${nuevo['slug']} mio'],
    );
    expect(await SeedLoader(db, () async => json).run(), isTrue);
    final rows = await db.select(db.exercises).get();
    expect(rows.where((e) => !e.isCustom), hasLength(364));
    final mine = rows.firstWhere((e) => e.id == 'mine_1');
    expect(mine.nameEs, 'Mi hack');
    expect(mine.isCustom, isTrue);
    expect(mine.slug, '${nuevo['slug']} mio 2');
    expect(rows.firstWhere((e) => e.id == 'mine_2').slug, '${nuevo['slug']} mio');
    expect(rows.firstWhere((e) => e.id == 'hack_squat').slug, nuevo['slug']);
    expect((await db.exercisesDao.byId('squat_back'))!.isFavorite, isTrue);
  });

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
