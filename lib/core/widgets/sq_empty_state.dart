import 'package:flutter/material.dart';

import '../../app/theme/sqwat_theme.dart';
import 'sq_button.dart';

/// Estado vacío: ilustración + texto + CTA (hoja 10).
class SqEmptyState extends StatelessWidget {
  const SqEmptyState({
    required this.title,
    required this.body,
    super.key,
    this.icon = Icons.fitness_center,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final String body;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    return Padding(
      padding: const EdgeInsets.all(SqSpace.screen),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 96,
            height: 96,
            decoration: BoxDecoration(
              color: c.bgBrand,
              shape: BoxShape.circle,
              // Punteado = "aún sin datos" en el lenguaje visual de SQWAT.
              border: Border.all(color: c.borderStrong, width: 2),
            ),
            child: Icon(icon, size: 40, color: c.accent),
          ),
          const SizedBox(height: SqSpace.xl),
          Text(title.toUpperCase(), textAlign: TextAlign.center, style: context.sqType.title),
          const SizedBox(height: SqSpace.s),
          Text(
            body,
            textAlign: TextAlign.center,
            style: context.sqType.bodyM.copyWith(color: c.textSecondary),
          ),
          if (actionLabel != null) ...[
            const SizedBox(height: SqSpace.xl),
            SqButton(label: actionLabel!, onPressed: onAction, expand: false),
          ],
        ],
      ),
    );
  }
}
