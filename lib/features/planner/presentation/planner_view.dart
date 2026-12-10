import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../../app/theme/sqwat_theme.dart';
import '../../../core/db/daos/routines_dao.dart';
import '../../../core/l10n/labels.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../plans/data/plan_repository.dart';
import '../../plans/presentation/plans_pages.dart' show planDisplayName;
import '../../routines/data/routine_repository.dart';
import '../../routines/presentation/templates_view.dart';
import 'day_menu.dart';

/// Planificador semanal simple F03-06/07 (tarea 1.14): cada día de L a D tiene
/// una rutina, "Descanso" o nada. Un toque abre la hoja para elegir.
///
/// Aprenderás: modelado semanal con 7 filas fijas (1 = lunes, ISO 8601, igual que
/// `DateTime.weekday`), así "¿qué toca hoy?" es `plan[hoy.weekday]`.
class PlannerView extends ConsumerWidget {
  const PlannerView({super.key, this.today});

  /// Inyectable para tests; por defecto, la fecha real.
  final DateTime? today;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final plan = ref.watch(weekPlanProvider).value ?? const [];
    final routines = {
      for (final r in ref.watch(routineSummariesProvider).value ?? const <RoutineSummary>[])
        r.routine.id: r,
    };
    final todayWd = (today ?? DateTime.now()).weekday;
    final trainingDays = plan.where((d) => routines.containsKey(d.routineId)).length;
    return ListView(
      padding: const EdgeInsets.fromLTRB(SqSpace.screen, 0, SqSpace.screen, SqSpace.huge),
      children: [
        Text(
          l.weekTrainings(trainingDays).toUpperCase(),
          style: context.sqType.label.copyWith(color: c.accent),
        ),
        const SizedBox(height: SqSpace.s),
        for (final d in plan) ...[
          Builder(
            builder: (context) {
              final r = routines[d.routineId];
              final isToday = d.weekday == todayWd;
              final (title, sub) = r != null
                  ? (r.routine.name, l.exerciseCount(r.exerciseCount))
                  : d.isRest
                  ? (l.rest, null)
                  : (l.tapToAssign, null);
              return Material(
                color: c.bgElevated,
                borderRadius: BorderRadius.circular(SqRadius.md),
                child: InkWell(
                  key: Key('day-${d.weekday}'),
                  borderRadius: BorderRadius.circular(SqRadius.md),
                  onTap: () {
                    SqFeedback.tap();
                    void assign() => showSqSheet<void>(
                      context,
                      title: l.weekdayLong(d.weekday),
                      child: _AssignSheet(weekday: d.weekday),
                    );
                    if (r == null) return assign();
                    showSqSheet<void>(
                      context,
                      title: r.routine.name.toUpperCase(),
                      child: DayMenu(weekday: d.weekday, routine: r.routine, onChange: assign),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.all(SqSpace.m),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(SqRadius.md),
                      border: Border.all(color: isToday ? c.accent : c.borderSubtle),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 32,
                          height: 32,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: r != null ? c.accent : c.bgRaised,
                            borderRadius: BorderRadius.circular(SqRadius.sm),
                          ),
                          child: Text(
                            l.weekdayShort(d.weekday),
                            style: context.sqType.label.copyWith(
                              color: r != null ? c.textOnAccent : c.textSecondary,
                            ),
                          ),
                        ),
                        const SizedBox(width: SqSpace.m),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                r != null ? title.toUpperCase() : title,
                                style: r != null
                                    ? context.sqType.title.copyWith(fontSize: 18)
                                    : context.sqType.bodyM.copyWith(color: c.textMuted),
                              ),
                              if (sub != null)
                                Text(
                                  sub,
                                  style: context.sqType.label.copyWith(color: c.textSecondary),
                                ),
                            ],
                          ),
                        ),
                        if (isToday)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: SqSpace.s, vertical: 2),
                            decoration: BoxDecoration(
                              color: c.accent,
                              borderRadius: BorderRadius.circular(SqRadius.sm),
                            ),
                            child: Text(
                              l.todayTag,
                              style: context.sqType.label.copyWith(color: c.textOnAccent),
                            ),
                          ),
                        const SizedBox(width: SqSpace.s),
                        Icon(r == null ? Icons.add : Icons.chevron_right, color: c.accent),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: SqSpace.s),
        ],
        if (routines.isEmpty) ...[
          const SizedBox(height: SqSpace.l),
          Text(
            l.orStartWithTemplate.toUpperCase(),
            style: context.sqType.label.copyWith(color: c.textMuted),
          ),
          const SizedBox(height: SqSpace.s),
          const TemplateQuickChips(),
        ],
        const SizedBox(height: SqSpace.l),
        const _PlansTile(),
      ],
    );
  }
}

/// Acceso a Planes (F11): muestra el plan activo y su semana si lo hay.
class _PlansTile extends ConsumerWidget {
  const _PlansTile();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final active = ref.watch(activePlanProvider).value;
    return SqEntryTile(
      key: const Key('plans-tile'),
      icon: SqIcons.calendario,
      title: l.plansTileTitle,
      hint: active == null
          ? l.plansTileHint
          : l.planActiveTileHint(planDisplayName(l, active.plan), active.week, active.plan.weeks),
      onTap: () => context.go(active == null ? Routes.plans : Routes.activePlan),
    );
  }
}

class _AssignSheet extends ConsumerWidget {
  const _AssignSheet({required this.weekday});

  final int weekday;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final routines = ref.watch(routineSummariesProvider).value ?? const [];
    final repo = ref.read(routineRepositoryProvider);
    Future<void> pick({String? routineId, bool rest = false}) async {
      await repo.assignDay(weekday, routineId: routineId, isRest: rest);
      if (context.mounted) Navigator.pop(context);
    }

    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.6),
      child: ListView(
        shrinkWrap: true,
        children: [
          for (final r in routines)
            ListTile(
              leading: const Icon(Icons.fitness_center),
              title: Text(r.routine.name),
              subtitle: Text(l.exerciseCount(r.exerciseCount)),
              onTap: () => pick(routineId: r.routine.id),
            ),
          ListTile(
            leading: const Icon(Icons.bedtime_outlined),
            title: Text(l.rest),
            onTap: () => pick(rest: true),
          ),
          ListTile(leading: const Icon(Icons.clear), title: Text(l.unassigned), onTap: pick),
        ],
      ),
    );
  }
}
