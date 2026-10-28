import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/sqwat_theme.dart';
import '../../../core/notifications/notifications.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../routines/data/routine_repository.dart';
import '../data/notif_repository.dart';
import '../domain/notif_plan.dart';

/// Ajustes de notificaciones (F16-04) con la hora del recordatorio (F09-04).
///
/// Aprenderás:
/// - Un preset es solo un conjunto de tipos: si cambias un interruptor y ya no
///   coincide con ninguno, la app lo llama "Personalizado" sin guardar nada extra.
/// - `showTimePicker` con el tema de la app para elegir la hora con un toque.
class NotificationsPage extends ConsumerStatefulWidget {
  const NotificationsPage({super.key});

  @override
  ConsumerState<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends ConsumerState<NotificationsPage> {
  @override
  void initState() {
    super.initState();
    // Contexto claro para pedir el permiso: estás configurando avisos.
    Future.microtask(() => ref.read(notificationsProvider).requestPermission());
  }

  Future<Hm?> _pick(Hm initial) async {
    final t = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: initial ~/ 60, minute: initial % 60),
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
        child: child!,
      ),
    );
    return t == null ? null : t.hour * 60 + t.minute;
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final prefs = ref.watch(notifPrefsProvider).value;
    final plan = ref.watch(weekPlanProvider).value ?? const [];
    final repo = ref.read(notifPrefsRepositoryProvider);
    if (prefs == null) return Scaffold(backgroundColor: c.bgBase);
    final planDays = {
      for (final d in plan)
        if (d.routineId != null && !d.isRest) d.weekday,
    };
    final days = (prefs.reminderDays.isEmpty ? planDays : prefs.reminderDays).toList()..sort();
    final time = fmtHm(prefs.reminderTime);
    final remSub = days.isEmpty
        ? l.notifSubReminderNoDays(time)
        : '${days.map((d) => 'LMXJVSD'[d - 1]).join(' · ')} · $time';
    final titles = {
      NotifType.reminder: (l.notifTypeReminder, remSub),
      NotifType.rest: (l.notifTypeRest, l.notifSubRest),
      NotifType.streak: (l.notifTypeStreak, l.notifSubStreak),
      NotifType.pr: (l.notifTypePr, l.notifSubPr),
      NotifType.weekly: (l.notifTypeWeekly, l.notifSubWeekly),
      NotifType.recovery: (l.notifTypeRecovery, l.notifSubRecovery),
    };
    final preset = prefs.preset;
    String presetName(NotifPreset p) => switch (p) {
      NotifPreset.few => l.notifPresetFew,
      NotifPreset.normal => l.notifPresetNormal,
      NotifPreset.all => l.notifPresetAll,
      NotifPreset.custom => l.notifPresetCustom,
    };
    final on = '${prefs.types.length}';
    final total = '${NotifType.values.length}';

    return Scaffold(
      backgroundColor: c.bgBase,
      appBar: SqTopBar(title: l.notifTitle, onBack: () => context.pop()),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(SqSpace.screen, 4, SqSpace.screen, 32),
        children: [
          SqSectionLabel(l.notifPresetLabel),
          const SizedBox(height: 10),
          SqSegmented<NotifPreset>(
            key: const Key('notif-preset'),
            options: const [NotifPreset.few, NotifPreset.normal, NotifPreset.all],
            selected: preset,
            labelOf: presetName,
            onChanged: repo.setPreset,
          ),
          const SizedBox(height: 12),
          for (final t in NotifType.values) ...[
            _TypeRow(
              key: Key('notif-${t.name}'),
              title: titles[t]!.$1,
              subtitle: titles[t]!.$2,
              value: prefs.has(t),
              onChanged: (v) => repo.toggle(prefs, t, v),
            ),
            const SizedBox(height: 8),
          ],
          const SizedBox(height: 4),
          _QuietCard(
            prefs: prefs,
            label: l.notifQuiet,
            onToggle: (v) => repo.setQuiet(enabled: v),
            onStart: () async {
              final m = await _pick(prefs.quietStart);
              if (m != null) await repo.setQuiet(start: m);
            },
            onEnd: () async {
              final m = await _pick(prefs.quietEnd);
              if (m != null) await repo.setQuiet(end: m);
            },
          ),
          const SizedBox(height: 12),
          Text(
            preset == NotifPreset.custom
                ? l.notifCustomNote(on, total)
                : l.notifPresetNote(presetName(preset), on, total),
            style: context.sqType.bodyM.copyWith(fontSize: 11, color: c.textMuted),
          ),
          const SizedBox(height: 24),
          SqSectionLabel(l.notifReminderTime),
          const SizedBox(height: 10),
          _ReminderTime(
            key: const Key('reminder-time'),
            minutes: prefs.reminderTime,
            enabled: prefs.has(NotifType.reminder),
            onTap: () async {
              final m = await _pick(prefs.reminderTime);
              if (m != null) {
                unawaited(SqFeedback.cta());
                await repo.setReminderTime(m);
              }
            },
          ),
        ],
      ),
    );
  }
}

