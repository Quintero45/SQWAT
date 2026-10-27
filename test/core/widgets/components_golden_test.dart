@Tags(['golden'])
library;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/app/theme/sqwat_theme.dart';
import 'package:sqwat/core/widgets/widgets.dart';

/// Golden tests: comparan el dibujo del widget con una imagen guardada.
/// Regenerar tras un cambio visual intencional:
///   flutter test --update-goldens --tags golden
Widget _frame(Widget child, {double width = 360}) => MaterialApp(
  debugShowCheckedModeBanner: false,
  theme: SqwatTheme.dark,
  home: Scaffold(
    body: Center(
      child: SizedBox(
        width: width,
        child: Padding(padding: const EdgeInsets.all(16), child: child),
      ),
    ),
  ),
);

Future<void> _golden(
  WidgetTester t,
  String name,
  Widget w, {
  Size size = const Size(400, 300),
}) async {
  await t.binding.setSurfaceSize(size);
  await t.pumpWidget(_frame(w));
  await t.pumpAndSettle();
  await expectLater(find.byType(Scaffold), matchesGoldenFile('goldens/$name.png'));
  await t.binding.setSurfaceSize(null);
}

void main() {
  testWidgets('SqButton variantes', (t) async {
    await _golden(
      t,
      'sq_button',
      Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SqButton(label: 'Empezar serie', onPressed: () {}),
          const SizedBox(height: 8),
          SqButton(label: 'Secundario', variant: SqButtonVariant.secondary, onPressed: () {}),
          const SizedBox(height: 8),
          SqButton(
            label: 'Borrar',
            variant: SqButtonVariant.danger,
            size: SqButtonSize.m,
            onPressed: () {},
          ),
          const SizedBox(height: 8),
          const SqButton(label: 'Deshabilitado', onPressed: null, size: SqButtonSize.s),
        ],
      ),
      size: const Size(400, 340),
    );
  });

  testWidgets('SqChip on/off/disabled', (t) async {
    await _golden(
      t,
      'sq_chip',
      Wrap(
        spacing: 8,
        children: [
          SqChip(label: 'Pecho', selected: true, onTap: () {}),
          SqChip(label: 'Piernas', selected: false, onTap: () {}),
          const SqChip(label: 'Cardio', selected: false),
        ],
      ),
      size: const Size(400, 160),
    );
  });

  testWidgets('SqStepper', (t) async {
    await _golden(
      t,
      'sq_stepper',
      SqStepper(label: 'Peso', value: 102.5, step: 2.5, unit: 'kg', onChanged: (_) {}),
      size: const Size(400, 160),
    );
  });

  testWidgets('SqNavBar', (t) async {
    await _golden(
      t,
      'sq_nav_bar',
      SqNavBar(
        currentIndex: 0,
        onTap: (_) {},
        items: const [
          SqNavItem(icon: Icons.today, label: 'Hoy'),
          SqNavItem(icon: Icons.fitness_center, label: 'Entrenos'),
          SqNavItem(icon: Icons.show_chart, label: 'Progreso'),
          SqNavItem(icon: Icons.emoji_events, label: 'Logros'),
          SqNavItem(icon: Icons.person, label: 'Perfil'),
        ],
      ),
      size: const Size(400, 160),
    );
  });

  testWidgets('SqTopBar', (t) async {
    await _golden(
      t,
      'sq_top_bar',
      SqTopBar(title: 'Día de pierna', onBack: () {}),
      size: const Size(400, 140),
    );
  });

  testWidgets('SqSheet', (t) async {
    await _golden(
      t,
      'sq_sheet',
      const SqSheet(title: 'Descanso', child: Text('90 s entre series')),
      size: const Size(400, 260),
    );
  });

  testWidgets('SqEmptyState', (t) async {
    await _golden(
      t,
      'sq_empty_state',
      SqEmptyState(
        title: 'Aún no hay rutinas',
        body: 'Crea tu primera rutina o usa una plantilla.',
        actionLabel: 'Crear rutina',
        onAction: () {},
      ),
      size: const Size(400, 420),
    );
  });
}
