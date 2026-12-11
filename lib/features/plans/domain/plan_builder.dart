import 'dart:convert';

import '../../injuries/domain/injury_rules.dart';
import 'plan_models.dart';

/// Fase 7C · Generador de planes adaptados (función pura, sin BD).
///
/// Aprenderás: el plan ya no es una lista fija de ejercicios. Cada día es una
/// lista de **huecos** (patrón de movimiento + papel) y el generador elige, de
/// la biblioteca completa, el mejor ejercicio para cada hueco según objetivo,
/// nivel, equipo y molestias. Es determinista: misma entrada → mismo plan.

/// Equipo disponible del usuario (`user_profile.equipment_profile`).
abstract final class EquipmentProfiles {
  static const gym = 'gym';
  static const mancuernas = 'mancuernas';
  static const casa = 'casa';
  static const all = [gym, mancuernas, casa];

  /// Equipo permitido por perfil. `gym` = todo.
  static const _allowed = {
    casa: {'peso_corporal', 'banda', 'barra_fija'},
    mancuernas: {'peso_corporal', 'banda', 'barra_fija', 'mancuerna', 'banco', 'kettlebell'},
  };

  /// ¿Se puede hacer [equipment] con el perfil [profile]? La etiqueta `cardio`
  /// es neutra (saltar la cuerda = peso corporal + cardio); sola, implica aparato.
  static bool allows(String profile, List<String> equipment) {
    final allowed = _allowed[profile];
    if (allowed == null) return true;
    final real = equipment.where((e) => e != 'cardio').toList();
    if (real.isEmpty) return equipment.isEmpty;
    return real.every(allowed.contains);
  }
}

/// Lo que el generador necesita saber de cada ejercicio.
class ExerciseMeta {
  const ExerciseMeta({
    required this.id,
    required this.pattern,
    this.rank = 3,
    this.level = 'intermedio',
    this.difficulty = 2,
    this.type = 'compuesto',
    this.logType = 'peso_reps',
    this.equipment = const [],
    this.primaries = const [],
  });

  final String id;
  final String pattern;

  /// 1 = básico · 2 = variante habitual · 3 = accesorio.
  final int rank;

  /// principiante · intermedio · avanzado
  final String level;
  final int difficulty;

  /// compuesto · aislado
  final String type;

  /// peso_reps · reps · tiempo
  final String logType;
  final List<String> equipment;
  final List<String> primaries;

  bool get timed => logType == 'tiempo';
}

/// Papel del hueco dentro del día: decide series, repeticiones y descanso.
enum SlotRole { main, accessory, isolation, cardio }

/// Un hueco: patrón + papel; [fallbacks] se prueban si el patrón no tiene candidatos.
class Slot {
  const Slot(this.pattern, this.role, [this.fallbacks = const []]);
  final String pattern;
  final SlotRole role;
  final List<String> fallbacks;
}

/// Plantilla de un día (clave estable para el ARB: `full_a`, `upper_b`…).
class DayTemplate {
  const DayTemplate(this.key, this.slots);
  final String key;
  final List<Slot> slots;
}

const _m = SlotRole.main;
const _a = SlotRole.accessory;
const _i = SlotRole.isolation;

