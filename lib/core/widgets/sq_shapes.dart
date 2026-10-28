import 'package:flutter/material.dart';

/// Formas de la marca: polígonos diagonales de Figma como clippers/painters.

/// Panel diagonal a la derecha de las tarjetas (wcard/TodayWorkout/Streak de Figma).
///
/// [topInset] y [bottomInset] son las distancias desde el borde derecho a las que
/// empieza el panel arriba y abajo; [corner] el chaflán de la esquina superior derecha.
class SqDiagonalPanel extends CustomPainter {
  const SqDiagonalPanel({
    required this.color,
    required this.topInset,
    required this.bottomInset,
    this.corner = 18,
    this.topEnd,
  });

  final Color color;
  final double topInset;
  final double bottomInset;
  final double corner;

  /// Distancia desde el borde derecho donde termina el borde superior (antes del chaflán).
  final double? topEnd;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final path = Path()
      ..moveTo(w - topInset, 0)
      ..lineTo(w - (topEnd ?? corner), 0)
      ..lineTo(w, corner)
      ..lineTo(w, h)
      ..lineTo(w - bottomInset, h)
      ..close();
    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(SqDiagonalPanel old) =>
      old.color != color || old.topInset != topInset || old.bottomInset != bottomInset;
}

/// Paralelogramo de los tags y números de serie (inclinación de 6 px).
class SqSkewBorder extends ShapeBorder {
  const SqSkewBorder({this.skew = 6, this.side = BorderSide.none});

  final double skew;
  final BorderSide side;

  Path _path(Rect r) => Path()
    ..moveTo(r.left + skew, r.top)
    ..lineTo(r.right, r.top)
    ..lineTo(r.right - skew, r.bottom)
    ..lineTo(r.left, r.bottom)
    ..close();

  @override
  EdgeInsetsGeometry get dimensions => EdgeInsets.all(side.width);

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) => _path(rect);

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) => _path(rect);

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {
    if (side.style == BorderStyle.none || side.width == 0) return;
    canvas.drawPath(_path(rect), side.toPaint()..strokeJoin = StrokeJoin.miter);
  }

  @override
  ShapeBorder scale(double t) => SqSkewBorder(skew: skew * t, side: side.scale(t));
}

/// Polígono de fondo copiado de Figma (coordenadas del lienzo de 390 de ancho).
/// X se escala al ancho real; Y se mantiene (así el corte diagonal no se deforma).
class SqPolygon extends StatelessWidget {
  const SqPolygon({required this.points, required this.color, super.key});

  final List<Offset> points;
  final Color color;

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: CustomPaint(size: Size.infinite, painter: _PolyPainter(points, color)),
  );
}

class _PolyPainter extends CustomPainter {
  _PolyPainter(this.points, this.color);
  final List<Offset> points;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final k = size.width / 390;
    final p = Path()..addPolygon([for (final o in points) Offset(o.dx * k, o.dy)], true);
    canvas.drawPath(p, Paint()..color = color);
  }

  @override
  bool shouldRepaint(_PolyPainter o) => o.color != color || o.points != points;
}

/// Hexágono de punta arriba de las insignias de logros (F08-01 / F08-03).
class SqHexagon extends CustomPainter {
  const SqHexagon({required this.color});
  final Color color;

  @override
  void paint(Canvas canvas, Size s) {
    final q = s.height * 14 / 58;
    final p = Path()
      ..moveTo(s.width / 2, 0)
      ..lineTo(s.width, q)
      ..lineTo(s.width, s.height - q)
      ..lineTo(s.width / 2, s.height)
      ..lineTo(0, s.height - q)
      ..lineTo(0, q)
      ..close();
    canvas.drawPath(p, Paint()..color = color);
  }

  @override
  bool shouldRepaint(SqHexagon o) => o.color != color;
}
