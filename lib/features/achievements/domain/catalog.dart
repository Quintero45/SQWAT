/// Catálogo de logros (F08-01) en código: cada logro es una regla pura sobre
/// [AchievementFacts]. Añadir uno = añadir una línea; la pantalla y el "X de N"
/// salen solos del tamaño de [achievementCatalog].
///
/// Aprenderás: el patrón "estrategia" — una lista de objetos con la misma forma
/// (id, textos, regla) evita un `switch` gigante y se prueba sin base de datos.
library;

import '../../stats/domain/stats.dart';

/// Datos del historial que necesitan las reglas.
class AchievementFacts {
  const AchievementFacts({
    required this.sessions,
    required this.now,
    this.prDates = const [],
    this.maxKgByExercise = const {},
    this.bestStreak = 0,
    this.freezesUsed = 0,
    this.bodyWeights = 0,
    this.measurements = 0,
    this.photos = 0,
    this.distinctExercises = 0,
    this.totalSets = 0,
  });

  /// Sesiones terminadas, ordenadas por fecha.
  final List<SessionStat> sessions;
  final DateTime now;

  /// Fecha de cada serie marcada como récord, ordenadas.
  final List<DateTime> prDates;
  final Map<String, double> maxKgByExercise;
  final int bestStreak;
  final int freezesUsed;
  final int bodyWeights;
  final int measurements;
  final int photos;
  final int distinctExercises;
  final int totalSets;
}

/// Básicos para los "clubes" de kilos.
const basicLifts = {'squat_back', 'bench_press', 'deadlift'};

typedef AchievementRule = DateTime? Function(AchievementFacts f);

/// Un logro del catálogo. [rule] devuelve cuándo se consiguió (o `now` si no
/// se puede saber) o `null` si aún no.
class AchievementDef {
  const AchievementDef(this.id, this.title, this.description, this.icon, this.rule);
  final String id;
  final String title;
  final String description;
  final String icon;
  final AchievementRule rule;
}

DateTime? _nth(AchievementFacts f, int n) =>
    f.sessions.length >= n ? f.sessions[n - 1].startedAt : null;

DateTime? _volume(AchievementFacts f, double kg) {
  var acc = 0.0;
  for (final s in f.sessions) {
    acc += s.volumeKg;
    if (acc >= kg) return s.startedAt;
  }
  return null;
}

DateTime? _prs(AchievementFacts f, int n) => f.prDates.length >= n ? f.prDates[n - 1] : null;
DateTime? _when(AchievementFacts f, bool ok) => ok ? f.now : null;
DateTime? _first(AchievementFacts f, bool Function(SessionStat s) test) =>
    f.sessions.where(test).firstOrNull?.startedAt;

DateTime? _club(AchievementFacts f, double kg) =>
    _when(f, f.maxKgByExercise.entries.any((e) => basicLifts.contains(e.key) && e.value >= kg));

/// Primer momento con [weeks] semanas seguidas de al menos [min] entrenos.
DateTime? _weeks(AchievementFacts f, int weeks, {int min = 3}) {
  final byWeek = <DateTime, List<DateTime>>{};
  for (final s in f.sessions) {
    (byWeek[weekStart(s.startedAt)] ??= []).add(s.startedAt);
  }
  final keys = byWeek.keys.toList()..sort();
  var run = 0;
  DateTime? prev;
  for (final k in keys) {
    final ok = byWeek[k]!.length >= min;
    final consecutive =
        prev != null && k.difference(prev).inDays.abs() <= 8 && k.difference(prev).inDays >= 6;
    run = ok ? (consecutive && run > 0 ? run + 1 : 1) : 0;
    prev = k;
    if (run >= weeks) return byWeek[k]![min - 1];
  }
  return null;
}

DateTime? _double(AchievementFacts f) {
  for (var i = 1; i < f.sessions.length; i++) {
    if (dayOf(f.sessions[i].startedAt) == dayOf(f.sessions[i - 1].startedAt)) {
      return f.sessions[i].startedAt;
    }
  }
  return null;
}