/// Plantillas de día (propuesta 7C §1.3, revisadas contra la biblioteca real).
abstract final class DayTemplates {
  static const fullA = DayTemplate('full_a', [
    Slot('sentadilla', _m, ['unilateral']),
    Slot('empuje_h', _m),
    Slot('tiron_h', _a, ['tiron_v']),
    Slot('lateral', _i, ['deltoide_post']),
    Slot('core', _i),
  ]);
  static const fullB = DayTemplate('full_b', [
    Slot('bisagra', _m, ['gluteo', 'curl_femoral']),
    Slot('empuje_v', _m, ['lateral', 'empuje_h']),
    Slot('tiron_v', _a, ['tiron_h']),
    Slot('unilateral', _a, ['sentadilla', 'gluteo']),
    Slot('core', _i),
  ]);
  static const fullC = DayTemplate('full_c', [
    Slot('unilateral', _m, ['sentadilla']),
    Slot('empuje_h', _a),
    Slot('tiron_h', _a, ['tiron_v']),
    Slot('curl_femoral', _i, ['gluteo', 'bisagra']),
    Slot('biceps', _i),
    Slot('triceps', _i),
  ]);
  static const upperA = DayTemplate('upper_a', [
    Slot('empuje_h', _m),
    Slot('tiron_h', _m, ['tiron_v']),
    Slot('empuje_v', _a, ['lateral']),
    Slot('tiron_v', _a, ['tiron_h']),
    Slot('biceps', _i),
    Slot('triceps', _i),
  ]);
  static const lowerA = DayTemplate('lower_a', [
    Slot('sentadilla', _m, ['unilateral']),
    Slot('bisagra', _a, ['gluteo']),
    Slot('unilateral', _a, ['sentadilla', 'gluteo']),
    Slot('curl_femoral', _i, ['gluteo']),
    Slot('gemelo', _i),
    Slot('core', _i),
  ]);
  static const upperB = DayTemplate('upper_b', [
    Slot('empuje_v', _m, ['empuje_h']),
    Slot('tiron_v', _m, ['tiron_h']),
    Slot('empuje_h', _a),
    Slot('tiron_h', _a),
    Slot('deltoide_post', _i, ['lateral']),
    Slot('biceps', _i),
  ]);
  static const lowerB = DayTemplate('lower_b', [
    Slot('bisagra', _m, ['gluteo', 'sentadilla']),
    Slot('sentadilla', _a, ['unilateral']),
    Slot('gluteo', _a),
    Slot('ext_cuadriceps', _i, ['unilateral']),
    Slot('gemelo', _i),
    Slot('core', _i),
  ]);
  static const push = DayTemplate('push', [
    Slot('empuje_h', _m),
    Slot('empuje_v', _a, ['empuje_h']),
    Slot('aperturas', _i, ['empuje_h']),
    Slot('lateral', _i),
    Slot('triceps', _i),
  ]);
  static const pull = DayTemplate('pull', [
    Slot('tiron_v', _m, ['tiron_h']),
    Slot('tiron_h', _a),
    Slot('deltoide_post', _i, ['lateral']),
    Slot('biceps', _i),
    Slot('core', _i),
  ]);
  static const legs = DayTemplate('legs', [
    Slot('sentadilla', _m, ['unilateral']),
    Slot('bisagra', _a, ['gluteo']),
    Slot('unilateral', _a, ['gluteo']),
    Slot('curl_femoral', _i, ['gluteo']),
    Slot('gemelo', _i),
  ]);
}

/// Reparto de la semana según los días (2–6).
class SplitPlan {
  const SplitPlan(this.key, this.days, this.weekdays);
  final String key;
  final List<DayTemplate> days;
  final List<int> weekdays;

  static SplitPlan forDays(int days) => switch (days.clamp(2, 6)) {
    2 => const SplitPlan('full', [DayTemplates.fullA, DayTemplates.fullB], [1, 4]),
    3 => const SplitPlan(
      'full',
      [DayTemplates.fullA, DayTemplates.fullB, DayTemplates.fullC],
      [1, 3, 5],
    ),
    4 => const SplitPlan(
      'upper_lower',
      [DayTemplates.upperA, DayTemplates.lowerA, DayTemplates.upperB, DayTemplates.lowerB],
      [1, 2, 4, 5],
    ),
    5 => const SplitPlan(
      'upper_lower_full',
      [
        DayTemplates.upperA,
        DayTemplates.lowerA,
        DayTemplates.upperB,
        DayTemplates.lowerB,
        DayTemplates.fullA,
      ],
      [1, 2, 3, 5, 6],
    ),
    _ => const SplitPlan(
      'ppl',
      [
        DayTemplates.push,
        DayTemplates.pull,
        DayTemplates.legs,
        DayTemplates.push,
        DayTemplates.pull,
        DayTemplates.legs,
      ],
      [1, 2, 3, 4, 5, 6],
    ),
  };
}

