import '../../l10n/gen/app_localizations.dart';

/// Traduce las claves de dominio guardadas en la BD (p. ej. `cuadriceps`) a texto
/// visible. La BD guarda claves estables; el idioma solo vive en los ARB.
extension DomainLabels on AppLocalizations {
  static const muscles = [
    'pecho', 'hombros', 'biceps', 'triceps', 'abdomen', 'dorsales', 'trapecio', //
    'lumbar', 'gluteos', 'cuadriceps', 'isquios', 'aductores', 'pantorrillas',
  ];
  static const equipment = [
    'barra', 'mancuerna', 'maquina', 'polea', 'peso_corporal', 'kettlebell', //
    'banco', 'rack', 'barra_fija', 'paralelas', 'cardio', 'banda',
  ];

  String muscle(String k) => switch (k) {
    'pecho' => muscleChest,
    'hombros' => muscleShoulders,
    'biceps' => muscleBiceps,
    'triceps' => muscleTriceps,
    'abdomen' => muscleAbs,
    'dorsales' => muscleLats,
    'trapecio' => muscleTraps,
    'lumbar' => muscleLowerBack,
    'gluteos' => muscleGlutes,
    'cuadriceps' => muscleQuads,
    'isquios' => muscleHamstrings,
    'aductores' => muscleAdductors,
    'pantorrillas' => muscleCalves,
    _ => k,
  };

  String equip(String k) => switch (k) {
    'barra' => equipBarbell,
    'mancuerna' => equipDumbbell,
    'maquina' => equipMachine,
    'polea' => equipCable,
    'peso_corporal' => equipBodyweight,
    'kettlebell' => equipKettlebell,
    'banco' => equipBench,
    'rack' => equipRack,
    'barra_fija' => equipPullupBar,
    'paralelas' => equipDipBars,
    'cardio' => equipCardio,
    'banda' => equipBand,
    _ => k,
  };

  String exerciseType(String k) => k == 'compuesto' ? typeCompound : typeIsolation;

  String difficulty(int d) => switch (d) {
    <= 1 => levelBeginner,
    2 => levelIntermediate,
    _ => levelAdvanced,
  };

  /// L M X J V S D (1 = lunes).
  String monthShort(int m) => monthsShort.split(',')[m - 1];

  /// "20 oct".
  String dayMonth(DateTime d) => '${d.day} ${monthShort(d.month)}';

  String bodyPart(String p) => switch (p) {
    'cintura' => partCintura,
    'pecho' => partPecho,
    'brazo' => partBrazo,
    'muslo' => partMuslo,
    'cadera' => partCadera,
    _ => partCuello,
  };

  String weekdayShort(int d) => weekdaysShort.split(',')[d - 1];
  String weekdayLong(int d) => weekdaysLong.split(',')[d - 1];
}
