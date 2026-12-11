@Tags(['screens'])
library;

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/app/app.dart';
import 'package:sqwat/app/router.dart';
import 'package:sqwat/core/db/app_database.dart';
import 'package:sqwat/features/backup/data/backup_service.dart';
import 'package:sqwat/features/backup/presentation/restoring_page.dart';
import 'package:sqwat/features/body/data/body_repository.dart';
import 'package:sqwat/features/body/presentation/no_space_page.dart';
import 'package:sqwat/features/injuries/data/injury_repository.dart';
import 'package:sqwat/features/injuries/domain/injury_rules.dart';
import 'package:sqwat/features/library/presentation/exercise_sheet_widgets.dart';
import 'package:sqwat/features/plans/data/plan_repository.dart';
import 'package:sqwat/features/routines/data/routine_repository.dart';
import 'package:sqwat/features/share/application/share_image_service.dart';
import 'package:sqwat/features/workout/application/rest_timer.dart';
import 'package:sqwat/features/workout/data/workout_repository.dart';
import 'package:sqwat/l10n/gen/app_localizations_es.dart';

import '../helpers/app_harness.dart';
import '../helpers/import_seed.dart';
import '../helpers/muscle_seed.dart';
import '../helpers/progress_seed.dart';
import '../helpers/progression_seed.dart';
import '../helpers/recovery_seed.dart';
import '../helpers/share_seed.dart';
import '../helpers/test_db.dart';

/// Capturas de pantallas completas a 390×844 para comparar con Figma.
/// Regenerar: flutter test test/screens --update-goldens --tags screens
Future<void> _tapUntil(WidgetTester t, String key, String until) async {
  await t.tap(find.byKey(Key(key)));
  for (var i = 0; i < 60 && find.byKey(Key(until)).evaluate().isEmpty; i++) {
    await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 100)));
    await t.pump(const Duration(milliseconds: 50));
  }
  await settle(t, rounds: 6);
  await t.pump(const Duration(seconds: 2));
}

Future<void> _loadSvgs(WidgetTester t) async {
  // Los SVG del mapa se leen con loadString (E/S real): dejar que terminen.
  for (var i = 0; i < 6; i++) {
    await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 150)));
    await t.pump(const Duration(milliseconds: 50));
  }
  await settle(t, rounds: 4);
}