/// Entrada del generador.
class PlanRequest {
  const PlanRequest({
    this.goal = 'constancia',
    this.level = 'principiante',
    this.daysPerWeek = 3,
    this.equipment = EquipmentProfiles.gym,
    this.injuries = const [],
  });

  factory PlanRequest.fromJson(String raw) {
    final m = jsonDecode(raw) as Map<String, dynamic>;
    return PlanRequest(
      goal: m['goal'] as String? ?? 'constancia',
      level: m['level'] as String? ?? 'principiante',
      daysPerWeek: m['days'] as int? ?? 3,
      equipment: m['equipment'] as String? ?? EquipmentProfiles.gym,
      injuries: [
        for (final i in (m['injuries'] as List<dynamic>? ?? const []).cast<Map<String, dynamic>>())
          InjuryMark(
            zone: i['zone'] as String,
            severity: i['severity'] as String? ?? 'leve',
            chronic: i['chronic'] as bool? ?? true,
          ),
      ],
    );
  }

  /// fuerza · musculo · constancia · grasa
  final String goal;

  /// principiante · intermedio · avanzado
  final String level;
  final int daysPerWeek;
  final String equipment;
  final List<InjuryMark> injuries;

  int get days => daysPerWeek.clamp(2, 6);

  PlanRequest copyWith({
    String? goal,
    String? level,
    int? daysPerWeek,
    String? equipment,
    List<InjuryMark>? injuries,
  }) => PlanRequest(
    goal: goal ?? this.goal,
    level: level ?? this.level,
    daysPerWeek: daysPerWeek ?? this.daysPerWeek,
    equipment: equipment ?? this.equipment,
    injuries: injuries ?? this.injuries,
  );

  String toJson() => jsonEncode({
    'v': 1,
    'goal': goal,
    'level': level,
    'days': days,
    'equipment': equipment,
    'injuries': [
      for (final i in injuries) {'zone': i.zone, 'severity': i.severity, 'chronic': i.chronic},
    ],
  });
}

/// Un hueco ya resuelto.
class PlanEntry {
  const PlanEntry({
    required this.slot,
    required this.pattern,
    required this.exerciseId,
    required this.sets,
    required this.reps,
    required this.restSec,
    this.relaxed = false,
  });

  final Slot slot;

  /// Patrón realmente usado (puede ser un `fallback` del hueco).
  final String pattern;
  final String exerciseId;
  final int sets;

  /// Repeticiones, o segundos si el ejercicio es por tiempo.
  final int reps;
  final int restSec;

  /// true = hubo que subir de nivel o aceptar carga media por falta de opciones.
  final bool relaxed;

  PlanItem toItem() => PlanItem(exerciseId, sets, reps, restSec);

  PlanEntry withExercise(String id, {required int sets, required int reps, required int restSec}) =>
      PlanEntry(
        slot: slot,
        pattern: pattern,
        exerciseId: id,
        sets: sets,
        reps: reps,
        restSec: restSec,
      );
}

class GeneratedDay {
  const GeneratedDay({required this.key, required this.weekday, required this.entries});

  /// Clave del día (`full_a`, `push_2`…). Se traduce con el ARB.
  final String key;
  final int weekday;
  final List<PlanEntry> entries;

  GeneratedDay copyWith(List<PlanEntry> entries) =>
      GeneratedDay(key: key, weekday: weekday, entries: entries);

