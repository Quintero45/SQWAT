import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../../app/theme/sqwat_theme.dart';
import '../../../core/l10n/labels.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../injuries/data/injury_repository.dart';
import '../../injuries/domain/injury_rules.dart';
import '../../injuries/presentation/injury_widgets.dart';
import '../../routines/data/routine_repository.dart';
import '../data/exercise_repository.dart';
import 'exercise_motion.dart';
import 'exercise_sheet_widgets.dart';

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
        length: 4,
        child: Builder(
          builder: (context) => Scaffold(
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
                      _TitleSplit(l.exName(d.exercise.nameEs, d.exercise.nameEn)),
                      const SizedBox(height: SqSpace.s),
                      Wrap(
                        spacing: SqSpace.s,
                        children: [
                          _Tag(l.exerciseType(d.exercise.type)),
                          _Tag(l.difficulty(d.exercise.difficulty), filled: true),
                          if (d.exercise.isCustom) _Tag(l.custom),
                        ],
                      ),
                      _InjuryBadge(d),
                    ],
                  ),
                ),
                const SizedBox(height: SqSpace.m),
                _PillTabs([l.tabSummary, l.tabDemo, l.tabTech, l.tabMuscles]),
                Expanded(
                  child: TabBarView(
                    children: [_SummaryTab(d), _DemoTab(d), _TechniqueTab(d), _MusclesTab(d)],
                  ),
                ),
              ],
            ),
            bottomNavigationBar: _OnlyOnSummary(
              child: Padding(
                padding: const EdgeInsets.all(SqSpace.screen),
                child: SqButton(
                  label: l.addToRoutine,
                  icon: SqIcons.mas,
                  onPressed: () => showSqSheet<void>(
                    context,
                    title: l.addToRoutine,
                    child: _AddToRoutineSheet(
                      exerciseId: exerciseId,
                      name: l.exName(d.exercise.nameEs, d.exercise.nameEn),
                    ),
                  ),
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
  const _Tag(this.text, {this.filled = false});

  final String text;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: SqSpace.s, vertical: 2),
      decoration: BoxDecoration(
        color: filled ? const Color(0xFF1F4A2E) : c.bgRaised,
        borderRadius: BorderRadius.circular(SqRadius.sm),
        border: Border.all(color: filled ? const Color(0xFF1F4A2E) : c.accent),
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
        _InjuryBlock(d),
        if (content == null)
          const _GenericEmpty()
        else ...[
          _Section(l.whatIsIt, Text(d.description, style: body)),
          _Section(l.whatFor, Text(d.purpose, style: body)),
          if (d.extras.suits case final t? when t.isNotEmpty)
            _Section(l.sheetSuits, Text(t, style: body)),
          if (d.isTimed) _Section(l.timedTitle, Text(l.timedNote, style: body)),
          _Section(
            l.benefits,
            Column(
              children: [
                for (final b in d.benefits)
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
          if (d.extras.cautions.isNotEmpty)
            _Section(
              l.sheetCautions,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final x in d.extras.cautions)
                    Padding(
                      padding: const EdgeInsets.only(bottom: SqSpace.s),
                      child: Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: '${l.zoneName(x.zone)}: ',
                              style: body.copyWith(color: c.ember, fontWeight: FontWeight.w600),
                            ),
                            TextSpan(text: x.text),
                          ],
                        ),
                        style: body,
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
    final frames = d.frames;
    final key = frames.length >= 3 ? frames[2].asset : (frames.isEmpty ? null : frames.last.asset);
    final mistakes = d.mistakes;
    return ListView(
      key: const Key('tab-technique'),
      padding: const EdgeInsets.all(SqSpace.screen),
      children: [
        _Section(
          l.howTo,
          Column(
            children: [
              for (final (i, s) in d.steps.indexed)
                Padding(
                  padding: const EdgeInsets.only(bottom: SqSpace.m),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 28,
                        height: 28,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: const Color(0xFF16291D),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          '${i + 1}',
                          style: context.sqType.title.copyWith(color: c.accent, fontSize: 17),
                        ),
                      ),
                      const SizedBox(width: SqSpace.m),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(top: 3),
                          child: Text(s, style: context.sqType.bodyM),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
        Row(
          children: [
            Icon(Icons.warning_amber_rounded, color: c.danger, size: 20),
            const SizedBox(width: SqSpace.xs),
            Text(
              l.commonMistakes.toUpperCase(),
              style: context.sqType.label.copyWith(color: c.danger, fontSize: 15),
            ),
          ],
        ),
        const SizedBox(height: SqSpace.s),
        for (var i = 0; i < mistakes.length; i += 2)
          Padding(
            padding: const EdgeInsets.only(bottom: SqSpace.m),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 10,
              children: [
                Expanded(
                  child: MistakeCard(mistake: mistakes[i], frameAsset: key),
                ),
                Expanded(
                  child: i + 1 < mistakes.length
                      ? MistakeCard(mistake: mistakes[i + 1], frameAsset: key)
                      : const SizedBox(),
                ),
              ],
            ),
          ),
        if (d.breathing case final b? when b.isNotEmpty)
          _Section(l.breathing, Text(b, style: context.sqType.bodyM)),
        if (d.extras.adjust case final a? when a.isNotEmpty)
          _Section(l.sheetAdjust, Text(a, style: context.sqType.bodyM)),
        if (d.extras.variants.isNotEmpty)
          _Section(
            l.sheetVariants,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final v in d.extras.variants)
                  Padding(
                    padding: const EdgeInsets.only(bottom: SqSpace.s),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.trending_up, size: 18, color: c.accent),
                        const SizedBox(width: SqSpace.s),
                        Expanded(child: Text(v, style: context.sqType.bodyM)),
                      ],
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

class _DemoTab extends StatelessWidget {
  const _DemoTab(this.d);

  final ExerciseDetail d;

  @override
  Widget build(BuildContext context) {
    // Fase 7B: ilustración 3D animada (1–3 cuadros) reemplaza la tira de 4.
    final hasIllus = ExerciseIllustrations.framesFor(d.exercise.id).isNotEmpty;
    if (!hasIllus && d.muscles.isEmpty) return const SingleChildScrollView(child: _GenericEmpty());
    return ListView(
      key: Key(hasIllus ? 'tab-demo' : 'tab-demo-body'),
      padding: const EdgeInsets.all(SqSpace.screen),
      children: [
        if (hasIllus) ...[
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: ExerciseMotion(exerciseId: d.exercise.id),
            ),
          ),
          const SizedBox(height: SqSpace.l),
        ],
        if (d.muscles.isNotEmpty) BodyMap(muscles: d.muscles),
      ],
    );
  }
}

class _MusclesTab extends StatelessWidget {
  const _MusclesTab(this.d);

  final ExerciseDetail d;

  @override
  Widget build(BuildContext context) {
    if (d.muscles.isEmpty) return const SingleChildScrollView(child: _GenericEmpty());
    final sorted = [...d.muscles]..sort((a, b) => b.pct.compareTo(a.pct));
    return ListView(
      key: const Key('tab-muscles'),
      padding: const EdgeInsets.all(SqSpace.screen),
      children: [
        BodyMap(muscles: d.muscles),
        const SizedBox(height: SqSpace.l),
        for (final m in sorted) MusclePctRow(muscle: m),
      ],
    );
  }
}

/// Pestañas en píldora (F05-05): la activa en Volt, el resto con borde.
class _PillTabs extends StatelessWidget {
  const _PillTabs(this.labels);

  final List<String> labels;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final ctrl = DefaultTabController.of(context);
    return SizedBox(
      height: 44,
      child: AnimatedBuilder(
        animation: ctrl,
        builder: (context, _) => ListView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: SqSpace.screen),
          children: [
            for (final (i, t) in labels.indexed)
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: Semantics(
                  button: true,
                  selected: ctrl.index == i,
                  child: GestureDetector(
                    key: Key('tab-$i'),
                    onTap: () {
                      SqFeedback.tap();
                      ctrl.animateTo(i);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: ctrl.index == i ? c.accent : c.bgSurface,
                        borderRadius: BorderRadius.circular(SqRadius.pill),
                        border: Border.all(color: ctrl.index == i ? c.accent : c.borderSubtle),
                      ),
                      child: Text(
                        t,
                        style: context.sqType.bodyM.copyWith(
                          fontWeight: FontWeight.w700,
                          color: ctrl.index == i ? c.textOnAccent : c.textPrimary,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// "AGREGAR A RUTINA" solo en Resumen, como en Figma (F05-05 vs F05-06…08).
class _OnlyOnSummary extends StatelessWidget {
  const _OnlyOnSummary({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final ctrl = DefaultTabController.of(context);
    return AnimatedBuilder(
      animation: ctrl,
      builder: (_, _) => ctrl.index == 0 ? SafeArea(child: child) : const SizedBox.shrink(),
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

List<String> _primaries(ExerciseDetail d) => [
  for (final m in d.muscles)
    if (m.role == 'primary') m.muscle,
];

/// F18-05: insignia ámbar "⚠ CARGA TU RODILLA" si el ejercicio carga una zona marcada.
class _InjuryBadge extends ConsumerWidget {
  const _InjuryBadge(this.d);

  final ExerciseDetail d;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final marks = ref.watch(injuriesProvider).value ?? const [];
    final m = worstMarkFor(d.exercise.id, marks, primaryMuscles: _primaries(d));
    if (m == null) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: SqSpace.s),
      child: LoadBadge(zone: m.zone),
    );
  }
}

/// F18-05: aviso con tu zona marcada + alternativas que cargan menos.
class _InjuryBlock extends ConsumerWidget {
  const _InjuryBlock(this.d);

  final ExerciseDetail d;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final marks = ref.watch(injuriesProvider).value ?? const [];
    final m = worstMarkFor(d.exercise.id, marks, primaryMuscles: _primaries(d));
    if (m == null) return const SizedBox.shrink();
    final prim = ref.watch(exercisePrimariesProvider).value ?? const {};
    final names = ref.watch(exerciseNamesProvider).value ?? const {};
    return Padding(
      padding: const EdgeInsets.only(bottom: SqSpace.xl),
      child: ExerciseInjurySection(
        mark: m,
        alternatives: alternativesFor(d.exercise.id, marks, prim),
        nameOf: (id) => names[id] ?? id,
        onOpenAlternative: (id) => context.push(Routes.exercise(id)),
        onSeeZone: () => context.push(Routes.injuries),
      ),
    );
  }
}
