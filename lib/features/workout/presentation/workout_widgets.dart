import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../app/theme/sqwat_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../domain/set_type.dart';

/// Distintivo de serie (Figma `SetType/*`): paralelogramo 34×32.
/// Normal = número relleno; C/F/D = letra con contorno de color.
class SetBadge extends StatelessWidget {
  const SetBadge({required this.number, required this.type, this.active = false, super.key});

  final int number;
  final SetType type;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final typed = type.letter != null;
    final color = switch (type) {
      SetType.warmup => c.sky,
      SetType.failure => c.danger,
      SetType.drop => c.ember,
      SetType.normal => active ? c.accent : c.bgRaised,
    };
    return SizedBox(
      width: 34,
      height: 32,
      child: CustomPaint(
        painter: _BadgePainter(color: color, filled: !typed),
        child: Center(
          child: Text(
            type.letter ?? '$number',
            style: context.sqType.title.copyWith(
              fontSize: 20,
              color: typed ? color : (active ? c.textOnAccent : c.textPrimary),
            ),
          ),
        ),
      ),
    );
  }
}

class _BadgePainter extends CustomPainter {
  const _BadgePainter({required this.color, required this.filled});
  final Color color;
  final bool filled;

  @override
  void paint(Canvas canvas, Size s) {
    final p = Path()
      ..moveTo(4, 0)
      ..lineTo(34, 0)
      ..lineTo(30, 32)
      ..lineTo(0, 32)
      ..close();
    canvas.drawPath(
      p,
      Paint()
        ..color = color
        ..style = filled ? PaintingStyle.fill : PaintingStyle.stroke
        ..strokeWidth = 2,
    );
  }

  @override
  bool shouldRepaint(_BadgePainter o) => o.color != color || o.filled != filled;
}

/// Confeti de récord (corto, 1,1 s). No se pinta con "reducir movimiento".
class SqConfetti extends StatefulWidget {
  const SqConfetti({super.key});

  @override
  State<SqConfetti> createState() => _SqConfettiState();
}

class _SqConfettiState extends State<SqConfetti> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1100));
  final _rnd = math.Random(7);
  late final _parts = List.generate(
    36,
    (i) => (
      x: _rnd.nextDouble(),
      vx: (_rnd.nextDouble() - 0.5) * 0.6,
      vy: 0.6 + _rnd.nextDouble() * 0.7,
      rot: _rnd.nextDouble() * math.pi,
      kind: i % 3,
    ),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!context.reduceMotion && !_c.isAnimating && _c.value == 0) _c.forward();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (context.reduceMotion) return const SizedBox.shrink();
    final c = context.sq;
    return IgnorePointer(
      child: AnimatedBuilder(
        animation: _c,
        builder: (_, _) => CustomPaint(
          size: Size.infinite,
          painter: _ConfettiPainter(_c.value, _parts, [c.accent, c.textPrimary, c.accentPressed]),
        ),
      ),
    );
  }
}

class _ConfettiPainter extends CustomPainter {
  _ConfettiPainter(this.t, this.parts, this.colors);
  final double t;
  final List<({double x, double vx, double vy, double rot, int kind})> parts;
  final List<Color> colors;

  @override
  void paint(Canvas canvas, Size s) {
    if (t == 0 || t == 1) return;
    final fade = t < 0.7 ? 1.0 : (1 - t) / 0.3;
    for (final p in parts) {
      final x = (p.x + p.vx * t) * s.width;
      final y = s.height * (1 - p.vy * t + 0.9 * t * t);
      canvas.save();
      canvas.translate(x, y);
      canvas.rotate(p.rot + t * 8);
      canvas.drawRect(
        const Rect.fromLTWH(-4, -2, 8, 4),
        Paint()..color = colors[p.kind].withValues(alpha: fade),
      );
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(_ConfettiPainter o) => o.t != t;
}

/// Caja de valor KG/REPS del logger (40 de alto, radio 10, display 22).
class ValueBox extends StatelessWidget {
  const ValueBox({
    required this.text,
    required this.background,
    required this.foreground,
    this.border,
    this.onTap,
    this.onDrag,
    this.semanticLabel,
    super.key,
  });

  final String text;
  final Color background;
  final Color foreground;
  final Color? border;
  final VoidCallback? onTap;

  /// Desliza ← → para ajustar (±1 paso por cada 24 px).
  final ValueChanged<int>? onDrag;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    var acc = 0.0;
    return Semantics(
      label: semanticLabel,
      button: onTap != null,
      child: GestureDetector(
        onTap: onTap,
        onHorizontalDragStart: onDrag == null ? null : (_) => acc = 0,
        onHorizontalDragUpdate: onDrag == null
            ? null
            : (d) {
                acc += d.delta.dx;
                while (acc.abs() >= 24) {
                  onDrag!(acc.sign.toInt());
                  acc -= 24 * acc.sign;
                }
              },
        child: AnimatedContainer(
          duration: SqMotion.tab,
          height: 40,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: background,
            borderRadius: BorderRadius.circular(10),
            border: border == null ? null : Border.all(color: border!, width: 1.5),
          ),
          child: AnimatedSwitcher(
            duration: context.reduceMotion ? Duration.zero : const Duration(milliseconds: 160),
            transitionBuilder: (child, a) => FadeTransition(
              opacity: a,
              child: SlideTransition(
                position: Tween(begin: const Offset(0, 0.3), end: Offset.zero).animate(a),
                child: child,
              ),
            ),
            child: Text(
              text,
              key: ValueKey(text),
              style: context.sqType.title.copyWith(fontSize: 22, color: foreground),
            ),
          ),
        ),
      ),
    );
  }
}

/// Casilla ✓ del logger (60×40). Anima el check al marcar.
class CheckBox60 extends StatelessWidget {
  const CheckBox60({
    required this.state,
    required this.onTap,
    required this.semanticLabel,
    super.key,
  });

  /// 'empty' | 'active' | 'done' | 'pr'
  final String state;
  final VoidCallback? onTap;
  final String semanticLabel;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final (bg, border, fg) = switch (state) {
      'done' => (c.accent, null, c.textOnAccent),
      'pr' => (c.bgBase, null, c.accent),
      'active' => (Colors.transparent, c.accent, c.accent),
      _ => (Colors.transparent, c.borderStrong, c.borderStrong),
    };
    return Semantics(
      button: true,
      checked: state == 'done' || state == 'pr',
      label: semanticLabel,
      child: SqPressable(
        onTap: onTap ?? () {},
        child: AnimatedContainer(
          duration: SqMotion.tab,
          width: 60,
          height: 40,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(10),
            border: border == null ? null : Border.all(color: border, width: 2),
          ),
          child: state == 'pr'
              ? Text('PR', style: context.sqType.title.copyWith(fontSize: 20, color: fg))
              : TweenAnimationBuilder<double>(
                  key: ValueKey(state),
                  tween: Tween(begin: state == 'done' && !context.reduceMotion ? 0.4 : 1, end: 1),
                  duration: const Duration(milliseconds: 260),
                  curve: Curves.easeOutBack,
                  builder: (_, s, child) => Transform.scale(scale: s, child: child),
                  child: SqIcon(SqIcons.check, color: fg),
                ),
        ),
      ),
    );
  }
}
