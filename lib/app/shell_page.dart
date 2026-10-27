import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/widgets/widgets.dart';
import '../l10n/gen/app_localizations.dart';

/// Contenedor con la barra inferior. [StatefulNavigationShell] conserva el
/// estado (scroll, pila) de cada pestaña al cambiar entre ellas.
class ShellPage extends StatelessWidget {
  const ShellPage({required this.shell, super.key});

  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(
      body: shell,
      bottomNavigationBar: SqNavBar(
        currentIndex: shell.currentIndex,
        // Tocar la pestaña activa vuelve a su raíz.
        onTap: (i) => shell.goBranch(i, initialLocation: i == shell.currentIndex),
        items: [
          SqNavItem(icon: Icons.today_rounded, label: l.tabToday),
          SqNavItem(icon: Icons.fitness_center_rounded, label: l.tabWorkouts),
          SqNavItem(icon: Icons.show_chart_rounded, label: l.tabProgress),
          SqNavItem(icon: Icons.emoji_events_rounded, label: l.tabAchievements),
          SqNavItem(icon: Icons.person_rounded, label: l.tabProfile),
        ],
      ),
    );
  }
}
