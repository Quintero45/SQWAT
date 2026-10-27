import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/app/app.dart';
import 'package:sqwat/core/db/app_database.dart';
import 'package:sqwat/core/widgets/widgets.dart';
import 'package:sqwat/features/library/data/exercise_repository.dart';
import 'package:sqwat/features/onboarding/data/profile_repository.dart';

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
  Future<void> completeOnboarding({String? goal, String? level, int? daysPerWeek}) async {
    _done = true;
    _ctrl.add(true);
  }

  @override
  Stream<AppSettings> watchSettings() => const Stream.empty();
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
          ),
        ),
      ),
    ),
  ],
  child: const SqwatApp(),
);

void main() {
  testWidgets('sin onboarding: la guarda lleva a Bienvenida y al terminar va a Hoy', (t) async {
    await t.pumpWidget(_app(done: false));
    await t.pumpAndSettle();
    expect(find.text('BIENVENIDO A SQWAT'), findsOneWidget);
    expect(find.byType(SqNavBar), findsNothing);

    await t.tap(find.text('EMPEZAR'));
    await t.pumpAndSettle();
    expect(find.byType(NavigationDestination), findsNWidgets(5));
    expect(find.text('Baja hondo, sube fuerte.'), findsOneWidget);
    expect(find.text('40 ejercicios en tu biblioteca'), findsOneWidget);

    await t.tap(find.text('Entrenos'));
    await t.pumpAndSettle();
    expect(find.text('AÚN NO HAY RUTINAS'), findsOneWidget);
  });

  testWidgets('con onboarding hecho arranca directo en Hoy', (t) async {
    await t.pumpWidget(_app(done: true));
    await t.pumpAndSettle();
    expect(find.byType(SqNavBar), findsOneWidget);
    expect(find.text('BIENVENIDO A SQWAT'), findsNothing);
  });
}
