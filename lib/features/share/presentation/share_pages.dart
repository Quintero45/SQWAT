import 'dart:async';
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../../app/theme/sqwat_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../application/share_controller.dart';
import '../application/share_image_service.dart';
import '../data/share_channel.dart';
import '../domain/share_models.dart';

/// Pantallas F14-01…05 + hoja F14-03.
///
/// Aprenderás:
/// - La vista previa y el PNG final salen del MISMO widget ([ShareArt]): la
///   preview es ese arte a 1080 px metido en un `FittedBox`. Lo que ves es lo que se envía.
/// - Posiciones del Figma (pantalla 390×844, barra de estado 44): cada bloque se
///   coloca en su `y` exacto restando la barra de estado y sumando el padding real.

/// Coloca un hijo en la coordenada Y del Figma.
class _FigmaStack extends StatelessWidget {
  const _FigmaStack({required this.children});
  final List<_At> children;
  static const height = 800.0;

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final top = mq.padding.top - 44;
    return SingleChildScrollView(
      physics: const ClampingScrollPhysics(),
      child: SizedBox(
        height: math.max(mq.size.height, height + top + mq.padding.bottom),
        child: Stack(
          children: [
            for (final a in children)
              Positioned(
                top: a.y + top,
                left: a.left,
                right: a.right,
                width: a.width,
                child: a.child,
              ),
          ],
        ),
      ),
    );
  }
}

class _At {
  const _At(this.y, this.child, {this.left = 24, this.right = 24}) : width = null;
  const _At.center(this.y, this.child) : left = 0, right = 0, width = null;
  final double y;
  final double? left;
  final double? right;
  final double? width;
  final Widget child;
}

/// Marco de Figma (#3A5444, 2 px, r14) con el arte escalado dentro de [box].
class SharePreview extends StatelessWidget {
  const SharePreview({required this.art, required this.format, required this.box, super.key});
  final Widget art;
  final ShareFormat format;
  final Size box;

  @override
  Widget build(BuildContext context) {
    final scale = math.min(box.width / format.width, box.height / format.height);
    final w = format.width * scale;
    final h = format.height * scale;
    return Center(
      child: AnimatedContainer(
        duration: context.reduceMotion ? Duration.zero : SqMotion.tab,
        curve: Curves.easeOutCubic,
        width: w + 4,
        height: h + 4,
        padding: const EdgeInsets.all(2),
        decoration: BoxDecoration(color: SqPalette.ink500, borderRadius: BorderRadius.circular(14)),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: AnimatedSwitcher(
            duration: context.reduceMotion ? Duration.zero : const Duration(milliseconds: 220),
            switchInCurve: Curves.easeOutCubic,
            transitionBuilder: (c, a) => FadeTransition(
              opacity: a,
              child: ScaleTransition(scale: Tween(begin: 0.96, end: 1.0).animate(a), child: c),
            ),
            child: FittedBox(
              key: ValueKey(art.hashCode ^ format.hashCode),
              child: SizedBox(width: format.width, height: format.height, child: art),
            ),
          ),
        ),
      ),
    );
  }
}

