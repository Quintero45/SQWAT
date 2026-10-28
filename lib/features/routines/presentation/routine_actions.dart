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
      barrierColor: const Color(0x99000000),
      builder: (ctx) =>
          _ConfirmDeleteInPlan(body: l.deleteRoutineInPlan(days.map(l.weekdayShort).join(', '))),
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

/// F03-17: tarjeta oscura con icono de alerta, ELIMINAR (rojo) y CANCELAR (borde Volt).
class _ConfirmDeleteInPlan extends StatelessWidget {
  const _ConfirmDeleteInPlan({required this.body});
  final String body;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    return Dialog(
      backgroundColor: c.bgElevated,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: BorderSide(color: c.borderSubtle),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 56,
              height: 56,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: c.danger.withValues(alpha: 0.18),
                borderRadius: BorderRadius.circular(14),
              ),
              child: SqIcon(SqIcons.alerta, color: c.danger),
            ),
            const SizedBox(height: 20),
            Text(l.deleteRoutineQBig, style: context.sqType.displayM.copyWith(fontSize: 30)),
            const SizedBox(height: 8),
            Text(body, style: context.sqType.bodyM.copyWith(color: c.textPrimary)),
            const SizedBox(height: 4),
            Text(l.confirmOnlyHere, style: context.sqType.bodyM.copyWith(color: c.textMuted)),
            const SizedBox(height: 22),
            SqButton(
              key: const Key('confirm-delete'),
              label: l.delete,
              variant: SqButtonVariant.danger,
              size: SqButtonSize.m,
              onPressed: () => Navigator.pop(context, true),
            ),
            const SizedBox(height: 8),
            SqPressable(
              onTap: () => Navigator.pop(context, false),
              child: Container(
                height: 34,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(17),
                  border: Border.all(color: c.accent, width: 2),
                ),
                child: Text(l.cancel, style: context.sqType.title.copyWith(color: c.accent)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
