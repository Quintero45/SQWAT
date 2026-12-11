import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/app/router.dart';
import 'package:sqwat/core/db/app_database.dart';
import 'package:sqwat/features/plans/domain/plan_builder.dart';
import 'package:sqwat/features/plans/domain/plan_models.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/test_db.dart';

/// Fase 7C · F11-10 «Tu plan»: armar, cambiar un ejercicio y empezar.
void main() {
  Future<void> profile(AppDatabase db, WidgetTester t, {String equipment = 'casa'}) => t
      .runAsync(() async {
        await db.profileDao.updateProfile(
          UserProfileTableCompanion(
            goal: const Value('musculo'),
            level: const Value('intermedio'),
            daysPerWeek: const Value(4),
            equipmentProfile: Value(equipment),
          ),
        );
        await db
            .into(db.injuries)
            .insert(InjuriesCompanion.insert(zone: 'rodilla_d', severity: const Value('fuerte')));
      })
      .then((_) {});

  testWidgets('Planes → ARMAR MI PLAN → cambiar ejercicio → EMPEZAR PLAN', (t) async {
    final db = await seededDb(t);
    await profile(db, t);
    final c = await pumpSqwat(t, db, location: Routes.plans, now: DateTime(2026, 10, 29, 10));

    expect(find.byKey(const Key('plans-build')), findsOneWidget);
    await t.tap(find.byKey(const Key('plans-build')));
    await settle(t, rounds: 6);

    expect(textCi('TU PLAN'), findsOneWidget);
    expect(textCi('En casa'), findsOneWidget); // chip de equipo desde el perfil
    expect(textCi('4 por semana'), findsOneWidget);
    expect(textCi('Tu semana · Torso / Pierna'), findsOneWidget);
    expect(find.byKey(const Key('build-caring')), findsOneWidget);
    expect(
      find.byKey(const Key('build-day-3'), skipOffstage: false),
      findsOneWidget,
    ); // 4 filas de día (Figma F23-03)

    // Cada día abre su detalle (F23-06).
    await t.drag(find.byType(ListView).first, const Offset(0, -300)); // sube sobre el botón fijo
    await settle(t);
    await t.tap(find.byKey(const Key('build-day-0')));
    await settle(t, rounds: 4);
    expect(find.byKey(const Key('build-entry-0-0')), findsOneWidget);

    // ⇄ en el primer ejercicio: hoja con alternativas del mismo movimiento.
    final before = t
        .widget<Text>(
          find
              .descendant(of: find.byKey(const Key('build-entry-0-0')), matching: find.byType(Text))
              .at(1),
        )
        .data;
    await t.tap(find.byKey(const Key('build-swap-0-0')));
    await settle(t);
    expect(textCi('CAMBIAR EJERCICIO'), findsOneWidget);
    final alt = find.byWidgetPredicate(
      (w) =>
          w.key is ValueKey<String> && (w.key! as ValueKey<String>).value.startsWith('build-alt-'),
    );
    expect(alt, findsWidgets);
    await t.tap(alt.first);
    await settle(t);
    await t.tap(find.byKey(const Key('build-alt-confirm')));
    await settle(t, rounds: 4);
    final after = t
        .widget<Text>(
          find
              .descendant(of: find.byKey(const Key('build-entry-0-0')), matching: find.byType(Text))
              .at(1),
        )
        .data;
    expect(after, isNot(before));

    await t.tap(find.byKey(const Key('build-day-done')));
    await settle(t, rounds: 4);
    await t.tap(find.byKey(const Key('build-start')));
    await settle(t, rounds: 8);
    expect(textCi('SEMANA 1/8'), findsOneWidget);

    final saved = await t.runAsync(() async {
      final e = (await db.select(db.planEnrollments).get()).single;
      final plan = await (db.select(db.plans)..where((p) => p.id.equals(e.planId))).getSingle();
      final params = await (db.select(
        db.planParams,
      )..where((p) => p.planId.equals(e.planId))).getSingle();
      final eq = {for (final x in await db.select(db.exercises).get()) x.id: x.equipmentJson};
      final ids = <String>{};
      for (final s in await db.select(db.planSessions).get()) {
        if (!s.planWeekId.startsWith(e.planId)) continue;
        ids.addAll(PlanItem.listFromJson(s.payloadJson).map((i) => i.exerciseId));
      }
      return (plan, PlanRequest.fromJson(params.paramsJson), ids, eq);
    });
    final (plan, req, ids, eq) = saved!;
    expect(plan.id, startsWith('gen_'));
    expect((plan.isSeed, plan.daysPerWeek, plan.name), (false, 4, 'Mi plan 4 días'));
    expect((req.equipment, req.injuries.single.zone), ('casa', 'rodilla_d'));
    for (final id in ids) {
      expect(EquipmentProfiles.allows('casa', eq[id]!), isTrue, reason: id);
    }
    await tearDownApp(t, c, db);
  });

  testWidgets('cambiar el equipo en «Tu plan» lo guarda en el perfil', (t) async {
    final db = await seededDb(t);
    await profile(db, t);
    final c = await pumpSqwat(t, db, location: Routes.buildPlan);
    await settle(t, rounds: 6);
    await t.tap(find.byKey(const Key('build-equipment')));
    await settle(t);
    expect(textCi('¿Dónde entrenas?'), findsOneWidget);
    await t.tap(find.byKey(const Key('equip-gym')));
    await settle(t);
    await t.tap(find.byKey(const Key('equip-done')));
    await settle(t, rounds: 4);
    expect(textCi('Gimnasio'), findsOneWidget);
    final eq = await t.runAsync(() async => (await db.profileDao.getProfile()).equipmentProfile);
    expect(eq, 'gym');
    await tearDownApp(t, c, db);
  });

  testWidgets('Planes: filtro por equipo y nombre del catálogo', (t) async {
    final db = await seededDb(t);
    final c = await pumpSqwat(t, db, location: Routes.plans);
    expect(find.byKey(const Key('plan-upper_lower_4')), findsOneWidget);
    await t.ensureVisible(find.byKey(const Key('plans-equip-casa')));
    await settle(t);
    await t.tap(find.byKey(const Key('plans-equip-casa')));
    await settle(t);
    expect(find.byKey(const Key('plan-upper_lower_4')), findsNothing);
    expect(find.byKey(const Key('plan-cat_casa_3')), findsOneWidget);
    expect(textCi('EN CASA 3 DÍAS'), findsOneWidget);
    await tearDownApp(t, c, db);
  });

  testWidgets('Perfil: fila Equipo abre la hoja y guarda; el nivel se muestra bien', (t) async {
    final db = await seededDb(t);
    await t.runAsync(
      () => db.profileDao.updateProfile(const UserProfileTableCompanion(level: Value('avanzado'))),
    );
    final c = await pumpSqwat(t, db, location: Routes.profile);
    await t.scrollUntilVisible(
      find.byKey(const Key('row-equipment')),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(textCi('Gimnasio'), findsOneWidget);
    await t.tap(find.byKey(const Key('row-equipment')));
    await settle(t);
    await t.tap(find.byKey(const Key('equip-mancuernas')));
    await settle(t);
    await t.tap(find.byKey(const Key('equip-done')));
    await settle(t, rounds: 4);
    final eq = await t.runAsync(() async => (await db.profileDao.getProfile()).equipmentProfile);
    expect(eq, 'mancuernas');
    expect(textCi('Mancuernas'), findsOneWidget);
    await tearDownApp(t, c, db);
  });
}
