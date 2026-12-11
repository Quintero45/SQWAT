/// Reglas puras de lesiones o molestias (F18-03…06) y del IMC (F18-01).
///
/// Aprenderás: la app NO diagnostica. Solo sabe qué zona carga cada ejercicio
/// (tabla fija + respaldo por músculo) y propone alternativas que cargan menos.
library;

/// Zonas del mapa corporal (Figma F18-03). `_i` = izquierda, `_d` = derecha.
const injuryZones = [
  'cuello', 'hombro_i', 'hombro_d', 'codo_i', 'codo_d', 'muneca_i', 'muneca_d', //
  'cadera_i', 'cadera_d', 'rodilla_i', 'rodilla_d', 'tobillo_i', 'tobillo_d', 'lumbar',
];

/// Zona base sin lado: `rodilla_d` → `rodilla`.
String baseZone(String zone) => zone.replaceAll(RegExp(r'_(i|d)$'), '');

/// Carga que un ejercicio pone sobre una zona.
enum ZoneLoad { none, mid, high }

/// Tabla fija para los ejercicios del seed: id → zona base → carga.
const _hi = ZoneLoad.high;
const _md = ZoneLoad.mid;
const Map<String, Map<String, ZoneLoad>> exerciseZoneLoad = {
  'squat_back': {'rodilla': _hi, 'lumbar': _md, 'cadera': _md, 'tobillo': _md},
  'squat_front': {'rodilla': _hi, 'lumbar': _md, 'muneca': _hi},
  'squat_goblet': {'rodilla': _hi, 'tobillo': _md},
  'leg_press': {'rodilla': _md, 'lumbar': _md},
  'lunge_db': {'rodilla': _hi, 'cadera': _md, 'tobillo': _md},
  'walking_lunge': {'rodilla': _hi, 'cadera': _md, 'tobillo': _md},
  'split_squat_bulgarian': {'rodilla': _hi, 'cadera': _md},
  'step_up': {'rodilla': _hi, 'tobillo': _md},
  'leg_extension': {'rodilla': _hi},
  'leg_curl': {'rodilla': _md},
  'deadlift': {'lumbar': _hi, 'cadera': _md, 'muneca': _md},
  'deadlift_romanian': {'lumbar': _md},
  'deadlift_romanian_db': {'lumbar': _md},
  'good_morning': {'lumbar': _hi, 'cadera': _md},
  'back_extension': {'lumbar': _hi},
  'kettlebell_swing': {'lumbar': _md, 'cadera': _md},
  'hip_thrust': {'cadera': _md},
  'hip_adduction': {'cadera': _hi},
  'hanging_leg_raise': {'cadera': _md, 'hombro': _md},
  'barbell_row': {'lumbar': _hi},
  'farmer_walk': {'muneca': _md, 'cuello': _md, 'lumbar': _md},
  'calf_raise_standing': {'tobillo': _hi},
  'calf_raise_seated': {'tobillo': _md},
  'overhead_press': {'hombro': _hi, 'lumbar': _md, 'muneca': _md},
  'shoulder_press_db': {'hombro': _hi},
  'arnold_press': {'hombro': _hi},
  'upright_row': {'hombro': _hi, 'muneca': _md, 'cuello': _md},
  'lateral_raise': {'hombro': _md},
  'front_raise': {'hombro': _md},
  'dips': {'hombro': _hi, 'codo': _md},
  'bench_dip': {'hombro': _hi, 'codo': _md, 'muneca': _md},
  'bench_press': {'hombro': _md, 'muneca': _md},
  'bench_press_incline': {'hombro': _md, 'muneca': _md},
  'bench_press_db': {'hombro': _md},
  'bench_press_incline_db': {'hombro': _md},
  'bench_press_close_grip': {'codo': _md, 'muneca': _md},
  'push_up': {'muneca': _hi, 'hombro': _md},
  'pullover_db': {'hombro': _hi},
  'pull_up': {'hombro': _md, 'codo': _md},
  'chin_up': {'hombro': _md, 'codo': _md},
  'skull_crusher': {'codo': _hi},
  'overhead_triceps_extension': {'codo': _hi, 'hombro': _md},
  'triceps_pushdown': {'codo': _md},
  'triceps_kickback': {'codo': _md},
  'biceps_curl_bar': {'codo': _md, 'muneca': _md},
  'preacher_curl': {'codo': _hi},
  'hammer_curl': {'codo': _md},
  'plank': {'muneca': _md},
  'ab_wheel_rollout': {'lumbar': _md, 'hombro': _md},
  'crunch': {'cuello': _md},
  'shrug': {'cuello': _hi},
};

