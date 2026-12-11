import 'dart:convert';
import 'dart:ui' show Locale;

import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/core/db/app_database.dart';
import 'package:sqwat/core/l10n/locale_resolver.dart';
import 'package:sqwat/features/library/data/exercise_repository.dart';

Exercise _exercise() => const Exercise(
  id: 'squat_back',
  nameEs: 'Sentadilla trasera',
  nameEn: 'Back squat',
  slug: 'sentadilla trasera squat back',
  type: 'compuesto',
  logType: 'peso_reps',
  equipmentJson: ['barra'],
  difficulty: 3,
  rank: 3,
  isCustom: false,
  isFavorite: false,
  contentVersion: 7,
);

ExerciseContent _content({String? en}) => ExerciseContent(
  exerciseId: 'squat_back',
  descriptionEs: 'Descripción en español',
  purposeEs: 'Propósito en español',
  stepsJson: const ['Paso en español'],
  benefitsJson: const ['Beneficio en español'],
  mistakesJson: jsonEncode([
    {
      'title': 'Rodillas hacia adentro',
      'highlight': ['Rodillas'],
      'why': 'Porque sí.',
      'callout': 'Empuja las rodillas.',
    },
  ]),
  demoFramesJson: jsonEncode([
    {'index': 1, 'caption': 'De pie', 'asset': 'assets/exercises/squat_back/frame1.svg'},
  ]),
  breathingEs: 'Respiración en español',
  extrasJson: jsonEncode({
    'suits': 'Para quien ya sabe sentadillas.',
    'adjust': 'Barra alta o baja.',
    'cautions': {'rodilla': 'Carga alta.'},
    'variants': ['Más fácil: goblet.'],
  }),
  contentEnJson: en,
);

final _enJson = jsonEncode({
  'description': 'English description',
  'purpose': 'English purpose',
  'steps': ['English step'],
  'benefits': ['English benefit'],
  'mistakes': [
    {
      'title': 'Knees caving in',
      'highlight': ['knees'],
      'why': 'Because.',
      'callout': 'Push your knees out.',
    },
  ],
  'breathing': 'English breathing',
  'frames': ['Standing'],
  'suits': 'For people who already squat.',
  'adjust': 'High or low bar.',
  'cautions': {'rodilla': 'High knee load.'},
  'variants': ['Easier: goblet.'],
});

ExerciseDetail _detail({String? en}) => ExerciseDetail(
  exercise: _exercise(),
  muscles: const [],
  content: _content(en: en),
);

void main() {
  final originalLocale = deviceLocale;
  tearDown(() => deviceLocale = originalLocale);

  group('ficha en inglés (seed v7)', () {
    test('idioma inglés y ficha traducida → textos en inglés', () {
      deviceLocale = () => const Locale('en');
      final d = _detail(en: _enJson);
      expect(d.description, 'English description');
      expect(d.purpose, 'English purpose');
      expect(d.steps, ['English step']);
      expect(d.benefits, ['English benefit']);
      expect(d.breathing, 'English breathing');
      expect(d.mistakes.single.title, 'Knees caving in');
      expect(d.mistakes.single.highlight, ['knees']);
      expect(d.frames.single.caption, 'Standing');
      expect(d.frames.single.asset, 'assets/exercises/squat_back/frame1.svg');
      expect(d.extras.suits, 'For people who already squat.');
      expect(d.extras.adjust, 'High or low bar.');
      expect(d.extras.cautions.single.zone, 'rodilla');
      expect(d.extras.cautions.single.text, 'High knee load.');
      expect(d.extras.variants, ['Easier: goblet.']);
    });

    test('idioma español → textos en español aunque la ficha tenga inglés', () {
      deviceLocale = () => const Locale('es');
      final d = _detail(en: _enJson);
      expect(d.description, 'Descripción en español');
      expect(d.steps, ['Paso en español']);
      expect(d.mistakes.single.title, 'Rodillas hacia adentro');
      expect(d.frames.single.caption, 'De pie');
      expect(d.extras.suits, 'Para quien ya sabe sentadillas.');
    });

    test('inglés sin traducir (contentEnJson null) → cae al español', () {
      deviceLocale = () => const Locale('en');
      final d = _detail();
      expect(d.description, 'Descripción en español');
      expect(d.breathing, 'Respiración en español');
      expect(d.mistakes.single.title, 'Rodillas hacia adentro');
      expect(d.frames.single.caption, 'De pie');
      expect(d.extras.variants, ['Más fácil: goblet.']);
    });
  });
}
