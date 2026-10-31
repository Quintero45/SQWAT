import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/l10n/labels.dart';
import '../../../core/widgets/sq_body.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../injuries/presentation/body_map.dart';
import '../domain/share_models.dart';

/// Fase 5 · Estilos F20 (posters 360×450 del Figma, exportados a 1080×1350).
///
/// Aprenderás: un único sistema de coordenadas (el del Figma) dentro de un
/// [FittedBox]. Los PNG "transparentes" no pintan fondo: [ShareImageService]
/// guarda el canal alfa y la imagen se puede pegar sobre una foto.
class StyleArt extends StatelessWidget {
  const StyleArt({
    required this.l,
    required this.style,
    required this.data,
    super.key,
    this.showWeight = true,
    this.ink = ShareInk.volt,
    this.calendarVolt = false,
  });

  final AppLocalizations l;
  final ShareStyle style;
  final StyleShareData data;
  final bool showWeight;
  final ShareInk ink;

  /// F20-09: calendario sobre Volt (si no, F20-08 sobre Ink).
  final bool calendarVolt;

  static const size = Size(1080, 1350);
  static const _w = 360.0;
  static const _h = 450.0;

  static const volt = Color(0xFFC6FF3D);
  static const inkC = Color(0xFF070B09);
  static const bone = Color(0xFFF2F5EF);
  static const t2 = Color(0xFFA9B5AC);
  static const mu = Color(0xFF6E7C72);
  static const s2 = Color(0xFF121D17);
  static const s3 = Color(0xFF1A2920);
  static const br = Color(0xFF24382C);
  static const moss = Color(0xFF0F4D30);
  static const red = Color(0xFFFF4D5E);
  static const amb = Color(0xFFFFB547);

  /// Tinta principal de los PNG transparentes.
  Color get _a => ink == ShareInk.volt ? volt : bone;

  Color? get background => style.transparent
      ? null
      : switch (style) {
          ShareStyle.bigStats => volt,
          ShareStyle.prCard => moss,
          ShareStyle.calendar => calendarVolt ? volt : inkC,
          _ => inkC,
        };