/// F14-01 Elegir plantilla: 1 toque plantilla · 1 toque compartir.
class WorkoutSharePage extends ConsumerWidget {
  const WorkoutSharePage({required this.sessionId, super.key});
  final String sessionId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final key = WorkoutSubject(sessionId).key;
    final s = ref.watch(shareControllerProvider(key));
    final ctl = ref.read(shareControllerProvider(key).notifier);
    const tpls = [
      ShareTemplate.poster,
      ShareTemplate.stats,
      ShareTemplate.minimal,
      ShareTemplate.streak,
    ];
    final ready = !s.loading && s.workout != null;
    return Scaffold(
      backgroundColor: c.bgBase,
      body: Stack(
        children: [
          _FigmaStack(
            children: [
              if (ready) ...[
                _At.center(
                  98,
                  SharePreview(art: ctl.art(l), format: s.format, box: const Size(280, 350)),
                ),
                _At(
                  466,
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Row(
                      spacing: 10,
                      children: [
                        for (final t in tpls)
                          _Thumb(
                            key: Key('share-tpl-${t.name}'),
                            label: _tplLabel(l, t),
                            selected: s.template == t,
                            art: ctl.art(l, template: t),
                            onTap: () {
                              SqFeedback.tap();
                              ctl.setTemplate(t);
                            },
                          ),
                        _MoreStyles(
                          label: l.stMore,
                          onTap: () => context.push(Routes.shareWorkoutStyle(sessionId)),
                        ),
                      ],
                    ),
                  ),
                  left: 26,
                  right: 26,
                ),
              ],
              _At(
                604,
                SqSegmented<ShareFormat>(
                  options: ShareFormat.values,
                  selected: s.format,
                  onChanged: ctl.setFormat,
                  labelOf: (f) => f == ShareFormat.post ? l.sharePost : l.shareStory,
                ),
              ),
              _At(
                668,
                Row(
                  children: [
                    SizedBox(
                      width: 160,
                      child: SqButton(
                        key: const Key('share-options'),
                        label: l.shareOptionsCta,
                        variant: SqButtonVariant.secondary,
                        size: SqButtonSize.ml,
                        onPressed: ready
                            ? () => context.push(Routes.shareWorkoutOptions(sessionId))
                            : null,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: SqButton(
                        key: const Key('share-go'),
                        label: l.shareCta,
                        icon: SqIcons.compartir,
                        size: SqButtonSize.ml,
                        onPressed: ready ? () => runShare(context, ref, key) : null,
                      ),
                    ),
                  ],
                ),
              ),
              _At(
                749,
                Text(
                  l.shareFooter,
                  textAlign: TextAlign.center,
                  style: context.sqType.bodyM.copyWith(fontSize: 12, color: c.textMuted),
                ),
              ),
            ],
          ),
          SqTopBar(title: l.shareWorkoutTitle, onBack: () => context.pop()),
        ],
      ),
    );
  }
}

String _tplLabel(AppLocalizations l, ShareTemplate t) => switch (t) {
  ShareTemplate.poster => l.shareTplPoster,
  ShareTemplate.stats => l.shareTplStats,
  ShareTemplate.minimal => l.shareTplMinimal,
  ShareTemplate.streak || ShareTemplate.achievement => l.shareTplStreak,
};

