import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import '../features/achievements/presentation/achievements_page.dart';
import '../features/backup/presentation/backup_page.dart';
import '../features/backup/presentation/import_page.dart';
import '../features/body/presentation/body_page.dart';
import '../features/gym/presentation/gym_page.dart';
import '../features/help/presentation/tutorial.dart';
import '../features/injuries/presentation/injury_pages.dart';
import '../features/library/presentation/exercise_detail_page.dart';
import '../features/notifications/presentation/notifications_page.dart';
import '../features/onboarding/presentation/onboarding_page.dart';
import '../features/plans/presentation/build_plan_page.dart';
import '../features/plans/presentation/plans_pages.dart';
import '../features/profile/presentation/profile_page.dart';
import '../features/progress/presentation/progress_detail_pages.dart';
import '../features/progress/presentation/progress_page.dart';
import '../features/recovery/presentation/recovery_page.dart';
import '../features/routines/presentation/routine_builder_page.dart';
import '../features/routines/presentation/routine_detail_page.dart';
import '../features/routines/presentation/routine_summary_page.dart';
import '../features/routines/presentation/workouts_page.dart';
import '../features/share/presentation/share_pages.dart';
import '../features/share/presentation/share_style_page.dart';
import '../features/stats/presentation/muscle_sets_page.dart';
import '../features/streak/presentation/streak_page.dart';
import '../features/theme/presentation/theme_page.dart';
import '../features/today/presentation/today_page.dart';
import '../features/tools/presentation/tools_pages.dart';
import '../features/workout/presentation/progression_settings_page.dart';
import '../features/workout/presentation/summary_page.dart';
import '../features/workout/presentation/workout_page.dart';
import 'shell_page.dart';
import 'theme/sqwat_tokens.dart';

/// Rutas con nombre: así nadie escribe '/hoy' a mano en las pantallas.
abstract final class Routes {
  static const onboarding = '/bienvenida';
  static const today = '/hoy';
  static const workouts = '/entrenos';
  static const progress = '/progreso';
  static String body([String tab = 'weight']) => '/progreso/cuerpo?tab=$tab';
  static const prs = '/progreso/prs';
  static const calendar = '/progreso/calendario';
  static const muscleSets = '/progreso/musculos';
  static const history = '/progreso/historial';
  static const recovery = '/progreso/recuperacion';
  static const achievements = '/logros';
  static const profile = '/perfil';
  static const streak = '/logros/racha';
  static const notifications = '/perfil/notificaciones';
  static const backup = '/perfil/copia';
  static const importer = '/perfil/importar';
  static const theme = '/perfil/tema';
  static const progression = '/perfil/progresion';
  static const bodyProfile = '/perfil/cuerpo';
  static const injuries = '/perfil/lesiones';
  static const tutorial = '/perfil/tutorial';

  // Subrutas de Entrenos (se abren encima, sin barra inferior).
  static const newRoutine = '/entrenos/rutina/nueva';
  static String routine(String id) => '/entrenos/rutina/$id';
  static String routineSummary(String id) => '/entrenos/rutina/$id/resumen';
  static String editRoutine(String id) => '/entrenos/rutina/$id/editar';
  static String exercise(String id) => '/entrenos/ejercicio/$id';
  static const tools = '/hoy/herramientas';
  static const toolOneRm = '/hoy/herramientas/1rm';
  static const toolRest = '/hoy/herramientas/descanso';
  static String toolPlates([double? kg]) =>
      '/hoy/herramientas/discos${kg == null ? '' : '?kg=${kg.toString()}'}';
  static String toolWarmup({
    String? exerciseId,
    double? kg,
    int? reps,
    int? sets,
    String? sessionId,
  }) => Uri(
    path: '/hoy/herramientas/calentamiento',
    queryParameters: {
      'ex': ?exerciseId,
      if (kg != null) 'kg': '$kg',
      if (reps != null) 'reps': '$reps',
      if (sets != null) 'sets': '$sets',
      'session': ?sessionId,
    },
  ).toString().replaceAll(RegExp(r'\?$'), '');
  static const plans = '/entrenos/planes';
  static const activePlan = '/entrenos/planes/activo';
  static const buildPlan = '/entrenos/planes/armar';
  static String plan(String id) => '/entrenos/planes/$id';

  // Entreno en curso y su resumen (pantalla completa, fuera de las pestañas).
  static String workout(String sessionId) => '/entreno/$sessionId';
  static String summary(String sessionId) => '/entreno/$sessionId/resumen';
  static String gym(String sessionId) => '/entreno/$sessionId/gimnasio';

