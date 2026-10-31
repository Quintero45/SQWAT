import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../../../core/l10n/labels.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../domain/share_models.dart';

/// Artes para compartir (F14-10…15), dibujados en coordenadas del Figma
/// (1080 de ancho). La vista previa los escala con [FittedBox]; el servicio de
/// imagen los pinta fuera de pantalla a tamaño real.
///
/// Aprenderás: el arte NO lee la BD ni el tema; recibe todo resuelto. Así se puede
/// pintar fuera del árbol de widgets (sin Theme, sin Localizations heredadas).
class ShareArt extends StatelessWidget {
  const ShareArt({
    super.key,
    required this.l,
    required this.template,
    required this.format,
    required this.options,
    this.workout,
    this.achievement,
    this.streak,
    this.icon,
  });

  final AppLocalizations l;
  final ShareTemplate template;
  final ShareFormat format;
  final ShareOptions options;
  final WorkoutShareData? workout;
  final AchievementShareData? achievement;
  final StreakShareData? streak;

  /// Icono del logro ya cargado (24×24 de viewBox). Ver [ShareIcons].
  final ui.Picture? icon;

  @override
  Widget build(BuildContext context) {
    final p = _Palette.of(options.bg);
    final story = format == ShareFormat.story;
    final children = switch (template) {
      ShareTemplate.poster => _poster(p, story),
      ShareTemplate.stats => _stats(p, story),
      ShareTemplate.minimal => _minimal(p, story),
      ShareTemplate.achievement => _achievement(p, story),
      ShareTemplate.streak => _streak(p, story),
    };
    return Directionality(
      textDirection: TextDirection.ltr,
      child: SizedBox(
        width: format.width,
        height: format.height,
        child: ClipRect(
          child: Stack(
            children: [
              Positioned.fill(child: ColoredBox(color: p.bg)),
              ...children,
              // F21-02: el logro lleva su propia cabecera (SQWAT + fecha) y frase.
              if (template != ShareTemplate.achievement) ..._footer(p, format.height),
            ],
          ),
        ),
      ),
    );
  }

  // ---------- F14-10 / F14-13 póster ----------
  List<Widget> _poster(_Palette p, bool story) {
    final w = workout!;
    final h = format.height;
    final dy = story ? 330.6 : 0.0;
    final pr = options.prBadge ? w.pr : null;
    return [
      Positioned.fill(
        child: CustomPaint(
          painter: _Poly([
            const Offset(594, 0),
            const Offset(1080, 0),
            Offset(1080, h * 0.55),
            Offset(378, h * 0.62),
          ], p.accent),
        ),
      ),
      _at('SQWAT', _disp(572, p.fg, spacing: -4), x: -44, baseline: (story ? 905.9 : 638) + 0),
      _at(
        '${_dateLine(w.date)} · ${l.shareMinutes(w.minutes)}',
        _body(34, p.sub, w: FontWeight.w800, spacing: 2.2),
        x: 62,
        baseline: 783.5 + dy,
      ),
      ..._wrapTitle(w.title, p, 933 + dy),
      _at(
        options.showWeight ? l.shareTonnes(_tonnes(w.volumeKg)) : l.shareSets(w.sets),
        _disp(98, p.fg),
        right: 1023,
        baseline: 1073.8 + dy,
      ),
      if (pr != null) ...[
        Positioned(
          left: 60,
          top: 1113 + dy,
          child: Container(
            width: 520,
            height: 80,
            decoration: BoxDecoration(color: p.pillBg, borderRadius: BorderRadius.circular(18)),
          ),
        ),
        _at(
          options.showWeight
              ? l.sharePrLine(pr.exercise.toUpperCase(), _kg(pr.kg), pr.reps)
              : l.sharePrLineReps(pr.exercise.toUpperCase(), pr.reps),
          _disp(40, p.pillFg),
          x: 80,
          baseline: 1167.3 + dy,
          maxWidth: 480,
        ),
      ],
    ];
  }

  /// Título en dos líneas como el Figma (PIERNA / PESADA): parte por la mitad.
  List<Widget> _wrapTitle(String title, _Palette p, double lastBaseline) {
    final t = title.toUpperCase().trim();
    final words = t.split(RegExp(r'\s+'));
    String a = t, b = '';
    if (words.length > 1) {
      var best = 1 << 30;
      for (var i = 1; i < words.length; i++) {
        final x = words.sublist(0, i).join(' '), y = words.sublist(i).join(' ');
        final d = (x.length - y.length).abs();
        if (d < best) (best, a, b) = (d, x, y);
      }
    }
    final style = _disp(150, p.fg);
    return [
      if (b.isNotEmpty) _at(a, style, x: 60, baseline: lastBaseline, maxWidth: 740),
      _at(b.isEmpty ? a : b, style, x: 60, baseline: lastBaseline + 141.2, maxWidth: 740),
    ];
  }