/// Fase 5 · acceso al selector F20-07 (un toque desde la pantalla de compartir).
class _MoreStyles extends StatelessWidget {
  const _MoreStyles({required this.label, required this.onTap});
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    return Semantics(
      button: true,
      label: label,
      child: SqPressable(
        key: const Key('share-more'),
        onTap: onTap,
        child: Column(
          children: [
            Container(
              width: 73,
              height: 90,
              decoration: BoxDecoration(
                color: c.bgSurface,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: c.accent, width: 1.5),
              ),
              child: Icon(Icons.add_rounded, color: c.accent, size: 30),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: context.sqType.bodyM.copyWith(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: c.accent,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Miniatura 73×90 (arte 4:5) con contorno Volt si está elegida.
class _Thumb extends StatelessWidget {
  const _Thumb({
    required this.label,
    required this.selected,
    required this.art,
    required this.onTap,
    super.key,
  });
  final String label;
  final bool selected;
  final Widget art;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final dur = context.reduceMotion ? Duration.zero : SqMotion.tab;
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: SqPressable(
        onTap: onTap,
        child: Column(
          children: [
            AnimatedContainer(
              duration: dur,
              width: 77,
              height: 94,
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: selected ? c.accent : Colors.transparent, width: 2.5),
              ),
              child: SharePreview(art: art, format: ShareFormat.post, box: const Size(69, 86.25)),
            ),
            const SizedBox(height: 6),
            AnimatedDefaultTextStyle(
              duration: dur,
              style: context.sqType.bodyM.copyWith(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: selected ? c.textPrimary : c.textSecondary,
              ),
              child: Text(label),
            ),
          ],
        ),
      ),
    );
  }
}

/// F14-02 Opciones de imagen: peso, insignia de PR, fondo y plantilla.
class ShareOptionsPage extends ConsumerWidget {
  const ShareOptionsPage({required this.sessionId, super.key});
  final String sessionId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final key = WorkoutSubject(sessionId).key;
    final s = ref.watch(shareControllerProvider(key));
    final ctl = ref.read(shareControllerProvider(key).notifier);
    Widget row(String label, bool v, ValueChanged<bool> on, String k) => Container(
      height: 60,
      padding: const EdgeInsets.only(left: 17, right: 12),
      decoration: BoxDecoration(
        color: c.bgElevated,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: c.borderSubtle),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: context.sqType.bodyM.copyWith(fontSize: 15, fontWeight: FontWeight.w700),
            ),
          ),
          SqToggle(key: Key(k), value: v, onChanged: on, semanticLabel: label),
        ],
      ),
    );
    final ready = !s.loading && s.workout != null;
    return Scaffold(
      backgroundColor: c.bgBase,
      body: Stack(
        children: [
          _FigmaStack(
            children: [
              if (ready)
                _At.center(
                  94,
                  SharePreview(art: ctl.art(l), format: s.format, box: const Size(200, 250)),
                ),
              _At(
                360,
                row(l.shareShowWeight, s.options.showWeight, (v) {
                  SqFeedback.tap();
                  ctl.setShowWeight(v);
                }, 'share-weight'),
              ),
              _At(
                430,
                row(l.sharePrBadge, s.options.prBadge, (v) {
                  SqFeedback.tap();
                  ctl.setPrBadge(v);
                }, 'share-prbadge'),
              ),
              _At(511, SqSectionLabel(l.shareBgLabel)),
              _At(
                534,
                SqSegmented<ShareBg>(
                  options: ShareBg.values,
                  selected: s.options.bg,
                  onChanged: (b) => unawaited(ctl.setBg(b)),
                  labelOf: (b) => b == ShareBg.volt ? l.shareBgVolt : l.shareBgInk,
                ),
              ),
              _At(595, SqSectionLabel(l.shareTemplateLabel)),
              _At(
                618,
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  clipBehavior: Clip.none,
                  child: Row(
                    spacing: 12,
                    children: [
                      for (final t in const [
                        ShareTemplate.poster,
                        ShareTemplate.stats,
                        ShareTemplate.minimal,
                        ShareTemplate.streak,
                      ])
                        SqChip(
                          label: _tplLabel(l, t),
                          selected: s.template == t,
                          onTap: () => ctl.setTemplate(t),
                        ),
                    ],
                  ),
                ),
              ),
              _At(
                744,
                SqButton(
                  label: l.shareCta,
                  icon: SqIcons.compartir,
                  onPressed: ready ? () => runShare(context, ref, key) : null,
                ),
              ),
            ],
          ),
          SqTopBar(title: l.shareOptionsTitle, onBack: () => context.pop()),
        ],
      ),
    );
  }
}

