import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/app/app.dart';
import 'package:sqwat/app/router.dart';
import 'package:sqwat/core/db/app_database.dart';
import 'package:sqwat/features/workout/data/workout_repository.dart';
import 'package:sqwat/features/workout/domain/progression.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/progression_seed.dart';
import '../../helpers/test_db.dart';

List<PrevSet> _s(List<int> reps, {double kg = 80, int? rir}) => [
  for (final r in reps) PrevSet(kg: kg, reps: r, rir: rir),
];

void main() {
  group('AutoProgression', () {
    test('todas las reps → sube el paso', () {
      final s = AutoProgression.suggest(
        recent: [
          _s([8, 8, 8]),
        ],
        targetReps: 8,
        step: 2.5,
      );
      expect(s.reason, SuggestReason.addWeight);
      expect(s.kg, 82.5);
    });
    test('RIR 2: sin esfuerzo registrado no sube', () {
      final s = AutoProgression.suggest(
        recent: [
          _s([8, 8, 8]),
        ],
        targetReps: 8,
        step: 2.5,
        rule: ProgressRule.rir2,
      );
      expect(s.reason, SuggestReason.repeat);
      final ok = AutoProgression.suggest(
        recent: [
          _s([8, 8, 8], rir: 2),
        ],
        targetReps: 8,
        step: 2.5,
        rule: ProgressRule.rir2,
      );
      expect(ok.kg, 82.5);
    });
    test('2 fallos seguidos → −10 % (redondeado a 2,5)', () {
      final s = AutoProgression.suggest(
        recent: [
          _s([8, 6, 5]),
          _s([7, 6, 6]),
        ],
        targetReps: 8,
        step: 2.5,
      );
      expect(s.reason, SuggestReason.deload);
      expect(s.kg, 72.5);
      final off = AutoProgression.suggest(
        recent: [
          _s([8, 6, 5]),
          _s([7, 6, 6]),
        ],
        targetReps: 8,
        step: 2.5,
        deload: false,
      );
      expect(off.reason, SuggestReason.repeat);
    });
    test('un solo fallo repite', () {
      final s = AutoProgression.suggest(
        recent: [
          _s([8, 6, 5]),
          _s([8, 8, 8]),
        ],
        targetReps: 8,
        step: 2.5,
      );
      expect(s.reason, SuggestReason.repeat);
      expect(s.kg, 80);
    });
    test('grupo: mancuerna, tren inferior y superior', () {
      expect(AutoProgression.group(equipment: ['mancuerna'], muscle: 'pecho'), LiftGroup.dumbbell);
      expect(AutoProgression.group(equipment: ['barra'], muscle: 'cuadriceps'), LiftGroup.lower);
      expect(AutoProgression.group(equipment: ['barra'], muscle: 'pecho'), LiftGroup.upper);
    });
  });

  setUpAll(configureTestSqlite);

  Future<String> start(WidgetTester t, AppDatabase db, {List<List<int>>? history}) async {
    await t.runAsync(() => history == null ? seedBench(db) : seedBench(db, history: history));
    late String id;
    await t.runAsync(() async => id = await WorkoutRepository(db).start('pe'));
    return id;
  }

  testWidgets('F17-11 aceptar: series a 82,5 y la rutina lo recuerda', (t) async {
    final db = await seededDb(t);
    final id = await start(t, db);
    final c = await pumpSqwat(t, db, location: Routes.workout(id));
    await settle(t, rounds: 4);
    expect(find.text('SUBE A 82,5 KG'), findsOneWidget);
    expect(find.text('Hiciste 3 × 8 con 80 kg'), findsOneWidget);
    expect(find.text('+2,5 kg'), findsNWidgets(3));
    await t.tap(find.byKey(const Key('prog-accept')));
    await settle(t, rounds: 3);
    expect(find.byKey(const Key('progression-card')), findsNothing);
    expect(find.text('SERIE HECHA · 82,5 × 8'), findsOneWidget);
    final item = await t.runAsync(
      () => (db.select(db.routineExercises)..where((r) => r.id.equals('pe-0'))).getSingle(),
    );
    expect(item!.weightKg, 82.5);
    await tearDownApp(t, c, db);
  });

  testWidgets('F17-11 ignorar mantiene 80 kg', (t) async {
    final db = await seededDb(t);
    final id = await start(t, db);
    final c = await pumpSqwat(t, db, location: Routes.workout(id));
    await settle(t, rounds: 4);
    await t.tap(find.byKey(const Key('prog-ignore')));
    await settle(t, rounds: 3);
    expect(find.byKey(const Key('progression-card')), findsNothing);
    expect(find.text('SERIE HECHA · 80 × 8'), findsOneWidget);
    await tearDownApp(t, c, db);
  });

  testWidgets('2 sesiones fallando → BAJA A 72,5 KG', (t) async {
    final db = await seededDb(t);
    final id = await start(
      t,
      db,
      history: [
        [7, 6, 6],
        [8, 6, 5],
      ],
    );
    final c = await pumpSqwat(t, db, location: Routes.workout(id));
    await settle(t, rounds: 4);
    expect(find.text('BAJA A 72,5 KG'), findsOneWidget);
    await tearDownApp(t, c, db);
  });

  testWidgets('F17-12 apagar la progresión quita la tarjeta', (t) async {
    final db = await seededDb(t);
    final id = await start(t, db);
    final c = await pumpSqwat(t, db, location: Routes.progression);
    await settle(t, rounds: 3);
    expect(find.text('Progresión automática'), findsOneWidget);
    await t.tap(find.byKey(const Key('prog-upper-plus')));
    await settle(t);
    expect(find.text('+3 kg'), findsOneWidget);
    await t.tap(find.byKey(const Key('prog-enabled')));
    await settle(t, rounds: 3);
    c.read(routerProvider).go(Routes.workout(id));
    await settle(t, rounds: 4);
    expect(find.byKey(const Key('progression-card')), findsNothing);
    expect(find.text('SERIE HECHA · 80 × 8'), findsOneWidget);
    await tearDownApp(t, c, db);
  });
}
