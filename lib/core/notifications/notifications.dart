import 'dart:async';
import 'dart:io' show Platform;
import 'dart:isolate';
import 'dart:ui' show Color, IsolateNameServer;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:timezone/timezone.dart' as tz;

import '../../l10n/gen/app_localizations.dart';
import '../l10n/locale_resolver.dart';

/// Acciones que llegan desde la notificación del descanso (F17-04/05).
enum RestAction { sub15, add15, skip, open }

/// Aviso programado (recordatorio, racha, resumen) listo para el plugin.
class SqScheduled {
  const SqScheduled({
    required this.id,
    required this.at,
    required this.title,
    required this.body,
    this.actions = const [],
    this.snoozeLabel,
  });
  final int id;
  final DateTime at;
  final String title;
  final String body;

  /// Botones que abren la app (EMPEZAR, ENTRENAR, VER RESUMEN).
  final List<String> actions;

  /// Si no es null, añade "POSPONER 1 H" (se resuelve sin abrir la app).
  final String? snoozeLabel;
}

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
    String exercise = '',
    String next = '',
    String session = '',
  });
  Future<void> showRestDone({required String title, required String body});
  Future<void> cancelRest();
  Stream<RestAction> get actions;

  /// F16-03: "NUEVO PR" con COMPARTIR (arte del entreno) y VER (récords).
  Future<void> showPr({required String headline, required String sessionId});

  /// "Fin del descanso" en F16-04: si está apagado no se muestra nada del descanso.
  bool restEnabled = true;

  /// Programa avisos (reemplaza los de [cancelIds] antes).
  Future<void> schedule(List<SqScheduled> items, {required List<int> cancelIds});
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
    String exercise = '',
    String next = '',
    String session = '',
  }) async => shown.add('rest:$title|$body');
  @override
  Future<void> showRestDone({required String title, required String body}) async =>
      shown.add('done:$title');
  @override
  Future<void> cancelRest() async => shown.add('cancel');
  @override
  Future<void> showPr({required String headline, required String sessionId}) async =>
      shown.add('pr:$headline|$sessionId');
  @override
  Stream<RestAction> get actions => _ctrl.stream;

  @override
  bool restEnabled = true;
  final scheduled = <SqScheduled>[];
  @override
  Future<void> schedule(List<SqScheduled> items, {required List<int> cancelIds}) async {
    scheduled
      ..removeWhere((e) => cancelIds.contains(e.id))
      ..addAll(items);
  }

  /// Simula que el usuario toca un botón de la notificación.
  void emit(RestAction a) => _ctrl.add(a);
}

String _clock(int sec) => '${sec ~/ 60}:${(sec % 60).toString().padLeft(2, '0')}';

const _portName = 'sqwat_rest_actions';
const _restId = 7;
const _doneId = 8;
// v2: el canal v1 era de importancia baja y ColorOS lo mandaba a "Silenciadas";
// la importancia de un canal no se puede cambiar después de creado.
/// Textos de las notificaciones (fuera del árbol de widgets: sigue el idioma del sistema).
AppLocalizations get _l => currentAppLocalizations();

const _channelRest = 'sqwat_rest_v2';
const _channelDone = 'sqwat_rest_done';
const _channelReminders = 'sqwat_reminders';
const _snoozeId = 'snooze';
const _snoozeNotifId = 130;

AndroidNotificationDetails _reminderDetails(List<AndroidNotificationAction> actions) =>
    AndroidNotificationDetails(
      _channelReminders,
      _l.nChRem,
      channelDescription: _l.nChRemDesc,
      importance: Importance.high,
      priority: Priority.high,
      category: AndroidNotificationCategory.reminder,
      color: const Color(0xFFC6FF3D),
      largeIcon: const DrawableResourceAndroidBitmap('ic_notif_large'),
      groupKey: 'sqwat',
      actions: actions,
    );

Future<void> _zoned(FlutterLocalNotificationsPlugin p, SqScheduled n, AndroidScheduleMode mode) =>
    p.zonedSchedule(
      id: n.id,
      title: n.title,
      body: n.body,
      // Instante absoluto en UTC: no necesitamos la base de zonas horarias.
      scheduledDate: tz.TZDateTime.from(n.at.toUtc(), tz.UTC),
      notificationDetails: NotificationDetails(
        android: _reminderDetails([
          for (final a in n.actions) AndroidNotificationAction('open', a, showsUserInterface: true),
          if (n.snoozeLabel != null) AndroidNotificationAction(_snoozeId, n.snoozeLabel!),
        ]),
      ),
      androidScheduleMode: mode,
      payload: '${n.title}\u0001${n.body}',
    );

/// POSPONER 1 H: vuelve a programar el mismo aviso dentro de una hora.
Future<void> _snooze(FlutterLocalNotificationsPlugin p, NotificationResponse r) async {
  final parts = (r.payload ?? '').split('\u0001');
  if (r.id != null) await p.cancel(id: r.id!);
  final android = p.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
  final exact = await android?.canScheduleExactNotifications() ?? false;
  await _zoned(
    p,
    SqScheduled(
      id: _snoozeNotifId,
      at: DateTime.now().add(const Duration(hours: 1)),
      title: parts.first,
      body: parts.length > 1 ? parts[1] : '',
    ),
    exact ? AndroidScheduleMode.exactAllowWhileIdle : AndroidScheduleMode.inexactAllowWhileIdle,
  );
}

