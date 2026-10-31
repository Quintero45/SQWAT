/// Racha con descansos planificados y comodín mensual (tarea 2.4, F08-02).
///
/// Reglas (las mismas que enseña F08-02):
/// - Entrenar, o descansar en un día de DESCANSO planificado, suma 1 día.
/// - Saltarte un día de ENTRENO planificado la rompe…
/// - …salvo que ese mes aún tengas el comodín: se gasta solo y la racha sigue.
/// - Un día sin nada asignado en el plan es neutro: ni suma ni rompe.
/// - Hoy todavía no ha terminado: si toca entrenar y no has entrenado, no rompe aún.
///
/// Aprenderás (fechas): todo se hace con días de CALENDARIO LOCAL (`DayKey`),
/// nunca restando `Duration(days: 1)`: en un cambio de horario un día dura 23 o
/// 25 h y `DateTime - 24 h` puede caer en el mismo día o saltarse uno.
library;

/// Día de calendario local, sin hora ni zona: 'aaaa-mm-dd'.
extension type const DayKey._(String key) implements String {
  factory DayKey.of(DateTime t) {
    final l = t.isUtc ? t.toLocal() : t;
    return DayKey._('${l.year.toString().padLeft(4, '0')}-${_pad(l.month)}-${_pad(l.day)}');
  }

  factory DayKey.parse(String s) => DayKey.of(DateTime.parse(s));

  /// Mediodía local: lejos de la medianoche, inmune a cambios de horario.
  DateTime get date {
    final p = key.split('-');
    return DateTime(int.parse(p[0]), int.parse(p[1]), int.parse(p[2]), 12);
  }

  /// Sumar días de calendario (DateTime normaliza 32 de enero → 1 de febrero).
  DayKey plus(int days) {
    final d = date;
    return DayKey.of(DateTime(d.year, d.month, d.day + days, 12));
  }

  int get weekday => date.weekday;

  /// 'aaaa-mm' del mes de este día (clave del comodín).
  String get month => key.substring(0, 7);

  static String _pad(int n) => n.toString().padLeft(2, '0');
}

/// Qué dice el plan semanal de un día (1 = lunes … 7 = domingo).
enum PlanKind { train, rest, none }

/// Estado de un día dentro de la racha (para la rejilla de F08-02).
enum DayStatus { trained, rest, frozen, missed, neutral, pending }

class StreakResult {
  const StreakResult({
    required this.current,
    required this.best,
    required this.days,
    required this.newFreezes,
    required this.freezeAvailable,
  });

  /// Días que suman en la racha actual.
  final int current;

  /// Mejor racha de la historia (incluye la actual).
  final int best;

  /// Estado de cada día desde el primer entreno hasta hoy.
  final Map<DayKey, DayStatus> days;

  /// Comodines que este cálculo ha gastado y hay que guardar (mes → día).
  final Map<String, DayKey> newFreezes;

  /// ¿Queda comodín este mes?
  final bool freezeAvailable;
}

/// Calcula la racha.
///
/// [trainedDays]: días con al menos una sesión terminada.
/// [plan]: semana tipo (weekday → tipo). Se aplica a toda la historia.
/// [usedFreezes]: comodines ya gastados ('aaaa-mm' → día).
StreakResult computeStreak({
  required Set<DayKey> trainedDays,
  required Map<int, PlanKind> plan,
  required Map<String, DayKey> usedFreezes,
  required DayKey today,
  int freezesPerMonth = 1,
}) {
  final days = <DayKey, DayStatus>{};
  final newFreezes = <String, DayKey>{};
  if (trainedDays.isEmpty) {
    return StreakResult(
      current: 0,
      best: 0,
      days: days,
      newFreezes: newFreezes,
      freezeAvailable: freezesPerMonth > 0 && !usedFreezes.containsKey(today.month),
    );
  }
  final first = (trainedDays.toList()..sort()).first;
  var run = 0;
  var best = 0;
  final frozenDays = usedFreezes.values.toSet();
  for (var d = first; d.compareTo(today) <= 0; d = d.plus(1)) {
    final kind = plan[d.weekday] ?? PlanKind.none;
    final DayStatus st;
    if (trainedDays.contains(d)) {
      st = DayStatus.trained;
    } else if (kind == PlanKind.rest) {
      st = DayStatus.rest;
    } else if (kind == PlanKind.none) {
      st = DayStatus.neutral;
    } else if (d == today) {
      st = DayStatus.pending;
    } else if (frozenDays.contains(d)) {
      st = DayStatus.frozen;
    } else if (freezesPerMonth > 0 &&
        !usedFreezes.containsKey(d.month) &&
        !newFreezes.containsKey(d.month)) {
      newFreezes[d.month] = d;
      st = DayStatus.frozen;
    } else {
      st = DayStatus.missed;
    }
    days[d] = st;
    switch (st) {
      case DayStatus.trained || DayStatus.rest || DayStatus.frozen:
        run++;
      case DayStatus.missed:
        run = 0;
      case DayStatus.neutral || DayStatus.pending:
        break;
    }
    if (run > best) best = run;
  }
  return StreakResult(
    current: run,
    best: best,
    days: days,
    newFreezes: newFreezes,
    freezeAvailable:
        freezesPerMonth > 0 &&
        !usedFreezes.containsKey(today.month) &&
        !newFreezes.containsKey(today.month),
  );
}

/// Racha que se verá cada uno de los próximos [days] días SI no se entrena más
/// (hoy = índice 0). El widget de inicio la usa a medianoche sin abrir la app:
/// así un día fallado rompe la racha también en la pantalla de inicio.
///
/// Una sola pasada por el historial (antes eran 8 cálculos completos: con años de
/// historial importado era lento).
List<int> streakAhead({
  required Set<DayKey> trainedDays,
  required Map<int, PlanKind> plan,
  required Map<String, DayKey> usedFreezes,
  required DayKey today,
  int freezesPerMonth = 1,
  int days = 8,
}) {
  final r = computeStreak(
    trainedDays: trainedDays,
    plan: plan,
    usedFreezes: usedFreezes,
    today: today,
    freezesPerMonth: freezesPerMonth,
  );
  if (trainedDays.isEmpty) return List.filled(days, 0);
  final months = {...usedFreezes.keys, ...r.newFreezes.keys};
  // Estado de la racha justo antes de "mañana": hoy ya cuenta como en la app.
  var run = r.current;
  // Si hoy toca entrenar y no se entrena, mañana hoy queda fallado (o congelado).
  void close(DayKey d) {
    final kind = plan[d.weekday] ?? PlanKind.none;
    if (trainedDays.contains(d) && d != today) {
      run++;
      return;
    }
    switch (kind) {
      case PlanKind.none:
        break;
      case PlanKind.rest:
        if (d != today) run++; // hoy ya se contó en r.current
      case PlanKind.train:
        if (d == today && trainedDays.contains(d)) break;
        if (freezesPerMonth > 0 && !months.contains(d.month)) {
          months.add(d.month);
          run++;
        } else {
          run = 0;
        }
    }
  }

  final out = <int>[r.current];
  for (var k = 1; k < days; k++) {
    close(today.plus(k - 1));
    final x = today.plus(k);
    // En la vista del día x, x es "hoy": un descanso ya suma, un entreno queda pendiente.
    out.add(run + ((plan[x.weekday] ?? PlanKind.none) == PlanKind.rest ? 1 : 0));
  }
  return out;
}
