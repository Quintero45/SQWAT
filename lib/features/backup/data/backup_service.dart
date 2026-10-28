import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;

import '../../../core/app_info.dart';
import '../../../core/db/app_database.dart';
import '../../../core/db/db_providers.dart';
import '../../body/data/photos_repository.dart';

/// Copia de seguridad `.sqwat` y exportación CSV (tarea 2.8, F09-03 / F10-05).
///
/// Aprenderás:
/// - Un `.sqwat` es JSON comprimido con gzip: legible si lo descomprimes, pequeño en disco.
/// - Guardamos la versión del esquema y de la app: un archivo de una versión MÁS NUEVA
///   se bloquea (podría tener columnas que esta app no entiende).
/// - Restaurar = borrar e insertar dentro de UNA transacción: si algo falla, no se pierde nada.
class BackupException implements Exception {
  const BackupException(this.kind);

  /// invalid · tooNew
  final String kind;
  @override
  String toString() => 'BackupException($kind)';
}

/// Pasos visibles en F10-05.
enum RestoreStep { verified, routines, sessions, body }

typedef RestoreProgress =
    void Function(RestoreStep step, double fraction, int sessionsDone, int sessionsTotal);

const _format = 'sqwat-backup';

/// Orden de inserción (padres antes que hijos).
/// Tablas nuevas de la Fase 3 (esquema v5).
const _phase3 = {
  'plans',
  'plan_weeks',
  'plan_sessions',
  'plan_enrollments',
  'import_jobs',
  'gym_mode_settings',
  // Fase 4
  'share_prefs',
  'sleep_logs',
  'energy_checkins',
};

const _order = [
  'user_profile',
  'settings',
  'app_meta',
  'exercises',
  'exercise_contents',
  'exercise_muscles',
  'routines',
  'routine_exercises',
  'week_plan_days',
  'templates',
  'plans',
  'plan_weeks',
  'plan_sessions',
  'plan_enrollments',
  'import_jobs',
  'gym_mode_settings',
  'sessions',
  'set_logs',
  'personal_records',
  'achievements',
  'streak_freezes',
  'body_weights',
  'measurements',
  'progress_photos',
  'notification_prefs',
  'share_prefs',
  'sleep_logs',
  'energy_checkins',
];

class BackupService {
  BackupService(this._db, this._files);
  final AppDatabase _db;
  final Future<Directory> Function() _files;

  Set<String> get _tables => {for (final t in _db.allTables) t.actualTableName};

  Future<Uint8List> export({DateTime? now}) async {
    final tables = <String, List<Map<String, Object?>>>{};
    for (final t in _order.where(_tables.contains)) {
      final rows = await _db.customSelect('SELECT * FROM $t').get();
      tables[t] = [for (final r in rows) r.data];
    }
    final photos = <String, String>{};
    final dir = Directory(p.join((await _files()).path, 'photos'));
    for (final r in tables['progress_photos'] ?? const <Map<String, Object?>>[]) {
      final f = File(p.join(dir.path, r['file_name']! as String));
      if (f.existsSync()) photos[r['file_name']! as String] = base64Encode(f.readAsBytesSync());
    }
    final doc = {
      'format': _format,
      'schema': _db.schemaVersion,
      'app': appVersion,
      'build': appBuild,
      'createdAt': (now ?? DateTime.now()).toIso8601String(),
      'tables': tables,
      'photos': photos,
    };
    return Uint8List.fromList(gzip.encode(utf8.encode(jsonEncode(doc))));
  }

  /// Lee y valida sin tocar la BD.
  Map<String, Object?> parse(Uint8List bytes) {
    final Map<String, Object?> doc;
    try {
      doc = jsonDecode(utf8.decode(gzip.decode(bytes))) as Map<String, Object?>;
    } on Object {
      throw const BackupException('invalid');
    }
    if (doc['format'] != _format || doc['tables'] is! Map) throw const BackupException('invalid');
    final schema = doc['schema'] as int? ?? 0;
    final build = doc['build'] as int? ?? 0;
    if (schema > _db.schemaVersion || build > appBuild) throw const BackupException('tooNew');
    return doc;
  }

