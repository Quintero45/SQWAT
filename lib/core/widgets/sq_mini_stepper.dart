import 'package:flutter/material.dart';

import '../../app/theme/sqwat_theme.dart';
import 'sq_icon.dart';

/// Stepper compacto para filas de lista (series · reps en el constructor, F03-08).
/// Botones de 40 dp: más pequeño que [SqStepper] pero sigue siendo cómodo.
class SqMiniStepper extends StatelessWidget {
  const SqMiniStepper({
    required this.value,
    required this.onChanged,
    required this.label,
    super.key,
    this.min = 1,
    this.max = 99,
  });

  final int value;
  final ValueChanged<int> onChanged;
  final String label;
  final int min;
  final int max;

  Widget _btn(BuildContext context, String icon, int delta, String semantic) {
    final c = context.sq;
    final next = value + delta;
    final enabled = next >= min && next <= max;
    return Semantics(
      button: true,
      label: semantic,
      child: InkWell(
        onTap: enabled ? () => onChanged(next) : null,
        borderRadius: BorderRadius.circular(SqRadius.sm),
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: c.bgRaised,
            borderRadius: BorderRadius.circular(SqRadius.sm),
          ),
          alignment: Alignment.center,
          child: SqIcon(icon, size: 18, color: enabled ? c.textPrimary : c.textMuted),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _btn(context, SqIcons.menos, -1, 'Disminuir $label'),
            Semantics(
              label: '$label, $value',
              excludeSemantics: true,
              child: SizedBox(
                width: 40,
                child: Text(
                  '$value',
                  textAlign: TextAlign.center,
                  style: context.sqType.title.copyWith(fontSize: 22),
                ),
              ),
            ),
            _btn(context, SqIcons.mas, 1, 'Aumentar $label'),
          ],
        ),
        const SizedBox(height: 2),
        Text(label.toUpperCase(), style: context.sqType.label.copyWith(color: c.textMuted)),
      ],
    );
  }
}
