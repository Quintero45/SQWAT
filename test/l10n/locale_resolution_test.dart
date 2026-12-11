import 'dart:convert';
import 'dart:io';
import 'dart:ui' show Locale;

import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/core/l10n/locale_resolver.dart';
import 'package:sqwat/l10n/gen/app_localizations.dart';

void main() {
  const supported = AppLocalizations.supportedLocales;

  group('resolveAppLocale', () {
    test('idioma del teléfono inglés → inglés', () {
      expect(resolveAppLocale(const Locale('en', 'US'), supported), const Locale('en'));
    });

    test('idioma del teléfono español → español', () {
      expect(resolveAppLocale(const Locale('es', 'MX'), supported), const Locale('es'));
    });

    test('idioma no soportado → español como respaldo', () {
      expect(resolveAppLocale(const Locale('fr'), supported), const Locale('es'));
    });

    test('sin idioma del sistema → español', () {
      expect(resolveAppLocale(null, supported), const Locale('es'));
    });
  });

  group('nombres de ejercicio según idioma', () {
    final original = deviceLocale;
    tearDown(() => deviceLocale = original);

    test('en inglés usa nameEn', () {
      deviceLocale = () => const Locale('en');
      expect(localizedName('Sentadilla trasera', 'Back squat'), 'Back squat');
    });

    test('en español usa nameEs', () {
      deviceLocale = () => const Locale('es');
      expect(localizedName('Sentadilla trasera', 'Back squat'), 'Sentadilla trasera');
    });

    test('si nameEn está vacío cae a nameEs', () {
      deviceLocale = () => const Locale('en');
      expect(localizedName('Mi ejercicio', ''), 'Mi ejercicio');
    });
  });

  test('app_en.arb tiene las mismas claves y placeholders que app_es.arb', () {
    final es = jsonDecode(File('l10n/app_es.arb').readAsStringSync()) as Map<String, dynamic>;
    final en = jsonDecode(File('l10n/app_en.arb').readAsStringSync()) as Map<String, dynamic>;
    final esKeys = es.keys.where((k) => !k.startsWith('@')).toSet();
    final enKeys = en.keys.where((k) => !k.startsWith('@')).toSet();
    expect(enKeys, esKeys);

    final placeholders = RegExp(r'\{(\w+)[,}]');
    for (final k in esKeys) {
      final esP = placeholders.allMatches(es[k] as String).map((m) => m[1]).toSet();
      final enP = placeholders.allMatches(en[k] as String).map((m) => m[1]).toSet();
      expect(enP, esP, reason: 'placeholders de $k');
    }
  });
}