  @override
  Widget build(BuildContext context) {
    final bg = background;
    return Directionality(
      textDirection: TextDirection.ltr,
      child: SizedBox(
        width: size.width,
        height: size.height,
        child: FittedBox(
          child: SizedBox(
            width: _w,
            height: _h,
            child: ClipRect(
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  if (bg != null) Positioned.fill(child: ColoredBox(color: bg)),
                  ..._children(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  WorkoutShareData get w => data.workout;

  List<Widget> _children() => switch (style) {
    ShareStyle.minimal => _minimal(),
    ShareStyle.heatmap => _heatmap(),
    ShareStyle.bigStats => _bigStats(),
    ShareStyle.timeline => _timeline(),
    ShareStyle.prCard => _prCard(),
    ShareStyle.weekCard => _weekCard(),
    ShareStyle.calendar => _calendar(),
    ShareStyle.pngStat => _pngStat(),
    ShareStyle.pngMetrics => _pngMetrics(),
    ShareStyle.pngList => _pngList(),
    ShareStyle.pngMuscles => _pngMuscles(),
    ShareStyle.pngStreak => _pngStreak(),
    ShareStyle.pngAchievement => _pngAchievement(),
    ShareStyle.pngPrSeal => _pngPrSeal(),
    ShareStyle.pngWeek => _pngWeek(),
    ShareStyle.f22Reloj => _reloj(bone: false),
    ShareStyle.f22RelojBone => _reloj(bone: true),
    ShareStyle.f22FraseBajaHondo => _phrase(['BAJA', 'HONDO. SUBE', 'FUERTE.'], 130, 67, bone),
    ShareStyle.f22FraseNoSeNegocia => _phrase(['HOY NO', 'SE', 'NEGOCIA'], 150, 96, _v),
    ShareStyle.f22FraseSinExcusas => [
      ..._phrase(['SIN', 'EXCUSAS'], 200, 97, bone),
      _t(
        '${data.weekSessions} DE ${data.weekGoal} ENTRENOS ESTA SEMANA',
        24,
        330,
        12,
        _v,
        w: FontWeight.w800,
        ls: 2,
        maxW: 312, //
      ),
    ],
    ShareStyle.f22FraseConstancia => [
      ..._phrase(['LA', 'CONSTANCIA', 'GANA'], 120, 68, _v),
      _t('${data.streakWeeks}', 24, 330, 70, bone, disp: true, maxW: 72),
      _t('SEMANAS', 100, 312, 12, bone, w: FontWeight.w800, ls: 2),
      _t('DE RACHA', 100, 330, 12, bone, w: FontWeight.w800, ls: 2),
    ],
    ShareStyle.f22FraseUnaSerie => [
      ..._phrase(['UNA', 'SERIE', 'MÁS'], 120, 90, bone),
      _t(
        showWeight
            ? '${w.sets} SERIES · $_kilos ${l.shareVolume.toUpperCase()}'
            : '${w.sets} SERIES · ${w.minutes} MIN',
        24,
        320,
        12,
        _v,
        w: FontWeight.w800,
        ls: 1,
        maxW: 312, //
      ),
    ],
    ShareStyle.f22FrasePrQueda => [
      ..._phrase(['EL DOLOR', 'PASA, EL PR', 'QUEDA'], 110, 70, bone),
      ..._bestLift(),
    ],
    ShareStyle.f22FraseDropLow => _phrase(['DROP LOW.', 'STAND', 'TALL.'], 140, 80, _v),
    ShareStyle.f22FraseTimeToLift => [
      _t('TIME TO', 180, 170, 104, bone, disp: true, mid: true),
      _t('LIFT', 180, 265.68, 104, bone, disp: true, mid: true),
      _rect(120, 283.68, 120, 6, 3, _v),
      _t(
        '${w.minutes} MIN · ${w.sets} SETS',
        180,
        360,
        14,
        _v,
        w: FontWeight.w800,
        ls: 2,
        mid: true,
      ),
      ..._wLogo(306, 414),
    ],
    ShareStyle.f22FraseNoDaysOff => _phrase(['NO DAYS', 'OFF'], 190, 104, _v),
    ShareStyle.f22FrasePierna => _phrase(['PIERNA', 'CADA', 'SEMANA'], 130, 84, bone),
    ShareStyle.f22DiaPierna => _dayOf('PIERNA', 'Las escaleras de mañana son tu problema.', const {
      'cuadriceps', 'gemelo', 'gluteo', 'isquio', //
    }),
    ShareStyle.f22DiaPecho => _dayOf('PECHO', 'Empuja hoy, presume después.', const {
      'deltoide', 'pectoral', 'triceps', //
    }),
    ShareStyle.f22DiaEspalda => _dayOf('ESPALDA', 'Lo que no ves, también se entrena.', const {
      'biceps', 'dorsales', 'lumbar', 'trapecio', //
    }),
    ShareStyle.f22DiaHombro => _dayOf('HOMBRO', 'Hombros anchos, cabeza alta.', const {
      'deltoide', 'trapecio', //
    }),
    ShareStyle.f22DiaBrazo => _dayOf('BRAZO', 'Mangas cortas, series largas.', const {
      'antebrazo', 'biceps', 'triceps', //
    }),
    ShareStyle.f22MunecoMetricas => _muneco(),
    ShareStyle.f22SelloConstancia => _sello(),
    ShareStyle.f22RachaCompacta => _racha(),
    ShareStyle.f22PrGrande => _prBig(),
    ShareStyle.f22SemanaBarras => _weekBars(),
    ShareStyle.f22ListaEjercicios => _list22(),
    ShareStyle.f22MinimalCentrado => _minimal22(),
  };

  // ================= Fase 6 · F22 (24 PNG transparentes) =================
  /// Acento de los F22: Volt (o Bone si se eligió tinta Bone).
  Color get _v => _a;
  String get _vHex => ink == ShareInk.volt ? '#C6FF3D' : '#F2F5EF';

  /// W + "SQWAT" a la izquierda de la W (texto alineado al final en x-6).
  List<Widget> _wLogo(double x, double y, {Color c = bone, bool text = true}) => [
    Positioned(
      left: x - 2,
      top: y - 2,
      child: CustomPaint(size: const Size(28, 26), painter: _W22(c)),
    ),
    if (text) _t('SQWAT', x - 6, y + 16, 11, c, disp: true, end: true),
  ];

  List<Widget> _phrase(List<String> lines, double y0, double size, Color c) {
    final step = size * .92;
    final last = y0 + step * (lines.length - 1);
    return [
      for (final (i, s) in lines.indexed) _t(s, 24, y0 + step * i, size, c, disp: true, maxW: 320),
      _rect(24, last + 18, 90, 6, 3, _v),
      ..._wLogo(306, 414),
    ];
  }

  String get _clock {
    final h = w.minutes ~/ 60;
    final m = w.minutes % 60;
    return h > 0 ? '$h:${_two(m)}' : '$m MIN';
  }

  List<Widget> _reloj({required bool bone}) {
    final vc = bone ? StyleArt.bone : _v;
    final rows = [
      (l.stTime.toUpperCase(), _clock),
      if (showWeight)
        (bone ? l.stKilosMoved.toUpperCase() : l.shareVolume.toUpperCase(), _kilos)
      else
        (l.stSessions.toUpperCase(), '${w.lines.length}'),
      (l.shareSetsLabel, '${w.sets}'),
    ];
    return [
      for (final (i, (lab, v)) in rows.indexed) ...[
        _t(lab, 180, 110 + 104.0 * i, 11, StyleArt.bone, w: FontWeight.w800, ls: 3, mid: true),
        _t(v, 180, 166 + 104.0 * i, 58, vc, disp: true, mid: true, maxW: 320),
      ],
      ..._wLogo(184, 420, c: bone ? _v : StyleArt.bone),
    ];
  }

  /// Mejor levantamiento: el PR de la sesión o, si no hubo, la serie más pesada.
  (String, String)? get _lift {
    final p = w.pr;
    if (p != null) return (p.exercise, showWeight ? '${_kgNum(p.kg)} KG' : '${p.reps} REPS');
    if (w.lines.isEmpty) return null;
    final b = w.lines.reduce((a, c) => c.kg > a.kg ? c : a);
    return (b.name, showWeight ? '${_kgNum(b.kg)} KG' : '${b.reps} REPS');
  }

  List<Widget> _bestLift() {
    final x = _lift;
    if (x == null) return const [];
    return [
      _t(x.$2, 24, 350, 54, _v, disp: true, maxW: 130),
      _t(x.$1.toUpperCase(), 160, 350, 14, bone, w: FontWeight.w800, ls: 1.5, maxW: 176),
    ];
  }

  Widget _body22(double x, double y, double k, bool front, {Set<String> ids = const {}}) =>
      Positioned(
        left: x,
        top: y,
        child: SqBody(
          front: front,
          width: 200 * k,
          style: SqBodyStyle.line,
          extra: {for (final i in ids) i: _vHex},
        ),
      );

  List<Widget> _dayOf(String muscle, String sub, Set<String> ids) => [
    _t('HOY ES', 24, 80, 14, _v, w: FontWeight.w800, ls: 3),
    _t('DÍA DE', 24, 170, 64, bone, disp: true),
    _t(muscle, 24, 250, 84, _v, disp: true, maxW: 320),
    _rect(24, 268, 110, 6, 3, _v),
    _t(sub, 24, 304, 15, bone, w: FontWeight.w700, maxW: 312),
    _body22(262, 318, .24, true, ids: ids),
    _body22(302, 318, .24, false, ids: ids),
    _t('SQWAT', 24, 430, 14, bone, disp: true),
  ];

  /// Ids del SVG trabajados en la sesión (los músculos reales del entreno).
  Set<String> get _workedIds => {for (final (m, _) in data.muscles) ...?SqBodyAssets.regions[m]};

  List<Widget> _muneco() => [
    _body22(-4, 60, .75, true, ids: _workedIds),
    _body22(92, 60, .75, false, ids: _workedIds),
    for (final (i, (v, lab)) in [
      (_clock, l.stTime.toUpperCase()),
      _mainStat,
      ('${w.sets}', l.shareSetsLabel),
    ].indexed) ...[
      _t(v, 336, 120 + 96.0 * i, 40, _v, disp: true, end: true, maxW: 130),
      _t(lab, 336, 140 + 96.0 * i, 9, bone, w: FontWeight.w800, ls: 1.5, end: true),
    ],
    ..._wLogo(306, 420),
  ];

  List<Widget> _sello() => [
    Positioned(
      left: 50,
      top: 70,
      child: Container(
        width: 260,
        height: 260,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: bone, width: 3),
        ),
      ),
    ),
    Positioned(
      left: 64,
      top: 84,
      child: CustomPaint(size: const Size(232, 232), painter: _Dashed(bone, w: 1, dash: 3, gap: 5)),
    ),
    _t('SELLO DE CONSTANCIA', 180, 130, 11, bone, w: FontWeight.w800, ls: 2, mid: true),
    _t('${data.totalSessions}', 180, 226, 96, _v, disp: true, mid: true, maxW: 200),
    _t(l.stSessions.toUpperCase(), 180, 262, 16, bone, w: FontWeight.w800, ls: 3, mid: true),
    _t('★ ★ ★', 180, 296, 14, _v, w: FontWeight.w800, mid: true),
    ..._wLogo(184, 414),
  ];

  static const _letters = ['L', 'M', 'X', 'J', 'V', 'S', 'D'];

  List<Widget> _racha() {
    final g = data.twoWeeks.length == 14 ? data.twoWeeks : List.filled(14, false);
    return [
      _t('RACHA', 24, 80, 14, _v, w: FontWeight.w800, ls: 3),
      _t('${data.streakWeeks}', 24, 170, 110, _v, disp: true, maxW: 110),
      _t('SEMANAS SIN', 140, 140, 16, bone, w: FontWeight.w800, ls: 1.5),
      _t('FALLAR', 140, 162, 16, bone, w: FontWeight.w800, ls: 1.5),
      for (var i = 0; i < 14; i++) ...[
        Positioned(
          key: Key('racha-$i'),
          left: 24 + 46.0 * (i % 7),
          top: 210 + 46.0 * (i ~/ 7),
          child: Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: g[i] ? _v : null,
              borderRadius: BorderRadius.circular(9),
              border: Border.all(color: g[i] ? inkC : bone, width: 2),
            ),
          ),
        ),
        _t(
          _letters[i % 7],
          42 + 46.0 * (i % 7),
          233 + 46.0 * (i ~/ 7),
          12,
          g[i] ? inkC : bone,
          w: FontWeight.w800,
          mid: true,
        ),
      ],
      _t('LA CONSTANCIA GANA', 24, 350, 22, bone, disp: true),
      ..._wLogo(306, 414),
    ];
  }

  List<Widget> _prBig() {
    final p = w.pr;
    final name = (p?.exercise ?? _lift?.$1 ?? w.title).toUpperCase();
    final kg = p?.kg ?? (w.lines.isEmpty ? 0.0 : w.lines.map((e) => e.kg).reduce(math.max));
    final reps = p?.reps ?? 0;
    final before = p?.prevKg;
    return [
      _t('NUEVO PR', 24, 80, 14, _v, w: FontWeight.w800, ls: 3),
      _t(showWeight ? _kgNum(kg) : '$reps', 24, 230, 150, _v, disp: true, maxW: 230),
      _t(showWeight ? 'KG' : 'REPS', 260, 230, 48, bone, disp: true, maxW: 90),
      _rect(24, 250, 90, 6, 3, _v),
      _t(
        showWeight && before != null ? '$name · ANTES ${_kgNum(before)} KG' : name,
        24,
        290,
        13,
        bone,
        w: FontWeight.w800,
        ls: 1.5,
        maxW: 312, //
      ),
      _t('EL DOLOR PASA, EL PR QUEDA', 24, 340, 22, bone, disp: true),
      ..._wLogo(306, 414),
    ];
  }

  List<Widget> _weekBars() {
    final d = data.dailyKg.length == 7 ? data.dailyKg : List.filled(7, 0.0);
    final top = d.fold<double>(0, math.max);
    return [
      _t('MI SEMANA', 24, 80, 30, bone, disp: true),
      _t('S${data.weekNo}', 336, 80, 14, _v, w: FontWeight.w800, ls: 2, end: true),
      for (var i = 0; i < 7; i++) ...[
        if (d[i] > 0 && top > 0)
          _rect(34 + 44.0 * i, 300 - 150.4 * d[i] / top, 30, 150.4 * d[i] / top, 6, _v)
        else
          _rect(34 + 44.0 * i, 294, 30, 6, 3, null, border: bone, bw: 1.5),
        _t(_letters[i], 49 + 44.0 * i, 322, 12, bone, w: FontWeight.w800, mid: true),
      ],
      _t(_weekStat.$1, 24, 384, 44, _v, disp: true, maxW: 170),
      _t(_weekStat.$2, 24, 404, 9, bone, w: FontWeight.w800, ls: 1.5, maxW: 170),
      if (showWeight) ...[
        _t('${data.weekSessions}', 200, 384, 44, bone, disp: true),
        _t(l.stSessions.toUpperCase(), 200, 404, 9, bone, w: FontWeight.w800, ls: 1.5),
      ],
      ..._wLogo(306, 420),
    ];
  }

  List<Widget> _list22() => [
    _t(_title, 24, 70, 32, bone, disp: true, maxW: 312),
    _rect(24, 84, 80, 6, 3, _v),
    for (final (i, e) in w.lines.take(5).indexed) ...[
      _t(
        '${e.name} ${e.sets}×${e.reps}',
        24,
        136 + 48.0 * i,
        16,
        bone,
        w: FontWeight.w700,
        maxW: showWeight ? 220 : 312,
      ),
      if (showWeight) _t('${_kgNum(e.kg)} kg', 336, 136 + 48.0 * i, 24, _v, disp: true, end: true),
    ],
    _t('${_mainStat.$1} ${_mainStat.$2}', 24, 400, 13, _v, w: FontWeight.w800, ls: 1.5, maxW: 270),
    ..._wLogo(306, 414),
  ];

  List<Widget> _minimal22() => [
    _t(_mainStat.$1, 180, 180, 96, bone, disp: true, mid: true, maxW: 320),
    _t(_mainStat.$2, 180, 210, 12, _v, w: FontWeight.w800, ls: 3, mid: true),
    _rect(150, 228, 60, 6, 3, _v),
    _t('HOY NO SE NEGOCIA.', 180, 290, 22, bone, disp: true, mid: true),
    ..._wLogo(168, 370, c: _v, text: false),
  ];

  // ---------- textos comunes ----------
  String get _kilos => thousands(w.volumeKg);
  String get _weekKilos => thousands(data.weekKg);
  String get _time =>
      '${w.minutes ~/ 60 > 0 ? '${w.minutes ~/ 60}:' : ''}'
      '${(w.minutes % 60).toString().padLeft(w.minutes >= 60 ? 2 : 1, '0')}'
      '${w.minutes >= 60 ? '' : ' MIN'}';
  String get _dateShort => '${_two(w.date.day)}·${_two(w.date.month)}·${_two(w.date.year % 100)}';
  String get _dateLong =>
      '${_wd[w.date.weekday - 1]} ${w.date.day} ${_mo[w.date.month - 1]} · ${w.minutes} MIN';
  String get _title => w.title.toUpperCase();

  /// Dato principal del entreno: kilos (o series si "Mostrar peso" está apagado).
  (String, String) get _mainStat => showWeight
      ? (_kilos, l.shareVolume.toUpperCase())
      : ('${w.sets}', l.stSetsDone.toUpperCase());
  (String, String) get _weekStat => showWeight
      ? (_weekKilos, l.stKilosMoved.toUpperCase())
      : ('${data.weekSessions}', l.stSessionsWeek.toUpperCase());

  String _prValue(SharePr p) => showWeight ? _kgNum(p.kg) : '${p.reps}';

  // ---------- F20-01 ----------
  List<Widget> _minimal() {
    final fg = style.transparent ? bone : bone;
    final ac = style.transparent ? _a : volt;
    final words = _title.split(' ');
    final half = (words.length / 2).ceil();
    final lines = words.length < 2
        ? [_title]
        : [words.sublist(0, half).join(' '), words.sublist(half).join(' ')];
    return [
      _logo(24, 60, ac, 30),
      for (final (i, t) in lines.indexed)
        _t(t, 24, 170 + i * 64 * .95, 64, fg, disp: true, maxW: 312),
      _t(_dateLong, 24, 262, 13, ac, w: FontWeight.w800, ls: 2),
      _line(24, 300, 312, fg),
      for (final (i, (v, lab)) in [
        _mainStat,
        ('${w.sets}', l.stSets.toUpperCase()),
        ('${w.prCount}', l.stPrs.toUpperCase()),
      ].indexed) ...[
        _t(v, 24 + i * 118.0, 350, 40, fg, disp: true, maxW: 110),
        _t(lab, 24 + i * 118.0, 372, 9, ac, w: FontWeight.w800, ls: 1, maxW: 110),
      ],
      _t(l.stSlogan, 24, 420, 13, fg),
    ];
  }

  // ---------- F20-02 ----------
  List<Widget> _heatmap() {
    final ms = data.muscles.take(3).toList();
    return [
      _logo(24, 48, volt, 26),
      _t(l.stMuscleMap.toUpperCase(), 336, 48, 11, t2, w: FontWeight.w800, ls: 1.5, end: true),
      Positioned(
        left: 120 - 68 * .95,
        top: 70,
        child: _Silhouette(
          scale: .95,
          fill: const Color(0xFF3A2E10),
          stroke: br,
          heat: data.muscles,
        ),
      ),
      for (final (i, (m, v)) in ms.indexed) ...[
        _t(l.muscle(m).toUpperCase(), 220, 120 + i * 46.0, 14, bone, w: FontWeight.w800, maxW: 116),
        _rect(220, 128 + i * 46.0, 110 * v.clamp(.2, 1), 8, 4, i < 2 ? red : amb),
      ],
      _t(showWeight ? _kilos : '${w.sets}', 220, 330, 40, volt, disp: true, maxW: 116),
      _t(_mainStat.$2, 220, 350, 9, t2, w: FontWeight.w800, ls: 1),
      _t(
        '$_title · ${w.date.day} ${_mo[w.date.month - 1]}',
        24,
        430,
        11,
        t2,
        w: FontWeight.w800,
        ls: 1.5,
      ),
    ];
  }

  // ---------- F20-03 ----------
  List<Widget> _bigStats() {
    final pr = w.pr;
    final cells = [
      (_time, l.stTime.toUpperCase()),
      if (showWeight)
        ('$_kilos KG', l.shareVolume.toUpperCase())
      else
        ('${w.sets}', l.stSets.toUpperCase()),
      if (showWeight)
        ('${w.sets}', l.stSets.toUpperCase())
      else
        ('${w.prCount}', l.stPrs.toUpperCase()),
      if (pr != null)
        (showWeight ? '${_kgNum(pr.kg)} KG' : '${pr.reps} REPS', '${pr.exercise.toUpperCase()} PR')
      else
        ('${w.prCount}', l.stPrs.toUpperCase()),
    ];
    return [
      _logo(24, 48, inkC, 26),
      _t(_dateShort, 336, 48, 12, inkC, w: FontWeight.w800, end: true),
      for (final (i, (v, lab)) in cells.indexed) ...[
        _t(
          lab,
          24 + (i % 2) * 170.0,
          150 + (i ~/ 2) * 130.0,
          10,
          inkC,
          w: FontWeight.w800,
          ls: 1.5,
          maxW: 160,
        ),
        _t(
          v,
          24 + (i % 2) * 170.0,
          206 + (i ~/ 2) * 130.0,
          v.length < 6 ? 50 : 40,
          inkC,
          disp: true,
          maxW: 160,
        ),
      ],
      _line(24, 400, 312, inkC),
      _t(_title, 24, 428, 18, inkC, disp: true, maxW: 312),
    ];
  }

  // ---------- F20-04 ----------
  List<Widget> _timeline() {
    final lines = w.lines.take(5).toList();
    final prName = w.pr?.exercise;
    return [
      _logo(24, 48, volt, 26),
      _t(l.stSetLine.toUpperCase(), 336, 48, 11, t2, w: FontWeight.w800, ls: 1.5, end: true),
      _rect(43, 80, 2, 320, 0, br),
      for (final (i, ln) in lines.indexed) ...[
        Positioned(
          left: 36,
          top: 100 + i * 62.0 - 8,
          child: Container(
            width: 16,
            height: 16,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: ln.name == prName ? volt : s3,
              border: Border.all(color: volt, width: 2),
            ),
          ),
        ),
        _t(ln.name.toUpperCase(), 66, 100 + i * 62.0 + 6, 20, bone, disp: true, maxW: 190),
        _t('${ln.reps} REPS', 66, 100 + i * 62.0 + 26, 12, t2, w: FontWeight.w700),
        if (showWeight)
          _t(
            '${_kgNum(ln.kg)} kg',
            336,
            100 + i * 62.0 + 8,
            22,
            ln.name == prName ? volt : bone,
            disp: true,
            end: true,
          ),
      ],
      _t('${_mainStat.$1} ${_mainStat.$2}', 24, 430, 13, volt, w: FontWeight.w800, ls: 1),
    ];
  }

  // ---------- F20-05 ----------
  List<Widget> _prCard() {
    final pr = w.pr;
    return [
      _logo(24, 48, volt, 26),
      _rect(24, 90, 120, 30, 15, volt),
      _t(
        (pr == null ? l.stNoPr : l.stNewPr).toUpperCase(),
        84,
        110,
        13,
        inkC,
        w: FontWeight.w800,
        ls: 1.5,
        mid: true,
      ),
      _t((pr?.exercise ?? w.title).toUpperCase(), 24, 190, 48, bone, disp: true, maxW: 312),
      if (pr != null) ...[
        _t(_prValue(pr), 24, 300, 120, volt, disp: true),
        _t(
          showWeight ? 'KG' : 'REPS',
          24 + _prValue(pr).length * 56.0 + 14,
          300,
          40,
          bone,
          disp: true,
        ),
        _t(
          (showWeight ? l.stPrMeta(pr.reps, _kgNum(_e1rm(pr))) : l.stPrMetaNoKg(pr.reps))
              .toUpperCase(),
          24,
          340,
          12,
          bone,
          w: FontWeight.w800,
          ls: 1,
          maxW: 312,
        ),
      ] else
        _t(_mainStat.$1, 24, 300, 100, volt, disp: true),
      _rect(24, 370, 312, 40, 12, s2, border: br),
      _t(l.stPrCount(w.prCount), 40, 395, 12, t2, w: FontWeight.w700),
      _t(_dateShort, 320, 395, 16, volt, disp: true, end: true),
    ];
  }

  // ---------- F20-06 ----------
  List<Widget> _weekCard() {
    final mx = data.dailyKg.fold<double>(0, math.max);
    return [
      _logo(24, 48, volt, 26),
      _t(
        l.stWeekN(data.weekNo).toUpperCase(),
        336,
        48,
        11,
        t2,
        w: FontWeight.w800,
        ls: 1.5,
        end: true,
      ),
      _t(l.stMyWeek.toUpperCase(), 24, 110, 48, bone, disp: true),
      for (var i = 0; i < 7; i++) ...[
        () {
          final v = data.dailyKg.length > i ? data.dailyKg[i] : 0.0;
          final h = mx <= 0 || v <= 0 ? 0.0 : 170 * v / mx;
          return _rect(
            34 + i * 44.0,
            h > 0 ? 320 - h : 316,
            30,
            h > 0 ? h : 4,
            6,
            h > 0 ? volt : s3,
          );
        }(),
        _t('LMXJVSD'[i], 34 + i * 44.0 + 15, 342, 12, t2, w: FontWeight.w800, mid: true),
      ],
      _t(_weekStat.$1, 24, 400, 44, volt, disp: true, maxW: 170),
      _t(_weekStat.$2, 24, 422, 9, bone, w: FontWeight.w800, ls: 1.5),
      _t('${data.weekSessions}', 200, 400, 44, bone, disp: true),
      _t(l.stSessions.toUpperCase(), 200, 422, 9, bone, w: FontWeight.w800, ls: 1.5),
      _t('${data.streakDays}', 270, 400, 44, bone, disp: true),
      _t(l.stStreakDays.toUpperCase(), 270, 422, 9, bone, w: FontWeight.w800, ls: 1.5),
    ];
  }

  // ---------- F20-08 / F20-09 ----------
  /// Contraste (decisión de Miller): NUNCA días verdes sobre fondo verde. Sobre
  /// Volt los días cumplidos son Ink con número Volt; los no cumplidos, solo borde.
  List<Widget> _calendar() {
    final onVolt = calendarVolt;
    final tc = onVolt ? inkC : bone;
    final lab = onVolt ? inkC : volt;
    final first = data.month;
    final days = DateUtils.getDaysInMonth(first.year, first.month);
    final offset = first.weekday - 1;
    return [
      _logo(24, 48, lab, 26),
      _t(
        '${_moLong[first.month - 1]} ${first.year}',
        336,
        48,
        11,
        tc,
        w: FontWeight.w800,
        ls: 1.5,
        end: true,
      ),
      _t('${data.streakDays}', 24, 140, 90, lab, disp: true),
      _t(
        l.stStreakBig1.toUpperCase(),
        24 + '${data.streakDays}'.length * 42.0 + 20,
        120,
        14,
        tc,
        w: FontWeight.w800,
        ls: 1.5,
      ),
      _t(
        l.stStreakBig2.toUpperCase(),
        24 + '${data.streakDays}'.length * 42.0 + 20,
        140,
        14,
        tc,
        w: FontWeight.w800,
        ls: 1.5,
      ),
      for (var k = 0; k < 7; k++)
        _t('LMXJVSD'[k], 42 + k * 46.0, 180, 11, tc, w: FontWeight.w800, mid: true),
      for (var d = 0; d < days; d++)
        () {
          final c = (d + offset) % 7;
          final row = (d + offset) ~/ 7;
          final on = data.monthDays.contains(d + 1);
          final x = 24 + c * 46.0;
          final y = 192 + row * 42.0;
          final fill = on ? (onVolt ? inkC : volt) : (onVolt ? null : s3);
          final txt = on ? (onVolt ? volt : inkC) : (onVolt ? inkC.withValues(alpha: .55) : mu);
          return Positioned(
            left: x,
            top: y,
            child: Container(
              key: Key('cal-${d + 1}'),
              width: 36,
              height: 36,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: fill,
                borderRadius: BorderRadius.circular(9),
                border: onVolt && !on
                    ? Border.all(color: inkC.withValues(alpha: .3), width: 1.5)
                    : null,
              ),
              child: Text(
                '${d + 1}',
                textScaler: TextScaler.noScaling,
                style: _bodyS(13, txt, FontWeight.w800),
              ),
            ),
          );
        }(),
    ];
  }

  // ---------- F20-10 ----------
  List<Widget> _pngStat() => [
    Positioned(
      left: 24,
      top: 40,
      child: CustomPaint(size: const Size(40, 36), painter: _Wm(_a, 1.2)),
    ),
    _t(_dateShort, 336, 64, 12, bone, w: FontWeight.w800, end: true),
    _t(_weekStat.$1, 180, 270, 104, _a, disp: true, mid: true, maxW: 330),
    _t(
      showWeight ? l.stThisWeek.toUpperCase() : l.stSessionsWeek.toUpperCase(),
      180,
      306,
      13,
      bone,
      w: FontWeight.w800,
      ls: 2,
      mid: true,
    ),
    _t('SQWAT', 180, 420, 22, bone, disp: true, mid: true),
  ];

  // ---------- F20-11 ----------
  List<Widget> _pngMetrics() {
    final pr = w.pr;
    final cells = [
      (_time, l.stTime.toUpperCase()),
      ('${w.sets}', l.stSets.toUpperCase()),
      if (pr != null && showWeight)
        ('${_kgNum(pr.kg)} KG', 'PR')
      else if (showWeight)
        (_kilos, 'KG')
      else
        ('${w.prCount}', l.stPrs.toUpperCase()),
    ];
    return [
      _logo(24, 48, bone, 26),
      _t(_title, 24, 330, 30, bone, disp: true, maxW: 312),
      _line(24, 345, 312, bone),
      for (final (i, (v, lab)) in cells.indexed) ...[
        _t(v, 24 + i * 110.0, 396, 36, _a, disp: true, maxW: 104),
        _t(lab, 24 + i * 110.0, 420, 10, bone, w: FontWeight.w800, ls: 1.5),
      ],
    ];
  }

  // ---------- F20-12 ----------
  List<Widget> _pngList() => [
    _logo(24, 48, _a, 26),
    _t(
      '${_mainStat.$1} ${_mainStat.$2}',
      336,
      48,
      10,
      bone,
      w: FontWeight.w800,
      ls: 1,
      end: true,
      maxW: 200,
    ),
    for (final (i, ln) in w.lines.take(5).indexed) ...[
      _t(
        '${ln.name.toUpperCase()} ×${ln.reps}',
        24,
        120 + i * 58.0,
        24,
        bone,
        disp: true,
        maxW: showWeight ? 220 : 312,
      ),
      if (showWeight) _t('${_kgNum(ln.kg)} KG', 336, 120 + i * 58.0, 26, _a, disp: true, end: true),
      _line(24, 120 + i * 58.0 + 14, 312, bone.withValues(alpha: .35), h: 1),
    ],
  ];

  // ---------- F20-13 ----------
  List<Widget> _pngMuscles() {
    final ms = data.muscles;
    final main = ms.isEmpty ? _title : l.muscle(ms.first.$1).toUpperCase();
    final second = ms.length < 2 ? null : '+ ${l.muscle(ms[1].$1).toUpperCase()}';
    return [
      Positioned(
        left: 110 - 68 * .95,
        top: 70,
        child: _Silhouette(
          scale: .95,
          fill: null,
          stroke: bone,
          heat: ms,
          heatColor: _a,
          solidHeat: true,
        ),
      ),
      _logo(210, 60, bone, 22),
      _t(l.stWorked.toUpperCase(), 210, 180, 11, bone, w: FontWeight.w800, ls: 2),
      _t(main, 210, 220, 40, _a, disp: true, maxW: 140),
      if (second != null) _t(second, 210, 252, 26, bone, disp: true, maxW: 140),
      _t(_mainStat.$1, 210, 380, 34, _a, disp: true, maxW: 140),
      _t(_mainStat.$2, 210, 400, 9, bone, w: FontWeight.w800, ls: 1),
    ];
  }

  // ---------- F20-14 ----------
  List<Widget> _pngStreak() {
    final first = data.month;
    final days = math.min(28, DateUtils.getDaysInMonth(first.year, first.month));
    final n = '${data.streakDays}';
    return [
      _logo(24, 48, _a, 26),
      _t(n, 24, 140, 90, _a, disp: true),
      _t(
        l.stStreakBig1.toUpperCase(),
        24 + n.length * 42.0 + 20,
        118,
        14,
        bone,
        w: FontWeight.w800,
        ls: 1.5,
      ),
      _t(
        l.stStreakBig2.toUpperCase(),
        24 + n.length * 42.0 + 20,
        138,
        14,
        bone,
        w: FontWeight.w800,
        ls: 1.5,
      ),
      for (var d = 0; d < days; d++)
        () {
          final on = data.monthDays.contains(d + 1);
          return Positioned(
            left: 36 + (d % 7) * 42.0,
            top: 200 + (d ~/ 7) * 42.0,
            child: Container(
              width: 32,
              height: 32,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: on ? _a : null,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: on ? inkC : bone, width: 2),
              ),
              child: Text(
                '${d + 1}',
                textScaler: TextScaler.noScaling,
                style: _bodyS(12, on ? inkC : bone, FontWeight.w800),
              ),
            ),
          );
        }(),
    ];
  }

  // ---------- F20-15 ----------
  List<Widget> _pngAchievement() {
    final title = (data.achievement ?? l.stNoAch).toUpperCase();
    final big = showWeight ? (w.pr == null ? '${w.sets}' : _kgNum(w.pr!.kg)) : '${w.sets}';
    return [
      Positioned(
        left: 180 - 81,
        top: 170 - 81,
        child: Container(
          width: 162,
          height: 162,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: _a, width: 6),
          ),
        ),
      ),
      Positioned(
        left: 180 - 62,
        top: 170 - 62,
        child: Container(
          width: 124,
          height: 124,
          decoration: BoxDecoration(shape: BoxShape.circle, color: _a),
        ),
      ),
      _t(big, 180, 194, 58, inkC, disp: true, mid: true, maxW: 110),
      Positioned.fill(child: CustomPaint(painter: _Ribbons(bone))),
      _t(l.stAchUnlocked.toUpperCase(), 180, 350, 12, _a, w: FontWeight.w800, ls: 2, mid: true),
      _t(title, 180, 392, 34, bone, disp: true, mid: true, maxW: 330),
      _t('SQWAT', 180, 428, 18, bone, disp: true, mid: true),
    ];
  }

  // ---------- F20-16 ----------
  List<Widget> _pngPrSeal() {
    final pr = w.pr;
    return [
      Positioned(
        left: 40,
        top: 75,
        child: Container(
          width: 280,
          height: 280,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: _a, width: 4),
          ),
        ),
      ),
      Positioned(
        left: 56,
        top: 91,
        child: CustomPaint(size: const Size(248, 248), painter: _Dashed(_a)),
      ),
      _t(
        (pr == null ? l.stNoPr : l.stPrSeal).toUpperCase(),
        180,
        130,
        14,
        _a,
        w: FontWeight.w800,
        ls: 2,
        mid: true,
      ),
      _t(
        pr == null ? _mainStat.$1 : _prValue(pr),
        180,
        240,
        96,
        _a,
        disp: true,
        mid: true,
        maxW: 230,
      ),
      _t(
        pr == null
            ? _mainStat.$2
            : (showWeight ? l.stKgOf(pr.exercise) : l.stRepsOf(pr.exercise)).toUpperCase(),
        180,
        276,
        16,
        bone,
        w: FontWeight.w800,
        ls: 1.5,
        mid: true,
        maxW: 230,
      ),
      _t('SQWAT · $_dateShort', 180, 316, 11, bone, w: FontWeight.w800, ls: 1.5, mid: true),
    ];
  }

  // ---------- F20-17 ----------
  List<Widget> _pngWeek() {
    final goal = math.max(1, data.weekGoal);
    final frac = (data.weekSessions / goal).clamp(0.0, 1.0);
    return [
      _logo(24, 48, bone, 26),
      _t(l.stWeekN(data.weekNo).toUpperCase(), 24, 300, 13, _a, w: FontWeight.w800, ls: 2),
      _rect(24, 316, 312, 22, 11, null, border: bone, bw: 2),
      if (frac > 0) _rect(28, 320, 304 * frac, 14, 7, _a),
      _t(
        l.stOfGoal(data.weekSessions, goal).toUpperCase(),
        336,
        360,
        11,
        bone,
        w: FontWeight.w800,
        ls: 1,
        end: true,
      ),
      for (final (i, (v, lab)) in [
        _weekStat,
        ('${data.weekSessions}', l.stSessions.toUpperCase()),
        ('${data.streakDays}', l.stStreakDays.toUpperCase()),
      ].indexed) ...[
        _t(v, 24 + i * 120.0, 410, 32, _a, disp: true, maxW: 114),
        _t(lab, 24 + i * 120.0, 430, 9, bone, w: FontWeight.w800, ls: 1.5, maxW: 114),
      ],
    ];
  }

  // ---------- primitivas ----------
  static Widget _logo(double x, double y, Color c, double size) =>
      _t('SQWAT', x, y, size, c, disp: true);

  static Widget _line(double x, double y, double w, Color c, {double h = 2}) => Positioned(
    left: x,
    top: y - h / 2,
    child: SizedBox(
      width: w,
      height: h,
      child: ColoredBox(color: c),
    ),
  );

  static Widget _rect(
    double x,
    double y,
    double w,
    double h,
    double r,
    Color? fill, {
    Color? border,
    double bw = 1,
  }) => Positioned(
    left: x,
    top: y,
    child: Container(
      width: w,
      height: h,
      decoration: BoxDecoration(
        color: fill,
        borderRadius: BorderRadius.circular(r),
        border: border == null ? null : Border.all(color: border, width: bw),
      ),
    ),
  );

  static TextStyle _bodyS(double size, Color c, FontWeight w, {double ls = 0}) => TextStyle(
    fontFamily: 'Manrope',
    fontSize: size,
    fontWeight: w,
    letterSpacing: ls,
    height: 1.2,
    color: c,
  );

  /// Texto por su LÍNEA BASE (x,y del SVG). [end] = alineado a la derecha en x;
  /// [mid] = centrado en x.
  static Widget _t(
    String text,
    double x,
    double y,
    double size,
    Color c, {
    bool disp = false,
    FontWeight w = FontWeight.w500,
    double ls = 0,
    bool end = false,
    bool mid = false,
    double? maxW,
  }) {
    final style = disp
        ? TextStyle(
            fontFamily: 'BarlowCondensed',
            fontSize: size,
            fontWeight: FontWeight.w900,
            fontStyle: FontStyle.italic,
            height: 1,
            letterSpacing: ls,
            color: c,
          )
        : _bodyS(size, c, w, ls: ls);
    Widget t = Text(
      text,
      style: style,
      maxLines: 1,
      softWrap: false,
      textScaler: TextScaler.noScaling,
    );
    if (maxW != null) {
      t = ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxW),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          alignment: end ? Alignment.centerRight : (mid ? Alignment.center : Alignment.centerLeft),
          child: t,
        ),
      );
    }
    final b = Baseline(baseline: y, baselineType: TextBaseline.alphabetic, child: t);
    if (mid) {
      return Positioned(
        left: x - 200,
        width: 400,
        top: 0,
        child: Center(child: b),
      );
    }
    if (end) return Positioned(right: _w - x, top: 0, child: b);
    return Positioned(left: x, top: 0, child: b);
  }
}

