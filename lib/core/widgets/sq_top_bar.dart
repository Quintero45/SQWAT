import 'package:flutter/material.dart';

import '../../app/theme/sqwat_theme.dart';
import 'sq_button.dart';
import 'sq_icon.dart';

/// Barra superior (Figma `topbar`): botón redondo atrás 44, título Manrope 800 18
/// centrado y acción redonda opcional a la derecha.
class SqTopBar extends StatelessWidget implements PreferredSizeWidget {
  const SqTopBar({required this.title, super.key, this.onBack, this.actions = const []});

  final String title;
  final VoidCallback? onBack;
  final List<Widget> actions;

  @override
  Size get preferredSize => const Size.fromHeight(68);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: SizedBox(
        height: 68,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              SizedBox(
                width: 44,
                child: onBack == null
                    ? null
                    : SqIconButton(
                        icon: SqIcons.atras,
                        size: 44,
                        tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                        onPressed: onBack,
                      ),
              ),
              const SizedBox(width: SqSpace.s),
              Expanded(
                child: Text(
                  title,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.sqType.bodyL.copyWith(fontSize: 18, fontWeight: FontWeight.w800),
                ),
              ),
              const SizedBox(width: SqSpace.s),
              SizedBox(
                width: actions.isEmpty ? 44 : null,
                child: Row(mainAxisSize: MainAxisSize.min, spacing: SqSpace.s, children: actions),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Cabecera grande (Figma `bighead`): antetítulo Volt + título display 52.
class SqPageHeader extends StatelessWidget {
  const SqPageHeader({
    required this.kicker,
    required this.title,
    super.key,
    this.trailing,
    this.titleColor,
    this.titleSize = 52,
  });

  final String kicker;
  final String title;
  final Widget? trailing;
  final Color? titleColor;
  final double titleSize;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(kicker.toUpperCase(), style: context.sqType.kicker.copyWith(color: c.accent)),
              const SizedBox(height: 10),
              Text(
                title.toUpperCase(),
                style: context.sqType.displayL.copyWith(
                  fontSize: titleSize,
                  color: titleColor ?? c.textPrimary,
                ),
              ),
            ],
          ),
        ),
        ?trailing,
      ],
    );
  }
}
