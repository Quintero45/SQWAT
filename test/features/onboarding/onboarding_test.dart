import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/features/onboarding/domain/onboarding_draft.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/test_db.dart';

void main() {
  group('OnboardingDraft.defaults', () {
    test('fuerza + principiante → 3×5, 180 s', () {
      final d = const OnboardingDraft(goal: 'fuerza').defaults;
      expect((d.sets, d.reps, d.restSec), (3, 5, 180));
    });
    test('músculo + intermedio → 4×10, 90 s', () {
      final d = const OnboardingDraft(goal: 'musculo', level: 'intermedio').defaults;
      expect((d.sets, d.reps, d.restSec), (4, 10, 90));
    });
    test('grasa + avanzado → 4×12, 60 s', () {
      final d = const OnboardingDraft(goal: 'grasa', level: 'avanzado').defaults;
      expect((d.sets, d.reps, d.restSec), (4, 12, 60));
    });
  });

  testWidgets('recorre los 6 pasos, guarda todo y entra a Hoy', (t) async {
    final db = await seededDb(t, onboarded: false);
    final c = await pumpSqwat(t, db);

    expect(find.text('EMPEZAR'), findsOneWidget);
    await t.tap(find.text('EMPEZAR'));
    await settle(t);

    // F18-01: perfil rápido (todo opcional).
    await t.tap(find.text('SIGUIENTE'));
    await settle(t);

    expect(find.text('¿A QUÉ\nVIENES?'), findsOneWidget);
    await t.tap(find.text('GANAR FUERZA'));
    await t.pump();
    await t.tap(find.text('SIGUIENTE'));
    await settle(t);

    expect(find.text('¿CUÁNTO\nLLEVAS?'), findsOneWidget);
    await t.tap(find.text('INTERMEDIO'));
    await t.tap(find.text('4'));
    await t.pump();
    await t.tap(find.text('LISTO, A ENTRENAR'));
    await settle(t);

    // Fase 7C: dónde entrenas → en casa.
    expect(find.text('¿DÓNDE\nENTRENAS?'), findsOneWidget);
    await t.tap(find.byKey(const Key('equip-casa')));
    await t.pump();
    await t.tap(find.text('SIGUIENTE'));
    await settle(t);

    // F18-03: molestias → marcamos rodilla desde los chips.
    await t.tap(find.text('SIGUIENTE'));
    await settle(t);

    expect(find.text('¿CÓMO TE\nLLAMAMOS?'), findsOneWidget);
    await t.enterText(find.byKey(const Key('onboarding-name')), '  Miller ');
    await t.tap(find.text('LB'));
    await t.pump();
    await t.tap(find.text('SIGUIENTE'));
    await settle(t);

    // F01-06: permiso de notificaciones (en tests es un no-op).
    expect(find.text('ACTIVAR RECORDATORIOS'), findsOneWidget);
    await t.tap(find.text('Ahora no'));
    await settle(t);

    // F19: tutorial dentro del onboarding; saltarlo termina.
    expect(find.byKey(const Key('tut-skip')), findsOneWidget);
    await t.tap(find.byKey(const Key('tut-skip')));
    await settle(t, rounds: 4);

    late final ({
      String? name,
      String goal,
      String? level,
      int? days,
      String units,
      bool done,
      String equipment,
    })
    p;
    late final ({int sets, int reps, int rest}) s;
    await t.runAsync(() async {
      final pr = await db.profileDao.getProfile();
      p = (
        name: pr.name,
        goal: pr.goal,
        level: pr.level,
        days: pr.daysPerWeek,
        units: pr.units,
        done: pr.onboardingDone,
        equipment: pr.equipmentProfile,
      );
      final st = await db.profileDao.getSettings();
      s = (sets: st.defaultSets, reps: st.defaultReps, rest: st.defaultRestSec);
    });
    expect(p, (
      name: 'Miller',
      goal: 'fuerza',
      level: 'intermedio',
      days: 4,
      units: 'lb',
      done: true,
      equipment: 'casa',
    ));
    expect(s, (sets: 4, reps: 5, rest: 180));
    expect(find.text('EMPEZAR'), findsNothing);
    await tearDownApp(t, c, db);
  });

  testWidgets('SALTAR guarda valores por defecto y no vuelve a preguntar', (t) async {
    final db = await seededDb(t, onboarded: false);
    final c = await pumpSqwat(t, db);
    await t.tap(find.text('SALTAR'));
    await settle(t);
    await t.tap(find.byKey(const Key('tut-skip')));
    await settle(t, rounds: 4);
    late bool done;
    await t.runAsync(() async => done = (await db.profileDao.getProfile()).onboardingDone);
    expect(done, isTrue);
    expect(find.text('EMPEZAR'), findsNothing);
    await tearDownApp(t, c, db);
  });
}