DateTime? _weekend(AchievementFacts f) {
  final sats = {
    for (final s in f.sessions.where((s) => s.startedAt.weekday == 6)) dayOf(s.startedAt),
  };
  return _first(
    f,
    (s) =>
        s.startedAt.weekday == 7 &&
        sats.contains(dayOf(s.startedAt).subtract(const Duration(days: 1))),
  );
}

DateTime? _comeback(AchievementFacts f) {
  for (var i = 1; i < f.sessions.length; i++) {
    if (dayOf(f.sessions[i].startedAt).difference(dayOf(f.sessions[i - 1].startedAt)).inDays >=
        14) {
      return f.sessions[i].startedAt;
    }
  }
  return null;
}

DateTime? _veteran(AchievementFacts f) {
  if (f.sessions.isEmpty) return null;
  final first = f.sessions.first.startedAt;
  return _first(f, (s) => s.startedAt.difference(first).inDays >= 365);
}

/// Orden = orden de la rejilla. Los 9 primeros siguen F08-01 tal cual.
final List<AchievementDef> achievementCatalog = [
  // ── Figma F08-01 ──
  AchievementDef(
    'streak7',
    'RACHA 7',
    '7 días sin soltarla.',
    'racha',
    (f) => _when(f, f.bestStreak >= 7),
  ),
  AchievementDef('firstpr', 'PRIMER PR', 'Tu primera marca personal.', 'trofeo', (f) => _prs(f, 1)),
  AchievementDef(
    'vol10',
    '10 T',
    '10 toneladas levantadas en total.',
    'mancuerna',
    (f) => _volume(f, 10000),
  ),
  AchievementDef(
    'early',
    'MADRUGADOR',
    'Entrenaste antes de las 7:00.',
    'energia',
    (f) => _first(f, (s) => s.startedAt.hour < 7),
  ),
  AchievementDef(
    'streak30',
    'RACHA 30',
    '30 días sin soltarla. Bestia.',
    'racha',
    (f) => _when(f, f.bestStreak >= 30),
  ),
  AchievementDef(
    'club150',
    'CLUB 150',
    'Un básico con 150 kg o más.',
    'trofeo',
    (f) => _club(f, 150),
  ),
  AchievementDef(
    's100',
    '100 SESIONES',
    '100 entrenos terminados.',
    'calendario',
    (f) => _nth(f, 100),
  ),
  const AchievementDef('double', 'DOBLE DÍA', 'Dos entrenos el mismo día.', 'repetir', _double),
  AchievementDef(
    'constant',
    'CONSTANTE',
    '4 semanas seguidas con 3 entrenos o más.',
    'corazon',
    (f) => _weeks(f, 4),
  ),
  AchievementDef(
    'club100',
    'CLUB 100',
    'Un básico con 100 kg o más.',
    'trofeo',
    (f) => _club(f, 100),
  ),
  // ── Aprobados por Miller ──
  AchievementDef(
    'first',
    'PRIMERA SESIÓN',
    'Terminaste tu primer entreno.',
    'mancuerna',
    (f) => _nth(f, 1),
  ),
  AchievementDef('s10', '10 SESIONES', '10 entrenos terminados.', 'calendario', (f) => _nth(f, 10)),
  AchievementDef('s50', '50 SESIONES', '50 entrenos terminados.', 'calendario', (f) => _nth(f, 50)),
  AchievementDef(
    'streak100',
    'RACHA 100',
    '100 días de racha. Leyenda.',
    'racha',
    (f) => _when(f, f.bestStreak >= 100),
  ),
  // ── Extras (fidelidad_fase2.md) ──
  AchievementDef('s25', '25 SESIONES', '25 entrenos terminados.', 'calendario', (f) => _nth(f, 25)),
  AchievementDef(
    's250',
    '250 SESIONES',
    '250 entrenos terminados.',
    'calendario',
    (f) => _nth(f, 250),
  ),
  AchievementDef(
    'streak14',
    'RACHA 14',
    'Dos semanas sin fallar.',
    'racha',
    (f) => _when(f, f.bestStreak >= 14),
  ),
  AchievementDef(
    'streak60',
    'RACHA 60',
    '60 días de racha.',
    'racha',
    (f) => _when(f, f.bestStreak >= 60),
  ),
  AchievementDef(
    'vol50',
    '50 T',
    '50 toneladas levantadas en total.',
    'mancuerna',
    (f) => _volume(f, 50000),
  ),
  AchievementDef(
    'vol100',
    '100 T',
    '100 toneladas levantadas en total.',
    'mancuerna',
    (f) => _volume(f, 100000),
  ),
  AchievementDef(
    'vol500',
    '500 T',
    '500 toneladas levantadas en total.',
    'mancuerna',
    (f) => _volume(f, 500000),
  ),
  AchievementDef(
    'vol1000',
    '1000 T',
    'Mil toneladas. Una montaña.',
    'mancuerna',
    (f) => _volume(f, 1000000),
  ),
  AchievementDef('pr10', '10 RÉCORDS', '10 marcas personales.', 'trofeo', (f) => _prs(f, 10)),
  AchievementDef('pr25', '25 RÉCORDS', '25 marcas personales.', 'trofeo', (f) => _prs(f, 25)),
  AchievementDef('pr50', '50 RÉCORDS', '50 marcas personales.', 'trofeo', (f) => _prs(f, 50)),
  AchievementDef('club60', 'CLUB 60', 'Un básico con 60 kg o más.', 'trofeo', (f) => _club(f, 60)),
  AchievementDef(
    'club200',
    'CLUB 200',
    'Un básico con 200 kg o más.',
    'trofeo',
    (f) => _club(f, 200),
  ),
  AchievementDef(
    'night',
    'NOCTÁMBULO',
    'Entrenaste después de las 22:00.',
    'luna',
    (f) => _first(f, (s) => s.startedAt.hour >= 22),
  ),
  const AchievementDef(
    'weekend',
    'FINDE ACTIVO',
    'Sábado y domingo entrenando.',
    'calendario',
    _weekend,
  ),
  AchievementDef(
    'bigday',
    'DÍA GRANDE',
    '10 toneladas en una sola sesión.',
    'mancuerna',
    (f) => _first(f, (s) => s.volumeKg >= 10000),
  ),
  AchievementDef(
    'longsession',
    'MARATÓN',
    '30 series en una sola sesión.',
    'repetir',
    (f) => _first(f, (s) => s.sets >= 30),
  ),
  AchievementDef(
    'sets1000',
    '1000 SERIES',
    'Mil series registradas.',
    'repetir',
    (f) => _when(f, f.totalSets >= 1000),
  ),
  AchievementDef(
    'constant12',
    'IMPARABLE',
    '12 semanas seguidas con 3 entrenos o más.',
    'corazon',
    (f) => _weeks(f, 12),
  ),
  AchievementDef(
    'variety',
    'VARIADO',
    '20 ejercicios distintos.',
    'mancuerna',
    (f) => _when(f, f.distinctExercises >= 20),
  ),
  const AchievementDef(
    'comeback',
    'DE VUELTA',
    'Volviste tras 2 semanas parado.',
    'repetir',
    _comeback,
  ),
  AchievementDef(
    'freeze',
    'SALVADO',
    'El comodín te salvó la racha.',
    'racha',
    (f) => _when(f, f.freezesUsed >= 1),
  ),
  AchievementDef(
    'weight',
    'EN LA BÁSCULA',
    'Primer registro de peso.',
    'bascula',
    (f) => _when(f, f.bodyWeights >= 1),
  ),
  AchievementDef(
    'measure',
    'A MEDIDA',
    'Primera medida corporal.',
    'bascula',
    (f) => _when(f, f.measurements >= 1),
  ),
  AchievementDef(
    'photo',
    'ANTES Y DESPUÉS',
    'Tu primera foto de progreso.',
    'energia',
    (f) => _when(f, f.photos >= 1),
  ),
  const AchievementDef('veteran', 'VETERANO', 'Un año entrenando con SQWAT.', 'trofeo', _veteran),
];

/// Evalúa todo el catálogo: id → fecha conseguida.
Map<String, DateTime> evaluateAchievements(AchievementFacts f) => {
  for (final d in achievementCatalog) d.id: ?d.rule(f),
};
