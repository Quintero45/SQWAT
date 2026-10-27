import 'package:flutter/material.dart';

import '../../app/theme/sqwat_theme.dart';
import '../../l10n/gen/app_localizations.dart';
import 'sq_top_bar.dart';

/// Página temporal para pestañas que se construyen en bloques siguientes.
class SqPlaceholderPage extends StatelessWidget {
  const SqPlaceholderPage({required this.title, required this.icon, super.key});

  final String title;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    return Scaffold(
      appBar: SqTopBar(title: title),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(SqSpace.screen),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 48, color: c.accent),
              const SizedBox(height: SqSpace.l),
              Text(
                AppLocalizations.of(context).placeholderSoon,
                textAlign: TextAlign.center,
                style: context.sqType.bodyM.copyWith(color: c.textSecondary),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