class _TypeRow extends StatelessWidget {
  const _TypeRow({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
    super.key,
  });

  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    return Material(
      color: c.bgElevated,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () {
          SqFeedback.tap();
          onChanged(!value);
        },
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 10, 12, 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: c.borderSubtle),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: context.sqType.bodyM.copyWith(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: context.sqType.bodyM.copyWith(fontSize: 12, color: c.textMuted),
                    ),
                  ],
                ),
              ),
              SqToggle(value: value, semanticLabel: title, onChanged: onChanged),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuietCard extends StatelessWidget {
  const _QuietCard({
    required this.prefs,
    required this.label,
    required this.onToggle,
    required this.onStart,
    required this.onEnd,
  });

  final NotifPrefsData prefs;
  final String label;
  final ValueChanged<bool> onToggle;
  final VoidCallback onStart;
  final VoidCallback onEnd;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final on = prefs.quietEnabled;
    final big = context.sqType.title.copyWith(
      fontSize: 26,
      color: on ? c.textPrimary : c.textMuted,
    );
    Widget time(Key k, Hm m, VoidCallback tap) => InkWell(
      key: k,
      borderRadius: BorderRadius.circular(8),
      onTap: tap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Text(fmtHm(m), style: big),
      ),
    );
    return AnimatedContainer(
      duration: SqMotion.tab,
      padding: const EdgeInsets.fromLTRB(16, 10, 10, 12),
      decoration: BoxDecoration(
        color: c.bgElevated,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: on ? c.accent : c.borderSubtle, width: on ? 1.5 : 1),
      ),
      child: Column(
        children: [
          Row(
            children: [
              SqIcon(SqIcons.luna, color: c.accent, size: 18),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  label.toUpperCase(),
                  style: context.sqType.label.copyWith(fontSize: 11, color: c.accent),
                ),
              ),
              SqToggle(
                key: const Key('quiet-toggle'),
                value: on,
                semanticLabel: label,
                onChanged: onToggle,
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              time(const Key('quiet-start'), prefs.quietStart, onStart),
              Text('→', style: context.sqType.bodyL.copyWith(color: c.textMuted)),
              time(const Key('quiet-end'), prefs.quietEnd, onEnd),
            ],
          ),
        ],
      ),
    );
  }
}

class _ReminderTime extends StatelessWidget {
  const _ReminderTime({
    required this.minutes,
    required this.enabled,
    required this.onTap,
    super.key,
  });

  final Hm minutes;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final st = context.sqType.displayL;
    return Material(
      color: c.bgElevated,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: enabled ? onTap : null,
        child: AnimatedOpacity(
          duration: SqMotion.tab,
          opacity: enabled ? 1 : 0.45,
          child: Container(
            height: 92,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: c.accent, width: 1.5),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text((minutes ~/ 60).toString().padLeft(2, '0'), style: st),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 22),
                  child: Text(':', style: st.copyWith(fontSize: 32, color: c.textMuted)),
                ),
                Text(
                  (minutes % 60).toString().padLeft(2, '0'),
                  style: st.copyWith(color: c.accent),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
