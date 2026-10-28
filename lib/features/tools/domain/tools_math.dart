/// Cálculos de las herramientas F12 (1RM, discos, calentamiento). Dart puro.
///
/// Aprenderás: fórmulas clásicas de fuerza y un algoritmo voraz (greedy) para
/// los discos: con discos "canónicos" (25, 20, 15…) coger siempre el más grande
/// que cabe da la combinación con menos discos.
library;

import 'dart:convert';

enum OneRmFormula { epley, brzycki }

abstract final class OneRm {
  /// 1RM estimado. Epley: kg·(1 + reps/30). Brzycki: kg·36/(37 − reps).
  static double estimate(double kg, int reps, {OneRmFormula f = OneRmFormula.epley}) {
    if (reps <= 1 || kg <= 0) return kg;
    return switch (f) {
      OneRmFormula.epley => kg * (1 + reps / 30),
      OneRmFormula.brzycki => reps >= 37 ? kg * 36 : kg * 36 / (37 - reps),
    };
  }

  /// Filas de la tabla de porcentajes con su rango de reps orientativo.
  static const table = <(int pct, int minReps, int maxReps)>[
    (95, 2, 2),
    (90, 3, 4),
    (85, 5, 6),
    (80, 7, 8),
    (75, 9, 10),
    (70, 11, 12),
  ];

  /// Índice de la fila que corresponde a [reps] (para resaltarla).
  static int rowFor(int reps) {
    for (final (i, r) in table.indexed) {
      if (reps <= r.$3) return i;
    }
    return table.length - 1;
  }

  /// Redondeo a 0,5 kg (lo que se puede cargar con discos de 0,25 por lado… o casi).
  static double half(double kg) => (kg * 2).round() / 2;
}

/// Un tipo de disco disponible: [kg] y cuántos hay POR LADO.
class PlateStock {
  const PlateStock(this.kg, this.perSide);

  final double kg;
  final int perSide;

  static List<PlateStock> fromJson(String json) => [
    for (final m in (jsonDecode(json) as List<dynamic>).cast<Map<String, dynamic>>())
      PlateStock((m['kg'] as num).toDouble(), (m['count'] as num).toInt()),
  ]..sort((a, b) => b.kg.compareTo(a.kg));

  static String toJson(List<PlateStock> l) => jsonEncode([
    for (final p in l) {'kg': p.kg, 'count': p.perSide},
  ]);
}

class PlateResult {
  const PlateResult({required this.perSide, required this.loaded, required this.target});

  /// Discos de UN lado, del más pesado al más ligero: (kg, cuántos).
  final List<(double, int)> perSide;

  /// Peso total que se consigue (barra incluida).
  final double loaded;
  final double target;

  bool get exact => (loaded - target).abs() < 0.01;
  int get plateCount => perSide.fold(0, (a, p) => a + p.$2);
}

abstract final class Plates {
  /// Como en Figma (100 kg → 25 + 10 + 5): primero se intenta sin discos de 15 kg
  /// (los menos habituales en un gimnasio); si así no sale exacto, se usan todos.
  static PlateResult solve(double target, double bar, List<PlateStock> stock) {
    final no15 = _greedy(target, bar, [
      for (final p in stock)
        if (p.kg != 15) p,
    ]);
    if (no15.exact || !stock.any((p) => p.kg == 15 && p.perSide > 0)) return no15;
    final all = _greedy(target, bar, stock);
    return all.exact || all.loaded > no15.loaded ? all : no15;
  }

  static PlateResult _greedy(double target, double bar, List<PlateStock> stock) {
    var side = (target - bar) / 2;
    final out = <(double, int)>[];
    if (side > 0) {
      for (final p in [...stock]..sort((a, b) => b.kg.compareTo(a.kg))) {
        if (p.kg <= 0) continue;
        var n = 0;
        while (n < p.perSide && side + 1e-9 >= p.kg) {
          side -= p.kg;
          n++;
        }
        if (n > 0) out.add((p.kg, n));
      }
    }
    final loaded = bar + 2 * out.fold<double>(0, (a, p) => a + p.$1 * p.$2);
    return PlateResult(perSide: out, loaded: loaded, target: target);
  }
}

enum WarmupScheme { short, standard, long }

class WarmupSet {
  const WarmupSet(this.kg, this.reps);

  final double kg;
  final int reps;

  @override
  bool operator ==(Object other) => other is WarmupSet && other.kg == kg && other.reps == reps;

  @override
  int get hashCode => Object.hash(kg, reps);

  @override
  String toString() => '$kg×$reps';
}

abstract final class Warmup {
  static const _schemes = <WarmupScheme, List<(double, int)>>{
    WarmupScheme.short: [(0.6, 5), (0.85, 2)],
    WarmupScheme.standard: [(0.5, 5), (0.7, 3), (0.85, 2), (0.92, 1)],
    WarmupScheme.long: [(0.4, 8), (0.55, 5), (0.7, 3), (0.8, 2), (0.88, 1), (0.94, 1)],
  };

  /// Series de aproximación hasta [work] kg: la barra × 10 y luego porcentajes
  /// redondeados HACIA ABAJO a 5 kg (2,5 si el peso es ligero). Sin repetir pesos.
  static List<WarmupSet> build(double work, double bar, WarmupScheme scheme) {
    final out = <WarmupSet>[WarmupSet(bar, 10)];
    if (work <= bar) return out;
    final step = work >= 60 ? 5.0 : 2.5;
    for (final (pct, reps) in _schemes[scheme]!) {
      final kg = ((work * pct) / step + 1e-9).floor() * step;
      if (kg <= out.last.kg || kg >= work) continue;
      out.add(WarmupSet(kg, reps));
    }
    return out;
  }
}
