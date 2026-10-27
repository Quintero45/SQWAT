import 'package:flutter/material.dart';

import '../../app/theme/sqwat_theme.dart';

/// Cabecera superior (hoja 06). Título display en MAYÚSCULAS.
class SqTopBar extends StatelessWidget implements PreferredSizeWidget {
  const SqTopBar({required this.title, super.key, this.onBack, this.actions = const []});

  final String title;
  final VoidCallback? onBack;
  final List<Widget> actions;

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    return SafeArea(
      bottom: false,
      child: SizedBox(
        height: 64,
        child: Row(
          children: [
            if (onBack != null)
              IconButton(
                onPressed: onBack,
                tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                icon: Icon(Icons.arrow_back, color: c.textPrimary),
              )
            else
              const SizedBox(width: SqSpace.screen),
            Expanded(
              child: Text(
                title.toUpperCase(),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.sqType.title.copyWith(fontSize: 28),
              ),
            ),
            ...actions,
            const SizedBox(width: SqSpace.s),
          ],
        ),
      ),
    );
  }
}
