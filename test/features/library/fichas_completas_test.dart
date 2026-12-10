import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/core/utils/normalize.dart';
import 'package:sqwat/features/injuries/domain/injury_rules.dart';
import 'package:sqwat/features/library/data/exercise_illustrations.g.dart';

/// Ninguno de los 375 ejercicios (364 + 11 de banda de la Fase 7C) queda sin ficha completa ni ilustración:
/// los 60 originales también llevan `suits`, `adjust`, `cautions` y `variants`,
/// y solo los ejercicios realmente estáticos (o de gesto cíclico/mínimo) usan 1 fotograma.
void main() {
  final raw =
      jsonDecode(File('assets/seed/seed_v1.json').readAsStringSync()) as Map<String, dynamic>;
  final all = (raw['exercises'] as List<dynamic>).cast<Map<String, dynamic>>();

  List<String> words(String s) => normalizeForSearch(
    s,
  ).replaceAll(RegExp('[^a-z0-9 ]'), ' ').split(' ').where((w) => w.isNotEmpty).toList();

  test('los 375 ejercicios tienen ficha ampliada con longitudes mínimas', () {
    expect(all, hasLength(375));
    for (final e in all) {
      final id = e['id'];
      final c = e['content'] as Map<String, dynamic>;
      expect((c['description'] as String).length, greaterThanOrEqualTo(80), reason: '$id');
      expect((c['purpose'] as String).length, greaterThanOrEqualTo(45), reason: '$id');
      expect((c['suits'] as String?)?.length ?? 0, greaterThanOrEqualTo(30), reason: '$id');
      expect((c['breathing'] as String).length, greaterThanOrEqualTo(45), reason: '$id');
      expect((c['adjust'] as String?)?.length ?? 0, greaterThanOrEqualTo(60), reason: '$id');
      final steps = (c['steps'] as List<dynamic>).cast<String>();
      expect(steps.length, greaterThanOrEqualTo(5), reason: '$id');
      expect(steps.every((s) => s.length >= 20), isTrue, reason: '$id');
      expect((c['benefits'] as List<dynamic>).length, greaterThanOrEqualTo(3), reason: '$id');
      final mistakes = (c['mistakes'] as List<dynamic>).cast<Map<String, dynamic>>();
      expect(mistakes.length, inInclusiveRange(3, 4), reason: '$id');
      for (final m in mistakes) {
        expect((m['why'] as String).length, greaterThanOrEqualTo(20), reason: '$id');
        expect((m['callout'] as String).length, greaterThanOrEqualTo(14), reason: '$id');
      }
      final variants = ((c['variants'] as List<dynamic>?) ?? const []).cast<String>();
      expect(variants.length, greaterThanOrEqualTo(2), reason: '$id');
      expect(variants.every((v) => v.length >= 30), isTrue, reason: '$id');
    }
  });

  test('los 60 originales y los de banda (7C) tienen precaución para cada zona que cargan', () {
    for (final e in all) {
      final id = e['id'] as String;
      // Los 60 originales y los 11 de banda de 7C llevan precaución por cada zona que cargan.
      final zones = exerciseZoneLoad[id] ?? exerciseZoneLoad7c[id];
      if (zones == null && exerciseZoneLoad7a.containsKey(id)) continue;
      final cautions = (e['content'] as Map<String, dynamic>)['cautions'] as Map<String, dynamic>;
      expect(cautions, isNotEmpty, reason: id);
      for (final z in (zones ?? const {}).keys) {
        expect(cautions.keys, contains(z), reason: '$id $z');
      }
      for (final t in cautions.values.cast<String>()) {
        expect(t.length, greaterThanOrEqualTo(50), reason: id);
      }
    }
  });

  test('ninguna frase de las fichas ampliadas se repite entre ejercicios', () {
    final seen = <String, String>{};
    final dups = <String>[];
    for (final e in all) {
      final id = e['id'] as String;
      final c = e['content'] as Map<String, dynamic>;
      final texts = [
        c['suits'] as String,
        c['adjust'] as String,
        c['breathing'] as String,
        ...(c['variants'] as List<dynamic>).cast<String>(),
        ...(c['cautions'] as Map<String, dynamic>).values.cast<String>(),
      ];
      for (final t in texts) {
        for (final sentence in t.split(RegExp(r'(?<=[.;])\s+'))) {
          final k = words(sentence).join(' ');
          if (k.length < 20) continue;
          final prev = seen.putIfAbsent(k, () => id);
          if (prev != id) dups.add('$id / $prev: $sentence');
        }
      }
    }
    expect(dups, isEmpty);
  });

  test('los 11 ejercicios de banda de 7C: ficha, 2 fotogramas, zonas y patrón', () {
    const nuevos = [
      'band_hammer_curl', 'band_reverse_curl', 'band_concentration_curl', //
      'band_overhead_triceps_ext', 'band_triceps_kickback', 'band_overhead_press',
      'band_front_raise', 'band_face_pull', 'band_upright_row', 'band_reverse_fly', 'band_pushup',
    ];
    expect(exerciseZoneLoad7c.keys, unorderedEquals(nuevos));
    for (final id in nuevos) {
      final e = all.singleWhere((x) => x['id'] == id);
      expect(e['equipment'], ['banda'], reason: id);
      expect(e['pattern'], isNotNull, reason: id);
      expect(kExerciseIllustrationFrames[id], [1, 2], reason: id);
      for (final n in [1, 2]) {
        expect(File('assets/exercises/illus/${id}_$n.webp').existsSync(), isTrue, reason: id);
      }
    }
  });

  test('1 fotograma solo en ejercicios estáticos o de gesto cíclico/mínimo', () {
    const unFotograma = {
      // Isométricos / estáticos: la postura es el contenido.
      'plank', 'side_plank', 'wall_sit', 'dead_hang', 'hollow_hold', 'l_sit', 'plate_pinch',
      'kb_goblet_carry', 'quad_set', 'single_leg_balance',
      // Cíclicos o de gesto mínimo: un fotograma representativo (ver informe).
      'tibialis_raise', 'shrug_machine', 'outdoor_run', 'swimming', 'band_ankle_dorsiflexion',
      'chin_tuck', 'pelvic_tilt',
    };
    final single = {
      for (final e in kExerciseIllustrationFrames.entries)
        if (e.value.length == 1) e.key,
    };
    expect(single, unFotograma);
    for (final e in kExerciseIllustrationFrames.entries) {
      expect(e.value.first, 1, reason: '${e.key} debe empezar en el fotograma 1');
    }
  });
}