  /// Duración estimada en minutos (redondeada a 5): trabajo ~50 s por serie + descanso +
  /// 75 s de cambio entre ejercicios; el cardio dura lo que dice (segundos).
  int get estimatedMinutes {
    var sec = 0;
    for (final e in entries) {
      sec += e.slot.role == SlotRole.cardio ? e.reps : e.sets * (50 + e.restSec) + 75;
    }
    return ((sec / 60 / 5).round() * 5).clamp(5, 180);
  }
}

/// Aviso para el usuario (equipo o lesiones que limitan el plan).
enum PlanWarningKind {
  /// Faltaban ejercicios de tu nivel: se usó uno del nivel siguiente.
  levelRaised,

  /// El patrón no tenía candidatos y se usó otro parecido.
  patternSwapped,

  /// Ningún ejercicio encaja: el hueco se quitó.
  slotDropped,
}

class PlanWarning {
  const PlanWarning(this.kind, this.pattern);
  final PlanWarningKind kind;
  final String pattern;

  @override
  bool operator ==(Object other) =>
      other is PlanWarning && other.kind == kind && other.pattern == pattern;

  @override
  int get hashCode => Object.hash(kind, pattern);
}

class GeneratedPlan {
  const GeneratedPlan({
    required this.request,
    required this.split,
    required this.days,
    required this.warnings,
  });

  final PlanRequest request;
  final String split;
  final List<GeneratedDay> days;
  final List<PlanWarning> warnings;

  Set<String> get exerciseIds => {
    for (final d in days)
      for (final e in d.entries) e.exerciseId,
  };

  /// weekday → (clave del día, ejercicios).
  Map<int, (String, List<PlanItem>)> get schedule => {
    for (final d in days) d.weekday: (d.key, [for (final e in d.entries) e.toItem()]),
  };

  GeneratedPlan replaceDay(int index, GeneratedDay day) => GeneratedPlan(
    request: request,
    split: split,
    days: [for (final (i, d) in days.indexed) i == index ? day : d],
    warnings: warnings,
  );
}

/// Series × repeticiones × descanso según objetivo y papel (propuesta 7C §1.2.7).
({int sets, int reps, int rest}) prescription(
  String goal,
  String level,
  SlotRole role,
  ExerciseMeta e,
) {
  var (sets, reps, rest) = switch ((goal, role)) {
    (_, SlotRole.cardio) => (1, level == 'principiante' ? 600 : 900, 0),
    ('fuerza', SlotRole.main) => (4, 5, 180),
    ('fuerza', SlotRole.accessory) => (3, 8, 120),
    ('fuerza', _) => (3, 10, 75),
    ('musculo', SlotRole.main) => (4, 8, 120),
    ('musculo', SlotRole.accessory) => (3, 10, 90),
    ('musculo', _) => (3, 12, 60),
    (_, SlotRole.main) => (3, 10, 90),
    (_, SlotRole.accessory) => (3, 12, 60),
    _ => (2, 15, 45),
  };
  if (level == 'principiante' && sets > 3) sets = 3;
  // Por tiempo: `reps` son segundos (convención del registro de series).
  if (e.timed && role != SlotRole.cardio) reps = level == 'principiante' ? 30 : 45;
  return (sets: sets, reps: reps, rest: rest);
}

const _levels = ['principiante', 'intermedio', 'avanzado'];

/// El generador. Se crea con la biblioteca (ya filtrada a ejercicios con patrón).
class PlanBuilder {
  PlanBuilder(List<ExerciseMeta> library)
    : _lib = [...library]..sort((a, b) => a.id.compareTo(b.id)),
      _byId = {for (final e in library) e.id: e};

  final List<ExerciseMeta> _lib;
  final Map<String, ExerciseMeta> _byId;

  ExerciseMeta? meta(String id) => _byId[id];

  /// Cuántos ejercicios de la biblioteca se pueden hacer con el perfil [profile].
  int countFor(String profile) =>
      _lib.where((e) => EquipmentProfiles.allows(profile, e.equipment)).length;

