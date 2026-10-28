import 'package:flutter/material.dart';

import '../../app/theme/sqwat_theme.dart';

/// Hoja inferior (Figma `sheet`): ink-900, radio 28, asa 44×5, título display 32.
class SqSheet extends StatelessWidget {
  const SqSheet({required this.child, super.key, this.title});

  final String? title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    return Container(
      decoration: BoxDecoration(
        color: c.bgSurface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        border: Border(top: BorderSide(color: c.borderSubtle)),
      ),
      padding: const EdgeInsets.fromLTRB(SqSpace.screen, SqSpace.m, SqSpace.screen, SqSpace.screen),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 44,
                height: 5,
                decoration: BoxDecoration(
                  color: c.borderStrong,
                  borderRadius: BorderRadius.circular(SqRadius.pill),
                ),
              ),
            ),
            const SizedBox(height: SqSpace.xl),
            if (title != null) ...[
              Text(title!.toUpperCase(), style: context.sqType.displayM.copyWith(fontSize: 32)),
              const SizedBox(height: SqSpace.l),
            ],
            child,
          ],
        ),
      ),
    );
  }
}

/// Abre una [SqSheet] (scrim negro 60 % viene del tema).
Future<T?> showSqSheet<T>(BuildContext context, {required Widget child, String? title}) =>
    showModalBottomSheet<T>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      useRootNavigator: true,
      builder: (_) => SqSheet(title: title, child: child),
    );
