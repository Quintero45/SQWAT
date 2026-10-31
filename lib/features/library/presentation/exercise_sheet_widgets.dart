import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../app/theme/sqwat_theme.dart';
import '../../../core/db/app_database.dart';
import '../../../core/l10n/labels.dart';
import '../../../core/widgets/sq_body.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../data/exercise_repository.dart';

/// F05-06 Demostración: fotograma grande, caption, tira de 4 miniaturas,
/// barra de progreso y controles ▶/❚❚ · bucle · 0.5×/1×/2×.
///
/// Aprenderás: un `Timer.periodic` sencillo basta para una animación por
/// fotogramas; la velocidad solo cambia el periodo (base 900 ms por paso).
class DemoViewer extends StatefulWidget {
  const DemoViewer({required this.frames, this.autoplay = true, super.key});

  final List<DemoFrame> frames;
  final bool autoplay;

  static const baseStep = Duration(milliseconds: 900);

  @override
  State<DemoViewer> createState() => DemoViewerState();
}

@visibleForTesting
class DemoViewerState extends State<DemoViewer> {
  int index = 0;
  late bool playing = widget.autoplay;
  bool loop = true;
  double speed = 1;
  Timer? _t;

  @override
  void initState() {
    super.initState();
    _schedule();
  }

  @override
  void dispose() {
    _t?.cancel();
    super.dispose();
  }

  void _schedule() {
    _t?.cancel();
    if (!playing || widget.frames.isEmpty) return;
    final ms = (DemoViewer.baseStep.inMilliseconds / speed).round();
    _t = Timer.periodic(Duration(milliseconds: ms), (_) => _advance());
  }

  void _advance() {
    final last = widget.frames.length - 1;
    setState(() {
      if (index < last) {
        index++;
      } else if (loop) {
        index = 0;
      } else {
        playing = false;
        _t?.cancel();
      }
    });
  }

  void _toggle() {
    setState(() {
      playing = !playing;
      if (playing && !loop && index == widget.frames.length - 1) index = 0;
    });
    _schedule();
  }

