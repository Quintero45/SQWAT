import 'set_type.dart';

/// Fórmulas y reglas de progresión (tareas 1.16 y 1.19), en Dart puro: se prueban
/// sin Flutter ni BD.
///
/// Aprenderás:
/// - **Epley**: 1RM estimado = kg × (1 + reps / 30). Con 1 rep, el 1RM es el peso.
/// - **Doble progresión simple**: si la última vez completaste las reps objetivo,
///   toca subir (+2,5 kg; si el ejercicio es con tu peso, +1 rep). Si no, repite.
abstract final class Progression {
  static const kgStep = 2.5;

  static double e1rm(double kg, int reps) {
    if (kg <= 0 || reps <= 0) return 0;
    if (reps == 1) return kg;
    return kg * (1 + reps / 30);
  }

  /// Redondea al múltiplo de 0,5 kg más cercano (discos reales).
  static double roundKg(double kg) => (kg * 2).round() / 2;

  /// Sugerencia para la siguiente vez a partir de lo que hiciste la última.
  ///
  /// [previous] son las series válidas (sin calentamiento) de la última sesión.
  static Suggestion suggest({
    required List<PrevSet> previous,
    required int targetReps,
    double? plannedKg,
  }) {
    final work = previous.where((s) => s.type.countsForStats).toList();
    if (work.isEmpty) {
      return Suggestion(kg: plannedKg ?? 0, reps: targetReps, reason: SuggestReason.firstTime);
    }
    final best = work.reduce((a, b) => b.kg > a.kg || (b.kg == a.kg && b.reps > a.reps) ? b : a);
    final hitAll = work.every((s) => s.reps >= targetReps);
    if (!hitAll) {
      return Suggestion(kg: best.kg, reps: targetReps, reason: SuggestReason.repeat);
    }
    if (best.kg <= 0) {
      // Peso corporal: sube una rep.
      return Suggestion(kg: 0, reps: best.reps + 1, reason: SuggestReason.addRep);
    }
    return Suggestion(
      kg: roundKg(best.kg + kgStep),
      reps: targetReps,
      reason: SuggestReason.addWeight,
    );
  }
}

enum SuggestReason { firstTime, repeat, addWeight, addRep }

class Suggestion {
  const Suggestion({required this.kg, required this.reps, required this.reason});
  final double kg;
  final int reps;
  final SuggestReason reason;

  bool get isIncrease => reason == SuggestReason.addWeight || reason == SuggestReason.addRep;
}

/// Serie de una sesión anterior (lo mínimo para sugerir).
class PrevSet {
  const PrevSet({required this.kg, required this.reps, this.type = SetType.normal});
  final double kg;
  final int reps;
  final SetType type;
}

/// "82,5" / "80" — coma decimal, sin ceros sobrantes.
String fmtKg(double kg) {
  final r = (kg * 10).round() / 10;
  final s = r == r.roundToDouble() ? r.toStringAsFixed(0) : r.toStringAsFixed(1);
  return s.replaceAll('.', ',');
}
