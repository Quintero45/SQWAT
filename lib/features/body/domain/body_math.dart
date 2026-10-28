/// Cálculos del peso corporal (F07-01), sin Flutter para testearlos solos.
///
/// Aprenderás: el peso diario baila ±1 kg por agua y comida. La MEDIA MÓVIL de
/// 7 días (promedio de los registros de la última semana) muestra la
/// tendencia real; por eso la línea Volt es la media y los puntos sueltos
/// quedan tenues detrás.
library;

typedef WeighIn = ({DateTime date, double kg});

DateTime dayOf(DateTime d) => DateTime(d.year, d.month, d.day);

String ymd(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

DateTime parseYmd(String s) {
  final p = s.split('-').map(int.parse).toList();
  return DateTime(p[0], p[1], p[2]);
}

/// Media de los registros en (d − 6 días … d] para cada registro. Entrada
/// ordenada por fecha ascendente.
List<WeighIn> movingAverage7(List<WeighIn> xs) {
  final out = <WeighIn>[];
  var start = 0;
  var sum = 0.0;
  for (var i = 0; i < xs.length; i++) {
    sum += xs[i].kg;
    while (dayOf(xs[i].date).difference(dayOf(xs[start].date)).inDays >= 7) {
      sum -= xs[start].kg;
      start++;
    }
    out.add((date: xs[i].date, kg: sum / (i - start + 1)));
  }
  return out;
}

/// Cambio de la tendencia en los últimos [days] días (null si no hay datos
/// suficientemente antiguos).
double? trendDelta(List<WeighIn> xs, DateTime now, {int days = 30}) {
  final avg = movingAverage7(xs);
  if (avg.length < 2) return null;
  final cut = dayOf(now).subtract(Duration(days: days));
  final before = avg.where((p) => !dayOf(p.date).isAfter(cut)).toList();
  final base = before.isNotEmpty ? before.last : avg.first;
  if (identical(base, avg.last)) return null;
  return avg.last.kg - base.kg;
}
