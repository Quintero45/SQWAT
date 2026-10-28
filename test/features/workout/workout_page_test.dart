import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/app/router.dart';
import 'package:sqwat/core/db/app_database.dart';
import 'package:sqwat/core/feedback/sq_feedback.dart';
import 'package:sqwat/features/workout/data/workout_repository.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/test_db.dart';

Future<String> _routine(WidgetTester t, AppDatabase db) async {
  await t.runAsync(
    () => db.routinesDao
        .insertRoutineWithItems(RoutinesCompanion.insert(id: 'r1', name: 'Pecho test'), [
          RoutineExercisesCompanion.insert(
            id: 'r1-0',
            routineId: 'r1',
            exerciseId: 'bench_press',
            position: 0,
            sets: const Value(2),
            reps: const Value(8),
            weightKg: const Value(60),
          ),
        ]),
  );
  return 'r1';
}

Finder _startsWith(String s) =>
    find.byWidgetPredicate((w) => w is Text && (w.data ?? '').startsWith(s));

void main() {
  setUpAll(configureTestSqlite);
  setUp(SqFeedback.log.clear);

  testWidgets('Empezar en el detalle abre el logger; ✓, RIR, descanso y resumen', (t) async {
    final db = await seededDb(t);
    await _routine(t, db);
    final c = await pumpSqwat(t, db, location: Routes.routine('r1'));

    await t.tap(find.text('EMPEZAR'));
    await settle(t, rounds: 4);
    expect(find.text('PECHO TEST'), findsNothing); // ya no es el detalle
    expect(_startsWith('EJERCICIO 1 DE 1'), findsOneWidget);
    expect(find.text('SERIE HECHA · 60 × 8'), findsOneWidget);

    // ✓ en 1 toque: guarda, pide RIR y arranca el descanso.
    await t.tap(find.text('SERIE HECHA · 60 × 8'));
    await settle(t, rounds: 4);
    expect(find.text('¿CUÁNTAS TE QUEDABAN? (RIR)'), findsOneWidget);
    expect(find.text('DESCANSO'), findsOneWidget);
    expect(SqFeedback.log, contains('sound:setDone'));

    await t.tap(find.byKey(const Key('rir-2')));
    await settle(t, rounds: 3);
    expect(find.text('RIR 2'), findsOneWidget);

    // SALTAR el descanso.
    await t.tap(find.text('SALTAR'));
    await t.pump();
    expect(find.text('DESCANSO'), findsNothing);

    await t.tap(find.text('SERIE HECHA · 60 × 8'));
    await settle(t, rounds: 4);
    expect(find.text('TERMINAR ENTRENO'), findsOneWidget);
    await t.tap(find.text('TERMINAR ENTRENO'));
    await settle(t, rounds: 6);
    expect(find.text('SESIÓN\nCOMPLETA.'), findsOneWidget);

    // F08-03: el primer entreno desbloquea PRIMERA SESIÓN (una sola vez).
    await t.pump(const Duration(seconds: 1));
    await settle(t, rounds: 6);
    expect(find.text('LOGRO DESBLOQUEADO'), findsOneWidget);
    // Puede haber varios a la vez (p. ej. PRIMER PR): se muestran en cola.
    var sawFirst = false;
    for (var i = 0; i < 5 && find.text('Seguir').evaluate().isNotEmpty; i++) {
      sawFirst |= find.text('PRIMERA SESIÓN').evaluate().isNotEmpty;
      await t.tap(find.text('Seguir').last);
      await settle(t, rounds: 4);
    }
    expect(sawFirst, isTrue);
    expect(find.text('LOGRO DESBLOQUEADO'), findsNothing);

    late Session? active;
    await t.runAsync(() async => active = await c.read(workoutRepositoryProvider).activeSession());
    expect(active, isNull);
    await tearDownApp(t, c, db);
  });

  testWidgets('tocar el número de serie cambia el tipo (C = calentamiento)', (t) async {
    final db = await seededDb(t);
    await _routine(t, db);
    late String id;
    await t.runAsync(() async => id = await WorkoutRepository(db).start('r1'));
    final c = await pumpSqwat(t, db, location: Routes.workout(id));
    await settle(t, rounds: 3);

    await t.tap(find.byKey(const Key('set-type-0')));
    await settle(t);
    expect(find.text('Calentamiento'), findsOneWidget);
    await t.tap(find.text('Calentamiento'));
    await settle(t, rounds: 3);
    expect(find.text('C'), findsOneWidget);
    await tearDownApp(t, c, db);
  });
}
