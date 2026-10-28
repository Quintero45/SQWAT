import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../core/db/app_database.dart';
import '../../../core/db/db_providers.dart';
import '../../../core/utils/clock.dart';
import '../../../core/utils/normalize.dart';
import '../../library/data/exercise_repository.dart';
import '../../workout/data/workout_repository.dart';
import '../../workout/domain/progression.dart';

/// Origen del CSV (F17-13).
enum ImportSource { strong, hevy, csv }

/// Campo de SQWAT al que va cada columna (F17-14 "Columnas · auto").
enum ImportField { date, exercise, weight, reps, rpe, setType, workout, endDate }

/// Lector CSV mínimo (RFC 4180): comillas, comillas dobles, saltos dentro de comillas,
/// separador "," o ";" (Strong en español exporta con ";").
List<List<String>> parseCsv(String text) {
  var src = text.startsWith('\uFEFF') ? text.substring(1) : text;
  src = src.replaceAll('\r\n', '\n').replaceAll('\r', '\n');
  final first = src.split('\n').first;
  final sep = ';'.allMatches(first).length > ','.allMatches(first).length ? ';' : ',';
  final rows = <List<String>>[];
  var row = <String>[];
  final cell = StringBuffer();
  var quoted = false;
  for (var i = 0; i < src.length; i++) {
    final ch = src[i];
    if (quoted) {
      if (ch == '"') {
        if (i + 1 < src.length && src[i + 1] == '"') {
          cell.write('"');
          i++;
        } else {
          quoted = false;
        }
      } else {
        cell.write(ch);
      }
    } else if (ch == '"') {
      quoted = true;
    } else if (ch == sep) {
      row.add(cell.toString());
      cell.clear();
    } else if (ch == '\n') {
      row.add(cell.toString());
      cell.clear();
      if (row.any((c) => c.trim().isNotEmpty)) rows.add(row);
      row = <String>[];
    } else {
      cell.write(ch);
    }
  }
  row.add(cell.toString());
  if (row.any((c) => c.trim().isNotEmpty)) rows.add(row);
  return rows;
}

/// Una serie leída del archivo, ya normalizada.
class ImportedSet {
  const ImportedSet({
    required this.workoutKey,
    required this.at,
    required this.exercise,
    required this.kg,
    required this.reps,
    this.rir,
    this.type = 'normal',
    this.title,
    this.endAt,
  });
  final String workoutKey;
  final DateTime at;
  final DateTime? endAt;
  final String exercise;
  final double kg;
  final int reps;
  final int? rir;
  final String type;
  final String? title;
}

/// Vista previa (F17-14): lo detectado antes de escribir nada.
class ImportPreview {
  const ImportPreview({
    required this.fileName,
    required this.bytes,
    required this.detected,
    required this.columns,
    required this.sets,
    required this.mapping,
  });
  final String fileName;
  final int bytes;
  final ImportSource detected;

  /// Cabecera original → campo.
  final Map<String, ImportField> columns;
  final List<ImportedSet> sets;

  /// Nombre en el CSV → id de ejercicio (null = sin enlazar, se crea propio).
  final Map<String, String?> mapping;

  int get workouts => sets.map((s) => s.workoutKey).toSet().length;
  int get exercises => mapping.length;
  int get linked => mapping.values.where((v) => v != null).length;
  int get unlinked => exercises - linked;
  int? get since =>
      sets.isEmpty ? null : sets.map((s) => s.at).reduce((a, b) => a.isBefore(b) ? a : b).year;
  bool get hasRpe => columns.containsValue(ImportField.rpe);
}

/// Resultado (F17-15).
class ImportResult {
  const ImportResult({
    required this.jobId,
    required this.sessions,
    required this.sets,
    required this.records,
    required this.years,
  });
  final String jobId;
  final int sessions;
  final int sets;
  final int records;
  final int years;
}

class ImportFormatException implements Exception {
  const ImportFormatException(this.reason);
  final String reason;
  @override
  String toString() => 'ImportFormatException: $reason';
}

