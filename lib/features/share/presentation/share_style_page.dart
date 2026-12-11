import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/sqwat_theme.dart';
import '../../../core/l10n/labels.dart';
import '../../../core/l10n/locale_resolver.dart';
import '../../../core/widgets/sq_body.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../achievements/domain/catalog.dart';
import '../../stats/data/stats_repository.dart';
import '../data/share_repository.dart';
import '../domain/share_models.dart';
import 'share_pages.dart';
import 'share_styles.dart';

/// Estado del selector F20-07.
class StylePickerState {
  const StylePickerState({
    this.data,
    this.transparent = true,
    this.style = ShareStyle.pngStat,
    this.showWeight = true,
    this.ink = ShareInk.volt,
    this.calendarVolt = false,
  });

  final StyleShareData? data;
  final bool transparent;
  final ShareStyle style;
  final bool showWeight;
  final ShareInk ink;
  final bool calendarVolt;

  List<ShareStyle> get styles => transparent ? ShareStyle.transparentSet : ShareStyle.solidSet;

  StylePickerState copyWith({
    StyleShareData? data,
    bool? transparent,
    ShareStyle? style,
    bool? showWeight,
    ShareInk? ink,
    bool? calendarVolt,
  }) => StylePickerState(
    data: data ?? this.data,
    transparent: transparent ?? this.transparent,
    style: style ?? this.style,
    showWeight: showWeight ?? this.showWeight,
    ink: ink ?? this.ink,
    calendarVolt: calendarVolt ?? this.calendarVolt,
  );
}

class StylePickerController extends Notifier<StylePickerState> {
  StylePickerController(this.sessionId);
  final String sessionId;

  ShareRepository get _repo => ref.read(shareRepositoryProvider);

  @override
  StylePickerState build() {
    unawaited(_load());
    return const StylePickerState();
  }

  Future<void> _load() async {
    final p = await _repo.prefs();
    final st = await ref.read(statsRepositoryProvider).load();
    final data = await _repo.styleData(
      sessionId,
      dailyKg: st.dailyVolume,
      weekKg: st.weekVolumeKg,
      weekSessions: st.trainedThisWeek.length,
      streak: st.streakResult,
      achievementTitle: (id) {
        final l = currentAppLocalizations();
        final fb = achievementCatalog.where((d) => d.id == id).firstOrNull?.title ?? id;
        return l.achTitle(id, fallback: fb);
      },
    );
    final last = await _repo.lastStyle();
    await SqBodyAssets.preload(rootBundle);
    if (!ref.mounted) return;
    state = state.copyWith(
      data: data,
      transparent: last?.transparent,
      style: last,
      showWeight: p.showWeight,
      ink: p.inkColor == 'bone' ? ShareInk.bone : ShareInk.volt,
    );
  }

  void setTransparent(bool v) {
    if (v == state.transparent) return;
    state = state.copyWith(
      transparent: v,
      style: v ? ShareStyle.transparentSet.first : ShareStyle.solidSet.first,
    );
  }

  void setStyle(ShareStyle s) {
    state = state.copyWith(style: s);
    unawaited(_repo.saveLastStyle(s));
  }

  void setShowWeight(bool v) {
    state = state.copyWith(showWeight: v);
    unawaited(_repo.saveStylePrefs(showWeight: v));
  }

  void setInk(ShareInk i) {
    state = state.copyWith(ink: i);
    unawaited(_repo.saveStylePrefs(ink: i));
  }

  void setCalendarVolt(bool v) => state = state.copyWith(calendarVolt: v);

  StyleArt art(AppLocalizations l, {ShareStyle? style}) => StyleArt(
    l: l,
    style: style ?? state.style,
    data: state.data!,
    showWeight: state.showWeight,
    ink: state.ink,
    calendarVolt: state.calendarVolt,
  );
}

final stylePickerProvider = NotifierProvider.autoDispose
    .family<StylePickerController, StylePickerState, String>(StylePickerController.new);

