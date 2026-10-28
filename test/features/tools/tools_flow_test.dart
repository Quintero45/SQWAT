import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/app/router.dart';
import 'package:sqwat/core/db/app_database.dart';
import 'package:sqwat/features/workout/data/workout_repository.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/test_db.dart';

void main() {
  setUpAll(configureTestSqlite);

  testWidgets('Herramientas: hub → 1RM con tabla de porcentajes', (t) async {
    final db = await seededDb(t);
    final c = await pumpSqwat(t, db, location: Routes.tools, size: const Size(360, 800));
    await settle(t, rounds: 3);
    expect(find.byKey(const Key('tool-0')), findsOneWidget);
    await t.tap(find.byKey(const Key('tool-0')));
    await settle(t, rounds: 4);
    expect(find.byKey(const Key('onerm-row-80')), findsOneWidget);
    await tearDownApp(t, c, db);
  });

  testWidgets('Discos: 100 kg en barra de 20 se resuelve por lado', (t) async {
    final db = await seededDb(t);
    final c = await pumpSqwat(t, db, location: Routes.toolPlates(100), size: const Size(360, 800));
    await settle(t, rounds: 4);
    expect(find.byKey(const Key('plates-kg')), findsOneWidget);
    expect(find.textContaining('40'), findsWidgets); // 40 kg por lado
    await tearDownApp(t, c, db);
  });

  testWidgets('Calentamiento desde el logger inserta series C antes de las efectivas', (t) async {
    final db = await seededDb(t);
    await t.runAsync(
      () => db.routinesDao
          .insertRoutineWithItems(RoutinesCompanion.insert(id: 'r1', name: 'Pierna'), [
            RoutineExercisesCompanion.insert(
              id: 'r1-0',
              routineId: 'r1',
              exerciseId: 'squat_back',
              position: 0,
              sets: const Value(3),
              reps: const Value(5),
              weightKg: const Value(100),
            ),
          ]),
    );
    late String id;
    await t.runAsync(() async => id = await WorkoutRepository(db).start('r1'));
    final c = await pumpSqwat(t, db, location: Routes.workout(id));
    await settle(t, rounds: 3);
    expect(find.text('C'), findsNothing);
    await t.tap(find.byKey(const Key('workout-menu')));
    await settle(t);
    await t.tap(find.byKey(const Key('menu-warmup')));
    await settle(t, rounds: 4);
    await t.tap(find.byKey(const Key('warmup-add')));
    await settle(t, rounds: 5);
    expect(find.byKey(const Key('warmup-add')), findsNothing);
    expect(find.text('C'), findsWidgets);
    await tearDownApp(t, c, db);
  });
}