/// Respaldo para ejercicios propios o importados: músculo principal → zona.
const _muscleZone = {
  'cuadriceps': 'rodilla',
  'lumbar': 'lumbar',
  'hombros': 'hombro',
  'trapecio': 'cuello',
  'pantorrillas': 'tobillo',
  'aductores': 'cadera',
};

/// Carga de [exerciseId] sobre la zona base [zone]. [primaryMuscles] solo se
/// usa si el ejercicio no está en la tabla.
ZoneLoad loadOn(String exerciseId, String zone, {Iterable<String> primaryMuscles = const []}) {
  final z = baseZone(zone);
  final known =
      exerciseZoneLoad[exerciseId] ??
      exerciseZoneLoad7a[exerciseId] ??
      exerciseZoneLoad7c[exerciseId];
  if (known != null) return known[z] ?? ZoneLoad.none;
  return primaryMuscles.any((m) => _muscleZone[m] == z) ? ZoneLoad.mid : ZoneLoad.none;
}

/// Una zona marcada por el usuario.
class InjuryMark {
  const InjuryMark({required this.zone, this.severity = 'leve', this.chronic = true});

  final String zone;

  /// leve · moderada · fuerte
  final String severity;
  final bool chronic;

  /// Leve = solo avisamos; moderada/fuerte = el plan cambia el ejercicio.
  bool get swaps => severity != 'leve';

  InjuryMark copyWith({String? severity, bool? chronic}) =>
      InjuryMark(zone: zone, severity: severity ?? this.severity, chronic: chronic ?? this.chronic);

  @override
  bool operator ==(Object other) =>
      other is InjuryMark &&
      other.zone == zone &&
      other.severity == severity &&
      other.chronic == chronic;

  @override
  int get hashCode => Object.hash(zone, severity, chronic);
}

/// La marca que más afecta a un ejercicio (null = ninguna lo carga).
InjuryMark? worstMarkFor(
  String exerciseId,
  List<InjuryMark> marks, {
  Iterable<String> primaryMuscles = const [],
}) {
  InjuryMark? best;
  var bestScore = 0;
  for (final m in marks) {
    final load = loadOn(exerciseId, m.zone, primaryMuscles: primaryMuscles);
    if (load == ZoneLoad.none) continue;
    final score = load.index * 10 + const ['leve', 'moderada', 'fuerte'].indexOf(m.severity);
    if (score > bestScore) (best, bestScore) = (m, score);
  }
  return best;
}

/// ¿Cambiaría el plan este ejercicio? Solo si la zona está moderada/fuerte y el
/// ejercicio la carga (fuerte cambia también la carga media).
bool needsSwap(
  String exerciseId,
  List<InjuryMark> marks, {
  Iterable<String> primaryMuscles = const [],
}) => marks.any((m) {
  final load = loadOn(exerciseId, m.zone, primaryMuscles: primaryMuscles);
  return switch (m.severity) {
    'fuerte' => load != ZoneLoad.none,
    'moderada' => load == ZoneLoad.high,
    _ => false,
  };
});

/// Alternativa sugerida (F18-05).
class Alternative {
  const Alternative(this.exerciseId, this.ideal, this.sharedMuscle);

  final String exerciseId;

  /// true = IDEAL (no carga la zona) · false = CON CUIDADO (carga media).
  final bool ideal;
  final String sharedMuscle;
}

