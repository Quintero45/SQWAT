import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../core/db/app_database.dart';
import '../../../core/db/daos/routines_dao.dart';
import '../../../core/db/db_providers.dart';
import '../../../core/l10n/locale_resolver.dart';
import '../domain/routine_draft.dart';

class RoutineRepository {
  RoutineRepository(this._db, {Uuid uuid = const Uuid()}) : _uuid = uuid;

  final AppDatabase _db;
  final Uuid _uuid;

  Stream<List<Routine>> watchRoutines() => _db.routinesDao.watchRoutines();
  Stream<List<RoutineSummary>> watchSummaries() => _db.routinesDao.watchSummaries();
  Stream<Routine?> watchRoutine(String id) => _db.routinesDao.watchRoutine(id);
  Stream<List<RoutineItem>> watchItems(String id) => _db.routinesDao.watchItems(id);

  Future<List<Template>> templates() => _db.routinesDao.allTemplates();

  /// Si el nombre ya existe se añade " (2)", " (3)"… (PRD F03: plantilla ya usada).
  Future<String> _uniqueName(String base) async {
    final taken = (await _db.routinesDao.activeNames()).toSet();
    if (!taken.contains(base)) return base;
    var n = 2;
    while (taken.contains('$base ($n)')) {
      n++;
    }
    return '$base ($n)';
  }

  /// "Usar plantilla" = copiar sus rutinas a `routines` (1 toque, tarea 1.13).
  Future<List<String>> createFromTemplate(String templateId) async {
    final t = (await templates()).firstWhere((t) => t.id == templateId);
    final routines = (jsonDecode(t.payloadJson) as List<dynamic>).cast<Map<String, dynamic>>();
    final ids = <String>[];
    for (final r in routines) {
      final id = _uuid.v4();
      ids.add(id);
      final items = (r['items'] as List<dynamic>).cast<Map<String, dynamic>>();
      await _db.routinesDao.insertRoutineWithItems(
        RoutinesCompanion.insert(
          id: id,
          name: await _uniqueName(r['name'] as String),
          sourceTemplateId: Value(templateId),
        ),
        [
          for (final (i, it) in items.indexed)
            RoutineExercisesCompanion.insert(
              id: _uuid.v4(),
              routineId: id,
              exerciseId: it['exerciseId'] as String,
              position: i,
              sets: Value(it['sets'] as int),
              reps: Value(it['reps'] as int),
              restSec: Value(it['restSec'] as int),
            ),
        ],
      );
    }
    return ids;
  }

  /// Carga una rutina existente como borrador editable.
  Future<RoutineDraft> loadDraft(String id) async {
    final r = await _db.routinesDao.routineById(id);
    final items = await _db.routinesDao.itemsOf(id);
    final last = await lastKgByExercise(items.map((i) => i.exercise.id));
    return RoutineDraft(
      id: id,
      name: r?.name ?? '',
      items: [
        for (final (n, it) in items.indexed)
          DraftItem(
            key: it.item.id,
            exerciseId: it.exercise.id,
            exerciseName: localizedName(it.exercise.nameEs, it.exercise.nameEn),
            sets: it.item.sets,
            reps: it.item.reps,
            restSec: it.item.restSec,
            weightKg: it.item.weightKg,
            repMin: it.item.repMin,
            repMax: it.item.repMax,
            supersetNext:
                it.item.supersetGroup != null &&
                n + 1 < items.length &&
                items[n + 1].item.supersetGroup == it.item.supersetGroup,
            notes: it.item.notes,
            lastKg: last[it.exercise.id],
          ),
      ],
    );
  }

  /// Mejor kg de la última sesión de cada ejercicio ("Última vez", F03-12).
  Future<Map<String, double>> lastKgByExercise(Iterable<String> ids) async {
    final out = <String, double>{};
    for (final id in ids.toSet()) {
      final r = await _db
          .customSelect(
            'SELECT MAX(l.kg) kg FROM set_logs l WHERE l.exercise_id = ? '
            "AND l.set_type != 'warmup' AND l.session_id = (SELECT l2.session_id FROM set_logs l2 "
            'WHERE l2.exercise_id = ? ORDER BY l2.done_at DESC LIMIT 1)',
            variables: [Variable.withString(id), Variable.withString(id)],
          )
          .getSingle();
      final kg = r.read<double?>('kg');
      if (kg != null) out[id] = kg;
    }
    return out;
  }

