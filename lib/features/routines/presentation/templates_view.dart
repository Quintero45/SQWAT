import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/sqwat_theme.dart';
import '../../../core/db/app_database.dart';
import '../../../core/l10n/labels.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../data/routine_repository.dart';

/// Usa una plantilla: copia sus rutinas y avisa (1 toque, tarea 1.13).
Future<void> useTemplate(BuildContext context, WidgetRef ref, Template t) async {
  final l = AppLocalizations.of(context);
  final messenger = ScaffoldMessenger.of(context);
  final ids = await ref.read(routineRepositoryProvider).createFromTemplate(t.id);
  messenger
    ..clearSnackBars()
    ..showSnackBar(
      SnackBar(content: Text(l.templateAdded(l.exName(t.nameEs, t.nameEn), ids.length))),
    );
}

/// Plantillas F03-05.
class TemplatesView extends ConsumerWidget {
  const TemplatesView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final templates = ref.watch(templatesProvider).value ?? const [];
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(SqSpace.screen, 0, SqSpace.screen, SqSpace.huge),
      itemCount: templates.length,
      separatorBuilder: (_, _) => const SizedBox(height: SqSpace.m),
      itemBuilder: (context, i) {
        final t = templates[i];
        final routines = (jsonDecode(t.payloadJson) as List<dynamic>)
            .cast<Map<String, dynamic>>()
            .map((r) => r['name'] as String);
        final highlight = i == 0;
        final fg = highlight ? c.textOnAccent : c.textPrimary;
        return Material(
          color: highlight ? c.accent : c.bgElevated,
          borderRadius: BorderRadius.circular(SqRadius.lg),
          child: InkWell(
            borderRadius: BorderRadius.circular(SqRadius.lg),
            onTap: () => useTemplate(context, ref, t),
            child: Padding(
              padding: const EdgeInsets.all(SqSpace.l),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppLocalizations.of(context).exName(t.nameEs, t.nameEn).toUpperCase(),
                    style: context.sqType.title.copyWith(color: fg),
                  ),
                  const SizedBox(height: SqSpace.xs),
                  Text(
                    '${l.daysPerWeekN(t.daysPerWeek)} · ${routines.join(' · ')}',
                    style: context.sqType.bodyM.copyWith(
                      color: highlight ? c.textOnAccent : c.textSecondary,
                    ),
                  ),
                  const SizedBox(height: SqSpace.m),
                  Text(
                    l.useTemplate,
                    style: context.sqType.label.copyWith(color: highlight ? fg : c.accent),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

/// Fila de chips "PPL 6 días · Upper/Lower · Full body 3×" (estado vacío).
class TemplateQuickChips extends ConsumerWidget {
  const TemplateQuickChips({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final templates = ref.watch(templatesProvider).value ?? const [];
    return Wrap(
      spacing: SqSpace.s,
      runSpacing: SqSpace.s,
      children: [
        const SizedBox(width: SqSpace.m),
        for (final t in templates)
          ActionChip(
            label: Text(AppLocalizations.of(context).exName(t.nameEs, t.nameEn)),
            onPressed: () => useTemplate(context, ref, t),
          ),
      ],
    );
  }
}
