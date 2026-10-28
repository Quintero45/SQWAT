import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/app/router.dart';
import 'package:sqwat/core/db/app_database.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/test_db.dart';

void main() {
  testWidgets('constructor: añade 2 ejercicios, reordena, guarda y abre el detalle', (t) async {
    final db = await seededDb(t);
    final c = await pumpSqwat(t, db, location: Routes.newRoutine);

    expect(textCi('GUARDAR RUTINA'), findsOneWidget);
    await t.enterText(find.byKey(const Key('routine-name')), 'Pierna pesada');
    await t.tap(textCi('AÑADIR EJERCICIOS'));
    await settle(t);
    await t.enterText(find.byKey(const Key('picker-search')), 'sentadilla trasera');
    await settle(t);
    await t.tap(textCi('Sentadilla trasera'));
    await t.pump();
    await t.enterText(find.byKey(const Key('picker-search')), 'peso muerto rumano');
    await settle(t);
    await t.tap(textCi('Peso muerto rumano'));
    await t.pump();
    await t.tap(textCi('AÑADIR 2'));
    await settle(t);
    expect(textCi('2 ejercicios · 6 series · ~${_anyMin(t)} min'), findsOneWidget);

    // Arrastre: mantener pulsado el primero y bajarlo debajo del segundo.
    final first = t.getCenter(textCi('Sentadilla trasera'));
    final g = await t.startGesture(first);
    await t.pump(kLongPressTimeout + const Duration(milliseconds: 100));
    await g.moveBy(const Offset(0, 200));
    await t.pump();
    await g.up();
    await t.pumpAndSettle();
    expect(
      t.getTopLeft(textCi('Peso muerto rumano')).dy,
      lessThan(t.getTopLeft(textCi('Sentadilla trasera')).dy),
    );

    // F03-12: ajustes avanzados del primero (rango 8–12, 75 s, superserie, nota).
    await t.tap(find.byKey(const Key('adv-0')));
    await settle(t);
    expect(textCi('AJUSTES AVANZADOS'), findsOneWidget);
    await t.tap(find.byKey(const Key('range-8')));
    await t.tap(find.byKey(const Key('rest-75')));
    await t.tap(find.byKey(const Key('superset-true')));
    await t.tap(find.byKey(const Key('w-base')));
    await t.enterText(find.byKey(const Key('note-0')), 'pausa abajo');
    await t.pump();

    await t.tap(textCi('GUARDAR RUTINA'));
    await settle(t, rounds: 4);
    // F03-13: resumen con días, series y músculos.
    expect(textCi('MÚSCULOS TRABAJADOS'), findsOneWidget);
    expect(textCi('PIERNA PESADA'), findsOneWidget);
    await t.tap(find.byKey(const Key('sum-day-3')));
    await t.pump();
    await t.tap(find.byKey(const Key('summary-save')));
    await settle(t, rounds: 4);
    expect(textCi('Pierna pesada'), findsWidgets);

    late List<String> order;
    late List<RoutineExercise> rows;
    late List<int> days;
    await t.runAsync(() async {
      final r = (await db.routinesDao.watchSummaries().first).single.routine;
      final items = await db.routinesDao.watchItems(r.id).first;
      order = items.map((i) => i.exercise.id).toList();
      rows = items.map((i) => i.item).toList();
      days = await db.routinesDao.daysUsing(r.id);
    });
    expect(order, ['deadlift_romanian', 'squat_back']);
    expect((rows[0].repMin, rows[0].repMax, rows[0].reps, rows[0].restSec), (8, 12, 12, 75));
    expect(rows[0].supersetGroup, isNotNull);
    expect(rows[1].supersetGroup, rows[0].supersetGroup);
    expect(rows[0].weightKg, 20);
    expect(rows[0].notes, 'pausa abajo');
    expect(days, [3]);
    await tearDownApp(t, c, db);
  });

  testWidgets('plantilla en 1 toque y borrar con DESHACER', (t) async {
    final db = await seededDb(t);
    final c = await pumpSqwat(t, db, location: Routes.workouts);
    await openWorkoutsSection(t, 'Plantillas');
    await t.tap(textCi('Torso / Pierna 4 días'));
    await settle(t, rounds: 4);

    await openWorkoutsSection(t, 'Rutinas');
    expect(textCi('Torso'), findsOneWidget);
    expect(textCi('Pierna'), findsOneWidget);

    await t.drag(textCi('Torso'), const Offset(-500, 0));
    await settle(t, rounds: 3);
    expect(textCi('Torso'), findsNothing);
    expect(textCi('DESHACER'), findsOneWidget);
    await t.pump(const Duration(milliseconds: 800)); // que termine de entrar el aviso
    await t.tap(find.byType(SnackBarAction));
    await settle(t, rounds: 3);
    expect(textCi('Torso'), findsOneWidget);
    await tearDownApp(t, c, db);
  });

  testWidgets('planificador: asigna rutina y descanso a días', (t) async {
    final db = await seededDb(t);
    final c = await pumpSqwat(t, db, location: Routes.workouts);
    await openWorkoutsSection(t, 'Plantillas');
    await t.tap(textCi('Cuerpo completo 3 días'));
    await settle(t, rounds: 4);
    await openWorkoutsSection(t, 'Semana');

    await t.tap(find.byKey(const Key('day-1')));
    await settle(t);
    await t.tap(textCi('Cuerpo completo A').last);
    await settle(t, rounds: 3);
    await t.tap(find.byKey(const Key('day-2')));
    await settle(t);
    await t.tap(textCi('Descanso').last);
    await settle(t, rounds: 3);

    expect(
      find.descendant(of: find.byKey(const Key('day-1')), matching: textCi('Cuerpo completo A')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: find.byKey(const Key('day-2')), matching: textCi('Descanso')),
      findsOneWidget,
    );
    late int assigned;
    await t.runAsync(() async {
      assigned = (await db.routinesDao.weekPlan()).where((d) => d.routineId != null).length;
    });
    expect(assigned, 1);

    // F03-17: borrar una rutina que está en la semana pide confirmación.
    await openWorkoutsSection(t, 'Rutinas');
    await t.drag(textCi('Cuerpo completo A'), const Offset(-500, 0));
    await settle(t);
    expect(textCi('¿Eliminar rutina?'), findsOneWidget);
    await t.tap(textCi('CANCELAR'));
    await settle(t);
    expect(textCi('Cuerpo completo A'), findsOneWidget);
    await tearDownApp(t, c, db);
  });

  testWidgets('menú del día: copiar a otros días (F03-15) y duplicar (F03-14)', (t) async {
    final db = await seededDb(t);
    final c = await pumpSqwat(t, db, location: Routes.workouts, size: const Size(390, 844));
    await openWorkoutsSection(t, 'Plantillas');
    await t.tap(textCi('Cuerpo completo 3 días'));
    await settle(t, rounds: 4);
    await openWorkoutsSection(t, 'Semana');
    await t.tap(find.byKey(const Key('day-1')));
    await settle(t);
    await t.tap(textCi('Cuerpo completo A').last);
    await settle(t, rounds: 3);

    // Día con rutina → menú.
    await t.tap(find.byKey(const Key('day-1')));
    await settle(t);
    expect(textCi('Copiar a otros días'), findsOneWidget);
    await t.tap(find.byKey(const Key('menu-copy')));
    await settle(t, rounds: 3);
    expect(textCi('L ya tienen esta rutina'), findsOneWidget);
    await t.tap(find.byKey(const Key('copy-day-1'))); // fijo: ya la tiene
    await t.tap(find.byKey(const Key('copy-day-6')));
    await settle(t);
    expect(textCi('COPIAR A SÁBADO'), findsOneWidget);
    await t.tap(find.byKey(const Key('copy-day-4')));
    await settle(t);
    expect(textCi('COPIAR A 2 DÍAS'), findsOneWidget);
    await t.tap(find.byKey(const Key('copy-cta')));
    await settle(t, rounds: 3);
    late List<int> days;
    late int routines;
    await t.runAsync(() async {
      days = [
        for (final d in await db.routinesDao.weekPlan())
          if (d.routineId != null) d.weekday,
      ];
    });
    expect(days, [1, 4, 6]);

    await t.tap(find.byKey(const Key('day-4')));
    await settle(t);
    await t.tap(find.byKey(const Key('menu-duplicate')));
    await settle(t, rounds: 3);
    await t.runAsync(() async {
      routines = (await db.routinesDao.activeNames())
          .where((n) => n.startsWith('Cuerpo completo A'))
          .length;
    });
    expect(routines, 2);
    await tearDownApp(t, c, db);
  });
}

String _anyMin(WidgetTester t) {
  final w = t.widgetList<Text>(find.byType(Text)).map((e) => e.data ?? '');
  final m = w.map(RegExp(r'~(\d+) min').firstMatch).whereType<RegExpMatch>().first;
  return m.group(1)!;
}
