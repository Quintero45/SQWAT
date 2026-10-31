import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/core/db/app_database.dart';
import 'package:sqwat/core/db/db_providers.dart';
import 'package:sqwat/core/db/seed/seed_loader.dart';
import 'package:sqwat/core/feedback/sq_feedback.dart';
import 'package:sqwat/core/notifications/notifications.dart';
import 'package:sqwat/features/notifications/data/notif_repository.dart';
import 'package:sqwat/features/notifications/domain/notif_plan.dart';
import 'package:sqwat/features/stats/data/stats_repository.dart';
import 'package:sqwat/features/workout/application/rest_timer.dart';
import 'package:sqwat/features/workout/application/workout_controller.dart';
import 'package:sqwat/features/workout/data/workout_repository.dart';
import 'package:sqwat/features/workout/domain/pr_detector.dart';
import 'package:sqwat/features/workout/domain/set_type.dart';

import '../../helpers/test_db.dart';

void main() {
  late AppDatabase db;
  late WorkoutRepository repo;
  var clock = DateTime(2026, 10, 20, 18);

  setUp(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    db = newTestDatabase();
    await SeedLoader(db, () async => File('assets/seed/seed_v1.json').readAsStringSync()).run();
    clock = DateTime(2026, 10, 20, 18);
    repo = WorkoutRepository(db, clock: () => clock);
    addTearDown(db.close);
  });

  Future<String> session() async {
    final id = await repo.start(null);
    return id;
  }

  test('guardado incremental + "Continuar" devuelve la sesión activa', () async {
    final id = await session();
    await repo.logSet(sessionId: id, exerciseId: 'bench_press', setIndex: 0, kg: 80, reps: 8);
    expect((await repo.activeSession())?.id, id);
    expect(await repo.start(null), id, reason: 'no crea otra si hay una en curso');
    expect(await repo.watchSets(id).first, hasLength(1));
  });

  test('récords: la primera vez guarda marca sin celebrar; luego detecta e1RM', () async {
    final a = await session();
    final first = await repo.logSet(
      sessionId: a,
      exerciseId: 'bench_press',
      setIndex: 0,
      kg: 80,
      reps: 8,
    );
    expect(first.hits, isEmpty);
    await repo.finish(a);
    clock = clock.add(const Duration(days: 2));
    final b = await session();
    final warm = await repo.logSet(
      sessionId: b,
      exerciseId: 'bench_press',
      setIndex: 0,
      kg: 100,
      reps: 10,
      type: SetType.warmup,
    );
    expect(warm.hits, isEmpty, reason: 'el calentamiento no cuenta');
    final pr = await repo.logSet(
      sessionId: b,
      exerciseId: 'bench_press',
      setIndex: 1,
      kg: 85,
      reps: 8,
    );
    expect(pr.hits.map((h) => h.kind), containsAll([PrKind.e1rm, PrKind.maxKg]));
    final summary = await repo.finish(b);
    expect(summary.volumeKg, 85 * 8, reason: 'volumen sin calentamiento');
    expect(summary.prs.single.exerciseName, isNotEmpty);
    expect(summary.prs.single.previousE1rm, closeTo(80 * (1 + 8 / 30), 0.01));
  });

  test('serie anterior = última sesión con ese ejercicio', () async {
    final a = await session();
    await repo.logSet(sessionId: a, exerciseId: 'squat_back', setIndex: 0, kg: 100, reps: 5);
    await repo.logSet(sessionId: a, exerciseId: 'squat_back', setIndex: 1, kg: 100, reps: 4);
    await repo.finish(a);
    clock = clock.add(const Duration(days: 1));
    final b = await session();
    final prev = await repo.previousSets('squat_back', excludeSession: b);
    expect(prev.map((p) => (p.kg, p.reps)), [(100, 5), (100, 4)]);
  });

  test('borrar una serie reconstruye récords y DESHACER la devuelve', () async {
    final a = await session();
    await repo.logSet(sessionId: a, exerciseId: 'deadlift', setIndex: 0, kg: 100, reps: 5);
    final big = await repo.logSet(
      sessionId: a,
      exerciseId: 'deadlift',
      setIndex: 1,
      kg: 140,
      reps: 3,
    );
    Future<double> maxKg() async =>
        (await repo.records('deadlift')).firstWhere((r) => r.kind == PrKind.maxKg).value;
    expect(await maxKg(), 140);
    final row = await repo.deleteSet(big.id);
    expect(await maxKg(), 100);
    await repo.restoreSet(row!);
    expect(await maxKg(), 140);
  });

  group('controlador', () {
    late ProviderContainer c;
    late NoopNotifications notifications;

    setUp(() {
      notifications = NoopNotifications();
      SqFeedback.log.clear();
      RestTimer.clock = () => clock;
      c = ProviderContainer(
        overrides: [
          databaseProvider.overrideWithValue(db),
          notificationsProvider.overrideWithValue(notifications),
          workoutRepositoryProvider.overrideWithValue(repo),
        ],
      );
      addTearDown(c.dispose);
    });

    Future<WorkoutState> load(String id) async {
      final sub = c.listen(workoutControllerProvider(id), (_, _) {});
      addTearDown(sub.close);
      for (var i = 0; i < 50 && sub.read() == null; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 10));
      }
      return sub.read()!;
    }

    Future<String> routineWith(List<String> ids, {bool superset = false}) async {
      final id = 'r${ids.join()}$superset';
      await db.routinesDao.insertRoutineWithItems(RoutinesCompanion.insert(id: id, name: 'Test'), [
        for (final (i, e) in ids.indexed)
          RoutineExercisesCompanion.insert(
            id: '$id-$i',
            routineId: id,
            exerciseId: e,
            position: i,
            supersetGroup: Value(superset ? 1 : null),
          ),
      ]);
      return id;
    }

    Future<void> drain() async {
      for (var i = 0; i < 10; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 5));
      }
    }

    /// Sesión previa con 20 kg y luego una nueva con 200 kg en la primera serie → PR.
    Future<String> prSession(String ex) async {
      final old = await repo.start(null);
      await repo.logSet(sessionId: old, exerciseId: ex, setIndex: 0, kg: 20, reps: 5);
      await repo.finish(old);
      clock = clock.add(const Duration(days: 1));
      final sid = await repo.start(await routineWith([ex]));
      await load(sid);
      c.read(workoutControllerProvider(sid).notifier).setKg(0, 0, 200);
      return sid;
    }

    test('PR: el aviso sale en el momento del récord y respeta el interruptor', () async {
      final sid = await prSession('bench_press');
      expect(await c.read(workoutControllerProvider(sid).notifier).completeActive(), isNotEmpty);
      await drain();
      final prs = notifications.shown.where((e) => e.startsWith('pr:')).toList();
      expect(prs, hasLength(1));
      expect(prs.single, endsWith('|$sid'));

      notifications.shown.clear();
      await NotifPrefsRepository(db).setTypes({NotifType.reminder});
      final sid2 = await prSession('squat_back');
      expect(await c.read(workoutControllerProvider(sid2).notifier).completeActive(), isNotEmpty);
      await drain();
      expect(notifications.shown.where((e) => e.startsWith('pr:')), isEmpty);
    });

    test('✓ guarda, arranca el descanso con notificación y pide RIR', () async {
      final rid = await routineWith(['bench_press']);
      final sid = await repo.start(rid);
      final s = await load(sid);
      expect(s.exercises.single.slots, hasLength(3));
      final ctrl = c.read(workoutControllerProvider(sid).notifier);
      await ctrl.completeActive();
      final now = c.read(workoutControllerProvider(sid))!;
      expect(now.doneSets, 1);
      expect(now.rirFor, (0, 0));
      expect(c.read(restTimerProvider), isNotNull);
      expect(notifications.shown.first, startsWith('rest:DESCANSO · '));
      expect(notifications.shown.first, contains('Siguiente: '));
      expect(notifications.shown.first, isNot(contains('0 ×')));
      expect(SqFeedback.log, contains('sound:setDone'));
      await ctrl.setRir(2);
      final set = (await repo.watchSets(sid).first).single;
      expect(set.rir, 2);
      // Botones de la notificación.
      final before = c.read(restTimerProvider)!.endsAt;
      notifications.emit(RestAction.add15);
      await Future<void>.delayed(Duration.zero);
      expect(c.read(restTimerProvider)!.endsAt.difference(before).inSeconds, 15);
      notifications.emit(RestAction.sub15);
      await Future<void>.delayed(Duration.zero);
      expect(c.read(restTimerProvider)!.endsAt, before);
      notifications.emit(RestAction.skip);
      await Future<void>.delayed(Duration.zero);
      expect(c.read(restTimerProvider), isNull);
    });

    test('textos de la notificación del descanso', () {
      expect(restNotifTitle(79), 'DESCANSO · 1:19');
      expect(nextSetLabel(80, 8), '80 kg × 8');
      expect(nextSetLabel(82.5, 6), '82,5 kg × 6');
      expect(nextSetLabel(0, 11), '11 reps'); // peso corporal (dominadas)
    });

    test('superserie: pasa al siguiente ejercicio sin descanso', () async {
      final rid = await routineWith(['bench_press', 'barbell_row'], superset: true);
      final sid = await repo.start(rid);
      await load(sid);
      final ctrl = c.read(workoutControllerProvider(sid).notifier);
      await ctrl.completeActive();
      var s = c.read(workoutControllerProvider(sid))!;
      expect(s.current, 1);
      expect(c.read(restTimerProvider), isNull);
      await ctrl.completeActive();
      s = c.read(workoutControllerProvider(sid))!;
      expect(s.current, 0, reason: 'ronda cerrada → vuelve al primero');
      expect(c.read(restTimerProvider), isNotNull, reason: 'descanso al cerrar la ronda');
    });

    test('borrar serie hecha y DESHACER', () async {
      final rid = await routineWith(['bench_press']);
      final sid = await repo.start(rid);
      await load(sid);
      final ctrl = c.read(workoutControllerProvider(sid).notifier);
      await ctrl.completeActive();
      final undo = await ctrl.removeSet(0, 0);
      expect(c.read(workoutControllerProvider(sid))!.exercises.single.slots, hasLength(2));
      expect(await repo.watchSets(sid).first, isEmpty);
      await undo();
      expect(c.read(workoutControllerProvider(sid))!.exercises.single.slots.first.done, isTrue);
      expect(await repo.watchSets(sid).first, hasLength(1));
    });

    test('la sugerencia usa la sesión anterior (+2,5 kg)', () async {
      final rid = await routineWith(['bench_press']);
      final a = await repo.start(rid);
      for (var i = 0; i < 3; i++) {
        await repo.logSet(sessionId: a, exerciseId: 'bench_press', setIndex: i, kg: 80, reps: 10);
      }
      await repo.finish(a);
      clock = clock.add(const Duration(days: 2));
      final b = await repo.start(rid);
      final s = await load(b);
      final slot = s.exercises.single.slots.first;
      expect((slot.kg, slot.reps, slot.suggested), (82.5, 10, true));
      expect(slot.previous?.kg, 80);
    });

    test('stats: volumen semanal y racha tras terminar', () async {
      final a = await repo.start(null);
      await repo.logSet(sessionId: a, exerciseId: 'squat_back', setIndex: 0, kg: 100, reps: 5);
      await repo.finish(a);
      final st = await StatsRepository(db, clock: () => clock).load();
      expect(st.sessionCount, 1);
      expect(st.weekVolumeKg, 500);
      expect(st.streak, 1);
      expect(st.bestLifts.first.maxKg, 100);
    });
  });
}
