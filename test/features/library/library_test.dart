import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/app/router.dart';
import 'package:sqwat/core/db/app_database.dart';
import 'package:sqwat/features/library/presentation/exercise_sheet_widgets.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/test_db.dart';

void main() {
  testWidgets('busca sin tildes y filtra por músculo', (t) async {
    final db = await seededDb(t);
    final c = await pumpSqwat(t, db, location: Routes.workouts);
    await openWorkoutsSection(t, 'Biblioteca');

    expect(textCi('60 ejercicios'), findsOneWidget);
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
    expect(n, 61);
    await tearDownApp(t, c, db);
  });

  // Tres fichas completas, una por tiempo (plancha: las "reps" son segundos).
  for (final (id, name, step, muscle) in const [
    ('squat_back', 'Sentadilla trasera', 'trapecios', 'Cuádriceps'),
    ('bench_press', 'Press de banca', 'Acuéstate', 'Pecho'),
    ('plank', 'Plancha', 'antebrazos', 'Abdomen'),
  ]) {
    testWidgets('ficha de $name: Resumen, Demo, Técnica y Músculos', (t) async {
      final db = await seededDb(t);
      final c = await pumpSqwat(t, db, location: Routes.exercise(id));
      expect(textCi(name), findsWidgets);
      expect(textCi('Qué es'), findsOneWidget);
      expect(textCi('Beneficios'), findsOneWidget);
      if (id == 'plank') expect(textCi('Por tiempo'), findsOneWidget);

      // Demo: 4 fotogramas, pausa/play, velocidad y salto a un fotograma.
      await t.tap(find.byKey(const Key('tab-1')));
      await settle(t);
      expect(find.byKey(const Key('demo-thumb-3')), findsOneWidget);
      await t.tap(find.byKey(const Key('demo-play'))); // pausa
      await t.pump();
      await t.tap(find.byKey(const Key('demo-thumb-2')));
      await t.pump();
      expect(textCi('PASO 3 DE 4'), findsOneWidget);
      final st = t.state<DemoViewerState>(find.byType(DemoViewer));
      expect(st.playing, isFalse);
      await t.tap(find.byKey(const Key('demo-speed-2×')));
      await t.tap(find.byKey(const Key('demo-play'))); // play a 2×
      await t.pump(const Duration(milliseconds: 460));
      expect(st.index, 3);
      await t.pump(const Duration(milliseconds: 460));
      expect(st.index, 0, reason: 'el bucle vuelve al primer fotograma');
      await t.tap(find.byKey(const Key('demo-play')));
      await t.pump();

      await t.tap(find.byKey(const Key('tab-2')));
      await settle(t);
      expect(textCi('Cómo hacerlo'), findsOneWidget);
      expect(find.textContaining(step), findsWidgets);
      expect(textCi('Lo que no debes hacer'), findsOneWidget);
      expect(find.byType(MistakeCard), findsAtLeastNWidgets(2));
      expect(find.textContaining('Por qué:'), findsWidgets);

      await t.tap(find.byKey(const Key('tab-3')));
      await settle(t);
      await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 100)));
      await t.pump();
      expect(find.byType(BodyMap), findsOneWidget);
      expect(textCi(muscle), findsWidgets);
      expect(find.textContaining('%'), findsWidgets);
      await tearDownApp(t, c, db);
    });
  }

  test('el mapa colorea relleno y trazo de cada músculo según su rol', () {
    const svg =
        '<g id="m_pecho" data-muscle="pecho" fill="#22342A" stroke="#22342A" stroke-width="0">'
        '<g id="m_biceps" data-muscle="biceps" fill="#22342A" stroke="#22342A">'
        '<g id="m_abdomen" data-muscle="abdomen" fill="#22342A" stroke="#22342A">';
    final out = BodyMap.recolor(svg, {'pecho': 'primary', 'biceps': 'secondary'});
    expect(out, contains('id="m_pecho" data-muscle="pecho" fill="#C6FF3D" stroke="#C6FF3D"'));
    expect(out, contains('fill="#4FB884" stroke="#4FB884"'));
    expect(out, contains('id="m_abdomen" data-muscle="abdomen" fill="#22342A" stroke="#22342A"'));
  });

  testWidgets('ejercicio personalizado sin guía muestra el estado vacío', (t) async {
    final db = await seededDb(t);
    await t.runAsync(
      () => db.exercisesDao.insertCustom(
        ExercisesCompanion.insert(
          id: 'mio',
          nameEs: 'Mi ejercicio',
          nameEn: 'Mine',
          slug: 'mi ejercicio',
          type: 'aislado',
          isCustom: const Value(true),
        ),
      ),
    );
    final c = await pumpSqwat(t, db, location: Routes.exercise('mio'));
    await t.tap(find.byKey(const Key('tab-2')));
    await settle(t);
    expect(textCi('Este ejercicio aún no tiene guía'), findsOneWidget);
    await tearDownApp(t, c, db);
  });
}