  Future<void> restore(Uint8List bytes, {RestoreProgress? onProgress}) async {
    final doc = parse(bytes);
    final tables = (doc['tables']! as Map).cast<String, Object?>();
    final sessionsTotal = (tables['sessions'] as List?)?.length ?? 0;
    onProgress?.call(RestoreStep.verified, 0.05, 0, sessionsTotal);
    final existing = _tables;
    // Columnas actuales de cada tabla: un archivo antiguo puede no tener todas.
    final cols = <String, Set<String>>{
      for (final t in _db.allTables) t.actualTableName: {for (final c in t.$columns) c.name},
    };
    await _db.customStatement('PRAGMA foreign_keys = OFF');
    try {
      await _db.transaction(() async {
        // Una copia antigua (sin planes, modo gym…) no borra lo que no trae.
        for (final t in _order.reversed.where(existing.contains)) {
          if (!tables.containsKey(t) && _phase3.contains(t)) continue;
          await _db.customStatement('DELETE FROM $t');
        }
        var done = 0;
        for (final t in _order.where(existing.contains)) {
          final rows = (tables[t] as List?) ?? const [];
          final step = switch (t) {
            'sessions' || 'set_logs' || 'personal_records' => RestoreStep.sessions,
            'achievements' ||
            'streak_freezes' ||
            'body_weights' ||
            'measurements' ||
            'progress_photos' ||
            'notification_prefs' => RestoreStep.body,
            _ => RestoreStep.routines,
          };
          for (final raw in rows) {
            final r = (raw as Map).cast<String, Object?>();
            final keys = r.keys.where(cols[t]!.contains).toList();
            if (keys.isEmpty) continue;
            await _db.customInsert(
              'INSERT OR REPLACE INTO $t (${keys.join(',')}) VALUES (${List.filled(keys.length, '?').join(',')})',
              variables: [for (final k in keys) _var(r[k])],
            );
            if (t == 'sessions') {
              done++;
              if (done % 20 == 0 || done == sessionsTotal) {
                onProgress?.call(
                  step,
                  0.3 + 0.5 * done / (sessionsTotal == 0 ? 1 : sessionsTotal),
                  done,
                  sessionsTotal,
                );
              }
            }
          }
          if (step == RestoreStep.routines) onProgress?.call(step, 0.3, 0, sessionsTotal);
        }
        if (existing.contains('plan_enrollments') && !tables.containsKey('plan_enrollments')) {
          // Copia anterior a los planes: las rutinas del plan ya no existen.
          await _db.customStatement('UPDATE plan_enrollments SET active = 0 WHERE active = 1');
          await _db.customStatement('UPDATE plan_sessions SET routine_id = NULL');
        }
        if (existing.contains('share_prefs')) {
          await _db.customStatement("INSERT OR IGNORE INTO share_prefs (id) VALUES ('me')");
        }
        if (existing.contains('gym_mode_settings')) {
          await _db.customStatement("INSERT OR IGNORE INTO gym_mode_settings (id) VALUES ('me')");
        }
      });
    } finally {
      await _db.customStatement('PRAGMA foreign_keys = ON');
    }
    final photos = (doc['photos'] as Map?)?.cast<String, Object?>() ?? const {};
    final dir = Directory(p.join((await _files()).path, 'photos'));
    if (photos.isNotEmpty) dir.createSync(recursive: true);
    for (final e in photos.entries) {
      File(p.join(dir.path, p.basename(e.key))).writeAsBytesSync(base64Decode(e.value! as String));
    }
    onProgress?.call(RestoreStep.body, 1, sessionsTotal, sessionsTotal);
  }

  static Variable<Object> _var(Object? v) => switch (v) {
    null => const Variable(null),
    final int i => Variable<int>(i),
    final double d => Variable<double>(d),
    final bool b => Variable<int>(b ? 1 : 0),
    final String s => Variable<String>(s),
    _ => Variable<String>(jsonEncode(v)),
  };