  // ---------- F14-11 datos ----------
  List<Widget> _stats(_Palette p, bool story) {
    final w = workout!;
    final dy = story ? 285.0 : 0.0;
    final hiPr = options.prBadge && w.prCount > 0;
    Widget card(double x, double y, bool hi) => Positioned(
      left: x,
      top: y + dy,
      child: Container(
        width: 470,
        height: 280,
        decoration: BoxDecoration(
          color: hi ? p.hiBg : p.card,
          borderRadius: BorderRadius.circular(28),
        ),
      ),
    );
    List<Widget> stat(double x, double y, String label, String value, String? unit, bool hi) {
      final fg = hi ? p.hiFg : p.fg;
      final sub = hi ? p.hiFg : p.sub;
      return [
        card(x, y, hi),
        _at(
          label,
          _body(28, sub, w: FontWeight.w800, spacing: 2.4),
          x: x + 38,
          baseline: y + 66.4 + dy,
        ),
        _Value(value: value, unit: unit, fg: fg, sub: sub, x: x + 39, baseline: y + 221.2 + dy),
      ];
    }

    final lines = w.lines.take(3).toList();
    return [
      _at(
        l.shareSessionDone,
        _body(34, p.kicker, w: FontWeight.w800, spacing: 3.2),
        x: 61,
        baseline: 190.5 + dy,
      ),
      _at(w.title.toUpperCase(), _disp(133, p.fg), x: 60, baseline: 321 + dy, maxWidth: 960),
      ...stat(60, 380, l.shareDuration, '${w.minutes}', l.shareMinUnit, false),
      ...stat(
        550,
        380,
        l.shareVolume,
        options.showWeight ? _tonnes(w.volumeKg) : '—',
        l.shareTonUnit,
        false,
      ),
      ...stat(60, 680, l.shareSetsLabel, '${w.sets}', null, false),
      ...stat(550, 680, l.shareRecords, '${options.prBadge ? w.prCount : 0}', l.sharePrUnit, hiPr),
      for (var i = 0; i < lines.length; i++) ...[
        _at(lines[i].name, _body(34, p.fg), x: 61, baseline: 1020.5 + 64 * i + dy, maxWidth: 720),
        _at(
          options.showWeight
              ? '${_kg(lines[i].kg)} × ${lines[i].reps}'
              : l.shareReps(lines[i].reps),
          _disp(34, p.fg),
          right: 1021,
          baseline: 1020.5 + 64 * i + dy,
        ),
      ],
    ];
  }

  // ---------- F14-12 mínimo ----------
  List<Widget> _minimal(_Palette p, bool story) {
    final w = workout!;
    final dy = story ? 285.0 : 0.0;
    final parts = [
      if (options.showWeight) l.shareTonnesCaps(_tonnes(w.volumeKg)),
      l.shareMinutes(w.minutes),
      l.shareSetsCaps(w.sets),
    ];
    return [
      Positioned(
        left: 330,
        top: 324 + dy,
        child: CustomPaint(size: const Size(546, 420), painter: _Logo(p.fg, 2.1)),
      ),
      _at(w.title.toUpperCase(), _disp(92, p.fg), center: true, baseline: 837.7 + dy),
      _at(
        parts.join(' · '),
        _body(34, p.sub, w: FontWeight.w800, spacing: 2),
        center: true,
        baseline: 907.5 + dy,
      ),
      if (options.prBadge && w.prCount > 0) ...[
        Positioned(
          left: 400,
          top: 947 + dy,
          child: Container(
            width: 280,
            height: 64,
            decoration: BoxDecoration(color: p.pillBg, borderRadius: BorderRadius.circular(32)),
          ),
        ),
        _at(l.shareNewPr, _disp(32, p.pillFg), center: true, baseline: 990.3 + dy),
      ],
    ];
  }