double _e1rm(SharePr p) => p.reps <= 1 ? p.kg : p.kg * (1 + p.reps / 30);

String _two(int n) => n.toString().padLeft(2, '0');
String _kgNum(double kg) =>
    kg == kg.roundToDouble() ? kg.toStringAsFixed(0) : kg.toStringAsFixed(1).replaceAll('.', ',');

/// 31900 → "31.900" (separador de miles español).
String thousands(double v) {
  final s = v.round().toString();
  final b = StringBuffer();
  for (var i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) b.write('.');
    b.write(s[i]);
  }
  return b.toString();
}

const _wd = ['LUN', 'MAR', 'MIÉ', 'JUE', 'VIE', 'SÁB', 'DOM'];
const _mo = ['ENE', 'FEB', 'MAR', 'ABR', 'MAY', 'JUN', 'JUL', 'AGO', 'SEP', 'OCT', 'NOV', 'DIC'];
const _moLong = [
  'ENERO', 'FEBRERO', 'MARZO', 'ABRIL', 'MAYO', 'JUNIO', //
  'JULIO', 'AGOSTO', 'SEPTIEMBRE', 'OCTUBRE', 'NOVIEMBRE', 'DICIEMBRE',
];

/// Músculo → punto aproximado sobre la silueta (coordenadas de [BodyGeometry]).
const _muscleSpots = <String, List<Offset>>{
  'pecho': [Offset(-13, 62), Offset(13, 62)],
  'hombros': [Offset(-36, 52), Offset(36, 52)],
  'biceps': [Offset(-38, 78), Offset(38, 78)],
  'triceps': [Offset(-38, 84), Offset(38, 84)],
  'abdomen': [Offset(0, 100)],
  'dorsales': [Offset(-22, 82), Offset(22, 82)],
  'trapecio': [Offset(0, 44)],
  'lumbar': [Offset(0, 118)],
  'gluteos': [Offset(-14, 146), Offset(14, 146)],
  'cuadriceps': [Offset(-14, 190), Offset(14, 190)],
  'isquios': [Offset(-14, 205), Offset(14, 205)],
  'aductores': [Offset(-5, 180), Offset(5, 180)],
  'pantorrillas': [Offset(-14, 265), Offset(14, 265)],
};