  void _speed(double s) {
    setState(() => speed = s);
    _schedule();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final f = widget.frames;
    if (f.isEmpty) return const SizedBox.shrink();
    final cur = f[index];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Fotograma grande con número y "PASO 3 DE 4".
        AspectRatio(
          aspectRatio: 1,
          child: Container(
            decoration: BoxDecoration(
              color: c.bgSurface,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: c.borderSubtle),
            ),
            clipBehavior: Clip.antiAlias,
            child: Stack(
              fit: StackFit.expand,
              children: [
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 180),
                  child: SvgPicture.asset(cur.asset, key: ValueKey(cur.asset), fit: BoxFit.cover),
                ),
                Positioned(left: 12, top: 12, child: _Num(cur.index, selected: true)),
                Positioned(
                  left: 20,
                  bottom: 16,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                    decoration: BoxDecoration(
                      color: c.bgBase,
                      borderRadius: BorderRadius.circular(SqRadius.sm),
                    ),
                    child: Text(
                      l.stepOf(cur.index, f.length).toUpperCase(),
                      key: const Key('demo-step'),
                      style: context.sqType.label.copyWith(color: c.accent),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: SqSpace.m),
        Text(
          cur.caption.toUpperCase(),
          key: const Key('demo-caption'),
          style: context.sqType.displayM.copyWith(fontSize: 26),
        ),
        const SizedBox(height: SqSpace.s),
        Row(
          spacing: 8,
          children: [
            for (final (i, fr) in f.indexed)
              Expanded(
                child: Semantics(
                  button: true,
                  label: l.stepOf(fr.index, f.length),
                  child: GestureDetector(
                    key: Key('demo-thumb-$i'),
                    onTap: () {
                      HapticFeedback.selectionClick();
                      setState(() => index = i);
                      _schedule();
                    },
                    child: AspectRatio(
                      aspectRatio: 0.86,
                      child: Container(
                        decoration: BoxDecoration(
                          color: c.bgSurface,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: i == index ? c.accent : c.borderSubtle,
                            width: i == index ? 2.5 : 1,
                          ),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            SvgPicture.asset(fr.asset, fit: BoxFit.cover),
                            Positioned(left: 6, top: 6, child: _Num(fr.index, small: true)),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: SqSpace.m),
        ClipRRect(
          borderRadius: BorderRadius.circular(2),
          child: LinearProgressIndicator(
            value: (index + 1) / f.length,
            minHeight: 4,
            backgroundColor: c.bgRaised,
            color: c.accent,
          ),
        ),
        const SizedBox(height: SqSpace.m),
        Row(
          spacing: 10,
          children: [
            _CtrlButton(
              key: const Key('demo-play'),
              tooltip: playing ? l.pause : l.play,
              icon: playing ? SqIcons.pausa : SqIcons.reproducir,
              filled: true,
              onTap: _toggle,
            ),
            _CtrlButton(
              key: const Key('demo-loop'),
              tooltip: l.loopToggle,
              icon: SqIcons.repetir,
              filled: false,
              active: loop,
              onTap: () => setState(() => loop = !loop),
            ),
            Expanded(
              child: Container(
                height: 58,
                padding: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: c.bgSurface,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: c.borderSubtle),
                ),
                child: Row(
                  children: [
                    for (final s in const [0.5, 1.0, 2.0])
                      Expanded(
                        child: Semantics(
                          button: true,
                          selected: s == speed,
                          label: l.demoSpeed(_fmt(s)),
                          child: GestureDetector(
                            key: Key('demo-speed-${_fmt(s)}'),
                            onTap: () => _speed(s),
                            child: Container(
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: s == speed ? c.accent : null,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                _fmt(s),
                                style: context.sqType.label.copyWith(
                                  color: s == speed ? c.textOnAccent : c.textSecondary,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: SqSpace.m),
        Text(
          loop ? l.demoHint : l.demoHintOff,
          textAlign: TextAlign.center,
          style: context.sqType.bodyM.copyWith(fontSize: 13, color: c.textMuted),
        ),
      ],
    );
  }
}

String _fmt(double s) => s == 0.5 ? '0.5×' : '${s.toInt()}×';

class _Num extends StatelessWidget {
  const _Num(this.n, {this.selected = false, this.small = false});
  final int n;
  final bool selected;
  final bool small;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    final d = small ? 22.0 : 30.0;
    return Container(
      width: d,
      height: d,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: c.accent, borderRadius: BorderRadius.circular(6)),
      child: Text(
        '$n',
        style: context.sqType.title.copyWith(color: c.textOnAccent, fontSize: small ? 14 : 18),
      ),
    );
  }
}

class _CtrlButton extends StatelessWidget {
  const _CtrlButton({
    required this.tooltip,
    required this.icon,
    required this.filled,
    required this.onTap,
    this.active = true,
    super.key,
  });
  final String tooltip;
  final String icon;
  final bool filled;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    return Tooltip(
      message: tooltip,
      child: Semantics(
        button: true,
        toggled: filled ? null : active,
        label: tooltip,
        child: GestureDetector(
          onTap: () {
            SqFeedback.tap();
            onTap();
          },
          child: Container(
            width: filled ? 66 : 58,
            height: filled ? 66 : 58,
            decoration: BoxDecoration(
              color: filled ? c.accent : c.bgSurface,
              borderRadius: BorderRadius.circular(16),
              border: filled ? null : Border.all(color: active ? c.accent : c.borderSubtle),
            ),
            alignment: Alignment.center,
            child: SqIcon(
              icon,
              color: filled ? c.textOnAccent : (active ? c.accent : c.textMuted),
              size: 26,
            ),
          ),
        ),
      ),
    );
  }
}

/// Tarjeta de "LO QUE NO DEBES HACER" (F05-07): borde y fondo rojos, etiqueta
/// de la parte del cuerpo, ✕, el fotograma clave atenuado, título, por qué y corrección.
class MistakeCard extends StatelessWidget {
  const MistakeCard({required this.mistake, this.frameAsset, super.key});

  final ExerciseMistake mistake;
  final String? frameAsset;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final tag = mistake.highlight.isEmpty ? mistake.title : mistake.highlight.first;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AspectRatio(
          aspectRatio: 1.6,
          child: Container(
            decoration: BoxDecoration(
              color: Color.alphaBlend(c.danger.withValues(alpha: 0.12), c.bgSurface),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: c.danger, width: 1.5),
            ),
            clipBehavior: Clip.antiAlias,
            child: Stack(
              fit: StackFit.expand,
              children: [
                if (frameAsset != null)
                  Opacity(opacity: 0.55, child: SvgPicture.asset(frameAsset!)),
                Positioned(
                  left: 8,
                  top: 8,
                  right: 36,
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: c.danger,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          tag.toUpperCase(),
                          maxLines: 1,
                          style: context.sqType.label.copyWith(color: c.bgBase),
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    width: 22,
                    height: 22,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: c.danger, width: 2),
                    ),
                    child: Icon(Icons.close, size: 14, color: c.danger),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(mistake.title, style: context.sqType.bodyM.copyWith(fontWeight: FontWeight.w800)),
        if (mistake.why.isNotEmpty)
          Text(
            l.mistakeWhy(mistake.why),
            style: context.sqType.bodyM.copyWith(fontSize: 13, color: c.textSecondary),
          ),
        Text(mistake.callout, style: context.sqType.bodyM.copyWith(fontSize: 13, color: c.accent)),
      ],
    );
  }
}

/// F05-08: frente y espalda con los músculos coloreados (principal Volt,
/// secundario verde, resto apagado), sobre el SVG del maniquí de Figma.
///
/// Aprenderás: se recolorea el SVG como TEXTO antes de dibujarlo — cada
/// músculo es `<g id="m_<id>" fill=… stroke=…>`, así que basta con cambiar
/// esos dos atributos del grupo.
class BodyMap extends StatelessWidget {
  static final Map<String, String> _svgCache = {};

  /// SVG del cuerpo ya leído (para pintar sin parpadeo).
  static String? cached(String asset) => _svgCache[asset];

  static Future<String> load(BuildContext context, String asset) async =>
      _svgCache[asset] ??= await DefaultAssetBundle.of(context).loadString(asset);

  /// Precarga ambos lados (pruebas y arranque).
  static Future<void> preload(AssetBundle bundle) async {
    for (final a in const ['assets/exercises/body_front.svg', 'assets/exercises/body_back.svg']) {
      _svgCache[a] ??= await bundle.loadString(a);
    }
    await SqBodyAssets.preload(bundle);
  }

  /// Rol por músculo → color del muñeco de Fase 6 (F21-08). Aductores no tiene
  /// región propia: colorea el cuádriceps si este no tiene rol.
  static Map<String, String> fillsOf(Map<String, String> roles) {
    String? col(String? r) => switch (r) {
      'primary' => primaryColor,
      'secondary' => secondaryColor,
      _ => null,
    };
    final out = <String, String>{for (final e in roles.entries) e.key: ?col(e.value)};
    final add = col(roles['aductores']);
    if (add != null) out.putIfAbsent('cuadriceps', () => add);
    return out;
  }

  const BodyMap({required this.muscles, super.key, this.roleMap, this.legend});

  final List<ExerciseMuscle> muscles;

  /// Rol ya calculado por músculo (series por semana F17-09) en vez de [muscles].
  final Map<String, String>? roleMap;

  /// Textos de la leyenda (principal, secundario, sin trabajo).
  final List<String>? legend;

  static const primaryColor = '#C6FF3D';
  static const secondaryColor = '#4FB884';
  static const noneColor = '#3A403C';

  /// Color del grupo según el rol; si un músculo es principal en un lado y
  /// secundario en otro gana el principal.
  static String recolor(String svg, Map<String, String> roles) => svg.replaceAllMapped(
    RegExp(r'<g id="m_([a-z_]+)"([^>]*?) fill="#[0-9A-Fa-f]{6}" stroke="#[0-9A-Fa-f]{6}"'),
    (m) {
      final color = switch (roles[m[1]]) {
        'primary' => primaryColor,
        'secondary' => secondaryColor,
        _ => noneColor,
      };
      return '<g id="m_${m[1]}"${m[2]} fill="$color" stroke="$color"';
    },
  );

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final roles = roleMap ?? {for (final m in muscles) m.muscle: m.role};
    final lg = legend ?? [l.mapLegendPrimary, l.mapLegendSecondary, l.mapLegendNone];
    Widget side(String asset, String label) => Expanded(
      child: Column(
        children: [
          LayoutBuilder(
            builder: (_, k) => SqBody(
              key: Key('map-$label'),
              front: asset.contains('front'),
              width: k.maxWidth,
              fills: fillsOf(roles),
              style: SqBodyStyle.grey,
            ),
          ),
          const SizedBox(height: 6),
          Text(label, style: context.sqType.caps.copyWith(color: c.textMuted)),
        ],
      ),
    );
    Widget dot(Color col, String t) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: col, borderRadius: BorderRadius.circular(2)),
        ),
        const SizedBox(width: 6),
        Text(t, style: context.sqType.bodyM.copyWith(fontSize: 13, color: c.textSecondary)),
      ],
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 12),
          decoration: BoxDecoration(
            color: c.bgSurface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: c.borderSubtle),
          ),
          child: Row(
            spacing: 24,
            children: [
              side('assets/exercises/body_front.svg', l.mapFront),
              side('assets/exercises/body_back.svg', l.mapBack),
            ],
          ),
        ),
        const SizedBox(height: SqSpace.m),
        Wrap(
          spacing: 18,
          children: [
            dot(const Color(0xFFC6FF3D), lg[0]),
            dot(const Color(0xFF4FB884), lg[1]),
            dot(const Color(0xFF3A403C), lg[2]),
          ],
        ),
      ],
    );
  }
}

/// Frente y espalda sin marco ni leyenda (para tarjetas como F03-13).
class BodyMapPair extends StatelessWidget {
  const BodyMapPair({required this.muscles, super.key});
  final List<ExerciseMuscle> muscles;

