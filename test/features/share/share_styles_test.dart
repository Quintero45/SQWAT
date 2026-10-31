import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/core/widgets/sq_body.dart';
import 'package:sqwat/features/share/application/share_image_service.dart';
import 'package:sqwat/features/share/data/share_repository.dart';
import 'package:sqwat/features/share/domain/share_models.dart';
import 'package:sqwat/features/share/presentation/share_styles.dart';
import 'package:sqwat/features/streak/domain/streak.dart';
import 'package:sqwat/l10n/gen/app_localizations_es.dart';

import '../../helpers/share_seed.dart';

/// Fase 5 · estilos F20: PNG transparente de verdad, contraste del calendario y goldens.
void main() {
  final shots = Platform.environment.containsKey('SQWAT_SHOTS');
  final l = AppLocalizationsEs();

  StyleArt art(ShareStyle s, {bool volt = false, ShareInk ink = ShareInk.volt, bool w = true}) =>
      StyleArt(l: l, style: s, data: figmaStyle, calendarVolt: volt, ink: ink, showWeight: w);

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await SqBodyAssets.preload(rootBundle);
  });

  test('F22: racha semanal cuenta semanas con la meta cumplida', () {
    final today = DayKey.of(DateTime(2026, 10, 28)); // miércoles
    final days = <DayKey, DayStatus>{};
    // 3 semanas anteriores con 3 entrenos; esta semana solo 1 (aún abierta).
    for (var wk = 1; wk <= 3; wk++) {
      final mon = today.plus(-2 - 7 * wk);
      for (final d in [0, 2, 4]) {
        days[mon.plus(d)] = DayStatus.trained;
      }
    }
    days[today.plus(-2)] = DayStatus.trained;
    expect(weekStreak(days, today, 3), 3);
    expect(weekStreak(days, today, 1), 4);
    expect(weekStreak(const {}, today, 3), 0);
    final g = twoWeeks(days, today);
    expect(g.length, 14);
    expect(g[0], isTrue); // lunes de la semana pasada
    expect(g[7], isTrue); // lunes de esta semana
    expect(g[8], isFalse);
  });

  testWidgets('F22: datos reales y "Mostrar peso" apagado oculta los kilos', (t) async {
    await t.binding.setSurfaceSize(StyleArt.size);
    await t.pumpWidget(art(ShareStyle.f22SelloConstancia));
    expect(find.text('50'), findsOneWidget);
    await t.pumpWidget(art(ShareStyle.f22FraseSinExcusas));
    expect(find.text('4 DE 5 ENTRENOS ESTA SEMANA'), findsOneWidget);
    await t.pumpWidget(art(ShareStyle.f22ListaEjercicios));
    expect(find.text('125 kg'), findsOneWidget);
    expect(find.text('Sentadilla 4×5'), findsNothing); // la semilla usa sets = 1
    await t.pumpWidget(art(ShareStyle.f22ListaEjercicios, w: false));
    expect(find.textContaining('kg'), findsNothing);
    await t.pumpWidget(art(ShareStyle.f22FrasePrQueda, w: false));
    expect(find.text('5 REPS'), findsOneWidget);
    await t.binding.setSurfaceSize(null);
  });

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
    ('F22-01', () => art(ShareStyle.f22Reloj)),
    ('F22-02', () => art(ShareStyle.f22RelojBone)),
    ('F22-03', () => art(ShareStyle.f22FraseBajaHondo)),
    ('F22-04', () => art(ShareStyle.f22FraseNoSeNegocia)),
    ('F22-05', () => art(ShareStyle.f22FraseSinExcusas)),
    ('F22-06', () => art(ShareStyle.f22FraseConstancia)),
    ('F22-07', () => art(ShareStyle.f22FraseUnaSerie)),
    ('F22-08', () => art(ShareStyle.f22FrasePrQueda)),
    ('F22-09', () => art(ShareStyle.f22FraseDropLow)),
    ('F22-10', () => art(ShareStyle.f22FraseTimeToLift)),
    ('F22-11', () => art(ShareStyle.f22FraseNoDaysOff)),
    ('F22-12', () => art(ShareStyle.f22FrasePierna)),
    ('F22-13', () => art(ShareStyle.f22DiaPierna)),
    ('F22-14', () => art(ShareStyle.f22DiaPecho)),
    ('F22-15', () => art(ShareStyle.f22DiaEspalda)),
    ('F22-16', () => art(ShareStyle.f22DiaHombro)),
    ('F22-17', () => art(ShareStyle.f22DiaBrazo)),
    ('F22-18', () => art(ShareStyle.f22MunecoMetricas)),
    ('F22-19', () => art(ShareStyle.f22SelloConstancia)),
    ('F22-20', () => art(ShareStyle.f22RachaCompacta)),
    ('F22-21', () => art(ShareStyle.f22PrGrande)),
    ('F22-22', () => art(ShareStyle.f22SemanaBarras)),
    ('F22-23', () => art(ShareStyle.f22ListaEjercicios)),
    ('F22-24', () => art(ShareStyle.f22MinimalCentrado)),
    ('F22-23w', () => art(ShareStyle.f22ListaEjercicios, w: false)),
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
