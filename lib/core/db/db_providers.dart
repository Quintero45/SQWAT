import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_database.dart';

/// La BD como dependencia inyectable.
///
/// Aprenderás (inyección de dependencias): nadie hace `AppDatabase(...)` dentro
/// de una pantalla. `main.dart` crea la BD real y la "inyecta" con
/// `databaseProvider.overrideWithValue(db)`; los tests inyectan una en memoria.
final databaseProvider = Provider<AppDatabase>(
  (ref) => throw UnimplementedError('databaseProvider debe sobrescribirse en ProviderScope'),
);
