import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/sqwat_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../data/theme_prefs.dart';

/// Ajustes › Tema (F09-02): oscuro/claro, 4 acentos y "seguir al sistema".
///
/// Aprenderás: MaterialApp anima solo el cambio de `theme` (AnimatedTheme +
/// `SqwatColors.lerp`), así que basta con guardar la preferencia.
class ThemePage extends ConsumerWidget {
  const ThemePage({super.key});

  static Color accentSwatch(SqAccent a) => switch (a) {
    SqAccent.volt => SqPalette.volt500,
    SqAccent.lime => SqPalette.volt600,
    SqAccent.sky => SqPalette.sky500,
    SqAccent.ember => SqPalette.ember500,
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final p = ref.watch(themePrefsProvider).value ?? const ThemePrefs();
    final repo = ref.read(themePrefsRepositoryProvider);
    final light = p.isLight(MediaQuery.platformBrightnessOf(context));
    void tap(Future<void> Function() f) {
      unawaited(SqFeedback.tap());
      unawaited(f());
    }

    return Scaffold(
      backgroundColor: c.bgBase,
      appBar: SqTopBar(title: l.themeTitle, onBack: () => context.pop()),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(SqSpace.screen, 12, SqSpace.screen, 24),
        children: [
          SqSectionLabel(l.themeAppearance),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _ModeCard(
                  key: const Key('theme-dark'),
                  label: l.themeDark,
                  light: false,
                  selected: !light,
                  onTap: () => tap(() async {
                    await repo.setFollowSystem(false);
                    await repo.setLight(false);
                  }),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _ModeCard(
                  key: const Key('theme-light'),
                  label: l.themeLight,
                  light: true,
                  selected: light,
                  onTap: () => tap(() async {
                    await repo.setFollowSystem(false);
                    await repo.setLight(true);
                  }),
                ),
              ),
            ],
          ),
          const SizedBox(height: 28),
          SqSectionLabel(l.themeAccent),
          const SizedBox(height: 12),
          Row(
            children: [
              for (final a in SqAccent.values) ...[
                Semantics(
                  button: true,
                  selected: p.accent == a,
                  label: '${l.themeAccent} ${a.index + 1}',
                  child: GestureDetector(
                    key: Key('accent-${a.name}'),
                    onTap: () => tap(() => repo.setAccent(a)),
                    child: AnimatedContainer(
                      duration: SqMotion.tab,
                      width: 46,
                      height: 46,
                      padding: const EdgeInsets.all(3),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: p.accent == a ? c.textPrimary : Colors.transparent,
                          width: 2.5,
                        ),
                      ),
                      child: DecoratedBox(
                        decoration: BoxDecoration(color: accentSwatch(a), shape: BoxShape.circle),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 18),
              ],
            ],
          ),
          const SizedBox(height: 28),
          Container(
            padding: const EdgeInsets.fromLTRB(16, 10, 12, 10),
            decoration: BoxDecoration(
              color: c.bgElevated,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: c.borderSubtle),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    l.themeFollowSystem,
                    style: context.sqType.bodyM.copyWith(fontSize: 15, fontWeight: FontWeight.w600),
                  ),
                ),
                SqToggle(
                  key: const Key('theme-system'),
                  value: p.followSystem,
                  semanticLabel: l.themeFollowSystem,
                  onChanged: (v) => tap(() => repo.setFollowSystem(v)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ModeCard extends StatelessWidget {
  const _ModeCard({
    required this.label,
    required this.light,
    required this.selected,
    required this.onTap,
    super.key,
  });

  final String label;
  final bool light;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final pc = light ? SqwatColors.light : SqwatColors.dark;
    final bar = light ? SqPalette.bone200 : SqPalette.ink500;
    Widget block(double h, Color col) => Container(
      height: h,
      decoration: BoxDecoration(color: col, borderRadius: BorderRadius.circular(6)),
    );
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: SqMotion.tab,
          height: 262,
          padding: const EdgeInsets.fromLTRB(14, 14, 14, 18),
          decoration: BoxDecoration(
            color: c.bgElevated,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: selected ? c.accent : c.borderSubtle,
              width: selected ? 2 : 1,
            ),
          ),
          child: Column(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.fromLTRB(12, 16, 12, 12),
                  decoration: BoxDecoration(
                    color: pc.bgBase,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: light ? SqPalette.bone200 : SqPalette.ink600),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 60,
                        height: 7,
                        decoration: BoxDecoration(
                          color: pc.textPrimary,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      const SizedBox(height: 10),
                      block(40, light ? SqPalette.moss700 : SqPalette.volt500),
                      const SizedBox(height: 10),
                      block(22, bar),
                      const SizedBox(height: 8),
                      block(22, bar),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      label.toUpperCase(),
                      style: context.sqType.title.copyWith(fontSize: 19),
                    ),
                  ),
                  AnimatedContainer(
                    duration: SqMotion.tab,
                    width: 24,
                    height: 24,
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: selected ? c.accent : c.borderStrong, width: 2),
                    ),
                    child: selected
                        ? DecoratedBox(
                            decoration: BoxDecoration(color: c.accent, shape: BoxShape.circle),
                          )
                        : null,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
