import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/sqwat_theme.dart';
import '../../../core/db/app_database.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../data/recovery_repository.dart';
import '../domain/recovery.dart';
import 'recovery_page.dart';

/// F15-02 · Registro de sueño: todo prellenado con tu media → 1 toque (GUARDAR).
Future<void> showSleepSheet(BuildContext context, SleepDefaults def, {SleepLog? current}) =>
    showSqSheet<void>(
      context,
      title: AppLocalizations.of(context).sleepTitle,
      child: SleepSheet(defaults: def, current: current),
    );

String hhmm(int m) =>
    '${(m ~/ 60 % 24).toString().padLeft(2, '0')}:${(m % 60).toString().padLeft(2, '0')}';

class SleepSheet extends ConsumerStatefulWidget {
  const SleepSheet({required this.defaults, super.key, this.current});
  final SleepDefaults defaults;
  final SleepLog? current;

  @override
  ConsumerState<SleepSheet> createState() => _SleepSheetState();
}

class _SleepSheetState extends ConsumerState<SleepSheet> {
  late int _bed = widget.current?.bedTime ?? widget.defaults.bed;
  late int _wake = widget.current?.wakeTime ?? widget.defaults.wake;
  late int _quality = widget.current?.quality ?? widget.defaults.quality;

  int get _hoursChip => SleepDefaults.between(_bed, _wake).round().clamp(5, 9);

  /// Elegir horas mueve el despertar (la hora de acostarse se queda).
  void _setHours(int h) => setState(() => _wake = (_bed + h * 60) % 1440);

  Future<void> _pick(bool bed) async {
    final m = bed ? _bed : _wake;
    final t = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: m ~/ 60, minute: m % 60),
      builder: (ctx, child) =>
          MediaQuery(data: MediaQuery.of(ctx).copyWith(alwaysUse24HourFormat: true), child: child!),
    );
    if (t == null) return;
    unawaited(SqFeedback.tap());
    setState(() => bed ? _bed = t.hour * 60 + t.minute : _wake = t.hour * 60 + t.minute);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final l = AppLocalizations.of(context);
    Widget caps(String t) => Text(t, style: context.sqType.caps.copyWith(color: c.textSecondary));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        caps(l.sleepHowMuch),
        const SizedBox(height: 14),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            for (var h = 5; h <= 9; h++)
              SqChip(
                key: Key('sleep-h$h'),
                label: h == 9 ? l.sleepHoursMax : l.recoverySleepHours(h),
                selected: _hoursChip == h,
                onTap: () => _setHours(h),
              ),
          ],
        ),
        const SizedBox(height: 34),
        caps(l.sleepQuality),
        const SizedBox(height: 14),
        Row(
          spacing: 6,
          children: [
            for (var q = 1; q <= 4; q++)
              Expanded(
                child: QualityTile(
                  key: Key('sleep-q$q'),
                  label: sleepQualityLabel(l, q),
                  icon: SqIcons.luna,
                  selected: _quality == q,
                  height: 72,
                  onTap: () => setState(() => _quality = q),
                ),
              ),
          ],
        ),
        const SizedBox(height: 32),
        caps(l.sleepBedWake),
        const SizedBox(height: 14),
        Container(
          height: 62,
          decoration: BoxDecoration(
            color: c.bgElevated,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: c.borderSubtle),
          ),
          child: Row(
            children: [
              Expanded(
                child: _TimeButton(
                  key: const Key('sleep-bed'),
                  text: hhmm(_bed),
                  color: c.textPrimary,
                  onTap: () => _pick(true),
                ),
              ),
              SqIcon(SqIcons.chevron, size: 20, color: c.textMuted),
              Expanded(
                child: _TimeButton(
                  key: const Key('sleep-wake'),
                  text: hhmm(_wake),
                  color: c.accent,
                  onTap: () => _pick(false),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Text(
          l.sleepPrefill,
          style: context.sqType.bodyM.copyWith(fontSize: 14, color: c.textMuted),
        ),
        const SizedBox(height: 56),
        SqButton(
          key: const Key('sleep-save'),
          label: l.saveBig,
          onPressed: () async {
            final nav = Navigator.of(context);
            final messenger = ScaffoldMessenger.of(context);
            await ref
                .read(recoveryRepositoryProvider)
                .logSleep(quality: _quality, bed: _bed, wake: _wake);
            unawaited(SqFeedback.setDone());
            nav.pop();
            final mins = (SleepDefaults.between(_bed, _wake) * 60).round();
            if (!mounted) return;
            messenger.hideCurrentSnackBar();
            if (context.mounted) {
              showSqToast(
                context,
                l.sleepSaved(
                  mins % 60 == 0
                      ? l.recoverySleepHours(mins ~/ 60)
                      : l.recoverySleepValue(mins ~/ 60, mins % 60),
                ),
              );
            }
          },
        ),
      ],
    );
  }
}

class _TimeButton extends StatelessWidget {
  const _TimeButton({required this.text, required this.color, required this.onTap, super.key});
  final String text;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    child: GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Center(
        child: Text(text, style: context.sqType.displayM.copyWith(fontSize: 30, color: color)),
      ),
    ),
  );
}

/// Tarjeta de calidad (Mal · Regular · Bien · Genial), con o sin luna.
class QualityTile extends StatelessWidget {
  const QualityTile({
    required this.label,
    required this.selected,
    required this.onTap,
    required this.height,
    super.key,
    this.icon,
  });
  final String label;
  final bool selected;
  final VoidCallback onTap;
  final double height;
  final String? icon;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final fg = selected ? c.textOnAccent : c.textPrimary;
    return Semantics(
      button: true,
      selected: selected,
      child: SqPressable(
        onTap: () {
          SqFeedback.tap();
          onTap();
        },
        child: AnimatedContainer(
          duration: SqMotion.tab,
          curve: Curves.easeOutCubic,
          height: height,
          decoration: BoxDecoration(
            color: selected ? c.accent : c.bgElevated,
            borderRadius: BorderRadius.circular(height > 60 ? 16 : 14),
            border: selected ? null : Border.all(color: c.borderSubtle),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 8,
            children: [
              if (icon != null)
                SqIcon(icon!, size: 22, color: selected ? c.textOnAccent : c.accent),
              Text(
                label,
                style: context.sqType.label.copyWith(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: fg,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
