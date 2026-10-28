/// Cálculos de estadísticas en Dart puro (Hoy, Progreso, Logros).
///
/// Aprenderás: separar "qué se calcula" de "de dónde salen los datos" permite
/// probar la racha o los logros con listas inventadas, sin BD.
library;

DateTime dayOf(DateTime d) => DateTime(d.year, d.month, d.day);

/// Lunes de la semana de [d].
DateTime weekStart(DateTime d) => dayOf(d).subtract(Duration(days: d.weekday - 1));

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