  @override
  Widget build(BuildContext context) {
    final roles = {for (final m in muscles) m.muscle: m.role};
    Widget side(String asset) => Expanded(
      child: LayoutBuilder(
        builder: (_, k) => SqBody(
          front: asset.contains('front'),
          width: k.maxWidth,
          fills: BodyMap.fillsOf(roles),
          style: SqBodyStyle.grey,
        ),
      ),
    );
    return Row(
      spacing: 10,
      children: [side('assets/exercises/body_front.svg'), side('assets/exercises/body_back.svg')],
    );
  }
}

/// Fila "Cuádriceps ······ 40%" con barra (principal Volt, secundario verde).
class MusclePctRow extends StatelessWidget {
  const MusclePctRow({required this.muscle, super.key});
  final ExerciseMuscle muscle;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final primary = muscle.role == 'primary';
    final col = primary ? c.accent : const Color(0xFF4FB884);
    return Padding(
      padding: const EdgeInsets.only(bottom: SqSpace.m),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(child: Text(l.muscle(muscle.muscle), style: context.sqType.bodyL)),
              Text(
                '${muscle.pct}%',
                style: context.sqType.title.copyWith(color: primary ? c.accent : col),
              ),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(SqRadius.pill),
            child: LinearProgressIndicator(
              value: muscle.pct / 100,
              minHeight: 5,
              backgroundColor: c.bgRaised,
              color: col,
            ),
          ),
        ],
      ),
    );
  }
}
