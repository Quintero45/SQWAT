import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/app/theme/sqwat_theme.dart';
import 'package:sqwat/features/library/data/exercise_illustrations.g.dart';
import 'package:sqwat/features/library/presentation/exercise_motion.dart';
import 'package:sqwat/l10n/gen/app_localizations.dart';

Widget _host(Widget child, {bool reduce = false}) => MaterialApp(
  theme: SqwatTheme.dark,
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  locale: const Locale('es'),
  home: Builder(
    builder: (context) => MediaQuery(
      data: MediaQuery.of(context).copyWith(disableAnimations: reduce),
      child: Scaffold(
        body: Center(child: SizedBox(width: 320, child: child)),
      ),
    ),
  ),
);

void main() {
  test('cada ejercicio del seed tiene al menos 1 ilustracion y el archivo existe', () {
    final seed =
        jsonDecode(File('assets/seed/seed_v1.json').readAsStringSync()) as Map<String, dynamic>;
    final ids = [
      for (final e in seed['exercises'] as List<dynamic>)
        (e as Map<String, dynamic>)['id'] as String,
    ];
    expect(ids, hasLength(375));
    final sinImagen = <String>[];
    for (final id in ids) {
      final frames = ExerciseIllustrations.framesFor(id);
      if (frames.isEmpty) sinImagen.add(id);
      for (final f in frames) {
        expect(File(f).existsSync(), isTrue, reason: 'falta $f');
      }
    }
    expect(sinImagen, isEmpty);
    expect(kExerciseIllustrationFrames.keys.toSet().difference(ids.toSet()), isEmpty);
  });

  testWidgets('cicla _1 -> _2 -> _3 -> _1 con crossfade y pausa al tocar', (t) async {
    final frames = ExerciseIllustrations.framesFor('squat_back');
    expect(frames, hasLength(3));
    await t.pumpWidget(_host(ExerciseMotion(exerciseId: 'squat_back', frames: frames)));
    final st = t.state<ExerciseMotionState>(find.byType(ExerciseMotion));
    expect(st.index, 0);
    await t.pump(ExerciseMotion.step);
    expect(st.index, 1);
    // Durante el fundido conviven ambos cuadros (crossfade).
    await t.pump(const Duration(milliseconds: 300));
    expect(find.byType(Image), findsNWidgets(2));
    await t.pump(ExerciseMotion.step - const Duration(milliseconds: 300));
    expect(st.index, 2);
    await t.pump(ExerciseMotion.step);
    expect(st.index, 0, reason: 'el bucle vuelve al inicio');

    await t.tap(find.byKey(const Key('motion-toggle')));
    await t.pump();
    expect(st.paused, isTrue);
    await t.pump(ExerciseMotion.step * 3);
    expect(st.index, 0, reason: 'pausado no avanza');
    await t.tap(find.byKey(const Key('motion-toggle')));
    await t.pump(ExerciseMotion.step);
    expect(st.index, 1);
    await t.pumpWidget(const SizedBox());
  });

  testWidgets('reducir movimiento: imagen fija, sin ciclo', (t) async {
    await t.pumpWidget(_host(const ExerciseMotion(exerciseId: 'bench_press'), reduce: true));
    final st = t.state<ExerciseMotionState>(find.byType(ExerciseMotion));
    await t.pump(ExerciseMotion.step * 3);
    expect(st.index, 0);
    expect(st.animating, isFalse);
  });

  testWidgets('un solo cuadro: estatico con respiracion, sin indicadores', (t) async {
    await t.pumpWidget(_host(const ExerciseMotion(exerciseId: 'plank')));
    final st = t.state<ExerciseMotionState>(find.byType(ExerciseMotion));
    expect(st.frames, hasLength(1));
    await t.pump(ExerciseMotion.step * 2);
    expect(st.index, 0);
    expect(t.takeException(), isNull);
    await t.pumpWidget(const SizedBox());
  });

  testWidgets('sin imagen: placeholder de marca', (t) async {
    await t.pumpWidget(_host(const ExerciseMotion(exerciseId: 'no_existe')));
    expect(find.byKey(const Key('illus-placeholder')), findsOneWidget);
    await t.pumpWidget(_host(const ExerciseThumb(exerciseId: 'no_existe')));
    expect(find.byKey(const Key('illus-placeholder')), findsOneWidget);
  });
}