/// F14-04 Compartir logro: se genera solo; 1 toque para elegir fondo.
class AchievementSharePage extends ConsumerWidget {
  const AchievementSharePage({required this.id, super.key});
  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final key = AchievementSubject(id).key;
    final s = ref.watch(shareControllerProvider(key));
    final ctl = ref.read(shareControllerProvider(key).notifier);
    final ready = !s.loading && s.icon != null;
    return Scaffold(
      backgroundColor: c.bgBase,
      body: Stack(
        children: [
          _FigmaStack(
            children: [
              if (ready)
                _At.center(
                  98,
                  SharePreview(art: ctl.art(l), format: s.format, box: const Size(280, 350)),
                ),
              _At(
                470,
                Row(
                  spacing: 8,
                  children: [
                    SqChip(
                      key: const Key('share-bg-volt'),
                      label: l.shareFondoVolt,
                      selected: s.options.bg == ShareBg.volt,
                      onTap: () => unawaited(ctl.setBg(ShareBg.volt)),
                    ),
                    SqChip(
                      key: const Key('share-bg-ink'),
                      label: l.shareFondoInk,
                      selected: s.options.bg == ShareBg.ink,
                      onTap: () => unawaited(ctl.setBg(ShareBg.ink)),
                    ),
                  ],
                ),
              ),
              _At(
                527,
                Text(
                  l.shareAchievementNote,
                  style: context.sqType.bodyM.copyWith(fontSize: 13, color: c.textMuted),
                ),
              ),
              _At(
                744,
                SqButton(
                  key: const Key('share-go'),
                  label: l.shareAchievementCta,
                  icon: SqIcons.compartir,
                  onPressed: ready ? () => runShare(context, ref, key) : null,
                ),
              ),
            ],
          ),
          SqTopBar(title: l.shareAchievementTitle, onBack: () => context.pop()),
        ],
      ),
    );
  }
}

/// F14-05 Compartir racha: Historia por defecto (la racha luce en vertical).
class StreakSharePage extends ConsumerWidget {
  const StreakSharePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final key = const StreakSubject().key;
    final s = ref.watch(shareControllerProvider(key));
    final ctl = ref.read(shareControllerProvider(key).notifier);
    final ready = !s.loading && s.streak != null;
    return Scaffold(
      backgroundColor: c.bgBase,
      body: Stack(
        children: [
          _FigmaStack(
            children: [
              if (ready)
                _At.center(
                  94,
                  SharePreview(art: ctl.art(l), format: s.format, box: const Size(170, 302.2)),
                ),
              _At(
                420,
                SqSegmented<ShareFormat>(
                  options: ShareFormat.values,
                  selected: s.format,
                  onChanged: ctl.setFormat,
                  labelOf: (f) => f == ShareFormat.post ? l.sharePost : l.shareStory,
                ),
              ),
              _At(
                744,
                SqButton(
                  key: const Key('share-go'),
                  label: l.shareStreakCta,
                  icon: SqIcons.compartir,
                  onPressed: ready ? () => runShare(context, ref, key) : null,
                ),
              ),
            ],
          ),
          SqTopBar(title: l.shareStreakTitle, onBack: () => context.pop()),
        ],
      ),
    );
  }
}

/// Genera el PNG (en paralelo a la hoja), muestra F14-03 y envía al destino elegido.
Future<void> runShare(BuildContext context, WidgetRef ref, String key) async {
  final l = AppLocalizations.of(context);
  final ctl = ref.read(shareControllerProvider(key).notifier);
  final s = ref.read(shareControllerProvider(key));
  await runShareArt(context, ref, art: ctl.art(l), format: s.format, name: ctl.fileName);
}

/// Igual que [runShare] pero con cualquier arte (estilos F20 de la Fase 5).
Future<void> runShareArt(
  BuildContext context,
  WidgetRef ref, {
  required Widget art,
  required ShareFormat format,
  required String name,
}) async {
  final l = AppLocalizations.of(context);
  final service = ref.read(shareImageServiceProvider);
  final channel = ref.read(shareChannelProvider);
  unawaited(SqFeedback.cta());
  // Empieza a pintar ya: cuando el usuario elija destino, el PNG suele estar listo.
  final file = service.renderPng(art, format.size).then((png) => service.writeTemp(png, name));
  final target = await showShareSheet(context, art: art, format: format);
  if (target == null || !context.mounted) return;
  File f;
  try {
    f = await file;
  } catch (_) {
    if (context.mounted) showSqToast(context, l.shareFailed, kind: SqToastKind.error);
    return;
  }
  final r = await channel.send(target, f);
  if (!context.mounted) return;
  switch (r) {
    case ShareOutcome.saved:
      unawaited(SqFeedback.setDone());
      showSqToast(context, l.shareSaved);
    case ShareOutcome.notInstalled:
      unawaited(SqFeedback.warn());
      showSqToast(context, l.shareNotInstalled(_targetApp(l, target)), kind: SqToastKind.info);
    case ShareOutcome.failed:
      unawaited(SqFeedback.warn());
      showSqToast(context, l.shareFailed, kind: SqToastKind.error);
    case ShareOutcome.sent:
      break;
  }
}

