import 'package:flutter/material.dart';

import '../../app/theme/sqwat_theme.dart';
import 'sq_controls.dart';
import 'sq_icon.dart';
import 'sq_motion.dart';

/// Tarjeta de opción grande (Figma F01-03 `Option`): 78 alto, radio 16; seleccionada
/// Volt con caja de icono ink. Toda la tarjeta es tocable.
class SqOptionCard extends StatelessWidget {
  const SqOptionCard({
    required this.title,
    required this.selected,
    required this.onTap,
    super.key,
    this.subtitle,
    this.icon,
    this.trailing,
  });

  final String title;
  final String? subtitle;

  /// Nombre de un [SqIcons].
  final String? icon;
  final bool selected;
  final VoidCallback onTap;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final fg = selected ? c.textOnAccent : c.textPrimary;
    return Semantics(
      selected: selected,
      button: true,
      child: SqPressable(
        onTap: onTap,
        child: AnimatedContainer(
          duration: SqMotion.tab,
          curve: Curves.easeOutCubic,
          constraints: const BoxConstraints(minHeight: 78),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: selected ? c.accent : c.bgElevated,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: selected ? c.accent : c.borderSubtle),
          ),
          child: Row(
            children: [
              if (icon != null) ...[
                AnimatedContainer(
                  duration: SqMotion.tab,
                  width: 48,
                  height: 48,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: selected ? c.textOnAccent : c.bgRaised,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: SqIcon(icon!, color: c.accent),
                ),
                const SizedBox(width: 16),
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title.toUpperCase(),
                      style: context.sqType.title.copyWith(fontSize: 26, color: fg),
                    ),
                    if (subtitle != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        subtitle!,
                        style: context.sqType.bodyM.copyWith(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: selected ? c.textOnAccent : c.textSecondary,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              trailing ?? SqCheckbox(value: selected, inverted: true),
            ],
          ),
        ),
      ),
    );
  }
}