  /// CSV de series (una fila por serie) con sesión, tipo de serie y RIR (F09-03).
  Future<String> exportCsv() async {
    final rows = await _db
        .customSelect(
          '''
      SELECT s.id sid, s.started_at, s.ended_at, s.volume_kg, r.name routine,
             e.name_es exercise, l.set_index, l.set_type, l.kg, l.reps, l.seconds, l.rir,
             l.rpe, l.is_pr, l.e1rm, l.rest_taken_sec, l.done_at
      FROM set_logs l
      JOIN sessions s ON s.id = l.session_id
      LEFT JOIN routines r ON r.id = s.routine_id
      LEFT JOIN exercises e ON e.id = l.exercise_id
      ORDER BY l.done_at''',
          readsFrom: {_db.setLogs, _db.sessions},
        )
        .get();
    String dt(Object? v) {
      if (v == null) return '';
      final d = _db.typeMapping.read(DriftSqlType.dateTime, v)!;
      return '${d.year}-${_two(d.month)}-${_two(d.day)} ${_two(d.hour)}:${_two(d.minute)}';
    }

    String num(Object? v) => v == null ? '' : '$v';
    final b = StringBuffer()
      ..writeln(
        'fecha_sesion;fin_sesion;sesion_id;rutina;volumen_sesion_kg;ejercicio;serie;tipo_serie;'
        'kg;reps;segundos;rir;rpe;pr;e1rm;descanso_s;hora_serie',
      );
    for (final r in rows) {
      final d = r.data;
      b.writeln(
        [
          dt(d['started_at']),
          dt(d['ended_at']),
          d['sid'],
          _q(d['routine'] as String? ?? ''),
          num(d['volume_kg']),
          _q(d['exercise'] as String? ?? ''),
          (d['set_index']! as int) + 1,
          _typeEs(d['set_type'] as String? ?? 'normal'),
          num(d['kg']),
          num(d['reps']),
          num(d['seconds']),
          d['rir'] == 3 ? '3+' : num(d['rir']),
          num(d['rpe']),
          d['is_pr'] == 1 ? 'sí' : 'no',
          num(d['e1rm']),
          num(d['rest_taken_sec']),
          dt(d['done_at']),
        ].join(';'),
      );
    }
    // BOM: Excel abre bien las tildes.
    return '\uFEFF$b';
  }

  static String _two(int v) => v.toString().padLeft(2, '0');
  static String _q(String s) => s.contains(RegExp('[;"\n]')) ? '"${s.replaceAll('"', '""')}"' : s;
  static String _typeEs(String t) => switch (t) {
    'warmup' => 'calentamiento',
    'failure' => 'fallo',
    'drop' => 'drop set',
    _ => 'normal',
  };
}

final backupServiceProvider = Provider(
  (ref) => BackupService(ref.watch(databaseProvider), ref.watch(appFilesDirProvider)),
);

/// Guardar / abrir archivos con el selector del sistema (MainActivity.kt).
class SqFiles {
  const SqFiles();
  static const _ch = MethodChannel('sqwat/files');

  Future<bool> save(String name, String mime, Uint8List bytes) async =>
      await _ch.invokeMethod<bool>('save', {'name': name, 'mime': mime, 'bytes': bytes}) ?? false;

  Future<Uint8List?> open() => _ch.invokeMethod<Uint8List>('open');

  /// Como [open] pero con el nombre del archivo (importar CSV, F17-14).
  Future<(String, Uint8List)?> openNamed() async {
    final m = await _ch.invokeMapMethod<String, Object?>('openNamed');
    if (m == null) return null;
    return (m['name'] as String? ?? 'archivo.csv', m['bytes']! as Uint8List);
  }
}

final sqFilesProvider = Provider<SqFiles>((ref) => const SqFiles());

/// Copia automática semanal: si está activada y ha pasado el domingo 22:00 desde la
/// última, guarda `backups/sqwat_auto.sqwat` en la carpeta privada de la app.
/// (Android no deja escribir en Drive sin que elijas el destino cada vez.)
Future<File?> maybeAutoBackup(
  AppDatabase db,
  Future<Directory> Function() files,
  DateTime now,
) async {
  Future<String?> meta(String k) async =>
      (await (db.select(db.appMetaTable)..where((m) => m.key.equals(k))).getSingleOrNull())?.value;
  if (await meta('auto_backup') != '1') return null;
  final last = DateTime.tryParse(await meta('auto_backup_at') ?? '');
  // Último domingo 22:00 <= now.
  var sun = DateTime(now.year, now.month, now.day - now.weekday % 7, 22);
  if (sun.isAfter(now)) sun = sun.subtract(const Duration(days: 7));
  if (last != null && !last.isBefore(sun)) return null;
  final bytes = await BackupService(db, files).export(now: now);
  final dir = Directory(p.join((await files()).path, 'backups'))..createSync(recursive: true);
  final f = File(p.join(dir.path, 'sqwat_auto.sqwat'))..writeAsBytesSync(bytes);
  await db
      .into(db.appMetaTable)
      .insertOnConflictUpdate(
        AppMetaTableCompanion(
          key: const Value('auto_backup_at'),
          value: Value(now.toIso8601String()),
        ),
      );
  return f;
}
