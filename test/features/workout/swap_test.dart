import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/app/router.dart';
import 'package:sqwat/core/db/app_database.dart';
import 'package:sqwat/features/workout/data/swap_repository.dart';
import 'package:sqwat/features/workout/data/workout_repository.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/test_db.dart';

Future<String> _session(WidgetTester t, AppDatabase db) async {
  await t.runAsync(
    () => db.routinesDao.insertRoutineWithItems(RoutinesCompanion.insert(id: 'r1', name: 'Pecho'), [
      RoutineExercisesCompanion.insert(
        id: 'r1-0',
        routineId: 'r1',
        exerciseId: 'bench_press',
        position: 0,
        sets: const Value(3),
        reps: const Value(8),
        weightKg: const Value(60),
      ),
    ]),
  );
  late String id;
  await t.runAsync(() async => id = await WorkoutRepository(db).start('r1'));
  return id;
}

void main() {
  setUpAll(configureTestSqlite);

  testWidgets('alternativas de press banca: mismo músculo, la mejor primero', (t) async {
    final db = await seededDb(t);
    final alts = await t.runAsync(() => SwapRepository(db).alternatives('bench_press'));
    expect(alts, isNotEmpty);
    expect(alts!.length, lessThanOrEqualTo(4));
    expect(alts.map((a) => a.id), isNot(contains('bench_press')));
    expect(
      alts.every((a) => a.muscle == 'pecho' || a.muscle == 'triceps' || a.muscle == 'hombros'),
      isTrue,
    );
    expect(['bench_press_db', 'wide_grip_bench'], contains(alts.first.id));
    await t.runAsync(db.close);
  });

  testWidgets(
    'máquina ocupada: 1 serie hecha, cambio solo hoy → conserva la serie y pasa las 2 que quedan',
    (t) async {
      final db = await seededDb(t);
      final id = await _session(t, db);
      final c = await pumpSqwat(t, db, location: Routes.workout(id));
      await settle(t, rounds: 3);
      await t.tap(find.text('SERIE HECHA · 60 × 8'));
      await settle(t, rounds: 3);
      await t.tap(find.byKey(const Key('swap-pill')));
      await settle(t, rounds: 4);
      expect(find.text('CAMBIAR EJERCICIO'), findsOneWidget);
      expect(find.text('MEJOR'), findsOneWidget);
      await t.tap(find.byKey(const Key('swap-bench_press_db')));
      await settle(t, rounds: 5);
      expect(find.text('PRESS DE BANCA CON MANCUERNAS'), findsOneWidget);

      // La serie nueva lleva swapped_from.
      await t.tap(find.textContaining('SERIE HECHA'));
      await settle(t, rounds: 3);
      final logs = await t.runAsync(() => db.select(db.setLogs).get());
      expect(logs!.where((l) => l.exerciseId == 'bench_press'), hasLength(1));
      final swapped = logs.where((l) => l.exerciseId == 'bench_press_db').toList();
      expect(swapped, hasLength(1));
      expect(swapped.single.swappedFromExerciseId, 'bench_press');
      // Solo hoy: la rutina sigue igual.
      final item = await t.runAsync(
        () => (db.select(db.routineExercises)..where((r) => r.id.equals('r1-0'))).getSingle(),
      );
      expect(item!.exerciseId, 'bench_press');
      await tearDownApp(t, c, db);
    },
  );

  testWidgets('cambio "Siempre" actualiza la rutina', (t) async {
    final db = await seededDb(t);
    final id = await _session(t, db);
    final c = await pumpSqwat(t, db, location: Routes.workout(id));
    await settle(t, rounds: 3);
    await t.tap(find.byKey(const Key('swap-pill')));
    await settle(t, rounds: 4);
    await t.tap(find.text('Siempre'));
    await settle(t);
    await t.tap(find.byKey(const Key('swap-bench_press_db')));
    await settle(t, rounds: 5);
    final item = await t.runAsync(
      () => (db.select(db.routineExercises)..where((r) => r.id.equals('r1-0'))).getSingle(),
    );
    expect(item!.exerciseId, 'bench_press_db');
    expect(find.text('PRESS DE BANCA CON MANCUERNAS'), findsOneWidget);
    await tearDownApp(t, c, db);
  });
}
