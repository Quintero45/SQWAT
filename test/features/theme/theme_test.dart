import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/app/router.dart';
import 'package:sqwat/app/theme/sqwat_theme.dart';
import 'package:sqwat/features/theme/data/theme_prefs.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/test_db.dart';

void main() {
  test('preferencias: claro, acento y seguir al sistema', () {
    const p = ThemePrefs(light: true, accent: SqAccent.sky);
    expect(p.isLight(Brightness.dark), isTrue);
    expect(p.theme(Brightness.dark).extension<SqwatColors>()!.accent, SqPalette.sky500);
    const s = ThemePrefs(followSystem: true);
    expect(s.isLight(Brightness.light), isTrue);
    expect(s.isLight(Brightness.dark), isFalse);
    expect(SqwatColors.light.isLight, isTrue);
    expect(SqwatColors.dark.isLight, isFalse);
  });

  testWidgets('F09-02: cambiar a claro y acento se guarda y aplica', (t) async {
    final db = await seededDb(t);
    final c = await pumpSqwat(t, db, location: Routes.theme);
    await settle(t);
    Color bg() => Theme.of(t.element(find.byKey(const Key('theme-light')))).scaffoldBackgroundColor;
    expect(bg(), SqPalette.ink950);
    await t.tap(find.byKey(const Key('theme-light')));
    await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
    await settle(t);
    expect(bg(), SqPalette.bone50);
    await t.tap(find.byKey(const Key('accent-ember')));
    await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
    await settle(t);
    final prefs = await t.runAsync(() => c.read(themePrefsProvider.future));
    expect(prefs!.light, isTrue);
    expect(prefs.accent, SqAccent.ember);
    await tearDownApp(t, c, db);
  });
}
