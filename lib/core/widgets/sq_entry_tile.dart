import 'package:flutter/material.dart';

import '../../app/theme/sqwat_theme.dart';
import 'sq_cards.dart';
import 'sq_icon.dart';

/// Fila de acceso a otra pantalla (Progreso F06-03/04/05, Planes, Herramientas…).
class SqEntryTile extends StatelessWidget {
  const SqEntryTile({
    required this.icon,
    required this.title,
    required this.hint,
    required this.onTap,
    super.key,
  });

  final String icon;
  final String title;
  final String hint;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    return SqCard(
      onTap: onTap,
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: c.accent.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            alignment: Alignment.center,
            child: SqIcon(icon, color: c.accent),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: context.sqType.title.copyWith(fontSize: 18)),
                Text(hint, style: context.sqType.bodyM.copyWith(color: c.textSecondary)),
              ],
            ),
          ),
          SqIcon(SqIcons.chevron, color: c.textMuted),
        ],
      ),
    );
  }
}