  /// Candidatos de [pattern] con su puntuación (mayor primero). [stage] relaja
  /// las reglas: 0 = estricto · 1 = un nivel más · 2 = acepta carga media en
  /// lesión moderada. El equipo y la carga alta en una zona moderada/fuerte NUNCA
  /// se relajan; en leve solo restan puntos.
  List<(ExerciseMeta, int)> candidates(
    PlanRequest r,
    String pattern,
    SlotRole role, {
    int stage = 0,
    Set<String> usedToday = const {},
    Set<String> usedInPlan = const {},
  }) {
    final userLevel = _levels.indexOf(r.level).clamp(0, 2);
    final maxLevel = stage >= 1 ? (userLevel == 0 ? 1 : 2) : userLevel;
    final out = <(ExerciseMeta, int)>[];
    for (final e in _lib) {
      if (e.pattern != pattern || usedToday.contains(e.id)) continue;
      if (!EquipmentProfiles.allows(r.equipment, e.equipment)) continue;
      final lv = _levels.indexOf(e.level).clamp(0, 2);
      if (lv > maxLevel) continue;
      // Por tiempo solo en core/cardio (un "press por tiempo" no tiene sentido).
      if (e.timed && pattern != 'core' && pattern != 'cardio') continue;
      var score = (4 - e.rank) * 2;
      var excluded = false;
      for (final m in r.injuries) {
        final load = loadOn(e.id, m.zone, primaryMuscles: e.primaries);
        if (load == ZoneLoad.high) {
          // Leve = solo avisamos (como `needsSwap`), pero el generador lo evita.
          if (m.severity == 'leve') {
            score -= 15;
          } else {
            excluded = true;
          }
        } else if (load == ZoneLoad.mid) {
          switch (m.severity) {
            case 'fuerte':
              excluded = true;
            case 'moderada':
              if (stage < 2) excluded = true;
              score -= 4;
            default:
              score -= 2;
          }
        }
      }
      if (excluded) continue;
      final compound = e.type == 'compuesto';
      final barbell = e.equipment.contains('barra');
      final machine = e.equipment.contains('maquina') || e.equipment.contains('polea');
      if (role == SlotRole.main && compound) score += 2;
      if (role == SlotRole.main && r.goal == 'fuerza' && barbell) score += 3;
      if (role == SlotRole.isolation && machine && r.goal != 'fuerza') score += 1;
      if (role == SlotRole.isolation && !compound) score += 1;
      if (lv == userLevel) score += 1;
      if (lv > userLevel) score -= 3;
      // Muy por debajo de tu nivel (sentadilla sin peso para un avanzado): resta.
      if (lv < userLevel) score -= (userLevel - lv) * 2;
      // Con equipo, mejor carga externa que banda o peso corporal (no en core/cardio).
      if (pattern != 'core' && pattern != 'cardio') score += _loadBonus(r.equipment, e.equipment);
      if (usedInPlan.contains(e.id)) score -= 6;
      out.add((e, score));
    }
    out.sort((a, b) {
      final s = b.$2.compareTo(a.$2);
      if (s != 0) return s;
      final rk = a.$1.rank.compareTo(b.$1.rank);
      return rk != 0 ? rk : a.$1.id.compareTo(b.$1.id);
    });
    return out;
  }

  static int _loadBonus(String profile, List<String> eq) {
    if (profile == EquipmentProfiles.casa) return 0;
    const heavy = {'barra', 'mancuerna', 'maquina', 'polea', 'kettlebell'};
    if (eq.any(heavy.contains)) return 2;
    if (eq.contains('banda')) return profile == EquipmentProfiles.gym ? -2 : 0;
    return 0;
  }

