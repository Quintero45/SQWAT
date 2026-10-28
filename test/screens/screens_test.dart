@Tags(['screens'])
library;

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/app/app.dart';
import 'package:sqwat/app/router.dart';
import 'package:sqwat/features/routines/data/routine_repository.dart';

import '../helpers/app_harness.dart';
import '../helpers/test_db.dart';

/// Capturas de pantallas completas a 390×844 para comparar con Figma.
/// Regenerar: flutter test test/screens --update-goldens --tags screens
void main() {
  final skip = !Platform.environment.containsKey('SQWAT_SHOTS');
  Future<void> shot(
    WidgetTester t,
    String name,
    String? location, {
    bool onboarded = true,
    bool withTemplate = false,
    Future<void> Function(WidgetTester t)? act,
  }) async {
    final db = await seededDb(t, onboarded: onboarded);
    final c = await pumpSqwat(t, db, size: const Size(390, 844));
    if (withTemplate) {
      await t.runAsync(() async {
        final tpl = (await db.routinesDao.allTemplates()).first;
        await c.read(routineRepositoryProvider).createFromTemplate(tpl.id);
      });
      await settle(t);
    }
    if (location != null) {
      c.read(routerProvider).go(location);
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
  testWidgets('F06-01 progreso', skip: skip, (t) => shot(t, 'F06-01', Routes.progress));
  testWidgets('F08-01 logros', skip: skip, (t) => shot(t, 'F08-01', Routes.achievements));
  testWidgets('F09-01 perfil', skip: skip, (t) => shot(t, 'F09-01', Routes.profile));
}
