import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/features/injuries/domain/injury_rules.dart';

void main() {
  const primaries = {
    'squat_back': ['cuadriceps', 'gluteos'],
    'leg_press': ['cuadriceps', 'gluteos'],
    'hip_thrust': ['gluteos', 'isquios'],
    'bench_press': ['pecho', 'triceps'],
  };

  test('baseZone quita el lado', () {
    expect(baseZone('rodilla_d'), 'rodilla');
    expect(baseZone('lumbar'), 'lumbar');
  });

  test('sentadilla carga mucho la rodilla; press banca no', () {
    expect(loadOn('squat_back', 'rodilla_i'), ZoneLoad.high);
    expect(loadOn('bench_press', 'rodilla_i'), ZoneLoad.none);
  });

  test('leve solo avisa; moderada cambia carga alta; fuerte cambia también media', () {
    const leve = [InjuryMark(zone: 'rodilla_d')];
    const mod = [InjuryMark(zone: 'rodilla_d', severity: 'moderada')];
    expect(worstMarkFor('squat_back', leve), isNotNull);
    expect(needsSwap('squat_back', leve), isFalse);
    expect(needsSwap('squat_back', mod), isTrue);
    expect(needsSwap('bench_press', mod), isFalse);
  });

  test('alternativas: mismos músculos y nunca carga alta en la zona', () {
    const marks = [InjuryMark(zone: 'rodilla_d', severity: 'fuerte')];
    final alts = alternativesFor('squat_back', marks, primaries);
    expect(alts, isNotEmpty);
    for (final a in alts) {
      expect(
        loadOn(a.exerciseId, 'rodilla_d', primaryMuscles: primaries[a.exerciseId]!),
        isNot(ZoneLoad.high),
      );
    }
  });

  test('planSwaps cambia solo lo necesario', () {
    const marks = [InjuryMark(zone: 'rodilla_d', severity: 'moderada')];
    final swaps = planSwaps(['squat_back', 'bench_press'], marks, primaries);
    expect(swaps.keys, ['squat_back']);
    expect(swaps['squat_back'], isNot('bench_press'));
    expect(planSwaps(['bench_press'], marks, primaries), isEmpty);
  });

  test('IMC y banda', () {
    expect(bmi(78, 178)!.toStringAsFixed(1), '24.6');
    expect(bmi(null, 178), isNull);
    expect(bmiBand(17), 0);
    expect(bmiBand(24.6), 1);
    expect(bmiBand(27), 2);
    expect(bmiBand(31), 3);
  });
}
