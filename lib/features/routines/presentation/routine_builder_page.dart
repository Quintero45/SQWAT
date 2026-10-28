import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../../app/theme/sqwat_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../application/routine_builder_controller.dart';
import 'exercise_picker_sheet.dart';

/// Constructor de rutina en UNA pantalla (F03-08, tarea 1.12): nombre, ejercicios
/// con series/reps/descanso, añadir varios a la vez (F03-09) y reordenar
/// arrastrando (F03-11). Sirve para crear y para editar.
class RoutineBuilderPage extends ConsumerStatefulWidget {
  const RoutineBuilderPage({super.key, this.routineId});

  final String? routineId;

  @override
  ConsumerState<RoutineBuilderPage> createState() => _RoutineBuilderPageState();
}

class _RoutineBuilderPageState extends ConsumerState<RoutineBuilderPage> {
  final _name = TextEditingController();
  bool _saving = false;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    final id = await ref.read(routineBuilderProvider(widget.routineId).notifier).save();
    if (!mounted) return;
    // Al crear vamos al detalle; al editar volvemos a donde estábamos.
    if (widget.routineId == null) {
      context.pushReplacement(Routes.routine(id));
    } else {
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final provider = routineBuilderProvider(widget.routineId);
    final draft = ref.watch(provider);
    final ctrl = ref.read(provider.notifier);
    // Cuando llega el borrador cargado, rellenamos el campo una sola vez.
    ref.listen(provider.select((d) => d.loading), (was, now) {
      if (was == true && !now) _name.text = ref.read(provider).name;
    });

    return Scaffold(
      appBar: SqTopBar(
        title: widget.routineId == null ? l.newRoutine : l.editRoutine,
        onBack: () => context.pop(),
      ),
      body: draft.loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: SqSpace.screen),
                  child: TextField(
                    key: const Key('routine-name'),
                    controller: _name,
                    textCapitalization: TextCapitalization.sentences,
                    style: context.sqType.title.copyWith(fontSize: 26),
                    decoration: InputDecoration(hintText: l.routineNameHint),
                    onChanged: ctrl.rename,
                  ),
                ),
                const SizedBox(height: SqSpace.s),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: SqSpace.screen),
                  child: Text(
                    l.routineStats(draft.items.length, draft.totalSets, draft.estimatedMinutes),
                    style: context.sqType.label.copyWith(color: c.textMuted),
                  ),
                ),
                const SizedBox(height: SqSpace.m),
                Expanded(
                  child: ReorderableListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: SqSpace.screen),
                    itemCount: draft.items.length,
                    onReorder: ctrl.move,
                    footer: Padding(
                      padding: const EdgeInsets.only(top: SqSpace.s, bottom: SqSpace.xl),
                      child: SqButton(
                        label: l.addExercises,
                        icon: SqIcons.mas,
                        variant: SqButtonVariant.secondary,
                        onPressed: () async {
                          final picked = await showExercisePicker(context);
                          if (picked != null) await ctrl.addExercises(picked);
                        },
                      ),
                    ),
                    itemBuilder: (context, i) {
                      final it = draft.items[i];
                      return Container(
                        key: ValueKey(it.key),
                        margin: const EdgeInsets.only(bottom: SqSpace.s),
                        padding: const EdgeInsets.all(SqSpace.m),
                        decoration: BoxDecoration(
                          color: c.bgElevated,
                          borderRadius: BorderRadius.circular(SqRadius.md),
                          border: Border.all(color: c.borderSubtle),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                ReorderableDragStartListener(
                                  index: i,
                                  child: Icon(Icons.drag_indicator, color: c.textMuted),
                                ),
                                const SizedBox(width: SqSpace.s),
                                Expanded(
                                  child: Text(
                                    it.exerciseName.toUpperCase(),
                                    style: context.sqType.title.copyWith(fontSize: 18),
                                  ),
                                ),
                                IconButton(
                                  tooltip: l.remove,
                                  onPressed: () => ctrl.remove(i),
                                  icon: Icon(Icons.close, color: c.textMuted),
                                ),
                              ],
                            ),
                            const SizedBox(height: SqSpace.s),
                            Wrap(
                              spacing: SqSpace.m,
                              runSpacing: SqSpace.s,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                SqMiniStepper(
                                  label: l.sets,
                                  value: it.sets,
                                  max: 20,
                                  onChanged: (v) => ctrl.setSets(i, v),
                                ),
                                SqMiniStepper(
                                  label: l.reps,
                                  value: it.reps,
                                  max: 100,
                                  onChanged: (v) => ctrl.setReps(i, v),
                                ),
                                ActionChip(
                                  avatar: const Icon(Icons.timer_outlined, size: 18),
                                  label: Text(l.restSeconds(it.restSec)),
                                  tooltip: l.restTapToChange,
                                  onPressed: () => ctrl.cycleRest(i),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(SqSpace.screen),
          child: SqButton(
            label: l.saveRoutine,
            loading: _saving,
            onPressed: draft.canSave && !_saving ? _save : null,
          ),
        ),
      ),
    );
  }
}
