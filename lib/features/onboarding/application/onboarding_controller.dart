import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/profile_repository.dart';
import '../domain/onboarding_draft.dart';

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

  /// Guarda las respuestas (o los valores por defecto si el usuario pulsó "Saltar").
  Future<void> complete([OnboardingDraft draft = const OnboardingDraft()]) =>
      ref.read(profileRepositoryProvider).completeOnboarding(draft);
}

final onboardingControllerProvider = NotifierProvider<OnboardingController, bool?>(
  OnboardingController.new,
);

/// Borrador de respuestas mientras se recorren los pasos. autoDispose: al salir
/// del onboarding se libera de memoria.
class OnboardingDraftController extends Notifier<OnboardingDraft> {
  @override
  OnboardingDraft build() => const OnboardingDraft();

  void update(OnboardingDraft Function(OnboardingDraft) f) => state = f(state);
}

final onboardingDraftProvider =
    NotifierProvider.autoDispose<OnboardingDraftController, OnboardingDraft>(
      OnboardingDraftController.new,
    );
