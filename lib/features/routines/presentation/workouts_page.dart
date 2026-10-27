import 'package:flutter/material.dart';

import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';

/// Pestaña Entrenos (placeholder). El constructor de rutinas llega en el bloque B.
class WorkoutsPage extends StatelessWidget {
  const WorkoutsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(
      appBar: SqTopBar(title: l.tabWorkouts),
      body: Center(
        child: SqEmptyState(
          title: l.emptyRoutinesTitle,
          body: l.emptyRoutinesBody,
          actionLabel: l.createRoutine,
        ),
      ),
    );
  }
}
