import 'package:flutter/material.dart';

import '../../../app/theme/sqwat_theme.dart';
import '../../../core/feedback/sq_feedback.dart';

/// Silueta del mapa corporal (geometría exacta de `body()` en el gen.py de F18):
/// cabeza, torso, brazos y piernas como rectángulos redondeados y un punto por
/// zona. Coordenadas en unidades de Figma (origen = centro superior).
class BodyGeometry {
  static const parts = <(double, double, double, double, double)>[
    (-7, 32, 14, 10, 3), (-30, 42, 60, 86, 16), (-26, 124, 52, 34, 12), //
    (-44, 46, 13, 52, 6), (31, 46, 13, 52, 6), (-47, 100, 11, 46, 5), (36, 100, 11, 46, 5),
    (-24, 156, 20, 78, 8), (4, 156, 20, 78, 8), (-23, 236, 17, 66, 7), (6, 236, 17, 66, 7),
  ];

  /// Zona → centro. En la vista frontal el lado derecho del usuario queda a la
  /// izquierda de la pantalla (como un espejo, igual que en Figma: `_d` = +x).
  static const zones = <String, Offset>{
    'cuello': Offset(0, 37),
    'hombro_i': Offset(-36, 50),
    'hombro_d': Offset(36, 50),
    'codo_i': Offset(-40, 99),
    'codo_d': Offset(40, 99),
    'muneca_i': Offset(-42, 146),
    'muneca_d': Offset(42, 146),
    'cadera_i': Offset(-18, 148),
    'cadera_d': Offset(18, 148),
    'rodilla_i': Offset(-14, 234),
    'rodilla_d': Offset(14, 234),
    'tobillo_i': Offset(-14, 298),
    'tobillo_d': Offset(14, 298),
    'lumbar': Offset(0, 118),
  };

  static const height = 304.0;
  static const width = 96.0;

  /// Zonas visibles en cada vista: la espalda baja solo detrás.
  static Iterable<String> visible({required bool back}) =>
      zones.keys.where((z) => back || z != 'lumbar');
}

/// Mapa corporal tocable (F18-03). [selected] = zonas marcadas; [focus] = la
/// zona del globo. Cada punto tiene un área táctil de 36 aunque se dibuje de 14.
class BodyMap extends StatelessWidget {
  const BodyMap({
    required this.selected,
    super.key,
    this.back = false,
    this.scale = 1,
    this.onTap,
    this.focus,
    this.zoneLabel,
    this.fill,
    this.stroke,
    this.dotFill,
  });

  final Set<String> selected;
  final bool back;
  final double scale;
  final ValueChanged<String>? onTap;
  final String? focus;
  final String Function(String zone)? zoneLabel;
  final Color? fill;
  final Color? stroke;
  final Color? dotFill;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final k = scale;
    final w = BodyGeometry.width * k;
    final h = BodyGeometry.height * k;
    return SizedBox(
      width: w + 40 * k,
      height: h,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: _BodyPainter(
                k: k,
                fill: fill ?? c.bgRaised,
                stroke: stroke ?? c.borderSubtle,
              ),
            ),
          ),
          for (final z in BodyGeometry.visible(back: back)) _dot(context, z, k, (w + 40 * k) / 2),
        ],
      ),
    );
  }

  Widget _dot(BuildContext context, String z, double k, double cx) {
    final c = context.sq;
    final p = BodyGeometry.zones[z]!;
    final on = selected.contains(z);
    const hit = 36.0;
    return Positioned(
      left: cx + p.dx * k - hit / 2,
      top: p.dy * k - hit / 2,
      width: hit,
      height: hit,
      child: Semantics(
        button: onTap != null,
        selected: on,
        label: zoneLabel?.call(z) ?? z,
        child: GestureDetector(
          key: Key('zone-$z'),
          behavior: HitTestBehavior.opaque,
          onTap: onTap == null
              ? null
              : () {
                  SqFeedback.tap();
                  onTap!(z);
                },
          child: Center(
            child: AnimatedContainer(
              duration: context.reduceMotion ? Duration.zero : SqMotion.tab,
              width: (on ? 30 : 14) * k,
              height: (on ? 30 : 14) * k,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: on ? c.accent.withValues(alpha: .25) : Colors.transparent,
              ),
              alignment: Alignment.center,
              child: Container(
                width: 14 * k,
                height: 14 * k,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: on ? c.accent : (dotFill ?? c.bgSurface),
                  border: Border.all(color: on ? c.accent : c.borderStrong, width: 1.5),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _BodyPainter extends CustomPainter {
  _BodyPainter({required this.k, required this.fill, required this.stroke});

  final double k;
  final Color fill;
  final Color stroke;

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final f = Paint()..color = fill;
    final s = Paint()
      ..color = stroke
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    canvas.drawCircle(Offset(cx, 18 * k), 16 * k, f);
    canvas.drawCircle(Offset(cx, 18 * k), 16 * k, s);
    for (final (x, y, w, h, r) in BodyGeometry.parts) {
      final rr = RRect.fromRectAndRadius(
        Rect.fromLTWH(cx + x * k, y * k, w * k, h * k),
        Radius.circular(r * k),
      );
      canvas
        ..drawRRect(rr, f)
        ..drawRRect(rr, s);
    }
  }

  @override
  bool shouldRepaint(_BodyPainter old) => old.k != k || old.fill != fill || old.stroke != stroke;
}
