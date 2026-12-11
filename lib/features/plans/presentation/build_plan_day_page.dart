import 'package:flutter/foundation.dart' show ValueListenable;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/sqwat_theme.dart';
import '../../../core/l10n/labels.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../injuries/data/injury_repository.dart' show exerciseNamesProvider;
import '../../injuries/domain/injury_rules.dart';
import '../../injuries/presentation/injury_widgets.dart';
import '../domain/plan_builder.dart';
import 'plan_labels.dart';
import 'plan_widgets.dart';

/// Carga más alta de [exerciseId] sobre las molestias de [plan]: (carga, zona de la molestia).
(ZoneLoad, String?) planLoadOf(PlanBuilder b, GeneratedPlan plan, String exerciseId) {
  var worst = ZoneLoad.none;
  String? zone;
  final primaries = b.meta(exerciseId)?.primaries ?? const <String>[];
  for (final m in plan.request.injuries) {
    final load = loadOn(exerciseId, m.zone, primaryMuscles: primaries);
    if (load.index > worst.index) {
      worst = load;
      zone = m.zone;
    }
  }
  return (worst, zone);
}

/// Subtítulo de una fila de ejercicio: «4 × 8 · 90 s» (+ «· cuida tu rodilla» si carga media).
String planRowSub(AppLocalizations l, PlanBuilder b, GeneratedPlan plan, PlanEntry e) {
  final timed = b.meta(e.exerciseId)?.timed ?? false;
  var s = l.planRowRest(planSetsLabel(l, e, timed: timed), e.restSec);
  if (e.slot.role == SlotRole.cardio) s = planSetsLabel(l, e, timed: timed);
  final (load, zone) = planLoadOf(b, plan, e.exerciseId);
  if (load == ZoneLoad.mid && zone != null) s = '$s · ${l.planRowCare(l.zoneLower(zone))}';
  return s;
}

String planRoleLabel(AppLocalizations l, SlotRole r) => switch (r) {
  SlotRole.main => l.planRole_main,
  SlotRole.accessory => l.planRole_accessory,
  SlotRole.isolation => l.planRole_isolation,
  SlotRole.cardio => l.planRole_cardio,
};

/// Zonas (claves) de las molestias que tocan algún ejercicio del día con carga media.
List<String> planDayCareZones(PlanBuilder b, GeneratedPlan plan, GeneratedDay d) {
  final out = <String>[];
  for (final e in d.entries) {
    final (load, zone) = planLoadOf(b, plan, e.exerciseId);
    if (load == ZoneLoad.mid && zone != null && !out.contains(zone)) out.add(zone);
  }
  return out;
}

/// F23-06 · Detalle del día: ejercicios con ⇄ para cambiar por otro del mismo patrón.
class BuildPlanDayPage extends ConsumerWidget {
  const BuildPlanDayPage({
    required this.plan,
    required this.builder,
    required this.dayIndex,
    required this.onSwap,
    super.key,
  });

  final ValueListenable<GeneratedPlan> plan;
  final PlanBuilder builder;
  final int dayIndex;

  /// Aplica el cambio (día, posición, id nuevo) en el plan de la pantalla anterior.
  final void Function(int day, int index, String exerciseId) onSwap;

