import 'dart:async';
import 'dart:io' show Platform;
import 'dart:isolate';
import 'dart:ui' show Color, IsolateNameServer;

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Acciones que llegan desde la notificación del descanso (F17-04/05).
enum RestAction { sub15, add15, skip, open }

/// Notificaciones de SQWAT (tarea 1.20).
///
/// Aprenderás:
/// - Android 13+ exige pedir `POST_NOTIFICATIONS` en tiempo de ejecución; lo hacemos
///   en el onboarding (F01-06) con contexto, y si se niega la app sigue funcionando.
/// - Un **foreground service** mantiene vivo el proceso durante el descanso, así el
///   temporizador sigue aunque bloquees el móvil.
/// - La cuenta atrás la pinta Android (`chronometerCountDown` + `when` = endsAt):
///   no hay que actualizar la notificación cada segundo.
/// - Los botones (+15 s, SALTAR) se ejecutan en un isolate de fondo; los reenviamos
///   al isolate principal por un `SendPort` registrado con nombre.
abstract class SqNotifications {
  Future<void> init();
  Future<bool> requestPermission();
  Future<void> showRest({
    required DateTime endsAt,
    required String title,
    required String body,
    int totalSec = 0,
    int remainingSec = 0,
  });
  Future<void> showRestDone({required String title, required String body});
  Future<void> cancelRest();
  Stream<RestAction> get actions;
}

/// Implementación vacía: tests, escritorio y plataformas sin soporte.
class NoopNotifications implements SqNotifications {
  final _ctrl = StreamController<RestAction>.broadcast();
  final shown = <String>[];

  @override
  Future<void> init() async {}
  @override
  Future<bool> requestPermission() async => false;
  @override
  Future<void> showRest({
    required DateTime endsAt,
    required String title,
    required String body,
    int totalSec = 0,
    int remainingSec = 0,
  }) async => shown.add('rest:$title|$body');
  @override
  Future<void> showRestDone({required String title, required String body}) async =>
      shown.add('done:$title');
  @override
  Future<void> cancelRest() async => shown.add('cancel');
  @override
  Stream<RestAction> get actions => _ctrl.stream;

  /// Simula que el usuario toca un botón de la notificación.
  void emit(RestAction a) => _ctrl.add(a);
}

const _portName = 'sqwat_rest_actions';
const _restId = 7;
const _doneId = 8;
// v2: el canal v1 era de importancia baja y ColorOS lo mandaba a "Silenciadas";
// la importancia de un canal no se puede cambiar después de creado.
const _channelRest = 'sqwat_rest_v2';
const _channelDone = 'sqwat_rest_done';

RestAction? _parse(String? id) => switch (id) {
  'sub15' => RestAction.sub15,
  'add15' => RestAction.add15,
  'skip' => RestAction.skip,
  _ => null,
};

/// Se ejecuta en un isolate de fondo cuando se toca un botón sin abrir la app.
@pragma('vm:entry-point')
void sqNotificationBackgroundTap(NotificationResponse r) {
  final a = _parse(r.actionId);
  if (a == null) return;
  IsolateNameServer.lookupPortByName(_portName)?.send(a.index);
}

class LocalNotifications implements SqNotifications {
  final _plugin = FlutterLocalNotificationsPlugin();
  final _ctrl = StreamController<RestAction>.broadcast();
  final _port = ReceivePort();
  bool _ready = false;

  AndroidFlutterLocalNotificationsPlugin? get _android =>
      _plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();

