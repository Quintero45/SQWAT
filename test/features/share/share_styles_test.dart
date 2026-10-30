import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/features/share/application/share_image_service.dart';
import 'package:sqwat/features/share/domain/share_models.dart';
import 'package:sqwat/features/share/presentation/share_styles.dart';
import 'package:sqwat/l10n/gen/app_localizations_es.dart';

import '../../helpers/share_seed.dart';

/// Fase 5 · estilos F20: PNG transparente de verdad, contraste del calendario y goldens.
void main() {
  final shots = Platform.environment.containsKey('SQWAT_SHOTS');
  final l = AppLocalizationsEs();

  StyleArt art(ShareStyle s, {bool volt = false, ShareInk ink = ShareInk.volt, bool w = true}) =>
      StyleArt(l: l, style: s, data: figmaStyle, calendarVolt: volt, ink: ink, showWeight: w);

  test('los estilos PNG salen con canal alfa (esquinas transparentes)', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    for (final s in ShareStyle.transparentSet) {
      final png = await const ShareImageService().renderPng(art(s), StyleArt.size);
      final codec = await ui.instantiateImageCodec(png);
      final img = (await codec.getNextFrame()).image;
      expect((img.width, img.height), (1080, 1350));
      final px = (await img.toByteData())!;
      // RGBA: alfa del píxel (0,0) y de la esquina inferior derecha.
      expect(px.getUint8(3), 0, reason: '${s.name} esquina superior');
      expect(px.getUint8(px.lengthInBytes - 1), 0, reason: '${s.name} esquina inferior');
    }
    final solid = await const ShareImageService().renderPng(
      art(ShareStyle.bigStats),
      StyleArt.size,
    );
    final img = (await (await ui.instantiateImageCodec(solid)).getNextFrame()).image;
    expect((await img.toByteData())!.getUint8(3), 255);
  });

  testWidgets('F20-09: nunca días verdes sobre fondo verde', (t) async {
    await t.binding.setSurfaceSize(StyleArt.size);
    await t.pumpWidget(art(ShareStyle.calendar, volt: true));
    for (var d = 1; d <= 31; d++) {
      final f = find.byKey(Key('cal-$d'));
      final box = t.widget<Container>(f).decoration! as BoxDecoration;
      expect(box.color, isNot(StyleArt.volt), reason: 'día $d');
      final txt = t.widget<Text>(find.descendant(of: f, matching: find.byType(Text)));
      if (figmaStyle.monthDays.contains(d)) {
        expect(box.color, StyleArt.inkC);
        expect(txt.style!.color, StyleArt.volt);
      }
    }
    await t.binding.setSurfaceSize(null);
  });

  final cases = <(String, StyleArt Function())>[
    ('F20-01', () => art(ShareStyle.minimal)),
    ('F20-02', () => art(ShareStyle.heatmap)),
    ('F20-03', () => art(ShareStyle.bigStats)),
    ('F20-04', () => art(ShareStyle.timeline)),
    ('F20-05', () => art(ShareStyle.prCard)),
    ('F20-06', () => art(ShareStyle.weekCard)),
    ('F20-08', () => art(ShareStyle.calendar)),
    ('F20-09', () => art(ShareStyle.calendar, volt: true)),
    ('F20-10', () => art(ShareStyle.pngStat)),
    ('F20-10b', () => art(ShareStyle.pngStat, ink: ShareInk.bone)),
    ('F20-11', () => art(ShareStyle.pngMetrics)),
    ('F20-12', () => art(ShareStyle.pngList)),
    ('F20-12w', () => art(ShareStyle.pngList, w: false)),
    ('F20-13', () => art(ShareStyle.pngMuscles)),
    ('F20-14', () => art(ShareStyle.pngStreak)),
    ('F20-15', () => art(ShareStyle.pngAchievement)),
    ('F20-16', () => art(ShareStyle.pngPrSeal)),
    ('F20-17', () => art(ShareStyle.pngWeek)),
  ];
  for (final (code, build) in cases) {
    testWidgets('$code estilo', skip: !shots, (t) async {
      await t.binding.setSurfaceSize(StyleArt.size);
      t.view.devicePixelRatio = 1;
      await t.pumpWidget(RepaintBoundary(child: build()));
      await expectLater(find.byType(RepaintBoundary).first, matchesGoldenFile('goldens/$code.png'));
      await t.binding.setSurfaceSize(null);
    });
  }
}
