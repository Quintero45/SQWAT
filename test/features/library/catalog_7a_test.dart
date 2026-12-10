import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/core/db/app_database.dart';
import 'package:sqwat/core/l10n/labels.dart';
import 'package:sqwat/core/utils/normalize.dart';
import 'package:sqwat/features/injuries/domain/injury_rules.dart';
import 'package:sqwat/features/library/data/exercise_repository.dart';

/// Fase 7A: catálogo de 375 ejercicios coherente y con ficha completa.
void main() {
  final raw =
      jsonDecode(File('assets/seed/seed_v1.json').readAsStringSync()) as Map<String, dynamic>;
  final ex = (raw['exercises'] as List<dynamic>).cast<Map<String, dynamic>>();

  test('375 ejercicios, seedVersion 7, ids/slugs/nombres ES únicos', () {
    expect(raw['seedVersion'], 7);
    expect(ex, hasLength(375));
    expect(ex.map((e) => e['id']).toSet(), hasLength(375));
    expect(ex.map((e) => e['slug']).toSet(), hasLength(375));
    expect(ex.map((e) => normalizeForSearch(e['nameEs'] as String)).toSet(), hasLength(375));
  });

  test('músculos, equipo y tipo de registro válidos', () {
    for (final e in ex) {
      final id = e['id'];
      final m = (e['muscles'] as List<dynamic>).cast<Map<String, dynamic>>();
      expect(m.where((x) => x['role'] == 'primary'), isNotEmpty, reason: '$id');
      for (final x in m) {
        expect(DomainLabels.muscles, contains(x['muscle']), reason: '$id ${x['muscle']}');
      }
      final eq = (e['equipment'] as List<dynamic>).cast<String>();
      expect(eq, isNotEmpty, reason: '$id');
      for (final q in eq) {
        expect(DomainLabels.equipment, contains(q), reason: '$id $q');
      }
      expect(['peso_reps', 'reps', 'tiempo'], contains(e['logType']), reason: '$id');
    }
  });

  test('fichas completas en español', () {
    for (final e in ex) {
      final id = e['id'];
      final c = e['content'] as Map<String, dynamic>;
      expect((c['description'] as String).trim(), isNotEmpty, reason: '$id');
      expect((c['purpose'] as String).trim(), isNotEmpty, reason: '$id');
      expect((c['steps'] as List<dynamic>).length, greaterThanOrEqualTo(4), reason: '$id');
      expect(c['benefits'] as List<dynamic>, isNotEmpty, reason: '$id');
      final mistakes = (c['mistakes'] as List<dynamic>).cast<Map<String, dynamic>>();
      expect(mistakes.length, inInclusiveRange(2, 4), reason: '$id');
      expect(mistakes.every((x) => (x['why'] as String).isNotEmpty), isTrue, reason: '$id');
      expect(mistakes.every((x) => x['highlight'] is List), isTrue, reason: '$id');
      expect((c['breathing'] as String).trim(), isNotEmpty, reason: '$id');
    }
  });

  test('cada ejercicio nuevo tiene entrada en el mapa de zonas de lesión', () {
    for (final id in exerciseZoneLoad7a.keys) {
      expect(ex.any((e) => e['id'] == id), isTrue, reason: id);
    }
    expect(exerciseZoneLoad7a, hasLength(304));
    expect(loadOn('hack_squat', 'rodilla'), isNot(ZoneLoad.none));
  });

  test('el filtro por equipo mira todo el equipo, no solo el primero', () {
    Exercise ex(String id, List<String> eq) => Exercise(
      id: id,
      nameEs: id,
      nameEn: id,
      slug: id,
      type: 'compuesto',
      logType: 'peso_reps',
      equipmentJson: eq,
      difficulty: 2,
      isCustom: false,
      isFavorite: false,
      contentVersion: 1,
      rank: 3,
    );
    final all = [
      ex('a', ['barra', 'banco']),
      ex('b', ['mancuerna']),
    ];
    final r = applyLibraryFilter(all, const {}, const LibraryFilter(equipment: 'banco'));
    expect(r.map((e) => e.id), ['a']);
  });
}