  // ---------- F21-02a/b logro (antes F14-14) ----------
  // Jerarquía del Figma (×3): SQWAT + fecha arriba, medallón, kicker con raya, título
  // grande (máx. 2 líneas, se encoge) y descripción + frase abajo. La W va detrás,
  // recortada abajo a la derecha. Nada se solapa: cada bloque tiene su banda.
  List<Widget> _achievement(_Palette p, bool story) {
    final a = achievement!;
    // Historia 9:16: el mismo bloque centrado en vertical (1920 − 1350 = 570 → 285).
    final dy = story ? 285.0 : 0.0;
    final fg = p.fg;
    final medal = p.hexBg; // Volt: medallón Ink; Ink: medallón Volt.
    final medalFg = p.bg;
    final d = a.unlockedAt;
    final title = a.title.toUpperCase();
    final size = FitTitleSize.fit(title, _disp(168, fg), 900, 2, 96);
    final lines = FitTitleSize.lines(title, _disp(size, fg), 900);
    return [
      Positioned.fill(child: CustomPaint(painter: _ArtW(fg.withValues(alpha: 0.07), 3, dy))),
      _at('SQWAT', _disp(66, fg), x: 72, baseline: 144 + dy),
      if (d != null)
        _at(
          '${_pad2(d.day)}·${_pad2(d.month)}·${_pad2(d.year % 100)}',
          _body(33, fg, w: FontWeight.w800, spacing: 3),
          right: 1008,
          baseline: 144 + dy,
        ),
      Positioned(
        left: 78,
        top: 258 + dy,
        child: Container(
          width: 324,
          height: 324,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: medal, width: 9),
          ),
        ),
      ),
      Positioned(
        left: 102,
        top: 282 + dy,
        child: Container(
          width: 276,
          height: 276,
          decoration: BoxDecoration(shape: BoxShape.circle, color: medal),
        ),
      ),
      if (a.badgeNumber case final n?)
        Positioned(
          left: 102,
          top: 0,
          width: 276,
          child: Center(
            child: Baseline(
              baseline: 468 + dy,
              baselineType: TextBaseline.alphabetic,
              child: Text(
                n,
                style: _disp(132, medalFg),
                maxLines: 1,
                textScaler: TextScaler.noScaling,
              ),
            ),
          ),
        )
      else if (icon != null)
        Positioned(
          left: 165,
          top: 345 + dy,
          child: CustomPaint(size: const Size(150, 150), painter: _PicturePainter(icon!, 150 / 24)),
        ),
      _at(
        l.shareAchievementUnlocked,
        _body(36, fg, w: FontWeight.w800, spacing: 9),
        x: 72,
        baseline: 708 + dy,
      ),
      Positioned(
        left: 72,
        top: 745.5 + dy,
        child: Container(width: 180, height: 9, color: fg),
      ),
      for (final (i, line) in lines.indexed)
        _at(line, _disp(size, fg), x: 72, baseline: 920.4 + dy + i * size * 0.92, maxWidth: 936),
      _at(a.description, _body(39, fg), x: 72, baseline: 1230 + dy, maxWidth: 936),
      _at(
        l.shareAchievementMotto,
        _body(33, fg, w: FontWeight.w800, spacing: 3),
        x: 72,
        baseline: 1290 + dy,
      ),
    ];
  }

  // ---------- F14-15 racha ----------
  List<Widget> _streak(_Palette p, bool story) {
    final s = streak!;
    // Historia: posiciones del Figma; post 4:5: mismo arte compactado.
    final (numSize, numBase, labBase, recBase, gridTop) = story
        ? (910.0, 921.6, 1042.5, 1112.2, 1181.6)
        : (640.0, 560.0, 676.0, 744.0, 812.0);
    return [
      _at('${s.days}', _disp(numSize, p.fg, spacing: -numSize * 0.03), x: 30, baseline: numBase),
      _at(l.shareStreakDays, _disp(110, p.fg), x: 61, baseline: labBase),
      _at(l.shareStreakRecord(s.record, s.week), _body(40, p.sub), x: 63, baseline: recBase),
      for (var i = 0; i < 21; i++)
        Positioned(
          left: 60 + 140.0 * (i % 7),
          top: gridTop + 120.0 * (i ~/ 7),
          child: Container(
            width: 120,
            height: 100,
            decoration: BoxDecoration(
              color: i < s.grid.length && s.grid[i] ? p.dayOn : p.dayOff,
              borderRadius: BorderRadius.circular(20),
            ),
          ),
        ),
    ];
  }

  List<Widget> _footer(_Palette p, double h) {
    final y = h - 1350;
    return [
      Positioned(
        left: 60,
        top: 1200 + y,
        child: CustomPaint(size: const Size(104, 80), painter: _Logo(p.logo, 0.4)),
      ),
      _at('SQWAT', _disp(54, p.fg), x: 161, baseline: 1264.2 + y),
      _at('Drop low. Stand tall.', _body(28, p.sub), right: 1018, baseline: 1259.6 + y),
    ];
  }

  String _dateLine(DateTime d) =>
      '${l.weekdayLong(d.weekday)} ${d.day} ${l.monthShort(d.month)}'.toUpperCase();
}

