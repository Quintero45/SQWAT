import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/app/router.dart';
import 'package:sqwat/features/body/data/body_repository.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/test_db.dart';

void main() {
  testWidgets('peso: registrar con el + y ver media; medidas: registrar', (t) async {
    final db = await seededDb(t);
    await t.runAsync(() async {
      final r = BodyRepository(db);
      await r.addWeight(DateTime(2026, 10, 20), 82.6);
    });
    final c = await pumpSqwat(t, db, location: Routes.body(), now: DateTime(2026, 10, 27, 9));
    expect(textCi('PESO'), findsWidgets);
    expect(textCi('82,6 kg'), findsWidgets);

    await t.tap(find.byKey(const Key('add-weight')));
    await settle(t);
    expect(textCi('Tu peso de hoy'), findsOneWidget);
    await t.tap(find.byKey(const Key('save-weight')));
    await settle(t, rounds: 4);
    expect(find.text('Hoy'), findsNWidgets(2));

    late List<double> kgs;
    await t.runAsync(
      () async => kgs = (await BodyRepository(db).watchWeights().first).map((w) => w.kg).toList(),
    );
    expect(kgs, [82.6, 82.6]);

    await t.tap(textCi('Medidas'));
    await settle(t);
    expect(textCi('CINTURA'), findsOneWidget);
    await t.tap(find.byKey(const Key('log-measures')));
    await settle(t);
    await t.tap(find.byKey(const Key('save-measures')));
    await settle(t, rounds: 4);
    expect(textCi('85 cm'), findsOneWidget);
    expect(textCi('Última medición: 27 oct · cada 2 semanas'), findsOneWidget);
    await tearDownApp(t, c, db);
  });
}
