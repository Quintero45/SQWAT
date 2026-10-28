import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Tarea 4.1: pinta un widget FUERA de pantalla y lo convierte en PNG.
///
/// Aprenderás:
/// - Un árbol de render propio: [PipelineOwner] + [BuildOwner] + [RenderView]
///   que nunca se muestra. Se hace layout, se pinta y [RenderRepaintBoundary.toImage]
///   devuelve los píxeles. Así la imagen sale a 1080×1350 (o 1920) sin importar
///   el tamaño de la pantalla del teléfono.
/// - Todo lo asíncrono (fuentes, SVG) se resuelve ANTES de pintar: el árbol
///   fuera de pantalla solo dibuja un fotograma.
class ShareImageService {
  const ShareImageService({this.tempDir = getTemporaryDirectory});

  /// Carpeta de caché (los tests pasan una del sistema).
  final Future<Directory> Function() tempDir;

  Future<Uint8List> renderPng(Widget art, Size size) async {
    final boundary = RenderRepaintBoundary();
    final view =
        ui.PlatformDispatcher.instance.implicitView ?? ui.PlatformDispatcher.instance.views.first;
    final renderView = RenderView(
      view: view,
      configuration: ViewConfiguration(
        logicalConstraints: BoxConstraints.tight(size),
        physicalConstraints: BoxConstraints.tight(size),
      ),
      child: RenderPositionedBox(child: boundary),
    );
    final pipeline = PipelineOwner()..rootNode = renderView;
    renderView.prepareInitialFrame();
    final build = BuildOwner(focusManager: FocusManager());
    final root = RenderObjectToWidgetAdapter<RenderBox>(
      container: boundary,
      child: MediaQuery(
        data: MediaQueryData(size: size),
        child: Directionality(textDirection: TextDirection.ltr, child: art),
      ),
    ).attachToRenderTree(build);
    build
      ..buildScope(root)
      ..finalizeTree();
    pipeline
      ..flushLayout()
      ..flushCompositingBits()
      ..flushPaint();
    final image = await boundary.toImage();
    try {
      final data = await image.toByteData(format: ui.ImageByteFormat.png);
      return data!.buffer.asUint8List();
    } finally {
      image.dispose();
      // Desmonta el árbol para liberar recursos.
      build
        ..buildScope(root, () {})
        ..finalizeTree();
    }
  }

  /// Guarda el PNG en la caché privada (para compartir por FileProvider). Nada sale del
  /// teléfono hasta que el usuario elige una app.
  Future<File> writeTemp(Uint8List png, String name) async {
    final dir = Directory(p.join((await tempDir()).path, 'share'))..createSync(recursive: true);
    for (final f in dir.listSync()) {
      try {
        f.deleteSync();
      } catch (_) {}
    }
    final f = File(p.join(dir.path, name));
    await f.writeAsBytes(png, flush: true);
    return f;
  }
}

/// Iconos de logros para el arte: SVG recoloreado → [ui.Picture] (24×24).
abstract final class ShareIcons {
  static final _cache = <String, ui.Picture>{};

  static Future<ui.Picture> load(AssetBundle bundle, String name, Color color) async {
    final hex = '#${(color.toARGB32() & 0xFFFFFF).toRadixString(16).padLeft(6, '0')}';
    final key = '$name$hex';
    final hit = _cache[key];
    if (hit != null) return hit;
    final raw = await bundle.loadString('assets/icons/$name.svg');
    final svg = raw
        .replaceAll('stroke-width="2"', 'stroke-width="2.4"')
        .replaceAll('#FFFFFF', hex)
        .replaceAll('#ffffff', hex);
    final info = await vg.loadPicture(SvgStringLoader(svg), null);
    return _cache[key] = info.picture;
  }
}

final shareImageServiceProvider = Provider((_) => const ShareImageService());
