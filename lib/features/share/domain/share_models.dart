import 'dart:ui' as ui;

/// Plantillas de arte (F14-10…15).
enum ShareTemplate {
  poster,
  stats,
  minimal,
  achievement,
  streak;

  static ShareTemplate fromCode(String c) =>
      values.firstWhere((t) => t.name == c, orElse: () => ShareTemplate.poster);

  /// Fondo natural de cada arte en el Figma.
  ShareBg get naturalBg => switch (this) {
    ShareTemplate.stats || ShareTemplate.streak => ShareBg.ink,
    _ => ShareBg.volt,
  };
}

/// Formatos de exportación: post 4:5 (1080×1350) e historia 9:16 (1080×1920).
enum ShareFormat {
  post(1080, 1350, 'post4x5'),
  story(1080, 1920, 'story9x16');

  const ShareFormat(this.width, this.height, this.code);
  final double width;
  final double height;
  final String code;

  ui.Size get size => ui.Size(width, height);

  static ShareFormat fromCode(String c) =>
      values.firstWhere((f) => f.code == c, orElse: () => ShareFormat.post);
}

enum ShareBg { volt, ink }

/// Opciones por imagen (F14-02). Decisión de Miller: el peso se muestra por defecto.
class ShareOptions {
  const ShareOptions({this.showWeight = true, this.prBadge = true, this.bg = ShareBg.volt});
  final bool showWeight;
  final bool prBadge;
  final ShareBg bg;

  ShareOptions copyWith({bool? showWeight, bool? prBadge, ShareBg? bg}) => ShareOptions(
    showWeight: showWeight ?? this.showWeight,
    prBadge: prBadge ?? this.prBadge,
    bg: bg ?? this.bg,
  );
}

/// Una línea de ejercicio del arte "Datos": mejor serie de la sesión.
class ShareLine {
  const ShareLine(this.name, this.kg, this.reps, {this.sets = 1});
  final String name;
  final double kg;
  final int reps;

  /// Series de trabajo de ese ejercicio en la sesión (F22-23: "Sentadilla 5×5").
  final int sets;
}

/// Récord destacado del póster ("PR · SENTADILLA 125 KG × 5").
class SharePr {
  const SharePr(this.exercise, this.kg, this.reps, {this.prevKg});
  final String exercise;
  final double kg;
  final int reps;

  /// Mejor peso anterior en ese ejercicio (F22-21: "ANTES 125 KG"), si había.
  final double? prevKg;
}

/// Datos de una sesión terminada, ya resueltos (el arte no lee la BD).
class WorkoutShareData {
  const WorkoutShareData({
    required this.sessionId,
    required this.title,
    required this.date,
    required this.minutes,
    required this.volumeKg,
    required this.sets,
    required this.prCount,
    required this.lines,
    this.pr,
  });
  final String sessionId;
  final String title;
  final DateTime date;
  final int minutes;
  final double volumeKg;
  final int sets;
  final int prCount;
  final List<ShareLine> lines;
  final SharePr? pr;
}

/// Logro desbloqueado (F14-14). [icon] = SVG ya convertido a imagen vectorial.
class AchievementShareData {
  const AchievementShareData({
    required this.id,
    required this.title,
    required this.description,
    required this.iconName,
    this.unlockedAt,
  });
  final String id;
  final String title;
  final String description;
  final String iconName;

  /// Fecha de desbloqueo (F21-02: arriba a la derecha, dd·mm·aa).
  final DateTime? unlockedAt;

  /// Número del medallón si el título empieza por uno ("10 RÉCORDS" → "10"); si no, icono.
  String? get badgeNumber => RegExp(r'^\d+').firstMatch(title.trim())?.group(0);
}

/// Racha (F14-15): días actuales, récord, semana ISO y las 21 últimas casillas.
class StreakShareData {
  const StreakShareData({
    required this.days,
    required this.record,
    required this.week,
    required this.grid,
  });
  final int days;
  final int record;
  final int week;

  /// 21 casillas (3 semanas, lunes a domingo): true = día cumplido.
  final List<bool> grid;
}