String _targetApp(AppLocalizations l, ShareTarget t) => switch (t) {
  ShareTarget.stories || ShareTarget.instagram => l.shareToInstagram,
  ShareTarget.whatsapp => l.shareToWhatsapp,
  ShareTarget.x => l.shareToX,
  ShareTarget.save => l.shareToSave,
  ShareTarget.more => l.shareToMore,
};

/// F14-03 Hoja de compartir. Orden de Miller: Historias, WhatsApp, Guardar primero.
Future<ShareTarget?> showShareSheet(
  BuildContext context, {
  required Widget art,
  required ShareFormat format,
}) => showModalBottomSheet<ShareTarget>(
  context: context,
  useRootNavigator: true,
  isScrollControlled: true,
  backgroundColor: Colors.transparent,
  barrierColor: const Color(0x99000000),
  builder: (_) => ShareSheet(art: art, format: format),
);

class ShareSheet extends StatelessWidget {
  const ShareSheet({required this.art, required this.format, super.key});
  final Widget art;
  final ShareFormat format;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final items = [
      (ShareTarget.stories, l.shareToStories, SqIcons.compartir),
      (ShareTarget.whatsapp, l.shareToWhatsapp, SqIcons.compartir),
      (ShareTarget.save, l.shareToSave, SqIcons.descargar),
      (ShareTarget.instagram, l.shareToInstagram, SqIcons.compartir),
      (ShareTarget.x, l.shareToX, SqIcons.compartir),
      (ShareTarget.more, l.shareToMore, SqIcons.compartir),
    ];
    return Container(
      decoration: BoxDecoration(
        color: SqPalette.ink900,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        border: Border(top: BorderSide(color: c.borderSubtle)),
      ),
      padding: EdgeInsets.only(bottom: MediaQuery.paddingOf(context).bottom + 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 10),
          Center(
            child: Container(
              width: 44,
              height: 5,
              decoration: BoxDecoration(
                color: c.borderStrong,
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 24, top: 12),
            child: Text(
              l.shareSheetTitle,
              style: context.sqType.displayM.copyWith(fontSize: 32, height: 1),
            ),
          ),
          const SizedBox(height: 15),
          SharePreview(art: art, format: format, box: const Size(160, 200)),
          const SizedBox(height: 32),
          for (var r = 0; r < 2; r++)
            Padding(
              padding: EdgeInsets.only(bottom: r == 0 ? 15 : 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 24,
                children: [
                  for (final (t, label, icon) in items.skip(r * 3).take(3))
                    _Target(
                      key: Key('share-to-${t.name}'),
                      label: label,
                      icon: icon,
                      highlight: t == ShareTarget.save,
                      onTap: () {
                        SqFeedback.tap();
                        Navigator.of(context).pop(t);
                      },
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _Target extends StatelessWidget {
  const _Target({
    required this.label,
    required this.icon,
    required this.onTap,
    this.highlight = false,
    super.key,
  });
  final String label;
  final String icon;
  final bool highlight;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    return SizedBox(
      width: 90,
      child: Semantics(
        button: true,
        label: label,
        child: SqPressable(
          onTap: onTap,
          child: Column(
            children: [
              Container(
                width: 56,
                height: 56,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: highlight ? const Color(0xFF0B2A1C) : c.bgRaised,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: SqIcon(icon, color: c.accent),
              ),
              const SizedBox(height: 8),
              Text(
                label,
                style: context.sqType.bodyM.copyWith(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: c.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
