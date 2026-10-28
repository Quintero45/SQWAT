import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/core/db/app_database.dart';

import '../../helpers/test_db.dart';

ExercisesCompanion _ex(String id, String name) =>
    ExercisesCompanion.insert(id: id, nameEs: name, nameEn: name, slug: id, type: 'compuesto');

void main() {
  late AppDatabase db;
  setUp(() => db = newTestDatabase());
  tearDown(() => db.close());

  test('onCreate crea perfil, ajustes y 7 días del planificador', () async {
    final p = await db.profileDao.getProfile();
    expect(p.onboardingDone, isFalse);
    expect(p.units, 'kg');
    final s = await db.profileDao.getSettings();
    expect((s.defaultSets, s.defaultReps, s.defaultRestSec, s.barKg), (3, 10, 90, 20.0));
    expect(await db.routinesDao.weekPlan(), hasLength(7));
  });

  test('perfil se actualiza y emite por stream', () async {
    final stream = db.profileDao.watchProfile().map((p) => p.onboardingDone);
    expect(await stream.first, isFalse);
    await db.profileDao.updateProfile(const UserProfileTableCompanion(onboardingDone: Value(true)));
    expect(await stream.first, isTrue);
  });

  test('meta clave/valor', () async {
    expect(await db.profileDao.getMeta('seed_version'), isNull);
    await db.profileDao.setMeta('seed_version', '1');
    await db.profileDao.setMeta('seed_version', '2');
    expect(await db.profileDao.getMeta('seed_version'), '2');
  });

  test('ejercicios: búsqueda, músculo y favorito sobrevive al upsert del seed', () async {
    final dao = db.exercisesDao;
    await dao.upsertSeedExercise(_ex('squat_back', 'Sentadilla trasera'), [
      ExerciseMusclesCompanion.insert(
        exerciseId: 'squat_back',
        muscle: 'cuadriceps',
        role: 'primary',
        pct: const Value(60),
      ),
    ], null);
    await dao.toggleFavorite('squat_back', value: true);
    // Re-seed (p. ej. nueva versión): el favorito NO se pierde.
    await dao.upsertSeedExercise(_ex('squat_back', 'Sentadilla'), [], null);
    final e = (await dao.byId('squat_back'))!;
    expect(e.nameEs, 'Sentadilla');
    expect(e.isFavorite, isTrue);
    expect(await dao.searchBySlug('squat'), hasLength(1));
    expect(await dao.countActive(), 1);
  });

  test('rutina con ejercicios en transacción, orden y borrado suave', () async {
    await db.exercisesDao.upsertSeedExercise(_ex('a', 'A'), [], null);
    await db.exercisesDao.upsertSeedExercise(_ex('b', 'B'), [], null);
    await db.routinesDao
        .insertRoutineWithItems(RoutinesCompanion.insert(id: 'r1', name: 'Pierna'), [
          RoutineExercisesCompanion.insert(id: 'i2', routineId: 'r1', exerciseId: 'b', position: 1),
          RoutineExercisesCompanion.insert(id: 'i1', routineId: 'r1', exerciseId: 'a', position: 0),
        ]);
    final items = await db.routinesDao.itemsOf('r1');
    expect(items.map((i) => i.exercise.id), ['a', 'b']);
    await db.routinesDao.softDelete('r1');
    expect(await db.routinesDao.watchRoutines().first, isEmpty);
    await db.routinesDao.restore('r1');
    expect(await db.routinesDao.watchRoutines().first, hasLength(1));
  });

  test('transacción fallida no deja rutina a medias', () async {
    await expectLater(
      db.routinesDao.insertRoutineWithItems(RoutinesCompanion.insert(id: 'r1', name: 'Rota'), [
        // FK inválida: el ejercicio no existe.
        RoutineExercisesCompanion.insert(id: 'i', routineId: 'r1', exerciseId: 'x', position: 0),
      ]),
      throwsA(anything),
    );
    expect(await db.routinesDao.watchRoutines().first, isEmpty);
  });

  test('sesión: registrar series y volumen calculado en SQL', () async {
    await db.exercisesDao.upsertSeedExercise(_ex('a', 'A'), [], null);
    final t0 = DateTime(2026, 10, 27, 18);
    await db.sessionsDao.startSession(SessionsCompanion.insert(id: 's1', startedAt: t0));
    expect((await db.sessionsDao.activeSession())?.id, 's1');
    for (final (i, kg, reps, warm) in [
      (0, 40.0, 10, true),
      (1, 100.0, 5, false),
      (2, 100.0, 5, false),
    ]) {
      await db.sessionsDao.logSet(
        SetLogsCompanion.insert(
          id: 'l$i',
          sessionId: 's1',
          exerciseId: 'a',
          setIndex: i,
          kg: kg,
          reps: reps,
          setType: Value(warm ? 'warmup' : 'normal'),
          doneAt: t0.add(Duration(minutes: i)),
        ),
      );
    }
    expect(await db.sessionsDao.watchSets('s1').first, hasLength(3));
    final vol = await db.sessionsDao.finishSession('s1', t0.add(const Duration(hours: 1)));
    expect(vol, 1000); // calentamiento excluido
    expect(await db.sessionsDao.activeSession(), isNull);
  });
}
