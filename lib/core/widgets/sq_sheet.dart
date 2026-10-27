import 'package:flutter/material.dart';

import '../../app/theme/sqwat_theme.dart';

/// Contenido de una hoja inferior con asa (hoja 09).
class SqSheet extends StatelessWidget {
  const SqSheet({required this.child, super.key, this.title});

  final String? title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    return Container(
      decoration: BoxDecoration(
        color: c.bgElevated,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(SqRadius.xl)),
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
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: c.borderStrong,
                  borderRadius: BorderRadius.circular(SqRadius.pill),
                ),
              ),
            ),
            const SizedBox(height: SqSpace.l),
            if (title != null) ...[
              Text(title!.toUpperCase(), style: context.sqType.title),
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
      builder: (_) => SqSheet(title: title, child: child),
    );