String styleName(AppLocalizations l, ShareStyle s) => switch (s) {
  ShareStyle.minimal => l.stName_minimal,
  ShareStyle.heatmap => l.stName_heatmap,
  ShareStyle.bigStats => l.stName_bigStats,
  ShareStyle.timeline => l.stName_timeline,
  ShareStyle.prCard => l.stName_prCard,
  ShareStyle.weekCard => l.stName_weekCard,
  ShareStyle.calendar => l.stName_calendar,
  ShareStyle.pngStat => l.stName_pngStat,
  ShareStyle.pngMetrics => l.stName_pngMetrics,
  ShareStyle.pngList => l.stName_pngList,
  ShareStyle.pngMuscles => l.stName_pngMuscles,
  ShareStyle.pngStreak => l.stName_pngStreak,
  ShareStyle.pngAchievement => l.stName_pngAchievement,
  ShareStyle.pngPrSeal => l.stName_pngPrSeal,
  ShareStyle.pngWeek => l.stName_pngWeek,
  ShareStyle.f22Reloj => l.stName_f22Reloj,
  ShareStyle.f22RelojBone => l.stName_f22RelojBone,
  ShareStyle.f22FraseBajaHondo => l.stName_f22FraseBajaHondo,
  ShareStyle.f22FraseNoSeNegocia => l.stName_f22FraseNoSeNegocia,
  ShareStyle.f22FraseSinExcusas => l.stName_f22FraseSinExcusas,
  ShareStyle.f22FraseConstancia => l.stName_f22FraseConstancia,
  ShareStyle.f22FraseUnaSerie => l.stName_f22FraseUnaSerie,
  ShareStyle.f22FrasePrQueda => l.stName_f22FrasePrQueda,
  ShareStyle.f22FraseDropLow => l.stName_f22FraseDropLow,
  ShareStyle.f22FraseTimeToLift => l.stName_f22FraseTimeToLift,
  ShareStyle.f22FraseNoDaysOff => l.stName_f22FraseNoDaysOff,
  ShareStyle.f22FrasePierna => l.stName_f22FrasePierna,
  ShareStyle.f22DiaPierna => l.stName_f22DiaPierna,
  ShareStyle.f22DiaPecho => l.stName_f22DiaPecho,
  ShareStyle.f22DiaEspalda => l.stName_f22DiaEspalda,
  ShareStyle.f22DiaHombro => l.stName_f22DiaHombro,
  ShareStyle.f22DiaBrazo => l.stName_f22DiaBrazo,
  ShareStyle.f22MunecoMetricas => l.stName_f22MunecoMetricas,
  ShareStyle.f22SelloConstancia => l.stName_f22SelloConstancia,
  ShareStyle.f22RachaCompacta => l.stName_f22RachaCompacta,
  ShareStyle.f22PrGrande => l.stName_f22PrGrande,
  ShareStyle.f22SemanaBarras => l.stName_f22SemanaBarras,
  ShareStyle.f22ListaEjercicios => l.stName_f22ListaEjercicios,
  ShareStyle.f22MinimalCentrado => l.stName_f22MinimalCentrado,
};

