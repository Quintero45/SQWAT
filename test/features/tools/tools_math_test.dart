import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/features/tools/domain/tools_math.dart';

void main() {
  const gym = [
    PlateStock(25, 2),
    PlateStock(20, 2),
    PlateStock(15, 2),
    PlateStock(10, 2),
    PlateStock(5, 2),
    PlateStock(2.5, 2),
    PlateStock(1.25, 2),
  ];

  test('1RM: Epley 125×5 → 146 (como Figma) y Brzycki', () {
    expect(OneRm.estimate(125, 5).round(), 146);
    expect(OneRm.estimate(125, 5, f: OneRmFormula.brzycki).round(), 141);
    expect(OneRm.estimate(100, 1), 100);
    expect(OneRm.rowFor(5), 2); // 85 %
    expect(OneRm.rowFor(2), 0);
    expect(OneRm.rowFor(20), 5);
    expect(OneRm.half(OneRm.estimate(125, 5) * 0.95), 138.5);
  });

  test('discos: 100 kg → 25 + 10 + 5 como Figma; el 15 solo si hace falta', () {
    final r = Plates.solve(100, 20, gym);
    expect(r.perSide, [(25.0, 1), (10.0, 1), (5.0, 1)]);
    final no15 = [
      for (final p in gym)
        if (p.kg != 15) p,
    ];
    expect(Plates.solve(100, 20, no15).perSide, [(25.0, 1), (10.0, 1), (5.0, 1)]);
    expect(r.exact, isTrue);
    expect(Plates.solve(140, 20, gym).perSide, [(25.0, 2), (10.0, 1)]);
    expect(Plates.solve(100, 15, gym).perSide, [(25.0, 1), (10.0, 1), (5.0, 1), (2.5, 1)]);
    expect(Plates.solve(62.5, 20, gym).perSide, [(20.0, 1), (1.25, 1)]);
    expect(Plates.solve(20, 20, gym).perSide, isEmpty);
    expect(Plates.solve(101, 20, gym).exact, isFalse);
    final limited = Plates.solve(400, 20, gym);
    expect(limited.exact, isFalse);
    expect(limited.loaded, 20 + 2 * 2 * (25 + 20 + 15 + 10 + 5 + 2.5 + 1.25));
  });

  test('inventario: JSON de ajustes ida y vuelta', () {
    final l = PlateStock.fromJson('[{"kg":5,"count":2},{"kg":25,"count":1}]');
    expect(l.first.kg, 25);
    expect(PlateStock.fromJson(PlateStock.toJson(l)).map((p) => p.kg), [25, 5]);
  });

  test('calentamiento estándar a 125: 20×10, 60×5, 85×3, 105×2, 115×1 (Figma)', () {
    expect(Warmup.build(125, 20, WarmupScheme.standard), const [
      WarmupSet(20, 10),
      WarmupSet(60, 5),
      WarmupSet(85, 3),
      WarmupSet(105, 2),
      WarmupSet(115, 1),
    ]);
    expect(Warmup.build(125, 20, WarmupScheme.short).length, 3);
    expect(Warmup.build(125, 20, WarmupScheme.long).length, 7);
    expect(Warmup.build(20, 20, WarmupScheme.standard), const [WarmupSet(20, 10)]);
    final light = Warmup.build(30, 20, WarmupScheme.standard);
    expect(light.map((s) => s.kg).toSet().length, light.length);
  });
}
