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
  final known = exerciseZoneLoad[exerciseId];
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
