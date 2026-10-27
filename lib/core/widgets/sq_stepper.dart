import 'dart:async';

import 'package:flutter/material.dart';

import '../../app/theme/sqwat_theme.dart';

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
  });

  final double value;
  final ValueChanged<double> onChanged;
  final String label;
  final double step;
  final double min;
  final double max;
  final String? unit;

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
    final s = v == v.roundToDouble() ? v.toInt().toString() : v.toStringAsFixed(1);
    return widget.unit == null ? s : '$s ${widget.unit}';
  }

  Widget _btn(IconData icon, int dir, String semantic) {
    final c = context.sq;
    return Semantics(
      button: true,
      label: semantic,
      child: GestureDetector(
        onTap: () => _change(dir),
        onLongPressStart: (_) => _startRepeat(dir),
        onLongPressEnd: (_) => _stopRepeat(),
        child: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: c.bgRaised,
            borderRadius: BorderRadius.circular(SqRadius.md),
          ),
          child: Icon(icon, color: c.textPrimary),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    return Container(
      padding: const EdgeInsets.all(SqSpace.s),
      decoration: BoxDecoration(
        color: c.bgElevated,
        borderRadius: BorderRadius.circular(SqRadius.md),
        border: Border.all(color: c.borderSubtle),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _btn(Icons.remove, -1, 'Disminuir ${widget.label}'),
          Semantics(
            label: '${widget.label}, $_text',
            excludeSemantics: true,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minWidth: 96),
              child: Text(
                _text,
                textAlign: TextAlign.center,
                style: context.sqType.title.copyWith(fontSize: 32),
              ),
            ),
          ),
          _btn(Icons.add, 1, 'Aumentar ${widget.label}'),
        ],
      ),
    );
  }
}
