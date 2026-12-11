import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/app/app.dart';
import 'package:sqwat/core/db/app_database.dart';
import 'package:sqwat/core/widgets/widgets.dart';
import 'package:sqwat/features/library/data/exercise_repository.dart';
import 'package:sqwat/features/onboarding/data/profile_repository.dart';
import 'package:sqwat/features/onboarding/domain/onboarding_draft.dart';
import 'package:sqwat/features/planner/presentation/planner_view.dart';
import 'package:sqwat/features/routines/data/routine_repository.dart';
import 'package:sqwat/features/stats/data/stats_repository.dart';
import 'package:sqwat/features/workout/data/workout_repository.dart';

/// Repositorio FALSO: en tests de widgets no usamos SQLite, sustituimos la
/// dependencia con `overrideWithValue`. Es el poder de la inyección de dependencias.
class FakeProfileRepository implements ProfileRepository {
  FakeProfileRepository({required bool done}) : _done = done;

  bool _done;
  final _ctrl = StreamController<bool>.broadcast();

  @override
  Stream<bool> watchOnboardingDone() async* {
    yield _done;
    yield* _ctrl.stream;
  }

  @override
  Future<void> completeOnboarding([
    OnboardingDraft draft = const OnboardingDraft(),
    bool tutorialDone = true,
  ]) async {
    _done = true;
    _ctrl.add(true);
  }

  @override
  Future<void> setTutorialDone() async {}

  @override
  Future<void> setEquipment(String profile) async {}

  @override
  Stream<AppSettings> watchSettings() => const Stream.empty();

  @override
  Stream<UserProfile> watchProfile() => const Stream.empty();
}

Widget _app({required bool done}) => ProviderScope(
  overrides: [
    profileRepositoryProvider.overrideWithValue(FakeProfileRepository(done: done)),
    exercisesProvider.overrideWithValue(
      AsyncData(
        List.generate(
          40,
          (i) => Exercise(
            id: '$i',
            nameEs: 'E$i',
            nameEn: 'E$i',
            slug: 'e$i',
            type: 'aislado',
            logType: 'peso_reps',
            equipmentJson: const [],
            difficulty: 1,
            isCustom: false,
            isFavorite: false,
            contentVersion: 1,
            rank: 3,
          ),
        ),
      ),
    ),
    routineSummariesProvider.overrideWithValue(const AsyncData([])),
    templatesProvider.overrideWithValue(const AsyncData([])),
    weekPlanProvider.overrideWithValue(const AsyncData([])),
    activeSessionProvider.overrideWithValue(const AsyncData(null)),
    statsProvider.overrideWithValue(const AsyncLoading()),
  ],
  child: const SqwatApp(),
);

void main() {
  testWidgets('sin onboarding: la guarda lleva a Bienvenida y al terminar va a Hoy', (t) async {
    await t.pumpWidget(_app(done: false));
    await t.pumpAndSettle();
    expect(find.text('REGISTRA.\nSUPERA.\nREPITE.'), findsOneWidget);
    expect(find.byType(SqNavBar), findsNothing);

    // "Saltar" guarda valores por defecto y la guarda nos manda a Hoy.
    await t.tap(find.text('SALTAR'));
    await t.pumpAndSettle();
    await t.tap(find.byKey(const Key('tut-skip')));
    await t.pumpAndSettle();
    expect(find.byType(SqNavBar), findsOneWidget);
    expect(find.text('ENTRENO LIBRE'), findsWidgets);

    await t.tap(find.text('Entrenos'));
    await t.pumpAndSettle();
    // Entrenos abre en "Mi semana" (F03-06).
    expect(find.byType(PlannerView), findsOneWidget);
  });

  testWidgets('con onboarding hecho arranca directo en Hoy', (t) async {
    await t.pumpWidget(_app(done: true));
    await t.pumpAndSettle();
    expect(find.byType(SqNavBar), findsOneWidget);
    expect(find.text('REGISTRA.\nSUPERA.\nREPITE.'), findsNothing);
  });
}
