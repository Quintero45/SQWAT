import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/l10n/locale_resolver.dart';
import '../features/notifications/data/notif_repository.dart';
import '../features/onboarding/application/onboarding_controller.dart';
import '../features/splash/splash_overlay.dart';
import '../features/theme/data/theme_prefs.dart';
import '../features/widgets/deep_links.dart';
import '../features/widgets/home_widgets.dart';
import '../l10n/gen/app_localizations.dart';
import 'router.dart';

/// El router vive en un provider: se crea una sola vez y escucha el onboarding.
final routerProvider = Provider<GoRouter>((ref) {
  final refresh = ValueNotifier<bool?>(ref.read(onboardingControllerProvider));
  ref.listen(onboardingControllerProvider, (_, next) => refresh.value = next);
  final router = buildRouter(onboardingDone: () => refresh.value, refresh: refresh);
  ref.onDispose(() {
    router.dispose();
    refresh.dispose();
  });
  return router;
});

class SqwatApp extends ConsumerWidget {
  const SqwatApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Reprograma recordatorios, racha y resumen cuando cambian sus datos (2.7).
    ref.watch(notificationSchedulerProvider);
    // 4.7: widgets de inicio al día y deep links desde widgets / notificaciones.
    ref
      ..watch(homeWidgetSyncProvider)
      ..watch(deepLinksProvider);
    final tp = ref.watch(themePrefsProvider).value ?? const ThemePrefs();
    return MaterialApp.router(
      onGenerateTitle: (c) => AppLocalizations.of(c).appTitle,
      debugShowCheckedModeBanner: false,
      // F09-02: claro/oscuro + acento; MaterialApp anima el cambio.
      theme: tp.theme(Brightness.light),
      darkTheme: tp.theme(Brightness.dark),
      themeMode: tp.followSystem ? ThemeMode.system : (tp.light ? ThemeMode.light : ThemeMode.dark),
      supportedLocales: AppLocalizations.supportedLocales,
      localeResolutionCallback: resolveAppLocale,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      routerConfig: ref.watch(routerProvider),
      // F01-01: splash animado en cada arranque en frío, encima de la ruta inicial.
      builder: (_, child) => SplashOverlay(child: child ?? const SizedBox()),
    );
  }
}
