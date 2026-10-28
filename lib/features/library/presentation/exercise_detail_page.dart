import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/sqwat_theme.dart';
import '../../../core/l10n/labels.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../routines/data/routine_repository.dart';
import '../data/exercise_repository.dart';

/// Ficha de ejercicio F05-03/05…18 (tarea 1.11): Resumen · Técnica y errores · Músculos.
///
/// Aprenderás: `DefaultTabController` + `TabBarView` para pestañas, y cómo mostrar
/// contenido estructurado (listas numeradas, tarjetas de error, barras de %).
/// Si el ejercicio no tiene ficha completa se ve la plantilla genérica (F05-18).
/// La demo ilustrada y el mapa muscular dibujado llegan en v1.1 (ver docs).
class ExerciseDetailPage extends ConsumerWidget {
  const ExerciseDetailPage({required this.exerciseId, super.key});

  final String exerciseId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final detail = ref.watch(exerciseDetailProvider(exerciseId));
    return switch (detail) {
      AsyncData(value: final d?) => DefaultTabController(
        length: 3,
        child: Scaffold(
          appBar: SqTopBar(
            title: '',
            onBack: () => context.pop(),
            actions: [
              IconButton(
                tooltip: d.exercise.isFavorite ? l.unfavorite : l.favorite,
                onPressed: () => ref.read(exerciseRepositoryProvider).toggleFavorite(d.exercise),
                icon: Icon(
                  d.exercise.isFavorite ? Icons.star : Icons.star_border,
                  color: d.exercise.isFavorite ? c.accent : c.textPrimary,
                ),
              ),
            ],
          ),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: SqSpace.screen),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _TitleSplit(d.exercise.nameEs),
                    const SizedBox(height: SqSpace.s),
                    Wrap(
                      spacing: SqSpace.s,
                      children: [
                        _Tag(l.exerciseType(d.exercise.type)),
                        _Tag(l.difficulty(d.exercise.difficulty)),
                        if (d.exercise.isCustom) _Tag(l.custom),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: SqSpace.m),
              TabBar(
                isScrollable: true,
                tabAlignment: TabAlignment.start,
                tabs: [
                  Tab(text: l.tabSummary),
                  Tab(text: l.tabTechnique),
                  Tab(text: l.tabMuscles),
                ],
              ),
              Expanded(
                child: TabBarView(children: [_SummaryTab(d), _TechniqueTab(d), _MusclesTab(d)]),
              ),
            ],
          ),
          bottomNavigationBar: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(SqSpace.screen),
              child: SqButton(
                label: l.addToRoutine,
                icon: SqIcons.mas,
                onPressed: () => showSqSheet<void>(
                  context,
                  title: l.addToRoutine,
                  child: _AddToRoutineSheet(exerciseId: exerciseId, name: d.exercise.nameEs),
                ),
              ),
            ),
          ),
        ),
      ),
      AsyncData() => Scaffold(
        appBar: SqTopBar(title: '', onBack: () => context.pop()),
        body: Center(
          child: SqEmptyState(title: l.notFound, body: ''),
        ),
      ),
      _ => const Scaffold(body: Center(child: CircularProgressIndicator())),
    };
  }
}

/// "SENTADILLA TRASERA": la última palabra en color de acento, como en el diseño.
class _TitleSplit extends StatelessWidget {
  const _TitleSplit(this.name);

  final String name;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final words = name.toUpperCase().split(' ');
    final head = words.length > 1 ? '${words.sublist(0, words.length - 1).join(' ')} ' : '';
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(text: head),
          TextSpan(
            text: words.last,
            style: TextStyle(color: c.accent),
          ),
        ],
      ),
      style: context.sqType.displayM,
    );
  }
}

class _Tag extends StatelessWidget {
  const _Tag(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: SqSpace.s, vertical: 2),
      decoration: BoxDecoration(
        color: c.bgRaised,
        borderRadius: BorderRadius.circular(SqRadius.sm),
        border: Border.all(color: c.borderSubtle),
      ),
      child: Text(text.toUpperCase(), style: context.sqType.label.copyWith(color: c.accent)),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section(this.title, this.child);

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: SqSpace.xl),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title.toUpperCase(),
          style: context.sqType.label.copyWith(color: context.sq.textMuted),
        ),
        const SizedBox(height: SqSpace.s),
        child,
      ],
    ),
  );
}

class _GenericEmpty extends StatelessWidget {
  const _GenericEmpty();

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return SqEmptyState(art: SqArt.emptyPrs, title: l.noSheetTitle, body: l.noSheetBody);
  }
}

class _SummaryTab extends StatelessWidget {
  const _SummaryTab(this.d);

