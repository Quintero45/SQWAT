import 'package:flutter/material.dart';

import '../../../app/theme/sqwat_theme.dart';
import '../../workout/domain/progression.dart';

/// Colores de disco (Figma F12-03: 25 rojo, 10 cian, 5 blanco; resto, estándar IWF).
Color plateColor(double kg) => switch (kg) {
  >= 25 => SqPalette.red500,
  >= 20 => const Color(0xFF3D7BFF),
  >= 15 => const Color(0xFFFFD23D),
  >= 10 => SqPalette.sky500,
  >= 5 => SqPalette.bone50,
  >= 2.5 => SqPalette.red500,
  _ => SqPalette.bone300,
};

double _plateH(double kg) => switch (kg) {
  >= 20 => 118,
  >= 15 => 104,
  >= 10 => 90,
  >= 5 => 72,
  >= 2.5 => 56,
  _ => 46,
};

double _plateW(double kg) => switch (kg) {
  >= 10 => 22,
  >= 5 => 14,
  _ => 10,
};

/// Barra con los discos de cada lado (el más pesado, más cerca del centro).
/// Se anima al cambiar el peso.
class PlateBar extends StatelessWidget {
  const PlateBar({required this.perSide, super.key, this.height = 140});

  final List<(double, int)> perSide;
  final double height;

  @override
  Widget build(BuildContext context) {
    final plates = [
      for (final (kg, n) in perSide)
        for (var i = 0; i < n; i++) kg,
    ];
    Widget side({required bool left}) {
      final list = left ? plates.reversed.toList() : plates;
      return Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 3,
        children: [
          for (final (i, kg) in list.indexed)
            TweenAnimationBuilder<double>(
              key: ValueKey('$left-$i-$kg'),
              tween: Tween(begin: 0.4, end: 1),
              duration: Duration(milliseconds: 260 + 40 * i),
              curve: Curves.easeOutBack,
              builder: (_, t, child) => Transform.scale(scaleY: t, child: child),
              child: Container(
                width: _plateW(kg),
                height: _plateH(kg),
                decoration: BoxDecoration(
                  color: plateColor(kg),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
        ],
      );
    }

    return Semantics(
      label: plates.isEmpty ? null : plates.map(fmtKg).join(', '),
      child: SizedBox(
        height: height,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(
              height: 12,
              decoration: BoxDecoration(
                color: SqPalette.bone300,
                borderRadius: BorderRadius.circular(6),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                side(left: true),
                Container(
                  width: 12,
                  height: 38,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    color: SqPalette.bone500,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
                side(left: false),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Tarjetas "POR LADO": un círculo de color, el peso y ×n.
class PlateChips extends StatelessWidget {
  const PlateChips({required this.perSide, super.key});

  final List<(double, int)> perSide;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final (kg, n) in perSide)
          Container(
            key: Key('plate-$kg'),
            height: 64,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: c.bgElevated,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: c.borderSubtle),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 26,
                  height: 26,
                  decoration: BoxDecoration(color: plateColor(kg), shape: BoxShape.circle),
                ),
                const SizedBox(width: 12),
                Text(fmtPlate(kg), style: context.sqType.displayM.copyWith(fontSize: 22)),
                const SizedBox(width: 8),
                Text(
                  '×$n',
                  style: context.sqType.bodyM.copyWith(fontSize: 12, color: c.textSecondary),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

/// Peso de disco sin redondear a 1 decimal (1,25 → "1,25").
String fmtPlate(double kg) {
  var s = kg.toStringAsFixed(2);
  s = s.replaceFirst(RegExp(r'\.?0+$'), '');
  return s.replaceAll('.', ',');
}
