import 'package:flutter/material.dart';

import '../../app/theme/sqwat_theme.dart';
import '../../l10n/gen/app_localizations.dart';
import 'sq_button.dart';

/// Estado de error de pantalla (F10): mensaje humano + REINTENTAR.
class SqErrorView extends StatelessWidget {
  const SqErrorView({super.key, this.onRetry});
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final l = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.all(SqSpace.screen),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.error_outline, color: c.danger, size: 48),
          const SizedBox(height: 16),
          Text(l.errorTitle, style: context.sqType.displayM, textAlign: TextAlign.center),
          const SizedBox(height: 8),
          Text(
            l.errorBody,
            style: context.sqType.bodyM.copyWith(color: c.textSecondary),
            textAlign: TextAlign.center,
          ),
          if (onRetry != null) ...[
            const SizedBox(height: 20),
            SqButton(label: l.retry, onPressed: onRetry),
          ],
        ],
      ),
    );
  }
}
