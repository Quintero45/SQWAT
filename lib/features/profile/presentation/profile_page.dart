import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../../app/theme/sqwat_theme.dart';
import '../../../core/db/app_database.dart';
import '../../../core/db/db_providers.dart';
import '../../../core/feedback/feedback_settings.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../injuries/data/injury_repository.dart';
import '../../injuries/domain/injury_rules.dart';
import '../../injuries/presentation/injury_widgets.dart';
import '../../notifications/data/notif_repository.dart';
import '../../notifications/domain/notif_plan.dart';
import '../../onboarding/data/profile_repository.dart';
import '../../routines/data/routine_repository.dart';
import '../../stats/data/stats_repository.dart';
import '../../theme/data/theme_prefs.dart';

/// Perfil y ajustes (Figma "10 Perfil y ajustes" F09).
class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final p = ref.watch(profileProvider).value;
    final settings = ref.watch(settingsProvider).value;
    final stats = ref.watch(statsProvider).value;
    final plan = ref.watch(weekPlanProvider).value ?? const [];
    final fx = ref.watch(feedbackSettingsProvider);
    final db = ref.read(databaseProvider);
    final name = (p?.name?.isNotEmpty ?? false) ? p!.name! : l.athlete;
    final days = [
      for (final d in plan..sort((a, b) => a.weekday.compareTo(b.weekday)))
        if (d.routineId != null && !d.isRest) 'LMXJVSD'[d.weekday - 1],
    ].join(' ');
    final level = switch (p?.level) {
      'beginner' => l.levelBeginner,
      'advanced' => l.levelAdvanced,
      _ => l.levelIntermediate,
    };

    Widget value(String v) => Text(
      v,
      style: context.sqType.bodyM.copyWith(color: c.accent, fontWeight: FontWeight.w800),
    );

    final tp = ref.watch(themePrefsProvider).value ?? const ThemePrefs();
    final themeValue = tp.followSystem ? l.themeSystem : (tp.light ? l.themeLight : l.themeDark);
    final marks = ref.watch(injuriesProvider).value ?? const [];
    final bmiV = bmi(p?.bodyweightKg, p?.heightCm);
    final bodyValue = [
      if (p?.ageYears != null) l.pfYearsN(p!.ageYears!),
      if (p?.heightCm != null) '${p!.heightCm!.round()} cm',
      if (bmiV != null) 'IMC ${bmiV.toStringAsFixed(1).replaceAll('.', ',')}',
    ].join(' · ');
    // Fase 5: "Mi cuerpo" se AÑADE como sección; el diseño de arriba no cambia.
    final bodyRows = <Widget>[
      SqSettingRow(
        key: const Key('row-body'),
        icon: SqIcons.bascula,
        label: l.rowQuickProfile,
        value: bodyValue.isEmpty ? null : bodyValue,
        onTap: () => context.push(Routes.bodyProfile),
      ),
      SqSettingRow(
        key: const Key('row-injuries'),
        icon: SqIcons.info,
        label: l.rowInjuries,
        value: marks.isEmpty
            ? l.injuriesNoneValue
            : marks.length == 1
            ? '${l.zoneName(marks.first.zone)} · ${l.severity(marks.first.severity).toLowerCase()}'
            : '${l.zoneName(marks.first.zone)} +${marks.length - 1}',
        onTap: () => context.push(Routes.injuries),
      ),
    ];
    final rows = <Widget>[
      SqSettingRow(
        icon: SqIcons.bascula,
        label: l.units,
        trailing: SqSegmented<String>(
          width: 100,
          options: const ['kg', 'lb'],
          selected: p?.units ?? 'kg',
          labelOf: (u) => u.toUpperCase(),
          onChanged: (u) => db.profileDao.updateProfile(UserProfileTableCompanion(units: Value(u))),
        ),
      ),
      SqSettingRow(
        icon: SqIcons.notificacion,
        label: l.notifTitle,
        value: switch (ref.watch(notifPrefsProvider).value?.preset) {
          NotifPreset.few => l.notifPresetFew,
          NotifPreset.all => l.notifPresetAll,
          NotifPreset.custom => l.notifPresetCustom,
          _ => l.notifPresetNormal,
        },
        onTap: () => context.push(Routes.notifications),
      ),
      SqSettingRow(
        key: const Key('row-theme'),
        icon: SqIcons.luna,
        label: l.themeTitle,
        value: themeValue,
        onTap: () => context.push(Routes.theme),
      ),
      SqSettingRow(
        icon: SqIcons.rayo,
        label: l.sounds,
        trailing: SqToggle(
          value: fx.sound,
          semanticLabel: l.sounds,
          onChanged: ref.read(feedbackSettingsProvider.notifier).setSound,
        ),
      ),
      SqSettingRow(
        icon: SqIcons.mano,
        label: l.vibration,
        trailing: SqToggle(
          value: fx.haptics,
          semanticLabel: l.vibration,
          onChanged: ref.read(feedbackSettingsProvider.notifier).setHaptics,
        ),
      ),
      // Diagnóstico: suenan/vibran aunque el interruptor esté apagado.
      SqSettingRow(
        icon: SqIcons.rayo,
        label: l.testSound,
        trailing: value(l.testAction),
        onTap: SqFeedback.testSound,
      ),
      SqSettingRow(
        icon: SqIcons.mano,
        label: l.testVibration,
        trailing: value(l.testAction),
        onTap: SqFeedback.testVibration,
      ),
      SqSettingRow(
        icon: SqIcons.temporizador,
        label: l.defaultRest,
        trailing: value('${settings?.defaultRestSec ?? 90} s'),
        onTap: () => _editRest(context, ref, settings?.defaultRestSec ?? 90),
      ),
      SqSettingRow(
        key: const Key('profile-progression'),
        icon: SqIcons.progreso,
        label: AppLocalizations.of(context).progTitle,
        onTap: () => context.push(Routes.progression),
      ),
      SqSettingRow(
        key: const Key('profile-tools'),
        icon: SqIcons.bascula,
        label: l.tools,
        onTap: () => context.go(Routes.tools),
      ),
      SqSettingRow(
        icon: SqIcons.calendario,
        label: l.trainingDays,
        trailing: value(days.isEmpty ? '—' : days),
        onTap: () => context.go(Routes.workouts),
      ),
      SqSettingRow(
        icon: SqIcons.ajustes,
        label: l.exportCsv,
        onTap: () => context.push(Routes.backup),
      ),
      SqSettingRow(
        icon: SqIcons.info,
        label: l.localBackup,
        onTap: () => context.push(Routes.backup),
      ),
      SqSettingRow(
        key: const Key('row-tutorial'),
        icon: SqIcons.info,
        label: l.rowTutorial,
        onTap: () => context.push(Routes.tutorial),
      ),
    ];

    return Scaffold(
      backgroundColor: c.bgBase,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(SqSpace.screen, 16, SqSpace.screen, 24),
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: c.bgElevated,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: c.borderSubtle),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 72,
                        height: 72,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: c.accent,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          name.characters.first.toUpperCase(),
                          style: context.sqType.displayM.copyWith(
                            fontSize: 44,
                            color: c.textOnAccent,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              name.toUpperCase(),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: context.sqType.displayM.copyWith(fontSize: 36, height: 1),
                            ),
                            Text(
                              l.levelDays(level, p?.daysPerWeek ?? 4),
                              style: context.sqType.bodyM.copyWith(
                                color: c.textSecondary,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Row(
                    spacing: 8,
                    children: [
                      SqTag(l.streakTag(stats?.streak ?? 0), kind: SqTagKind.moss),
                      SqTag(l.sessionsTag(stats?.sessionCount ?? 0), kind: SqTagKind.ink),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            SqSectionLabel(l.secMyBody),
            const SizedBox(height: 8),
            for (final r in bodyRows) Padding(padding: const EdgeInsets.only(bottom: 8), child: r),
            const SizedBox(height: 16),
            SqSectionLabel(l.settings),
            const SizedBox(height: 8),
            for (final (i, r) in rows.indexed)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: SqStagger(index: i, child: r),
              ),
            const SizedBox(height: 20),
            Text(
              l.profileFooter,
              textAlign: TextAlign.center,
              style: context.sqType.bodyM.copyWith(color: c.textMuted, fontSize: 12),
            ),
            const SizedBox(height: 8),
            Center(child: SqMark(width: 28, color: c.bgRaised)),
          ],
        ),
      ),
    );
  }

  Future<void> _editRest(BuildContext context, WidgetRef ref, int current) async {
    final l = AppLocalizations.of(context);
    var v = current.toDouble();
    final ok = await showSqSheet<bool>(
      context,
      title: l.defaultRest,
      child: StatefulBuilder(
        builder: (context, set) => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: SqSpace.m,
          children: [
            SqStepper(
              label: l.defaultRest,
              value: v,
              step: 15,
              min: 15,
              max: 600,
              unit: 's',
              onChanged: (x) => set(() => v = x),
            ),
            SqButton(label: l.save, onPressed: () => Navigator.pop(context, true)),
          ],
        ),
      ),
    );
    if (ok ?? false) {
      await ref
          .read(databaseProvider)
          .profileDao
          .updateSettings(SettingsTableCompanion(defaultRestSec: Value(v.round())));
    }
  }
}
