import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/sqwat_theme.dart';
import '../../../core/db/app_database.dart';
import '../../../core/db/db_providers.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../onboarding/data/profile_repository.dart';
import '../data/injury_repository.dart';
import 'injury_widgets.dart';
import 'profile_widgets.dart';

/// Ajustes › Perfil rápido: el mismo formulario de F18-01, se guarda al momento.
class BodyProfilePage extends ConsumerWidget {
  const BodyProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final p = ref.watch(profileProvider).value;
    final db = ref.read(databaseProvider);
    return Scaffold(
      appBar: SqTopBar(title: l.bodyPageTitle, onBack: () => context.pop()),
      body: p == null
          ? const SizedBox.shrink()
          : ListView(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
              children: [
                QuickProfileForm(
                  value: QuickProfile(
                    gender: p.gender,
                    ageYears: p.ageYears,
                    heightCm: p.heightCm,
                    weightKg: p.bodyweightKg,
                  ),
                  onChanged: (q) => db.profileDao.updateProfile(
                    UserProfileTableCompanion(
                      gender: Value(q.gender),
                      ageYears: Value(q.ageYears),
                      heightCm: Value(q.heightCm),
                      bodyweightKg: Value(q.weightKg),
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}

/// Ajustes › Lesiones y molestias: el editor de F18-03 guardando en la BD.
class InjuriesPage extends ConsumerWidget {
  const InjuriesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final marks = ref.watch(injuriesProvider).value ?? const [];
    final c = context.sq;
    return Scaffold(
      appBar: SqTopBar(title: l.injPageTitle, onBack: () => context.pop()),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
        children: [
          Text(l.injBody, style: context.sqType.bodyM.copyWith(color: c.textSecondary)),
          const SizedBox(height: 16),
          InjuryEditor(
            marks: marks,
            onChanged: (list) => ref.read(injuryRepositoryProvider).replaceAll(list),
          ),
        ],
      ),
    );
  }
}
