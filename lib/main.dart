import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';

import 'app/app.dart';
import 'core/db/app_database.dart';
import 'core/db/db_providers.dart';
import 'core/db/open_connection.dart';
import 'core/db/seed/seed_loader.dart';
import 'core/errors/error_handling.dart';
import 'core/feedback/audio_player.dart';
import 'core/feedback/feedback_settings.dart';
import 'core/feedback/sq_feedback.dart';
import 'core/notifications/notifications.dart';
import 'features/achievements/data/achievements_repository.dart';
import 'features/backup/data/backup_service.dart';
import 'features/plans/data/plan_seeder.dart';

/// Arranque: abre la BD, aplica el seed (solo si hace falta), carga los ajustes de
/// sonido/vibración, prepara las notificaciones e inyecta todo.
/// Mientras tanto Android muestra el splash nativo (F01-01).
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SqErrors.install();
  final db = AppDatabase(openAppConnection());
  await SeedLoader(db, () => rootBundle.loadString('assets/seed/seed_v1.json')).run();
  await PlanSeeder(db).run();
  await loadFeedbackSettings(db);
  // Logros ya merecidos (p. ej. al actualizar desde 0.1): se guardan sin modal.
  try {
    await AchievementsRepository(db).sync(seen: true);
  } on Object catch (e) {
    debugPrint('achievements backfill: $e');
  }
  // Copia automática semanal (2.8), sin bloquear el arranque.
  unawaited(
    maybeAutoBackup(db, getApplicationSupportDirectory, DateTime.now()).catchError((Object e) {
      debugPrint('auto backup: $e');
      return null;
    }),
  );
  SqFeedback.player = AudioplayersSoundPlayer();
  SqFeedback.vibrator = PackageVibrator();
  final SqNotifications notifications = Platform.isAndroid
      ? LocalNotifications()
      : NoopNotifications();
  try {
    await notifications.init();
  } on Object catch (e) {
    debugPrint('notifications init: $e');
  }
  runApp(
    ProviderScope(
      overrides: [
        databaseProvider.overrideWithValue(db),
        notificationsProvider.overrideWithValue(notifications),
      ],
      child: const SqwatApp(),
    ),
  );
}
