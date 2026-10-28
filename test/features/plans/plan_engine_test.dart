import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/features/plans/domain/plan_engine.dart';
import 'package:sqwat/features/workout/domain/progression.dart';
import 'package:sqwat/features/workout/domain/set_type.dart';

PrevSet _s(double kg, int reps, [SetType t = SetType.normal]) =>
    PrevSet(kg: kg, reps: reps, type: t);

void main() {
  test('weekFor cuenta semanas desde el lunes de inicio', () {
    final mon = DateTime(2026, 10, 26);
    expect(PlanEngine.weekFor(mon, DateTime(2026, 10, 26)), 1);
    expect(PlanEngine.weekFor(mon, DateTime(2026, 11, 1, 23)), 1);
    expect(PlanEngine.weekFor(mon, DateTime(2026, 11, 2)), 2);
    expect(PlanEngine.weekFor(mon, DateTime(2026, 12, 20)), 8);
    expect(PlanEngine.weekFor(mon, DateTime(2026, 10, 20)), 1);
  });

  test('descarga −10 % redondeada a 2,5 kg', () {
    expect(PlanEngine.deloadKg(100, -10), 90);
    expect(PlanEngine.deloadKg(62.5, -10), 57.5);
    expect(PlanEngine.deloadKg(20, -10), 17.5);
  });

  test('+2,5 kg solo si se completan todas las reps de todas las series', () {
    final ok = PlanEngine.evaluate(
      sets: [_s(20, 10, SetType.warmup), _s(60, 8), _s(60, 8), _s(60, 8)],
      targetSets: 3,
      targetReps: 8,
      incrementKg: 2.5,
      baseKg: 60,
    );
    expect((ok.kg, ok.bumped), (62.5, true));
    final miss = PlanEngine.evaluate(
      sets: [_s(60, 8), _s(60, 8), _s(60, 6)],
      targetSets: 3,
      targetReps: 8,
      incrementKg: 2.5,
      baseKg: 60,
    );
    expect((miss.kg, miss.bumped), (60, false));
    final fewer = PlanEngine.evaluate(
      sets: [_s(60, 8), _s(60, 8)],
      targetSets: 3,
      targetReps: 8,
      incrementKg: 2.5,
      baseKg: 60,
    );
    expect(fewer.bumped, isFalse);
    final lighter = PlanEngine.evaluate(
      sets: [_s(55, 8), _s(55, 8), _s(55, 8)],
      targetSets: 3,
      targetReps: 8,
      incrementKg: 2.5,
      baseKg: 60,
    );
    expect(lighter.bumped, isFalse);
  });

  test('con tu peso (0 kg) se sube una rep', () {
    final r = PlanEngine.evaluate(
      sets: [_s(0, 10), _s(0, 10), _s(0, 10)],
      targetSets: 3,
      targetReps: 10,
      incrementKg: 2.5,
    );
    expect((r.kg, r.reps, r.bumped), (0, 11, true));
  });
}
