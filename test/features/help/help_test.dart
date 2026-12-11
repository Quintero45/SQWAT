import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/app/app.dart';
import 'package:sqwat/app/router.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/test_db.dart';

void main() {
  testWidgets('ⓘ de KILOS MOVIDOS abre la ayuda y se cierra', (t) async {
    final db = await seededDb(t);
    final c = await pumpSqwat(t, db);
    c.read(routerProvider).go(Routes.today);
    await settle(t);
    final dot = find.byKey(const Key('help-kilos'));
    await t.scrollUntilVisible(dot, 300, scrollable: find.byType(Scrollable).first);
    await t.tap(dot);
    await settle(t);
    expect(find.byKey(const Key('help-sheet')), findsOneWidget);
    await t.tapAt(const Offset(10, 10));
    await settle(t);
    expect(find.byKey(const Key('help-sheet')), findsNothing);
    await tearDownApp(t, c, db);
  });

  testWidgets('el tutorial se puede repetir desde Ajustes y saltar', (t) async {
    final db = await seededDb(t);
    final c = await pumpSqwat(t, db);
    c.read(routerProvider).go(Routes.profile);
    await settle(t);
    final row = find.byKey(const Key('row-tutorial'));
    await t.scrollUntilVisible(row, 200, scrollable: find.byType(Scrollable).first);
    await t.tap(row);
    await settle(t);
    expect(find.byKey(const Key('tut-0')), findsOneWidget);
    await t.tap(find.byKey(const Key('tut-next')));
    await settle(t);
    expect(find.byKey(const Key('tut-1')), findsOneWidget);
    await t.tap(find.byKey(const Key('tut-skip')));
    await settle(t);
    expect(find.byKey(const Key('tut-1')), findsNothing);
    await tearDownApp(t, c, db);
  });
}