/// Silueta de [BodyGeometry] sin tema (el arte se pinta fuera del árbol).
class _Silhouette extends StatelessWidget {
  const _Silhouette({
    required this.scale,
    required this.fill,
    required this.stroke,
    required this.heat,
    this.heatColor,
    this.solidHeat = false,
  });

  final double scale;
  final Color? fill;
  final Color stroke;
  final List<(String, double)> heat;
  final Color? heatColor;
  final bool solidHeat;

  @override
  Widget build(BuildContext context) => CustomPaint(
    size: Size(136 * scale, BodyGeometry.height * scale),
    painter: _SilPainter(scale, fill, stroke, heat, heatColor, solidHeat),
  );
}

class _SilPainter extends CustomPainter {
  _SilPainter(this.k, this.fill, this.stroke, this.heat, this.heatColor, this.solid);
  final double k;
  final Color? fill;
  final Color stroke;
  final List<(String, double)> heat;
  final Color? heatColor;
  final bool solid;

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final body = Path();
    for (final (x, y, w, h, r) in BodyGeometry.parts) {
      body.addRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(cx + x * k, y * k, w * k, h * k),
          Radius.circular(r * k),
        ),
      );
    }
    body.addOval(Rect.fromCircle(center: Offset(cx, 16 * k), radius: 14 * k));
    if (fill != null) canvas.drawPath(body, Paint()..color = fill!);
    canvas.drawPath(
      body,
      Paint()
        ..color = stroke
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );
    for (final (i, (m, v)) in heat.indexed) {
      final c = heatColor ?? (i < 2 ? StyleArt.red : StyleArt.amb);
      for (final o in _muscleSpots[m] ?? const <Offset>[]) {
        canvas.drawCircle(
          Offset(cx + o.dx * k, o.dy * k),
          (solid ? 12 : 20) * k * (.6 + .4 * v),
          Paint()..color = c.withValues(alpha: solid ? .9 : .55),
        );
      }
    }
  }

  @override
  bool shouldRepaint(_SilPainter o) => o.heat != heat || o.stroke != stroke || o.fill != fill;
}

