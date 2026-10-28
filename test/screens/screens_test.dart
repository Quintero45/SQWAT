@Tags(['screens'])
library;

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/app/app.dart';
import 'package:sqwat/app/router.dart';
import 'package:sqwat/core/db/app_database.dart';
import 'package:sqwat/features/routines/data/routine_repository.dart';
import 'package:sqwat/features/workout/data/workout_repository.dart';

import '../helpers/app_harness.dart';
import '../helpers/test_db.dart';

/// Capturas de pantallas completas a 390×844 para comparar con Figma.
/// Regenerar: flutter test test/screens --update-goldens --tags screens
void main() {
  final skip = !Platform.environment.containsKey('SQWAT_SHOTS');
  Future<void> shot(
    WidgetTester t,
    String name,
    String? location0, {
    bool onboarded = true,
    bool withTemplate = false,
    Future<void> Function(WidgetTester t)? act,
    Future<String> Function(AppDatabase db)? before,
    Size size = const Size(390, 844),
  }) async {
    var location = location0;
    final db = await seededDb(t, onboarded: onboarded);
    if (before != null) await t.runAsync(() async => location = await before(db));
    if (withTemplate) {
      // Antes de montar la app: con la UI viva, runAsync + transacción se cuelga.
      await t.runAsync(() async {
        final tpl = (await db.routinesDao.allTemplates()).first;
        await RoutineRepository(db).createFromTemplate(tpl.id);
      });
    }
    final c = await pumpSqwat(t, db, size: size);
    final go = location;
    if (go != null) {
      c.read(routerProvider).go(go);
      await settle(t);
    }
    if (act != null) await act(t);
    await settle(t);
    await expectLater(find.byType(MaterialApp), matchesGoldenFile('goldens/$name.png'));
    await tearDownApp(t, c, db);
  }

  testWidgets('F01-02 bienvenida', skip: skip, (t) => shot(t, 'F01-02', null, onboarded: false));
  testWidgets('F01-03 objetivo', skip: skip, (t) async {
    await shot(
      t,
      'F01-03',
      null,
      onboarded: false,
      act: (t) async {
        await t.tap(textCi('EMPEZAR'));
        await settle(t);
      },
    );
  });
  testWidgets('F02-01 hoy', skip: skip, (t) => shot(t, 'F02-01', Routes.today, withTemplate: true));
  testWidgets('F03-01 vacio', skip: skip, (t) async {
    await shot(t, 'F03-01', Routes.workouts, act: (t) => openWorkoutsSection(t, 'Rutinas'));
  });
  testWidgets('F03-02 lista', skip: skip, (t) async {
    await shot(
      t,
      'F03-02',
      Routes.workouts,
      withTemplate: true,
      act: (t) => openWorkoutsSection(t, 'Rutinas'),
    );
  });
  testWidgets('F03-05 plantillas', skip: skip, (t) async {
    await shot(t, 'F03-05', Routes.workouts, act: (t) => openWorkoutsSection(t, 'Plantillas'));
  });
  testWidgets('F03-06 semana', skip: skip, (t) async {
    await shot(
      t,
      'F03-06',
      Routes.workouts,
      withTemplate: true,
      act: (t) => openWorkoutsSection(t, 'Semana'),
    );
  });
  testWidgets('F03-08 constructor', skip: skip, (t) => shot(t, 'F03-08', Routes.newRoutine));
  testWidgets('F05-01 biblioteca', skip: skip, (t) async {
    await shot(t, 'F05-01', Routes.workouts, act: (t) => openWorkoutsSection(t, 'Biblioteca'));
  });
  testWidgets(
    'F05-05 sentadilla',
    skip: skip,
    (t) => shot(t, 'F05-05', Routes.exercise('squat_back')),
  );
  Future<void> Function(WidgetTester) tab(int i, {bool demo = false}) => (t) async {
    await t.tap(find.byKey(Key('tab-$i')));
    await settle(t);
    if (demo) {
      await t.tap(find.byKey(const Key('demo-play')));
      await t.tap(find.byKey(const Key('demo-thumb-2')));
    }
    await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 200)));
    await settle(t);
  };
  for (final (n, id, base) in const [('05', 'squat_back', 5), ('10', 'bench_press', 10)]) {
    for (final (k, demo) in const [(1, true), (2, false), (3, false)]) {
      final f = 'F05-${(base + k).toString().padLeft(2, '0')}';
      testWidgets('$f ficha $id tab $k', skip: skip, (t) {
        return shot(t, f, Routes.exercise(id), act: tab(k, demo: demo));
      });
    }
    if (n == '10') {
      testWidgets(
        'F05-10 press resumen',
        skip: skip,
        (t) => shot(t, 'F05-10', Routes.exercise(id)),
      );
    }
  }
  testWidgets('F06-01 progreso', skip: skip, (t) => shot(t, 'F06-01', Routes.progress));
  testWidgets('F08-01 logros', skip: skip, (t) => shot(t, 'F08-01', Routes.achievements));
  testWidgets('F09-01 perfil', skip: skip, (t) => shot(t, 'F09-01', Routes.profile));
  Future<String> session(AppDatabase db, {bool finish = false}) async {
    final w = WorkoutRepository(db, clock: () => DateTime(2026, 10, 20, 18));
    final a = await w.start(null);
    await w.logSet(sessionId: a, exerciseId: 'squat_back', setIndex: 0, kg: 100, reps: 5);
    await w.finish(a);
    final tpl = (await db.routinesDao.allTemplates()).first;
    final r = await RoutineRepository(db).createFromTemplate(tpl.id);
    final w2 = WorkoutRepository(db);
    final b = await w2.start(r.first);
    if (!finish) return Routes.workout(b);
    await w2.logSet(sessionId: b, exerciseId: 'squat_back', setIndex: 0, kg: 105, reps: 5);
    await w2.finish(b);
    return Routes.summary(b);
  }

  testWidgets('F17-01 logger', skip: skip, (t) => shot(t, 'F17-01', null, before: session));
  testWidgets(
    'F17-07 resumen',
    skip: skip,
    (t) => shot(t, 'F17-07', null, before: (db) => session(db, finish: true)),
  );
  testWidgets(
    'F17-07 resumen a 360 dp',
    skip: skip,
    (t) => shot(
      t,
      'F17-07_360',
      null,
      size: const Size(360, 780),
      before: (db) => session(db, finish: true),
    ),
  );
}