RestAction? _parse(String? id) => switch (id) {
  'sub15' => RestAction.sub15,
  'add15' => RestAction.add15,
  'skip' => RestAction.skip,
  _ => null,
};

/// Se ejecuta en un isolate de fondo cuando se toca un botón sin abrir la app.
@pragma('vm:entry-point')
Future<void> sqNotificationBackgroundTap(NotificationResponse r) async {
  if (r.actionId == _snoozeId) {
    final p = FlutterLocalNotificationsPlugin();
    await p.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@drawable/ic_stat_sqwat'),
      ),
    );
    await _snooze(p, r);
    return;
  }
  final a = _parse(r.actionId);
  if (a == null) return;
  IsolateNameServer.lookupPortByName(_portName)?.send(a.index);
}

class LocalNotifications implements SqNotifications {
  final _plugin = FlutterLocalNotificationsPlugin();
  final _ctrl = StreamController<RestAction>.broadcast();
  final _port = ReceivePort();
  bool _ready = false;

  /// Vista nativa del descanso (RestService.kt). Si falla, plan B con el plugin.
  static const _rest = MethodChannel('sqwat/rest');
  bool _native = true;

  AndroidFlutterLocalNotificationsPlugin? get _android =>
      _plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();

  @override
  Future<void> init() async {
    if (_ready) return;
    _ready = true;
    IsolateNameServer.removePortNameMapping(_portName);
    IsolateNameServer.registerPortWithName(_port.sendPort, _portName);
    _port.listen((i) => _ctrl.add(RestAction.values[i as int]));
    _rest.setMethodCallHandler((call) async {
      if (call.method == 'action') {
        final a = _parse(call.arguments as String?);
        if (a != null) _ctrl.add(a);
      }
    });
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@drawable/ic_stat_sqwat'),
      ),
      onDidReceiveNotificationResponse: (r) {
        if (r.actionId == _snoozeId) {
          unawaited(_snooze(_plugin, r));
          return;
        }
        _ctrl.add(_parse(r.actionId) ?? RestAction.open);
      },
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
  bool restEnabled = true;

  @override
  Future<void> schedule(List<SqScheduled> items, {required List<int> cancelIds}) async {
    await init();
    for (final id in cancelIds) {
      await _plugin.cancel(id: id);
    }
    // Exactas si el sistema lo permite (Android 14 lo apaga por defecto); si no, inexactas
    // (pueden llegar unos minutos tarde en reposo profundo).
    final exact = await _android?.canScheduleExactNotifications() ?? false;
    final mode = exact
        ? AndroidScheduleMode.exactAllowWhileIdle
        : AndroidScheduleMode.inexactAllowWhileIdle;
    for (final n in items) {
      try {
        await _zoned(_plugin, n, mode);
      } catch (e) {
        debugPrint('schedule ${n.id}: $e');
      }
    }
  }

  /// Pide el permiso de alarmas exactas (abre Ajustes en Android 14+).
  Future<void> requestExact() async => _android?.requestExactAlarmsPermission();

  @override
  Future<void> showRest({
    required DateTime endsAt,
    required String title,
    required String body,
    int totalSec = 0,
    int remainingSec = 0,
    String exercise = '',
    String next = '',
    String session = '',
  }) async {
    if (!restEnabled) return;
    await init();
    if (_native) {
      try {
        await _rest.invokeMethod<bool>('show', {
          'endsAt': endsAt.millisecondsSinceEpoch,
          'total': totalSec,
          'exercise': exercise.isEmpty ? body : exercise,
          'next': next.replaceAll(' kg', ''),
          'nextKicker': _l.nNext,
          'of': _l.nOf(_clock(totalSec)),
          'sub': _l.nSub,
          'add': _l.nAdd,
          'skip': _l.nSkip,
          'session': session,
          'header': _l.nRestHeader,
        });
        return;
      } catch (e) {
        debugPrint('rest nativo: $e');
        _native = false;
      }
    }
    final details = AndroidNotificationDetails(
      _channelRest,
      _l.nChRest,
      channelDescription: _l.nChRestDesc,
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
      actions: [
        AndroidNotificationAction('sub15', _l.nSubShort, cancelNotification: false),
        AndroidNotificationAction('add15', _l.nAddShort, cancelNotification: false),
        AndroidNotificationAction('skip', _l.nSkip),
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
    if (!restEnabled) return;
    await _plugin.show(
      id: _doneId,
      title: title,
      body: body,
      notificationDetails: NotificationDetails(
        android: AndroidNotificationDetails(
          _channelDone,
          _l.nChDone,
          channelDescription: _l.nChDoneDesc,
          importance: Importance.high,
          priority: Priority.high,
          category: AndroidNotificationCategory.alarm,
          visibility: NotificationVisibility.public,
          color: const Color(0xFFC6FF3D),
          largeIcon: const DrawableResourceAndroidBitmap('ic_notif_large'),
          timeoutAfter: 15000,
        ),
      ),
    );
  }

  @override
  Future<void> showPr({required String headline, required String sessionId}) async {
    await init();
    try {
      await _rest.invokeMethod<bool>('pr', {
        'headline': headline,
        'session': sessionId,
        'kicker': _l.nPrKicker,
        'share': _l.nShare,
        'view': _l.nView,
      });
    } catch (e) {
      debugPrint('pr: $e');
    }
  }

  @override
  Future<void> cancelRest() async {
    if (!_ready) return;
    if (_native) {
      try {
        await _rest.invokeMethod<bool>('stop');
      } catch (_) {}
    }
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