/// W del logo como trazo (F20-10).
class _Wm extends CustomPainter {
  _Wm(this.c, this.s);
  final Color c;
  final double s;
  @override
  void paint(Canvas canvas, Size size) {
    final p = Path()
      ..moveTo(0, 0)
      ..relativeLineTo(8 * s, 30 * s)
      ..relativeLineTo(8 * s, -20 * s)
      ..relativeLineTo(8 * s, 20 * s)
      ..relativeLineTo(8 * s, -30 * s);
    canvas.drawPath(
      p,
      Paint()
        ..color = c
        ..style = PaintingStyle.stroke
        ..strokeWidth = 5 * s
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(_Wm o) => o.c != c;
}

/// Cintas de la medalla (F20-15).
class _Ribbons extends CustomPainter {
  _Ribbons(this.c);
  final Color c;
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = c;
    canvas
      ..drawPath(
        Path()
          ..moveTo(140, 240)
          ..relativeLineTo(-20, 60)
          ..relativeLineTo(30, -14)
          ..relativeLineTo(14, 26)
          ..relativeLineTo(16, -64)
          ..close(),
        paint,
      )
      ..drawPath(
        Path()
          ..moveTo(220, 240)
          ..relativeLineTo(20, 60)
          ..relativeLineTo(-30, -14)
          ..relativeLineTo(-14, 26)
          ..relativeLineTo(-16, -64)
          ..close(),
        paint,
      );
  }

  @override
  bool shouldRepaint(_Ribbons o) => o.c != c;
}

/// Círculo punteado interior del sello PR (F20-16).
class _Dashed extends CustomPainter {
  _Dashed(this.c, {this.w = 1.5, this.dash = 4, this.gap = 6});
  final Color c;
  final double w, dash, gap;
  @override
  void paint(Canvas canvas, Size size) {
    final r = size.width / 2;
    final center = Offset(r, r);
    final paint = Paint()
      ..color = c
      ..style = PaintingStyle.stroke
      ..strokeWidth = w;
    final n = (2 * math.pi * r / (dash + gap)).floor();
    for (var i = 0; i < n; i++) {
      final a = i * 2 * math.pi / n;
      canvas.drawArc(Rect.fromCircle(center: center, radius: r), a, dash / r, false, paint);
    }
  }

  @override
  bool shouldRepaint(_Dashed o) => o.c != c;
}

/// W del logo F22: `l6 22 l6-14 l6 14 l6-22`, trazo 4, inglete (desde x+2, y+2).
class _W22 extends CustomPainter {
  _W22(this.c);
  final Color c;
  @override
  void paint(Canvas canvas, Size size) {
    final p = Path()
      ..moveTo(2, 2)
      ..relativeLineTo(6, 22)
      ..relativeLineTo(6, -14)
      ..relativeLineTo(6, 14)
      ..relativeLineTo(6, -22);
    canvas.drawPath(
      p,
      Paint()
        ..color = c
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4
        ..strokeJoin = StrokeJoin.miter
        ..strokeCap = StrokeCap.square,
    );
  }

  @override
  bool shouldRepaint(_W22 o) => o.c != c;
}
