import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../../app/theme/sqwat_theme.dart';
import '../../../core/db/app_database.dart';
import '../../../core/l10n/labels.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../data/exercise_repository.dart';

/// Filtro actual de la biblioteca (se conserva al cambiar de pestaña).
class LibraryFilterController extends Notifier<LibraryFilter> {
  @override
  LibraryFilter build() => const LibraryFilter();

  void set(LibraryFilter f) => state = f;
}

final libraryFilterProvider = NotifierProvider<LibraryFilterController, LibraryFilter>(
  LibraryFilterController.new,
);

/// Resultado filtrado: combina dos streams (ejercicios + músculos) y el filtro.
/// Aprenderás: un Provider derivado se recalcula solo cuando cambia algo de lo que lee.
final filteredExercisesProvider = Provider<AsyncValue<List<Exercise>>>((ref) {
  final all = ref.watch(exercisesProvider);
  final muscles = ref.watch(exerciseMusclesProvider);
  final f = ref.watch(libraryFilterProvider);
  if (all is! AsyncData<List<Exercise>> || muscles is! AsyncData) {
    return const AsyncLoading();
  }
  return AsyncData(applyLibraryFilter(all.value, muscles.value!, f));
});

/// Biblioteca F05-01 con búsqueda sin acentos, chips de músculo y filtros F05-02.
class LibraryView extends ConsumerStatefulWidget {
  const LibraryView({super.key});

  @override
  ConsumerState<LibraryView> createState() => _LibraryViewState();
}

class _LibraryViewState extends ConsumerState<LibraryView> {
  late final _search = TextEditingController(text: ref.read(libraryFilterProvider).query);

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _set(LibraryFilter f) => ref.read(libraryFilterProvider.notifier).set(f);

  Future<void> _createCustom(String name) async {
    final id = await ref.read(exerciseRepositoryProvider).createCustom(name);
    if (mounted) await context.push<void>(Routes.exercise(id));
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final f = ref.watch(libraryFilterProvider);
    final result = ref.watch(filteredExercisesProvider);
    const quickMuscles = ['pecho', 'cuadriceps', 'dorsales', 'hombros', 'gluteos', 'biceps'];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: SqSpace.screen),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  key: const Key('library-search'),
                  controller: _search,
                  textInputAction: TextInputAction.search,
                  decoration: InputDecoration(
                    hintText: l.searchExercises,
                    prefixIcon: const Icon(Icons.search),
                  ),
                  onChanged: (q) => _set(f.copyWith(query: q)),
                ),
              ),
              const SizedBox(width: SqSpace.s),
              Badge(
                isLabelVisible: f.activeCount > 0,
                label: Text('${f.activeCount}'),
                child: IconButton.filledTonal(
                  tooltip: l.filters,
                  onPressed: () =>
                      showSqSheet<void>(context, title: l.filters, child: const _FilterSheet()),
                  icon: const Icon(Icons.tune),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: SqSpace.m),
        SizedBox(
          height: 40,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: SqSpace.screen),
            children: [
              SqChip(
                label: l.all,
                selected: f.muscle == null,
                onTap: () => _set(f.copyWith(muscle: () => null)),
              ),
              for (final m in quickMuscles) ...[
                const SizedBox(width: SqSpace.s),
                SqChip(
                  label: l.muscle(m),
                  selected: f.muscle == m,
                  onTap: () => _set(f.copyWith(muscle: () => f.muscle == m ? null : m)),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: SqSpace.s),
        Expanded(
          child: switch (result) {
            AsyncData(:final value) when value.isEmpty => SingleChildScrollView(
              child: SqEmptyState(
                icon: Icons.search_off,
                title: l.noResultsTitle,
                body: l.noResultsBody,
                actionLabel: f.query.trim().isEmpty ? null : l.createNamed(f.query.trim()),
                onAction: () => _createCustom(f.query),
              ),
            ),
            AsyncData(:final value) => ListView.separated(
              padding: const EdgeInsets.fromLTRB(
                SqSpace.screen,
                SqSpace.s,
                SqSpace.screen,
                SqSpace.huge,
              ),
              itemCount: value.length + 1,
              separatorBuilder: (_, _) => const SizedBox(height: SqSpace.s),
              itemBuilder: (context, i) => i == 0
                  ? Text(
                      l.exerciseCount(value.length).toUpperCase(),
                      style: context.sqType.label.copyWith(color: c.accent),
                    )
                  : ExerciseTile(
                      exercise: value[i - 1],
                      onTap: () => context.push(Routes.exercise(value[i - 1].id)),
                    ),
            ),
            _ => const Center(child: CircularProgressIndicator()),
          },
        ),
      ],
    );
  }
}

