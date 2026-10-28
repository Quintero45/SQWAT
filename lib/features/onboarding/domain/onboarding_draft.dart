/// Respuestas del onboarding mientras el usuario avanza por los pasos (F01).
///
/// Aprenderás: separar "lo que el usuario va eligiendo" (borrador en memoria)
/// de "lo guardado" (BD). Solo al terminar se escribe, en una transacción.
class OnboardingDraft {
  const OnboardingDraft({
    this.goal = 'constancia',
    this.level = 'principiante',
    this.daysPerWeek = 3,
    this.name,
    this.units = 'kg',
    this.bodyweightKg,
  });

  /// fuerza · musculo · constancia · grasa
  final String goal;

  /// principiante · intermedio · avanzado
  final String level;
  final int daysPerWeek;
  final String? name;

  /// kg · lb (en BD siempre se guarda en kg).
  final String units;
  final double? bodyweightKg;

  OnboardingDraft copyWith({
    String? goal,
    String? level,
    int? daysPerWeek,
    String? name,
    String? units,
    double? Function()? bodyweightKg,
  }) => OnboardingDraft(
    goal: goal ?? this.goal,
    level: level ?? this.level,
    daysPerWeek: daysPerWeek ?? this.daysPerWeek,
    name: name ?? this.name,
    units: units ?? this.units,
    bodyweightKg: bodyweightKg == null ? this.bodyweightKg : bodyweightKg(),
  );

  /// Valores por defecto de series/reps/descanso según objetivo y nivel
  /// ("Ajustamos pesos y descansos a tu nivel", F01-04). Regla pura: fácil de testear.
  ({int sets, int reps, int restSec}) get defaults {
    final (reps, rest) = switch (goal) {
      'fuerza' => (5, 180),
      'musculo' => (10, 90),
      'grasa' => (12, 60),
      _ => (10, 90),
    };
    final sets = level == 'principiante' ? 3 : 4;
    return (sets: sets, reps: reps, restSec: rest);
  }
}
