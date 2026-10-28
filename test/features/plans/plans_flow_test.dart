import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/app/router.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/test_db.dart';

void main() {
  testWidgets('Mi semana → Planes → detalle → EMPEZAR PLAN → plan activo', (t) async {
    final db = await seededDb(t);
    final c = await pumpSqwat(t, db, location: Routes.workouts, now: DateTime(2026, 10, 29, 10));

    // Entrenos abre en "Mi semana" (F03-06) y abajo está el acceso a Planes.
    await t.scrollUntilVisible(
      find.byKey(const Key('plans-tile')),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    await t.tap(find.byKey(const Key('plans-tile')));
    await settle(t);
    expect(textCi('PLANES'), findsOneWidget);
    expect(textCi('POPULAR'), findsOneWidget);

    await t.tap(find.byKey(const Key('plan-upper_lower_4')));
    await settle(t);
    expect(textCi('8 semanas · 4 días'), findsOneWidget);
    expect(textCi('+2,5 kg si completas todas las reps.'), findsOneWidget);

    await t.tap(find.byKey(const Key('plan-start')));
    await settle(t, rounds: 6);
    expect(textCi('SEMANA 1/8'), findsOneWidget);
    expect(textCi('EMPEZAR JUEVES'), findsOneWidget);
    final days = await t.runAsync(() => db.select(db.weekPlanDays).get());
    expect(days!.where((d) => d.routineId != null).map((d) => d.weekday), [1, 2, 4, 5]);

    await tearDownApp(t, c, db);
  });
}
