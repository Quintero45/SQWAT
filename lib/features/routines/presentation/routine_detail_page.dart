import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../../app/theme/sqwat_theme.dart';
import '../../../core/l10n/labels.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../workout/presentation/start_workout.dart';
import '../data/routine_repository.dart';
import 'routine_actions.dart';

/// Detalle de rutina F03-03 con menú F03-14 (editar, eliminar con DESHACER).
/// "Empezar" abre el logger (tarea 1.21).
class RoutineDetailPage extends ConsumerWidget {
  const RoutineDetailPage({required this.routineId, super.key});

  final String routineId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final routine = ref.watch(routineProvider(routineId)).value;
    final items = ref.watch(routineItemsProvider(routineId)).value ?? const [];
    if (routine == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    final totalSets = items.fold<int>(0, (a, i) => a + i.item.sets);
    final minutes = (items.fold<int>(0, (a, i) => a + i.item.sets * (40 + i.item.restSec)) / 60)
        .round();
    Widget stat(String value, String label) => Expanded(
      child: Container(
        padding: const EdgeInsets.all(SqSpace.m),
        decoration: BoxDecoration(
          color: c.bgElevated,
          borderRadius: BorderRadius.circular(SqRadius.md),
          border: Border.all(color: c.borderSubtle),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(value, style: context.sqType.title.copyWith(fontSize: 26)),
            Text(label.toUpperCase(), style: context.sqType.label.copyWith(color: c.textMuted)),
          ],
        ),
      ),
    );
    return Scaffold(
      appBar: SqTopBar(
        title: '',
        onBack: () => context.pop(),
        actions: [
          IconButton(
            tooltip: l.edit,
            onPressed: () => context.push(Routes.editRoutine(routineId)),
            icon: const Icon(Icons.edit_outlined),
          ),
          PopupMenuButton<String>(
            tooltip: l.more,
            onSelected: (v) async {
              if (v == 'delete') {
                final router = GoRouter.of(context);
                final deleted = await deleteRoutineWithUndo(context, ref, routine);
                if (deleted) router.pop();
              }
            },
            itemBuilder: (_) => [
              PopupMenuItem(
                value: 'delete',
                child: Text(l.delete, style: TextStyle(color: c.danger)),
              ),
            ],
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: SqSpace.screen),
        children: [
          Text(routine.name.toUpperCase(), style: context.sqType.displayM),
          const SizedBox(height: SqSpace.l),
          Row(
            children: [
              stat('${items.length}', l.exercises),
              const SizedBox(width: SqSpace.s),
              stat('$totalSets', l.sets),
              const SizedBox(width: SqSpace.s),
              stat('~$minutes', l.minutes),
            ],
          ),
          const SizedBox(height: SqSpace.xl),
          for (final (i, it) in items.indexed)
            Container(
              margin: const EdgeInsets.only(bottom: SqSpace.s),
              padding: const EdgeInsets.all(SqSpace.l),
              decoration: BoxDecoration(
                color: c.bgElevated,
                borderRadius: BorderRadius.circular(SqRadius.md),
                border: Border.all(color: c.borderSubtle),
              ),
              child: InkWell(
                onTap: () => context.push(Routes.exercise(it.exercise.id)),
                child: Row(
                  children: [
                    Text(
                      (i + 1).toString().padLeft(2, '0'),
                      style: context.sqType.title.copyWith(color: c.accent),
                    ),
                    const SizedBox(width: SqSpace.m),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppLocalizations.of(
                              context,
                            ).exName(it.exercise.nameEs, it.exercise.nameEn).toUpperCase(),
                            style: context.sqType.title.copyWith(fontSize: 18),
                          ),
                          Text(
                            l.setsReps(it.item.sets, it.item.reps, it.item.restSec),
                            style: context.sqType.bodyM.copyWith(color: c.textSecondary),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          const SizedBox(height: SqSpace.huge),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(SqSpace.screen, 8, SqSpace.screen, 12),
          child: SqButton(
            label: l.startWorkout,
            icon: SqIcons.reproducir,
            onPressed: items.isEmpty ? null : () => startWorkout(context, ref, routineId),
          ),
        ),
      ),
    );
  }
}
