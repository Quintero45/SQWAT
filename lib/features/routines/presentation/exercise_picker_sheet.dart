import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/sqwat_theme.dart';
import '../../../core/db/app_database.dart';
import '../../../core/l10n/labels.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../library/data/exercise_repository.dart';
import '../../library/presentation/library_view.dart';

/// Selector MÚLTIPLE de ejercicios (F03-09) con búsqueda sin acentos y
/// "sin resultados → crear personalizado" (F03-10). Devuelve los elegidos en orden.
Future<List<Exercise>?> showExercisePicker(BuildContext context) =>
    showModalBottomSheet<List<Exercise>>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const FractionallySizedBox(heightFactor: 0.9, child: _Picker()),
    );

class _Picker extends ConsumerStatefulWidget {
  const _Picker();

  @override
  ConsumerState<_Picker> createState() => _PickerState();
}

class _PickerState extends ConsumerState<_Picker> {
  var _filter = const LibraryFilter();
  final _picked = <Exercise>[];

  Future<void> _createCustom() async {
    final repo = ref.read(exerciseRepositoryProvider);
    final id = await repo.createCustom(_filter.query);
    final all = await repo.watchAll().first;
    setState(() {
      _picked.add(all.firstWhere((e) => e.id == id));
      _filter = const LibraryFilter();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final all = ref.watch(exercisesProvider).value ?? const [];
    final muscles = ref.watch(exerciseMusclesProvider).value ?? const {};
    final list = applyLibraryFilter(all, muscles, _filter);
    const quick = ['pecho', 'cuadriceps', 'dorsales', 'hombros', 'gluteos'];
    return SqSheet(
      title: l.addExercises,
      child: Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              key: const Key('picker-search'),
              decoration: InputDecoration(
                hintText: l.searchExercises,
                prefixIcon: const Icon(Icons.search),
              ),
              onChanged: (q) => setState(() => _filter = _filter.copyWith(query: q)),
            ),
            const SizedBox(height: SqSpace.s),
            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  for (final m in quick) ...[
                    SqChip(
                      label: l.muscle(m),
                      selected: _filter.muscle == m,
                      onTap: () => setState(
                        () => _filter = _filter.copyWith(
                          muscle: () => _filter.muscle == m ? null : m,
                        ),
                      ),
                    ),
                    const SizedBox(width: SqSpace.s),
                  ],
                ],
              ),
            ),
            const SizedBox(height: SqSpace.s),
            Expanded(
              child: list.isEmpty
                  ? SingleChildScrollView(
                      child: SqEmptyState(
                        icon: Icons.search_off,
                        title: l.noResultsTitle,
                        body: l.noResultsBody,
                        actionLabel: _filter.query.trim().isEmpty
                            ? null
                            : l.createNamed(_filter.query.trim()),
                        onAction: _createCustom,
                      ),
                    )
                  : ListView.separated(
                      itemCount: list.length,
                      separatorBuilder: (_, _) => const SizedBox(height: SqSpace.s),
                      itemBuilder: (_, i) {
                        final e = list[i];
                        final on = _picked.any((p) => p.id == e.id);
                        void toggle() => setState(
                          () => on ? _picked.removeWhere((p) => p.id == e.id) : _picked.add(e),
                        );
                        return ExerciseTile(
                          exercise: e,
                          onTap: toggle,
                          trailing: Checkbox(value: on, onChanged: (_) => toggle()),
                        );
                      },
                    ),
            ),
            const SizedBox(height: SqSpace.m),
            if (_picked.isNotEmpty)
              Text(
                _picked.map((e) => e.nameEs).join(' · '),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.sqType.label.copyWith(color: c.accent),
              ),
            const SizedBox(height: SqSpace.s),
            SqButton(
              label: l.addN(_picked.length),
              onPressed: _picked.isEmpty ? null : () => Navigator.pop(context, _picked),
            ),
          ],
        ),
      ),
    );
  }
}
