// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'SQWAT';

  @override
  String get tagline => 'Baja hondo, sube fuerte.';

  @override
  String get welcomeTagline => 'Registra. Supera. Repite.';

  @override
  String get tabToday => 'Hoy';

  @override
  String get tabWorkouts => 'Entrenos';

  @override
  String get tabProgress => 'Progreso';

  @override
  String get tabAchievements => 'Logros';

  @override
  String get tabProfile => 'Perfil';

  @override
  String get startSet => 'EMPEZAR SERIE';

  @override
  String get start => 'EMPEZAR';

  @override
  String get skip => 'Saltar';

  @override
  String get onboardingTitle => 'BIENVENIDO A SQWAT';

  @override
  String get onboardingFinish => 'EMPEZAR';

  @override
  String get placeholderSoon =>
      'Esta pantalla llega en el próximo bloque de la fase 1.';

  @override
  String exercisesLoaded(int count) {
    return '$count ejercicios en tu biblioteca';
  }

  @override
  String get emptyRoutinesTitle => 'AÚN NO HAY RUTINAS';

  @override
  String get emptyRoutinesBody => 'Crea tu primera rutina o usa una plantilla.';

  @override
  String get createRoutine => 'CREAR RUTINA';
}