  Future<void> _swap(
    BuildContext context,
    GeneratedPlan p,
    int index,
    Map<String, String> names,
  ) async {
    final entry = p.days[dayIndex].entries[index];
    final picked = await showAlternativesSheet(
      context,
      builder: builder,
      plan: p,
      dayIndex: dayIndex,
      entry: entry,
      names: names,
    );
    if (picked != null) onSwap(dayIndex, index, picked);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final names = ref.watch(exerciseNamesProvider).value ?? const <String, String>{};
    return Scaffold(
      body: SafeArea(
        child: ValueListenableBuilder<GeneratedPlan>(
          valueListenable: plan,
          builder: (context, p, _) {
            final d = p.days[dayIndex];
            final zones = planDayCareZones(builder, p, d);
            final caring = p.request.injuries.isNotEmpty
                ? {for (final m in p.request.injuries) l.zoneLower(m.zone)}.join(', ')
                : null;
            return Column(
              children: [
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(SqSpace.screen, 8, SqSpace.screen, 16),
                    children: [
                      const PlanTopBar(),
                      const SizedBox(height: 14),
                      PlanHeader(
                        kicker: l.planDayKicker(l.weekdayLong(d.weekday)),
                        title: planDayLabel(l, d.key),
                      ),
                      const SizedBox(height: 14),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: [
                          PlanMetaTag(l.exerciseCount(d.entries.length)),
                          PlanMetaTag(l.planDayMin(d.estimatedMinutes)),
                          if (zones.isNotEmpty && caring != null)
                            PlanMetaTag(l.planDayCaringChip(caring), ember: true),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Row(
                        spacing: 8,
                        children: [
                          SqIcon(SqIcons.intercambiar, color: context.sq.textMuted, size: 16),
                          Expanded(
                            child: Text(
                              l.planDayHelp,
                              style: context.sqType.bodyM.copyWith(
                                fontSize: 12,
                                color: context.sq.textMuted,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      for (final (i, e) in d.entries.indexed) ...[
                        if (i > 0) const SizedBox(height: 8),
                        PlanExerciseRow(
                          key: Key('build-entry-$dayIndex-$i'),
                          exerciseId: e.exerciseId,
                          tag: '${planRoleLabel(l, e.slot.role)} · ${patternLabel(l, e.pattern)}',
                          name: names[e.exerciseId] ?? e.exerciseId,
                          sub: planRowSub(l, builder, p, e),
                          warn: e.relaxed,
                          swapKey: Key('build-swap-$dayIndex-$i'),
                          swapTooltip: l.planBuildSwapTooltip,
                          onSwap: () => _swap(context, p, i, names),
                        ),
                      ],
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(SqSpace.screen, 0, SqSpace.screen, 16),
                  child: SqButton(
                    key: const Key('build-day-done'),
                    label: l.planBuildDone,
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// F23-07 · Hoja de alternativas: elige una y confirma con CAMBIAR EJERCICIO.
Future<String?> showAlternativesSheet(
  BuildContext context, {
  required PlanBuilder builder,
  required GeneratedPlan plan,
  required int dayIndex,
  required PlanEntry entry,
  required Map<String, String> names,
}) {
  final l = AppLocalizations.of(context);
  final alts = builder.alternatives(plan, dayIndex, entry);
  final zones = {for (final m in plan.request.injuries) l.zoneLower(m.zone)}.join(', ');
  final name = names[entry.exerciseId] ?? entry.exerciseId;
  final idx = plan.days[dayIndex].entries.indexOf(entry);
  var picked = alts.isEmpty ? null : alts.first;
  final pattern = patternLabel(l, entry.pattern);
  return showPlanSheet<String>(
    context,
    kicker: l.planSheetKicker(name),
    title: alts.isEmpty ? l.planBuildSwapTitle : l.planAltTitle(alts.length),
    intro: alts.isEmpty
        ? l.planBuildNoAlternatives
        : (zones.isEmpty ? l.planAltBody(pattern) : l.planAltBodyCaring(pattern, zones)),
    body: (ctx) => StatefulBuilder(
      builder: (ctx, setState) => Column(
        spacing: 8,
        children: [
          for (final id in alts)
            Builder(
              builder: (_) {
                final (load, zone) = planLoadOf(builder, plan, id);
                final care = load != ZoneLoad.none && zone != null;
                final z = zone == null ? '' : l.zoneLower(zone);
                final tag = plan.request.injuries.isEmpty
                    ? l.planAltTagSame
                    : (care ? l.planAltTagCare(z) : l.planAltTagIdeal(zones));
                final newEntry = builder.swap(plan, dayIndex, idx, id).days[dayIndex].entries[idx];
                return PlanExerciseRow(
                  key: Key('build-alt-$id'),
                  exerciseId: id,
                  tag: tag,
                  warn: care,
                  selected: picked == id,
                  name: names[id] ?? id,
                  sub: planRowSub(l, builder, plan, newEntry),
                  onTap: () => setState(() => picked = id),
                );
              },
            ),
        ],
      ),
    ),
    footer: alts.isEmpty
        ? null
        : Builder(
            builder: (ctx) => SqButton(
              key: const Key('build-alt-confirm'),
              label: l.planAltConfirm,
              onPressed: () => Navigator.pop(ctx, picked),
            ),
          ),
  );
}
