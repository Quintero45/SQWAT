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
  String monthLong(int m) => monthsLong.split(',')[m - 1];

  String exName(String nameEs, String nameEn) =>
      localeName == 'en' && nameEn.trim().isNotEmpty ? nameEn : nameEs;

  String seedPlanName(String id, String fallback) => switch (id) {
    'fullbody_3' => planName_fullbody_3,
    'upper_lower_4' => planName_upper_lower_4,
    'ppl_6' => planName_ppl_6,
    _ => fallback,
  };

  String achTitle(String id, {String fallback = ''}) => switch (id) {
    'streak7' => achTitle_streak7,
    'firstpr' => achTitle_firstpr,
    'vol10' => achTitle_vol10,
    'early' => achTitle_early,
    'streak30' => achTitle_streak30,
    'club150' => achTitle_club150,
    's100' => achTitle_s100,
    'double' => achTitle_double,
    'constant' => achTitle_constant,
    'club100' => achTitle_club100,
    'first' => achTitle_first,
    's10' => achTitle_s10,
    's50' => achTitle_s50,
    'streak100' => achTitle_streak100,
    's25' => achTitle_s25,
    's250' => achTitle_s250,
    'streak14' => achTitle_streak14,
    'streak60' => achTitle_streak60,
    'vol50' => achTitle_vol50,
    'vol100' => achTitle_vol100,
    'vol500' => achTitle_vol500,
    'vol1000' => achTitle_vol1000,
    'pr10' => achTitle_pr10,
    'pr25' => achTitle_pr25,
    'pr50' => achTitle_pr50,
    'club60' => achTitle_club60,
    'club200' => achTitle_club200,
    'night' => achTitle_night,
    'weekend' => achTitle_weekend,
    'bigday' => achTitle_bigday,
    'longsession' => achTitle_longsession,
    'sets1000' => achTitle_sets1000,
    'constant12' => achTitle_constant12,
    'variety' => achTitle_variety,
    'comeback' => achTitle_comeback,
    'freeze' => achTitle_freeze,
    'weight' => achTitle_weight,
    'measure' => achTitle_measure,
    'photo' => achTitle_photo,
    'veteran' => achTitle_veteran,
    _ => fallback,
  };

  String achDesc(String id, {String fallback = ''}) => switch (id) {
    'streak7' => achDesc_streak7,
    'firstpr' => achDesc_firstpr,
    'vol10' => achDesc_vol10,
    'early' => achDesc_early,
    'streak30' => achDesc_streak30,
    'club150' => achDesc_club150,
    's100' => achDesc_s100,
    'double' => achDesc_double,
    'constant' => achDesc_constant,
    'club100' => achDesc_club100,
    'first' => achDesc_first,
    's10' => achDesc_s10,
    's50' => achDesc_s50,
    'streak100' => achDesc_streak100,
    's25' => achDesc_s25,
    's250' => achDesc_s250,
    'streak14' => achDesc_streak14,
    'streak60' => achDesc_streak60,
    'vol50' => achDesc_vol50,
    'vol100' => achDesc_vol100,
    'vol500' => achDesc_vol500,
    'vol1000' => achDesc_vol1000,
    'pr10' => achDesc_pr10,
    'pr25' => achDesc_pr25,
    'pr50' => achDesc_pr50,
    'club60' => achDesc_club60,
    'club200' => achDesc_club200,
    'night' => achDesc_night,
    'weekend' => achDesc_weekend,
    'bigday' => achDesc_bigday,
    'longsession' => achDesc_longsession,
    'sets1000' => achDesc_sets1000,
    'constant12' => achDesc_constant12,
    'variety' => achDesc_variety,
    'comeback' => achDesc_comeback,
    'freeze' => achDesc_freeze,
    'weight' => achDesc_weight,
    'measure' => achDesc_measure,
    'photo' => achDesc_photo,
    'veteran' => achDesc_veteran,
    _ => fallback,
  };
}
