import 'package:flutter/material.dart';

import '../../app/theme/sqwat_theme.dart';
import 'sq_button.dart';
import 'sq_icon.dart';

/// Estado vacío (Figma `emptyscreen`): ilustración recortada de Figma, título display
/// centrado de 46, texto y CTA primario.
class SqEmptyState extends StatelessWidget {
  const SqEmptyState({
    required this.title,
    required this.body,
    super.key,
    this.art = SqArt.emptyWorkouts,
    this.actionLabel,
    this.actionIcon,
    this.onAction,
  });

  /// Nombre de un [SqArt].
  final String art;
  final String title;
  final String body;
  final String? actionLabel;
  final String? actionIcon;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: SqSpace.screen, vertical: SqSpace.l),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SqArtwork(art, width: 260, height: 210),
          const SizedBox(height: SqSpace.xxl),
          Text(
            title.toUpperCase(),
            textAlign: TextAlign.center,
            style: context.sqType.displayM.copyWith(fontSize: 46),
          ),
          const SizedBox(height: SqSpace.m),
          Text(
            body,
            textAlign: TextAlign.center,
            style: context.sqType.bodyM.copyWith(
              fontWeight: FontWeight.w600,
              color: c.textSecondary,
            ),
          ),
          if (actionLabel != null) ...[
            const SizedBox(height: SqSpace.xxl),
            SqButton(label: actionLabel!, icon: actionIcon, onPressed: onAction),
          ],
        ],
      ),
    );
  }
}