  // Compartir como imagen (F14), pantalla completa.
  static String shareWorkout(String sessionId) => '/compartir/entreno/$sessionId';
  static String shareWorkoutOptions(String sessionId) => '/compartir/entreno/$sessionId/opciones';
  static String shareWorkoutStyle(String sessionId) => '/compartir/entreno/$sessionId/estilo';
  static String shareAchievement(String id) => '/compartir/logro/$id';
  static const shareStreak = '/compartir/racha';
}

/// Construye el router.
///
/// Aprenderás:
/// - Navegación declarativa: describes QUÉ rutas existen; go_router decide qué mostrar.
/// - `redirect` es la "guarda": si no has hecho el onboarding, te manda a él.
/// - `refreshListenable` re-evalúa la guarda cuando cambia el estado.
/// - Deep links: `sqwat://.../hoy` abre directamente la pestaña (útil para notificaciones).
GoRouter buildRouter({
  required bool? Function() onboardingDone,
  required Listenable refresh,
  String initialLocation = '/',
}) {
  // Navegador raíz: las pantallas de detalle lo usan para tapar la barra inferior.
  final rootNavigatorKey = GlobalKey<NavigatorState>();
  return GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: initialLocation,
    refreshListenable: refresh,
    redirect: (context, state) {
      final done = onboardingDone();
      // Aún cargando el perfil: nos quedamos en '/' (pantalla vacía color Ink).
      // Así no se monta la barra inferior para luego quitarla si toca onboarding.
      if (done == null) return null;
      final loc = state.matchedLocation;
      final inOnboarding = loc == Routes.onboarding;
      if (!done && !inOnboarding) return Routes.onboarding;
      if (done && (inOnboarding || loc == '/')) return Routes.today;
      return null;
    },
    routes: [
      GoRoute(path: '/', builder: (_, _) => const _Splash()),
      GoRoute(path: Routes.onboarding, builder: (_, _) => const OnboardingPage()),
      GoRoute(
        path: '/entreno/:id',
        builder: (_, s) => WorkoutPage(sessionId: s.pathParameters['id']!),
        routes: [
          GoRoute(
            path: 'resumen',
            builder: (_, s) => SummaryPage(sessionId: s.pathParameters['id']!),
          ),
          GoRoute(
            path: 'gimnasio',
            builder: (_, s) => GymPage(sessionId: s.pathParameters['id']!),
          ),
        ],
      ),
      GoRoute(
        path: '/compartir/entreno/:id',
        builder: (_, s) => WorkoutSharePage(sessionId: s.pathParameters['id']!),
        routes: [
          GoRoute(
            path: 'opciones',
            builder: (_, s) => ShareOptionsPage(sessionId: s.pathParameters['id']!),
          ),
          GoRoute(
            path: 'estilo',
            builder: (_, s) => ShareStylePage(sessionId: s.pathParameters['id']!),
          ),
        ],
      ),
      GoRoute(
        path: '/compartir/logro/:id',
        builder: (_, s) => AchievementSharePage(id: s.pathParameters['id']!),
      ),
      GoRoute(path: Routes.shareStreak, builder: (_, _) => const StreakSharePage()),
      StatefulShellRoute.indexedStack(
        builder: (_, _, shell) => ShellPage(shell: shell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.today,
                builder: (_, _) => const TodayPage(),
                routes: [
                  GoRoute(
                    path: 'herramientas',
                    builder: (_, _) => const ToolsPage(),
                    routes: [
                      GoRoute(
                        path: '1rm',
                        parentNavigatorKey: rootNavigatorKey,
                        builder: (_, _) => const OneRmPage(),
                      ),
                      GoRoute(
                        path: 'discos',
                        parentNavigatorKey: rootNavigatorKey,
                        builder: (_, s) => PlatesPage(
                          initialKg: double.tryParse(s.uri.queryParameters['kg'] ?? ''),
                        ),
                      ),
                      GoRoute(
                        path: 'calentamiento',
                        parentNavigatorKey: rootNavigatorKey,
                        builder: (_, s) {
                          final q = s.uri.queryParameters;
                          return WarmupPage(
                            exerciseId: q['ex'],
                            kg: double.tryParse(q['kg'] ?? ''),
                            reps: int.tryParse(q['reps'] ?? ''),
                            sets: int.tryParse(q['sets'] ?? ''),
                            sessionId: q['session'],
                          );
                        },
                      ),
                      GoRoute(
                        path: 'descanso',
                        parentNavigatorKey: rootNavigatorKey,
                        builder: (_, _) => const RestToolPage(),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.workouts,
                builder: (_, _) => const WorkoutsPage(),
                routes: [
                  // 'nueva' va ANTES que ':id' para que no se interprete como un id.
                  GoRoute(
                    path: 'rutina/nueva',
                    parentNavigatorKey: rootNavigatorKey,
                    builder: (_, _) => const RoutineBuilderPage(),
                  ),
                  GoRoute(
                    path: 'rutina/:id',
                    parentNavigatorKey: rootNavigatorKey,
                    builder: (_, s) => RoutineDetailPage(routineId: s.pathParameters['id']!),
                    routes: [
                      GoRoute(
                        path: 'resumen',
                        parentNavigatorKey: rootNavigatorKey,
                        builder: (_, s) => RoutineSummaryPage(routineId: s.pathParameters['id']!),
                      ),
                      GoRoute(
                        path: 'editar',
                        parentNavigatorKey: rootNavigatorKey,
                        builder: (_, s) => RoutineBuilderPage(routineId: s.pathParameters['id']),
                      ),
                    ],
                  ),
                  GoRoute(
                    path: 'planes',
                    builder: (_, _) => const PlansPage(),
                    routes: [
                      // 'activo' va ANTES que ':id'.
                      GoRoute(path: 'activo', builder: (_, _) => const ActivePlanPage()),
                      GoRoute(
                        path: 'armar',
                        parentNavigatorKey: rootNavigatorKey,
                        builder: (_, _) => const BuildPlanPage(),
                      ),
                      GoRoute(
                        path: ':id',
                        parentNavigatorKey: rootNavigatorKey,
                        builder: (_, s) => PlanDetailPage(planId: s.pathParameters['id']!),
                      ),
                    ],
                  ),
                  GoRoute(
                    path: 'ejercicio/:id',
                    parentNavigatorKey: rootNavigatorKey,
                    builder: (_, s) => ExerciseDetailPage(exerciseId: s.pathParameters['id']!),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.progress,
                builder: (_, _) => const ProgressPage(),
                routes: [
                  GoRoute(path: 'prs', builder: (_, _) => const PrsPage()),
                  GoRoute(path: 'musculos', builder: (_, _) => const MuscleSetsPage()),
                  GoRoute(path: 'calendario', builder: (_, _) => const CalendarPage()),
                  GoRoute(path: 'historial', builder: (_, _) => const HistoryPage()),
                  GoRoute(path: 'recuperacion', builder: (_, _) => const RecoveryPage()),
                  GoRoute(
                    path: 'cuerpo',
                    builder: (_, s) => BodyPage(
                      initial: BodyTab.values.firstWhere(
                        (t) => t.name == s.uri.queryParameters['tab'],
                        orElse: () => BodyTab.weight,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.achievements,
                builder: (_, _) => const AchievementsPage(),
                routes: [
                  GoRoute(
                    path: 'racha',
                    parentNavigatorKey: rootNavigatorKey,
                    builder: (_, _) => const StreakPage(),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.profile,
                builder: (_, _) => const ProfilePage(),
                routes: [
                  GoRoute(
                    path: 'notificaciones',
                    parentNavigatorKey: rootNavigatorKey,
                    builder: (_, _) => const NotificationsPage(),
                  ),
                  GoRoute(
                    path: 'copia',
                    parentNavigatorKey: rootNavigatorKey,
                    builder: (_, _) => const BackupPage(),
                  ),
                  GoRoute(
                    path: 'importar',
                    parentNavigatorKey: rootNavigatorKey,
                    builder: (_, _) => const ImportPage(),
                  ),
                  GoRoute(
                    path: 'progresion',
                    parentNavigatorKey: rootNavigatorKey,
                    builder: (_, _) => const ProgressionSettingsPage(),
                  ),
                  GoRoute(
                    path: 'cuerpo',
                    parentNavigatorKey: rootNavigatorKey,
                    builder: (_, _) => const BodyProfilePage(),
                  ),
                  GoRoute(
                    path: 'lesiones',
                    parentNavigatorKey: rootNavigatorKey,
                    builder: (_, _) => const InjuriesPage(),
                  ),
                  GoRoute(
                    path: 'tutorial',
                    parentNavigatorKey: rootNavigatorKey,
                    builder: (_, _) => const TutorialPage(),
                  ),
                  GoRoute(
                    path: 'tema',
                    parentNavigatorKey: rootNavigatorKey,
                    builder: (_, _) => const ThemePage(),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
  );
}

/// Pantalla de espera mientras se lee el perfil (unos milisegundos).
class _Splash extends StatelessWidget {
  const _Splash();

  @override
  Widget build(BuildContext context) => const ColoredBox(color: SqPalette.ink950);
}
