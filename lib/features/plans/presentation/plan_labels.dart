import '../../../l10n/gen/app_localizations.dart';
import '../domain/plan_builder.dart';

/// Fase 7C · Textos de los planes generados (todo sale del ARB).

String goalLabel(AppLocalizations l, String goal) => switch (goal) {
  'fuerza' => l.goalStrength,
  'musculo' => l.goalMuscle,
  'grasa' => l.goalFat,
  _ => l.goalConsistency,
};

String levelLabel(AppLocalizations l, String level) => switch (level) {
  'avanzado' || 'advanced' => l.levelAdvanced,
  'intermedio' || 'intermediate' => l.levelIntermediate,
  _ => l.levelBeginner,
};

String equipmentLabel(AppLocalizations l, String profile) => switch (profile) {
  EquipmentProfiles.casa => l.equipHome,
  EquipmentProfiles.mancuernas => l.equipDumbbells,
  _ => l.equipGym,
};

String equipmentSub(AppLocalizations l, String profile) => switch (profile) {
  EquipmentProfiles.casa => l.equipHomeSub,
  EquipmentProfiles.mancuernas => l.equipDumbbellsSub,
  _ => l.equipGymSub,
};

/// Nombre de un día generado (`full_a`, `push_2`…); clave desconocida → tal cual.
String planDayLabel(AppLocalizations l, String key) => switch (key) {
  'full_a' => l.planDay_full_a,
  'full_b' => l.planDay_full_b,
  'full_c' => l.planDay_full_c,
  'upper_a' => l.planDay_upper_a,
  'upper_b' => l.planDay_upper_b,
  'lower_a' => l.planDay_lower_a,
  'lower_b' => l.planDay_lower_b,
  'push' => l.planDay_push,
  'pull' => l.planDay_pull,
  'legs' => l.planDay_legs,
  'push_2' => l.planDay_push_2,
  'pull_2' => l.planDay_pull_2,
  'legs_2' => l.planDay_legs_2,
  _ => key,
};

/// Nombre de un plan del catálogo; null si [id] no es del catálogo.
String? planCatalogName(AppLocalizations l, String id) => switch (id) {
  'upper_lower_4' => l.planCat_upper_lower_4,
  'fullbody_3' => l.planCat_fullbody_3,
  'cat_inicio_2' => l.planCat_cat_inicio_2,
  'cat_fuerza_3' => l.planCat_cat_fuerza_3,
  'cat_fuerza_4' => l.planCat_cat_fuerza_4,
  'cat_hipertrofia_5' => l.planCat_cat_hipertrofia_5,
  'ppl_6' => l.planCat_ppl_6,
  'cat_grasa_3' => l.planCat_cat_grasa_3,
  'cat_mancuernas_3' => l.planCat_cat_mancuernas_3,
  'cat_mancuernas_4' => l.planCat_cat_mancuernas_4,
  'cat_casa_3' => l.planCat_cat_casa_3,
  'cat_casa_4' => l.planCat_cat_casa_4,
  _ => null,
};

/// Patrón de movimiento en minúsculas, para los avisos.
String patternLabel(AppLocalizations l, String p) => switch (p) {
  'sentadilla' => l.pattern_sentadilla,
  'bisagra' => l.pattern_bisagra,
  'unilateral' => l.pattern_unilateral,
  'ext_cuadriceps' => l.pattern_ext_cuadriceps,
  'curl_femoral' => l.pattern_curl_femoral,
  'gluteo' => l.pattern_gluteo,
  'aductor' => l.pattern_aductor,
  'gemelo' => l.pattern_gemelo,
  'empuje_h' => l.pattern_empuje_h,
  'aperturas' => l.pattern_aperturas,
  'empuje_v' => l.pattern_empuje_v,
  'lateral' => l.pattern_lateral,
  'deltoide_post' => l.pattern_deltoide_post,
  'tiron_h' => l.pattern_tiron_h,
  'tiron_v' => l.pattern_tiron_v,
  'trapecio' => l.pattern_trapecio,
  'biceps' => l.pattern_biceps,
  'antebrazo' => l.pattern_antebrazo,
  'triceps' => l.pattern_triceps,
  'core' => l.pattern_core,
  'lumbar' => l.pattern_lumbar,
  'cardio' => l.pattern_cardio,
  'potencia' => l.pattern_potencia,
  'rehab' => l.pattern_rehab,
  _ => p,
};

String planWarningText(AppLocalizations l, PlanWarning w) {
  final p = patternLabel(l, w.pattern);
  return switch (w.kind) {
    PlanWarningKind.levelRaised => l.planWarnLevel(p),
    PlanWarningKind.patternSwapped => l.planWarnSwap(p),
    PlanWarningKind.slotDropped => l.planWarnDrop(p),
  };
}

/// "3 × 10", "3 × 30 s" o "10 min" (cardio).
String planSetsLabel(AppLocalizations l, PlanEntry e, {required bool timed}) {
  if (e.slot.role == SlotRole.cardio) return l.planSetsMinutes(e.reps ~/ 60);
  return timed ? l.planSetsTime(e.sets, e.reps) : l.planSets(e.sets, e.reps);
}

/// Resumen "Ganar músculo · Intermedio · En casa" de los params de un plan.
String planParamsLine(AppLocalizations l, PlanRequest r) =>
    l.planParamsLine(goalLabel(l, r.goal), levelLabel(l, r.level), equipmentLabel(l, r.equipment));

/// «Torso / Pierna» para 4 días, «Cuerpo completo A/B» para 2… (Figma F23-05).
String planSplitLabel(AppLocalizations l, int days) => switch (days.clamp(2, 6)) {
  2 => l.planSplit_2,
  3 => l.planSplit_3,
  4 => l.planSplit_4,
  5 => l.planSplit_5,
  _ => l.planSplit_6,
};