/// Alternativas para [exerciseId]: mismos músculos principales, menos carga en
/// las zonas marcadas. [primaries] = id → músculos principales (en orden de %).
List<Alternative> alternativesFor(
  String exerciseId,
  List<InjuryMark> marks,
  Map<String, List<String>> primaries, {
  int max = 3,
}) {
  final mine = primaries[exerciseId] ?? const [];
  if (mine.isEmpty || marks.isEmpty) return const [];
  final out = <(int, Alternative)>[];
  for (final MapEntry(key: id, value: muscles) in primaries.entries) {
    if (id == exerciseId) continue;
    final shared = mine.where(muscles.contains).toList();
    // Si no comparte músculo, aceptamos el de la misma cadena (pierna ↔ pierna).
    final legs = {'cuadriceps', 'gluteos', 'isquios'};
    final sameChain = shared.isEmpty && mine.any(legs.contains) && muscles.any(legs.contains)
        ? muscles.first
        : null;
    if (shared.isEmpty && sameChain == null) continue;
    final worst = marks
        .map((m) => loadOn(id, m.zone, primaryMuscles: muscles))
        .fold(ZoneLoad.none, (a, b) => b.index > a.index ? b : a);
    if (worst == ZoneLoad.high) continue;
    final ideal = worst == ZoneLoad.none;
    final score =
        (ideal ? 100 : 0) + (shared.isNotEmpty ? 20 : 0) - mine.indexOf(shared.firstOrNull ?? '');
    out.add((score, Alternative(id, ideal, shared.firstOrNull ?? sameChain!)));
  }
  out.sort((a, b) => b.$1.compareTo(a.$1));
  return [for (final e in out.take(max)) e.$2];
}

/// F18-06: qué cambiaría un plan con [ids] por las molestias: id → alternativa.
/// Solo zonas moderada/fuerte; la alternativa preferida es IDEAL y fuera del plan.
Map<String, String> planSwaps(
  Iterable<String> ids,
  List<InjuryMark> marks,
  Map<String, List<String>> primaries,
) {
  final inPlan = ids.toSet();
  final out = <String, String>{};
  for (final id in inPlan) {
    if (!needsSwap(id, marks, primaryMuscles: primaries[id] ?? const [])) continue;
    final alts = alternativesFor(id, marks, primaries, max: 6);
    final pick =
        alts.where((a) => !inPlan.contains(a.exerciseId) && a.ideal).firstOrNull ??
        alts.where((a) => !inPlan.contains(a.exerciseId)).firstOrNull;
    if (pick != null) out[id] = pick.exerciseId;
  }
  return out;
}

/// Ejercicios de un plan que cargan alguna zona marcada.
int planLoaded(Iterable<String> ids, List<InjuryMark> marks, Map<String, List<String>> primaries) =>
    ids
        .toSet()
        .where((id) => worstMarkFor(id, marks, primaryMuscles: primaries[id] ?? const []) != null)
        .length;

/// IMC = kg / m². null si falta un dato.
double? bmi(double? kg, double? cm) =>
    kg == null || cm == null || cm < 80 ? null : kg / ((cm / 100) * (cm / 100));

/// Categoría OMS del IMC: 0 bajo · 1 normal · 2 sobrepeso · 3 obesidad.
int bmiBand(double v) => v < 18.5 ? 0 : (v < 25 ? 1 : (v < 30 ? 2 : 3));

/// Posición 0…1 del punto en la barra de 4 segmentos (F18-01): cada segmento
/// es un cuarto y dentro se interpola su rango (15–18,5 · 18,5–25 · 25–30 · 30–40).
double bmiBarPos(double v) {
  const edges = [15.0, 18.5, 25.0, 30.0, 40.0];
  final b = bmiBand(v);
  final t = ((v - edges[b]) / (edges[b + 1] - edges[b])).clamp(0.0, 1.0);
  return (b + t) / 4;
}

/// Fase 7C: zonas de carga de los 11 ejercicios nuevos con banda.
const Map<String, Map<String, ZoneLoad>> exerciseZoneLoad7c = {
  'band_hammer_curl': {'codo': _md},
  'band_reverse_curl': {'codo': _md, 'muneca': _md},
  'band_concentration_curl': {'codo': _md},
  'band_overhead_triceps_ext': {'codo': _md, 'hombro': _md},
  'band_triceps_kickback': {'codo': _md, 'lumbar': _md},
  'band_overhead_press': {'hombro': _md},
  'band_front_raise': {'hombro': _md},
  'band_face_pull': {},
  'band_upright_row': {'hombro': _hi, 'cuello': _md},
  'band_reverse_fly': {'lumbar': _md},
  'band_pushup': {'muneca': _hi, 'hombro': _md},
};

