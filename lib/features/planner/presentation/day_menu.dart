import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../../app/theme/sqwat_theme.dart';
import '../../../core/db/app_database.dart';
import '../../../core/l10n/labels.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../routines/data/routine_repository.dart';
import '../../routines/presentation/routine_actions.dart';
import '../../workout/presentation/start_workout.dart';

/// Menú de un día con rutina (F03-14): editar, duplicar, copiar a otros días,
/// empezar, cambiar/descanso y eliminar. Cada acción es 1 toque.
class DayMenu extends ConsumerWidget {
  const DayMenu({required this.weekday, required this.routine, required this.onChange, super.key});

  final int weekday;
  final Routine routine;

  /// Abre la hoja de asignar (cambiar rutina).
  final VoidCallback onChange;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final repo = ref.read(routineRepositoryProvider);
    final nav = Navigator.of(context);
    Widget row(
      String icon,
      String label,
      VoidCallback onTap, {
      String? hint,
      Color? color,
      Key? key,
    }) => SqPressable(
      key: key,
      onTap: onTap,
      child: SizedBox(
        height: 60,
        child: Row(
          children: [
            SqIcon(icon, color: color ?? c.textPrimary),
            const SizedBox(width: 20),
            Expanded(
              child: Text(
                label,
                style: context.sqType.bodyL.copyWith(
                  fontSize: 17,
                  fontWeight: FontWeight.w500,
                  color: color == c.danger ? c.danger : c.textPrimary,
                ),
              ),
            ),
            if (hint != null)
              Text(hint, style: context.sqType.bodyM.copyWith(fontSize: 12, color: c.textMuted)),
          ],
        ),
      ),
    );
    final messenger = ScaffoldMessenger.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        row(SqIcons.ajustes, l.edit, () {
          nav.pop();
          context.push(Routes.editRoutine(routine.id));
        }, key: const Key('menu-edit')),
        row(
          SqIcons.repetir,
          l.menuDuplicate,
          () async {
            nav.pop();
            await repo.duplicate(routine.id);
            unawaited(SqFeedback.cta());
            messenger
              ..clearSnackBars()
              ..showSnackBar(SnackBar(content: Text(l.routineDuplicated(routine.name))));
          },
          hint: l.oneTap,
          key: const Key('menu-duplicate'),
        ),
        row(SqIcons.mas, l.copyToDays, () async {
          nav.pop();
          await showSqSheet<void>(
            context,
            title: l.copyToDaysTitle,
            child: CopyToDaysSheet(routineId: routine.id),
          );
        }, key: const Key('menu-copy')),
        row(
          SqIcons.reproducir,
          l.startNow,
          () {
            nav.pop();
            startWorkout(context, ref, routine.id);
          },
          color: c.accent,
          key: const Key('menu-start'),
        ),
        row(SqIcons.intercambiar, l.changeRoutine, () {
          nav.pop();
          onChange();
        }, key: const Key('menu-change')),
        row(SqIcons.descanso, l.markRest, () async {
          nav.pop();
          await repo.assignDay(weekday, isRest: true);
        }, key: const Key('menu-rest')),
        row(
          SqIcons.cerrar,
          l.deleteMenu,
          () async {
            nav.pop();
            if (context.mounted) await deleteRoutineWithUndo(context, ref, routine);
          },
          hint: l.withUndo,
          color: c.danger,
          key: const Key('menu-delete'),
        ),
      ],
    );
  }
}

/// F03-15: chips L…D; los días que ya tienen la rutina vienen marcados y fijos.
class CopyToDaysSheet extends ConsumerStatefulWidget {
  const CopyToDaysSheet({required this.routineId, super.key});
  final String routineId;

  @override
  ConsumerState<CopyToDaysSheet> createState() => _CopyToDaysSheetState();
}

class _CopyToDaysSheetState extends ConsumerState<CopyToDaysSheet> {
  final _picked = <int>{};

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final plan = ref.watch(weekPlanProvider).value ?? const <WeekPlanDay>[];
    final has = {
      for (final d in plan)
        if (d.routineId == widget.routineId) d.weekday,
    };
    final cta = switch (_picked.length) {
      0 => l.copyPickDays,
      1 => l.copyToDay(l.weekdayLong(_picked.first).toUpperCase()),
      final n => l.copyToNDays(n),
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l.copyHint, style: context.sqType.bodyM.copyWith(color: c.textSecondary)),
        const SizedBox(height: 20),
        Row(
          spacing: 6,
          children: [
            for (var d = 1; d <= 7; d++)
              Expanded(
                child: SqPressable(
                  key: Key('copy-day-$d'),
                  onTap: () {
                    if (has.contains(d)) return;
                    SqFeedback.tap();
                    setState(() => _picked.contains(d) ? _picked.remove(d) : _picked.add(d));
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 160),
                    height: 40,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: has.contains(d) || _picked.contains(d) ? c.accent : c.bgElevated,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: has.contains(d) || _picked.contains(d) ? c.accent : c.borderSubtle,
                      ),
                    ),
                    child: Text(
                      l.weekdayShort(d),
                      style: context.sqType.title.copyWith(
                        fontSize: 16,
                        color: has.contains(d) || _picked.contains(d)
                            ? c.textOnAccent
                            : c.textPrimary,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 14),
        if (has.isNotEmpty)
          Text(
            l.alreadyHave(_join(l, [for (final d in has.toList()..sort()) l.weekdayShort(d)])),
            style: context.sqType.bodyM.copyWith(fontSize: 12, color: c.textMuted),
          ),
        const SizedBox(height: 48),
        SqButton(
          key: const Key('copy-cta'),
          label: cta,
          onPressed: _picked.isEmpty
              ? null
              : () async {
                  final nav = Navigator.of(context);
                  final messenger = ScaffoldMessenger.of(context);
                  final days = _picked.toList()..sort();
                  await ref.read(routineRepositoryProvider).copyToDays(widget.routineId, days);
                  unawaited(SqFeedback.cta());
                  nav.pop();
                  messenger
                    ..clearSnackBars()
                    ..showSnackBar(
                      SnackBar(
                        content: Text(l.copiedToDays(_join(l, days.map(l.weekdayLong).toList()))),
                      ),
                    );
                },
        ),
      ],
    );
  }
}

String _join(AppLocalizations l, List<String> xs) =>
    xs.length <= 1 ? xs.join() : '${xs.sublist(0, xs.length - 1).join(', ')} y ${xs.last}';
