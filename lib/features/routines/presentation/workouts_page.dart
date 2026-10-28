import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../../app/theme/sqwat_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../library/presentation/library_view.dart';
import '../../planner/presentation/planner_view.dart';
import 'routines_view.dart';
import 'templates_view.dart';

/// Pestaña Entrenos: Semana · Rutinas · Plantillas · Biblioteca (chips como en F03-06).
class WorkoutsPage extends StatefulWidget {
  const WorkoutsPage({super.key, this.initialSection = 1});

  final int initialSection;

  @override
  State<WorkoutsPage> createState() => _WorkoutsPageState();
}

class _WorkoutsPageState extends State<WorkoutsPage> {
  late int _section = widget.initialSection;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final sections = [l.sectionWeek, l.sectionRoutines, l.sectionTemplates, l.sectionLibrary];
    return Scaffold(
      appBar: SqTopBar(title: l.tabWorkouts),
      floatingActionButton: _section == 1
          ? FloatingActionButton(
              tooltip: l.createRoutine,
              onPressed: () => context.push(Routes.newRoutine),
              child: const Icon(Icons.add),
            )
          : null,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: SqSpace.screen),
              children: [
                for (final (i, s) in sections.indexed) ...[
                  SqChip(
                    label: s,
                    selected: _section == i,
                    onTap: () => setState(() => _section = i),
                  ),
                  const SizedBox(width: SqSpace.s),
                ],
              ],
            ),
          ),
          const SizedBox(height: SqSpace.m),
          Expanded(
            child: switch (_section) {
              0 => const PlannerView(),
              1 => const RoutinesView(),
              2 => const TemplatesView(),
              _ => const LibraryView(),
            },
          ),
        ],
      ),
    );
  }
}
