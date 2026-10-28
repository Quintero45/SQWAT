import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/features/splash/splash_overlay.dart';

/// Se ejecuta antes de cada archivo de test.
/// Carga las fuentes reales para que los goldens se vean como la app
/// (por defecto flutter_test dibuja cuadros con la fuente "Ahem").
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  TestWidgetsFlutterBinding.ensureInitialized();
  SplashOverlay.enabled = false; // test/features/splash lo vuelve a encender.
  Future<void> load(String family, List<String> files) async {
    final loader = FontLoader(family);
    for (final f in files) {
      final bytes = File('assets/fonts/$f').readAsBytesSync();
      loader.addFont(Future.value(ByteData.view(bytes.buffer)));
    }
    await loader.load();
  }

  await load('BarlowCondensed', [
    'BarlowCondensed-BlackItalic.ttf',
    'BarlowCondensed-ExtraBoldItalic.ttf',
    'BarlowCondensed-Black.ttf',
  ]);
  await load('Manrope', [
    for (final w in ['Regular', 'Medium', 'SemiBold', 'Bold', 'ExtraBold']) 'Manrope-$w.ttf',
  ]);
  // Iconos de Material desde el SDK de Flutter.
  final root = Platform.environment['FLUTTER_ROOT'];
  if (root != null) {
    final icons = File('$root/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf');
    if (icons.existsSync()) {
      final loader = FontLoader('MaterialIcons')
        ..addFont(Future.value(ByteData.view(icons.readAsBytesSync().buffer)));
      await loader.load();
    }
  }
  await testMain();
}
