import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../app/theme/sqwat_theme.dart';

/// Anillo de progreso (Figma `ring`): fondo ink-700, arco con extremos redondos.
class SqRing extends StatelessWidget {
  const SqRing({
    required this.progress,
    required this.size,
    super.key,
    this.stroke = 10,
    this.color,
    this.track,
    this.child,
  });

  final double progress;
  final double size;
  final double stroke;
  final Color? color;
  final Color? track;
  final Widget? child;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: size,
    child: CustomPaint(
      painter: _RingPainter(
        progress.clamp(0, 1).toDouble(),
        stroke,
        color ?? SqPalette.volt600,
        track ?? context.sq.bgRaised,
      ),
      child: Center(child: child),
    ),
  );
}

class _RingPainter extends CustomPainter {
  const _RingPainter(this.p, this.sw, this.c, this.bg);
  final double p;
  final double sw;
  final Color c;
  final Color bg;

  @override
  void paint(Canvas canvas, Size s) {
    final r = Rect.fromLTWH(sw / 2, sw / 2, s.width - sw, s.height - sw);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = sw;
    canvas.drawArc(r, 0, math.pi * 2, false, paint..color = bg);
    if (p > 0) {
      canvas.drawArc(
        r,
        -math.pi / 2,
        math.pi * 2 * p,
        false,
        paint
          ..color = c
          ..strokeCap = StrokeCap.round,
      );
    }
  }

  @override
  bool shouldRepaint(_RingPainter o) => o.p != p || o.c != c || o.bg != bg;
}

/// Barra lineal (Figma `bar`): 8 alto, ink-700 de fondo, relleno Volt animado.
class SqLinearProgress extends StatelessWidget {
  const SqLinearProgress({required this.value, super.key, this.height = 6, this.color});

  final double value;
  final double height;
  final Color? color;

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(height / 2),
    child: SizedBox(
      height: height,
      child: Stack(
        children: [
          Positioned.fill(child: ColoredBox(color: context.sq.bgRaised)),
          TweenAnimationBuilder<double>(
            tween: Tween(end: value.clamp(0, 1).toDouble()),
            duration: context.reduceMotion ? Duration.zero : const Duration(milliseconds: 400),
            curve: Curves.easeOutCubic,
            builder: (_, v, _) => FractionallySizedBox(
              widthFactor: v,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: color ?? context.sq.accent,
                  borderRadius: BorderRadius.circular(height / 2),
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

/// Gráfico de línea (Figma `linechart`): 4 guías, área Volt 10 %, línea 3,5 y punto final.
class SqLineChart extends StatelessWidget {
  const SqLineChart({required this.values, super.key, this.labels = const [], this.height = 110});

  final List<double> values;
  final List<String> labels;
  final double height;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    return Column(
      children: [
        SizedBox(
          height: height,
          width: double.infinity,
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: 1),
            duration: context.reduceMotion ? Duration.zero : const Duration(milliseconds: 700),
            curve: Curves.easeOutCubic,
            builder: (_, t, _) =>
                CustomPaint(painter: _LinePainter(values, t, c.accent, c.bgRaised, c.bgBase)),
          ),
        ),
        if (labels.isNotEmpty) ...[
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (final l in labels)
                Text(
                  l,
                  style: context.sqType.caps.copyWith(
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0,
                    color: c.textMuted,
                  ),
                ),
            ],
          ),
        ],
      ],
    );
  }
}

class _LinePainter extends CustomPainter {
  const _LinePainter(this.v, this.t, this.c, this.grid, this.ink);
  final List<double> v;
  final double t;
  final Color c;
  final Color grid;
  final Color ink;

  @override
  void paint(Canvas canvas, Size s) {
    for (var k = 0; k < 4; k++) {
      canvas.drawRect(Rect.fromLTWH(0, s.height * k / 3, s.width, 1), Paint()..color = grid);
    }
    if (v.length < 2) return;
    final mn = v.reduce(math.min);
    final mx = v.reduce(math.max);
    final span = (mx - mn) == 0 ? 1 : mx - mn;
    final pts = [
      for (var i = 0; i < v.length; i++)
        Offset(i * s.width / (v.length - 1), s.height - (v[i] - mn) / span * s.height * t),
    ];
    final line = Path()..moveTo(pts.first.dx, pts.first.dy);
    for (final p in pts.skip(1)) {
      line.lineTo(p.dx, p.dy);
    }
    final area = Path.from(line)
      ..lineTo(s.width, s.height)
      ..lineTo(0, s.height)
      ..close();
    canvas.drawPath(area, Paint()..color = c.withValues(alpha: 0.10));
    canvas.drawPath(
      line,
      Paint()
        ..color = c
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3.5
        ..strokeJoin = StrokeJoin.round,
    );
    canvas.drawCircle(pts.last, 8, Paint()..color = ink);
    canvas.drawCircle(
      pts.last,
      8,
      Paint()
        ..color = c
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3.5,
    );
  }

  @override
  bool shouldRepaint(_LinePainter o) => o.t != t || o.v != v;
}

/// Barras (Figma `barchart`): barra seleccionada Volt, resto ink-600, radio 6.
class SqBarChart extends StatelessWidget {
  const SqBarChart({
    required this.values,
    super.key,
    this.selected,
    this.labels = const [],
    this.height = 56,
  });

  final List<double> values;
  final int? selected;
  final List<String> labels;
  final double height;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final mx = values.isEmpty ? 1.0 : values.reduce(math.max).clamp(1e-9, double.infinity);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        for (var i = 0; i < values.length; i++)
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                FractionallySizedBox(
                  widthFactor: 0.62,
                  child: TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0, end: values[i] / mx),
                    duration: context.reduceMotion
                        ? Duration.zero
                        : Duration(milliseconds: 380 + i * 40),
                    curve: Curves.easeOutCubic,
                    builder: (_, f, _) => Container(
                      height: math.max(values[i] > 0 ? 4 : 2, height * f),
                      decoration: BoxDecoration(
                        color: i == selected ? c.accent : c.borderSubtle,
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                  ),
                ),
                if (labels.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(
                    labels[i],
                    style: context.sqType.caps.copyWith(
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0,
                      color: i == selected ? c.accent : c.textMuted,
                    ),
                  ),
                ],
              ],
            ),
          ),
      ],
    );
  }
}
