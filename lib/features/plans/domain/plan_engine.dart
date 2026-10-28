import '../../workout/domain/progression.dart';

/// Resultado de evaluar un ejercicio al cerrar una semana (o una sesión).
class ProgressOutcome {
  const ProgressOutcome({required this.kg, required this.reps, required this.bumped});

  /// Peso base nuevo (NULL = aún sin dato: se usará el último del historial).
  final double? kg;
  final int reps;
  final bool bumped;
}

/// Motor de progresión (tarea 3.2), en Dart puro: lo usan los planes (3.2) y la
/// progresión automática de rutinas (3.8).
///
/// Aprenderás (TDD): primero se escribieron los tests de `plan_engine_test.dart`
/// (subir, repetir, descarga, peso corporal) y después este código, hasta que
/// pasaron. Sin BD ni Flutter: cada regla se prueba en milisegundos.
abstract final class PlanEngine {
  /// Semana del plan (1…) para [today] si la semana 1 empezó el lunes [start].
  static int weekFor(DateTime start, DateTime today) {
    final a = DateTime.utc(start.year, start.month, start.day);
    final b = DateTime.utc(today.year, today.month, today.day);
    final days = b.difference(a).inDays;
    return days < 0 ? 1 : days ~/ 7 + 1;
  }

  /// Primer día (lunes) de la semana [week] del plan.
  static DateTime weekStartOf(DateTime start, int week) =>
      DateTime(start.year, start.month, start.day + 7 * (week - 1));

  /// Peso de una semana de descarga: base × (1 + pct/100), redondeado a 2,5 kg.
  static double deloadKg(double base, double pct) => roundTo(base * (1 + pct / 100), 2.5);

  /// Redondea a [step] (2,5 kg = el par de discos más pequeño habitual).
  static double roundTo(double kg, double step) => (kg / step).round() * step;

  /// ¿Se cumplió el objetivo? Todas las series de trabajo pedidas con las reps
  /// objetivo y al menos el peso base (si el usuario bajó el peso, no cuenta).
  static bool hitTarget({
    required List<PrevSet> sets,
    required int targetSets,
    required int targetReps,
    double? baseKg,
  }) {
    final work = sets.where((s) => s.type.countsForStats).toList();
    if (work.length < targetSets || work.isEmpty) return false;
    final minKg = (baseKg ?? 0) - 0.01;
    return work.every((s) => s.reps >= targetReps && s.kg >= minKg);
  }

  /// Regla lineal: si cumpliste, +[incrementKg] (o +1 rep si es con tu peso).
  static ProgressOutcome evaluate({
    required List<PrevSet> sets,
    required int targetSets,
    required int targetReps,
    required double incrementKg,
    double? baseKg,
  }) {
    final work = sets.where((s) => s.type.countsForStats).toList();
    if (work.isEmpty) return ProgressOutcome(kg: baseKg, reps: targetReps, bumped: false);
    final topKg = work.map((s) => s.kg).reduce((a, b) => a > b ? a : b);
    final base = baseKg ?? topKg;
    final hit = hitTarget(sets: sets, targetSets: targetSets, targetReps: targetReps, baseKg: base);
    if (!hit) return ProgressOutcome(kg: base, reps: targetReps, bumped: false);
    if (base <= 0) return ProgressOutcome(kg: base, reps: targetReps + 1, bumped: true);
    return ProgressOutcome(
      kg: Progression.roundKg(base + incrementKg),
      reps: targetReps,
      bumped: true,
    );
  }
}
