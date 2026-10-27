import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import '../features/achievements/presentation/achievements_page.dart';
import '../features/onboarding/presentation/onboarding_page.dart';
import '../features/profile/presentation/profile_page.dart';
import '../features/progress/presentation/progress_page.dart';
import '../features/routines/presentation/workouts_page.dart';
import '../features/today/presentation/today_page.dart';
import 'shell_page.dart';

/// Rutas con nombre: así nadie escribe '/hoy' a mano en las pantallas.
abstract final class Routes {
  static const onboarding = '/bienvenida';
  static const today = '/hoy';
  static const workouts = '/entrenos';
  static const progress = '/progreso';
  static const achievements = '/logros';
  static const profile = '/perfil';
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
  String initialLocation = Routes.today,
}) {
  return GoRouter(
    initialLocation: initialLocation,
    refreshListenable: refresh,
    redirect: (context, state) {
      final done = onboardingDone();
      if (done == null) return null; // aún cargando: no movemos al usuario
      final inOnboarding = state.matchedLocation == Routes.onboarding;
      if (!done && !inOnboarding) return Routes.onboarding;
      if (done && inOnboarding) return Routes.today;
      return null;
    },
    routes: [
      GoRoute(path: '/', redirect: (_, _) => Routes.today),
      GoRoute(path: Routes.onboarding, builder: (_, _) => const OnboardingPage()),
      StatefulShellRoute.indexedStack(
        builder: (_, _, shell) => ShellPage(shell: shell),
        branches: [
          _branch(Routes.today, const TodayPage()),
          _branch(Routes.workouts, const WorkoutsPage()),
          _branch(Routes.progress, const ProgressPage()),
          _branch(Routes.achievements, const AchievementsPage()),
          _branch(Routes.profile, const ProfilePage()),
        ],
      ),
    ],
  );
}

StatefulShellBranch _branch(String path, Widget page) => StatefulShellBranch(
  routes: [GoRoute(path: path, builder: (_, _) => page)],
);
