import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/tools_math.dart';

/// Calentamiento listo para añadir al entreno activo (F12-04 → logger).
///
/// Aprenderás: un "buzón" entre pantallas. La calculadora deja aquí las series y
/// el controlador del entreno las recoge (aunque aún no estuviera montado).
class PendingWarmup {
  const PendingWarmup({required this.sessionId, required this.exerciseId, required this.sets});

  final String sessionId;
  final String exerciseId;
  final List<WarmupSet> sets;
}

class PendingWarmupNotifier extends Notifier<PendingWarmup?> {
  @override
  PendingWarmup? build() => null;

  void put(PendingWarmup w) => state = w;

  void clear() => state = null;
}

final pendingWarmupProvider = NotifierProvider<PendingWarmupNotifier, PendingWarmup?>(
  PendingWarmupNotifier.new,
);
