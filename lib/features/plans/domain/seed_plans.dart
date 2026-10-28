import 'plan_models.dart';

/// Planes seed (decisión de Miller, Fase 3): conservadores y editables.
/// Lineal +2,5 kg si completas todas las reps; descarga −10 % en semanas 4 y 8.
///
/// Aprenderás: los datos de catálogo viven en código (como el catálogo de
/// logros) y se copian a la BD una vez; así la BD puede editarlos sin perder
/// el original.

const fullBodyA = [
  PlanItem('squat_back', 3, 5, 180),
  PlanItem('bench_press', 3, 5, 180),
  PlanItem('barbell_row', 3, 8, 120),
  PlanItem('face_pull', 3, 12, 60),
];
const fullBodyB = [
  PlanItem('deadlift', 3, 5, 180),
  PlanItem('overhead_press', 3, 5, 180),
  PlanItem('lat_pulldown', 3, 10, 90),
  PlanItem('hip_thrust', 3, 10, 90),
];
const fullBodyC = [
  PlanItem('squat_front', 3, 6, 150),
  PlanItem('bench_press_incline_db', 3, 8, 120),
  PlanItem('seated_cable_row', 3, 10, 90),
  PlanItem('leg_curl', 3, 12, 60),
];

const upperA = [
  PlanItem('bench_press', 4, 5, 180),
  PlanItem('barbell_row', 4, 6, 150),
  PlanItem('overhead_press', 3, 8, 120),
  PlanItem('lat_pulldown', 3, 10, 90),
  PlanItem('triceps_pushdown', 3, 12, 60),
];
const lowerA = [
  PlanItem('squat_back', 4, 5, 180),
  PlanItem('deadlift_romanian', 3, 8, 120),
  PlanItem('leg_press', 3, 10, 90),
  PlanItem('leg_curl', 3, 12, 60),
  PlanItem('calf_raise_standing', 3, 12, 60),
];
const upperB = [
  PlanItem('overhead_press', 4, 5, 180),
  PlanItem('pull_up', 4, 6, 150),
  PlanItem('bench_press_incline_db', 3, 10, 90),
  PlanItem('seated_cable_row', 3, 10, 90),
  PlanItem('biceps_curl_bar', 3, 12, 60),
];
const lowerB = [
  PlanItem('deadlift', 3, 5, 180),
  PlanItem('squat_front', 3, 8, 120),
  PlanItem('split_squat_bulgarian', 3, 10, 90),
  PlanItem('leg_extension', 3, 12, 60),
  PlanItem('hip_thrust', 3, 10, 90),
];

const pushA = [
  PlanItem('bench_press', 4, 5, 180),
  PlanItem('overhead_press', 3, 8, 120),
  PlanItem('bench_press_incline_db', 3, 10, 90),
  PlanItem('lateral_raise', 3, 15, 60),
  PlanItem('triceps_pushdown', 3, 12, 60),
];
const pullA = [
  PlanItem('deadlift', 3, 5, 180),
  PlanItem('pull_up', 3, 8, 120),
  PlanItem('barbell_row', 3, 8, 120),
  PlanItem('face_pull', 3, 15, 60),
  PlanItem('biceps_curl_bar', 3, 12, 60),
];
const legsA = [
  PlanItem('squat_back', 4, 5, 180),
  PlanItem('leg_press', 3, 10, 90),
  PlanItem('deadlift_romanian', 3, 10, 120),
  PlanItem('leg_curl', 3, 12, 60),
  PlanItem('calf_raise_standing', 4, 12, 60),
];
const pushB = [
  PlanItem('overhead_press', 4, 5, 180),
  PlanItem('bench_press_db', 3, 10, 90),
  PlanItem('dips', 3, 10, 90),
  PlanItem('chest_fly_cable', 3, 15, 60),
  PlanItem('skull_crusher', 3, 12, 60),
];
const pullB = [
  PlanItem('barbell_row', 4, 6, 150),
  PlanItem('lat_pulldown', 3, 10, 90),
  PlanItem('db_row', 3, 10, 90),
  PlanItem('rear_delt_fly', 3, 15, 60),
  PlanItem('hammer_curl', 3, 12, 60),
];
const legsB = [
  PlanItem('squat_front', 4, 6, 150),
  PlanItem('hip_thrust', 3, 10, 90),
  PlanItem('split_squat_bulgarian', 3, 10, 90),
  PlanItem('leg_extension', 3, 15, 60),
  PlanItem('calf_raise_standing', 4, 15, 60),
];

const seedPlans = [
  SeedPlan(
    id: 'fullbody_3',
    name: 'Full body 3 días',
    days: {
      1: ('Full body A', fullBodyA),
      3: ('Full body B', fullBodyB),
      5: ('Full body C', fullBodyC),
    },
  ),
  SeedPlan(
    id: 'upper_lower_4',
    name: 'Upper/Lower 4 días',
    tag: 'popular',
    days: {
      1: ('Torso A', upperA),
      2: ('Pierna A', lowerA),
      4: ('Torso B', upperB),
      5: ('Pierna B', lowerB),
    },
  ),
  SeedPlan(
    id: 'ppl_6',
    name: 'PPL 6 días',
    days: {
      1: ('Empuje A', pushA),
      2: ('Tirón A', pullA),
      3: ('Pierna A', legsA),
      4: ('Empuje B', pushB),
      5: ('Tirón B', pullB),
      6: ('Pierna B', legsB),
    },
  ),
];