/// Importa historial de Strong, Hevy u otro CSV.
///
/// Aprenderás:
/// - **Detección por cabeceras**: cada app exporta nombres de columna distintos; con un
///   diccionario de sinónimos el "Otro CSV" funciona casi siempre.
/// - **Lote deshacible**: todas las sesiones llevan `import_job_id`; borrar el job borra
///   el lote en cascada.
/// - **Récords desde cero**: tras importar se reconstruye la caché de PR por ejercicio.
class CsvImporter {
  CsvImporter(this._db, {DateTime Function()? now}) : _now = now ?? DateTime.now;
  final AppDatabase _db;
  final DateTime Function() _now;
  static const _uuid = Uuid();

  static const _headers = <ImportField, List<String>>{
    ImportField.date: ['date', 'start_time', 'fecha', 'start time', 'datetime', 'day'],
    ImportField.endDate: ['end_time', 'end time'],
    ImportField.workout: ['workout name', 'title', 'workout', 'rutina', 'entreno'],
    ImportField.exercise: ['exercise name', 'exercise_title', 'exercise', 'ejercicio', 'name'],
    ImportField.weight: ['weight', 'weight_kg', 'peso', 'peso (kg)', 'kg', 'weight (kg)'],
    ImportField.reps: ['reps', 'repetitions', 'repeticiones'],
    ImportField.rpe: ['rpe'],
    ImportField.setType: ['set order', 'set_type', 'set type', 'tipo'],
  };

  /// Detecta el origen y el mapa de columnas.
  static (ImportSource, Map<String, ImportField>) detect(List<String> header) {
    final h = [for (final x in header) normalizeForSearch(x)];
    final source = h.contains('exercise_title') && h.contains('start_time')
        ? ImportSource.hevy
        : h.contains('exercise name') && h.contains('set order')
        ? ImportSource.strong
        : ImportSource.csv;
    final cols = <String, ImportField>{};
    for (final e in _headers.entries) {
      for (var i = 0; i < h.length; i++) {
        if (e.value.contains(h[i]) && !cols.containsValue(e.key)) {
          cols[header[i]] = e.key;
          break;
        }
      }
    }
    return (source, cols);
  }

  static const _months = {
    'jan': 1, 'feb': 2, 'mar': 3, 'apr': 4, 'may': 5, 'jun': 6, //
    'jul': 7, 'aug': 8, 'sep': 9, 'oct': 10, 'nov': 11, 'dec': 12,
    'ene': 1, 'abr': 4, 'ago': 8, 'dic': 12,
  };

  /// "2019-05-12 18:03:11", "2019-05-12T18:03", "26 Oct 2026, 18:03", "12/05/2019 18:03".
  static DateTime? parseDate(String raw) {
    final s = raw.trim();
    final iso = DateTime.tryParse(s.replaceFirst(' ', 'T'));
    if (iso != null) return iso;
    final m = RegExp(r'^(\d{1,2}) ([A-Za-z]{3})[a-z]* (\d{4}),? (\d{1,2}):(\d{2})').firstMatch(s);
    if (m != null) {
      final mo = _months[m[2]!.toLowerCase()];
      if (mo == null) return null;
      return DateTime(int.parse(m[3]!), mo, int.parse(m[1]!), int.parse(m[4]!), int.parse(m[5]!));
    }
    final d = RegExp(r'^(\d{1,2})/(\d{1,2})/(\d{4})(?: (\d{1,2}):(\d{2}))?').firstMatch(s);
    if (d != null) {
      return DateTime(
        int.parse(d[3]!),
        int.parse(d[2]!),
        int.parse(d[1]!),
        int.tryParse(d[4] ?? '') ?? 0,
        int.tryParse(d[5] ?? '') ?? 0,
      );
    }
    return null;
  }

  static double? _num(String s) => double.tryParse(s.trim().replaceAll(',', '.'));

  /// RPE 10 = 0 RIR; 7 o menos = "3+".
  static int? rpeToRir(double? rpe) =>
      rpe == null || rpe <= 0 ? null : (10 - rpe).round().clamp(0, 3);

  static String _type(String raw) {
    final t = normalizeForSearch(raw);
    if (t == 'w' || t.startsWith('warm') || t.startsWith('calent')) return 'warmup';
    if (t == 'f' || t.startsWith('fail') || t.startsWith('fallo')) return 'failure';
    if (t == 'd' || t.startsWith('drop')) return 'drop';
    return 'normal';
  }

