import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/core/db/app_database.dart';
import 'package:sqwat/core/db/seed/seed_loader.dart';
import 'package:sqwat/features/plans/data/plan_library.dart';
import 'package:sqwat/features/plans/data/plan_repository.dart';
import 'package:sqwat/features/plans/data/plan_seeder.dart';
import 'package:sqwat/features/plans/domain/plan_builder.dart';
import 'package:sqwat/features/plans/domain/plan_catalog.dart';
import 'package:sqwat/features/workout/data/workout_repository.dart';

import '../../helpers/test_db.dart';

/// Simula semanas reales de un plan: entrenar, cerrar semana y ver la progresión.
void main() {
  late AppDatabase db;
  late DateTime now;
  late PlanRepository plans;
  late WorkoutRepository workouts;

  setUpAll(configureTestSqlite);
  setUp(() async {
    db = newTestDatabase();
    await SeedLoader(db, () async => File('assets/seed/seed_v1.json').readAsStringSync()).run();
    await PlanSeeder(db).run();
    now = DateTime(2026, 10, 28, 18); // miércoles
    plans = PlanRepository(db, clock: () => now);
    workouts = WorkoutRepository(db, clock: () => now);
  });
  tearDown(() => db.close());

  /// Hace la sesión del día [r]: todas las series con [reps] (o las objetivo).
  Future<Map<String, double?>> train(PlanDayRow r, {int? reps, double startKg = 40}) async {
    final id = await workouts.start(r.routineId, planSessionId: r.planSessionId);
    final planned = await workouts.plan(id);
    final kgs = <String, double?>{};
    for (final p in planned) {
      kgs[p.exerciseId] = p.kg;
      for (var i = 0; i < p.sets; i++) {
        await workouts.logSet(
          sessionId: id,
          exerciseId: p.exerciseId,
          setIndex: i,
          kg: p.kg ?? startKg,
          reps: reps ?? p.reps,
        );
      }
    }
    await workouts.finish(id);
    return kgs;
  }

  test('el catálogo generado trae 12 planes, con params, y no se duplica', () async {
    await PlanSeeder(db).run();
    final all = await db.select(db.plans).get();
    expect(all.map((p) => p.id), unorderedEquals(planCatalog.map((p) => p.id)));
    expect(all.length, 12);
    expect(all.firstWhere((p) => p.id == 'upper_lower_4').daysPerWeek, 4);
    expect(all.firstWhere((p) => p.id == 'upper_lower_4').name, 'Torso/Pierna 4 días');
    expect(all.firstWhere((p) => p.id == 'ppl_6').daysPerWeek, 6);
    final params = await plans.paramsByPlan();
    expect(params['cat_casa_3']!.equipment, EquipmentProfiles.casa);
    final w = await plans.weeks('upper_lower_4');
    expect(w.length, 8);
    expect(
      [
        for (final x in w)
          if (x.isDeload) x.idx,
      ],
      [4, 8],
    );
    final d = await plans.detail('upper_lower_4');
    expect(d.days.map((r) => r.name), ['Torso A', 'Pierna A', 'Torso B', 'Pierna B']);
  });

  test('regenera los no empezados al cambiar el seed; respeta el plan empezado', () async {
    await plans.enroll('upper_lower_4');
    final before = await plans.detail('upper_lower_4');
    final casaBefore = (await plans.detail('cat_casa_3')).days.map((r) => r.exerciseNames).toList();
    // Nuevo seed (otra versión) y un plan seed antiguo huérfano.
    await db.profileDao.setMeta(SeedLoader.metaKey, '99');
    await db
        .into(db.plans)
        .insert(
          PlansCompanion.insert(
            id: 'viejo',
            name: 'Viejo',
            weeks: 8,
            daysPerWeek: 3,
            progressionJson: '{}',
            isSeed: const Value(true),
          ),
        );
    await PlanSeeder(db).run();
    final ids = (await db.select(db.plans).get()).map((p) => p.id);
    expect(ids, isNot(contains('viejo')));
    final after = await plans.detail('upper_lower_4');
    expect(after.days.map((r) => r.routineId), before.days.map((r) => r.routineId));
    expect(
      (await plans.detail('cat_casa_3')).days.map((r) => r.exerciseNames).toList(),
      casaBefore,
    );
    expect(await db.profileDao.getMeta(PlanSeeder.metaKey), '$planCatalogVersion:99');
  });

  test('«Tu plan»: guarda el plan generado con params y se puede empezar', () async {
    final builder = PlanBuilder(await loadExerciseMetas(db));
    final gen = builder.build(
      const PlanRequest(goal: 'fuerza', level: 'intermedio', daysPerWeek: 2),
    );
    final id = await plans.saveGenerated(
      gen,
      name: 'Mi plan 2 días',
      dayLabel: (k) => k.toUpperCase(),
    );
    expect(id, startsWith('gen_'));
    final p = await plans.plan(id);
    expect((p.isSeed, p.tag, p.daysPerWeek), (false, 'generated', 2));
    expect((await plans.paramsByPlan())[id]!.goal, 'fuerza');
    await plans.enroll(id);
    final v = (await plans.activeView())!;
    expect(v.rows.map((r) => r.name), ['FULL_A', 'FULL_B']);
    expect(v.rows.every((r) => r.routineId != null), isTrue);
  });

  test('empezar un plan crea rutinas y escribe la semana; abandonar lo deshace', () async {
    await db.routinesDao.assignDay(7, isRest: true);
    await plans.enroll('fullbody_3');
    final v = (await plans.activeView())!;
    expect(v.week, 1);
    expect(v.rows.map((r) => r.weekday), [1, 3, 5]);
    expect(v.rows.every((r) => r.routineId != null), isTrue);
    final days = await db.select(db.weekPlanDays).get();
    expect(days.where((d) => d.routineId != null).length, 3);
    final id = await plans.abandon();
    expect(await plans.activeView(), isNull);
    final restored = await db.select(db.weekPlanDays).get();
    expect(restored.where((d) => d.routineId != null), isEmpty);
    expect(restored.firstWhere((d) => d.weekday == 7).isRest, isTrue);
    await plans.undoAbandon(id!);
    expect((await plans.activeView())!.plan.id, 'fullbody_3');
  });

  test('2 semanas: sube +2,5 kg si completas todo y mantiene si fallas', () async {
    await plans.enroll('fullbody_3');
    final v1 = (await plans.activeView())!;
    final first = v1.rows.first;
    now = PlanEngineDay.of(v1, first.weekday);
    final w1 = await train(first);
    for (final r in v1.rows.skip(1)) {
      now = PlanEngineDay.of(v1, r.weekday);
      await train(r);
    }
    expect((await plans.activeView())!.progress, closeTo(3 / 24, 1e-9));

    // Semana 2: lunes siguiente.
    now = DateTime(2026, 11, 2, 9);
    final v2 = (await plans.activeView())!;
    expect(v2.week, 2);
    expect(v2.lastProgress!['up'], greaterThan(0));
    now = DateTime(2026, 11, 2, 18);
    final w2 = await train(v2.rows.first, reps: 3); // falla las reps
    // Fase 7C: el plan generado mezcla cargas, peso corporal y cardio; solo sube lo que lleva kg.
    final weighted = {
      for (final x in await db.select(db.exercises).get())
        if (x.logType == 'peso_reps') x.id,
    };
    expect(w1.keys.where(weighted.contains), isNotEmpty);
    for (final e in w1.keys.where(weighted.contains)) {
      expect(w2[e], (w1[e] ?? 40) + 2.5, reason: e);
    }
    for (final r in v2.rows.skip(1)) {
      now = PlanEngineDay.of(v2, r.weekday);
      await train(r, reps: 3);
    }

    now = DateTime(2026, 11, 9, 18);
    final v3 = (await plans.activeView())!;
    expect(v3.week, 3);
    expect(v3.lastProgress!['up'], 0);
    final w3 = await train(v3.rows.first);
    expect(w3, w2, reason: 'sin subir: mismo peso');
  });

  test('8 semanas: descarga en S4 y S8 (−10 %) y el plan termina', () async {
    await plans.enroll('fullbody_3');
    double? squat;
    for (var week = 1; week <= 8; week++) {
      now = DateTime(2026, 10, 26 + 7 * (week - 1), 7);
      final v = (await plans.activeView())!;
      expect(v.week, week);
      expect(v.isDeload, week == 4 || week == 8);
      final kgs = await (() async {
        now = PlanEngineDay.of(v, v.rows.first.weekday);
        return train(v.rows.first);
      })();
      final k = kgs.values.whereType<double>().firstOrNull;
      if (week == 4 && squat != null) expect(k, lessThan(squat));
      if (k != null && week != 4) squat = k;
      for (final r in v.rows.skip(1)) {
        now = PlanEngineDay.of(v, r.weekday);
        await train(r);
      }
    }
    now = DateTime(2026, 12, 21, 9);
    expect(await plans.activeView(), isNull);
    final e = (await db.select(db.planEnrollments).get()).single;
    expect(e.active, isFalse);
    expect(e.endedAt, isNotNull);
  });

  test('saltarse una semana no la repite: el plan sigue el calendario', () async {
    await plans.enroll('upper_lower_4');
    now = DateTime(2026, 11, 10, 9); // semana 3, sin entrenar
    final v = (await plans.activeView())!;
    expect(v.week, 3);
    expect(v.rows.every((r) => !r.done), isTrue);
  });
}

/// Fecha (a las 18 h) del día [weekday] dentro de la semana actual del plan.
abstract final class PlanEngineDay {
  static DateTime of(ActivePlanView v, int weekday) {
    final start = DateTime.parse(v.enrollment.startDate);
    return DateTime(start.year, start.month, start.day + 7 * (v.week - 1) + weekday - 1, 18);
  }
}
