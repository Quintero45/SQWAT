import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/app_database.dart';
import '../../../core/db/db_providers.dart';

/// Alternativa para cambiar un ejercicio (F17-08).
class SwapOption {
  const SwapOption({
    required this.id,
    required this.name,
    required this.muscle,
    required this.equipment,
    required this.score,
  });

  final String id;
  final String name;

  /// Músculo principal (clave de dominio, p. ej. `pecho`).
  final String muscle;

  /// Equipo principal (clave de dominio), sin banco/rack.
  final String? equipment;
  final int score;
}

/// "Consultas por similitud": mismos músculos principales (solapamiento de %),
/// bonus por mismo tipo (compuesto/aislado) y mismo modo de registro.
class SwapRepository {
  SwapRepository(this._db);

  final AppDatabase _db;

  static const _helpers = {'banco', 'rack'};

  static String? mainEquipment(String json) {
    final l = (jsonDecode(json) as List<dynamic>).cast<String>();
    return l.where((e) => !_helpers.contains(e)).firstOrNull ?? l.firstOrNull;
  }

  Future<List<SwapOption>> alternatives(
    String exerciseId, {
    Set<String> exclude = const {},
    int limit = 4,
  }) async {
    final src = await _db
        .customSelect(
          'SELECT type, log_type, equipment_json FROM exercises WHERE id = ?',
          variables: [Variable.withString(exerciseId)],
        )
        .getSingleOrNull();
    if (src == null) return const [];
    final rows = await _db
        .customSelect(
          'SELECT e.id, e.name_es, e.type, e.log_type, e.equipment_json, '
          '  SUM(MIN(sm.pct, cm.pct)) overlap, '
          '  (SELECT m.muscle FROM exercise_muscles m WHERE m.exercise_id = e.id '
          '   ORDER BY m.pct DESC LIMIT 1) top '
          'FROM exercise_muscles sm '
          'JOIN exercise_muscles cm ON cm.muscle = sm.muscle AND cm.role = \'primary\' '
          'JOIN exercises e ON e.id = cm.exercise_id '
          'WHERE sm.exercise_id = ?1 AND sm.role = \'primary\' AND e.id != ?1 '
          '  AND e.deleted_at IS NULL '
          'GROUP BY e.id',
          variables: [Variable.withString(exerciseId)],
        )
        .get();
    final out = <SwapOption>[
      for (final r in rows)
        if (!exclude.contains(r.read<String>('id')))
          SwapOption(
            id: r.read<String>('id'),
            name: r.read<String>('name_es'),
            muscle: r.read<String?>('top') ?? '',
            equipment: mainEquipment(r.read<String>('equipment_json')),
            score:
                r.read<int>('overlap') +
                (r.read<String>('type') == src.read<String>('type') ? 15 : 0) +
                (r.read<String>('log_type') == src.read<String>('log_type') ? 10 : -30) +
                // Fase 7A (211 ejercicios): desempata por equipo compartido.
                5 * _shared(r.read<String>('equipment_json'), src.read<String>('equipment_json')),
          ),
    ]..sort((a, b) => b.score != a.score ? b.score.compareTo(a.score) : a.name.compareTo(b.name));
    return out.take(limit).toList();
  }

  static int _shared(String a, String b) {
    List<String> l(String j) => (jsonDecode(j) as List<dynamic>).cast<String>();
    final sb = l(b).toSet();
    return l(a).where(sb.contains).length;
  }

  /// Búsqueda libre por nombre (para "Buscar otro ejercicio…").
  Future<List<SwapOption>> search(String q, {Set<String> exclude = const {}}) async {
    final like = '%${q.trim().toLowerCase()}%';
    final rows = await _db
        .customSelect(
          'SELECT e.id, e.name_es, e.equipment_json, '
          '  (SELECT m.muscle FROM exercise_muscles m WHERE m.exercise_id = e.id '
          '   ORDER BY m.pct DESC LIMIT 1) top '
          'FROM exercises e WHERE e.deleted_at IS NULL '
          'AND (lower(e.name_es) LIKE ?1 OR lower(e.slug) LIKE ?1) ORDER BY e.name_es LIMIT 20',
          variables: [Variable.withString(like)],
        )
        .get();
    return [
      for (final r in rows)
        if (!exclude.contains(r.read<String>('id')))
          SwapOption(
            id: r.read<String>('id'),
            name: r.read<String>('name_es'),
            muscle: r.read<String?>('top') ?? '',
            equipment: mainEquipment(r.read<String>('equipment_json')),
            score: 0,
          ),
    ];
  }
}

final swapRepositoryProvider = Provider((ref) => SwapRepository(ref.watch(databaseProvider)));