  /// Nombres típicos de Strong/Hevy → id del catálogo de SQWAT.
  static const aliases = <String, String>{
    'squat barbell': 'squat_back',
    'back squat': 'squat_back',
    'front squat barbell': 'squat_front',
    'goblet squat kettlebell': 'squat_goblet',
    'goblet squat dumbbell': 'squat_goblet',
    'leg press machine': 'leg_press',
    'lunge dumbbell': 'lunge_db',
    'walking lunge dumbbell': 'walking_lunge',
    'walking lunge': 'walking_lunge',
    'bulgarian split squat': 'split_squat_bulgarian',
    'bulgarian split squat dumbbell': 'split_squat_bulgarian',
    'leg extension machine': 'leg_extension',
    'lying leg curl machine': 'leg_curl',
    'seated leg curl machine': 'leg_curl',
    'leg curl machine': 'leg_curl',
    'deadlift barbell': 'deadlift',
    'romanian deadlift barbell': 'deadlift_romanian',
    'romanian deadlift dumbbell': 'deadlift_romanian_db',
    'hip thrust barbell': 'hip_thrust',
    'standing calf raise machine': 'calf_raise_standing',
    'calf raise standing': 'calf_raise_standing',
    'seated calf raise machine': 'calf_raise_seated',
    'seated calf raise': 'calf_raise_seated',
    'bench press barbell': 'bench_press',
    'incline bench press barbell': 'bench_press_incline',
    'incline bench press dumbbell': 'bench_press_incline_db',
    'bench press dumbbell': 'bench_press_db',
    'close grip bench press barbell': 'bench_press_close_grip',
    'cable crossover': 'chest_fly_cable',
    'chest fly cable': 'chest_fly_cable',
    'push up': 'push_up',
    'chest dip': 'dips',
    'triceps dip': 'dips',
    'bench dip': 'bench_dip',
    'overhead press barbell': 'overhead_press',
    'strict military press barbell': 'overhead_press',
    'shoulder press dumbbell': 'shoulder_press_db',
    'seated overhead press dumbbell': 'shoulder_press_db',
    'arnold press dumbbell': 'arnold_press',
    'lateral raise dumbbell': 'lateral_raise',
    'front raise dumbbell': 'front_raise',
    'face pull cable': 'face_pull',
    'reverse fly dumbbell': 'rear_delt_fly',
    'rear delt fly': 'rear_delt_fly',
    'pull up': 'pull_up',
    'chin up': 'chin_up',
    'lat pulldown cable': 'lat_pulldown',
    'lat pulldown machine': 'lat_pulldown',
    'bent over row barbell': 'barbell_row',
    'barbell row': 'barbell_row',
    'bent over one arm row dumbbell': 'db_row',
    'dumbbell row': 'db_row',
    'seated row cable': 'seated_cable_row',
    'inverted row': 'inverted_row',
    'upright row barbell': 'upright_row',
    'shrug dumbbell': 'shrug',
    'shrug barbell': 'shrug',
    'bicep curl barbell': 'biceps_curl_bar',
    'bicep curl dumbbell': 'biceps_curl_bar',
    'preacher curl barbell': 'preacher_curl',
    'preacher curl dumbbell': 'preacher_curl',
    'hammer curl dumbbell': 'hammer_curl',
    'triceps pushdown cable': 'triceps_pushdown',
    'triceps pushdown cable straight bar': 'triceps_pushdown',
    'triceps extension dumbbell': 'overhead_triceps_extension',
    'overhead triceps extension cable': 'overhead_triceps_extension',
    'triceps kickback dumbbell': 'triceps_kickback',
    'skullcrusher barbell': 'skull_crusher',
    'skull crusher barbell': 'skull_crusher',
    'lying triceps extension barbell': 'skull_crusher',
    'plank': 'plank',
    'crunch': 'crunch',
    'cable crunch': 'cable_crunch',
    'hanging leg raise': 'hanging_leg_raise',
    'ab wheel': 'ab_wheel_rollout',
    'back extension': 'back_extension',
    'hip adductor machine': 'hip_adduction',
    'kettlebell swing': 'kettlebell_swing',
    'farmers walk': 'farmer_walk',
    'good morning barbell': 'good_morning',
    'pullover dumbbell': 'pullover_db',
    'step up': 'step_up',
    'glute bridge': 'glute_bridge',
  };

