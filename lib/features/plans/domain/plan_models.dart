import 'dart:convert';

/// Regla de progresión editable de un plan (plans.progression_json).
class PlanProgression {
  const PlanProgression({
    this.type = 'lineal',
    this.incrementKg = 2.5,
    this.condition = 'all_reps',
    this.deloadPct = -10,
    this.enabled = true,
  });

  factory PlanProgression.fromJson(String raw) {
    final m = jsonDecode(raw) as Map<String, dynamic>;
    return PlanProgression(
      type: m['type'] as String? ?? 'lineal',
      incrementKg: (m['increment_kg'] as num?)?.toDouble() ?? 2.5,
      condition: m['condition'] as String? ?? 'all_reps',
      deloadPct: (m['deload_pct'] as num?)?.toDouble() ?? -10,
      enabled: m['enabled'] as bool? ?? true,
    );
  }

  final String type;
  final double incrementKg;
  final String condition;
  final double deloadPct;
  final bool enabled;

  PlanProgression copyWith({double? incrementKg, double? deloadPct, bool? enabled}) =>
      PlanProgression(
        type: type,
        incrementKg: incrementKg ?? this.incrementKg,
        condition: condition,
        deloadPct: deloadPct ?? this.deloadPct,
        enabled: enabled ?? this.enabled,
      );

  String toJson() => jsonEncode({
    'type': type,
    'increment_kg': incrementKg,
    'condition': condition,
    'deload_pct': deloadPct,
    'enabled': enabled,
  });
}

/// Ejercicio dentro de una sesión de plan (plan_sessions.payload_json).
class PlanItem {
  const PlanItem(this.exerciseId, this.sets, this.reps, this.restSec);

  factory PlanItem.fromMap(Map<String, dynamic> m) =>
      PlanItem(m['exerciseId'] as String, m['sets'] as int, m['reps'] as int, m['restSec'] as int);

  final String exerciseId;
  final int sets;
  final int reps;
  final int restSec;

  Map<String, Object> toMap() => {
    'exerciseId': exerciseId,
    'sets': sets,
    'reps': reps,
    'restSec': restSec,
  };

  static List<PlanItem> listFromJson(String raw) => [
    for (final m in (jsonDecode(raw) as List<dynamic>).cast<Map<String, dynamic>>())
      PlanItem.fromMap(m),
  ];

  static String listToJson(List<PlanItem> items) => jsonEncode([for (final i in items) i.toMap()]);
}
