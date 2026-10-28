import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/app/router.dart';
import 'package:sqwat/core/db/app_database.dart';
import 'package:sqwat/core/notifications/notifications.dart';
import 'package:sqwat/features/notifications/data/notif_repository.dart';
import 'package:sqwat/features/notifications/domain/notif_plan.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/test_db.dart';

void main() {
  test('reprograma con nombre de rutina y POSPONER; respeta el silencio', () async {
    final db = newTestDatabase();
    await db.into(db.routines).insert(RoutinesCompanion.insert(id: 'r1', name: 'Empuje A'));
    final n = NoopNotifications();
    final repo = NotifPrefsRepository(db);
    final prefs = await repo.watch().first;
    expect(prefs.preset, NotifPreset.normal);
    final items = await rescheduleNotifications(
      db,
      n,
      prefs,
      const [WeekPlanDay(weekday: 2, routineId: 'r1', isRest: false)],
      0,
      DateTime(2026, 10, 27, 9),
    );
    expect(items.first.title, 'Hoy toca Empuje A');
    expect(items.first.body, startsWith('18:30'));
    expect(items.first.snoozeLabel, 'POSPONER 1 H');
    expect(n.scheduled.length, items.length);
    await db.close();
  });

  testWidgets('F16-04: preset, cambio a Personalizado y silencio', (t) async {
    final db = await seededDb(t);
    final c = await pumpSqwat(t, db, location: Routes.profile);
    await t.tap(find.text('Notificaciones'));
    await settle(t);
    expect(find.text('Normales'), findsOneWidget);
    expect(find.textContaining('4 de 6 activas'), findsOneWidget);

    await t.tap(find.text('Todas'));
    await settle(t, rounds: 4);
    expect(find.textContaining('"Todas": 6 de 6'), findsOneWidget);

    await t.tap(find.byKey(const Key('notif-weekly')));
    await settle(t, rounds: 4);
    expect(find.textContaining('Personalizado: 5 de 6'), findsOneWidget);

    await t.tap(find.byKey(const Key('quiet-toggle')));
    await settle(t, rounds: 4);
    final p = c.read(notifPrefsProvider).value!;
    expect(p.quietEnabled, isFalse);
    expect(p.has(NotifType.weekly), isFalse);
    expect(c.read(notificationsProvider).restEnabled, isTrue);
    await tearDownApp(t, c, db);
  });
}