/// Fila de ejercicio reutilizable (biblioteca y selector).
class ExerciseTile extends ConsumerWidget {
  const ExerciseTile({required this.exercise, required this.onTap, super.key, this.trailing});

  final Exercise exercise;
  final VoidCallback onTap;
  final Widget? trailing;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final muscles = ref.watch(exerciseMusclesProvider).value?[exercise.id] ?? const [];
    final primary = muscles.where((m) => m.role == 'primary').map((m) => l.muscle(m.muscle));
    final subtitle = [
      ...primary,
      if (exercise.equipmentJson.isNotEmpty) l.equip(exercise.equipmentJson.first),
    ].join(' · ');
    return Material(
      color: c.bgElevated,
      borderRadius: BorderRadius.circular(SqRadius.md),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(SqRadius.md),
        child: Container(
          constraints: const BoxConstraints(minHeight: 64),
          padding: const EdgeInsets.symmetric(horizontal: SqSpace.l, vertical: SqSpace.m),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(SqRadius.md),
            border: Border.all(color: c.borderSubtle),
          ),
          child: Row(
            children: [
              Icon(Icons.fitness_center, color: c.accent, size: 20),
              const SizedBox(width: SqSpace.m),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      exercise.nameEs.toUpperCase(),
                      style: context.sqType.title.copyWith(fontSize: 18),
                    ),
                    if (subtitle.isNotEmpty)
                      Text(subtitle, style: context.sqType.bodyM.copyWith(color: c.textSecondary)),
                  ],
                ),
              ),
              if (exercise.isFavorite) Icon(Icons.star, color: c.accent, size: 18),
              if (exercise.isCustom)
                Padding(
                  padding: const EdgeInsets.only(left: SqSpace.s),
                  child: Text(l.custom, style: context.sqType.label.copyWith(color: c.sky)),
                ),
              ?trailing,
            ],
          ),
        ),
      ),
    );
  }
}

class _FilterSheet extends ConsumerWidget {
  const _FilterSheet();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final f = ref.watch(libraryFilterProvider);
    void set(LibraryFilter n) => ref.read(libraryFilterProvider.notifier).set(n);
    Widget section(String title, List<Widget> chips) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title.toUpperCase(), style: context.sqType.label.copyWith(color: c.textMuted)),
        const SizedBox(height: SqSpace.s),
        Wrap(spacing: SqSpace.s, runSpacing: SqSpace.s, children: chips),
        const SizedBox(height: SqSpace.l),
      ],
    );
    final total = ref.watch(filteredExercisesProvider).value?.length ?? 0;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        section(l.muscleGroup, [
          for (final m in DomainLabels.muscles)
            SqChip(
              label: l.muscle(m),
              selected: f.muscle == m,
              onTap: () => set(f.copyWith(muscle: () => f.muscle == m ? null : m)),
            ),
        ]),
        section(l.equipment, [
          for (final e in DomainLabels.equipment)
            SqChip(
              label: l.equip(e),
              selected: f.equipment == e,
              onTap: () => set(f.copyWith(equipment: () => f.equipment == e ? null : e)),
            ),
        ]),
        section(l.type, [
          for (final t in ['compuesto', 'aislado'])
            SqChip(
              label: l.exerciseType(t),
              selected: f.type == t,
              onTap: () => set(f.copyWith(type: () => f.type == t ? null : t)),
            ),
        ]),
        Row(
          children: [
            Expanded(
              child: SqButton(
                label: l.clear,
                variant: SqButtonVariant.secondary,
                onPressed: () => set(LibraryFilter(query: f.query)),
              ),
            ),
            const SizedBox(width: SqSpace.m),
            Expanded(
              child: SqButton(label: l.showCount(total), onPressed: () => Navigator.pop(context)),
            ),
          ],
        ),
      ],
    );
  }
}
