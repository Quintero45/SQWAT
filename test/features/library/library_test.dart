import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/app/router.dart';
import 'package:sqwat/core/db/app_database.dart';
import 'package:sqwat/core/widgets/sq_body.dart';
import 'package:sqwat/features/injuries/presentation/body_map.dart' show BodyGeometry;
import 'package:sqwat/features/library/presentation/exercise_sheet_widgets.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/test_db.dart';

void main() {
  testWidgets('busca sin tildes y filtra por músculo', (t) async {
    final db = await seededDb(t);
    final c = await pumpSqwat(t, db, location: Routes.workouts);
    await openWorkoutsSection(t, 'Biblioteca');

    expect(textCi('364 ejercicios'), findsOneWidget);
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
    // Fase 7A: 364 ejercicios; se acota con texto para que entre en pantalla.
    await t.enterText(find.byKey(const Key('library-search')), 'press de banca');
    await settle(t);
    expect(textCi('Press de banca'), findsOneWidget);
    expect(textCi('Sentadilla trasera'), findsNothing);
    await tearDownApp(t, c, db);
  });

  testWidgets('sin resultados NO ofrece crear (Fase 7A: solo biblioteca SQWAT)', (t) async {
    final db = await seededDb(t);
    final c = await pumpSqwat(t, db, location: Routes.workouts);
    await openWorkoutsSection(t, 'Biblioteca');
    await t.enterText(find.byKey(const Key('library-search')), 'Ejercicio zzz inexistente');
    await settle(t);
    expect(textCi('Nada con ese nombre'), findsOneWidget);
    expect(find.textContaining('CREAR'), findsNothing);
    await tearDownApp(t, c, db);
  });

  // Fase 7A: ficha nueva sin fotogramas → Demo muestra el muñeco, sin huecos ni errores.
  for (final id in const ['hack_squat', 'treadmill_run', 'quad_set']) {
    testWidgets('ficha 7A $id: Demo con muñeco y Técnica sin fotogramas', (t) async {
      final db = await seededDb(t);
      final c = await pumpSqwat(t, db, location: Routes.exercise(id));
      expect(textCi('Qué es'), findsOneWidget);
      await t.tap(find.byKey(const Key('tab-1')));
      await settle(t);
      expect(find.byKey(const Key('tab-demo-body')), findsOneWidget);
      expect(find.byType(BodyMap), findsOneWidget);
      await t.tap(find.byKey(const Key('tab-2')));
      await settle(t);
      expect(t.takeException(), isNull);
      await tearDownApp(t, c, db);
    });
  }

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

  test('muñeco F21-08: principal Volt, secundario verde, resto gris; aductores → cuádriceps', () {
    const svg =
        '<path id="pectoral_d" d="M0" fill="#24382C"/><path id="biceps_i" d="M0" fill="#24382C"/>'
        '<path id="abdominal_d" d="M0" fill="#24382C"/><path id="cuadriceps_d" d="M0" fill="#24382C"/>'
        '<path d="M1" fill="#0C1410" stroke="#3A5444"/>'
        '<circle id="zona_rodilla_d" cx="116" cy="306" r="8" fill="#121D17" stroke="#A9B5AC"/>';
    final fills = BodyMap.fillsOf({
      'pecho': 'primary',
      'biceps': 'secondary',
      'aductores': 'secondary',
    });
    final out = recolorBody(svg, fills: fills, style: SqBodyStyle.grey);
    expect(out, contains('id="pectoral_d" d="M0" fill="#C6FF3D"'));
    expect(out, contains('id="biceps_i" d="M0" fill="#4FB884"'));
    expect(out, contains('id="abdominal_d" d="M0" fill="#3A403C"'));
    expect(out, contains('id="cuadriceps_d" d="M0" fill="#4FB884"'));
    expect(out, contains('fill="#2A2F2C" stroke="#5A625D"'));
    expect(out, isNot(contains('zona_')), reason: 'sin zonas no se dibujan puntos');
    final z = recolorBody(svg, zones: {'rodilla_d'}, selected: {'rodilla_d'});
    expect(z, contains('r="15" fill="#C6FF3D" opacity=".28"'));
  });

  test('los SVG de Fase 6 tienen todas las regiones y zonas que usa la app', () {
    final front = File('assets/body/body_front.svg').readAsStringSync();
    final back = File('assets/body/body_back.svg').readAsStringSync();
    final both = front + back;
    for (final ids in SqBodyAssets.regions.values) {
      for (final id in ids) {
        expect(both, contains('id="${id}_d"'), reason: id);
      }
    }
    final zones = {...SqBodyAssets.zones(front).keys, ...SqBodyAssets.zones(back).keys};
    expect(zones, containsAll(BodyGeometry.zones.keys));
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
