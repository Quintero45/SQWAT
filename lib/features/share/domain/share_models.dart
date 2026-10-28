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
  const ShareLine(this.name, this.kg, this.reps);
  final String name;
  final double kg;
  final int reps;
}

/// Récord destacado del póster ("PR · SENTADILLA 125 KG × 5").
class SharePr {
  const SharePr(this.exercise, this.kg, this.reps);
  final String exercise;
  final double kg;
  final int reps;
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
  });
  final String id;
  final String title;
  final String description;
  final String iconName;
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
