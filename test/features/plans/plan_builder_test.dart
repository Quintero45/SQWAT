import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/features/injuries/domain/injury_rules.dart';
import 'package:sqwat/features/plans/domain/plan_builder.dart';

import '../../helpers/plan_library.dart';

/// Fase 7C: el generador elige de la biblioteca completa respetando equipo,
/// nivel y molestias, cubre los patrones de cada día y es determinista.
void main() {
  final lib = seedLibrary();
  final builder = PlanBuilder(lib);
  final byId = {for (final e in lib) e.id: e};
  const levels = ['principiante', 'intermedio', 'avanzado'];
  const goals = ['fuerza', 'musculo', 'constancia', 'grasa'];

  Iterable<PlanRequest> allRequests() sync* {
    for (final g in goals) {
      for (final l in levels) {
        for (var d = 2; d <= 6; d++) {
          for (final eq in EquipmentProfiles.all) {
            yield PlanRequest(goal: g, level: l, daysPerWeek: d, equipment: eq);
          }
        }
      }
    }
  }

  test('toda la biblioteca tiene patrón y rango válidos', () {
    expect(lib, hasLength(375));
    for (final e in lib) {
      expect(e.rank, inInclusiveRange(1, 3), reason: e.id);
      expect(levels, contains(e.level), reason: e.id);
    }
  });

  test('perfil de equipo: casa y mancuernas nunca reciben máquinas ni barra', () {
    expect(EquipmentProfiles.allows('casa', ['peso_corporal', 'cardio']), isTrue);
    expect(EquipmentProfiles.allows('casa', ['cardio']), isFalse); // cinta, bici…
    expect(EquipmentProfiles.allows('casa', ['banda']), isTrue);
    expect(EquipmentProfiles.allows('casa', ['mancuerna']), isFalse);
    expect(EquipmentProfiles.allows('mancuernas', ['mancuerna', 'banco']), isTrue);
    expect(EquipmentProfiles.allows('mancuernas', ['barra', 'banco']), isFalse);
    expect(EquipmentProfiles.allows('gym', ['maquina']), isTrue);
    for (final r in allRequests()) {
      final plan = builder.build(r);
      for (final id in plan.exerciseIds) {
        expect(
          EquipmentProfiles.allows(r.equipment, byId[id]!.equipment),
          isTrue,
          reason: '${r.toJson()} → $id',
        );
      }
    }
  });

  test('nivel: nunca más de un nivel por encima y solo marcado como relajado', () {
    for (final r in allRequests()) {
      final plan = builder.build(r);
      final user = levels.indexOf(r.level);
      for (final d in plan.days) {
        for (final e in d.entries) {
          final lv = levels.indexOf(byId[e.exerciseId]!.level);
          expect(lv, lessThanOrEqualTo(user + 1), reason: '${r.toJson()} ${e.exerciseId}');
          if (lv > user) expect(e.relaxed, isTrue, reason: e.exerciseId);
        }
      }
    }
    // En el gimnasio un principiante tiene opciones de sobra: nada relajado.
    final gym = builder.build(const PlanRequest(daysPerWeek: 4));
    expect(gym.days.expand((d) => d.entries).where((e) => e.relaxed), isEmpty);
    expect(gym.warnings, isEmpty);
  });

  test('cobertura: en el gimnasio cada hueco usa su patrón y no hay huecos vacíos', () {
    for (final r in allRequests().where((r) => r.equipment == 'gym')) {
      final plan = builder.build(r);
      expect(plan.days, hasLength(r.days), reason: r.toJson());
      expect(
        plan.warnings.where((w) => w.kind == PlanWarningKind.slotDropped),
        isEmpty,
        reason: r.toJson(),
      );
      for (final d in plan.days) {
        expect(d.entries.length, greaterThanOrEqualTo(5), reason: '${r.toJson()} ${d.key}');
        expect(
          d.entries.map((e) => e.exerciseId).toSet(),
          hasLength(d.entries.length),
          reason: 'sin repetir en el día ${d.key}',
        );
        for (final e in d.entries) {
          expect(byId[e.exerciseId]!.pattern, e.pattern);
        }
      }
    }
  });

  test('cobertura semanal: piernas, empuje y tirón en todo perfil de equipo', () {
    for (final r in allRequests()) {
      final patterns = builder.build(r).days.expand((d) => d.entries).map((e) => e.pattern).toSet();
      expect(
        patterns.intersection({'sentadilla', 'unilateral', 'bisagra', 'gluteo'}),
        isNotEmpty,
        reason: r.toJson(),
      );
      expect(patterns.intersection({'empuje_h', 'empuje_v'}), isNotEmpty, reason: r.toJson());
      expect(patterns.intersection({'tiron_h', 'tiron_v'}), isNotEmpty, reason: r.toJson());
    }
  });

  test('reparto por días y cardio en grasa/constancia', () {
    expect(builder.build(const PlanRequest(daysPerWeek: 2)).days.map((d) => d.weekday), [1, 4]);
    expect(builder.build(const PlanRequest(daysPerWeek: 4)).split, 'upper_lower');
    final ppl = builder.build(
      const PlanRequest(goal: 'musculo', level: 'avanzado', daysPerWeek: 6),
    );
    expect(ppl.days.map((d) => d.key), ['push', 'pull', 'legs', 'push_2', 'pull_2', 'legs_2']);
    // El segundo día de empuje varía respecto al primero.
    expect(
      ppl.days[3].entries.map((e) => e.exerciseId),
      isNot(orderedEquals(ppl.days[0].entries.map((e) => e.exerciseId))),
    );
    final grasa = builder.build(const PlanRequest(goal: 'grasa'));
    expect(grasa.days.every((d) => d.entries.last.pattern == 'cardio'), isTrue);
    final fuerza = builder.build(const PlanRequest(goal: 'fuerza', level: 'avanzado'));
    expect(fuerza.days.expand((d) => d.entries).any((e) => e.pattern == 'cardio'), isFalse);
    final main = fuerza.days.first.entries.first;
    expect((main.sets, main.reps, main.restSec), (4, 5, 180));
  });

  test('lesiones: moderada/fuerte nunca reciben carga alta; fuerte tampoco media', () {
    for (final zone in ['rodilla_d', 'hombro_i', 'lumbar', 'muneca_d', 'codo_i', 'tobillo_d']) {
      for (final sev in ['moderada', 'fuerte']) {
        for (final eq in EquipmentProfiles.all) {
          final r = PlanRequest(
            goal: 'musculo',
            level: 'intermedio',
            daysPerWeek: 4,
            equipment: eq,
            injuries: [InjuryMark(zone: zone, severity: sev)],
          );
          for (final id in builder.build(r).exerciseIds) {
            final load = loadOn(id, zone, primaryMuscles: byId[id]!.primaries);
            expect(load, isNot(ZoneLoad.high), reason: '$zone $sev $eq $id');
            if (sev == 'fuerte') expect(load, ZoneLoad.none, reason: '$zone $sev $eq $id');
          }
        }
      }
    }
    // Rodilla fuerte en el gimnasio: sin sentadilla trasera ni zancadas.
    final knee = builder.build(
      const PlanRequest(
        daysPerWeek: 4,
        injuries: [InjuryMark(zone: 'rodilla_d', severity: 'fuerte')],
      ),
    );
    expect(knee.exerciseIds, isNot(contains('squat_back')));
    expect(knee.exerciseIds, isNot(contains('lunge_db')));
  });

  test('lesión leve solo resta puntos: el plan evita la carga alta si hay alternativa', () {
    const r = PlanRequest(
      goal: 'musculo',
      level: 'intermedio',
      daysPerWeek: 4,
      injuries: [InjuryMark(zone: 'hombro_d')],
    );
    final plan = builder.build(r);
    for (final e in plan.days.expand((d) => d.entries)) {
      if (loadOn(e.exerciseId, 'hombro') != ZoneLoad.high) continue;
      // Solo si TODO el patrón carga el hombro (p. ej. press vertical).
      final soft = lib.where(
        (x) =>
            x.pattern == e.pattern &&
            loadOn(x.id, 'hombro') != ZoneLoad.high &&
            levels.indexOf(x.level) <= 1,
      );
      expect(soft, isEmpty, reason: '${e.exerciseId}: había alternativa ${soft.map((x) => x.id)}');
    }
    // El press de banca (carga media) gana a fondos (carga alta) en empuje.
    expect(plan.exerciseIds, isNot(contains('dips')));
  });

  test('perfil escaso (casa + rodilla fuerte) relaja e informa', () {
    final plan = builder.build(
      const PlanRequest(
        goal: 'musculo',
        daysPerWeek: 4,
        equipment: 'casa',
        injuries: [InjuryMark(zone: 'rodilla_d', severity: 'fuerte')],
      ),
    );
    expect(plan.warnings, isNotEmpty);
    expect(plan.days, hasLength(4));
    expect(plan.days.every((d) => d.entries.length >= 3), isTrue);
  });

  test('determinista: misma entrada → mismo plan; JSON ida y vuelta', () {
    for (final r in allRequests().take(40)) {
      final a = builder.build(r).schedule.toString();
      final b = PlanBuilder(lib.reversed.toList()).build(PlanRequest.fromJson(r.toJson()));
      expect(b.schedule.toString(), a);
    }
    const r = PlanRequest(
      injuries: [InjuryMark(zone: 'lumbar', severity: 'moderada')],
    );
    final back = PlanRequest.fromJson(r.toJson());
    expect((back.injuries.single.zone, back.injuries.single.severity), ('lumbar', 'moderada'));
  });

  test('alternativas y cambio: mismo patrón, sin repetir el día, series recalculadas', () {
    final plan = builder.build(
      const PlanRequest(goal: 'musculo', level: 'intermedio', daysPerWeek: 4),
    );
    final entry = plan.days.first.entries.first;
    final alts = builder.alternatives(plan, 0, entry);
    expect(alts, hasLength(3));
    final today = plan.days.first.entries.map((e) => e.exerciseId).toSet();
    for (final a in alts) {
      expect(byId[a]!.pattern, entry.pattern);
      expect(today, isNot(contains(a)));
    }
    final swapped = builder.swap(plan, 0, 0, alts.first);
    expect(swapped.days.first.entries.first.exerciseId, alts.first);
    expect(
      swapped.days[1].entries.map((e) => e.exerciseId),
      plan.days[1].entries.map((e) => e.exerciseId),
    );
  });
}
