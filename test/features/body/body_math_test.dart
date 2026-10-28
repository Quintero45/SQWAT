import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/features/body/domain/body_math.dart';

void main() {
  WeighIn w(int d, double kg) => (date: DateTime(2026, 10, d), kg: kg);

  test('media móvil de 7 días: solo cuenta la última semana', () {
    final avg = movingAverage7([w(1, 80), w(2, 82), w(7, 84), w(8, 90)]);
    expect(avg.map((p) => p.kg).toList(), [80, 81, 82, closeTo(85.333, 0.01)]);
  });

  test('tendencia a 30 días compara medias, no pesajes sueltos', () {
    final xs = [for (var d = 1; d <= 27; d++) w(d, 84 - d * 0.06)];
    final delta = trendDelta(xs, DateTime(2026, 10, 27));
    expect(delta, closeTo(-1.38, 0.05));
    expect(trendDelta([w(1, 80)], DateTime(2026, 10, 27)), isNull);
  });

  test('ymd ida y vuelta', () {
    expect(ymd(DateTime(2026, 3, 4)), '2026-03-04');
    expect(parseYmd('2026-03-04'), DateTime(2026, 3, 4));
  });
}
