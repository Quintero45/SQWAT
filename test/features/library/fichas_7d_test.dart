import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/core/utils/normalize.dart';
import 'package:sqwat/features/injuries/domain/injury_rules.dart';

/// Fase 7D: las 304 fichas nuevas son específicas, no genéricas.
/// Espejo en Dart del verificador usado al redactarlas: longitudes mínimas,
/// precauciones para cada zona del mapa de lesiones, ninguna frase repetida
/// entre ejercicios y poca similitud (trigramas) entre dos fichas cualesquiera.
void main() {
  final raw =
      jsonDecode(File('assets/seed/seed_v1.json').readAsStringSync()) as Map<String, dynamic>;
  final all = (raw['exercises'] as List<dynamic>).cast<Map<String, dynamic>>();
  final nuevos = [
    for (final e in all)
      if (exerciseZoneLoad7a.containsKey(e['id'])) e,
  ];

  List<String> words(String s) => normalizeForSearch(
    s,
  ).replaceAll(RegExp('[^a-z0-9 ]'), ' ').split(' ').where((w) => w.isNotEmpty).toList();

  List<String> texts(Map<String, dynamic> c) => [
    c['description'] as String,
    c['purpose'] as String,
    c['suits'] as String,
    c['breathing'] as String,
    c['adjust'] as String,
    ...(c['steps'] as List<dynamic>).cast<String>(),
    ...(c['benefits'] as List<dynamic>).cast<String>(),
    ...(c['variants'] as List<dynamic>).cast<String>(),
    ...(c['cautions'] as Map<String, dynamic>).values.cast<String>(),
    for (final m in (c['mistakes'] as List<dynamic>).cast<Map<String, dynamic>>()) ...[
      m['why'] as String,
      m['callout'] as String,
    ],
  ];

  test('304 fichas ampliadas con longitudes mínimas', () {
    expect(nuevos, hasLength(304));
    for (final e in nuevos) {
      final id = e['id'];
      final c = e['content'] as Map<String, dynamic>;
      expect((c['description'] as String).length, greaterThanOrEqualTo(80), reason: '$id');
      expect((c['purpose'] as String).length, greaterThanOrEqualTo(45), reason: '$id');
      expect((c['suits'] as String).length, greaterThanOrEqualTo(30), reason: '$id');
      expect((c['breathing'] as String).length, greaterThanOrEqualTo(45), reason: '$id');
      expect((c['adjust'] as String).length, greaterThanOrEqualTo(60), reason: '$id');
      final steps = (c['steps'] as List<dynamic>).cast<String>();
      expect(steps.length, greaterThanOrEqualTo(5), reason: '$id');
      expect(steps.every((s) => s.length >= 20), isTrue, reason: '$id');
      final benefits = (c['benefits'] as List<dynamic>).cast<String>();
      expect(benefits.length, greaterThanOrEqualTo(3), reason: '$id');
      final mistakes = (c['mistakes'] as List<dynamic>).cast<Map<String, dynamic>>();
      expect(mistakes.length, inInclusiveRange(3, 4), reason: '$id');
      for (final m in mistakes) {
        expect((m['why'] as String).length, greaterThanOrEqualTo(20), reason: '$id');
        expect((m['callout'] as String).length, greaterThanOrEqualTo(14), reason: '$id');
      }
      final variants = (c['variants'] as List<dynamic>).cast<String>();
      expect(variants.length, greaterThanOrEqualTo(2), reason: '$id');
      expect(variants.every((v) => v.length >= 30), isTrue, reason: '$id');
    }
  });

  test('precauciones para cada zona que el ejercicio carga', () {
    for (final e in nuevos) {
      final id = e['id'] as String;
      final cautions = (e['content'] as Map<String, dynamic>)['cautions'] as Map<String, dynamic>;
      expect(cautions, isNotEmpty, reason: id);
      for (final z in exerciseZoneLoad7a[id]!.keys) {
        expect(cautions.keys, contains(z), reason: '$id $z');
      }
      for (final t in cautions.values.cast<String>()) {
        expect(t.length, greaterThanOrEqualTo(50), reason: id);
      }
    }
  });

  test('ninguna frase repetida entre ejercicios', () {
    final seen = <String, String>{};
    final dups = <String>[];
    for (final e in nuevos) {
      final id = e['id'] as String;
      for (final t in texts(e['content'] as Map<String, dynamic>)) {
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

  test('similitud entre fichas por debajo de 0.12 (trigramas)', () {
    final grams = [
      for (final e in nuevos)
        () {
          final w = words(texts(e['content'] as Map<String, dynamic>).join(' '));
          return {for (var i = 0; i + 2 < w.length; i++) '${w[i]} ${w[i + 1]} ${w[i + 2]}'};
        }(),
    ];
    final over = <String>[];
    for (var i = 0; i < grams.length; i++) {
      for (var j = i + 1; j < grams.length; j++) {
        final inter = grams[i].intersection(grams[j]).length;
        final sim = inter / (grams[i].length + grams[j].length - inter);
        if (sim > 0.12) over.add('${nuevos[i]['id']} ${nuevos[j]['id']}');
      }
    }
    expect(over, isEmpty);
  });

  test('nombres en inglés reales y únicos en todo el catálogo', () {
    final en = <String>{};
    for (final e in all) {
      final n = e['nameEn'] as String;
      expect(n.contains('_'), isFalse, reason: n);
      expect(n.trim(), isNotEmpty);
      expect(en.add(n.toLowerCase()), isTrue, reason: n);
    }
  });
}
