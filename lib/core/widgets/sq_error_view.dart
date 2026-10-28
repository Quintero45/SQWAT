import 'package:flutter/material.dart';

import '../../app/theme/sqwat_theme.dart';
import '../../l10n/gen/app_localizations.dart';
import 'sq_button.dart';
import 'sq_icon.dart';

/// Estado de error de pantalla (Figma F10-01): ilustración, mensaje humano,
/// REINTENTAR y VOLVER A INICIO.
class SqErrorView extends StatelessWidget {
  const SqErrorView({super.key, this.onRetry, this.onHome});
  final VoidCallback? onRetry;
  final VoidCallback? onHome;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final l = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.all(SqSpace.screen),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SqArtwork(SqArt.error, width: 250, height: 180),
          const SizedBox(height: 24),
          Text(l.errorTitle, style: context.sqType.displayL, textAlign: TextAlign.center),
          const SizedBox(height: 8),
          Text(
            l.errorBody,
            style: context.sqType.bodyM.copyWith(color: c.textSecondary),
            textAlign: TextAlign.center,
          ),
          if (onRetry != null) ...[
            const SizedBox(height: 24),
            SqButton(label: l.retry, icon: SqIcons.repetir, onPressed: onRetry),
          ],
          if (onHome != null) ...[
            const SizedBox(height: 12),
            SqButton(label: l.backHome, variant: SqButtonVariant.ghost, onPressed: onHome),
          ],
        ],
      ),
    );
  }
}
