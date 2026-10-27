import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/app/theme/sqwat_theme.dart';
import 'package:sqwat/core/widgets/widgets.dart';

Widget _app(Widget c) => MaterialApp(
  theme: SqwatTheme.dark,
  home: Scaffold(body: Center(child: c)),
);

void main() {
  testWidgets('SqButton llama onPressed y no lo hace deshabilitado', (t) async {
    var taps = 0;
    await t.pumpWidget(_app(SqButton(label: 'Ok', onPressed: () => taps++)));
    await t.tap(find.text('OK'));
    expect(taps, 1);
    await t.pumpWidget(_app(const SqButton(label: 'Ok', onPressed: null)));
    await t.tap(find.text('OK'));
    expect(taps, 1);
  });

  testWidgets('SqStepper respeta paso y límites', (t) async {
    double v = 20;
    await t.pumpWidget(
      _app(
        StatefulBuilder(
          builder: (_, set) => SqStepper(
            label: 'Peso',
            value: v,
            step: 2.5,
            min: 20,
            onChanged: (n) => set(() => v = n),
          ),
        ),
      ),
    );
    await t.tap(find.bySemanticsLabel('Aumentar Peso'));
    await t.pump();
    expect(v, 22.5);
    await t.tap(find.bySemanticsLabel('Disminuir Peso'));
    await t.tap(find.bySemanticsLabel('Disminuir Peso'));
    await t.pump();
    expect(v, 20);
  });
}