  static String key(String name) => normalizeForSearch(
    name,
  ).replaceAll(RegExp(r'[^a-z0-9 ]'), ' ').replaceAll(RegExp(r' +'), ' ').trim();

  /// Lee y valida el archivo sin tocar la BD.
  Future<ImportPreview> preview(String fileName, Uint8List bytes) async {
    final rows = parseCsv(utf8.decode(bytes, allowMalformed: true));
    if (rows.length < 2) throw const ImportFormatException('empty');
    final (source, cols) = detect(rows.first);
    int idx(ImportField f) {
      final h = cols.entries.where((e) => e.value == f).map((e) => e.key).firstOrNull;
      return h == null ? -1 : rows.first.indexOf(h);
    }

    final iDate = idx(ImportField.date);
    final iEx = idx(ImportField.exercise);
    final iKg = idx(ImportField.weight);
    final iReps = idx(ImportField.reps);
    if (iDate < 0 || iEx < 0 || iReps < 0) throw const ImportFormatException('columns');
    final iRpe = idx(ImportField.rpe);
    final iType = idx(ImportField.setType);
    final iWk = idx(ImportField.workout);
    final iEnd = idx(ImportField.endDate);
    String at(List<String> r, int i) => i >= 0 && i < r.length ? r[i].trim() : '';

    final sets = <ImportedSet>[];
    for (final r in rows.skip(1)) {
      final date = parseDate(at(r, iDate));
      final ex = at(r, iEx);
      final reps = _num(at(r, iReps))?.round() ?? 0;
      if (date == null || ex.isEmpty || reps <= 0) continue;
      final title = at(r, iWk);
      sets.add(
        ImportedSet(
          workoutKey: '${date.toIso8601String()}|$title',
          at: date,
          endAt: parseDate(at(r, iEnd)),
          exercise: ex,
          kg: _num(at(r, iKg)) ?? 0,
          reps: reps,
          rir: rpeToRir(_num(at(r, iRpe))),
          type: _type(at(r, iType)),
          title: title.isEmpty ? null : title,
        ),
      );
    }
    if (sets.isEmpty) throw const ImportFormatException('rows');

    final catalog = await _db.select(_db.exercises).get();
    final byKey = <String, String>{};
    for (final e in catalog.where((e) => e.deletedAt == null)) {
      byKey[key(e.nameEn)] ??= e.id;
      byKey[key(e.nameEs)] ??= e.id;
    }
    final ids = catalog.map((e) => e.id).toSet();
    String? match(String name) {
      final k = key(name);
      final alias = aliases[k];
      if (alias != null && ids.contains(alias)) return alias;
      if (byKey[k] != null) return byKey[k];
      // "Bench Press (Dumbbell)" → "dumbbell bench press".
      final m = RegExp(r'^(.*)\(([^)]*)\)\s*$').firstMatch(name);
      if (m != null) return byKey[key('${m[2]} ${m[1]}')] ?? byKey[key(m[1]!)];
      return null;
    }

    return ImportPreview(
      fileName: fileName,
      bytes: bytes.length,
      detected: source,
      columns: cols,
      sets: sets,
      mapping: {for (final n in sets.map((s) => s.exercise).toSet()) n: match(n)},
    );
  }

