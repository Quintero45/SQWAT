import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../../app/theme/sqwat_theme.dart';
import '../../../core/db/daos/routines_dao.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../data/routine_repository.dart';
import 'routine_actions.dart';
import 'templates_view.dart';

/// Lista de rutinas F03-02 (vacío F03-01 con plantillas a 1 toque).
class RoutinesView extends ConsumerWidget {
  const RoutinesView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final routines = ref.watch(routineSummariesProvider);
    return switch (routines) {
      AsyncData(:final value) when value.isEmpty => ListView(
        padding: const EdgeInsets.only(bottom: SqSpace.huge),
        children: [
          SqEmptyState(
            title: l.emptyRoutinesTitle,
            body: l.emptyRoutinesBody,
            actionLabel: l.createRoutine,
            onAction: () => context.push(Routes.newRoutine),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: SqSpace.screen),
            child: Text(
              l.orStartWithTemplate.toUpperCase(),
              style: context.sqType.label.copyWith(color: context.sq.textMuted),
            ),
          ),
          const SizedBox(height: SqSpace.s),
          const TemplateQuickChips(),
        ],
      ),
      AsyncData(:final value) => ListView.separated(
        padding: const EdgeInsets.fromLTRB(SqSpace.screen, 0, SqSpace.screen, 96),
        itemCount: value.length,
        separatorBuilder: (_, _) => const SizedBox(height: SqSpace.s),
        itemBuilder: (_, i) => RoutineCard(summary: value[i]),
      ),
      _ => const Center(child: CircularProgressIndicator()),
    };
  }
}

class RoutineCard extends ConsumerWidget {
  const RoutineCard({required this.summary, super.key});

  final RoutineSummary summary;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final r = summary.routine;
    return Dismissible(
      key: ValueKey(r.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: SqSpace.xl),
        decoration: BoxDecoration(
          color: c.danger,
          borderRadius: BorderRadius.circular(SqRadius.lg),
        ),
        child: const Icon(Icons.delete_outline, color: Colors.white),
      ),
      confirmDismiss: (_) => deleteRoutineWithUndo(context, ref, r),
      child: Material(
        color: c.bgElevated,
        borderRadius: BorderRadius.circular(SqRadius.lg),
        child: InkWell(
          borderRadius: BorderRadius.circular(SqRadius.lg),
          onTap: () => context.push(Routes.routine(r.id)),
          child: Container(
            padding: const EdgeInsets.all(SqSpace.l),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(SqRadius.lg),
              border: Border.all(color: c.borderSubtle),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        r.name.toUpperCase(),
                        style: context.sqType.title.copyWith(fontSize: 22),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        l.routineCardSub(summary.exerciseCount, summary.totalSets),
                        style: context.sqType.bodyM.copyWith(color: c.textSecondary),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.chevron_right, color: c.accent),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