/// "12.4" (como el Figma, con punto).
String _tonnes(double kg) {
  final t = kg / 1000;
  return t >= 100 ? t.round().toString() : t.toStringAsFixed(1);
}

String _kg(double kg) =>
    kg == kg.roundToDouble() ? kg.toInt().toString() : kg.toStringAsFixed(1).replaceAll('.', ',');

TextStyle _disp(double size, Color c, {double spacing = 0}) => TextStyle(
  fontFamily: 'BarlowCondensed',
  fontSize: size,
  fontWeight: FontWeight.w900,
  fontStyle: FontStyle.italic,
  letterSpacing: spacing,
  height: 1,
  color: c,
);

TextStyle _body(double size, Color c, {FontWeight w = FontWeight.w600, double spacing = 0}) =>
    TextStyle(
      fontFamily: 'Manrope',
      fontSize: size,
      fontWeight: w,
      letterSpacing: spacing,
      height: 1.2,
      color: c,
    );

/// Coloca un texto por su LÍNEA BASE (como se mide en el Figma).
Widget _at(
  String text,
  TextStyle style, {
  double? x,
  double? right,
  bool center = false,
  required double baseline,
  double? maxWidth,
}) {
  Widget t = Text(
    text,
    style: style,
    maxLines: 1,
    softWrap: false,
    overflow: TextOverflow.visible,
    textAlign: center ? TextAlign.center : TextAlign.start,
    textScaler: TextScaler.noScaling,
  );
  if (maxWidth != null) {
    t = ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxWidth),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: right != null ? Alignment.centerRight : Alignment.centerLeft,
        child: t,
      ),
    );
  }
  final b = Baseline(baseline: baseline, baselineType: TextBaseline.alphabetic, child: t);
  if (center) return Positioned(left: 0, right: 0, top: 0, child: Center(child: b));
  if (right != null) return Positioned(right: 1080 - right, top: 0, child: b);
  return Positioned(left: x, top: 0, child: b);
}

class _Value extends StatelessWidget {
  const _Value({
    required this.value,
    required this.unit,
    required this.fg,
    required this.sub,
    required this.x,
    required this.baseline,
  });
  final String value;
  final String? unit;
  final Color fg;
  final Color sub;
  final double x;
  final double baseline;

  @override
  Widget build(BuildContext context) => Positioned(
    left: x,
    top: 0,
    child: Baseline(
      baseline: baseline,
      baselineType: TextBaseline.alphabetic,
      child: Text.rich(
        TextSpan(
          children: [
            TextSpan(text: value, style: _disp(153, fg)),
            if (unit != null) TextSpan(text: '  $unit', style: _disp(44, sub)),
          ],
        ),
        maxLines: 1,
        textScaler: TextScaler.noScaling,
      ),
    ),
  );
}

class _Palette {
  const _Palette({
    required this.bg,
    required this.accent,
    required this.fg,
    required this.sub,
    required this.kicker,
    required this.card,
    required this.hiBg,
    required this.hiFg,
    required this.pillBg,
    required this.pillFg,
    required this.hexBg,
    required this.logo,
    required this.dayOn,
    required this.dayOff,
  });
  final Color bg, accent, fg, sub, kicker, card, hiBg, hiFg, pillBg, pillFg, hexBg, logo;
  final Color dayOn, dayOff;

  static const volt = Color(0xFFC6FF3D);
  static const volt2 = Color(0xFFB6FF00);
  static const ink = Color(0xFF070B09);
  static const olive = Color(0xFF2E4A12);
  static const card2 = Color(0xFF121D17);
  static const bone = Color(0xFFF2F5EF);
  static const mute = Color(0xFFA9B5AC);

