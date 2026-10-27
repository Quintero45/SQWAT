import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/profile_repository.dart';

/// Estado del onboarding: null = cargando, false = pendiente, true = hecho.
///
/// Escucha el perfil en la BD (stream), así que sobrevive a cerrar la app.
/// El router observa este provider para decidir si mostrar la bienvenida.
class OnboardingController extends Notifier<bool?> {
  @override
  bool? build() {
    final sub = ref.watch(profileRepositoryProvider).watchOnboardingDone().listen((done) {
      state = done;
    });
    ref.onDispose(sub.cancel);
    return null;
  }

  Future<void> complete() => ref.read(profileRepositoryProvider).completeOnboarding();
}

final onboardingControllerProvider = NotifierProvider<OnboardingController, bool?>(
  OnboardingController.new,
);
