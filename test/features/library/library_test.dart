import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/app/router.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/test_db.dart';

void main() {
  testWidgets('busca sin tildes y filtra por músculo', (t) async {
    final db = await seededDb(t);
    final c = await pumpSqwat(t, db, location: Routes.workouts);
    await openWorkoutsSection(t, 'Biblioteca');

    expect(textCi('40 ejercicios'), findsOneWidget);
    await t.enterText(find.byKey(const Key('library-search')), 'biceps');
    await settle(t);
    expect(textCi('Curl de bíceps con barra'), findsOneWidget);
    expect(textCi('Sentadilla trasera'), findsNothing);

    await t.enterText(find.byKey(const Key('library-search')), 'BULGARA');
    await settle(t);
    expect(textCi('Sentadilla búlgara'), findsOneWidget);

    await t.enterText(find.byKey(const Key('library-search')), '');
    await settle(t);
    await t.tap(textCi('Pecho').first);
    await settle(t);
    expect(textCi('Press de banca'), findsOneWidget);
    expect(textCi('Sentadilla trasera'), findsNothing);
    await tearDownApp(t, c, db);
  });

  testWidgets('sin resultados ofrece crear el ejercicio', (t) async {
    final db = await seededDb(t);
    final c = await pumpSqwat(t, db, location: Routes.workouts);
    await openWorkoutsSection(t, 'Biblioteca');
    await t.enterText(find.byKey(const Key('library-search')), 'Press Landmine');
    await settle(t);
    expect(textCi('Nada con ese nombre'), findsOneWidget);
    await t.tap(textCi('CREAR “Press Landmine”'));
    await settle(t, rounds: 4);
    late int n;
    await t.runAsync(() async => n = await db.exercisesDao.countActive());
    expect(n, 41);
    await tearDownApp(t, c, db);
  });

  testWidgets('ficha de Sentadilla: pestañas, errores y músculos', (t) async {
    final db = await seededDb(t);
    final c = await pumpSqwat(t, db, location: Routes.exercise('squat_back'));
    expect(textCi('Sentadilla trasera'), findsWidgets);
    expect(textCi('Qué es'), findsOneWidget);
    await t.tap(textCi('Técnica y errores'));
    await settle(t);
    expect(textCi('Cómo hacerlo'), findsOneWidget);
    expect(textCi('Lo que no debes hacer'), findsOneWidget);
    await t.tap(textCi('Músculos'));
    await settle(t);
    expect(textCi('Cuádriceps'), findsWidgets);
    expect(textCi('Principales'), findsOneWidget);
    await tearDownApp(t, c, db);
  });

  testWidgets('ejercicio sin guía muestra el estado vacío', (t) async {
    final db = await seededDb(t);
    final c = await pumpSqwat(t, db, location: Routes.exercise('farmer_walk'));
    await t.tap(textCi('Técnica y errores'));
    await settle(t);
    expect(textCi('Este ejercicio aún no tiene guía'), findsOneWidget);
    await tearDownApp(t, c, db);
  });
}