/// Fase 7A: zonas de carga de los 304 ejercicios nuevos (generado desde la propuesta).
const Map<String, Map<String, ZoneLoad>> exerciseZoneLoad7a = {
  'hack_squat': {'rodilla': _hi},
  'pendulum_squat': {'rodilla': _hi},
  'smith_squat': {'rodilla': _hi, 'lumbar': _md},
  'leg_press_single': {'rodilla': _md},
  'leg_press_high_feet': {'rodilla': _md, 'lumbar': _md},
  'leg_press_horizontal': {'rodilla': _md},
  'v_squat': {'rodilla': _hi},
  'belt_squat': {'rodilla': _hi},
  'leg_extension_single': {'rodilla': _hi},
  'leg_curl_seated': {'rodilla': _md},
  'leg_curl_lying': {'rodilla': _md},
  'leg_curl_standing': {'rodilla': _md},
  'nordic_curl': {'rodilla': _hi},
  'hip_abduction': {'cadera': _md},
  'hip_adduction_cable': {'cadera': _md},
  'glute_kickback_machine': {'lumbar': _md},
  'glute_kickback_cable': {'lumbar': _md},
  'hip_thrust_machine': {},
  'hip_thrust_smith': {},
  'glute_bridge_single': {},
  'cable_pull_through': {'lumbar': _md},
  'reverse_hyper': {'lumbar': _md},
  'back_extension_45': {'lumbar': _md},
  'sumo_deadlift': {'lumbar': _hi, 'cadera': _md},
  'trap_bar_deadlift': {'lumbar': _md, 'rodilla': _md},
  'stiff_leg_deadlift': {'lumbar': _hi},
  'single_leg_rdl_db': {'lumbar': _md, 'tobillo': _md},
  'sumo_squat_db': {'rodilla': _md, 'cadera': _md},
  'reverse_lunge': {'rodilla': _md},
  'lateral_lunge': {'rodilla': _md, 'cadera': _md},
  'curtsy_lunge': {'rodilla': _hi},
  'box_squat': {'rodilla': _md, 'lumbar': _md},
  'pause_squat': {'rodilla': _hi, 'lumbar': _md},
  'zercher_squat': {'rodilla': _md, 'lumbar': _md},
  'bodyweight_squat': {'rodilla': _md},
  'jump_squat': {'rodilla': _hi, 'tobillo': _md},
  'pistol_squat': {'rodilla': _hi},
  'wall_sit': {'rodilla': _md},
  'sissy_squat': {'rodilla': _hi},
  'calf_raise_leg_press': {'tobillo': _md},
  'calf_raise_machine': {'tobillo': _md},
  'calf_raise_smith': {'tobillo': _md},
  'calf_raise_single_db': {'tobillo': _md},
  'tibialis_raise': {'tobillo': _md},
  'chest_press_machine': {'hombro': _md},
  'incline_chest_press_machine': {'hombro': _md},
  'decline_chest_press_machine': {'hombro': _md},
  'pec_deck': {'hombro': _hi},
  'smith_bench_press': {'hombro': _md, 'muneca': _md},
  'smith_incline_press': {'hombro': _md},
  'decline_bench_press': {'hombro': _md},
  'decline_press_db': {'hombro': _md},
  'chest_fly_db': {'hombro': _hi},
  'incline_fly_db': {'hombro': _hi},
  'cable_crossover_low': {'hombro': _md},
  'cable_crossover_high': {'hombro': _md},
  'cable_press_single': {'hombro': _md},
  'squeeze_press_db': {},
  'incline_push_up': {'muneca': _md},
  'decline_push_up': {'muneca': _md, 'hombro': _md},
  'knee_push_up': {'muneca': _md},
  'diamond_push_up': {'muneca': _hi, 'codo': _md},
  'dips_chest': {'hombro': _hi},
  'assisted_dip': {'hombro': _md},
  'assisted_pull_up': {'hombro': _md, 'codo': _md},
  'lat_pulldown_close': {'hombro': _md},
  'lat_pulldown_wide': {'hombro': _md},
  'lat_pulldown_underhand': {'codo': _md},
  'lat_pulldown_single': {'hombro': _md},
  'straight_arm_pulldown': {'hombro': _md},
  'machine_row': {},
  'hammer_row_high': {'hombro': _md},
  't_bar_row': {'lumbar': _hi},
  'chest_supported_row_db': {},
  'pendlay_row': {'lumbar': _hi},
  'seal_row': {},
  'cable_row_single': {},
  'cable_row_wide': {},
  'pull_over_machine': {'hombro': _hi},
  'rack_pull': {'lumbar': _md},
  'shrug_db': {'cuello': _md},
  'shrug_machine': {'cuello': _md},
  'superman': {'lumbar': _md},
  'bird_dog': {},
  'dead_hang': {'hombro': _md},
  'scapular_pull_up': {'hombro': _md},
  'shoulder_press_machine': {'hombro': _hi},
  'smith_shoulder_press': {'hombro': _hi},
  'seated_db_press': {'hombro': _hi},
  'push_press': {'hombro': _hi, 'lumbar': _md},
  'landmine_press': {'hombro': _md},
  'lateral_raise_cable': {'hombro': _md},
  'lateral_raise_machine': {'hombro': _md},
  'rear_delt_machine': {},
  'rear_delt_cable': {},
  'front_raise_cable': {'hombro': _md},
  'front_raise_plate': {'hombro': _md},
  'upright_row_cable': {'hombro': _hi},
  'cuban_press': {'hombro': _hi},
  'external_rotation_cable': {},
  'band_pull_apart': {},
  'pike_push_up': {'hombro': _hi, 'muneca': _md},
  'handstand_push_up': {'hombro': _hi, 'muneca': _hi},
  'biceps_curl_db': {'codo': _md},
  'incline_curl_db': {'hombro': _md, 'codo': _md},
  'concentration_curl': {'codo': _md},
  'ez_bar_curl': {'muneca': _md},
  'cable_curl': {'codo': _md},
  'bayesian_curl': {'hombro': _md},
  'machine_curl': {'codo': _md},
  'spider_curl': {'codo': _md},
  'reverse_curl': {'muneca': _md, 'codo': _md},
  'cable_hammer_curl': {'codo': _md},
  'zottman_curl': {'muneca': _md},
  'wrist_curl': {'muneca': _hi},
  'triceps_pushdown_rope': {'codo': _md},
  'triceps_pushdown_single': {'codo': _md},
  'overhead_cable_extension': {'codo': _hi, 'hombro': _md},
  'triceps_extension_machine': {'codo': _md},
  'dip_machine': {'hombro': _md},
  'jm_press': {'codo': _hi},
  'skull_crusher_db': {'codo': _hi},
  'side_plank': {'hombro': _md},
  'dead_bug': {},
  'hollow_hold': {'lumbar': _md},
  'russian_twist': {'lumbar': _hi},
  'bicycle_crunch': {'cuello': _md},
  'reverse_crunch': {'lumbar': _md},
  'leg_raise_lying': {'lumbar': _hi},
  'knee_raise_captain': {'hombro': _md},
  'ab_crunch_machine': {'lumbar': _md},
  'pallof_press': {},
  'cable_woodchop': {'lumbar': _md},
  'mountain_climber': {'muneca': _md},
  'v_up': {'lumbar': _hi},
  'suitcase_carry': {'lumbar': _md},
  'burpee': {'rodilla': _md, 'muneca': _md, 'hombro': _md},
  'thruster_db': {'rodilla': _md, 'hombro': _md},
  'clean_and_press_kb': {'hombro': _md, 'lumbar': _md},
  'goblet_lunge_kb': {'rodilla': _md},
  'turkish_get_up': {'hombro': _hi},
  'sled_push': {'rodilla': _md},
  'treadmill_walk': {'rodilla': _md, 'tobillo': _md},
  'treadmill_run': {'rodilla': _hi, 'tobillo': _hi},
  'stationary_bike': {},
  'elliptical': {},
  'rowing_machine': {'lumbar': _md},
  'stair_climber': {'rodilla': _md},
  'jump_rope': {'tobillo': _hi, 'rodilla': _md},
  'jumping_jacks': {'tobillo': _md},
  'assault_bike': {},
  'pec_deck_rear_grip': {'hombro': _md},
  'chest_press_unilateral_machine': {'hombro': _md},
  'cable_press_standing': {'hombro': _md},
  'cable_fly_single': {'hombro': _md},
  'floor_press_db': {'hombro': _md},
  'floor_press_barbell': {'hombro': _md},
  'wide_grip_bench': {'hombro': _md},
  'incline_pushup': {'hombro': _md},
  'decline_pushup': {'hombro': _md},
  'wide_pushup': {'hombro': _md},
  'archer_pushup': {'hombro': _md},
  'band_chest_press': {'hombro': _md},
  'band_fly': {'hombro': _md},
  'lat_pulldown_neutral': {'hombro': _md},
  'seated_row_machine_wide': {'hombro': _md},
  'low_row_machine': {'hombro': _md},
  'tbar_row_chest': {'hombro': _md},
  'assisted_pullup_machine': {'hombro': _md},
  'face_pull_rope': {'hombro': _md},
  'cable_pullover_rope': {'hombro': _md},
  'renegade_row': {'hombro': _md, 'lumbar': _md},
  'kroc_row': {'hombro': _md, 'lumbar': _md},
  'pendlay_row_v2': {'hombro': _md, 'lumbar': _md},
  'meadows_row': {'hombro': _md, 'lumbar': _md},
  'wide_pullup': {'hombro': _md},
  'neutral_pullup': {'hombro': _md},
  'negative_pullup': {'hombro': _md},
  'scapular_pullup': {'hombro': _md},
  'australian_row_feet_up': {'hombro': _md},
  'band_row': {'hombro': _md},
  'band_pulldown': {'hombro': _md},
  'kb_row': {'hombro': _md},
  'shoulder_press_machine_neutral': {'hombro': _hi},
  'cable_rear_fly': {'hombro': _hi},
  'cable_internal_rotation': {'hombro': _hi},
  'single_arm_db_press': {'hombro': _hi},
  'lean_away_lateral': {'hombro': _hi},
  'rear_delt_fly_db': {'hombro': _hi},
  'y_raise_incline': {'hombro': _hi},
  'behind_neck_press': {'hombro': _hi},
  'pike_pushup': {'hombro': _hi},
  'wall_walk': {'hombro': _hi},
  'band_lateral_raise': {'hombro': _hi},
  'band_external_rotation': {'hombro': _hi},
  'kb_press': {'hombro': _hi},
  'kb_halo': {'hombro': _hi},
  'curl_machine': {'codo': _md},
  'cable_curl_bar': {'codo': _md},
  'cable_curl_rope': {'codo': _md},
  'cable_curl_single': {'codo': _md},
  'cross_body_hammer': {'codo': _md},
  'spider_curl_db': {'codo': _md},
  'drag_curl': {'codo': _md},
  'band_curl': {'codo': _md},
  'pushdown_vbar': {'codo': _md},
  'pushdown_single': {'codo': _md},
  'reverse_grip_pushdown': {'codo': _md},
  'tate_press': {'codo': _md},
  'skull_crusher_ez': {'codo': _md},
  'band_pushdown': {'codo': _md},
  'wrist_curl_db': {'muneca': _md},
  'reverse_wrist_curl': {'muneca': _md},
  'wrist_roller': {'muneca': _md},
  'plate_pinch': {'muneca': _md},
  'leg_press_narrow': {'rodilla': _hi},
  'smith_split_squat': {'rodilla': _hi},
  'vsquat_machine': {'rodilla': _hi},
  'goblet_squat_heels': {'rodilla': _hi},
  'reverse_lunge_db': {'rodilla': _hi},
  'lateral_lunge_db': {'rodilla': _hi},
  'step_up_high': {'rodilla': _hi},
  'front_squat_v2': {'rodilla': _hi},
  'barbell_lunge': {'rodilla': _hi},
  'cossack_squat': {'rodilla': _hi},
  'band_squat': {'rodilla': _hi},
  'kb_goblet_squat': {'rodilla': _hi},
  'standing_leg_curl': {'lumbar': _md},
  'ghr_machine': {'lumbar': _md},
  'slider_leg_curl': {'lumbar': _md},
  'ball_leg_curl': {'lumbar': _md},
  'band_leg_curl': {'lumbar': _md},
  'kb_rdl': {'lumbar': _md},
  'hip_abduction_machine_lean': {'cadera': _md},
  'cable_hip_abduction': {'cadera': _md},
  'db_hip_thrust': {'cadera': _md},
  'single_leg_hip_thrust': {'cadera': _md},
  'b_stance_hip_thrust': {'cadera': _md},
  'frog_pump': {'cadera': _md},
  'fire_hydrant': {'cadera': _md},
  'donkey_kick': {'cadera': _md},
  'clamshell': {'cadera': _md},
  'band_lateral_walk': {'cadera': _md},
  'band_glute_bridge': {'cadera': _md},
  'kb_swing_v2': {'cadera': _md},
  'copenhagen_plank': {'cadera': _md},
  'side_lying_adduction': {'cadera': _md},
  'donkey_calf_raise': {'tobillo': _md},
  'calf_raise_bodyweight': {'tobillo': _md},
  'rotary_torso_machine': {'lumbar': _md},
  'cable_woodchop_high': {'lumbar': _md},
  'cable_woodchop_low': {'lumbar': _md},
  'hanging_knee_raise': {'lumbar': _md},
  'toes_to_bar': {'lumbar': _md},
  'l_sit': {'lumbar': _md},
  'plank_shoulder_tap': {'lumbar': _md},
  'stability_ball_crunch': {'lumbar': _md},
  'ball_pike': {'lumbar': _md},
  'band_pallof': {'lumbar': _md},
  'back_extension_machine': {'lumbar': _hi},
  'hyperextension_45': {'lumbar': _hi},
  'reverse_hyper_floor': {'lumbar': _hi},
  'cable_shrug': {'cuello': _md},
  'trap_bar_shrug': {'cuello': _md},
  'power_clean': {'lumbar': _hi, 'rodilla': _md, 'muneca': _md},
  'hang_clean': {'lumbar': _md, 'muneca': _md},
  'thruster': {'rodilla': _md, 'hombro': _md},
  'db_snatch': {'hombro': _md, 'lumbar': _md},
  'man_maker': {'hombro': _md, 'muneca': _md},
  'bear_crawl': {'muneca': _md},
  'kb_clean': {'lumbar': _md, 'muneca': _md},
  'kb_snatch': {'hombro': _md, 'lumbar': _md},
  'kb_goblet_carry': {},
  'battle_ropes': {'hombro': _md},
  'sled_pull': {'rodilla': _md},
  'med_ball_slam': {'lumbar': _md},
  'wall_ball': {'rodilla': _md, 'hombro': _md},
  'treadmill_incline_walk': {'rodilla': _md, 'tobillo': _md},
  'recumbent_bike': {},
  'spin_bike': {'rodilla': _md},
  'ski_erg': {'hombro': _md},
  'high_knees': {'rodilla': _md, 'tobillo': _md},
  'shadow_boxing': {},
  'outdoor_walk': {},
  'outdoor_run': {'rodilla': _md, 'tobillo': _md},
  'swimming': {'hombro': _md},
  'band_terminal_knee_ext': {},
  'band_ankle_dorsiflexion': {},
  'band_ankle_eversion': {},
  'band_wrist_extension': {},
  'band_shoulder_w': {},
  'quad_set': {},
  'straight_leg_raise': {},
  'heel_slide': {},
  'chin_tuck': {},
  'cat_cow': {},
  'pelvic_tilt': {},
  'wall_slide': {},
  'prone_y_t': {},
  'single_leg_balance': {},
  'spanish_squat': {},
  'eccentric_calf_drop': {},
  'wrist_rotation_db': {},
  'side_lying_ext_rotation': {},
};
