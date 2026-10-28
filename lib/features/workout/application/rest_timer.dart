import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/feedback/sq_feedback.dart';
import '../../../core/notifications/notifications.dart';

/// Estado del descanso. Se guarda **cuándo termina** (`endsAt`), no "cuánto queda":
/// así, si el sistema congela la app o bloqueas el móvil, al volver la cuenta es exacta.
class RestState {
  const RestState({
    required this.endsAt,
    required this.totalSec,
    required this.title,
    required this.next,
    required this.now,
  });

  final DateTime endsAt;
  final int totalSec;

  /// "Press banca · serie 4 de 4"
  final String title;

  /// "82,5 × 8"
  final String next;
  final DateTime now;

  int get remainingSec {
    final ms = endsAt.difference(now).inMilliseconds;
    return ms <= 0 ? 0 : (ms / 1000).ceil();
  }

  double get progress => totalSec == 0 ? 1 : 1 - remainingSec / totalSec;

  RestState copyWith({DateTime? endsAt, int? totalSec, DateTime? now}) => RestState(
    endsAt: endsAt ?? this.endsAt,
    totalSec: totalSec ?? this.totalSec,
    title: title,
    next: next,
    now: now ?? this.now,
  );
}

/// Título de la notificación: la cuenta atrás bien visible ("DESCANSO · 1:19").
String restNotifTitle(int remainingSec) => 'DESCANSO · ${fmtClock(remainingSec)}';

/// "80 kg × 8" o, sin peso (peso corporal), "8 reps".
String nextSetLabel(double kg, int reps) => kg > 0 ? '${_kg(kg)} kg × $reps' : '$reps reps';

String _kg(double kg) =>
    kg == kg.roundToDouble() ? kg.toStringAsFixed(0) : kg.toStringAsFixed(1).replaceAll('.', ',');

/// "1:24"
String fmtClock(int sec) => '${sec ~/ 60}:${(sec % 60).toString().padLeft(2, '0')}';

/// Temporizador de descanso (tarea 1.18).
///
/// Aprenderás:
/// - Un `Timer.periodic` solo REPINTA; la verdad es `endsAt`.
/// - La notificación persistente la pinta Android con su cronómetro nativo, y sus
///   botones (+15 s, SALTAR) llegan por [SqNotifications.actions].
class RestTimer extends Notifier<RestState?> {
  Timer? _tick;
  StreamSubscription<RestAction>? _actions;

  /// Reloj inyectable para tests.
  static DateTime Function() clock = DateTime.now;

  SqNotifications get _n => ref.read(notificationsProvider);

  @override
  RestState? build() {
    _actions = _n.actions.listen((a) {
      switch (a) {
        case RestAction.sub15:
          add(-15);
        case RestAction.add15:
          add(15);
        case RestAction.skip:
          skip();
        case RestAction.open:
          break;
      }
    });
    ref.onDispose(() {
      _tick?.cancel();
      _actions?.cancel();
    });
    return null;
  }

  /// "Pierna y empuje · 24 min · 9 series" para la notificación "en curso".
  String _session = '';

  void start(int seconds, {required String title, required String next, String session = ''}) {
    if (seconds <= 0) return;
    _session = session;
    final now = clock();
    state = RestState(
      endsAt: now.add(Duration(seconds: seconds)),
      totalSec: seconds,
      title: title,
      next: next,
      now: now,
    );
    _tick?.cancel();
    _tick = Timer.periodic(const Duration(milliseconds: 250), (_) => _onTick());
    _notify();
  }

  void _notify() {
    final s = state;
    if (s == null) return;
    unawaited(
      _n.showRest(
        endsAt: s.endsAt,
        title: restNotifTitle(s.remainingSec),
        body: '${s.title}\nSiguiente: ${s.next}',
        totalSec: s.totalSec,
        remainingSec: s.remainingSec,
        exercise: s.title,
        next: s.next,
        session: _session,
      ),
    );
  }

  void _onTick() {
    final s = state;
    if (s == null) return;
    final next = s.copyWith(now: clock());
    if (next.remainingSec <= 0) {
      _finish(notify: true);
    } else if (next.remainingSec != s.remainingSec) {
      state = next;
      // La cuenta atrás grande va en el título: se actualiza cada segundo.
      _notify();
    }
  }

  /// +15 s (o −15 s con valor negativo). Nunca baja de 0.
  void add(int seconds) {
    final s = state;
    if (s == null) return;
    final now = clock();
    var ends = s.endsAt.add(Duration(seconds: seconds));
    if (ends.isBefore(now)) ends = now;
    state = s.copyWith(endsAt: ends, totalSec: (s.totalSec + seconds).clamp(1, 3600), now: now);
    if (state!.remainingSec <= 0) {
      _finish(notify: false);
    } else {
      _notify();
    }
  }

  void skip() => _finish(notify: false);

  void _finish({required bool notify}) {
    _tick?.cancel();
    _tick = null;
    final s = state;
    state = null;
    if (s == null) return;
    if (notify) {
      unawaited(SqFeedback.restDone());
      unawaited(_n.showRestDone(title: '¡A POR LA SIGUIENTE!', body: 'Siguiente: ${s.next}'));
    } else {
      unawaited(_n.cancelRest());
    }
  }
}

final restTimerProvider = NotifierProvider<RestTimer, RestState?>(RestTimer.new);
