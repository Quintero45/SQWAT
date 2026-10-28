import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/features/notifications/domain/notif_plan.dart';

void main() {
  const q0 = 22 * 60 + 30, q1 = 7 * 60;

  test('presets y Personalizado', () {
    expect(presetFor(presetTypes[NotifPreset.normal]!), NotifPreset.normal);
    expect(presetFor({NotifType.reminder, NotifType.rest}), NotifPreset.few);
    expect(presetFor({...NotifType.values}), NotifPreset.all);
    expect(presetFor({NotifType.reminder}), NotifPreset.custom);
  });

  test('horas de silencio cruzando medianoche', () {
    expect(inQuiet(23 * 60, q0, q1), isTrue);
    expect(inQuiet(3 * 60, q0, q1), isTrue);
    expect(inQuiet(7 * 60, q0, q1), isFalse);
    expect(inQuiet(18 * 60 + 30, q0, q1), isFalse);
    expect(inQuiet(10 * 60, 9 * 60, 12 * 60), isTrue);
    expect(shiftOutOfQuiet(DateTime(2026, 10, 27, 23), q0, q1), DateTime(2026, 10, 28, 7));
    expect(shiftOutOfQuiet(DateTime(2026, 10, 28, 2), q0, q1), DateTime(2026, 10, 28, 7));
    expect(shiftOutOfQuiet(DateTime(2026, 10, 27, 18), q0, q1), DateTime(2026, 10, 27, 18));
  });

  // 27 oct 2026 es martes.
  final now = DateTime(2026, 10, 27, 9);
  final normal = NotifPrefsData(types: presetTypes[NotifPreset.normal]!);

  test('recordatorio 18:30 en los días del plan, 7 días vista', () {
    final p = planNotifications(
      now: now,
      prefs: normal,
      planDays: {2, 4},
      streak: 0,
      trainedToday: false,
    );
    final rem = p.where((e) => e.kind == PlannedKind.reminder).map((e) => e.at).toList();
    expect(rem, [DateTime(2026, 10, 27, 18, 30), DateTime(2026, 10, 29, 18, 30)]);
  });

  test('si ya entrenaste hoy no hay recordatorio ni racha hoy', () {
    final p = planNotifications(
      now: now,
      prefs: normal,
      planDays: {2},
      streak: 5,
      trainedToday: true,
    );
    expect(p, isEmpty);
  });

  test('racha en riesgo a las 21:00 y recordatorio movido por el silencio', () {
    const late = NotifPrefsData(types: {...NotifType.values}, reminderTime: 23 * 60);
    final p = planNotifications(
      now: now,
      prefs: late,
      planDays: {2},
      streak: 4,
      trainedToday: false,
    );
    expect(p.firstWhere((e) => e.kind == PlannedKind.reminder).at, DateTime(2026, 10, 28, 7));
    expect(p.firstWhere((e) => e.kind == PlannedKind.streak).at, DateTime(2026, 10, 27, 21));
    expect(p.firstWhere((e) => e.kind == PlannedKind.weekly).at, DateTime(2026, 11, 1, 20));
    const noQuiet = NotifPrefsData(
      types: {...NotifType.values},
      reminderTime: 23 * 60,
      quietEnabled: false,
    );
    final p2 = planNotifications(
      now: now,
      prefs: noQuiet,
      planDays: {2},
      streak: 4,
      trainedToday: false,
    );
    expect(p2.first.at, DateTime(2026, 10, 27, 23));
  });

  test('ya pasada la hora de hoy, empieza mañana', () {
    final p = planNotifications(
      now: DateTime(2026, 10, 27, 19),
      prefs: normal,
      planDays: {2, 3},
      streak: 0,
      trainedToday: false,
    );
    expect(p.single.at, DateTime(2026, 10, 28, 18, 30));
  });
}