  /// Escribe el lote. Las sesiones con la misma fecha y título ya importadas se saltan.
  Future<ImportResult> run(ImportPreview p, ImportSource source) async {
    final jobId = _uuid.v4();
    final repo = ExerciseRepository(_db);
    final mapping = <String, String>{};
    late int sessions;
    await _db.transaction(() async {
      for (final e in p.mapping.entries) {
        mapping[e.key] = e.value ?? await repo.createCustom(e.key, type: 'compuesto');
      }
      await _db
          .into(_db.importJobs)
          .insert(
            ImportJobsCompanion.insert(
              id: jobId,
              source: source.name,
              fileName: p.fileName,
              createdAt: _now(),
              mappingJson: Value(jsonEncode(mapping)),
            ),
          );
      final existing = {
        for (final s in await _db.select(_db.sessions).get()) s.startedAt.millisecondsSinceEpoch,
      };
      final byWorkout = <String, List<ImportedSet>>{};
      for (final s in p.sets) {
        (byWorkout[s.workoutKey] ??= []).add(s);
      }
      sessions = 0;
      for (final w in byWorkout.values) {
        final start = w.first.at;
        if (existing.contains(start.millisecondsSinceEpoch)) continue;
        final sid = _uuid.v4();
        final end = w.first.endAt ?? start.add(Duration(minutes: 3 * w.length + 10));
        var vol = 0.0;
        await _db
            .into(_db.sessions)
            .insert(
              SessionsCompanion.insert(
                id: sid,
                startedAt: start,
                endedAt: Value(end),
                notes: Value(w.first.title),
                importJobId: Value(jobId),
              ),
            );
        final perEx = <String, int>{};
        for (var i = 0; i < w.length; i++) {
          final s = w[i];
          final ex = mapping[s.exercise]!;
          final n = perEx[ex] = (perEx[ex] ?? 0) + 1;
          final counts = s.type != 'warmup';
          if (counts) vol += s.kg * s.reps;
          await _db
              .into(_db.setLogs)
              .insert(
                SetLogsCompanion.insert(
                  id: _uuid.v4(),
                  sessionId: sid,
                  exerciseId: ex,
                  setIndex: n,
                  kg: s.kg,
                  reps: s.reps,
                  setType: Value(s.type),
                  rir: Value(s.rir),
                  e1rm: Value(counts ? Progression.e1rm(s.kg, s.reps) : 0),
                  doneAt: start.add(Duration(minutes: 3 * i)),
                ),
              );
        }
        await (_db.update(
          _db.sessions,
        )..where((x) => x.id.equals(sid))).write(SessionsCompanion(volumeKg: Value(vol)));
        sessions++;
      }
      await (_db.update(_db.importJobs)..where((j) => j.id.equals(jobId))).write(
        ImportJobsCompanion(sessions: Value(sessions), sets: Value(p.sets.length)),
      );
    });
    final wr = WorkoutRepository(_db);
    for (final ex in mapping.values.toSet()) {
      await wr.rebuildRecords(ex);
    }
    final records = await _db
        .customSelect(
          'SELECT COUNT(*) AS n FROM personal_records r JOIN set_logs l ON l.id = r.set_log_id '
          'JOIN sessions s ON s.id = l.session_id '
          "WHERE s.import_job_id = ? AND r.kind IN ('e1rm', 'max_kg')",
          variables: [Variable.withString(jobId)],
        )
        .getSingle();
    final years = p.sets.isEmpty
        ? 0
        : (p.sets.map((s) => s.at).reduce((a, b) => a.isAfter(b) ? a : b).year - (p.since ?? 0)) +
              1;
    return ImportResult(
      jobId: jobId,
      sessions: sessions,
      sets: p.sets.length,
      records: records.read<int>('n'),
      years: years,
    );
  }

  /// Deshace un lote (cascada borra sesiones y series) y recalcula récords.
  Future<void> undo(String jobId) async {
    final job = await (_db.select(
      _db.importJobs,
    )..where((j) => j.id.equals(jobId))).getSingleOrNull();
    if (job == null) return;
    final ids = (jsonDecode(job.mappingJson) as Map<String, dynamic>).values.cast<String>().toSet();
    await _db.customStatement(
      'DELETE FROM set_logs WHERE session_id IN (SELECT id FROM sessions WHERE import_job_id = ?)',
      [jobId],
    );
    await (_db.delete(_db.sessions)..where((s) => s.importJobId.equals(jobId))).go();
    await (_db.delete(_db.importJobs)..where((j) => j.id.equals(jobId))).go();
    final wr = WorkoutRepository(_db);
    for (final ex in ids) {
      await wr.rebuildRecords(ex);
    }
  }
}

final csvImporterProvider = Provider(
  (ref) => CsvImporter(ref.watch(databaseProvider), now: ref.watch(clockProvider)),
);
