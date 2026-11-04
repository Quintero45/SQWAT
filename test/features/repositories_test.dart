import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/core/db/db_providers.dart';
import 'package:sqwat/core/db/seed/seed_loader.dart';
import 'package:sqwat/features/library/data/exercise_repository.dart';
import 'package:sqwat/features/onboarding/application/onboarding_controller.dart';
import 'package:sqwat/features/routines/data/routine_repository.dart';

import '../helpers/test_db.dart';

/// Tests de providers SIN widgets: ProviderContainer + override de la BD.
void main() {
  late ProviderContainer container;

  setUp(() async {
    final db = newTestDatabase();
    await SeedLoader(db, () async => File('assets/seed/seed_v1.json').readAsStringSync()).run();
    container = ProviderContainer(overrides: [databaseProvider.overrideWithValue(db)]);
    addTearDown(() async {
      container.dispose();
      await db.close();
    });
  });

  test('exercisesProvider emite los 364 ejercicios', () async {
    // Riverpod 3 pausa providers sin oyentes: escuchamos mientras esperamos.
    final list = await container.listen(exercisesProvider.future, (_, _) {}).read();
    expect(list, hasLength(364));
  });

  test('búsqueda sin acentos vía repositorio', () async {
    final r = await container.read(exerciseRepositoryProvider).search('press de banca');
    expect(r.map((e) => e.id), contains('bench_press'));
  });

  test('usar plantilla crea sus rutinas', () async {
    final repo = container.read(routineRepositoryProvider);
    final ids = await repo.createFromTemplate('tpl_ppl_6');
    expect(ids, hasLength(3));
    final routines = await container.listen(routinesProvider.future, (_, _) {}).read();
    expect(routines.map((r) => r.name), containsAll(['Empuje', 'Tirón', 'Pierna']));
  });

  test('OnboardingController: null -> false -> true', () async {
    final states = <bool?>[];
    container.listen(onboardingControllerProvider, (_, n) => states.add(n), fireImmediately: true);
    await Future<void>.delayed(const Duration(milliseconds: 50));
    await container.read(onboardingControllerProvider.notifier).complete();
    await Future<void>.delayed(const Duration(milliseconds: 50));
    expect(states, [null, false, true]);
  });
}
