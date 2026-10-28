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
          SqNavItem(icon: SqIcons.inicio, label: l.tabToday),
          SqNavItem(icon: SqIcons.mancuerna, label: l.tabWorkouts),
          SqNavItem(icon: SqIcons.progreso, label: l.tabProgress),
          SqNavItem(icon: SqIcons.trofeo, label: l.tabAchievements),
          SqNavItem(icon: SqIcons.perfil, label: l.tabProfile),
        ],
      ),
    );
  }
}
