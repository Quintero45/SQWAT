import 'package:flutter/material.dart';

import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) =>
      SqPlaceholderPage(title: AppLocalizations.of(context).tabProfile, icon: Icons.person_rounded);
}
