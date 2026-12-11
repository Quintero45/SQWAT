import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/app/router.dart';
import 'package:sqwat/features/stats/data/muscle_volume.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/muscle_seed.dart';
import '../../helpers/test_db.dart';

void main() {
  test('MuscleWeek: colores y músculo rezagado', () {
    const w = MuscleWeek({'pecho': 14, 'hombros': 8, 'isquios': 3, 'biceps': 2});
    expect(w.roles, {'pecho': 'primary', 'hombros': 'secondary'});
    expect(w.sorted.first.key, 'pecho');
    expect(w.lagging, 'isquios'); // bíceps no es grande; dorsales sin tocar no cuenta
    expect(const MuscleWeek({}).lagging, isNull);
  });

  test('weekStart es lunes', () {
    expect(weekStart(DateTime(2026, 10, 29, 10)), DateTime(2026, 10, 26));
    expect(weekStart(DateTime(2026, 10, 26)), DateTime(2026, 10, 26));
  });

  setUpAll(configureTestSqlite);

  testWidgets('series por músculo: semana actual, pasada y sin calentamientos', (t) async {
    final db = await seededDb(t);
    await t.runAsync(() => seedMuscleWeek(db));
    final repo = MuscleVolumeRepository(db);
    final now = await t.runAsync(() => repo.week(DateTime(2026, 10, 26)));
    expect(now!.sets['pecho'], 14);
    expect(now.sets['dorsales'], 11);
    expect(now.sets['isquios'], 3);
    final prev = await t.runAsync(() => repo.week(DateTime(2026, 10, 19)));
    expect(prev!.sets['pecho'], 7);

    final c = await pumpSqwat(t, db, location: Routes.muscleSets, now: DateTime(2026, 10, 29, 10));
    await settle(t, rounds: 4);
    expect(find.byKey(const Key('mbar-pecho')), findsOneWidget);
    expect(find.text('14'), findsOneWidget);
    await t.tap(find.text('Semana pasada'));
    await settle(t, rounds: 4);
    expect(find.text('7'), findsOneWidget);
    await tearDownApp(t, c, db);
  });

  testWidgets('Hoy muestra la tarjeta y el aviso de isquios', (t) async {
    final db = await seededDb(t);
    await t.runAsync(() => seedMuscleWeek(db));
    final c = await pumpSqwat(t, db, location: Routes.today, now: DateTime(2026, 10, 29, 10));
    await settle(t, rounds: 4);
    await t.scrollUntilVisible(
      find.byKey(const Key('today-muscles')),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await settle(t, rounds: 2);
    expect(find.byKey(const Key('today-muscles')), findsOneWidget);
    expect(find.textContaining('bajo esta semana'), findsOneWidget);
    await t.tap(find.byKey(const Key('today-muscles')));
    await settle(t, rounds: 4);
    expect(find.text('Series por músculo'), findsOneWidget);
    await tearDownApp(t, c, db);
  });
}
