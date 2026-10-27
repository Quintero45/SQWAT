import 'package:flutter/material.dart';

import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';

class ProgressPage extends StatelessWidget {
  const ProgressPage({super.key});

  @override
  Widget build(BuildContext context) => SqPlaceholderPage(
    title: AppLocalizations.of(context).tabProgress,
    icon: Icons.show_chart_rounded,
  );
}
