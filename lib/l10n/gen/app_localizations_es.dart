// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'SQWAT';

  @override
  String get tagline => 'Baja hondo, sube fuerte.';

  @override
  String get welcomeTagline => 'Registra. Supera. Repite.';

  @override
  String get tabToday => 'Hoy';

  @override
  String get tabWorkouts => 'Entrenos';

  @override
  String get tabProgress => 'Progreso';

  @override
  String get tabAchievements => 'Logros';

  @override
  String get tabProfile => 'Perfil';

  @override
  String get startSet => 'EMPEZAR SERIE';

  @override
  String get start => 'EMPEZAR';

  @override
  String get skip => 'Saltar';

  @override
  String get onboardingTitle => 'REGISTRA.\nSUPERA.\nREPITE.';

  @override
  String get onboardingFinish => 'LISTO, A ENTRENAR';

  @override
  String get placeholderSoon => 'Esta pantalla llega en el próximo bloque de la fase 1.';

  @override
  String exercisesLoaded(int count) {
    return '$count ejercicios en tu biblioteca';
  }

  @override
  String get emptyRoutinesTitle => 'AÚN NO HAY RUTINAS';

  @override
  String get emptyRoutinesBody => 'Crea tu primera rutina o usa una plantilla.';

  @override
  String get createRoutine => 'CREAR RUTINA';

  @override
  String get onboardingKicker => 'Bienvenido';

  @override
  String get onboardingBody => 'Tus series y tus PRs. Sin cuentas. 100 % local.';

  @override
  String get onboardingStart => 'EMPEZAR';

  @override
  String get onboardingLevelCta => 'SIGUIENTE';

  @override
  String get next => 'SIGUIENTE';

  @override
  String stepOf(int n, int total) {
    return 'Paso $n de $total';
  }

  @override
  String get goalTitle => '¿A QUÉ VIENES?';

  @override
  String get goalBody => 'Elige uno. Lo puedes cambiar luego.';

  @override
  String get goalStrength => 'Ganar fuerza';

  @override
  String get goalStrengthSub => 'Más kilos en la barra';

  @override
  String get goalMuscle => 'Ganar músculo';

  @override
  String get goalMuscleSub => 'Volumen y constancia';

  @override
  String get goalConsistency => 'Ser constante';

  @override
  String get goalConsistencySub => 'No romper la racha';

  @override
  String get goalFat => 'Perder grasa';

  @override
  String get goalFatSub => 'Moverte más cada semana';

  @override
  String get levelTitle => '¿CUÁNTO LLEVAS?';

  @override
  String get levelBody => 'Ajustamos series y descansos a tu nivel.';

  @override
  String get levelBeginner => 'Novato';

  @override
  String get levelBeginnerSub => 'Menos de 6 meses';

  @override
  String get levelIntermediate => 'Intermedio';

  @override
  String get levelIntermediateSub => '6 meses – 2 años';

  @override
  String get levelAdvanced => 'Avanzado';

  @override
  String get levelAdvancedSub => 'Más de 2 años';

  @override
  String get daysPerWeek => 'Días por semana';

  @override
  String get almostDone => 'Casi listo';

  @override
  String get nameTitle => '¿CÓMO TE LLAMAMOS?';

  @override
  String get yourName => 'Tu nombre';

  @override
  String get nameHint => 'Opcional';

  @override
  String get units => 'Unidades';

  @override
  String get bodyweightOptional => 'Peso corporal (opcional)';

  @override
  String get bodyweight => 'Peso corporal';

  @override
  String get bodyweightHelp => 'Lo usamos para ejercicios con tu peso.';

  @override
  String get sectionWeek => 'Semana';

  @override
  String get sectionRoutines => 'Rutinas';

  @override
  String get sectionTemplates => 'Plantillas';

  @override
  String get sectionLibrary => 'Biblioteca';

  @override
  String get searchExercises => 'Buscar ejercicio…';

  @override
  String get filters => 'Filtros';

  @override
  String get all => 'Todos';

  @override
  String get clear => 'LIMPIAR';

  @override
  String showCount(int count) {
    return 'VER $count';
  }

  @override
  String get muscleGroup => 'Músculo';

  @override
  String get equipment => 'Equipo';

  @override
  String get type => 'Tipo';

  @override
  String get noResultsTitle => 'Nada con ese nombre';

  @override
  String get noResultsBody => 'Créalo con un toque y quedará en tu biblioteca.';

  @override
  String createNamed(String name) {
    return 'CREAR “$name”';
  }

  @override
  String exerciseCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ejercicios',
      one: '1 ejercicio',
    );
    return '$_temp0';
  }

  @override
  String get custom => 'PROPIO';

  @override
  String get favorite => 'Marcar favorito';

  @override
  String get unfavorite => 'Quitar de favoritos';

  @override
  String get tabSummary => 'Resumen';

  @override
  String get tabTechnique => 'Técnica y errores';

  @override
  String get tabMuscles => 'Músculos';

  @override
  String get whatIsIt => 'Qué es';

  @override
  String get whatFor => 'Para qué sirve';

  @override
  String get benefits => 'Beneficios';

  @override
  String get howTo => 'Cómo hacerlo';

  @override
  String get commonMistakes => 'Lo que no debes hacer';

  @override
  String get primary => 'Principales';

  @override
  String get secondary => 'Secundarios';

  @override
  String get noSheetTitle => 'Este ejercicio aún no tiene guía';

  @override
  String get noSheetBody => 'Pronto añadiremos su técnica. Mientras, puedes usarlo en tus rutinas.';

  @override
  String get notFound => 'No encontrado';

  @override
  String get addToRoutine => 'AÑADIR A RUTINA';

  @override
  String get noRoutinesYet => 'Aún no tienes rutinas. Crea una en Entrenos.';

  @override
  String addedTo(String exercise, String routine) {
    return '$exercise añadido a $routine';
  }

  @override
  String get newRoutine => 'Nueva rutina';

  @override
  String get editRoutine => 'Editar rutina';

  @override
  String get routineNameHint => 'Nombre (p. ej. Pierna pesada)';

  @override
  String routineStats(int exercises, int sets, int minutes) {
    return '$exercises ejercicios · $sets series · ~$minutes min';
  }

  @override
  String get addExercises => 'AÑADIR EJERCICIOS';

  @override
  String addN(int count) {
    return 'AÑADIR $count';
  }

  @override
  String get remove => 'Quitar';

  @override
  String get sets => 'Series';

  @override
  String get reps => 'Reps';

  @override
  String get exercises => 'Ejercicios';

  @override
  String get minutes => 'Min';

  @override
  String restSeconds(int seconds) {
    return '$seconds s descanso';
  }

  @override
  String get restTapToChange => 'Toca para cambiar el descanso';

  @override
  String get saveRoutine => 'GUARDAR RUTINA';

  @override
  String routineCardSub(int exercises, int sets) {
    String _temp0 = intl.Intl.pluralLogic(
      exercises,
      locale: localeName,
      other: '$exercises ejercicios',
      one: '1 ejercicio',
    );
    return '$_temp0 · $sets series';
  }

  @override
  String get orStartWithTemplate => 'O empieza con una plantilla · 1 toque';

  @override
  String get useTemplate => 'USAR PLANTILLA';

  @override
  String templateAdded(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rutinas creadas',
      one: '1 rutina creada',
    );
    return '$name: $_temp0';
  }

  @override
  String daysPerWeekN(int count) {
    return '$count días/semana';
  }

  @override
  String get edit => 'Editar';

  @override
  String get more => 'Más opciones';

  @override
  String get delete => 'ELIMINAR';

  @override
  String get cancel => 'CANCELAR';

  @override
  String get undo => 'DESHACER';

  @override
  String routineDeleted(String name) {
    return '“$name” eliminada';
  }

  @override
  String get deleteRoutineQ => '¿Eliminar rutina?';

  @override
  String deleteRoutineInPlan(String name, String days) {
    return '“$name” está en tu semana ($days). También se quitará de esos días.';
  }

  @override
  String setsReps(int sets, int reps, int rest) {
    return '$sets × $reps · $rest s';
  }

  @override
  String weekTrainings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entrenos esta semana',
      one: '1 entreno esta semana',
      zero: 'Sin entrenos asignados',
    );
    return '$_temp0';
  }

  @override
  String get rest => 'Descanso';

  @override
  String get tapToAssign => 'Toca para asignar';

  @override
  String get unassigned => 'Sin asignar';

  @override
  String get todayTag => 'HOY';

  @override
  String get weekdaysShort => 'L,M,X,J,V,S,D';

  @override
  String get weekdaysLong => 'Lunes,Martes,Miércoles,Jueves,Viernes,Sábado,Domingo';

  @override
  String get typeCompound => 'Compuesto';

  @override
  String get typeIsolation => 'Aislado';

  @override
  String get muscleChest => 'Pecho';

  @override
  String get muscleShoulders => 'Hombros';

  @override
  String get muscleBiceps => 'Bíceps';

  @override
  String get muscleTriceps => 'Tríceps';

  @override
  String get muscleAbs => 'Abdomen';

  @override
  String get muscleLats => 'Dorsales';

  @override
  String get muscleTraps => 'Trapecio';

  @override
  String get muscleLowerBack => 'Lumbar';

  @override
  String get muscleGlutes => 'Glúteos';

  @override
  String get muscleQuads => 'Cuádriceps';

  @override
  String get muscleHamstrings => 'Isquios';

  @override
  String get muscleAdductors => 'Aductores';

  @override
  String get muscleCalves => 'Pantorrillas';

  @override
  String get equipBarbell => 'Barra';

  @override
  String get equipDumbbell => 'Mancuerna';

  @override
  String get equipMachine => 'Máquina';

  @override
  String get equipCable => 'Polea';

  @override
  String get equipBodyweight => 'Peso corporal';

  @override
  String get equipKettlebell => 'Kettlebell';

  @override
  String get equipBench => 'Banco';

  @override
  String get equipRack => 'Rack';

  @override
  String get equipPullupBar => 'Barra fija';

  @override
  String get equipDipBars => 'Paralelas';
}
