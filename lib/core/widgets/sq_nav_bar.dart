import 'package:flutter/material.dart';

import '../../app/theme/sqwat_theme.dart';
import '../feedback/sq_feedback.dart';
import 'sq_icon.dart';

class SqNavItem {
  const SqNavItem({required this.icon, required this.label});

  /// Nombre de un [SqIcons].
  final String icon;
  final String label;
}

/// Barra inferior de 5 tabs (Figma `navbar`): fondo ink-900, línea superior,
/// pill Volt 60×32 detrás del icono activo y etiqueta Volt 800 debajo.
class SqNavBar extends StatelessWidget {
  const SqNavBar({required this.items, required this.currentIndex, required this.onTap, super.key});

  final List<SqNavItem> items;
  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final dur = context.reduceMotion ? Duration.zero : SqMotion.tab;
    return Container(
      decoration: BoxDecoration(
        color: c.bgSurface,
        border: Border(top: BorderSide(color: c.borderSubtle)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 72,
          child: Row(
            children: [
              for (var i = 0; i < items.length; i++)
                Expanded(
                  child: Semantics(
                    selected: i == currentIndex,
                    button: true,
                    label: items[i].label,
                    excludeSemantics: true,
                    child: InkResponse(
                      onTap: () {
                        if (i != currentIndex) SqFeedback.tap();
                        onTap(i);
                      },
                      radius: 36,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          AnimatedContainer(
                            duration: dur,
                            curve: Curves.easeOutBack,
                            width: i == currentIndex ? 60 : 36,
                            height: 32,
                            decoration: BoxDecoration(
                              color: i == currentIndex ? c.accent : Colors.transparent,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            alignment: Alignment.center,
                            child: SqIcon(
                              items[i].icon,
                              color: i == currentIndex ? c.textOnAccent : c.textSecondary,
                            ),
                          ),
                          const SizedBox(height: 6),
                          AnimatedDefaultTextStyle(
                            duration: dur,
                            style: context.sqType.bodyM.copyWith(
                              fontSize: 12,
                              height: 1.2,
                              fontWeight: i == currentIndex ? FontWeight.w800 : FontWeight.w600,
                              color: i == currentIndex ? c.accent : c.textSecondary,
                            ),
                            child: Text(items[i].label),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
