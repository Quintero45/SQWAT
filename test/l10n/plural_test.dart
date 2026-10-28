import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/l10n/gen/app_localizations_es.dart';

void main() {
  final l = AppLocalizationsEs();
  test('racha en singular y plural', () {
    expect(l.streakLine(1), 'Racha de 1 día. Sigue así.');
    expect(l.streakLine(3), 'Racha de 3 días. Sigue así.');
    expect(l.streakTitle(1), '1 DÍA');
    expect(l.streakTitle(5), '5 DÍAS');
  });
}