  static _Palette of(ShareBg bg) => bg == ShareBg.volt
      ? const _Palette(
          bg: volt,
          accent: volt2,
          fg: ink,
          sub: olive,
          kicker: olive,
          card: Color(0x1F070B09),
          hiBg: ink,
          hiFg: volt,
          pillBg: ink,
          pillFg: volt,
          hexBg: ink,
          logo: ink,
          dayOn: ink,
          dayOff: volt2,
        )
      : const _Palette(
          bg: ink,
          accent: card2,
          fg: bone,
          sub: mute,
          kicker: volt,
          card: card2,
          hiBg: volt,
          hiFg: ink,
          pillBg: volt,
          pillFg: ink,
          hexBg: volt,
          logo: volt,
          dayOn: volt,
          dayOff: card2,
        );
}

/// Color del trazo del icono del logro según el fondo (Volt sobre hexágono Ink y al revés).
Color shareIconColor(ShareBg bg) => bg == ShareBg.volt ? _Palette.volt : _Palette.ink;

class _Poly extends CustomPainter {
  _Poly(this.points, this.color);
  final List<Offset> points;
  final Color color;
  @override
  void paint(Canvas canvas, Size size) =>
      canvas.drawPath(Path()..addPolygon(points, true), Paint()..color = color);
  @override
  bool shouldRepaint(_Poly old) => old.color != color || old.points != points;
}

/// Símbolo W de SQWAT (mismo polígono que el Figma).
class _Logo extends CustomPainter {
  _Logo(this.color, this.scale);
  final Color color;
  final double scale;
  static const _pts = [
    Offset(29.8, 22), Offset(81.8, 22), Offset(83.9, 112), Offset(123.4, 58), //
    Offset(143.9, 112), Offset(177.8, 22), Offset(229.8, 22), Offset(162.2, 178),
    Offset(116.2, 178), Offset(107.9, 146), Offset(88.2, 178), Offset(42.2, 178),
  ];
  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(scale);
    canvas.drawPath(Path()..addPolygon(_pts, true), Paint()..color = color);
  }

  @override
  bool shouldRepaint(_Logo old) => old.color != color;
}

class _PicturePainter extends CustomPainter {
  _PicturePainter(this.picture, this.scale);
  final ui.Picture picture;
  final double scale;
  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(scale);
    canvas.drawPicture(picture);
  }

  @override
  bool shouldRepaint(_PicturePainter old) => old.picture != picture;
}

String _pad2(int n) => n.toString().padLeft(2, '0');

/// La W del logo como trazo (F21-02): en coordenadas del Figma 360×450 × [k].
class _ArtW extends CustomPainter {
  const _ArtW(this.color, this.k, this.dy);
  final Color color;
  final double k;
  final double dy;

  @override
  void paint(Canvas canvas, Size size) {
    final p = Path()
      ..moveTo(230 * k, 250 * k + dy)
      ..relativeLineTo(48 * k, 176 * k)
      ..relativeLineTo(48 * k, -112 * k)
      ..relativeLineTo(48 * k, 112 * k)
      ..relativeLineTo(48 * k, -176 * k);
    canvas.drawPath(
      p,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 30 * k
        ..strokeJoin = StrokeJoin.miter
        ..strokeCap = StrokeCap.square,
    );
  }

  @override
  bool shouldRepaint(_ArtW old) => old.color != color || old.dy != dy;
}

/// Tamaño y cortes de un título que debe caber en N líneas (sin depender del árbol).
abstract final class FitTitleSize {
  static double fit(String text, TextStyle style, double maxWidth, int maxLines, double minSize) {
    var size = style.fontSize ?? 40;
    while (size > minSize &&
        lines(text, style.copyWith(fontSize: size), maxWidth).length > maxLines) {
      size -= 4;
    }
    return size;
  }

  /// Parte por palabras (nunca dentro de una palabra) para que cada línea quepa.
  static List<String> lines(String text, TextStyle style, double maxWidth) {
    double w(String s) {
      final tp = TextPainter(
        text: TextSpan(text: s, style: style),
        textDirection: TextDirection.ltr,
        textScaler: TextScaler.noScaling,
      )..layout();
      final r = tp.width;
      tp.dispose();
      return r;
    }

    final out = <String>[];
    var cur = '';
    for (final word in text.trim().split(RegExp(r'\s+'))) {
      final next = cur.isEmpty ? word : '$cur $word';
      if (cur.isNotEmpty && w(next) > maxWidth) {
        out.add(cur);
        cur = word;
      } else {
        cur = next;
      }
    }
    if (cur.isNotEmpty) out.add(cur);
    return out;
  }
}