  final ExerciseDetail d;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final content = d.content;
    final body = context.sqType.bodyM.copyWith(color: c.textSecondary);
    return ListView(
      padding: const EdgeInsets.all(SqSpace.screen),
      children: [
        if (content == null)
          const _GenericEmpty()
        else ...[
          _Section(l.whatIsIt, Text(content.descriptionEs, style: body)),
          _Section(l.whatFor, Text(content.purposeEs, style: body)),
          _Section(
            l.benefits,
            Column(
              children: [
                for (final b in content.benefitsJson)
                  Padding(
                    padding: const EdgeInsets.only(bottom: SqSpace.s),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.check, size: 18, color: c.accent),
                        const SizedBox(width: SqSpace.s),
                        Expanded(child: Text(b, style: body)),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ],
        if (d.exercise.equipmentJson.isNotEmpty)
          _Section(
            l.equipment,
            Wrap(
              spacing: SqSpace.s,
              children: [for (final e in d.exercise.equipmentJson) _Tag(l.equip(e))],
            ),
          ),
      ],
    );
  }
}

class _TechniqueTab extends StatelessWidget {
  const _TechniqueTab(this.d);

  final ExerciseDetail d;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final content = d.content;
    if (content == null) return const SingleChildScrollView(child: _GenericEmpty());
    return ListView(
      padding: const EdgeInsets.all(SqSpace.screen),
      children: [
        _Section(
          l.howTo,
          Column(
            children: [
              for (final (i, s) in content.stepsJson.indexed)
                Padding(
                  padding: const EdgeInsets.only(bottom: SqSpace.s),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 24,
                        height: 24,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: c.accent,
                          borderRadius: BorderRadius.circular(SqRadius.sm),
                        ),
                        child: Text(
                          '${i + 1}',
                          style: context.sqType.label.copyWith(color: c.textOnAccent),
                        ),
                      ),
                      const SizedBox(width: SqSpace.m),
                      Expanded(child: Text(s, style: context.sqType.bodyM)),
                    ],
                  ),
                ),
            ],
          ),
        ),
        Row(
          children: [
            Icon(Icons.warning_amber, color: c.danger, size: 18),
            const SizedBox(width: SqSpace.xs),
            Text(
              l.commonMistakes.toUpperCase(),
              style: context.sqType.label.copyWith(color: c.danger),
            ),
          ],
        ),
        const SizedBox(height: SqSpace.s),
        for (final m in d.mistakes)
          Container(
            margin: const EdgeInsets.only(bottom: SqSpace.s),
            padding: const EdgeInsets.all(SqSpace.m),
            decoration: BoxDecoration(
              color: c.bgElevated,
              borderRadius: BorderRadius.circular(SqRadius.md),
              border: Border.all(color: c.danger.withValues(alpha: 0.6)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.close, color: c.danger, size: 18),
                    const SizedBox(width: SqSpace.xs),
                    Expanded(child: Text(m.title, style: context.sqType.bodyL)),
                  ],
                ),
                const SizedBox(height: SqSpace.xs),
                Text(m.callout, style: context.sqType.bodyM.copyWith(color: c.textSecondary)),
              ],
            ),
          ),
      ],
    );
  }
}

class _MusclesTab extends StatelessWidget {
  const _MusclesTab(this.d);

  final ExerciseDetail d;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    if (d.muscles.isEmpty) return const SingleChildScrollView(child: _GenericEmpty());
    Widget bar(String muscle, int pct, bool primary) => Padding(
      padding: const EdgeInsets.only(bottom: SqSpace.m),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(child: Text(l.muscle(muscle), style: context.sqType.bodyM)),
              Text('$pct %', style: context.sqType.label.copyWith(color: c.textSecondary)),
            ],
          ),
          const SizedBox(height: SqSpace.xs),
          ClipRRect(
            borderRadius: BorderRadius.circular(SqRadius.pill),
            child: LinearProgressIndicator(
              value: pct / 100,
              minHeight: 8,
              backgroundColor: c.bgRaised,
              color: primary ? c.accent : c.sky,
            ),
          ),
        ],
      ),
    );
    return ListView(
      padding: const EdgeInsets.all(SqSpace.screen),
      children: [
        if (d.primary.isNotEmpty)
          _Section(
            l.primary,
            Column(children: [for (final m in d.primary) bar(m.muscle, m.pct, true)]),
          ),
        if (d.secondary.isNotEmpty)
          _Section(
            l.secondary,
            Column(children: [for (final m in d.secondary) bar(m.muscle, m.pct, false)]),
          ),
      ],
    );
  }
}

/// F05-19: elegir a qué rutina añadir el ejercicio (con 3×10 por defecto).
class _AddToRoutineSheet extends ConsumerWidget {
  const _AddToRoutineSheet({required this.exerciseId, required this.name});

  final String exerciseId;
  final String name;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final routines = ref.watch(routineSummariesProvider).value ?? const [];
    if (routines.isEmpty) {
      return Padding(
        padding: const EdgeInsets.only(bottom: SqSpace.l),
        child: Text(l.noRoutinesYet, style: context.sqType.bodyM),
      );
    }
    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.5),
      child: ListView(
        shrinkWrap: true,
        children: [
          for (final r in routines)
            ListTile(
              title: Text(r.routine.name),
              subtitle: Text(l.exerciseCount(r.exerciseCount)),
              trailing: const Icon(Icons.add),
              onTap: () async {
                final messenger = ScaffoldMessenger.of(context);
                await ref.read(routineRepositoryProvider).addExercise(r.routine.id, exerciseId);
                if (context.mounted) Navigator.pop(context);
                messenger.showSnackBar(SnackBar(content: Text(l.addedTo(name, r.routine.name))));
              },
            ),
        ],
      ),
    );
  }
}