/// Fase 5 · Estilos F20. [transparent] = PNG sin fondo (para pegar sobre una foto).
enum ShareStyle {
  minimal(transparent: true), // F20-01 (también existe con fondo en el carrusel)
  heatmap(), // F20-02
  bigStats(), // F20-03
  timeline(), // F20-04
  prCard(), // F20-05
  weekCard(), // F20-06
  calendar(), // F20-08 / F20-09 (fondo Ink o Volt)
  pngStat(transparent: true), // F20-10
  pngMetrics(transparent: true), // F20-11
  pngList(transparent: true), // F20-12
  pngMuscles(transparent: true), // F20-13
  pngStreak(transparent: true), // F20-14
  pngAchievement(transparent: true), // F20-15
  pngPrSeal(transparent: true), // F20-16
  pngWeek(transparent: true), // F20-17
  f22Reloj(transparent: true), // F22-01
  f22RelojBone(transparent: true), // F22-02
  f22FraseBajaHondo(transparent: true), // F22-03
  f22FraseNoSeNegocia(transparent: true), // F22-04
  f22FraseSinExcusas(transparent: true), // F22-05
  f22FraseConstancia(transparent: true), // F22-06
  f22FraseUnaSerie(transparent: true), // F22-07
  f22FrasePrQueda(transparent: true), // F22-08
  f22FraseDropLow(transparent: true), // F22-09
  f22FraseTimeToLift(transparent: true), // F22-10
  f22FraseNoDaysOff(transparent: true), // F22-11
  f22FrasePierna(transparent: true), // F22-12
  f22DiaPierna(transparent: true), // F22-13
  f22DiaPecho(transparent: true), // F22-14
  f22DiaEspalda(transparent: true), // F22-15
  f22DiaHombro(transparent: true), // F22-16
  f22DiaBrazo(transparent: true), // F22-17
  f22MunecoMetricas(transparent: true), // F22-18
  f22SelloConstancia(transparent: true), // F22-19
  f22RachaCompacta(transparent: true), // F22-20
  f22PrGrande(transparent: true), // F22-21
  f22SemanaBarras(transparent: true), // F22-22
  f22ListaEjercicios(transparent: true), // F22-23
  f22MinimalCentrado(transparent: true); // F22-24

  const ShareStyle({this.transparent = false});
  final bool transparent;

  static const transparentSet = [
    pngStat,
    pngMetrics,
    pngList,
    pngMuscles,
    pngStreak,
    pngAchievement,
    pngPrSeal,
    pngWeek,
    minimal,
    f22Reloj,
    f22RelojBone,
    f22FraseBajaHondo,
    f22FraseNoSeNegocia,
    f22FraseSinExcusas,
    f22FraseConstancia,
    f22FraseUnaSerie,
    f22FrasePrQueda,
    f22FraseDropLow,
    f22FraseTimeToLift,
    f22FraseNoDaysOff,
    f22FrasePierna,
    f22DiaPierna,
    f22DiaPecho,
    f22DiaEspalda,
    f22DiaHombro,
    f22DiaBrazo,
    f22MunecoMetricas,
    f22SelloConstancia,
    f22RachaCompacta,
    f22PrGrande,
    f22SemanaBarras,
    f22ListaEjercicios,
    f22MinimalCentrado,
  ];
  static const solidSet = [bigStats, heatmap, timeline, prCard, weekCard, calendar];

  static ShareStyle fromCode(String c) =>
      values.firstWhere((s) => s.name == c, orElse: () => ShareStyle.pngStat);
}

/// Color de tinta de los PNG transparentes: Volt o Bone.
enum ShareInk { volt, bone }

/// Todo lo que necesitan los estilos F20, ya resuelto.
class StyleShareData {
  const StyleShareData({
    required this.workout,
    required this.weekNo,
    required this.weekKg,
    required this.weekSessions,
    required this.weekGoal,
    required this.dailyKg,
    required this.streakDays,
    required this.month,
    required this.monthDays,
    required this.muscles,
    this.achievement,
    this.streakWeeks = 0,
    this.totalSessions = 0,
    this.twoWeeks = const [],
  });

  final WorkoutShareData workout;
  final int weekNo;
  final double weekKg;
  final int weekSessions;
  final int weekGoal;

  /// Kilos por día de esta semana (lunes…domingo).
  final List<double> dailyKg;
  final int streakDays;

  /// Primer día del mes del entreno y días cumplidos (1…31) de ese mes.
  final DateTime month;
  final Set<int> monthDays;

  /// Músculos trabajados (clave de músculo, 0..1 relativo al mayor), de más a menos.
  final List<(String, double)> muscles;

  /// Último logro desbloqueado (título), si hay.
  final String? achievement;

  /// Fase 6 (F22-06/20): semanas seguidas cumpliendo la meta semanal.
  final int streakWeeks;

  /// F22-19: entrenos terminados en total.
  final int totalSessions;

  /// F22-20: 14 casillas (semana pasada y esta, lunes a domingo): true = entrenó.
  final List<bool> twoWeeks;
}
