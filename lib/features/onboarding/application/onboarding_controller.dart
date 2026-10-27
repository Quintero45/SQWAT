import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Estado del onboarding: null = cargando, false = pendiente, true = hecho.
///
/// Versión 1.5: vive en memoria. En 1.8 se conecta al repositorio de perfil
/// para que sobreviva a cerrar la app.
class OnboardingController extends Notifier<bool?> {
  @override
  bool? build() => false;

  Future<void> complete() async => state = true;
}

final onboardingControllerProvider = NotifierProvider<OnboardingController, bool?>(
  OnboardingController.new,
);
