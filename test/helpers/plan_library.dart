import 'dart:convert';
import 'dart:io';

import 'package:sqwat/features/plans/domain/plan_builder.dart';

/// Biblioteca real del seed como [ExerciseMeta] (tests del generador, sin BD).
List<ExerciseMeta> seedLibrary() {
  final raw =
      jsonDecode(File('assets/seed/seed_v1.json').readAsStringSync()) as Map<String, dynamic>;
  return [
    for (final e in (raw['exercises'] as List<dynamic>).cast<Map<String, dynamic>>())
      ExerciseMeta(
        id: e['id'] as String,
        pattern: e['pattern'] as String,
        rank: e['rank'] as int,
        level: e['level'] as String,
        difficulty: e['difficulty'] as int,
        type: e['type'] as String,
        logType: e['logType'] as String,
        equipment: (e['equipment'] as List<dynamic>).cast<String>(),
        primaries: [
          for (final m in (e['muscles'] as List<dynamic>).cast<Map<String, dynamic>>())
            if (m['role'] == 'primary') m['muscle'] as String,
        ],
      ),
  ];
}
