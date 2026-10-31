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

  // F21-02a/b: el título nunca choca con "LOGRO DESBLOQUEADO" ni con la descripción.
  test('logro: título en máx. 2 líneas dentro de su banda', () {
    TestWidgetsFlutterBinding.ensureInitialized();
    for (final t in ['10 RÉCORDS', 'CLUB DE LOS 100 KG', 'MAESTRO DE LA SENTADILLA PROFUNDA']) {
      const st = TextStyle(
        fontFamily: 'BarlowCondensed',
        fontSize: 168,
        fontWeight: FontWeight.w900,
        fontStyle: FontStyle.italic,
        height: 1,
      );
      final size = FitTitleSize.fit(t, st, 900, 2, 96);
      final lines = FitTitleSize.lines(t, st.copyWith(fontSize: size), 900);
      expect(lines.length, lessThanOrEqualTo(2), reason: t);
      // Primera línea: su cima (≈ 0.75·tamaño sobre la base) bajo la raya (y 754).
      expect(920.4 - size * 0.75, greaterThan(754), reason: t);
      // Última línea: por encima de la descripción (base 1230, ~30 px de alto).
      expect(920.4 + (lines.length - 1) * size * 0.92 + size * 0.2, lessThan(1195), reason: t);
    }
  });

  for (final (code, a, bg) in [
    (
      'F21-02a',
      const AchievementShareData(
        id: 'pr_10',
        title: '10 récords',
        description: 'Rompiste 10 marcas personales',
        iconName: 'racha',
      ),
      ShareBg.volt,
    ),
    (
      'F21-02b',
      const AchievementShareData(
        id: 'club_100',
        title: 'Club de los 100 kg',
        description: 'Rompiste 10 marcas personales',
        iconName: 'racha',
      ),
      ShareBg.ink,
    ),
  ]) {
    testWidgets('$code arte logro', skip: !shots, (t) async {
      await t.binding.setSurfaceSize(ShareFormat.post.size);
      t.view.devicePixelRatio = 1;
      final icon = await t.runAsync(() => ShareIcons.load(rootBundle, 'racha', shareIconColor(bg)));
      final d = AchievementShareData(
        id: a.id,
        title: a.title,
        description: a.description,
        iconName: a.iconName,
        unlockedAt: DateTime(2026, 10, 27),
      );
      await t.pumpWidget(
        RepaintBoundary(
          child: ShareArt(
            l: l,
            template: ShareTemplate.achievement,
            format: ShareFormat.post,
            options: ShareOptions(bg: bg),
            achievement: d,
            icon: icon,
          ),
        ),
      );
      await expectLater(find.byType(RepaintBoundary).first, matchesGoldenFile('goldens/$code.png'));
      await t.binding.setSurfaceSize(null);
    });
  }
}