/// F20-07 · Elegir estilo: modo (transparente / con fondo) → estilo → compartir.
class ShareStylePage extends ConsumerWidget {
  const ShareStylePage({required this.sessionId, super.key});
  final String sessionId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final s = ref.watch(stylePickerProvider(sessionId));
    final ctl = ref.read(stylePickerProvider(sessionId).notifier);
    final ready = s.data != null;
    return Scaffold(
      backgroundColor: c.bgBase,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: SqSpace.screen),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: SqIconButton(
                  key: const Key('style-close'),
                  icon: SqIcons.cerrar,
                  size: 44,
                  tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
                  onPressed: () => context.pop(),
                ),
              ),
              Text(
                l.stKicker.toUpperCase(),
                style: context.sqType.kicker.copyWith(color: c.accent),
              ),
              const SizedBox(height: 4),
              Text(l.stTitle.toUpperCase(), style: context.sqType.displayL.copyWith(fontSize: 44)),
              const SizedBox(height: 14),
              SqSegmented<bool>(
                key: const Key('style-mode'),
                options: const [true, false],
                selected: s.transparent,
                onChanged: (v) {
                  unawaited(SqFeedback.tap());
                  ctl.setTransparent(v);
                },
                labelOf: (v) => v ? l.stTransparent : l.stWithBg,
              ),
              const SizedBox(height: 14),
              Expanded(
                child: ready
                    ? _Preview(
                        art: RepaintBoundary(
                          key: ValueKey(
                            '${s.style.name}-${s.ink.name}-${s.showWeight}-${s.calendarVolt}',
                          ),
                          child: ctl.art(l),
                        ),
                        transparent: s.style.transparent,
                        hint: s.style.transparent ? l.stPreviewHint : null,
                      )
                    : const Center(child: CircularProgressIndicator()),
              ),
              const SizedBox(height: 14),
              SizedBox(
                height: 112,
                child: ready
                    ? ListView.separated(
                        key: const Key('style-carousel'),
                        scrollDirection: Axis.horizontal,
                        itemCount: s.styles.length,
                        separatorBuilder: (_, _) => const SizedBox(width: 10),
                        itemBuilder: (context, i) {
                          final st = s.styles[i];
                          return _StyleThumb(
                            key: Key('style-${st.name}'),
                            label: styleName(l, st),
                            selected: st == s.style,
                            transparent: st.transparent,
                            art: ctl.art(l, style: st),
                            onTap: () {
                              unawaited(SqFeedback.tap());
                              ctl.setStyle(st);
                            },
                          );
                        },
                      )
                    : null,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: _OptionBox(
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              l.stShowWeight,
                              style: context.sqType.bodyM.copyWith(fontWeight: FontWeight.w700),
                            ),
                          ),
                          SqToggle(
                            key: const Key('style-weight'),
                            value: s.showWeight,
                            semanticLabel: l.stShowWeight,
                            onChanged: ctl.setShowWeight,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    flex: 2,
                    child: _OptionBox(
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              l.stColor,
                              style: context.sqType.bodyM.copyWith(color: c.textSecondary),
                            ),
                          ),
                          if (s.style == ShareStyle.calendar) ...[
                            _Dot(
                              key: const Key('style-cal-ink'),
                              color: StyleArt.inkC,
                              label: l.stCalInk,
                              selected: !s.calendarVolt,
                              onTap: () => ctl.setCalendarVolt(false),
                            ),
                            const SizedBox(width: 8),
                            _Dot(
                              key: const Key('style-cal-volt'),
                              color: StyleArt.volt,
                              label: l.stCalVolt,
                              selected: s.calendarVolt,
                              onTap: () => ctl.setCalendarVolt(true),
                            ),
                          ] else ...[
                            _Dot(
                              key: const Key('style-ink-volt'),
                              color: StyleArt.volt,
                              label: l.stColorVolt,
                              selected: s.ink == ShareInk.volt,
                              onTap: s.transparent ? () => ctl.setInk(ShareInk.volt) : null,
                            ),
                            const SizedBox(width: 8),
                            _Dot(
                              key: const Key('style-ink-bone'),
                              color: StyleArt.bone,
                              label: l.stColorBone,
                              selected: s.ink == ShareInk.bone,
                              onTap: s.transparent ? () => ctl.setInk(ShareInk.bone) : null,
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              SqButton(
                key: const Key('style-share'),
                label: s.style.transparent ? l.stCta : l.stCtaBg,
                icon: SqIcons.compartir,
                onPressed: ready
                    ? () {
                        unawaited(SqFeedback.cta());
                        unawaited(
                          runShareArt(
                            context,
                            ref,
                            art: ctl.art(l),
                            format: ShareFormat.post,
                            name:
                                'sqwat_${s.style.name}_${DateTime.now().millisecondsSinceEpoch}.png',
                          ),
                        );
                      }
                    : null,
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}

/// Damero de "transparencia" (solo guía de la vista previa; no sale en el PNG).
class Checkerboard extends StatelessWidget {
  const Checkerboard({super.key, this.cell = 24, this.child});
  final double cell;
  final Widget? child;

  @override
  Widget build(BuildContext context) => CustomPaint(painter: _Checker(cell), child: child);
}

class _Checker extends CustomPainter {
  _Checker(this.cell);
  final double cell;
  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = const Color(0xFF1E2320));
    final p = Paint()..color = const Color(0xFF2A2F2C);
    for (var y = 0; y * cell < size.height; y++) {
      for (var x = 0; x * cell < size.width; x++) {
        if ((x + y).isOdd) canvas.drawRect(Rect.fromLTWH(x * cell, y * cell, cell, cell), p);
      }
    }
  }

  @override
  bool shouldRepaint(_Checker o) => o.cell != cell;
}

