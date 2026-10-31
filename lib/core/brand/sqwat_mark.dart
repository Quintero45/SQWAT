import 'package:flutter/widgets.dart';

/// ÚNICA fuente de verdad del isotipo W de SQWAT.
///
/// Es el polígono del símbolo oficial (`assets/brand/sqwat_symbol.svg` y
/// `assets/figma/logo_mark.svg`): W sólida, gruesa e inclinada, sin trazos.
/// Toda W de la app (splash, compartir, plantillas F20/F22, logros) usa esto.
abstract final class SqwatMarkGeometry {
  /// Vértices del Figma; caja 29.8..229.8 × 22..178 (200 × 156).
  static const points = [
    Offset(29.8, 22), Offset(81.8, 22), Offset(83.9, 112), Offset(123.4, 58), //
    Offset(143.9, 112), Offset(177.8, 22), Offset(229.8, 22), Offset(162.2, 178),
    Offset(116.2, 178), Offset(107.9, 146), Offset(88.2, 178), Offset(42.2, 178),
  ];
  static const origin = Offset(29.8, 22);
  static const width = 200.0;
  static const height = 156.0;
  static const aspect = height / width;

  /// El contorno escalado para ocupar [w] de ancho desde (0, 0).
  static Path path(double w) {
    final k = w / width;
    return Path()..addPolygon([for (final p in points) (p - origin) * k], true);
  }
}

/// Pinta el isotipo relleno ocupando el ancho del lienzo.
class SqwatMarkPainter extends CustomPainter {
  const SqwatMarkPainter(this.color);
  final Color color;

  @override
  void paint(Canvas canvas, Size size) =>
      canvas.drawPath(SqwatMarkGeometry.path(size.width), Paint()..color = color);

  @override
  bool shouldRepaint(SqwatMarkPainter old) => old.color != color;
}

/// Isotipo W de SQWAT con ancho y color por parámetro.
class SqwatMark extends StatelessWidget {
  const SqwatMark({required this.width, required this.color, super.key});
  final double width;
  final Color color;

  double get height => width * SqwatMarkGeometry.aspect;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: CustomPaint(size: Size(width, height), painter: SqwatMarkPainter(color)),
  );
}

/// W + wordmark "SQWAT", con las proporciones de la pantalla de compartir negra
/// (W de 80 px y texto de 54 px a 9 px: Barlow Condensed 900 itálica).
class SqwatLockup extends StatelessWidget {
  const SqwatLockup({required this.markWidth, required this.color, this.textColor, super.key});
  final double markWidth;
  final Color color;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    final k = markWidth / 80;
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        SqwatMark(width: markWidth, color: color),
        SizedBox(width: 9 * k),
        Text(
          'SQWAT',
          maxLines: 1,
          softWrap: false,
          textScaler: TextScaler.noScaling,
          style: TextStyle(
            fontFamily: 'BarlowCondensed',
            fontSize: 54 * k,
            fontWeight: FontWeight.w900,
            fontStyle: FontStyle.italic,
            height: 1,
            color: textColor ?? color,
          ),
        ),
      ],
    );
  }
}
