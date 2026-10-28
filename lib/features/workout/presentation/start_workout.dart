import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../../core/feedback/sq_feedback.dart';
import '../data/workout_repository.dart';

/// "Empezar" (tarea 1.21): crea la sesión (o reutiliza la activa) y abre el logger.
Future<void> startWorkout(BuildContext context, WidgetRef ref, String? routineId) async {
  final router = GoRouter.of(context);
  final id = await ref.read(workoutRepositoryProvider).start(routineId);
  unawaitedTap();
  await router.push<void>(Routes.workout(id));
}

/// Pequeño "tic" háptico al arrancar.
void unawaitedTap() => SqFeedback.tap();
