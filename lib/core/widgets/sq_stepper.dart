import 'dart:async';

import 'package:flutter/material.dart';

import '../../app/theme/sqwat_theme.dart';
import '../feedback/sq_feedback.dart';
import 'sq_icon.dart';

/// Stepper ± (hoja 02). Mantener pulsado repite el cambio.
///
/// Aprenderás: el widget NO guarda el valor; lo recibe y avisa con
/// [onChanged] ("widget controlado"). Así el estado vive en un solo sitio.
class SqStepper extends StatefulWidget {
  const SqStepper({
    required this.value,
    required this.onChanged,
    required this.label,
    super.key,
    this.step = 1,
    this.min = 0,
    this.max = 9999,
    this.unit,
    this.dense = false,
  });

  final double value;
  final ValueChanged<double> onChanged;
  final String label;
  final double step;
  final double min;
  final double max;
  final String? unit;

  /// Versión estrecha (dos en una fila, F12-02): botones de 40 y valor de 56.
  final bool dense;

  @override
  State<SqStepper> createState() => _SqStepperState();
}

class _SqStepperState extends State<SqStepper> {
  Timer? _repeat;

  void _change(int dir) {
    final next = (widget.value + dir * widget.step).clamp(widget.min, widget.max);
    if (next != widget.value) widget.onChanged(next.toDouble());
  }

  void _startRepeat(int dir) {
    _repeat?.cancel();
    _repeat = Timer.periodic(const Duration(milliseconds: 120), (_) => _change(dir));
  }

  void _stopRepeat() {
    _repeat?.cancel();
    _repeat = null;
  }

  @override
  void dispose() {
    _stopRepeat();
    super.dispose();
  }

  String get _text {
    final v = widget.value;
    return v == v.roundToDouble()
        ? v.toInt().toString()
        : v.toStringAsFixed(1).replaceAll('.', ',');
  }

  Widget _btn(String icon, int dir, String semantic) {
    final c = context.sq;
    final plus = dir > 0;
    return Semantics(
      button: true,
      label: semantic,
      child: GestureDetector(
        onTap: () {
          SqFeedback.tap();
          _change(dir);
        },
        onLongPressStart: (_) => _startRepeat(dir),
        onLongPressEnd: (_) => _stopRepeat(),
        child: Container(
          width: widget.dense ? 40 : 48,
          height: 52,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: plus ? c.accent : c.bgRaised,
            borderRadius: BorderRadius.circular(10),
          ),
          child: SqIcon(icon, color: plus ? c.textOnAccent : c.textPrimary),
        ),
      ),
    );
  }

  /// Figma `stepper`: 64 alto, radio 14, borde 2; − ink-700, + Volt; valor display 30.
  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    return Container(
      height: 64,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: c.bgElevated,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: c.borderSubtle, width: 2),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _btn(SqIcons.menos, -1, 'Disminuir ${widget.label}'),
          Semantics(
            label: '${widget.label}, $_text${widget.unit == null ? '' : ' ${widget.unit}'}',
            excludeSemantics: true,
            child: ConstrainedBox(
              constraints: BoxConstraints(minWidth: widget.dense ? 56 : 100),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AnimatedSwitcher(
                    duration: context.reduceMotion
                        ? Duration.zero
                        : const Duration(milliseconds: 160),
                    transitionBuilder: (child, a) => ScaleTransition(scale: a, child: child),
                    child: Text(
                      _text,
                      key: ValueKey(_text),
                      textAlign: TextAlign.center,
                      style: context.sqType.title.copyWith(fontSize: 30, height: 1),
                    ),
                  ),
                  if (widget.unit != null)
                    Text(
                      widget.unit!.toUpperCase(),
                      style: context.sqType.caps.copyWith(
                        fontSize: 10,
                        letterSpacing: 1,
                        color: c.textSecondary,
                      ),
                    ),
                ],
              ),
            ),
          ),
          _btn(SqIcons.mas, 1, 'Aumentar ${widget.label}'),
        ],
      ),
    );
  }
}
