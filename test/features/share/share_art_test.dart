import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/features/share/application/share_image_service.dart';
import 'package:sqwat/features/share/domain/share_models.dart';
import 'package:sqwat/features/share/presentation/share_art.dart';
import 'package:sqwat/l10n/gen/app_localizations_es.dart';

import '../../helpers/share_seed.dart';

/// Tarea 4.2: golden de cada arte en ambos formatos (F14-10…15).
void main() {
  final shots = Platform.environment.containsKey('SQWAT_SHOTS');
  final l = AppLocalizationsEs();

  Future<ShareArt> art(
    WidgetTester t,
    ShareTemplate tpl,
    ShareFormat f, {
    ShareOptions? options,
  }) async {
    final o = options ?? ShareOptions(bg: tpl.naturalBg);
    ui.Picture? icon;
    if (tpl == ShareTemplate.achievement) {
      icon = await t.runAsync(() => ShareIcons.load(rootBundle, 'racha', shareIconColor(o.bg)));
    }
    return ShareArt(
      l: l,
      template: tpl,
      format: f,
      options: o,
      workout: figmaWorkout,
      achievement: figmaAchievement,
      streak: figmaStreak,
      icon: icon,
    );
  }

  test('ShareImageService pinta fuera de pantalla un PNG 1080×1350 y 1080×1920', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    for (final f in ShareFormat.values) {
      final png = await const ShareImageService().renderPng(
        ShareArt(
          l: l,
          template: ShareTemplate.stats,
          format: f,
          options: const ShareOptions(bg: ShareBg.ink),
          workout: figmaWorkout,
        ),
        f.size,
      );
      // Cabecera PNG + ancho/alto en el bloque IHDR.
      expect(png.sublist(1, 4), 'PNG'.codeUnits);
      final bd = ByteData.sublistView(png);
      expect((bd.getUint32(16), bd.getUint32(20)), (1080, f.height.toInt()));
      if (Platform.environment.containsKey('SQWAT_DUMP')) {
        File('/tmp/art_stats_${f.name}.png').writeAsBytesSync(png);
      }
    }
  });

  for (final (code, tpl, f) in const [
    ('F14-10', ShareTemplate.poster, ShareFormat.post),
    ('F14-13', ShareTemplate.poster, ShareFormat.story),
    ('F14-11', ShareTemplate.stats, ShareFormat.post),
    ('F14-11s', ShareTemplate.stats, ShareFormat.story),
    ('F14-12', ShareTemplate.minimal, ShareFormat.post),
    ('F14-12s', ShareTemplate.minimal, ShareFormat.story),
    ('F14-14', ShareTemplate.achievement, ShareFormat.post),
    ('F14-14s', ShareTemplate.achievement, ShareFormat.story),
    ('F14-15p', ShareTemplate.streak, ShareFormat.post),
    ('F14-15', ShareTemplate.streak, ShareFormat.story),
  ]) {
    testWidgets('$code arte ${tpl.name} ${f.name}', skip: !shots, (t) async {
      await t.binding.setSurfaceSize(f.size);
      t.view.devicePixelRatio = 1;
      final a = await art(t, tpl, f);
      await t.pumpWidget(RepaintBoundary(child: a));
      await expectLater(find.byType(RepaintBoundary).first, matchesGoldenFile('goldens/$code.png'));
      await t.binding.setSurfaceSize(null);
    });
  }

  testWidgets('F14-11 sin peso: volumen "—" y reps', skip: !shots, (t) async {
    await t.binding.setSurfaceSize(ShareFormat.post.size);
    t.view.devicePixelRatio = 1;
    final a = await art(
      t,
      ShareTemplate.stats,
      ShareFormat.post,
      options: const ShareOptions(showWeight: false, bg: ShareBg.ink),
    );
    await t.pumpWidget(RepaintBoundary(child: a));
    await expectLater(find.byType(RepaintBoundary).first, matchesGoldenFile('goldens/F14-11w.png'));
    await t.binding.setSurfaceSize(null);
  });
}