class _Preview extends StatelessWidget {
  const _Preview({required this.art, required this.transparent, this.hint});
  final Widget art;
  final bool transparent;
  final String? hint;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    return Container(
      key: const Key('style-preview'),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: c.borderSubtle),
      ),
      child: Stack(
        children: [
          if (transparent) const Positioned.fill(child: Checkerboard()),
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.all(8),
              // Fundido corto al cambiar de estilo (sin animación con "reducir movimiento").
              child: AnimatedSwitcher(
                duration: context.reduceMotion ? Duration.zero : SqMotion.tab,
                child: FittedBox(key: art.key, child: art),
              ),
            ),
          ),
          if (hint != null)
            Positioned(
              left: 14,
              top: 10,
              child: Text(
                hint!,
                style: context.sqType.bodyM.copyWith(fontSize: 10, color: c.textSecondary),
              ),
            ),
        ],
      ),
    );
  }
}

class _StyleThumb extends StatelessWidget {
  const _StyleThumb({
    required this.label,
    required this.selected,
    required this.transparent,
    required this.art,
    required this.onTap,
    super.key,
  });
  final String label;
  final bool selected;
  final bool transparent;
  final Widget art;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: SqPressable(
        onTap: onTap,
        child: SizedBox(
          width: 72,
          child: Column(
            children: [
              AnimatedContainer(
                duration: context.reduceMotion ? Duration.zero : SqMotion.tab,
                width: 72,
                height: 84,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: selected ? c.accent : c.borderSubtle,
                    width: selected ? 3 : 1,
                  ),
                ),
                child: Stack(
                  children: [
                    if (transparent) const Positioned.fill(child: Checkerboard(cell: 12)),
                    // Miniatura: se pinta una vez (RepaintBoundary) y el lector de
                    // pantalla lee solo el nombre del estilo, no todo el arte.
                    Positioned.fill(
                      child: ExcludeSemantics(
                        child: RepaintBoundary(child: FittedBox(child: art)),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.sqType.bodyM.copyWith(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: selected ? c.accent : c.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OptionBox extends StatelessWidget {
  const _OptionBox({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: c.bgSurface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: c.borderSubtle),
      ),
      child: child,
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot({
    required this.color,
    required this.label,
    required this.selected,
    required this.onTap,
    super.key,
  });
  final Color color;
  final String label;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: GestureDetector(
        onTap: onTap == null
            ? null
            : () {
                unawaited(SqFeedback.tap());
                onTap!();
              },
        behavior: HitTestBehavior.opaque,
        child: Opacity(
          opacity: onTap == null ? .35 : 1,
          child: Container(
            width: 22,
            height: 22,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              border: Border.all(
                color: selected ? c.textPrimary : c.borderStrong,
                width: selected ? 2.5 : 1,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
