import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/core/db/app_database.dart';
import 'package:sqwat/core/db/seed/seed_loader.dart';
import 'package:sqwat/features/recovery/data/recovery_repository.dart';
import 'package:sqwat/features/recovery/domain/recovery.dart';
import 'package:sqwat/features/workout/data/workout_repository.dart';

import '../../helpers/recovery_seed.dart';
import '../../helpers/test_db.dart';

void main() {
  group('modelo', () {
    final now = DateTime(2026, 10, 27, 10);
    List<Stimulus> sets(String m, int n, DateTime at, [double w = 1]) => [
      for (var i = 0; i < n; i++) Stimulus(m, w, at),
    ];

    test('8 series ayer → fatigado; hace 2 días → recuperando; hace 3 → listo', () {
      expect(
        Recovery.stateOf(
          Recovery.fatigue(sets('q', 8, now.subtract(const Duration(hours: 18))), now)['q']!,
        ),
        MuscleState.fatigued,
      );
      expect(
        Recovery.stateOf(
          Recovery.fatigue(sets('q', 8, now.subtract(const Duration(hours: 46))), now)['q']!,
        ),
        MuscleState.recovering,
      );
      expect(
        Recovery.stateOf(
          Recovery.fatigue(sets('q', 8, now.subtract(const Duration(hours: 72))), now)['q']!,
        ),
        MuscleState.ready,
      );
    });

    test('secundario cuenta la mitad y dormir mal frena la recuperación', () {
      final at = now.subtract(const Duration(hours: 46));
      final prim = Recovery.fatigue(sets('q', 8, at), now)['q']!;
      expect(Recovery.fatigue(sets('q', 8, at, 0.5), now)['q'], closeTo(prim / 2, 1e-9));
      final f = Recovery.factor(sleepHours: 5);
      expect(f, greaterThan(1));
      expect(Recovery.fatigue(sets('q', 8, at), now, factor: f)['q'], greaterThan(prim));
      expect(Recovery.factor(sleepHours: 8, sleepQuality: 3, energy: 4), 1);
    });

    test('qué entrenar hoy: la rutina más lista; empate → la más antigua; nada listo → null', () {
      const st = {'pecho': MuscleState.ready, 'cuadriceps': MuscleState.fatigued};
      final a = RoutineCandidate(
        id: 'a',
        name: 'A',
        primary: const ['pecho'],
        lastDone: DateTime(2026, 10, 20),
      );
      final b = RoutineCandidate(
        id: 'b',
        name: 'B',
        primary: const ['pecho'],
        lastDone: DateTime(2026, 10, 10),
      );
      const legs = RoutineCandidate(id: 'l', name: 'L', primary: ['cuadriceps']);
      expect(Recovery.suggest([a, b, legs], st)!.routine.id, 'b');
      expect(Recovery.suggest([legs], st), isNull);
      expect(Recovery.suggest([a], st)!.ready, ['pecho']);
    });

    test('carga semanal: 3 semanas por encima de la base → descarga y nivel ALTA', () {
      final l = WeeklyLoad(const [
        0,
        6000,
        6000,
        6000,
        6000,
        20000,
        21000,
        15000,
      ], List.filled(8, 1));
      expect(l.deloadWeeks, 3);
      expect(l.suggestDeload, isTrue);
      expect(l.level, LoadLevel.high);
      final n = WeeklyLoad(const [0, 6000, 6000, 6000, 6000, 6500, 6200, 6400], List.filled(8, 1));
      expect(n.suggestDeload, isFalse);
      expect(n.level, LoadLevel.normal);
      expect(n.bars.last, closeTo(6400 / 6500, 1e-9));
    });

    test('horas entre acostarse y levantarse cruzan la medianoche', () {
      expect(SleepDefaults.between(23 * 60 + 40, 7 * 60), closeTo(7 + 20 / 60, 1e-9));
    });
  });

  group('repositorio', () {
    late AppDatabase db;
    late RecoveryRepository repo;
    final now = DateTime(2026, 10, 27, 10);
    setUp(() async {
      db = newTestDatabase();
      await SeedLoader(db, () async => File('assets/seed/seed_v1.json').readAsStringSync()).run();
      repo = RecoveryRepository(db, clock: () => now);
    });
    tearDown(() => db.close());

    test('vacío hasta 2 sesiones; luego pierna fatigada y sugiere Empuje A', () async {
      expect((await repo.load()).empty, isTrue);
      await seedRecovery(db);
      final d = await repo.load();
      expect(d.empty, isFalse);
      expect(d.states['cuadriceps'], MuscleState.fatigued);
      expect(d.states['pecho'], MuscleState.ready);
      expect(d.suggestion!.routine.name, 'Empuje A');
      expect(d.suggestion!.ready, containsAll(['pecho']));
      expect(d.showDeload, isFalse);
    });

    test('sueño y energía: 1 registro por día (se reemplaza) y media para prellenar', () async {
      await repo.logSleep(quality: 2, bed: 23 * 60, wake: 6 * 60);
      await repo.logSleep(quality: 3, bed: 23 * 60 + 40, wake: 7 * 60);
      await repo.logEnergy(2);
      await repo.logEnergy(4);
      expect((await db.select(db.sleepLogs).get()).length, 1);
      final s = (await repo.sleepToday())!;
      expect(s.quality, 3);
      expect(s.hours, closeTo(7.33, 0.01));
      expect(await repo.energyToday(), 4);
      final def = await repo.sleepDefaults();
      expect(def.bed, 23 * 60 + 40);
      expect(def.wake, 7 * 60);
    });

    test(
      'descarga: se sugiere, APLICAR quita 40 % de series 7 días y DESHACER lo revierte',
      () async {
        await seedDeload(db);
        final d = await repo.load();
        expect(d.load.deloadWeeks, 3);
        expect(d.showDeload, isTrue);
        final prev = await repo.applyDeload();
        expect((await repo.load()).showDeload, isFalse);
        expect(await repo.deloadPct(), 40);
        final w = WorkoutRepository(db, clock: () => now);
        final routine = (await db.select(db.routines).get()).firstWhere(
          (r) => r.name == 'Empuje A',
        );
        final s = await w.start(routine.id);
        final plan = await w.plan(s);
        expect(plan.first.sets, 2); // 4 series → 2,4 → 2
        // Pasada la semana ya no aplica.
        expect(
          await RecoveryRepository(db, clock: () => now.add(const Duration(days: 8))).deloadPct(),
          0,
        );
        await repo.undoDeload(prev);
        expect(await repo.deloadPct(), 0);
      },
    );
  });
}
