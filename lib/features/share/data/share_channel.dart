import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';

/// Destinos de la hoja F14-03, en el orden que pidió Miller.
enum ShareTarget { stories, whatsapp, save, instagram, x, more }

enum ShareOutcome { sent, saved, notInstalled, failed }

/// Tarea 4.3: enviar el PNG a una app concreta o guardarlo en la galería.
///
/// Aprenderás:
/// - Un `MethodChannel` propio ('sqwat/share') para lo que ningún paquete hace bien:
///   el intent de Historias de Instagram (`com.instagram.share.ADD_TO_STORY`), abrir
///   WhatsApp directamente y guardar en la galería con MediaStore (sin permisos en
///   Android 10+).
/// - `share_plus` para "Más": la hoja estándar de Android con todas las apps.
/// - El archivo viaja por `FileProvider` (content://), nunca como ruta: así la otra
///   app solo puede leer ESA imagen, nada más de SQWAT.
class ShareChannel {
  const ShareChannel();
  static const _ch = MethodChannel('sqwat/share');

  Future<ShareOutcome> send(ShareTarget target, File png) async {
    try {
      if (target == ShareTarget.more) {
        final r = await SharePlus.instance.share(
          ShareParams(files: [XFile(png.path, mimeType: 'image/png')]),
        );
        return r.status == ShareResultStatus.unavailable ? ShareOutcome.failed : ShareOutcome.sent;
      }
      final r = await _ch.invokeMethod<String>('send', {
        'target': target.name,
        'path': png.path,
        'name': png.uri.pathSegments.last,
      });
      return switch (r) {
        'saved' => ShareOutcome.saved,
        'missing' => ShareOutcome.notInstalled,
        'ok' => ShareOutcome.sent,
        _ => ShareOutcome.failed,
      };
    } on MissingPluginException {
      return ShareOutcome.failed;
    } on PlatformException {
      return ShareOutcome.failed;
    }
  }
}

final shareChannelProvider = Provider((_) => const ShareChannel());
