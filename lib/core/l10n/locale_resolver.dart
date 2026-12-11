import 'dart:ui' show Locale, PlatformDispatcher;

import '../../l10n/gen/app_localizations.dart';

/// Idioma del dispositivo. Por defecto, el real del sistema. Los tests lo sustituyen
/// para fijar el español (flutter_test usa en_US y, si no, la UI saldría en inglés).
Locale Function() deviceLocale = () => PlatformDispatcher.instance.locale;

/// Resuelve el idioma de la app a partir del idioma del teléfono, con español
/// como respaldo si el idioma del sistema no está soportado.
Locale resolveAppLocale(Locale? deviceLocale, Iterable<Locale> supportedLocales) {
  if (deviceLocale != null) {
    for (final s in supportedLocales) {
      if (s.languageCode == deviceLocale.languageCode) return s;
    }
  }
  return const Locale('es');
}

Locale _activeLocale() =>
    resolveAppLocale(deviceLocale(), AppLocalizations.supportedLocales);

/// Devuelve [AppLocalizations] para el idioma actual del sistema (fuera del
/// árbol de widgets: notificaciones, widgets de inicio, etc.).
AppLocalizations currentAppLocalizations() => lookupAppLocalizations(_activeLocale());

/// `true` si el idioma activo resuelto es inglés.
bool get isEnglishLocale => _activeLocale().languageCode == 'en';

/// Devuelve el nombre en inglés o español según el idioma activo del sistema.
String localizedName(String nameEs, String nameEn) =>
    isEnglishLocale && nameEn.trim().isNotEmpty ? nameEn : nameEs;
