import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/app/app.dart';
import 'package:sqwat/app/router.dart';
import 'package:sqwat/core/feedback/sq_feedback.dart';
import 'package:sqwat/features/workout/data/workout_repository.dart';

import '../helpers/app_harness.dart';
import '../helpers/test_db.dart';

Finder _startsWith(String s) =>
    find.byWidgetPredicate((w) => w is Text && (w.data ?? '').startsWith(s));

/// 1.25 · Flujo completo de la Fase 1 dentro de la app real (BD en memoria):
/// onboarding → crear rutina en 5 toques → entreno (anterior, tipo de serie, RIR) → PR.
void main() {
  setUpAll(configureTestSqlite);
  setUp(SqFeedback.log.clear);

  testWidgets('onboarding → rutina → entreno → PR', (t) async {
    final db = await seededDb(t, onboarded: false);
    // Una sesión anterior de sentadilla para que el logger muestre "Anterior".
    await t.runAsync(() async {
      final w = WorkoutRepository(db, clock: () => DateTime(2026, 10, 20, 18));
      final s = await w.start(null);
      await w.logSet(sessionId: s, exerciseId: 'squat_back', setIndex: 0, kg: 60, reps: 5);
      await w.finish(s);
    });
    final c = await pumpSqwat(t, db);

    // Onboarding con valores por defecto.
    await t.tap(find.text('SALTAR'));
    await settle(t);
    await t.tap(find.byKey(const Key('tut-skip')));
    await settle(t, rounds: 4);
    expect(find.text('EMPEZAR'), findsNothing);

    // Crear rutina: nombre + 5 toques.
    c.read(routerProvider).go(Routes.newRoutine);
    await settle(t);
    await t.enterText(find.byKey(const Key('routine-name')), 'Pierna');
    await t.tap(textCi('AÑADIR EJERCICIOS')); // 1
    await settle(t);
    await t.enterText(find.byKey(const Key('picker-search')), 'sentadilla trasera');
    await settle(t);
    await t.tap(textCi('Sentadilla trasera')); // 2
    await t.pump();
    await t.tap(textCi('AÑADIR 1')); // 3
    await settle(t);
    await t.tap(textCi('GUARDAR RUTINA')); // 4
    await settle(t, rounds: 4);
    await t.tap(textCi('EMPEZAR AHORA')); // 5 (desde el resumen F03-13)
    await settle(t, rounds: 4);
    expect(_startsWith('EJERCICIO 1 DE 1'), findsOneWidget);

    // Anterior visible y sugerencia prellenada.
    expect(_startsWith('Anterior: 60 × 5'), findsWidgets);
    final cta = _startsWith('SERIE HECHA · ');
    expect(cta, findsOneWidget);

    // Tipo de serie: cambiar la 2.ª a "al fallo" no bloquea el ✓ de la 1.ª.
    await t.tap(find.byKey(const Key('set-type-1')));
    await settle(t);
    await t.tap(find.text('Al fallo'));
    await settle(t, rounds: 3);

    // ✓ en 1 toque → PR (supera los 60 kg anteriores), RIR opcional.
    await t.tap(cta);
    await settle(t, rounds: 4);
    expect(find.text('¡RÉCORD!'), findsWidgets);
    expect(SqFeedback.log, contains('sound:pr'));
    await t.tap(find.byKey(const Key('rir-1')));
    await settle(t, rounds: 3);
    expect(find.text('RIR 1'), findsOneWidget);

    late int sets;
    await t.runAsync(() async => sets = (await db.select(db.setLogs).get()).length);
    expect(sets, 2); // la anterior + la nueva
    await t.pump(const Duration(seconds: 6));
    await tearDownApp(t, c, db);
  });
}
