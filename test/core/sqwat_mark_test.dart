import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/core/brand/sqwat_mark.dart';
import 'package:sqwat/core/widgets/sq_body.dart';
import 'package:sqwat/features/share/domain/share_models.dart';
import 'package:sqwat/features/share/presentation/share_styles.dart';
import 'package:sqwat/l10n/gen/app_localizations_es.dart';

import '../helpers/share_seed.dart';

/// La marca tiene UNA sola fuente de verdad: `SqwatMark` (polígono del símbolo oficial).
void main() {
  test('el polígono coincide con el símbolo oficial (assets/figma/logo_mark.svg)', () {
    final svg = File('assets/figma/logo_mark.svg').readAsStringSync();
    final pts = RegExp(r'points="([^"]+)"').firstMatch(svg)!.group(1)!;
    final want = pts.split(' ').map((p) => p.split(',').map(double.parse).toList()).toList();
    expect(want.length, SqwatMarkGeometry.points.length);
    for (var i = 0; i < want.length; i++) {
      expect(SqwatMarkGeometry.points[i], Offset(want[i][0], want[i][1]));
    }
  });

  test('ningún otro pintor dibuja una W propia en lib/', () {
    final bad = <String>[];
    final painter = RegExp(r'class (\w+) extends CustomPainter');
    final w = RegExp(r'^_?(W\d*|Wm|Logo|ArtW|CroppedW|\w*Mark\w*)$');
    for (final f in Directory('lib').listSync(recursive: true).whereType<File>()) {
      if (!f.path.endsWith('.dart') || f.path.endsWith('sqwat_mark.dart')) continue;
      final src = f.readAsStringSync();
      for (final m in painter.allMatches(src)) {
        if (w.hasMatch(m.group(1)!)) bad.add('${f.path}: ${m.group(1)}');
      }
      // La W como texto o como el SVG del logo, fuera de la fuente única, tampoco.
      if (src.contains("Text('W'") || src.contains('SqArt.logoMark,')) bad.add(f.path);
    }
    expect(bad, isEmpty);
  });

  testWidgets('las plantillas transparentes pintan la W solo con SqwatMark', (t) async {
    await SqBodyAssets.preload(rootBundle);
    final l = AppLocalizationsEs();
    await t.binding.setSurfaceSize(StyleArt.size);
    final none = <String>[];
    for (final s in ShareStyle.transparentSet) {
      await t.pumpWidget(StyleArt(l: l, style: s, data: figmaStyle));
      if (find.byType(SqwatMark).evaluate().isEmpty) none.add(s.name);
      final painters = find
          .byType(CustomPaint)
          .evaluate()
          .map((e) => (e.widget as CustomPaint).painter.runtimeType.toString());
      expect(painters.where((p) => RegExp(r'^_?(W\d*|Wm|Logo|ArtW)$').hasMatch(p)), isEmpty);
    }
    // ignore: avoid_print
    print('SIN_W: $none');
    await t.binding.setSurfaceSize(null);
  });
}
