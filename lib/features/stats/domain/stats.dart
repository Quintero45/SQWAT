/// Cálculos de estadísticas en Dart puro (Hoy, Progreso, Logros).
///
/// Aprenderás: separar "qué se calcula" de "de dónde salen los datos" permite
/// probar la racha o los logros con listas inventadas, sin BD.
library;

DateTime dayOf(DateTime d) => DateTime(d.year, d.month, d.day);

/// Lunes de la semana de [d].
DateTime weekStart(DateTime d) => dayOf(d).subtract(Duration(days: d.weekday - 1));

/// Racha en días: cuenta desde el primer entreno de la cadena actual hasta hoy.
/// La cadena se rompe si pasan [maxGap] días seguidos o más SIN entrenar
/// (descansar 1–2 días es parte del plan, no rompe la racha).
int streakDays(Iterable<DateTime> sessions, DateTime today, {int maxGap = 3}) {
  final days = sessions.map(dayOf).toSet().toList()..sort();
  if (days.isEmpty) return 0;
  final t = dayOf(today);
  if (t.difference(days.last).inDays >= maxGap) return 0;
  var start = days.last;
  for (var i = days.length - 2; i >= 0; i--) {
    if (start.difference(days[i]).inDays > maxGap) break;
    start = days[i];
  }
  return t.difference(start).inDays + 1;
}

/// Una sesión terminada, reducida a lo que usan las estadísticas.
class SessionStat {
  const SessionStat({required this.startedAt, required this.volumeKg, required this.sets});
  final DateTime startedAt;
  final double volumeKg;
  final int sets;
}

/// Mejor marca por ejercicio.
class BestLift {
  const BestLift({required this.exerciseId, required this.name, required this.maxKg});
  final String exerciseId;
  final String name;
  final double maxKg;
}

/// Definición + estado de un logro (F08).
class Achievement {
  const Achievement({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.unlocked,
    this.unlockedAt,
  });
  final String id;
  final String title;
  final String description;
  final String icon;
  final bool unlocked;
  final DateTime? unlockedAt;
}

/// Calcula los logros a partir del historial.
List<Achievement> computeAchievements({
  required List<SessionStat> sessions,
  required int prCount,
  required DateTime? firstPrAt,
  required double maxLiftKg,
  required int bestStreak,
}) {
  final sorted = [...sessions]..sort((a, b) => a.startedAt.compareTo(b.startedAt));
  DateTime? nth(int n) => sorted.length >= n ? sorted[n - 1].startedAt : null;
  DateTime? volumeAt(double kg) {
    var acc = 0.0;
    for (final s in sorted) {
      acc += s.volumeKg;
      if (acc >= kg) return s.startedAt;
    }
    return null;
  }

  final early = sorted.where((s) => s.startedAt.hour < 7).firstOrNull?.startedAt;
  DateTime? doubleDay;
  for (var i = 1; i < sorted.length; i++) {
    if (dayOf(sorted[i].startedAt) == dayOf(sorted[i - 1].startedAt)) {
      doubleDay = sorted[i].startedAt;
      break;
    }
  }
  Achievement a(String id, String t, String d, String icon, DateTime? at, [bool? on]) =>
      Achievement(
        id: id,
        title: t,
        description: d,
        icon: icon,
        unlocked: on ?? at != null,
        unlockedAt: at,
      );
  return [
    a('first', 'PRIMERA SESIÓN', 'Terminaste tu primer entreno.', 'mancuerna', nth(1)),
    a('streak7', 'RACHA 7', '7 días de racha.', 'racha', null, bestStreak >= 7),
    a('firstpr', 'PRIMER PR', 'Tu primera marca personal.', 'trofeo', firstPrAt),
    a('vol10', '10 T', '10 toneladas levantadas en total.', 'mancuerna', volumeAt(10000)),
    a('early', 'MADRUGADOR', 'Entrenaste antes de las 7:00.', 'energia', early),
    a('streak30', 'RACHA 30', '30 días de racha.', 'racha', null, bestStreak >= 30),
    a('club100', 'CLUB 100', 'Un levantamiento de 100 kg o más.', 'trofeo', null, maxLiftKg >= 100),
    a('club150', 'CLUB 150', 'Un levantamiento de 150 kg o más.', 'trofeo', null, maxLiftKg >= 150),
    a('s10', '10 SESIONES', '10 entrenos terminados.', 'calendario', nth(10)),
    a('s100', '100 SESIONES', '100 entrenos terminados.', 'calendario', nth(100)),
    a('double', 'DOBLE DÍA', 'Dos entrenos el mismo día.', 'repetir', doubleDay),
    a('pr10', '10 RÉCORDS', '10 marcas personales.', 'corazon', null, prCount >= 10),
  ];
}

/// Mejor racha histórica (para logros).
int bestStreak(Iterable<DateTime> sessions, {int maxGap = 3}) {
  final days = sessions.map(dayOf).toSet().toList()..sort();
  if (days.isEmpty) return 0;
  var best = 1;
  var start = days.first;
  for (var i = 1; i < days.length; i++) {
    if (days[i].difference(days[i - 1]).inDays > maxGap) start = days[i];
    final len = days[i].difference(start).inDays + 1;
    if (len > best) best = len;
  }
  return best;
}
