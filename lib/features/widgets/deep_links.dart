import 'dart:async';
import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/app.dart';
import '../../app/router.dart';
import '../workout/data/workout_repository.dart';

/// Rutas raíz de las pestañas: se abren con `go` (no se apilan).
const _tabs = {Routes.today, Routes.workouts, Routes.progress, Routes.achievements, Routes.profile};

/// Abre una ruta que llega de un widget o una notificación (sqwat://open?to=/ruta).
/// `/start/<rutina>` empieza el entreno directamente (widget 4×2 → EMPEZAR).
Future<void> openDeepLink(Ref ref, String to) async {
  final router = ref.read(routerProvider);
  if (to.startsWith('/start/')) {
    final active = await ref.read(workoutRepositoryProvider).activeSession();
    final id = active?.id ?? await ref.read(workoutRepositoryProvider).start(to.substring(7));
    router.go(Routes.today);
    unawaited(router.push(Routes.workout(id)));
    return;
  }
  if (_tabs.contains(to)) {
    router.go(to);
  } else {
    router.go(Routes.today);
    unawaited(router.push(to));
  }
}

final deepLinksProvider = Provider<void>((ref) {
  if (kIsWeb || !Platform.isAndroid) return;
  const ch = MethodChannel('sqwat/link');
  ch.setMethodCallHandler((call) async {
    if (call.method == 'open') await openDeepLink(ref, call.arguments as String);
  });
  // Arranque en frío desde el widget: espera al primer frame del router.
  Future<void>.delayed(const Duration(milliseconds: 900), () async {
    try {
      final to = await ch.invokeMethod<String>('initial');
      if (to != null && to.isNotEmpty) await openDeepLink(ref, to);
    } catch (e) {
      debugPrint('deep link: $e');
    }
  });
});
