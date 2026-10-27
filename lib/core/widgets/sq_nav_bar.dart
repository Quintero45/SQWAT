import 'package:flutter/material.dart';

import '../../app/theme/sqwat_theme.dart';

class SqNavItem {
  const SqNavItem({required this.icon, required this.label});
  final IconData icon;
  final String label;
}

/// Barra inferior de 5 tabs con pill Volt en el activo (hoja 06).
/// Es un NavigationBar de Material tematizado: reutilizamos accesibilidad gratis.
class SqNavBar extends StatelessWidget {
  const SqNavBar({required this.items, required this.currentIndex, required this.onTap, super.key});

  final List<SqNavItem> items;
  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: c.borderSubtle)),
      ),
      child: NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: onTap,
        backgroundColor: c.bgSurface,
        indicatorColor: c.accent,
        elevation: 0,
        height: 72,
        labelTextStyle: WidgetStateProperty.resolveWith(
          (s) => context.sqType.label.copyWith(
            fontSize: 11,
            letterSpacing: 0.3,
            color: s.contains(WidgetState.selected) ? c.textPrimary : c.textSecondary,
          ),
        ),
        destinations: [
          for (final i in items)
            NavigationDestination(
              icon: Icon(i.icon, color: c.textSecondary),
              selectedIcon: Icon(i.icon, color: c.textOnAccent),
              label: i.label,
            ),
        ],
      ),
    );
  }
}
