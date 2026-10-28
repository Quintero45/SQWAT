import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/features/achievements/domain/catalog.dart';
import 'package:sqwat/features/stats/domain/stats.dart';
import 'package:sqwat/features/workout/domain/pr_detector.dart';
import 'package:sqwat/features/workout/domain/progression.dart';
import 'package:sqwat/features/workout/domain/set_type.dart';

void main() {
  group('Epley', () {
    test('1 rep = el peso', () => expect(Progression.e1rm(100, 1), 100));
    test('85 × 8 ≈ 107,7', () => expect(Progression.e1rm(85, 8), closeTo(107.67, 0.01)));
    test('0 reps = 0', () => expect(Progression.e1rm(100, 0), 0));
  });

  group('sugerencia', () {
    test('primera vez → peso planeado y reps objetivo', () {
      final s = Progression.suggest(previous: const [], targetReps: 8, plannedKg: 60);
      expect((s.kg, s.reps, s.reason), (60, 8, SuggestReason.firstTime));
    });
    test('completó todas las reps → +2,5 kg', () {
      final s = Progression.suggest(
        previous: const [PrevSet(kg: 80, reps: 8), PrevSet(kg: 80, reps: 8)],
        targetReps: 8,
      );
      expect((s.kg, s.reps, s.isIncrease), (82.5, 8, true));
    });
    test('no completó → repite el peso', () {
      final s = Progression.suggest(
        previous: const [PrevSet(kg: 80, reps: 8), PrevSet(kg: 80, reps: 6)],
        targetReps: 8,
      );
      expect((s.kg, s.reason), (80, SuggestReason.repeat));
    });
    test('peso corporal → +1 rep', () {
      final s = Progression.suggest(previous: const [PrevSet(kg: 0, reps: 10)], targetReps: 10);
      expect((s.kg, s.reps, s.reason), (0, 11, SuggestReason.addRep));
    });
    test('el calentamiento se ignora', () {
      final s = Progression.suggest(
        previous: const [
          PrevSet(kg: 40, reps: 3, type: SetType.warmup),
          PrevSet(kg: 80, reps: 8),
        ],
        targetReps: 8,
      );
      expect(s.kg, 82.5);
    });
  });

  test('fmtKg usa coma y sin ceros', () {
    expect(fmtKg(82.5), '82,5');
    expect(fmtKg(80), '80');
  });

  test('SetType: código y letra', () {
    expect(SetType.fromCode('warmup'), SetType.warmup);
    expect(SetType.fromCode('raro'), SetType.normal);
    expect(SetType.drop.letter, 'D');
    expect(SetType.warmup.countsForStats, isFalse);
  });

  group('PrDetector', () {
    const current = [
      PrRecord(kind: PrKind.e1rm, value: 100),
      PrRecord(kind: PrKind.maxKg, value: 90),
      PrRecord(kind: PrKind.repsAtKg, value: 5, kg: 80),
    ];
    test('sin historial no hay récord (primera vez)', () {
      expect(PrDetector.detect(kg: 100, reps: 5, type: SetType.normal, current: const []), isEmpty);
    });
    test('e1RM, máximo y reps con ese peso', () {
      final hits = PrDetector.detect(kg: 80, reps: 8, type: SetType.normal, current: current);
      expect(hits.map((h) => h.kind), [PrKind.e1rm, PrKind.repsAtKg]);
      final max = PrDetector.detect(kg: 92.5, reps: 1, type: SetType.normal, current: current);
      expect(max.map((h) => h.kind), [PrKind.maxKg]);
    });
    test('calentamiento nunca es récord', () {
      expect(PrDetector.detect(kg: 200, reps: 10, type: SetType.warmup, current: current), isEmpty);
      expect(
        PrDetector.updated(kg: 200, reps: 10, type: SetType.warmup, current: const []),
        isEmpty,
      );
    });
    test('updated guarda la primera marca', () {
      final up = PrDetector.updated(kg: 60, reps: 10, type: SetType.normal, current: const []);
      expect(up, hasLength(3));
    });
  });

  test('logros: club 100 y primera sesión', () {
    final a = evaluateAchievements(
      AchievementFacts(
        sessions: [SessionStat(startedAt: DateTime(2026, 10, 1, 6), volumeKg: 11000, sets: 20)],
        now: DateTime(2026, 10, 2),
        prDates: [DateTime(2026, 10, 1, 6)],
        maxKgByExercise: const {'squat_back': 100, 'curl': 160},
        bestStreak: 1,
      ),
    );
    expect(a.keys, containsAll(['first', 'club100', 'vol10', 'early', 'firstpr', 'bigday']));
    expect(a.keys, isNot(contains('club150'))); // 160 kg en curl no es un básico
    expect(a.keys, isNot(contains('streak7')));
  });
}
