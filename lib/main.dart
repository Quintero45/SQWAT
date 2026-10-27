import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/app.dart';
import 'core/db/app_database.dart';
import 'core/db/db_providers.dart';
import 'core/db/open_connection.dart';
import 'core/db/seed/seed_loader.dart';

/// Arranque: abre la BD, aplica el seed (solo si hace falta) e inyecta la BD.
/// Mientras tanto Android muestra el splash nativo color Ink.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final db = AppDatabase(openAppConnection());
  await SeedLoader(db, () => rootBundle.loadString('assets/seed/seed_v1.json')).run();
  runApp(
    ProviderScope(overrides: [databaseProvider.overrideWithValue(db)], child: const SqwatApp()),
  );
}
