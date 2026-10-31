import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/core/db/app_database.dart';
import 'package:sqwat/features/widgets/home_widgets.dart';
import 'package:sqwat/l10n/gen/app_localizations.dart';

void main() {
  final l = lookupAppLocalizations(const Locale('es'));
  Routine r(String id, String name) =>
      Routine(id: id, name: name, createdAt: DateTime(2026), updatedAt: DateTime(2026));

  test('payload del widget: plan de 7 días, semana y volumen', () {
    final p = WidgetPayload.build(
      now: DateTime(2026, 10, 27, 9, 41),
      l: l,
      streak: 12,
      streakAhead: const [12, 13, 0],
      trained: {4, 1, 2},
      daily: [4000, 4200, 0, 0, 0, 0, 0],
      weekKg: 12400,
      prevWeekKg: 11481,
      target: 4,
      plan: [
        const WeekPlanDay(weekday: 2, routineId: 'a', isRest: false),
        const WeekPlanDay(weekday: 3, isRest: true),
      ],
      routines: [(routine: r('a', 'Empuje A'), exerciseCount: 5, totalSets: 21)],
    ).json;
    expect(p['monday'], '2026-10-26');
    expect(p['trained'], [1, 2, 4]);
    expect(p['volText'], '12.4 t esta semana · +8%');
    final plan = p['plan']! as List;
    expect((plan[0] as Map)['name'], 'EMPUJE A');
    expect((plan[0] as Map)['meta'], '5 ej · 46 min');
    expect((plan[1] as Map)['rest'], true);
    expect(p['active'], '');
    expect(p['streakBy'], {'2026-10-27': 12, '2026-10-28': 13, '2026-10-29': 0});
  });
}
