import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/app/router.dart';
import 'package:sqwat/features/progress/presentation/progress_detail_pages.dart';
import 'package:sqwat/features/progress/presentation/progress_page.dart';
import 'package:sqwat/features/workout/presentation/summary_page.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/progress_seed.dart';
import '../../helpers/test_db.dart';

void main() {
  final now = DateTime(2026, 10, 27, 10);

  Future<void> open(WidgetTester t, Key entry) async {
    await t.scrollUntilVisible(find.byKey(entry), 200, scrollable: find.byType(Scrollable).first);
    await t.tap(find.byKey(entry));
    await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
    await settle(t, rounds: 4);
  }

  Future<void> back(WidgetTester t) async {
    await t.binding.handlePopRoute();
    await settle(t, rounds: 4);
    expect(find.byType(ProgressPage), findsOneWidget);
  }

  testWidgets('F06-01 con datos: gráfica, cifras y accesos a F06-03/04/05 y F07', (t) async {
    final db = await seededDb(t);
    await t.runAsync(() => seedProgress(db));
    final c = await pumpSqwat(t, db, location: Routes.progress, now: now);
    await settle(t, rounds: 4);
    expect(find.byType(ProgressPage), findsOneWidget);
    expect(textCi('Semana'), findsOneWidget);
    expect(textCi('Sesiones'), findsWidgets);

    await open(t, const Key('entry-prs'));
    expect(find.byType(PrsPage), findsOneWidget);
    expect(textCi('3 récords activos'), findsOneWidget);
    await back(t);

    await open(t, const Key('entry-calendar'));
    expect(find.byType(CalendarPage), findsOneWidget);
    expect(find.byKey(const Key('cal-on-24')), findsOneWidget);
    await t.tap(find.byKey(const Key('cal-prev')));
    await settle(t);
    expect(textCi('SEPTIEMBRE 2026'), findsOneWidget);
    await back(t);

    await open(t, const Key('entry-history'));
    expect(find.byType(HistoryPage), findsOneWidget);
    expect(textCi('3 sesiones'), findsOneWidget);
    await t.tap(find.byKey(const Key('hist-ps2')));
    await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
    await settle(t, rounds: 4);
    expect(find.byType(SummaryPage), findsOneWidget); // flujo de Fase 1: resumen de sesión
    await t.binding.handlePopRoute();
    await settle(t, rounds: 4);
    expect(find.byType(HistoryPage), findsOneWidget);
    await back(t);

    await open(t, const Key('body-entry'));
    expect(textCi('Peso'), findsWidgets);
    await tearDownApp(t, c, db);
  });

  testWidgets('F06-01 sin sesiones sigue mostrando el panel y F06-02 vacío', (t) async {
    final db = await seededDb(t);
    final c = await pumpSqwat(t, db, location: Routes.progress, now: now);
    await settle(t, rounds: 4);
    expect(textCi('Semana'), findsOneWidget);
    expect(find.byKey(const Key('entry-prs')), findsOneWidget);
    await open(t, const Key('entry-prs'));
    expect(find.byKey(const Key('prs-empty')), findsOneWidget);
    expect(textCi('Tu primer PR te espera'), findsOneWidget);
    await tearDownApp(t, c, db);
  });
}
