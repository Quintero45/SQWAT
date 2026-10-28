import 'package:flutter/material.dart';

import '../../app/theme/sqwat_theme.dart';
import '../feedback/sq_feedback.dart';

/// Hace "presionable" cualquier cosa: escala 0,98 + vibración de selección.
class SqPressable extends StatefulWidget {
  const SqPressable({required this.onTap, required this.child, super.key, this.onLongPress});

  final VoidCallback onTap;
  final VoidCallback? onLongPress;
  final Widget child;

  @override
  State<SqPressable> createState() => _SqPressableState();
}

class _SqPressableState extends State<SqPressable> {
  bool _down = false;

  @override
  Widget build(BuildContext context) => GestureDetector(
    behavior: HitTestBehavior.opaque,
    onTapDown: (_) => setState(() => _down = true),
    onTapUp: (_) => setState(() => _down = false),
    onTapCancel: () => setState(() => _down = false),
    onTap: () {
      SqFeedback.tap();
      widget.onTap();
    },
    onLongPress: widget.onLongPress,
    child: AnimatedScale(
      scale: _down && !context.reduceMotion ? 0.98 : 1,
      duration: SqMotion.press,
      child: widget.child,
    ),
  );
}

/// Entrada escalonada de listas: sube 12 px y aparece, con retraso por [index].
/// Con "reducir movimiento" se muestra directamente.
class SqStagger extends StatefulWidget {
  const SqStagger({required this.index, required this.child, super.key});

  final int index;
  final Widget child;

  @override
  State<SqStagger> createState() => _SqStaggerState();
}

class _SqStaggerState extends State<SqStagger> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 320));

  @override
  void initState() {
    super.initState();
    Future<void>.delayed(Duration(milliseconds: 40 * widget.index.clamp(0, 8)), () {
      if (mounted) _c.forward();
    });
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (context.reduceMotion) return widget.child;
    final a = CurvedAnimation(parent: _c, curve: Curves.easeOutCubic);
    return FadeTransition(
      opacity: a,
      child: AnimatedBuilder(
        animation: a,
        builder: (_, child) =>
            Transform.translate(offset: Offset(0, 12 * (1 - a.value)), child: child),
        child: widget.child,
      ),
    );
  }
}

/// Número que "cuenta" hasta [value] (600 ms). [text] es el valor final ya formateado;
/// durante la animación se muestran enteros/decimales con el mismo número de decimales.
class SqCountUp extends StatelessWidget {
  const SqCountUp({required this.value, required this.text, required this.style, super.key});

  final double value;
  final String text;
  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    if (context.reduceMotion) return Text(text, style: style);
    final decimals = text.contains(RegExp('[.,]')) ? text.split(RegExp('[.,]')).last.length : 0;
    final sep = text.contains(',') ? ',' : '.';
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: value),
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeOutCubic,
      builder: (_, v, _) =>
          Text(v == value ? text : v.toStringAsFixed(decimals).replaceAll('.', sep), style: style),
    );
  }
}

/// Entrada corta (fundido + sube 12 px, 220 ms). Sin animación con "reducir movimiento".
class SqEnter extends StatelessWidget {
  const SqEnter({required this.child, super.key});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (context.reduceMotion) return child;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
      builder: (_, t, c) => Opacity(
        opacity: t,
        child: Transform.translate(offset: Offset(0, 12 * (1 - t)), child: c),
      ),
      child: child,
    );
  }
}
