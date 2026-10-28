import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/features/splash/splash_overlay.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/test_db.dart';

void main() {
  tearDown(() => SplashOverlay.enabled = false);

  testWidgets('F01-01 se muestra al arrancar y luego deja ver la bienvenida', (t) async {
    SplashOverlay.enabled = true;
    final db = await seededDb(t, onboarded: false);
    final c = await pumpSqwat(t, db, size: const Size(390, 844));
    expect(find.byKey(const Key('splash')), findsOneWidget);
    await t.pump(SplashOverlay.duration);
    await t.pump(SplashOverlay.fade + const Duration(milliseconds: 50));
    await settle(t);
    expect(find.byKey(const Key('splash')), findsNothing);
    expect(textCi('EMPEZAR'), findsOneWidget); // F01-02 = paso 0 del onboarding
    await tearDownApp(t, c, db);
  });

  testWidgets('golden F01-01 (estado final)', (t) async {
    t.view.physicalSize = const Size(390, 844);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    await t.pumpWidget(const MaterialApp(home: SplashView()));
    await t.pumpAndSettle();
    await expectLater(find.byType(SplashView), matchesGoldenFile('goldens/F01-01.png'));
  });
}
