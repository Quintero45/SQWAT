/// Lógica pura de notificaciones (tarea 2.7): presets, horas de silencio y qué
/// avisos programar en los próximos días.
///
/// Aprenderás:
/// - Separar el "qué y cuándo" (aquí, testeable sin Android) del "cómo" (plugin).
/// - Una ventana horaria que cruza medianoche (22:30 → 07:00) se comprueba con un OR.
library;

/// Tipos de aviso, en el orden de F16-04.
enum NotifType { reminder, rest, streak, pr, weekly, recovery }

enum NotifPreset { few, normal, all, custom }

const presetTypes = <NotifPreset, Set<NotifType>>{
  NotifPreset.few: {NotifType.reminder, NotifType.rest},
  NotifPreset.normal: {NotifType.reminder, NotifType.rest, NotifType.streak, NotifType.pr},
  NotifPreset.all: {...NotifType.values},
};

/// Qué preset coincide con un conjunto de tipos; si ninguno, Personalizado.
NotifPreset presetFor(Set<NotifType> on) {
  for (final e in presetTypes.entries) {
    if (e.value.length == on.length && e.value.containsAll(on)) return e.key;
  }
  return NotifPreset.custom;
}

/// Hora del día en minutos (0–1439).
typedef Hm = int;

Hm parseHm(String s) {
  final p = s.split(':');
  return int.parse(p[0]) * 60 + int.parse(p[1]);
}

String fmtHm(Hm m) =>
    '${(m ~/ 60).toString().padLeft(2, '0')}:${(m % 60).toString().padLeft(2, '0')}';

/// ¿Cae [m] dentro del silencio [start, end)? Soporta cruzar medianoche.
bool inQuiet(Hm m, Hm start, Hm end) {
  if (start == end) return false;
  return start < end ? (m >= start && m < end) : (m >= start || m < end);
}

/// Si [at] cae en silencio, lo mueve al final del silencio; si no, lo deja igual.
DateTime shiftOutOfQuiet(DateTime at, Hm start, Hm end) {
  final m = at.hour * 60 + at.minute;
  if (!inQuiet(m, start, end)) return at;
  var day = DateTime(at.year, at.month, at.day);
  if (start > end && m >= start) day = day.add(const Duration(days: 1));
  return day.add(Duration(minutes: end));
}

class NotifPrefsData {
  const NotifPrefsData({
    required this.types,
    this.reminderDays = const {},
    this.reminderTime = 18 * 60 + 30,
    this.quietEnabled = true,
    this.quietStart = 22 * 60 + 30,
    this.quietEnd = 7 * 60,
  });

  final Set<NotifType> types;

  /// 1 = lunes. Vacío = los días con rutina del plan.
  final Set<int> reminderDays;
  final Hm reminderTime;
  final bool quietEnabled;
  final Hm quietStart;
  final Hm quietEnd;

  bool has(NotifType t) => types.contains(t);
  NotifPreset get preset => presetFor(types);
}

enum PlannedKind { reminder, streak, weekly }

class PlannedNotif {
  const PlannedNotif(this.id, this.kind, this.at, {this.weekday});
  final int id;
  final PlannedKind kind;
  final DateTime at;
  final int? weekday;

  @override
  String toString() => '$kind@$at';
}

/// Ids reservados: 100–106 recordatorios, 120 racha, 121 resumen semanal.
const reminderIdBase = 100;
const streakId = 120;
const weeklyId = 121;
final plannedIds = [for (var i = 0; i < 7; i++) reminderIdBase + i, streakId, weeklyId];

/// Avisos a programar desde [now]. [planDays] son los días con rutina (1 = lunes).
List<PlannedNotif> planNotifications({
  required DateTime now,
  required NotifPrefsData prefs,
  required Set<int> planDays,
  required int streak,
  required bool trainedToday,
}) {
  DateTime q(DateTime d) =>
      prefs.quietEnabled ? shiftOutOfQuiet(d, prefs.quietStart, prefs.quietEnd) : d;
  final today = DateTime(now.year, now.month, now.day);
  final out = <PlannedNotif>[];
  if (prefs.has(NotifType.reminder)) {
    final days = prefs.reminderDays.isEmpty ? planDays : prefs.reminderDays;
    for (var i = 0; i < 7; i++) {
      final d = DateTime(today.year, today.month, today.day + i);
      if (!days.contains(d.weekday)) continue;
      if (i == 0 && trainedToday) continue;
      final at = q(d.add(Duration(minutes: prefs.reminderTime)));
      if (at.isAfter(now)) {
        out.add(PlannedNotif(reminderIdBase + i, PlannedKind.reminder, at, weekday: d.weekday));
      }
    }
  }
  if (prefs.has(NotifType.streak) && streak > 0 && !trainedToday) {
    final at = today.add(const Duration(hours: 21));
    final inQ = prefs.quietEnabled && inQuiet(21 * 60, prefs.quietStart, prefs.quietEnd);
    if (!inQ && at.isAfter(now)) out.add(PlannedNotif(streakId, PlannedKind.streak, at));
  }
  if (prefs.has(NotifType.weekly)) {
    var d = DateTime(today.year, today.month, today.day + (7 - today.weekday) % 7, 20);
    if (!d.isAfter(now)) d = DateTime(d.year, d.month, d.day + 7, 20);
    out.add(PlannedNotif(weeklyId, PlannedKind.weekly, q(d)));
  }
  return out;
}