void main() {
  final skip = !Platform.environment.containsKey('SQWAT_SHOTS');
  Future<void> shot(
    WidgetTester t,
    String name,
    String? location0, {
    bool onboarded = true,
    bool withTemplate = false,
    Future<void> Function(WidgetTester t)? act,
    Future<String?> Function(AppDatabase db)? before,
    Size size = const Size(390, 844),
    DateTime? now,
    List<Override> overrides = const [],
  }) async {
    var location = location0;
    // Fecha fija (martes 27 oct, como el Figma): las capturas no cambian de un día a otro.
    now ??= DateTime(2026, 10, 27, 10);
    // Cronómetro del entreno con el mismo reloj fijo: 0:00 siempre (F17-01/F17-11).
    final fixed = now;
    RestTimer.clock = () => fixed;
    addTearDown(() => RestTimer.clock = DateTime.now);
    final db = await seededDb(t, onboarded: onboarded);
    // Mapas corporales ya leídos: la captura no depende del orden de los tests.
    await t.runAsync(() => BodyMap.preload(rootBundle));
    if (before != null) await t.runAsync(() async => location = (await before(db)) ?? location);
    if (withTemplate) {
      // Antes de montar la app: con la UI viva, runAsync + transacción se cuelga.
      await t.runAsync(() async {
        final tpl = (await db.routinesDao.allTemplates()).first;
        await RoutineRepository(db).createFromTemplate(tpl.id);
        // Misma fecha para todas: si la creación cruza un segundo, el orden cambiaba (F03-02).
        await db.customStatement('UPDATE routines SET updated_at = 1793109600');
      });
    }
    final c = await pumpSqwat(t, db, size: size, now: now, overrides: overrides);
    final go = location;
    if (go != null) {
      c.read(routerProvider).go(go);
      await settle(t);
    }
    if (act != null) await act(t);
    await settle(t);
    await expectLater(find.byType(MaterialApp), matchesGoldenFile('goldens/$name.png'));
    await tearDownApp(t, c, db);
  }

  testWidgets('F01-02 bienvenida', skip: skip, (t) => shot(t, 'F01-02', null, onboarded: false));
  testWidgets('F01-03 objetivo', skip: skip, (t) async {
    await shot(
      t,
      'F01-03',
      null,
      onboarded: false,
      act: (t) async {
        await t.tap(textCi('EMPEZAR'));
        await settle(t);
        await t.tap(textCi('SIGUIENTE'));
        await settle(t);
      },
    );
  });
  testWidgets('F02-01 hoy', skip: skip, (t) => shot(t, 'F02-01', Routes.today, withTemplate: true));
  testWidgets('F03-01 vacio', skip: skip, (t) async {
    await shot(t, 'F03-01', Routes.workouts, act: (t) => openWorkoutsSection(t, 'Rutinas'));
  });
  testWidgets('F03-02 lista', skip: skip, (t) async {
    await shot(
      t,
      'F03-02',
      Routes.workouts,
      withTemplate: true,
      act: (t) => openWorkoutsSection(t, 'Rutinas'),
    );
  });
  testWidgets('F03-05 plantillas', skip: skip, (t) async {
    await shot(t, 'F03-05', Routes.workouts, act: (t) => openWorkoutsSection(t, 'Plantillas'));
  });
  testWidgets('F03-06 semana', skip: skip, (t) async {
    await shot(
      t,
      'F03-06',
      Routes.workouts,
      withTemplate: true,
      act: (t) => openWorkoutsSection(t, 'Semana'),
    );
  });
  testWidgets('F03-08 constructor', skip: skip, (t) => shot(t, 'F03-08', Routes.newRoutine));
  testWidgets('F05-01 biblioteca', skip: skip, (t) async {
    await shot(t, 'F05-01', Routes.workouts, act: (t) => openWorkoutsSection(t, 'Biblioteca'));
  });
  testWidgets(
    'F05-05 sentadilla',
    skip: skip,
    (t) => shot(t, 'F05-05', Routes.exercise('squat_back')),
  );
  Future<void> Function(WidgetTester) tab(int i, {bool demo = false}) => (t) async {
    await t.tap(find.byKey(Key('tab-$i')));
    await settle(t);
    if (demo) {
      // Fase 7B: pausa la animacion en el primer cuadro para una captura estable.
      await t.tap(find.byKey(const Key('motion-toggle')));
    }
    await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 200)));
    await settle(t);
  };
  for (final (n, id, base) in const [('05', 'squat_back', 5), ('10', 'bench_press', 10)]) {
    for (final (k, demo) in const [(1, true), (2, false), (3, false)]) {
      final f = 'F05-${(base + k).toString().padLeft(2, '0')}';
      testWidgets('$f ficha $id tab $k', skip: skip, (t) {
        return shot(t, f, Routes.exercise(id), act: tab(k, demo: demo));
      });
    }
    if (n == '10') {
      testWidgets(
        'F05-10 press resumen',
        skip: skip,
        (t) => shot(t, 'F05-10', Routes.exercise(id)),
      );
    }
  }
  testWidgets('F09-01 perfil', skip: skip, (t) => shot(t, 'F09-01', Routes.profile));
  Future<String> session(AppDatabase db, {bool finish = false}) async {
    final w = WorkoutRepository(db, clock: () => DateTime(2026, 10, 20, 18));
    final a = await w.start(null);
    await w.logSet(sessionId: a, exerciseId: 'squat_back', setIndex: 0, kg: 100, reps: 5);
    await w.finish(a);
    final tpl = (await db.routinesDao.allTemplates()).first;
    final r = await RoutineRepository(db).createFromTemplate(tpl.id);
    // Reloj fijo (= el de la app): el cronómetro del logger siempre marca 0:00.
    final w2 = WorkoutRepository(db, clock: () => DateTime(2026, 10, 27, 10));
    final b = await w2.start(r.first);
    if (!finish) return Routes.workout(b);
    await w2.logSet(sessionId: b, exerciseId: 'squat_back', setIndex: 0, kg: 105, reps: 5);
    await w2.finish(b);
    return Routes.summary(b);
  }

  testWidgets('F17-01 logger', skip: skip, (t) => shot(t, 'F17-01', null, before: session));
  testWidgets(
    'F17-07 resumen',
    skip: skip,
    (t) => shot(t, 'F17-07', null, before: (db) => session(db, finish: true)),
  );
  testWidgets(
    'F17-07 resumen a 360 dp',
    skip: skip,
    (t) => shot(
      t,
      'F17-07_360',
      null,
      size: const Size(360, 780),
      before: (db) => session(db, finish: true),
    ),
  );

  // ── Fase 2 ──
  final now = DateTime(2026, 10, 27, 19); // martes
  /// Plan L M J V S entreno, X D descanso; entrenos del 12 al 27 de octubre
  /// salvo el jueves 15 (lo salva el comodín de octubre).
  Future<String?> history(AppDatabase db) async {
    final tpl = (await db.routinesDao.allTemplates()).first;
    final rs = await RoutineRepository(db).createFromTemplate(tpl.id);
    final repo = RoutineRepository(db);
    for (final d in [1, 2, 4, 5, 6]) {
      await repo.assignDay(d, routineId: rs.first);
    }
    for (final d in [3, 7]) {
      await repo.assignDay(d, isRest: true);
    }
    var kg = 80.0;
    for (var day = 12; day <= 27; day++) {
      final at = DateTime(2026, 10, day, 18);
      if (const [3, 7].contains(at.weekday) || day == 15) continue;
      final w = WorkoutRepository(db, clock: () => at);
      final s = await w.start(rs.first);
      await w.logSet(sessionId: s, exerciseId: 'squat_back', setIndex: 0, kg: kg += 2.5, reps: 5);
      await w.finish(s);
    }
    return null;
  }

  for (final (name, size) in const [('F08-02', Size(390, 844)), ('F08-02_360', Size(360, 780))]) {
    testWidgets('$name racha', skip: skip, (t) async {
      await shot(t, name, Routes.streak, size: size, now: now, before: history);
    });
  }

  for (final (sfx, size) in const [('', Size(390, 844)), ('_360', Size(360, 780))]) {
    testWidgets('F08-01$sfx logros', skip: skip, (t) async {
      await shot(t, 'F08-01$sfx', Routes.achievements, size: size, now: now, before: history);
    });
    testWidgets('F08-03$sfx logro desbloqueado', skip: skip, (t) async {
      await shot(
        t,
        'F08-03$sfx',
        Routes.achievements,
        size: size,
        now: now,
        before: history,
        act: (t) async {
          await t.tap(find.text('RACHA 7').last);
          await t.pump(const Duration(seconds: 2));
        },
      );
    });
    Future<void> week(WidgetTester t, List<String> keys) async {
      await openWorkoutsSection(t, 'Semana');
      for (final k in keys) {
        await t.tap(find.byKey(Key(k)));
        await settle(t, rounds: 3);
      }
    }

    Future<String> benchRoutine(AppDatabase db) async {
      await history(db);
      for (final r in await db.routinesDao.watchSummaries().first) {
        final items = await db.routinesDao.watchItems(r.routine.id).first;
        if (items.any((i) => i.exercise.id == 'bench_press')) return r.routine.id;
      }
      return (await db.routinesDao.watchSummaries().first).first.routine.id;
    }

    testWidgets('F03-12$sfx ajustes avanzados', skip: skip, (t) async {
      await shot(
        t,
        'F03-12$sfx',
        null,
        size: size,
        now: now,
        before: (db) async => Routes.editRoutine(await benchRoutine(db)),
        act: (t) async {
          await t.tap(find.byKey(const Key('adv-0')));
          await settle(t, rounds: 3);
          await t.tap(find.byKey(const Key('range-6')));
          await settle(t);
        },
      );
    });
    testWidgets('F03-13$sfx resumen de rutina', skip: skip, (t) async {
      await shot(
        t,
        'F03-13$sfx',
        null,
        size: size,
        now: now,
        before: (db) async => Routes.routineSummary(await benchRoutine(db)),
        act: (t) => t.pump(const Duration(seconds: 1)),
      );
    });

    Future<String?> body(AppDatabase db) async {
      await history(db);
      final r = BodyRepository(db);
      // Sep → oct bajando de ~84 a 82,4 con ruido diario.
      const noise = [0.3, -0.2, 0.1, 0.4, -0.3, 0.0, 0.2, -0.1];
      for (var i = 0; i <= 56; i += 2) {
        final d = DateTime(2026, 9).add(Duration(days: i));
        await r.addWeight(d, 84.2 - i * 0.03 + noise[i ~/ 2 % noise.length]);
      }
      await r.addWeight(DateTime(2026, 10, 13), 82.8);
      await r.addWeight(DateTime(2026, 10, 20), 82.6);
      await r.addWeight(DateTime(2026, 10, 27), 82.4);
      await r.addMeasurements(DateTime(2026, 10, 6), {
        'cintura': 84,
        'pecho': 102.5,
        'brazo': 37.5,
        'muslo': 60.2,
        'cadera': 98.5,
        'cuello': 40,
      });
      await r.addMeasurements(DateTime(2026, 10, 20), {
        'cintura': 82,
        'pecho': 104,
        'brazo': 38.5,
        'muslo': 61,
        'cadera': 98,
        'cuello': 40,
      });
      return null;
    }

    testWidgets('F07-01$sfx peso corporal', skip: skip, (t) async {
      await shot(
        t,
        'F07-01$sfx',
        Routes.body(),
        size: size,
        now: now,
        before: body,
        act: (t) => t.pump(const Duration(seconds: 1)),
      );
    });
    testWidgets('F07-02$sfx medidas', skip: skip, (t) async {
      await shot(
        t,
        'F07-02$sfx',
        Routes.body('measures'),
        size: size,
        now: now,
        before: body,
        act: (t) => t.pump(const Duration(seconds: 1)),
      );
    });

    testWidgets('F07-03$sfx fotos', skip: skip, (t) async {
      await shot(
        t,
        'F07-03$sfx',
        Routes.body('photos'),
        size: size,
        now: now,
        before: (db) async {
          await history(db);
          for (final (i, d) in [
            '2026-10-27',
            '2026-10-20',
            '2026-10-13',
            '2026-10-06',
            '2026-09-29',
            '2026-09-22',
            '2026-09-15',
            '2026-09-01',
          ].indexed) {
            await db
                .into(db.progressPhotos)
                .insert(
                  ProgressPhotosCompanion.insert(id: 'p$i', date: d, fileName: 'no-existe-$i.jpg'),
                );
          }
          return null;
        },
      );
    });
    testWidgets('F16-04$sfx ajustes de notificaciones', skip: skip, (t) async {
      await shot(t, 'F16-04$sfx', Routes.notifications, size: size, now: now);
    });
    testWidgets('F09-04$sfx hora del recordatorio', skip: skip, (t) async {
      await shot(
        t,
        'F09-04$sfx',
        Routes.notifications,
        size: size,
        now: now,
        act: (t) async {
          await t.drag(find.byType(ListView), const Offset(0, -900));
          await t.pump(const Duration(seconds: 1));
        },
      );
    });

    for (final (n, kv, loc) in const [
      ('F09-02', <(String, String)>[], Routes.theme),
      ('F09-02L', [('theme_light', '1')], Routes.theme),
      ('F09-02S', [('theme_accent', 'sky')], Routes.theme),
      ('F02-01L', [('theme_light', '1')], Routes.today),
      ('F09-01L', [('theme_light', '1')], Routes.profile),
    ]) {
      testWidgets('$n$sfx tema', skip: skip, (t) async {
        await shot(
          t,
          '$n$sfx',
          loc,
          size: size,
          withTemplate: loc == Routes.today,
          before: (db) async {
            for (final (k, v) in kv) {
              await db
                  .into(db.appMetaTable)
                  .insertOnConflictUpdate(AppMetaTableCompanion(key: Value(k), value: Value(v)));
            }
            return null;
          },
        );
      });
    }
    for (final (n, loc, data) in const [
      ('F06-01', Routes.progress, true),
      ('F06-01V', Routes.progress, false),
      ('F06-02', Routes.prs, false),
      ('F06-03', Routes.prs, true),
      ('F06-04', Routes.calendar, true),
      ('F06-05', Routes.history, true),
    ]) {
      testWidgets('$n$sfx progreso', skip: skip, (t) async {
        await shot(
          t,
          '$n$sfx',
          loc,
          size: size,
          now: DateTime(2026, 10, 27, 10),
          before: (db) async {
            if (data) await seedProgress(db);
            return null;
          },
          act: (t) async {
            for (var i = 0; i < 3; i++) {
              await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 60)));
              await t.pump(const Duration(milliseconds: 100));
            }
          },
        );
      });
    }
    testWidgets('F09-03$sfx copia y restaurar', skip: skip, (t) async {
      await shot(
        t,
        'F09-03$sfx',
        Routes.backup,
        size: size,
        now: DateTime(2026, 10, 27, 10),
        before: (db) async {
          await db
              .into(db.appMetaTable)
              .insertOnConflictUpdate(
                AppMetaTableCompanion(
                  key: const Value('last_backup'),
                  value: Value(
                    jsonEncode({
                      'at': '2026-10-27T09:12:00',
                      'name': 'sqwat_backup_2026-10-27.sqwat',
                      'bytes': 1887437,
                    }),
                  ),
                ),
              );
          await db
              .into(db.appMetaTable)
              .insertOnConflictUpdate(
                const AppMetaTableCompanion(key: Value('auto_backup'), value: Value('1')),
              );
          return null;
        },
      );
    });
    testWidgets('F10-05$sfx restaurando', skip: skip, (t) async {
      await shot(
        t,
        'F10-05$sfx',
        Routes.backup,
        size: size,
        now: now,
        act: (t) async {
          final never = Completer<void>();
          unawaited(
            showRestoring(t.element(find.byType(Scaffold).first), (p) {
              p(RestoreStep.sessions, .68, 412, 604);
              return never.future;
            }),
          );
          await t.pump(const Duration(seconds: 1));
        },
      );
    });

    testWidgets('F10-04$sfx sin almacenamiento', skip: skip, (t) async {
      await shot(
        t,
        'F10-04$sfx',
        Routes.achievements,
        size: size,
        now: now,
        act: (t) async {
          unawaited(showNoSpace(t.element(find.byType(Scaffold).first)));
          await t.pump(const Duration(seconds: 1));
        },
      );
    });

    testWidgets('F03-14$sfx menú del día', skip: skip, (t) async {
      await shot(
        t,
        'F03-14$sfx',
        Routes.workouts,
        size: size,
        now: now,
        before: history,
        act: (t) => week(t, ['day-1']),
      );
    });
    testWidgets('F03-15$sfx copiar a otros días', skip: skip, (t) async {
      await shot(
        t,
        'F03-15$sfx',
        Routes.workouts,
        size: size,
        now: now,
        before: history,
        act: (t) => week(t, ['day-1', 'menu-copy', 'copy-day-3']),
      );
    });
    testWidgets('F03-17$sfx confirmar eliminar', skip: skip, (t) async {
      await shot(
        t,
        'F03-17$sfx',
        Routes.workouts,
        size: size,
        now: now,
        before: history,
        act: (t) => week(t, ['day-1', 'menu-delete']),
      );
    });
  }

  // Fase 3 · Planes (F11) a 360 dp.
  group('F11 planes', () {
    const size = Size(360, 800);
    final now = DateTime(2026, 10, 29, 10); // jueves
    Future<String?> enrolled(AppDatabase db) async {
      await PlanRepository(db, clock: () => now).enroll('upper_lower_4');
      return null;
    }

    testWidgets('F11-01 planes', skip: skip, (t) async {
      await shot(t, 'F11-01', Routes.plans, size: size, now: now, before: enrolled);
    });
    testWidgets('F11-02 detalle', skip: skip, (t) async {
      await shot(t, 'F11-02', Routes.plan('upper_lower_4'), size: size, now: now);
    });
    testWidgets('F11-03 activo', skip: skip, (t) async {
      await shot(t, 'F11-03', Routes.activePlan, size: size, now: now, before: enrolled);
    });
  });

  group('F12 herramientas', () {
    const size = Size(360, 800);
    final now = DateTime(2026, 10, 29, 10);
    testWidgets('F12-01 hub', skip: skip, (t) async {
      await shot(t, 'F12-01', Routes.tools, size: size, now: now);
    });
    testWidgets('F12-02 1rm', skip: skip, (t) async {
      await shot(t, 'F12-02', Routes.toolOneRm, size: size, now: now);
    });
    testWidgets('F12-03 discos', skip: skip, (t) async {
      await shot(t, 'F12-03', Routes.toolPlates(100), size: size, now: now);
    });
    testWidgets('F12-04 calentamiento', skip: skip, (t) async {
      await shot(
        t,
        'F12-04',
        Routes.toolWarmup(exerciseId: 'squat_back', kg: 100, reps: 5, sets: 3),
        size: size,
        now: now,
      );
    });
  });

  group('F17 entrenar mejor', () {
    const size = Size(360, 800);
    final now = DateTime(2026, 10, 29, 10);
    testWidgets('F17-08 cambiar ejercicio', skip: skip, (t) async {
      await shot(
        t,
        'F17-08',
        null,
        size: size,
        now: now,
        before: (db) async {
          await db.routinesDao
              .insertRoutineWithItems(RoutinesCompanion.insert(id: 'sw', name: 'Pecho'), [
                RoutineExercisesCompanion.insert(
                  id: 'sw-0',
                  routineId: 'sw',
                  exerciseId: 'bench_press',
                  position: 0,
                  sets: const Value(4),
                  reps: const Value(8),
                  weightKg: const Value(60),
                ),
              ]);
          return Routes.workout(await WorkoutRepository(db).start('sw'));
        },
        act: (t) async {
          await t.tap(find.byKey(const Key('swap-pill')));
          await settle(t, rounds: 5);
        },
      );
    });
    testWidgets('F17-09 series por musculo', skip: skip, (t) async {
      await shot(
        t,
        'F17-09',
        Routes.muscleSets,
        size: size,
        now: now,
        act: _loadSvgs,
        before: (db) async {
          await BodyMap.preload(rootBundle);
          await seedMuscleWeek(db);
          return null;
        },
      );
    });
    testWidgets('F17-10 hoy con series por musculo', skip: skip, (t) async {
      await shot(
        t,
        'F17-10',
        Routes.today,
        size: size,
        now: now,
        act: _loadSvgs,
        before: (db) async {
          await BodyMap.preload(rootBundle);
          await seedMuscleWeek(db);
          return null;
        },
      );
    });
    testWidgets('F17-11 sugerencia de progresion', skip: skip, (t) async {
      await shot(
        t,
        'F17-11',
        null,
        size: size,
        now: now,
        before: (db) async {
          await seedBench(db);
          return Routes.workout(await WorkoutRepository(db, clock: () => now).start('pe'));
        },
      );
    });
    testWidgets('F17-12 ajustes de progresion', skip: skip, (t) async {
      await shot(t, 'F17-12', Routes.progression, size: size, now: now);
    });
    final files = [
      sqFilesProvider.overrideWithValue(FakeCsvFiles('strong_export.csv', strongCsv())),
    ];
    testWidgets('F17-13 importar origen', skip: skip, (t) async {
      await shot(t, 'F17-13', Routes.importer, size: size, now: now, overrides: files);
    });
    testWidgets('F17-14 importar vista previa', skip: skip, (t) async {
      await shot(
        t,
        'F17-14',
        Routes.importer,
        size: size,
        now: now,
        overrides: files,
        act: (t) => _tapUntil(t, 'import-pick', 'import-preview'),
      );
    });
    testWidgets('F17-15 importado', skip: skip, (t) async {
      await shot(
        t,
        'F17-15',
        Routes.importer,
        size: size,
        now: now,
        overrides: files,
        act: (t) async {
          await _tapUntil(t, 'import-pick', 'import-preview');
          await _tapUntil(t, 'import-run', 'import-done');
        },
      );
    });
  });

  group('F13 modo gimnasio', () {
    const size = Size(360, 800);
    final now = DateTime(2026, 10, 29, 10);
    Future<String?> Function(AppDatabase db) gym({String? settings}) => (db) async {
      await db.routinesDao
          .insertRoutineWithItems(RoutinesCompanion.insert(id: 'gym', name: 'Pierna'), [
            RoutineExercisesCompanion.insert(
              id: 'gym-0',
              routineId: 'gym',
              exerciseId: 'squat_back',
              position: 0,
              sets: const Value(4),
              reps: const Value(5),
              weightKg: const Value(100),
            ),
            RoutineExercisesCompanion.insert(
              id: 'gym-1',
              routineId: 'gym',
              exerciseId: 'leg_press',
              position: 1,
              sets: const Value(3),
              reps: const Value(10),
              weightKg: const Value(160),
            ),
          ]);
      if (settings != null) await db.profileDao.setMeta('gym.settings', settings);
      return Routes.gym(await WorkoutRepository(db).start('gym'));
    };
    Future<void> tap(WidgetTester t, String key) async {
      await t.tap(find.byKey(Key(key)));
      await settle(t, rounds: 3);
    }

    testWidgets('F13-01 serie activa', skip: skip, (t) async {
      await shot(t, 'F13-01', null, size: size, now: now, before: gym());
    });
    testWidgets('F13-02 descanso', skip: skip, (t) async {
      await shot(
        t,
        'F13-02',
        null,
        size: size,
        now: now,
        before: gym(settings: '{"autoLock":false}'),
        act: (t) => tap(t, 'gym-done'),
      );
    });
    testWidgets('F13-03 bloqueo', skip: skip, (t) async {
      await shot(
        t,
        'F13-03',
        null,
        size: size,
        now: now,
        before: gym(),
        act: (t) => tap(t, 'gym-lock'),
      );
    });
    testWidgets('F13-04 discos', skip: skip, (t) async {
      await shot(
        t,
        'F13-04',
        null,
        size: size,
        now: now,
        before: gym(),
        act: (t) => tap(t, 'gym-plates'),
      );
    });
    testWidgets('F13-05 ajustes', skip: skip, (t) async {
      await shot(
        t,
        'F13-05',
        null,
        size: size,
        now: now,
        before: gym(),
        act: (t) => tap(t, 'gym-settings'),
      );
    });
    testWidgets('F13-06 zurdo', skip: skip, (t) async {
      await shot(
        t,
        'F13-06',
        null,
        size: size,
        now: now,
        before: gym(settings: '{"left":true}'),
      );
    });
  });

  // ── Fase 4: compartir (F14) ──
  group('fase 4', () {
    Future<String?> share(AppDatabase db) async => Routes.shareWorkout(await seedShareSession(db));
    Future<void> art(WidgetTester t) async {
      // Icono del logro / SVG: E/S real fuera del reloj falso.
      for (var i = 0; i < 6; i++) {
        await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 120)));
        await t.pump(const Duration(milliseconds: 50));
      }
      await settle(t, rounds: 4);
    }

    testWidgets('F14-01 elegir plantilla', skip: skip, (t) async {
      await shot(t, 'F14-01', null, before: share, act: art);
    });
    testWidgets('F20-07 elegir estilo (transparente)', skip: skip, (t) async {
      await shot(
        t,
        'F20-07',
        null,
        before: (db) async => Routes.shareWorkoutStyle(await seedShareSession(db)),
        act: art,
      );
    });
    testWidgets('F20-07 con fondo, calendario Volt', skip: skip, (t) async {
      await shot(
        t,
        'F20-07b',
        null,
        before: (db) async => Routes.shareWorkoutStyle(await seedShareSession(db)),
        act: (t) async {
          await art(t);
          await t.tap(find.text(AppLocalizationsEs().stWithBg));
          await settle(t);
          await t.drag(find.byKey(const Key('style-carousel')), const Offset(-400, 0));
          await settle(t);
          await t.tap(find.byKey(const Key('style-calendar')));
          await settle(t);
          await t.tap(find.byKey(const Key('style-cal-volt')));
          await settle(t);
        },
      );
    });
    testWidgets('F14-01 a 360 dp', skip: skip, (t) async {
      await shot(t, 'F14-01_360', null, size: const Size(360, 780), before: share, act: art);
    });
    testWidgets('F14-02 opciones (Datos, Ink, sin peso)', skip: skip, (t) async {
      await shot(
        t,
        'F14-02',
        null,
        before: share,
        act: (t) async {
          await art(t);
          await t.tap(find.byKey(const Key('share-tpl-stats')));
          await art(t);
          await t.tap(find.byKey(const Key('share-options')));
          await art(t);
          await t.tap(find.text('Ink'));
          await art(t);
          await t.tap(find.byKey(const Key('share-weight')));
          await art(t);
        },
      );
    });
    testWidgets('F14-03 hoja de compartir', skip: skip, (t) async {
      await shot(
        t,
        'F14-03',
        null,
        before: share,
        overrides: [
          shareImageServiceProvider.overrideWithValue(
            ShareImageService(tempDir: () async => Directory.systemTemp.createTemp('sq')),
          ),
        ],
        act: (t) async {
          await art(t);
          await t.tap(find.byKey(const Key('share-go')));
          await art(t);
        },
      );
    });
    testWidgets('F14-04 compartir logro', skip: skip, (t) async {
      await shot(
        t,
        'F14-04',
        Routes.shareAchievement('streak7'),
        now: now,
        before: history,
        act: art,
      );
    });
    testWidgets('F14-04 desde el logro desbloqueado', skip: skip, (t) async {
      await shot(
        t,
        'F14-04_unlock',
        Routes.achievements,
        now: now,
        before: history,
        act: (t) async {
          await t.tap(find.text('RACHA 7').last);
          await t.pump(const Duration(seconds: 2));
          await t.tap(find.byKey(const Key('unlock-share')));
          await art(t);
          expect(find.text('COMPARTIR LOGRO'), findsOneWidget);
        },
      );
    });
    testWidgets('F14-05 compartir racha', skip: skip, (t) async {
      await shot(t, 'F14-05', Routes.shareStreak, now: now, before: history, act: art);
    });
    // F15 · Recuperación (fecha por defecto: martes 27 oct 10:00).
    Future<String?> recovery(AppDatabase db) async {
      await seedRecovery(db);
      await seedCheckin(db);
      return Routes.recovery;
    }

    testWidgets('F15-01 hub de recuperación', skip: skip, (t) async {
      await shot(t, 'F15-01', null, before: recovery, act: art);
    });
    testWidgets('F15-02 registro de sueño', skip: skip, (t) async {
      await shot(
        t,
        'F15-02',
        null,
        before: recovery,
        act: (t) async {
          await art(t);
          await t.tap(find.byKey(const Key('rec-sleep')));
          await art(t);
        },
      );
    });
    testWidgets('F15-03 sugerencia de descarga', skip: skip, (t) async {
      await shot(
        t,
        'F15-03',
        null,
        before: (db) async {
          await seedDeload(db);
          await seedCheckin(db);
          return Routes.recovery;
        },
        act: art,
      );
    });
    testWidgets('F15-04 recuperación vacía', skip: skip, (t) async {
      await shot(t, 'F15-04', Routes.recovery, act: art);
    });
  });

  // Fase 5 · Perfil y lesiones (F18) + tutorial (F19).
  group('F18 cuerpo', () {
    Future<void> step(WidgetTester t, int nexts) async {
      await t.tap(textCi('EMPEZAR'));
      await settle(t);
      for (var k = 0; k < nexts; k++) {
        await t.tap(textCi(k == 2 ? 'LISTO, A ENTRENAR' : 'SIGUIENTE'));
        await settle(t);
      }
    }

    Future<String?> knee(AppDatabase db) async {
      await InjuryRepository(
        db,
      ).save(const InjuryMark(zone: 'rodilla_d', severity: 'moderada', chronic: false));
      return null;
    }

    testWidgets('F18-01 perfil rápido', skip: skip, (t) async {
      await shot(t, 'F18-01', null, onboarded: false, act: (t) => step(t, 0));
    });
    testWidgets('F18-03 molestias', skip: skip, (t) async {
      await shot(t, 'F18-03', null, onboarded: false, act: (t) => step(t, 3));
    });
    testWidgets('F18-04 hoja de zona', skip: skip, (t) async {
      await shot(
        t,
        'F18-04',
        null,
        onboarded: false,
        act: (t) async {
          await step(t, 3);
          await t.tap(find.byKey(const Key('zone-rodilla_d')).first);
          await settle(t);
        },
      );
    });
    testWidgets('F18-05 ejercicio con aviso', skip: skip, (t) async {
      await shot(t, 'F18-05', Routes.exercise('squat_back'), before: knee);
    });
    testWidgets('F18-06 planes adaptados', skip: skip, (t) async {
      await shot(t, 'F18-06', Routes.plans, size: const Size(360, 800), before: knee);
    });
    testWidgets('F18-07 ajustes mi cuerpo', skip: skip, (t) async {
      await shot(t, 'F18-07', Routes.injuries, before: knee);
    });
    testWidgets('F19-01 tutorial', skip: skip, (t) => shot(t, 'F19-01', Routes.tutorial));
    testWidgets('F19-06 ayuda kilos', skip: skip, (t) async {
      await shot(
        t,
        'F19-06',
        Routes.today,
        act: (t) async {
          await t.ensureVisible(find.byKey(const Key('help-kilos')));
          await t.tap(find.byKey(const Key('help-kilos')));
          await settle(t);
        },
      );
    });
  });

  // Fase 8 · «Tu plan» y su flujo (F23) a 390×844, como el Figma.
  group('F23 tu plan', () {
    Future<String?> prof(AppDatabase db, {String equipment = 'mancuernas'}) async {
      await db.profileDao.updateProfile(
        UserProfileTableCompanion(
          goal: const Value('musculo'),
          level: const Value('intermedio'),
          daysPerWeek: const Value(4),
          equipmentProfile: Value(equipment),
        ),
      );
      await InjuryRepository(db).save(const InjuryMark(zone: 'rodilla_d', chronic: false));
      return null;
    }

    Future<void> openDay(WidgetTester t, int i) async {
      await t.ensureVisible(find.byKey(Key('build-day-$i')));
      await t.tap(find.byKey(Key('build-day-$i')));
      await settle(t, rounds: 4);
    }

    testWidgets('F23-03 tu plan', skip: skip, (t) async {
      await shot(t, 'F23-03', Routes.buildPlan, before: prof);
    });
    testWidgets('F23-04 hoja equipo', skip: skip, (t) async {
      await shot(
        t,
        'F23-04',
        Routes.buildPlan,
        before: prof,
        act: (t) async {
          await t.tap(find.byKey(const Key('build-equipment')));
          await settle(t);
        },
      );
    });
    testWidgets('F23-05 hoja días', skip: skip, (t) async {
      await shot(
        t,
        'F23-05',
        Routes.buildPlan,
        before: prof,
        act: (t) async {
          await t.tap(find.byKey(const Key('build-days')));
          await settle(t);
        },
      );
    });
    testWidgets('F23-06 detalle del día', skip: skip, (t) async {
      await shot(t, 'F23-06', Routes.buildPlan, before: prof, act: (t) => openDay(t, 1));
    });
    testWidgets('F23-07 alternativas', skip: skip, (t) async {
      await shot(
        t,
        'F23-07',
        Routes.buildPlan,
        before: prof,
        act: (t) async {
          await openDay(t, 1);
          await t.tap(find.byKey(const Key('build-swap-1-2')));
          await settle(t);
        },
      );
    });
    testWidgets('F23-10 pocos ejercicios', skip: skip, (t) async {
      await shot(t, 'F23-10', Routes.buildPlan, before: (db) => prof(db, equipment: 'casa'));
    });
    testWidgets('F23-01 equipo onboarding', skip: skip, (t) async {
      await shot(
        t,
        'F23-01',
        null,
        onboarded: false,
        act: (t) async {
          await t.tap(textCi('EMPEZAR'));
          await settle(t);
          for (final cta in ['SIGUIENTE', 'SIGUIENTE', 'LISTO, A ENTRENAR']) {
            await t.tap(textCi(cta));
            await settle(t);
          }
        },
      );
    });
    testWidgets('F23-02 hoy sin plan', skip: skip, (t) async {
      await shot(t, 'F23-02', Routes.today, before: prof);
    });
    testWidgets('F23-11 perfil', skip: skip, (t) async {
      await shot(t, 'F23-11', Routes.profile, before: prof);
    });
  });
}