  /// Guarda el borrador (crear o editar) en una transacción. Devuelve el id.
  Future<String> saveDraft(RoutineDraft d) async {
    final id = d.id ?? _uuid.v4();
    final groups = supersetGroups(d.items);
    await _db.routinesDao.replaceRoutine(
      RoutinesCompanion(
        id: Value(id),
        name: Value(d.name.trim()),
        updatedAt: Value(DateTime.now()),
      ),
      [
        for (final (i, it) in d.items.indexed)
          RoutineExercisesCompanion.insert(
            id: _uuid.v4(),
            routineId: id,
            exerciseId: it.exerciseId,
            position: i,
            sets: Value(it.sets),
            reps: Value(it.reps),
            restSec: Value(it.restSec),
            weightKg: Value(it.weightKg),
            repMin: Value(it.repMin),
            repMax: Value(it.repMax),
            supersetGroup: Value(groups[i]),
            notes: Value(it.notes?.trim().isEmpty ?? true ? null : it.notes!.trim()),
          ),
      ],
    );
    return id;
  }

  /// "Añadir a rutina" desde la ficha del ejercicio (F05-19).
  Future<void> addExercise(String routineId, String exerciseId, {int sets = 3, int reps = 10}) =>
      _db.routinesDao.appendItem(
        RoutineExercisesCompanion.insert(
          id: _uuid.v4(),
          routineId: routineId,
          exerciseId: exerciseId,
          position: 0,
          sets: Value(sets),
          reps: Value(reps),
        ),
      );

  /// Borrado SUAVE: la fila sigue ahí, por eso DESHACER es instantáneo (F03-16).
  /// Duplica una rutina (F03-14 "Duplicar · 1 toque"). Devuelve el id nuevo.
  Future<String> duplicate(String id) async {
    final d = await loadDraft(id);
    return saveDraft(RoutineDraft(name: await _uniqueName(d.name), items: d.items));
  }

  /// Copia la rutina a más días (F03-15): solo añade, nunca quita.
  Future<void> copyToDays(String routineId, Iterable<int> weekdays) async {
    for (final d in weekdays) {
      await assignDay(d, routineId: routineId);
    }
  }

  Future<void> delete(String id) => _db.routinesDao.softDelete(id);
  Future<void> restore(String id) => _db.routinesDao.restore(id);

  /// Días del plan que usan esta rutina (para avisar antes de borrar, F03-17).
  Future<List<int>> daysUsing(String id) => _db.routinesDao.daysUsing(id);

  // ── Planificador semanal (tarea 1.14) ─────────────────────────────────────
  Stream<List<WeekPlanDay>> watchWeekPlan() => _db.routinesDao.watchWeekPlan();

  Future<void> assignDay(int weekday, {String? routineId, bool isRest = false}) =>
      _db.routinesDao.assignDay(weekday, routineId: routineId, isRest: isRest);
}

final routineRepositoryProvider = Provider<RoutineRepository>(
  (ref) => RoutineRepository(ref.watch(databaseProvider)),
);

final routinesProvider = StreamProvider<List<Routine>>(
  (ref) => ref.watch(routineRepositoryProvider).watchRoutines(),
);

final routineSummariesProvider = StreamProvider<List<RoutineSummary>>(
  (ref) => ref.watch(routineRepositoryProvider).watchSummaries(),
);

final routineProvider = StreamProvider.autoDispose.family<Routine?, String>(
  (ref, id) => ref.watch(routineRepositoryProvider).watchRoutine(id),
);

final routineItemsProvider = StreamProvider.autoDispose.family<List<RoutineItem>, String>(
  (ref, id) => ref.watch(routineRepositoryProvider).watchItems(id),
);

final templatesProvider = FutureProvider<List<Template>>(
  (ref) => ref.watch(routineRepositoryProvider).templates(),
);

final weekPlanProvider = StreamProvider<List<WeekPlanDay>>(
  (ref) => ref.watch(routineRepositoryProvider).watchWeekPlan(),
);
