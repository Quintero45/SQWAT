import 'package:flutter/material.dart';

import '../../app/theme/sqwat_theme.dart';

/// Tarjeta de opción grande, una sola elección (F01-03/04): icono, título, subtítulo
/// y check. Toda la tarjeta es tocable (≥ 56 dp, se usa con guantes/sudor).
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
  final IconData? icon;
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
      child: Material(
        color: selected ? c.accent : c.bgElevated,
        borderRadius: BorderRadius.circular(SqRadius.lg),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(SqRadius.lg),
          child: Container(
            constraints: const BoxConstraints(minHeight: 64),
            padding: const EdgeInsets.symmetric(horizontal: SqSpace.l, vertical: SqSpace.m),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(SqRadius.lg),
              border: Border.all(color: selected ? c.accent : c.borderSubtle),
            ),
            child: Row(
              children: [
                if (icon != null) ...[
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: selected ? c.textOnAccent.withValues(alpha: 0.12) : c.bgRaised,
                      borderRadius: BorderRadius.circular(SqRadius.sm),
                    ),
                    child: Icon(icon, size: 20, color: selected ? c.textOnAccent : c.accent),
                  ),
                  const SizedBox(width: SqSpace.m),
                ],
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title.toUpperCase(),
                        style: context.sqType.title.copyWith(fontSize: 20, color: fg),
                      ),
                      if (subtitle != null)
                        Text(
                          subtitle!,
                          style: context.sqType.bodyM.copyWith(
                            color: selected ? c.textOnAccent : c.textSecondary,
                          ),
                        ),
                    ],
                  ),
                ),
                trailing ??
                    Icon(
                      selected ? Icons.check_box : Icons.check_box_outline_blank,
                      color: selected ? c.textOnAccent : c.borderStrong,
                    ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
