import 'progression.dart';
import 'set_type.dart';

/// Tipos de récord (coinciden con `personal_records.kind`).
enum PrKind {
  e1rm('e1rm'),
  maxKg('max_kg'),
  repsAtKg('reps_at_kg');

  const PrKind(this.code);
  final String code;

  static PrKind fromCode(String c) => values.firstWhere((k) => k.code == c);
}

/// Récord vigente (lo que ya hay en la BD).
class PrRecord {
  const PrRecord({required this.kind, required this.value, this.kg});
  final PrKind kind;
  final double value;

  /// Solo para [PrKind.repsAtKg].
  final double? kg;
}

/// Récord batido por una serie.
class PrHit {
  const PrHit({required this.kind, required this.value, this.previous, this.kg});
  final PrKind kind;
  final double value;
  final double? previous;
  final double? kg;

  double get delta => value - (previous ?? 0);
}

/// Detección de récords (tarea 1.19).
///
/// Aprenderás:
/// - La PRIMERA vez que haces un ejercicio no es "récord": no había marca que batir.
///   Así no celebramos cada serie de un principiante (eso cansa y quita valor).
/// - El calentamiento nunca cuenta.
/// - Se compara con un pequeño margen para no celebrar por errores de coma flotante.
abstract final class PrDetector {
  static const _eps = 0.01;

  static List<PrHit> detect({
    required double kg,
    required int reps,
    required SetType type,
    required List<PrRecord> current,
  }) {
    if (!type.countsForStats || reps <= 0 || kg <= 0 || current.isEmpty) return const [];
    final hits = <PrHit>[];
    PrRecord? find(PrKind k, [double? atKg]) {
      for (final r in current) {
        if (r.kind == k && (atKg == null || (r.kg != null && (r.kg! - atKg).abs() < _eps))) {
          return r;
        }
      }
      return null;
    }

    final e = Progression.e1rm(kg, reps);
    final prevE = find(PrKind.e1rm);
    if (prevE != null && e > prevE.value + _eps) {
      hits.add(PrHit(kind: PrKind.e1rm, value: e, previous: prevE.value));
    }
    final prevMax = find(PrKind.maxKg);
    if (prevMax != null && kg > prevMax.value + _eps) {
      hits.add(PrHit(kind: PrKind.maxKg, value: kg, previous: prevMax.value));
    }
    final prevReps = find(PrKind.repsAtKg, kg);
    if (prevReps != null && reps > prevReps.value + _eps) {
      hits.add(
        PrHit(kind: PrKind.repsAtKg, value: reps.toDouble(), previous: prevReps.value, kg: kg),
      );
    }
    return hits;
  }

  /// Récords que hay que guardar tras una serie (incluye la primera marca).
  static List<PrRecord> updated({
    required double kg,
    required int reps,
    required SetType type,
    required List<PrRecord> current,
  }) {
    if (!type.countsForStats || reps <= 0 || kg <= 0) return const [];
    final out = <PrRecord>[];
    double? cur(PrKind k, [double? atKg]) {
      for (final r in current) {
        if (r.kind == k && (atKg == null || (r.kg != null && (r.kg! - atKg).abs() < _eps))) {
          return r.value;
        }
      }
      return null;
    }

    final e = Progression.e1rm(kg, reps);
    if ((cur(PrKind.e1rm) ?? -1) < e - _eps) out.add(PrRecord(kind: PrKind.e1rm, value: e));
    if ((cur(PrKind.maxKg) ?? -1) < kg - _eps) out.add(PrRecord(kind: PrKind.maxKg, value: kg));
    if ((cur(PrKind.repsAtKg, kg) ?? -1) < reps - _eps) {
      out.add(PrRecord(kind: PrKind.repsAtKg, value: reps.toDouble(), kg: kg));
    }
    return out;
  }
}
