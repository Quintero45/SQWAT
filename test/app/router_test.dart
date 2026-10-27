import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/app/app.dart';
import 'package:sqwat/core/widgets/widgets.dart';

void main() {
  testWidgets('sin onboarding: guarda lleva a Bienvenida; al terminar va a Hoy con 5 tabs', (
    t,
  ) async {
    await t.pumpWidget(const ProviderScope(child: SqwatApp()));
    await t.pumpAndSettle();
    expect(find.text('BIENVENIDO A SQWAT'), findsOneWidget);
    expect(find.byType(SqNavBar), findsNothing);

    await t.tap(find.text('EMPEZAR'));
    await t.pumpAndSettle();
    expect(find.byType(SqNavBar), findsOneWidget);
    expect(find.byType(NavigationDestination), findsNWidgets(5));
    expect(find.text('Baja hondo, sube fuerte.'), findsOneWidget);

    await t.tap(find.text('Entrenos'));
    await t.pumpAndSettle();
    expect(find.text('AÚN NO HAY RUTINAS'), findsOneWidget);
  });
}
