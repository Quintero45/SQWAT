import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/app/router.dart';
import 'package:sqwat/core/db/app_database.dart';
import 'package:sqwat/features/gym/application/gym_settings.dart';
import 'package:sqwat/features/workout/data/workout_repository.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/test_db.dart';

Future<String> _session(WidgetTester t, AppDatabase db) async {
  await t.runAsync(
    () =>
        db.routinesDao.insertRoutineWithItems(RoutinesCompanion.insert(id: 'r1', name: 'Pierna'), [
          RoutineExercisesCompanion.insert(
            id: 'r1-0',
            routineId: 'r1',
            exerciseId: 'squat_back',
            position: 0,
            sets: const Value(4),
            reps: const Value(5),
            weightKg: const Value(100),
          ),
          RoutineExercisesCompanion.insert(
            id: 'r1-1',
            routineId: 'r1',
            exerciseId: 'leg_press',
            position: 1,
            sets: const Value(3),
            reps: const Value(10),
            weightKg: const Value(120),
          ),
        ]),
  );
  late String id;
  await t.runAsync(() async => id = await WorkoutRepository(db).start('r1'));
  return id;
}

String _text(WidgetTester t, String key) => t.widget<Text>(find.byKey(Key(key))).data!;

void main() {
  setUpAll(configureTestSqlite);

  testWidgets('modo gym: entrar desde el logger, +2,5 kg, HECHO → descanso → bloqueo', (t) async {
    final db = await seededDb(t);
    final id = await _session(t, db);
    final c = await pumpSqwat(t, db, location: Routes.workout(id), size: const Size(390, 844));
    await settle(t, rounds: 3);
    await t.tap(find.byKey(const Key('workout-gym')));
    await settle(t, rounds: 4);
    expect(find.text('SERIE 1 DE 4'), findsOneWidget);
    expect(ScreenAwake.on, isTrue); // pantalla encendida por defecto
    expect(_text(t, 'gym-kg-value'), '100');
    await t.tap(find.byKey(const Key('gym-kg-plus')));
    await t.pump();
    expect(_text(t, 'gym-kg-value'), '102,5');
    await t.tap(find.byKey(const Key('gym-reps-minus')));
    await t.pump();
    expect(_text(t, 'gym-reps-value'), '4');
    expect(find.byKey(const Key('gym-plates')), findsOneWidget); // sentadilla = barra

    await t.tap(find.byKey(const Key('gym-done')));
    await settle(t, rounds: 4);
    expect(find.byKey(const Key('gym-rest-clock')), findsOneWidget);
    expect(find.text('SENTADILLA TRASERA · SERIE 1 HECHA'), findsOneWidget);
    // Bloqueo automático: un toque NO salta el descanso.
    expect(find.byKey(const Key('gym-lock-overlay')), findsOneWidget);
    await t.tap(find.byKey(const Key('gym-skip')), warnIfMissed: false);
    await t.pump();
    expect(find.byKey(const Key('gym-rest-clock')), findsOneWidget);
    // Mantener 1 s desbloquea.
    final g = await t.startGesture(t.getCenter(find.byKey(const Key('gym-lock-overlay'))));
    await t.pump(const Duration(milliseconds: 600));
    expect(find.byKey(const Key('gym-lock-overlay')), findsOneWidget);
    for (var i = 0; i < 6; i++) {
      await t.pump(const Duration(milliseconds: 100));
    }
    await g.up();
    await t.pump();
    expect(find.byKey(const Key('gym-lock-overlay')), findsNothing);
    await t.tap(find.byKey(const Key('gym-skip')));
    await settle(t, rounds: 3);
    expect(find.text('SERIE 2 DE 4'), findsOneWidget);

    // Salir apaga la pantalla siempre encendida.
    final nav = t.state<NavigatorState>(find.byType(Navigator).first);
    nav.pop();
    await settle(t, rounds: 3);
    expect(ScreenAwake.on, isFalse);
    await tearDownApp(t, c, db);
  });

  testWidgets('ajustes del modo: zurdo invierte los botones y se guarda', (t) async {
    final db = await seededDb(t);
    final id = await _session(t, db);
    final c = await pumpSqwat(t, db, location: Routes.gym(id), size: const Size(390, 844));
    await settle(t, rounds: 4);
    double x(String k) => t.getCenter(find.byKey(Key(k))).dx;
    expect(x('gym-kg-plus'), greaterThan(x('gym-kg-minus')));
    await t.tap(find.byKey(const Key('gym-settings')));
    await settle(t);
    await t.tap(find.text('Izquierda'));
    await settle(t);
    await t.tap(find.byKey(const Key('gym-opt-lock')));
    await settle(t);
    await t.tap(find.byKey(const Key('gym-ready')));
    await settle(t, rounds: 3);
    expect(x('gym-kg-plus'), lessThan(x('gym-kg-minus')));
    expect(find.text('Mano izquierda'), findsOneWidget);
    final saved = await t.runAsync(() => db.profileDao.getMeta(GymSettingsNotifier.key));
    expect(saved, contains('"left":true'));
    expect(saved, contains('"autoLock":false'));
    await tearDownApp(t, c, db);
  });
}
