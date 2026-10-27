import 'package:flutter/material.dart';

import '../../app/theme/sqwat_theme.dart';

/// Chip de filtro/selección (hoja 03): off · on · disabled.
class SqChip extends StatelessWidget {
  const SqChip({required this.label, required this.selected, super.key, this.onTap});

  final String label;
  final bool selected;

  /// null = deshabilitado.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    return Semantics(
      selected: selected,
      button: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(SqRadius.sm),
        child: Opacity(
          opacity: onTap == null ? 0.4 : 1,
          child: AnimatedContainer(
            duration: SqMotion.press,
            constraints: const BoxConstraints(minHeight: 36),
            padding: const EdgeInsets.symmetric(horizontal: SqSpace.m, vertical: SqSpace.s),
            decoration: BoxDecoration(
              color: selected ? c.accent : c.bgRaised,
              borderRadius: BorderRadius.circular(SqRadius.sm),
              border: Border.all(color: selected ? c.accent : c.borderSubtle),
            ),
            child: Text(
              label,
              style: context.sqType.label.copyWith(
                color: selected ? c.textOnAccent : c.textPrimary,
                letterSpacing: 0.4,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
