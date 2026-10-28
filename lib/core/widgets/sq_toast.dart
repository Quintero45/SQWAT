import 'package:flutter/material.dart';

import '../../app/theme/sqwat_theme.dart';
import 'sq_icon.dart';

enum SqToastKind { success, info, error }

/// Toast (Figma `toast`): ink-700, franja de color a la izquierda, icono y texto 700 15.
/// Se muestra como SnackBar flotante (acción DESHACER opcional).
void showSqToast(
  BuildContext context,
  String message, {
  SqToastKind kind = SqToastKind.success,
  String? actionLabel,
  VoidCallback? onAction,
  Duration duration = const Duration(seconds: 4),
}) {
  final c = context.sq;
  final color = switch (kind) {
    SqToastKind.success => c.accent,
    SqToastKind.info => c.sky,
    SqToastKind.error => c.danger,
  };
  final icon = switch (kind) {
    SqToastKind.success => SqIcons.check,
    SqToastKind.info => SqIcons.info,
    SqToastKind.error => SqIcons.alerta,
  };
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        duration: duration,
        padding: EdgeInsets.zero,
        backgroundColor: c.bgRaised,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        content: Container(
          constraints: const BoxConstraints(minHeight: 56),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border(left: BorderSide(color: color, width: 6)),
          ),
          padding: const EdgeInsets.only(left: 14, right: 8),
          child: Row(
            children: [
              SqIcon(icon, color: color),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  message,
                  style: context.sqType.bodyM.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
        ),
        action: actionLabel == null
            ? null
            : SnackBarAction(label: actionLabel, textColor: c.accent, onPressed: onAction ?? () {}),
      ),
    );
}
