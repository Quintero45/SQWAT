import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../app/theme/sqwat_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../library/data/exercise_repository.dart';

/// Pestaña Hoy (placeholder). La versión real (F02) es la tarea 1.15.
class TodayPage extends ConsumerWidget {
  const TodayPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Demuestra que la BD + seed funcionan: el número viene de SQLite.
    final count = ref.watch(exercisesProvider).value?.length;
    final l = AppLocalizations.of(context);
    final c = context.sq;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(SqSpace.screen),
          child: Column(
            children: [
              const Spacer(),
              SvgPicture.asset('assets/brand/sqwat_symbol.svg', height: 120),
              const SizedBox(height: SqSpace.screen),
              Text(l.appTitle, style: context.sqType.displayXl.copyWith(color: c.accent)),
              const SizedBox(height: SqSpace.s),
              Text(l.tagline, style: context.sqType.bodyL.copyWith(color: c.textSecondary)),
              const SizedBox(height: SqSpace.xl),
              if (count != null)
                Text(
                  l.exercisesLoaded(count),
                  style: context.sqType.label.copyWith(color: c.textMuted),
                ),
              const Spacer(),
              SqButton(label: l.startSet, onPressed: () {}),
            ],
          ),
        ),
      ),
    );
  }
}
