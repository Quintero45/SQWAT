import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/sqwat_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../application/progression_settings.dart';
import '../domain/progression.dart';

/// F17-12 · Ajustes de progresión automática.
class ProgressionSettingsPage extends ConsumerWidget {
  const ProgressionSettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.sq;
    final l = AppLocalizations.of(context);
    final p = ref.watch(progressionSettingsProvider).value ?? const ProgressionSettings();
    void save(ProgressionSettings n) {
      unawaited(SqFeedback.tap());
      unawaited(ref.read(progressionSettingsProvider.notifier).save(n));
    }

    BoxDecoration box({bool on = false}) => BoxDecoration(
      color: c.bgSurface,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: on ? c.accent : c.borderSubtle, width: on ? 2 : 1),
    );
    TextStyle t1() => context.sqType.bodyL.copyWith(fontWeight: FontWeight.w700, fontSize: 16);
    TextStyle t2() => context.sqType.bodyM.copyWith(fontSize: 13, color: c.textMuted);

    Widget radio(String key, String title, String sub, ProgressRule r) {
      final on = p.rule == r;
      return Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: SqPressable(
          key: Key(key),
          onTap: () => save(p.copyWith(rule: r)),
          child: AnimatedContainer(
            duration: SqMotion.tab,
            padding: const EdgeInsets.fromLTRB(16, 12, 14, 12),
            decoration: box(on: on),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: t1()),
                      const SizedBox(height: 2),
                      Text(sub, style: t2()),
                    ],
                  ),
                ),
                AnimatedContainer(
                  duration: SqMotion.tab,
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: on ? c.accent : c.borderStrong, width: 2),
                  ),
                  alignment: Alignment.center,
                  child: AnimatedScale(
                    scale: on ? 1 : 0,
                    duration: SqMotion.tab,
                    child: Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(color: c.accent, shape: BoxShape.circle),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    Widget step(String key, String label, double v, double inc, ValueChanged<double> f) {
      Widget b(String icon, double d) => SqPressable(
        key: Key('$key-${d > 0 ? 'plus' : 'minus'}'),
        onTap: () => f((v + d).clamp(0.5, 20)),
        child: SizedBox(
          width: 34,
          height: 34,
          child: Center(child: SqIcon(icon, size: 14, color: c.textPrimary)),
        ),
      );
      return Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
          decoration: box(),
          child: Row(
            children: [
              Expanded(child: Text(label, style: t1())),
              Container(
                decoration: BoxDecoration(
                  color: c.bgElevated,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    b(SqIcons.menos, -inc),
                    SizedBox(
                      width: 62,
                      child: Text(
                        '${v > 0 ? '+' : ''}${fmtKg(v)} kg',
                        key: Key('$key-value'),
                        textAlign: TextAlign.center,
                        style: context.sqType.title.copyWith(fontSize: 15, color: c.accent),
                      ),
                    ),
                    b(SqIcons.mas, inc),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: c.bgBase,
      appBar: SqTopBar(title: l.progTitle, onBack: () => context.pop()),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(SqSpace.screen, 8, SqSpace.screen, 24),
        children: [
          AnimatedContainer(
            duration: SqMotion.tab,
            padding: const EdgeInsets.all(16),
            decoration: box(on: p.enabled),
            child: Row(
              children: [
                SqIcon(SqIcons.progreso, size: 22, color: c.accent),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l.progSuggest, style: t1()),
                      const SizedBox(height: 2),
                      Text(l.progSuggestSub, style: t2()),
                    ],
                  ),
                ),
                SqToggle(
                  key: const Key('prog-enabled'),
                  value: p.enabled,
                  semanticLabel: l.progSuggest,
                  onChanged: (v) => save(p.copyWith(enabled: v)),
                ),
              ],
            ),
          ),
          AnimatedOpacity(
            duration: SqMotion.tab,
            opacity: p.enabled ? 1 : 0.4,
            child: IgnorePointer(
              ignoring: !p.enabled,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 22),
                  SqSectionLabel(l.progWhen),
                  const SizedBox(height: 10),
                  radio('prog-allreps', l.progAllReps, l.progRecommended, ProgressRule.allReps),
                  radio('prog-rir2', l.progRir2, l.progRir2Sub, ProgressRule.rir2),
                  const SizedBox(height: 14),
                  SqSectionLabel(l.progHowMuch),
                  const SizedBox(height: 10),
                  step('prog-upper', l.progUpper, p.upper, 0.5, (v) => save(p.copyWith(upper: v))),
                  step('prog-lower', l.progLower, p.lower, 0.5, (v) => save(p.copyWith(lower: v))),
                  step(
                    'prog-db',
                    l.progDumbbell,
                    p.dumbbell,
                    0.5,
                    (v) => save(p.copyWith(dumbbell: v)),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.fromLTRB(16, 12, 14, 12),
                    decoration: box(),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(l.progDeload, style: t1()),
                              const SizedBox(height: 2),
                              Text(l.progDeloadSub, style: t2()),
                            ],
                          ),
                        ),
                        SqToggle(
                          key: const Key('prog-deload'),
                          value: p.deload,
                          semanticLabel: l.progDeload,
                          onChanged: (v) => save(p.copyWith(deload: v)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text(l.progNote, style: t2().copyWith(fontSize: 12)),
        ],
      ),
    );
  }
}
