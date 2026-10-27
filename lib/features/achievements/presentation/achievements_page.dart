import 'package:flutter/material.dart';

import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';

class AchievementsPage extends StatelessWidget {
  const AchievementsPage({super.key});

  @override
  Widget build(BuildContext context) => SqPlaceholderPage(
    title: AppLocalizations.of(context).tabAchievements,
    icon: Icons.emoji_events_rounded,
  );
}
