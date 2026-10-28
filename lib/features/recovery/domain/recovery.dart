import 'dart:math' as math;

/// Recuperación (tarea 4.5) — ORIENTATIVA, no es un diagnóstico.
///
/// Aprenderás: un modelo sencillo de "fatiga que se disipa". Cada serie de
/// trabajo suma fatiga a sus músculos (principal 1, secundario 0,5) y esa
/// fatiga cae de forma exponencial con el tiempo (vida media ≈ 21 h).
/// Dormir poco o tener poca energía la hace caer más despacio.
enum MuscleState { ready, recovering, fatigued }

class Stimulus {
  const Stimulus(this.muscle, this.weight, this.at);
  final String muscle;

  /// 1 = músculo principal, 0,5 = secundario.
  final double weight;
  final DateTime at;
}

abstract final class Recovery {
  /// Constante de tiempo de la caída (horas).
  static const tau = 30.0;
  static const fatiguedAt = 4.0;
  static const recoveringAt = 1.5;

  /// Sesiones terminadas necesarias para mostrar el mapa (F15-04).
  static const minSessions = 2;

  /// Factor por sueño/energía de hoy: >1 = recuperas más lento.
  static double factor({double? sleepHours, int? sleepQuality, int? energy}) {
    var f = 1.0;
    if ((sleepHours != null && sleepHours < 6) || (sleepQuality != null && sleepQuality <= 1)) {
      f *= 1.25;
    }
    if (energy != null && energy <= 2) f *= 1.15;
    return f;
  }

  /// Fatiga acumulada por músculo en [now].
  static Map<String, double> fatigue(Iterable<Stimulus> s, DateTime now, {double factor = 1}) {
    final out = <String, double>{};
    for (final x in s) {
      final h = now.difference(x.at).inMinutes / 60;
      if (h < 0) continue;
      out[x.muscle] = (out[x.muscle] ?? 0) + x.weight * math.exp(-h / (tau * factor));
    }
    return out;
  }

  static MuscleState stateOf(double f) => f >= fatiguedAt
      ? MuscleState.fatigued
      : f >= recoveringAt
      ? MuscleState.recovering
      : MuscleState.ready;

  /// Estado de cada músculo de [muscles] (los no trabajados están listos).
  static Map<String, MuscleState> map(
    Iterable<Stimulus> s,
    DateTime now, {
    required List<String> muscles,
    double factor = 1,
  }) {
    final f = fatigue(s, now, factor: factor);
    return {for (final m in muscles) m: stateOf(f[m] ?? 0)};
  }

  /// Qué entrenar hoy: la rutina con más músculos principales listos.
  /// Empate → la que hace más tiempo que no haces. `null` si nada está ≥50 % listo.
  static RoutineSuggestion? suggest(
    List<RoutineCandidate> routines,
    Map<String, MuscleState> states,
  ) {
    RoutineSuggestion? best;
    for (final r in routines) {
      if (r.primary.isEmpty) continue;
      var score = 0.0;
      for (final m in r.primary) {
        score += switch (states[m] ?? MuscleState.ready) {
          MuscleState.ready => 1,
          MuscleState.recovering => 0.5,
          MuscleState.fatigued => 0,
        };
      }
      score /= r.primary.length;
      final ready = [
        for (final m in r.primary)
          if ((states[m] ?? MuscleState.ready) == MuscleState.ready) m,
      ];
      final better =
          best == null ||
          score > best.score + 1e-9 ||
          ((score - best.score).abs() < 1e-9 && _older(r.lastDone, best.routine.lastDone));
      if (better) best = RoutineSuggestion(r, score, ready);
    }
    return best != null && best.score >= 0.5 ? best : null;
  }

  static bool _older(DateTime? a, DateTime? b) =>
      a == null ? b != null : (b != null && a.isBefore(b));
}

class RoutineCandidate {
  const RoutineCandidate({
    required this.id,
    required this.name,
    required this.primary,
    this.lastDone,
  });
  final String id;
  final String name;

  /// Músculos principales, de más a menos series.
  final List<String> primary;
  final DateTime? lastDone;
}

class RoutineSuggestion {
  const RoutineSuggestion(this.routine, this.score, this.ready);
  final RoutineCandidate routine;
  final double score;
  final List<String> ready;
}

enum LoadLevel { low, normal, high }

/// Carga semanal (tonelaje de series de trabajo) y aviso de descarga (tarea 4.6).
class WeeklyLoad {
  /// [weeks]: tonelaje por semana, de la más antigua a la actual (8 semanas).
  const WeeklyLoad(this.weeks, this.isoWeeks, {this.weekday = 7});
  final List<double> weeks;
  final List<int> isoWeeks;

  /// Día de la semana actual (1 = lunes): "BAJA" solo se dice a partir del viernes.
  final int weekday;

  static const deloadPct = 40;
  static const highRatio = 1.15;

  double get current => weeks.last;

  /// Media de las 3 semanas anteriores con entreno.
  double get _prev3 {
    final p = [
      for (final w in weeks.sublist(math.max(0, weeks.length - 4), weeks.length - 1))
        if (w > 0) w,
    ];
    return p.isEmpty ? 0 : p.reduce((a, b) => a + b) / p.length;
  }

  LoadLevel get level {
    if (deloadWeeks >= 3) return LoadLevel.high;
    final p = _prev3;
    if (p == 0) return LoadLevel.normal;
    final r = current / p;
    return r > 1.25
        ? LoadLevel.high
        : r < 0.6 && weekday >= 5
        ? LoadLevel.low
        : LoadLevel.normal;
  }

  /// Base: media de las semanas 4–7 atrás con entreno.
  double get baseline {
    final b = [
      for (final w in weeks.sublist(0, math.max(0, weeks.length - 3)))
        if (w > 0) w,
    ];
    return b.isEmpty ? 0 : b.reduce((a, b) => a + b) / b.length;
  }

  /// Semanas seguidas (contando la actual) por encima de la base ×1,15.
  int get deloadWeeks {
    final b = baseline;
    if (b == 0) return 0;
    var n = 0;
    for (final w in weeks.reversed) {
      if (w > b * highRatio) {
        n++;
      } else {
        break;
      }
    }
    return n;
  }

  bool get suggestDeload => deloadWeeks >= 3;

  /// Las 4 últimas barras (S41…S44) normalizadas 0–1.
  List<double> get bars {
    final last = weeks.sublist(math.max(0, weeks.length - 4));
    final mx = last.fold<double>(0, math.max);
    return [for (final w in last) mx == 0 ? 0 : w / mx];
  }
}

/// Media del sueño para prellenar la hoja (F15-02): horas redondeadas y horas de cama.
class SleepDefaults {
  const SleepDefaults({
    required this.hours,
    required this.quality,
    required this.bed,
    required this.wake,
  });
  final int hours;
  final int quality;
  final int bed;
  final int wake;

  static const fallback = SleepDefaults(hours: 7, quality: 3, bed: 23 * 60 + 40, wake: 7 * 60);

  /// Horas entre acostarse y levantarse (minutos desde medianoche).
  static double between(int bed, int wake) => ((wake - bed) % (24 * 60)) / 60;
}
