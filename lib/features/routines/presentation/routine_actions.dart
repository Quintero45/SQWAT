import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/sqwat_theme.dart';
import '../../../core/db/app_database.dart';
import '../../../core/l10n/labels.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../data/routine_repository.dart';

/// Borra una rutina con DESHACER (F03-16) — sin diálogo de "¿seguro?".
///
/// Aprenderás (UX sin diálogos): en vez de preguntar antes, se hace al momento
/// y se ofrece deshacer 5 s. Es posible porque el borrado es SUAVE (`deleted_at`).
/// Única excepción: si la rutina está en tu semana, se confirma (F03-17), porque
/// también la quita del plan. DESHACER la devuelve a esos días.
Future<bool> deleteRoutineWithUndo(BuildContext context, WidgetRef ref, Routine routine) async {
  final l = AppLocalizations.of(context);
  final repo = ref.read(routineRepositoryProvider);
  final messenger = ScaffoldMessenger.of(context);
  final days = await repo.daysUsing(routine.id);
  if (days.isNotEmpty && context.mounted) {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        icon: Icon(Icons.warning_amber, color: ctx.sq.danger),
        title: Text(l.deleteRoutineQ),
        content: Text(l.deleteRoutineInPlan(routine.name, days.map(l.weekdayLong).join(', '))),
        actions: [
          SqButton(
            label: l.cancel,
            variant: SqButtonVariant.ghost,
            expand: false,
            onPressed: () => Navigator.pop(ctx, false),
          ),
          SqButton(
            label: l.delete,
            variant: SqButtonVariant.danger,
            expand: false,
            onPressed: () => Navigator.pop(ctx, true),
          ),
        ],
      ),
    );
    if (ok != true) return false;
  }
  for (final d in days) {
    await repo.assignDay(d);
  }
  await repo.delete(routine.id);
  messenger
    ..clearSnackBars()
    ..showSnackBar(
      SnackBar(
        duration: const Duration(seconds: 5),
        content: Text(l.routineDeleted(routine.name)),
        action: SnackBarAction(
          label: l.undo,
          onPressed: () async {
            await repo.restore(routine.id);
            for (final d in days) {
              await repo.assignDay(d, routineId: routine.id);
            }
          },
        ),
      ),
    );
  return true;
}