  /// Resuelve un hueco: patrón propio y luego sus `fallbacks`, relajando por etapas.
  (ExerciseMeta, String, bool)? _resolve(
    PlanRequest r,
    Slot slot,
    Set<String> usedToday,
    Set<String> usedInPlan,
  ) {
    for (final pattern in [slot.pattern, ...slot.fallbacks]) {
      for (var stage = 0; stage <= 2; stage++) {
        final c = candidates(
          r,
          pattern,
          slot.role,
          stage: stage,
          usedToday: usedToday,
          usedInPlan: usedInPlan,
        );
        if (c.isNotEmpty) return (c.first.$1, pattern, stage > 0);
      }
    }
    return null;
  }

  GeneratedPlan build(PlanRequest r) {
    final split = SplitPlan.forDays(r.days);
    final usedInPlan = <String>{};
    final warnings = <PlanWarning>{};
    final seen = <String, int>{};
    final days = <GeneratedDay>[];
    final cardio = r.goal == 'grasa' || r.goal == 'constancia';
    for (final (i, t) in split.days.indexed) {
      final n = seen[t.key] = (seen[t.key] ?? 0) + 1;
      final usedToday = <String>{};
      final entries = <PlanEntry>[];
      final slots = [...t.slots, if (cardio) const Slot('cardio', SlotRole.cardio)];
      for (final slot in slots) {
        final hit = _resolve(r, slot, usedToday, usedInPlan);
        if (hit == null) {
          warnings.add(PlanWarning(PlanWarningKind.slotDropped, slot.pattern));
          continue;
        }
        final (e, pattern, relaxed) = hit;
        if (pattern != slot.pattern) {
          warnings.add(PlanWarning(PlanWarningKind.patternSwapped, slot.pattern));
        }
        if (relaxed && _levels.indexOf(e.level) > _levels.indexOf(r.level)) {
          warnings.add(PlanWarning(PlanWarningKind.levelRaised, pattern));
        }
        usedToday.add(e.id);
        usedInPlan.add(e.id);
        final p = prescription(r.goal, r.level, slot.role, e);
        entries.add(
          PlanEntry(
            slot: slot,
            pattern: pattern,
            exerciseId: e.id,
            sets: p.sets,
            reps: p.reps,
            restSec: p.rest,
            relaxed: relaxed,
          ),
        );
      }
      days.add(
        GeneratedDay(
          key: n == 1 ? t.key : '${t.key}_$n',
          weekday: split.weekdays[i],
          entries: entries,
        ),
      );
    }
    return GeneratedPlan(request: r, split: split.key, days: days, warnings: warnings.toList());
  }

  /// Hasta [max] alternativas para el ejercicio [entry] del día [dayIndex]:
  /// mismo patrón y mismas reglas, sin repetir lo que ya hay ese día.
  List<String> alternatives(GeneratedPlan plan, int dayIndex, PlanEntry entry, {int max = 3}) {
    final today = {for (final e in plan.days[dayIndex].entries) e.exerciseId};
    final inPlan = plan.exerciseIds;
    for (var stage = 0; stage <= 2; stage++) {
      final c = candidates(
        plan.request,
        entry.pattern,
        entry.slot.role,
        stage: stage,
        usedToday: today,
        usedInPlan: inPlan,
      );
      if (c.isNotEmpty) return [for (final x in c.take(max)) x.$1.id];
    }
    return const [];
  }

  /// Cambia el ejercicio de [entryIndex] del día [dayIndex] (series según el nuevo).
  GeneratedPlan swap(GeneratedPlan plan, int dayIndex, int entryIndex, String exerciseId) {
    final e = _byId[exerciseId];
    if (e == null) return plan;
    final day = plan.days[dayIndex];
    final old = day.entries[entryIndex];
    final p = prescription(plan.request.goal, plan.request.level, old.slot.role, e);
    final entries = [...day.entries];
    entries[entryIndex] = old.withExercise(exerciseId, sets: p.sets, reps: p.reps, restSec: p.rest);
    return plan.replaceDay(dayIndex, day.copyWith(entries));
  }
}