  @override
  Future<void> init() async {
    if (_ready) return;
    _ready = true;
    IsolateNameServer.removePortNameMapping(_portName);
    IsolateNameServer.registerPortWithName(_port.sendPort, _portName);
    _port.listen((i) => _ctrl.add(RestAction.values[i as int]));
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@drawable/ic_stat_sqwat'),
      ),
      onDidReceiveNotificationResponse: (r) => _ctrl.add(_parse(r.actionId) ?? RestAction.open),
      onDidReceiveBackgroundNotificationResponse: sqNotificationBackgroundTap,
    );
  }

  @override
  Future<bool> requestPermission() async {
    await init();
    return await _android?.requestNotificationsPermission() ?? false;
  }

  bool _fgsStarted = false;

  @override
  Future<void> showRest({
    required DateTime endsAt,
    required String title,
    required String body,
    int totalSec = 0,
    int remainingSec = 0,
  }) async {
    await init();
    final details = AndroidNotificationDetails(
      _channelRest,
      'Descanso entre series',
      channelDescription: 'Cuenta atrás visible también con el móvil bloqueado',
      importance: Importance.high,
      priority: Priority.high,
      category: AndroidNotificationCategory.stopwatch,
      visibility: NotificationVisibility.public,
      ongoing: true,
      autoCancel: false,
      onlyAlertOnce: true,
      playSound: false,
      enableVibration: false,
      when: endsAt.millisecondsSinceEpoch,
      usesChronometer: true,
      chronometerCountDown: true,
      // Volt de SQWAT; `colorized` pinta el fondo (Android lo permite en servicios en primer plano).
      color: const Color(0xFFC6FF3D),
      colorized: true,
      largeIcon: const DrawableResourceAndroidBitmap('ic_notif_large'),
      showProgress: totalSec > 0,
      maxProgress: totalSec,
      progress: (totalSec - remainingSec).clamp(0, totalSec),
      styleInformation: BigTextStyleInformation(body, contentTitle: title),
      timeoutAfter: endsAt.difference(DateTime.now()).inMilliseconds + 1500,
      actions: const [
        AndroidNotificationAction('sub15', '−15 s', cancelNotification: false),
        AndroidNotificationAction('add15', '+15 s', cancelNotification: false),
        AndroidNotificationAction('skip', 'SALTAR'),
      ],
    );
    if (_fgsStarted) {
      // Ya hay servicio: solo se actualiza (mismo id, sin volver a sonar).
      await _plugin.show(
        id: _restId,
        title: title,
        body: body,
        notificationDetails: NotificationDetails(android: details),
      );
      return;
    }
    try {
      await _android?.startForegroundService(
        id: _restId,
        title: title,
        body: body,
        notificationDetails: details,
        startType: AndroidServiceStartType.startNotSticky,
        foregroundServiceTypes: {AndroidServiceForegroundType.foregroundServiceTypeSpecialUse},
      );
      _fgsStarted = true;
    } catch (e) {
      // Sin permiso o servicio no disponible: notificación normal como plan B.
      debugPrint('foreground service: $e');
      await _plugin.show(
        id: _restId,
        title: title,
        body: body,
        notificationDetails: NotificationDetails(android: details),
      );
    }
  }

  @override
  Future<void> showRestDone({required String title, required String body}) async {
    await cancelRest();
    await _plugin.show(
      id: _doneId,
      title: title,
      body: body,
      notificationDetails: const NotificationDetails(
        android: AndroidNotificationDetails(
          _channelDone,
          'Fin del descanso',
          channelDescription: 'Aviso cuando toca la siguiente serie',
          importance: Importance.high,
          priority: Priority.high,
          category: AndroidNotificationCategory.alarm,
          visibility: NotificationVisibility.public,
          color: Color(0xFFC6FF3D),
          largeIcon: DrawableResourceAndroidBitmap('ic_notif_large'),
          timeoutAfter: 15000,
        ),
      ),
    );
  }

  @override
  Future<void> cancelRest() async {
    if (!_ready) return;
    _fgsStarted = false;
    try {
      await _android?.stopForegroundService();
    } catch (_) {}
    await _plugin.cancel(id: _restId);
  }

  @override
  Stream<RestAction> get actions => _ctrl.stream;
}

/// Solo Android usa el plugin real; en tests (host Linux) es un no-op.
final notificationsProvider = Provider<SqNotifications>(
  (ref) => !kIsWeb && Platform.isAndroid ? LocalNotifications() : NoopNotifications(),
);
