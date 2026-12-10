import '../../injuries/domain/injury_rules.dart';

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
    this.gender,
    this.ageYears,
    this.heightCm,
    this.injuries = const [],
    this.equipment = 'gym',
  });

  /// F01 (Fase 7C): dónde entrenas · gym · mancuernas · casa.
  final String equipment;

  /// F18-01 (opcionales): hombre · mujer · otro · nd.
  final String? gender;
  final int? ageYears;
  final double? heightCm;

  /// F18-03: zonas marcadas.
  final List<InjuryMark> injuries;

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
    String? Function()? gender,
    int? Function()? ageYears,
    double? Function()? heightCm,
    List<InjuryMark>? injuries,
    String? equipment,
  }) => OnboardingDraft(
    equipment: equipment ?? this.equipment,
    gender: gender == null ? this.gender : gender(),
    ageYears: ageYears == null ? this.ageYears : ageYears(),
    heightCm: heightCm == null ? this.heightCm : heightCm(),
    injuries: injuries ?? this.injuries,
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
