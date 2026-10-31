import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/features/streak/domain/streak.dart';

DayKey k(String s) => DayKey.parse(s);
Set<DayKey> ks(List<String> l) => l.map(k).toSet();

// Lunes, miércoles y viernes entreno; martes y jueves descanso; fin de semana libre.
const plan = {
  1: PlanKind.train,
  2: PlanKind.rest,
  3: PlanKind.train,
  4: PlanKind.rest,
  5: PlanKind.train,
  6: PlanKind.none,
  7: PlanKind.none,
};

/// Referencia lenta: 8 cálculos completos (lo que streakAhead debe igualar).
List<int> bruteAhead(Set<DayKey> t, Map<int, PlanKind> p, DayKey today, int fpm) {
  final used = <String, DayKey>{};
  return [
    for (var k = 0; k < 8; k++)
      () {
        final r = computeStreak(
          trainedDays: t,
          plan: p,
          usedFreezes: used,
          today: today.plus(k),
          freezesPerMonth: fpm,
        );
        used.addAll(r.newFreezes);
        return r.current;
      }(),
  ];
}

void main() {
  test('streakAhead (una pasada) = 8 cálculos completos', () {
    final rnd = Random(7);
    for (var n = 0; n < 300; n++) {
      final p = {for (var w = 1; w <= 7; w++) w: PlanKind.values[rnd.nextInt(3)]};
      final today = k('2026-10-01').plus(rnd.nextInt(60));
      final t = {
        for (var d = -40; d <= 0; d++)
          if (rnd.nextDouble() < .5) today.plus(d),
      };
      final fpm = rnd.nextInt(2);
      expect(
        streakAhead(
          trainedDays: t,
          plan: p,
          usedFreezes: const {},
          today: today,
          freezesPerMonth: fpm,
        ),
        bruteAhead(t, p, today, fpm),
        reason: 'caso $n $p $today',
      );
    }
  });

  test('streakAhead: hoy igual que la racha; un día de entreno fallado la rompe (widget)', () {
    final a = streakAhead(
      trainedDays: ks(['2026-10-23', '2026-10-26']),
      plan: plan,
      usedFreezes: const {},
      today: k('2026-10-26'),
      freezesPerMonth: 0,
    );
    expect(a, hasLength(8));
    final now = computeStreak(
      trainedDays: ks(['2026-10-23', '2026-10-26']),
      plan: plan,
      usedFreezes: const {},
      today: k('2026-10-26'),
      freezesPerMonth: 0,
    );
    expect(a[0], now.current);
    expect(a[1], a[0] + 1); // martes de descanso suma
    expect(a[2], a[1]); // miércoles pendiente: aún no rompe
    expect(a[3], lessThan(a[2])); // jueves: el miércoles quedó fallado
  });

  group('DayKey', () {
    test('usa el calendario local, no 24 h', () {
      expect(DayKey.of(DateTime(2026, 10, 27, 23, 59)), '2026-10-27');
      expect(DayKey.of(DateTime(2026, 10, 28, 0, 1)), '2026-10-28');
      expect(k('2026-01-31').plus(1), '2026-02-01');
      expect(k('2024-02-28').plus(1), '2024-02-29'); // bisiesto
      expect(k('2026-03-01').plus(-1), '2026-02-28');
      expect(k('2026-12-31').plus(1), '2027-01-01');
    });

    test('cruza los cambios de horario sin perder ni repetir días', () {
      // Fechas de cambio en EE. UU./UE; con cualquier zona del sistema el
      // recorrido debe dar exactamente N días distintos.
      for (final start in ['2026-03-07', '2026-03-28', '2026-10-24', '2026-10-31']) {
        final seen = <String>{};
        var d = k(start);
        for (var i = 0; i < 4; i++, d = d.plus(1)) {
          seen.add(d);
        }
        expect(seen.length, 4, reason: start);
        expect(k(start).plus(3), k(start).date.add(const Duration(days: 3)).let(DayKey.of));
      }
    });

    test('una hora UTC se interpreta en hora local', () {
      final utc = DateTime.utc(2026, 10, 27, 12);
      expect(DayKey.of(utc), DayKey.of(utc.toLocal()));
    });
  });

  group('racha', () {
    test('sin entrenos = 0, comodín disponible', () {
      final r = computeStreak(trainedDays: {}, plan: plan, usedFreezes: {}, today: k('2026-10-27'));
      expect((r.current, r.best, r.freezeAvailable), (0, 0, true));
    });

    test('entrenar y descansar en días planificados suma; fin de semana es neutro', () {
      // L 19, X 21, V 23 entrenados; M 20 y J 22 descanso; S/D neutros; L 26 entrenado.
      final r = computeStreak(
        trainedDays: ks(['2026-10-19', '2026-10-21', '2026-10-23', '2026-10-26']),
        plan: plan,
        usedFreezes: {},
        today: k('2026-10-27'), // martes = descanso
      );
      expect(r.current, 7); // 19,20,21,22,23,26,27
      expect(r.days[k('2026-10-24')], DayStatus.neutral);
      expect(r.days[k('2026-10-27')], DayStatus.rest);
      expect(r.newFreezes, isEmpty);
    });

    test('saltarte un entreno gasta el comodín del mes y la racha sigue', () {
      final r = computeStreak(
        trainedDays: ks(['2026-10-19', '2026-10-23']), // falta X 21
        plan: plan,
        usedFreezes: {},
        today: k('2026-10-23'),
      );
      expect(r.days[k('2026-10-21')], DayStatus.frozen);
      expect(r.current, 5);
      expect(r.newFreezes, {'2026-10': k('2026-10-21')});
      expect(r.freezeAvailable, isFalse);
    });

    test('segundo fallo en el mismo mes rompe la racha', () {
      final r = computeStreak(
        trainedDays: ks(['2026-10-05', '2026-10-09', '2026-10-12']),
        plan: plan,
        usedFreezes: {},
        today: k('2026-10-12'),
      );
      // X 7 congelado (comodín), luego 9 entrenado; X 7 ya gastó el de octubre…
      expect(r.days[k('2026-10-07')], DayStatus.frozen);
      expect(r.current, 6); // 5,6,7,8,9 + 12 (sábado y domingo neutros)
      final r2 = computeStreak(
        trainedDays: ks(['2026-10-05', '2026-10-12']), // faltan 7 y 9
        plan: plan,
        usedFreezes: {},
        today: k('2026-10-12'),
      );
      expect(r2.days[k('2026-10-09')], DayStatus.missed);
      expect(r2.current, 1); // solo el lunes 12
      expect(r2.best, 4); // 5,6,7(comodín),8
    });

    test('el comodín se renueva cada mes', () {
      final r = computeStreak(
        trainedDays: ks(['2026-09-28', '2026-10-05']), // faltan X 30 sep y V 2 oct
        plan: plan,
        usedFreezes: {},
        today: k('2026-10-05'),
      );
      expect(r.newFreezes, {'2026-09': k('2026-09-30'), '2026-10': k('2026-10-02')});
      expect(r.current, 6);
    });

    test('un comodín ya gastado (guardado) se respeta y no se vuelve a gastar', () {
      final r = computeStreak(
        trainedDays: ks(['2026-10-19', '2026-10-23']),
        plan: plan,
        usedFreezes: {'2026-10': k('2026-10-21')},
        today: k('2026-10-23'),
      );
      expect(r.days[k('2026-10-21')], DayStatus.frozen);
      expect(r.newFreezes, isEmpty);
      expect(r.current, 5);
    });

    test('hoy toca entrenar y aún no lo has hecho: pendiente, no rompe', () {
      final r = computeStreak(
        trainedDays: ks(['2026-10-23']),
        plan: plan,
        usedFreezes: {},
        today: k('2026-10-26'), // lunes
      );
      expect(r.days[k('2026-10-26')], DayStatus.pending);
      expect(r.current, 1);
      expect(r.newFreezes, isEmpty);
    });

    test('entrenar un día sin plan o de descanso también suma', () {
      final r = computeStreak(
        trainedDays: ks(['2026-10-24', '2026-10-25']), // sábado y domingo
        plan: plan,
        usedFreezes: {},
        today: k('2026-10-25'),
      );
      expect(r.current, 2);
    });

    test('sin plan: solo cuentan los días entrenados y nunca se rompe', () {
      final r = computeStreak(
        trainedDays: ks(['2026-10-01', '2026-10-10']),
        plan: const {},
        usedFreezes: {},
        today: k('2026-10-27'),
      );
      expect(r.current, 2);
    });
  });
}

extension<T> on T {
  R let<R>(R Function(T) f) => f(this);
}
