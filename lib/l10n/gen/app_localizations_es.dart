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
  String get onboardingTitle => 'REGISTRA.|SUPERA.|REPITE.';

  @override
  String get onboardingFinish => 'SIGUIENTE';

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
  String get onboardingBody => 'Tus series y tus PRs. Sin cuentas, 100% local.';

  @override
  String get onboardingStart => 'EMPEZAR';

  @override
  String get onboardingLevelCta => 'LISTO, A ENTRENAR';

  @override
  String get next => 'SIGUIENTE';

  @override
  String stepOf(int n, int total) {
    return 'Paso $n de $total';
  }

  @override
  String get goalTitle => '¿A QUÉ|VIENES?';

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
  String get levelTitle => '¿CUÁNTO|LLEVAS?';

  @override
  String get levelBody => 'Ajustamos pesos y descansos a tu nivel.';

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
  String get nameTitle => '¿CÓMO TE|LLAMAMOS?';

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
  String deleteRoutineInPlan(Object days) {
    return 'Está en tu semana ($days).';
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

  @override
  String get notifTitle1 => 'QUE NO SE TE';

  @override
  String get notifTitle2 => 'PASE EL DÍA.';

  @override
  String get notifBody => 'Un recordatorio a la hora de tu entreno. Nada más.';

  @override
  String get notifEnable => 'ACTIVAR RECORDATORIOS';

  @override
  String get notNow => 'Ahora no';

  @override
  String get addSet => 'AÑADIR SERIE';

  @override
  String get change => 'Cambiar';

  @override
  String get colKg => 'KG';

  @override
  String get colReps => 'REPS';

  @override
  String get colSet => 'SERIE';

  @override
  String get discardWorkout => 'Descartar entreno';

  @override
  String get doneLabel => 'Hecha';

  @override
  String get dragHint => 'Desliza el peso ← → para ±2,5 kg · Desliza la fila ← para borrar';

  @override
  String exerciseOf(Object n, Object total, Object time) {
    return 'EJERCICIO $n DE $total · $time';
  }

  @override
  String get exercisesTitle => 'Ejercicios';

  @override
  String finishBody(Object done, Object total) {
    return '$done de $total series hechas. Lo que falte no cuenta.';
  }

  @override
  String get finishConfirm => 'TERMINAR';

  @override
  String get finishQuestion => '¿Terminar entreno?';

  @override
  String get finishWorkout => 'TERMINAR ENTRENO';

  @override
  String get firstTime => 'Primera vez: elige tu peso';

  @override
  String get keepGoing => 'SEGUIR';

  @override
  String markSet(Object n) {
    return 'Marcar serie $n como hecha';
  }

  @override
  String get nextExercise => 'SIGUIENTE EJERCICIO';

  @override
  String get notes => 'Notas';

  @override
  String get notesHint => 'Agarre, sensaciones, ajustes de máquina…';

  @override
  String get optional => 'Opcional';

  @override
  String prDelta(Object delta, Object set) {
    return '+$delta kg vs tu mejor marca · $set';
  }

  @override
  String prE1rm(Object kg) {
    return '1RM ESTIMADO $kg KG';
  }

  @override
  String prMaxKg(Object kg) {
    return 'PESO MÁXIMO $kg KG';
  }

  @override
  String prRepsAt(Object reps, Object kg) {
    return '$reps REPS CON $kg KG';
  }

  @override
  String get prRow => 'Récord';

  @override
  String get prTitle => '¡RÉCORD!';

  @override
  String previousSet(Object value) {
    return 'Anterior: $value';
  }

  @override
  String get restLabel => 'DESCANSO';

  @override
  String restNext(Object next) {
    return 'Siguiente: $next';
  }

  @override
  String rirN(Object n) {
    return 'RIR $n';
  }

  @override
  String get rirQuestion => '¿CUÁNTAS TE QUEDABAN? (RIR)';

  @override
  String get save => 'GUARDAR';

  @override
  String get setDeleted => 'Serie borrada';

  @override
  String setDoneCta(Object value) {
    return 'SERIE HECHA · $value';
  }

  @override
  String setN(Object n) {
    return 'Serie $n';
  }

  @override
  String get setTypeTitle => 'Tipo de serie';

  @override
  String get setTypeDrop => 'Drop set';

  @override
  String get setTypeDropBody => 'Baja el peso sin descanso';

  @override
  String get setTypeFailure => 'Al fallo';

  @override
  String get setTypeFailureBody => 'Hasta no poder otra rep';

  @override
  String get setTypeNormal => 'Normal';

  @override
  String get setTypeNormalBody => 'Cuenta para kilos movidos y récords';

  @override
  String get setTypeWarmup => 'Calentamiento';

  @override
  String get setTypeWarmupBody => 'No cuenta para kilos movidos ni récords';

  @override
  String get setTypeFooter => 'Toca el número de serie para cambiar su tipo.';

  @override
  String setTypeOf(Object n) {
    return 'Tipo de la serie $n';
  }

  @override
  String get skipRest => 'SALTAR';

  @override
  String get suggestedLabel => 'Sugerido: sube un poco';

  @override
  String supersetTag(Object g) {
    return 'SUPERSERIE $g';
  }

  @override
  String upNext(Object name) {
    return 'Siguiente: $name';
  }

  @override
  String get workoutOptions => 'Opciones del entreno';

  @override
  String get copied => 'Resumen copiado';

  @override
  String get done => 'LISTO';

  @override
  String get durationLabel => 'Duración';

  @override
  String get newPrTitle => '¡NUEVO|RÉCORD!';

  @override
  String get otherPrs => 'Otros récords hoy';

  @override
  String prCardKicker(Object name) {
    return 'NUEVO PR · $name';
  }

  @override
  String sessionDoneKicker(Object min) {
    return 'SESIÓN COMPLETA · $min MIN';
  }

  @override
  String get sessionDoneTitle => 'SESIÓN|COMPLETA.';

  @override
  String get setsLabel => 'Series';

  @override
  String get share => 'COMPARTIR';

  @override
  String shareText(Object routine, Object min, Object kg, Object sets) {
    return 'SQWAT · $routine: $min min, $kg kg, $sets series. Hoy no se negoció nada.';
  }

  @override
  String streakLine(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Racha de $days días. Sigue así.',
      one: 'Racha de 1 día. Sigue así.',
    );
    return '$_temp0';
  }

  @override
  String get volumeLabel => 'Kilos del entreno';

  @override
  String get todayFree => 'ENTRENO LIBRE';

  @override
  String get todayFreeBody => 'Sin rutina asignada hoy. Elige una en Entrenos.';

  @override
  String get hello => 'Hola';

  @override
  String helloName(Object name) {
    return 'Hola, $name';
  }

  @override
  String get reminders => 'Recordatorios';

  @override
  String todayDay(Object name) {
    return 'DÍA DE $name';
  }

  @override
  String streakTitle(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days DÍAS',
      one: '1 DÍA',
    );
    return '$_temp0';
  }

  @override
  String get streakSub => 'Racha activa. No la sueltes.';

  @override
  String get inProgress => 'EN CURSO';

  @override
  String todayMeta(Object exercises, Object min, Object sets) {
    return '$exercises ejercicios · $min min · $sets series';
  }

  @override
  String get continueWorkout => 'CONTINUAR';

  @override
  String get weekVolume => 'Kilos movidos';

  @override
  String get prLabel => 'Último PR';

  @override
  String prOf(Object name) {
    return 'PR $name';
  }

  @override
  String get footerTagline => 'Baja hondo, sube fuerte.';

  @override
  String get restDayKicker => 'HOY TOCA';

  @override
  String get restDayTitle => 'DESCANSAR.';

  @override
  String get restDayBody => 'El músculo crece cuando paras.';

  @override
  String get trainAnyway => 'ENTRENAR IGUAL';

  @override
  String get startWorkout => 'EMPEZAR';

  @override
  String get last7Days => 'Últimos 7 días';

  @override
  String get last12Weeks => 'Últimas 12 semanas';

  @override
  String get last12Months => 'Últimos 12 meses';

  @override
  String get progressTitle => 'PROGRESO';

  @override
  String get noProgressTitle => 'Aún sin datos';

  @override
  String get noProgressBody => 'Registra tu primera sesión y aquí verás cómo subes.';

  @override
  String get week => 'Semana';

  @override
  String get month => 'Mes';

  @override
  String get year => 'Año';

  @override
  String bestSetOf(Object name) {
    return '$name · MEJOR SERIE';
  }

  @override
  String get todayShort => 'HOY';

  @override
  String get sessionsLabel => 'Sesiones';

  @override
  String vsPrevious(Object n) {
    return '$n vs anterior';
  }

  @override
  String get consistency => 'Constancia';

  @override
  String bestStreakN(Object n) {
    return 'mejor racha $n d';
  }

  @override
  String get volumePerDay => 'KILOS MOVIDOS POR DÍA';

  @override
  String unlockedOf(Object n, Object total) {
    return '$n de $total desbloqueados';
  }

  @override
  String get achievementsTitle => 'LOGROS';

  @override
  String unlockedOn(Object date) {
    return 'Desbloqueado el $date';
  }

  @override
  String get locked => 'Bloqueado';

  @override
  String get lastAchievement => 'ÚLTIMO LOGRO';

  @override
  String get nextAchievement => 'PRÓXIMO LOGRO';

  @override
  String get athlete => 'Atleta';

  @override
  String levelDays(Object level, Object days) {
    return '$level · $days días/sem';
  }

  @override
  String streakTag(Object n) {
    return 'RACHA $n';
  }

  @override
  String sessionsTag(Object n) {
    return '$n SESIONES';
  }

  @override
  String get settings => 'AJUSTES';

  @override
  String get restNotifications => 'Avisos de descanso';

  @override
  String get sounds => 'Sonidos';

  @override
  String get vibration => 'Vibración';

  @override
  String get defaultRest => 'Descanso por defecto';

  @override
  String get trainingDays => 'Días de entreno';

  @override
  String get exportCsv => 'Exportar datos (CSV)';

  @override
  String get localBackup => 'Copia de seguridad local';

  @override
  String get comingPhase2 => 'Llega en la fase 2.';

  @override
  String get profileFooter => 'SQWAT 1.0 · Tus datos viven en este teléfono.';

  @override
  String get progressPrs => 'TUS RÉCORDS';

  @override
  String get progressCalendar => 'CALENDARIO';

  @override
  String get progressHistory => 'HISTORIAL';

  @override
  String historySets(Object n) {
    return '$n series';
  }

  @override
  String get errorTitle => 'ALGO FALLÓ';

  @override
  String get errorBody => 'No perdiste nada: tus series ya están guardadas. Prueba otra vez.';

  @override
  String get retry => 'REINTENTAR';

  @override
  String get backHome => 'VOLVER A INICIO';

  @override
  String get testSound => 'Probar sonido';

  @override
  String get testVibration => 'Probar vibración';

  @override
  String get testAction => 'PROBAR';

  @override
  String get comingSoon => 'Próximamente';

  @override
  String get tabDemo => 'Demo';

  @override
  String get tabTech => 'Técnica';

  @override
  String get demoHint => 'Bucle activo · toca un fotograma para ir a ese paso';

  @override
  String get demoHintOff => 'Bucle apagado · toca un fotograma para ir a ese paso';

  @override
  String get mapLegendPrimary => 'Principal';

  @override
  String get mapLegendSecondary => 'Secundario';

  @override
  String get mapLegendNone => 'No trabaja';

  @override
  String get mapFront => 'FRENTE';

  @override
  String get mapBack => 'ESPALDA';

  @override
  String get breathing => 'Respiración';

  @override
  String mistakeWhy(Object why) {
    return 'Por qué: $why';
  }

  @override
  String get play => 'Reproducir';

  @override
  String get pause => 'Pausar';

  @override
  String get loopToggle => 'Repetir en bucle';

  @override
  String demoSpeed(Object x) {
    return 'Velocidad $x';
  }

  @override
  String get timedNote => 'En este ejercicio las repeticiones son segundos.';

  @override
  String get timedTitle => 'Por tiempo';

  @override
  String get streakDetailTitle => 'Racha';

  @override
  String streakDaysBig(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'DÍAS|DE RACHA',
      one: 'DÍA|DE RACHA',
    );
    return '$_temp0';
  }

  @override
  String streakRecord(Object n) {
    return 'récord: $n';
  }

  @override
  String get last5Weeks => 'Últimas 5 semanas';

  @override
  String get rules => 'Reglas';

  @override
  String get ruleTrain => 'Entrenar o descansar en un día planificado suma.';

  @override
  String get ruleMiss => 'Saltarte un día de entreno la rompe.';

  @override
  String get ruleFreeze => '1 comodín por mes para salvarla.';

  @override
  String get freezeAvailable => 'Comodín de este mes: disponible. Se usa solo si fallas un día.';

  @override
  String get freezeUsed => 'Comodín de este mes: ya usado.';

  @override
  String get achievementUnlocked => 'LOGRO DESBLOQUEADO';

  @override
  String get achievementContinue => 'Seguir';

  @override
  String get menuDuplicate => 'Duplicar';

  @override
  String get oneTap => '1 toque';

  @override
  String get copyToDays => 'Copiar a otros días';

  @override
  String get startNow => 'Empezar ahora';

  @override
  String get changeRoutine => 'Cambiar rutina';

  @override
  String get markRest => 'Marcar descanso';

  @override
  String get clearDay => 'Dejar sin asignar';

  @override
  String get withUndo => 'con deshacer';

  @override
  String get deleteMenu => 'Eliminar';

  @override
  String get copyToDaysTitle => 'COPIAR A OTROS DÍAS';

  @override
  String get copyHint => 'Toca los días. Se copia tal cual.';

  @override
  String alreadyHave(Object days) {
    return '$days ya tienen esta rutina';
  }

  @override
  String copyToDay(Object day) {
    return 'COPIAR A $day';
  }

  @override
  String copyToNDays(int n) {
    return 'COPIAR A $n DÍAS';
  }

  @override
  String get copyPickDays => 'ELIGE DÍAS';

  @override
  String routineDuplicated(Object name) {
    return '“$name” duplicada';
  }

  @override
  String copiedToDays(Object days) {
    return 'Copiada a $days';
  }

  @override
  String get confirmOnlyHere => 'Solo pedimos confirmación en este caso.';

  @override
  String get deleteRoutineQBig => '¿ELIMINAR RUTINA?';

  @override
  String get advancedSettings => 'AJUSTES AVANZADOS';

  @override
  String get weightLabel => 'PESO';

  @override
  String get repRange => 'RANGO DE REPS';

  @override
  String get advRest => 'DESCANSO';

  @override
  String get supersetLabel => 'SUPERSERIE';

  @override
  String get supersetNo => 'No';

  @override
  String get supersetNext => 'Con siguiente';

  @override
  String get noteHint => 'Nota: agarre, tempo, pausa…';

  @override
  String lastTime(Object kg) {
    return 'Última vez: $kg kg';
  }

  @override
  String restPill(Object s) {
    return '$s s';
  }

  @override
  String restPillMin(Object m) {
    return '$m min';
  }

  @override
  String get removeExercise => 'Quitar ejercicio';

  @override
  String get summaryTitle => 'Resumen';

  @override
  String get sumDuration => 'DURACIÓN';

  @override
  String get sumSets => 'SERIES';

  @override
  String get volumeEst => 'KILOS EST.';

  @override
  String get musclesWorked => 'MÚSCULOS TRABAJADOS';

  @override
  String get saveRoutineBig => 'GUARDAR RUTINA';

  @override
  String get minUnit => 'min';

  @override
  String get tonUnit => 't';

  @override
  String get bodyKicker => 'MEDIDAS CORPORALES';

  @override
  String get tabWeight => 'Peso';

  @override
  String get tabMeasures => 'Medidas';

  @override
  String get tabPhotos => 'Fotos';

  @override
  String get weightTitle => 'PESO';

  @override
  String get measuresTitle => 'MEDIDAS';

  @override
  String get photosTitle => 'FOTOS';

  @override
  String get currentLabel => 'ACTUAL';

  @override
  String trend30(Object delta) {
    return '$delta KG / 30 D';
  }

  @override
  String get todayWord => 'Hoy';

  @override
  String get todayUpper => 'HOY';

  @override
  String get monthsShort => 'ene,feb,mar,abr,may,jun,jul,ago,sep,oct,nov,dic';

  @override
  String get logWeight => 'REGISTRAR PESO';

  @override
  String get logWeightTitle => 'Tu peso de hoy';

  @override
  String get logMeasures => 'REGISTRAR MEDIDAS';

  @override
  String get logMeasuresTitle => 'Medidas de hoy';

  @override
  String get saveBig => 'GUARDAR';

  @override
  String get noWeightTitle => 'Aún no te has pesado';

  @override
  String get noWeightBody =>
      'Pésate en ayunas, 2–3 veces por semana. La línea muestra tu media de 7 días.';

  @override
  String lastMeasure(Object date) {
    return 'Última medición: $date · cada 2 semanas';
  }

  @override
  String get noMeasures => 'Mide cintura, pecho, brazo, muslo, cadera y cuello cada 2 semanas.';

  @override
  String get partCintura => 'CINTURA';

  @override
  String get partPecho => 'PECHO';

  @override
  String get partBrazo => 'BRAZO';

  @override
  String get partMuslo => 'MUSLO';

  @override
  String get partCadera => 'CADERA';

  @override
  String get partCuello => 'CUELLO';

  @override
  String get weightDeleted => 'Registro borrado';

  @override
  String get bodyEntry => 'Medidas corporales';

  @override
  String get bodyEntryHint => 'Peso, medidas y fotos';

  @override
  String get trendHint => 'Media de 7 días';

  @override
  String get compareLabel => 'COMPARAR';

  @override
  String allPhotos(int n) {
    return 'TODAS · $n';
  }

  @override
  String get onlyThisPhone => 'Solo en este teléfono';

  @override
  String get addPhoto => 'Añadir foto';

  @override
  String get takePhoto => 'Hacer foto';

  @override
  String get fromGallery => 'Elegir de la galería';

  @override
  String get noPhotosTitle => 'Tu primera foto';

  @override
  String get noPhotosBody =>
      'Misma luz, misma pose, cada 2 semanas. Las fotos se quedan solo en este teléfono.';

  @override
  String get deletePhotoQ => '¿Borrar esta foto?';

  @override
  String get photoDeleted => 'Foto borrada';

  @override
  String get deleteWord => 'BORRAR';

  @override
  String get cancelWord => 'CANCELAR';

  @override
  String get noSpaceTitle => 'SIN ESPACIO.';

  @override
  String get noSpaceBody => 'No podemos guardar fotos nuevas.\nTus series siguen guardándose.';

  @override
  String get freeSpace => 'LIBERAR ESPACIO';

  @override
  String get later => 'MÁS TARDE';

  @override
  String get fullWord => 'LLENO';

  @override
  String get vsWord => 'VS';

  @override
  String get photoSaved => 'Foto guardada';

  @override
  String get photoPickError => 'No se pudo abrir la cámara';

  @override
  String get setAsAfter => 'Toca una miniatura para compararla';

  @override
  String dayMonthUpper(int d, String m) {
    return '$d $m';
  }

  @override
  String get notifTitle => 'Notificaciones';

  @override
  String get notifPresetLabel => 'Preset · 1 toque';

  @override
  String get notifPresetFew => 'Pocas';

  @override
  String get notifPresetNormal => 'Normales';

  @override
  String get notifPresetAll => 'Todas';

  @override
  String get notifPresetCustom => 'Personalizado';

  @override
  String get notifTypeReminder => 'Recordatorio de entreno';

  @override
  String get notifTypeRest => 'Fin del descanso';

  @override
  String get notifTypeStreak => 'Racha en riesgo';

  @override
  String get notifTypePr => 'PR logrado';

  @override
  String get notifTypeWeekly => 'Resumen semanal';

  @override
  String get notifTypeRecovery => 'Sugerencia de recuperación';

  @override
  String get notifSubRest => 'Vibración + sonido';

  @override
  String get notifSubStreak => '21:00 si no entrenaste';

  @override
  String get notifSubPr => 'Con botón Compartir';

  @override
  String get notifSubWeekly => 'Domingo 20:00';

  @override
  String get notifSubRecovery => 'Cuando estés listo';

  @override
  String notifSubReminderNoDays(Object time) {
    return 'Sin días en el plan · $time';
  }

  @override
  String get notifQuiet => 'Horas de silencio';

  @override
  String notifPresetNote(Object preset, Object on, Object total) {
    return '\"$preset\": $on de $total activas. Cambia uno y pasa a Personalizado.';
  }

  @override
  String notifCustomNote(Object on, Object total) {
    return 'Personalizado: $on de $total activas. Toca un preset para volver.';
  }

  @override
  String get notifReminderTime => 'Hora del recordatorio';

  @override
  String get notifDenied =>
      'Activa las notificaciones de SQWAT en los ajustes de Android para recibir avisos.';

  @override
  String notifRemTitle(Object routine) {
    return 'Hoy toca $routine';
  }

  @override
  String notifRemBody(Object time, Object count) {
    return '$time · $count ejercicios';
  }

  @override
  String get notifRemTitleGeneric => 'Hoy toca entrenar';

  @override
  String notifRemBodyGeneric(Object time) {
    return '$time · Tu plan te espera';
  }

  @override
  String get notifActStart => 'EMPEZAR';

  @override
  String get notifActSnooze => 'POSPONER 1 H';

  @override
  String get notifStreakTitle => 'Racha en riesgo';

  @override
  String notifStreakBody(Object days) {
    return '$days días. Entrena hoy o usa tu comodín.';
  }

  @override
  String get notifActTrain => 'ENTRENAR';

  @override
  String get notifWeeklyTitle => 'Resumen semanal';

  @override
  String get notifWeeklyBody => 'Mira tu semana: entrenos, kilos movidos y PR.';

  @override
  String get notifActWeekly => 'VER RESUMEN';

  @override
  String get notifQuietFrom => 'Desde';

  @override
  String get notifQuietTo => 'Hasta';

  @override
  String get backupTitle => 'Copia de seguridad';

  @override
  String get backupLast => 'Última copia';

  @override
  String get backupNever => 'Aún no hay copias';

  @override
  String backupToday(Object time) {
    return 'Hoy · $time';
  }

  @override
  String get backupCreate => 'Crear copia ahora';

  @override
  String get backupCreateSub => 'Guarda un archivo en tu teléfono';

  @override
  String get backupRestore => 'Restaurar copia';

  @override
  String get backupRestoreSub => 'Reemplaza los datos actuales';

  @override
  String get backupCsv => 'Exportar CSV';

  @override
  String get backupCsvSub => 'Series, sesiones y medidas';

  @override
  String get backupAuto => 'Copia automática semanal';

  @override
  String get backupAutoSub => 'Domingos 22:00';

  @override
  String get backupNoCloud => 'Sin nube: tú controlas tus datos.';

  @override
  String get backupSaved => 'Copia guardada';

  @override
  String get csvSaved => 'CSV exportado';

  @override
  String get backupInvalid => 'Ese archivo no es una copia de SQWAT.';

  @override
  String get backupTooNew =>
      'Esta copia es de una versión más nueva de SQWAT. Actualiza la app para restaurarla.';

  @override
  String get backupConfirmTitle => '¿Restaurar esta copia?';

  @override
  String backupConfirmBody(Object date) {
    return 'Se reemplazarán todos tus datos actuales por los de la copia ($date).';
  }

  @override
  String get backupConfirmOk => 'RESTAURAR';

  @override
  String get restoringTitle => 'Restaurando';

  @override
  String restoringProgress(Object pct, Object done, Object total) {
    return '$pct% · $done de $total sesiones';
  }

  @override
  String get restoreStepVerified => 'Archivo verificado';

  @override
  String get restoreStepRoutines => 'Rutinas y ejercicios';

  @override
  String get restoreStepSessions => 'Sesiones y series';

  @override
  String get restoreStepBody => 'Medidas y fotos';

  @override
  String get restoringDontClose => 'No cierres la app.';

  @override
  String get restoreDone => 'Copia restaurada';

  @override
  String get restoreFailed => 'No se pudo restaurar. Tus datos no se han tocado.';

  @override
  String backupDateDay(Object day, Object time) {
    return '$day · $time';
  }

  @override
  String get themeTitle => 'Tema';

  @override
  String get themeAppearance => 'Apariencia';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeAccent => 'Acento';

  @override
  String get themeFollowSystem => 'Seguir tema del sistema';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get prsEmptyKicker => 'Marcas personales';

  @override
  String get prsEmptyTitle => 'Récords';

  @override
  String get prsEmptyHeadline => 'Tu primer PR te espera';

  @override
  String get prsEmptyBody => 'Registra series y aquí verás tus marcas.';

  @override
  String prsActive(Object n) {
    return '$n récords activos';
  }

  @override
  String get prsTitle => 'Tus PRs';

  @override
  String get todayLower => 'hoy';

  @override
  String get prNew => 'NUEVO';

  @override
  String get bodyweightShort => 'PC';

  @override
  String get calendarTitle => 'Calendario';

  @override
  String get calendarTrained => 'Entreno';

  @override
  String get calendarRest => 'Descanso';

  @override
  String get calendarNone => 'Sin registro';

  @override
  String calendarSessionsIn(Object m) {
    return 'SESIONES $m';
  }

  @override
  String calendarVsPrev(Object d, Object m) {
    return '$d vs $m';
  }

  @override
  String get currentStreak => 'RACHA ACTUAL';

  @override
  String get daysUnit => 'días';

  @override
  String historyCount(Object n) {
    return '$n sesiones';
  }

  @override
  String get historyTitle => 'Historial';

  @override
  String get freeWorkout => 'Entreno libre';

  @override
  String get progressPrsTile => 'Récords';

  @override
  String progressPrsHint(Object n) {
    return '$n marcas personales';
  }

  @override
  String get progressCalendarTile => 'Calendario';

  @override
  String progressCalendarHint(Object n) {
    return '$n sesiones este mes';
  }

  @override
  String get progressHistoryTile => 'Historial';

  @override
  String progressHistoryHint(Object n) {
    return '$n sesiones en total';
  }

  @override
  String get plansKicker => 'Elige y listo · Progresión automática';

  @override
  String get plansTitle => 'Planes';

  @override
  String get planActiveTag => 'Activo';

  @override
  String get planTagPopular => 'Popular';

  @override
  String planMeta(Object days, Object kg) {
    return '$days días · +$kg kg/semana';
  }

  @override
  String planWeeksDays(Object weeks, Object days) {
    return '$weeks semanas · $days días';
  }

  @override
  String get planAutoProgression => 'PROGRESIÓN AUTOMÁTICA';

  @override
  String planProgressionRule(Object kg) {
    return '+$kg kg si completas todas las reps.';
  }

  @override
  String planDeloadRule(Object weeks, Object pct) {
    return 'Descarga en semana $weeks ($pct %).';
  }

  @override
  String get planProgressionOff => 'Sin subidas: repites el peso cada semana.';

  @override
  String get planTypicalWeek => 'SEMANA TIPO';

  @override
  String get planLoadPerWeek => 'CARGA POR SEMANA';

  @override
  String get planStart => 'EMPEZAR PLAN';

  @override
  String get planSwitchTitle => '¿Cambiar de plan?';

  @override
  String planSwitchBody(Object name) {
    return 'Dejarás $name. Tus rutinas y sesiones se quedan.';
  }

  @override
  String get planSwitchOk => 'CAMBIAR';

  @override
  String planWeekOf(Object week, Object total) {
    return 'Semana $week/$total';
  }

  @override
  String get planThisWeek => 'ESTA SEMANA';

  @override
  String get planDeloadBadge => 'DESCARGA';

  @override
  String planBumpedTitle(Object kg) {
    return 'Subimos +$kg kg: completaste';
  }

  @override
  String get planBumpedBody => 'todas las series la semana pasada.';

  @override
  String get planKeptTitle => 'Mantenemos el peso:';

  @override
  String get planKeptBody => 'completa todas las reps y subimos.';

  @override
  String get planFirstTitle => 'Semana 1: encuentra tu peso.';

  @override
  String get planFirstBody => 'Si completas todas las reps, subimos solos.';

  @override
  String get planDeloadTitle => 'Semana de descarga (−10 %):';

  @override
  String get planDeloadBody => 'recupera y vuelve más fuerte.';

  @override
  String planStartDay(Object day) {
    return 'EMPEZAR $day';
  }

  @override
  String get planAllDone => 'SEMANA COMPLETA';

  @override
  String get planAbandon => 'Abandonar plan';

  @override
  String get planAbandoned => 'Plan abandonado';

  @override
  String get planEditTitle => 'PROGRESIÓN';

  @override
  String get planIncrement => 'Subida por semana';

  @override
  String get planDeloadPct => 'Descarga';

  @override
  String get planEditHint => 'Se aplica al cerrar cada semana. Nada es obligatorio.';

  @override
  String get plansTileTitle => 'Planes';

  @override
  String get plansTileHint => 'Programas que suben el peso por ti';

  @override
  String planActiveTileHint(Object name, Object week, Object total) {
    return '$name · semana $week/$total';
  }

  @override
  String get planFinished => '¡Plan terminado!';

  @override
  String get and => ' y ';

  @override
  String get toolsKicker => 'Calcula sin salir del entreno';

  @override
  String get toolsTitle => 'Herramientas';

  @override
  String get toolOneRm => '1RM';

  @override
  String get toolOneRmHint => 'Estima tu máximo';

  @override
  String get toolPlates => 'Discos';

  @override
  String get toolPlatesHint => 'Qué poner en la barra';

  @override
  String get toolWarmup => 'Calentamiento';

  @override
  String get toolWarmupHint => 'Series de aproximación';

  @override
  String get toolRest => 'Descanso';

  @override
  String get toolRestHint => 'Temporizador libre';

  @override
  String get toolsLast => 'ÚLTIMO CÁLCULO';

  @override
  String toolsLastOneRm(Object sets, Object kg) {
    return '$sets → 1RM $kg kg';
  }

  @override
  String get oneRmTitle => 'Calculadora 1RM';

  @override
  String get oneRmEstimated => '1RM ESTIMADO';

  @override
  String get oneRmEpley => 'Epley';

  @override
  String get oneRmBrzycki => 'Brzycki';

  @override
  String get oneRmPercents => 'PORCENTAJES';

  @override
  String oneRmReps(num min) {
    String _temp0 = intl.Intl.pluralLogic(
      min,
      locale: localeName,
      other: '$min reps',
      one: '1 rep',
    );
    return '$_temp0';
  }

  @override
  String oneRmRepsRange(Object min, Object max) {
    return '$min–$max reps';
  }

  @override
  String get oneRmUse => 'USAR EN MI RUTINA';

  @override
  String get oneRmUseTitle => '¿EN QUÉ EJERCICIO?';

  @override
  String get oneRmUseEmpty => 'Aún no tienes rutinas con ejercicios.';

  @override
  String oneRmUsed(Object name, Object kg) {
    return '$name: $kg kg';
  }

  @override
  String get kgUnit => 'kg';

  @override
  String get repsUnit => 'reps';

  @override
  String get platesTitle => 'Calculadora de discos';

  @override
  String get platesBar => 'BARRA';

  @override
  String get platesPerSide => 'POR LADO';

  @override
  String get platesQuick => 'RÁPIDO';

  @override
  String platesAvailable(Object list) {
    return 'Discos disponibles: $list';
  }

  @override
  String get platesOnlyBar => 'Solo la barra';

  @override
  String platesNotExact(Object kg) {
    return 'Con tus discos: $kg kg';
  }

  @override
  String get platesEditTitle => 'MIS DISCOS';

  @override
  String get platesEditHint => 'Toca para quitar o poner. Número = discos por lado.';

  @override
  String get platesTarget => 'Peso total';

  @override
  String get warmupTitle => 'Calentamiento';

  @override
  String get warmupTarget => 'OBJETIVO';

  @override
  String get warmupWork => 'TRABAJO';

  @override
  String warmupSets(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count series',
      one: '1 serie',
    );
    return '$_temp0';
  }

  @override
  String get warmupScheme => 'ESQUEMA';

  @override
  String get warmupShort => 'Corto';

  @override
  String get warmupStandard => 'Estándar';

  @override
  String get warmupLong => 'Largo';

  @override
  String get warmupAdd => 'AÑADIR AL ENTRENO';

  @override
  String warmupAdded(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count series de calentamiento añadidas',
      one: '1 serie de calentamiento añadida',
    );
    return '$_temp0';
  }

  @override
  String get warmupNoSession => 'Empieza un entreno para añadirlas.';

  @override
  String get warmupBarLetter => 'B';

  @override
  String get restToolTitle => 'Descanso';

  @override
  String get restToolStart => 'EMPEZAR';

  @override
  String get restToolPause => 'PAUSAR';

  @override
  String get restToolResume => 'SEGUIR';

  @override
  String get restToolReset => 'Reiniciar';

  @override
  String get restToolDone => '¡A por la siguiente!';

  @override
  String get tools => 'Herramientas';

  @override
  String get minus15 => '−15 s';

  @override
  String get plus15 => '+15 s';

  @override
  String get gymMode => 'Modo gimnasio';

  @override
  String get gymTitle => 'MODO GIMNASIO';

  @override
  String gymSetOf(Object n, Object total) {
    return 'SERIE $n DE $total';
  }

  @override
  String get gymDone => 'HECHO';

  @override
  String get gymNext => 'SIGUIENTE';

  @override
  String gymNextLine(Object name, Object sets, Object reps) {
    return '$name · $sets × $reps';
  }

  @override
  String get gymFinish => 'TERMINAR';

  @override
  String gymPrev(Object list) {
    return 'Anterior: $list';
  }

  @override
  String gymPlatesLine(Object list) {
    return '$list por lado';
  }

  @override
  String get gymSee => 'Ver';

  @override
  String get gymRightHand => 'Mano derecha';

  @override
  String get gymLeftHand => 'Mano izquierda';

  @override
  String get gymHand => 'MANO';

  @override
  String get gymLeft => 'Izquierda';

  @override
  String get gymRight => 'Derecha';

  @override
  String get gymScreenOn => 'Pantalla siempre encendida';

  @override
  String get gymScreenOnHint => 'Solo en modo gimnasio';

  @override
  String get gymVibration => 'Vibración';

  @override
  String get gymVibrationHint => 'Al terminar serie y descanso';

  @override
  String get gymSound => 'Sonido';

  @override
  String get gymSoundHint => 'Pitido 3-2-1 al final';

  @override
  String get gymAutoLock => 'Bloqueo automático';

  @override
  String get gymAutoLockHint => 'Tras marcar HECHO';

  @override
  String get gymReady => 'LISTO';

  @override
  String gymRestKicker(Object name, Object n) {
    return '$name · SERIE $n HECHA';
  }

  @override
  String gymRestOf(Object clock) {
    return 'DE $clock';
  }

  @override
  String get gymSkip => 'SALTAR';

  @override
  String gymRestNext(Object label) {
    return 'SIGUIENTE · $label';
  }

  @override
  String gymRestNextSet(Object n, Object kg, Object reps) {
    return 'SERIE $n · $kg × $reps';
  }

  @override
  String get gymLocked => 'PANTALLA BLOQUEADA';

  @override
  String get gymLockHint => 'Mantén pulsado 1 s para desbloquear';

  @override
  String get gymLockPocket => 'Los toques del bolsillo no cuentan series.';

  @override
  String get gymLock => 'Bloquear pantalla';

  @override
  String get gymSettings => 'Ajustes del modo';

  @override
  String get gymPlatesTitle => 'DISCOS';

  @override
  String gymPlatesMeta(Object kg, Object bar) {
    return '$kg KG · BARRA $bar';
  }

  @override
  String get gymPlatesFoot => 'Por lado · toca fuera para cerrar';

  @override
  String get gymAllDone => '¡ENTRENO COMPLETO!';

  @override
  String get gymBodyweight => 'Peso corporal';

  @override
  String get gymExit => 'Salir del modo gimnasio';

  @override
  String get swapTitle => 'CAMBIAR EJERCICIO';

  @override
  String get swapSub => 'Mismo músculo y equipo disponible';

  @override
  String get swapToday => 'Solo hoy';

  @override
  String get swapAlways => 'Siempre';

  @override
  String get swapBest => 'MEJOR';

  @override
  String get swapSearch => 'Buscar otro ejercicio…';

  @override
  String get swapFoot => '1 toque cambia. Peso sugerido según tu historial.';

  @override
  String get swapEmpty => 'No hay alternativas parecidas. Busca otro ejercicio.';

  @override
  String swapDone(Object name) {
    return 'Cambiado a $name';
  }

  @override
  String swapDoneAlways(Object name) {
    return 'Cambiado a $name también en la rutina';
  }

  @override
  String get swapTooltip => 'Cambiar ejercicio';

  @override
  String swappedFromTag(Object name) {
    return 'EN LUGAR DE $name';
  }

  @override
  String get progTag => 'PROGRESIÓN';

  @override
  String get progAccept => 'ACEPTAR';

  @override
  String get progIgnore => 'IGNORAR';

  @override
  String progUp(Object kg) {
    return 'SUBE A $kg KG';
  }

  @override
  String progDown(Object kg) {
    return 'BAJA A $kg KG';
  }

  @override
  String progDid(Object sets, Object reps, Object kg) {
    return 'Hiciste $sets × $reps con $kg kg';
  }

  @override
  String get progFailed => '2 sesiones sin completar las reps';

  @override
  String progFoot(Object kg) {
    return 'Aceptar actualiza todas las series. Ignorar mantiene $kg kg.';
  }

  @override
  String progDelta(Object d) {
    return '$d kg';
  }

  @override
  String get progTitle => 'Progresión automática';

  @override
  String get progSuggest => 'Sugerir subidas';

  @override
  String get progSuggestSub => 'Activado por defecto';

  @override
  String get progWhen => 'CUÁNDO SUBIR';

  @override
  String get progAllReps => 'Al completar todas las reps';

  @override
  String get progRecommended => 'Recomendado';

  @override
  String get progRir2 => 'Con RIR 2 o más';

  @override
  String get progRir2Sub => 'Si registras esfuerzo';

  @override
  String get progHowMuch => 'CUÁNTO SUBIR';

  @override
  String get progUpper => 'Tren superior';

  @override
  String get progLower => 'Tren inferior';

  @override
  String get progDumbbell => 'Mancuernas';

  @override
  String get progDeload => 'Bajar 10% tras 2 fallos';

  @override
  String get progDeloadSub => 'Si no completas las reps';

  @override
  String get progNote => 'Nada es obligatorio: cada sugerencia se puede ignorar.';

  @override
  String progAccepted(Object kg) {
    return 'Subida aceptada: $kg kg';
  }

  @override
  String get musclesTitle => 'Series por músculo';

  @override
  String get musclesThisWeek => 'Esta semana';

  @override
  String get musclesLastWeek => 'Semana pasada';

  @override
  String get musclesLegendHigh => '10+ series';

  @override
  String get musclesLegendMid => '5–9';

  @override
  String get musclesLegendLow => 'Menos de 5';

  @override
  String get musclesCardTitle => 'SERIES POR MÚSCULO · SEMANA';

  @override
  String musclesLow(Object muscle, Object n) {
    return '$muscle bajo esta semana. Hoy suma $n series.';
  }

  @override
  String get musclesEmpty => 'Aún no hay series esta semana. Entrena y verás tu mapa.';

  @override
  String get musclesTile => 'Series por músculo';

  @override
  String musclesTileHint(Object n) {
    return '$n series esta semana';
  }

  @override
  String get importTitle => 'Importar historial';

  @override
  String get importHeadline => 'Trae tus entrenos';

  @override
  String get importLead => 'Tus récords y progreso vienen contigo. Todo queda en este teléfono.';

  @override
  String get importCsvExported => 'Archivo CSV exportado';

  @override
  String get importOther => 'Otro CSV';

  @override
  String get importOtherSub => 'Detectamos las columnas';

  @override
  String get importHowStrong => 'Cómo exportar de Strong';

  @override
  String get importHowStrongPath => 'Perfil > Ajustes > Exportar datos.';

  @override
  String get importHowHint => 'Guarda el .csv y elígelo aquí.';

  @override
  String get importHowHevy => 'Cómo exportar de Hevy';

  @override
  String get importHowHevyPath => 'Perfil > Ajustes > Exportar y respaldar.';

  @override
  String get importHowCsv => 'Qué columnas necesitas';

  @override
  String get importHowCsvPath => 'Fecha, Ejercicio, Peso y Reps.';

  @override
  String get importHowCsvHint => 'RPE y tipo de serie son opcionales.';

  @override
  String get importPick => 'Elegir archivo';

  @override
  String get importBadFile =>
      'No reconocemos ese archivo. Elige un .csv con fecha, ejercicio y reps.';

  @override
  String get importFailed => 'No se pudo importar. No se ha cambiado nada.';

  @override
  String get importPreviewTitle => 'Vista previa';

  @override
  String importDetected(Object source, Object size) {
    return 'Detectado: $source · $size';
  }

  @override
  String get importWorkouts => 'entrenos';

  @override
  String get importExercises => 'ejercicios';

  @override
  String get importSince => 'desde';

  @override
  String get importColumns => 'Columnas · auto';

  @override
  String get importColDate => 'Fecha';

  @override
  String get importColExercise => 'Ejercicio';

  @override
  String get importColWeight => 'Peso (kg)';

  @override
  String get importColReps => 'Reps';

  @override
  String get importColRpe => 'RIR (convertido)';

  @override
  String get importColType => 'Tipo de serie';

  @override
  String get importColWorkout => 'Entreno';

  @override
  String get importColEnd => 'Fin';

  @override
  String get importExercisesLabel => 'Ejercicios';

  @override
  String importLinked(int n) {
    return '$n enlazados';
  }

  @override
  String importUnlinked(int n) {
    return '$n sin enlazar';
  }

  @override
  String get importReview => 'Revisar';

  @override
  String get importUnlinkedHint => 'Los sin enlazar se crean como ejercicios propios.';

  @override
  String importRun(int n) {
    return 'Importar $n entrenos';
  }

  @override
  String get importDoneTitle => 'Importado';

  @override
  String get importDoneSub => 'Tu historial ya está en SQWAT.';

  @override
  String get importRecords => 'récords';

  @override
  String importYears(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n años', one: '1 año');
    return '$_temp0';
  }

  @override
  String get importYearsLabel => 'de datos';

  @override
  String get importDoneNote => 'Progresión y PR ya usan estos datos.';

  @override
  String get importSeeProgress => 'Ver progreso';

  @override
  String get importFinish => 'Listo';

  @override
  String get backupImport => 'Importar de Strong o Hevy';

  @override
  String get backupImportSub => 'Trae tu historial desde un CSV';

  @override
  String shareMinutes(int n) {
    return '$n MIN';
  }

  @override
  String shareTonnes(Object t) {
    return '$t t';
  }

  @override
  String shareSets(int n) {
    return '$n series';
  }

  @override
  String sharePrLine(Object name, Object kg, int reps) {
    return 'PR · $name $kg KG × $reps';
  }

  @override
  String sharePrLineReps(Object name, int reps) {
    return 'PR · $name · $reps REPS';
  }

  @override
  String get shareSessionDone => 'SESIÓN COMPLETA';

  @override
  String get shareDuration => 'DURACIÓN';

  @override
  String get shareVolume => 'KILOS DEL ENTRENO';

  @override
  String get shareSetsLabel => 'SERIES';

  @override
  String get shareRecords => 'RÉCORDS';

  @override
  String get shareMinUnit => 'MIN';

  @override
  String get shareTonUnit => 'T';

  @override
  String get sharePrUnit => 'PR';

  @override
  String shareReps(int n) {
    return '$n reps';
  }

  @override
  String shareTonnesCaps(Object t) {
    return '$t T';
  }

  @override
  String shareSetsCaps(int n) {
    return '$n SERIES';
  }

  @override
  String get shareNewPr => 'NUEVO PR';

  @override
  String get shareAchievementUnlocked => 'LOGRO DESBLOQUEADO';

  @override
  String get shareStreakDays => 'DÍAS DE RACHA';

  @override
  String shareStreakRecord(int record, int week) {
    return 'Récord: $record · Semana $week';
  }

  @override
  String get shareWorkoutTitle => 'Compartir entreno';

  @override
  String get shareOptionsTitle => 'Opciones';

  @override
  String get shareAchievementTitle => 'Compartir logro';

  @override
  String get shareStreakTitle => 'Compartir racha';

  @override
  String get shareTplPoster => 'Póster';

  @override
  String get shareTplStats => 'Datos';

  @override
  String get shareTplMinimal => 'Mínimo';

  @override
  String get shareTplStreak => 'Racha';

  @override
  String get sharePost => 'Post 4:5';

  @override
  String get shareStory => 'Historia 9:16';

  @override
  String get shareOptionsCta => 'OPCIONES';

  @override
  String get shareCta => 'COMPARTIR';

  @override
  String get shareFooter => '1 toque: plantilla · 1 toque: compartir';

  @override
  String get shareShowWeight => 'Mostrar peso';

  @override
  String get sharePrBadge => 'Insignia de PR';

  @override
  String get shareBgLabel => 'FONDO';

  @override
  String get shareBgVolt => 'Volt';

  @override
  String get shareBgInk => 'Ink';

  @override
  String get shareTemplateLabel => 'PLANTILLA';

  @override
  String get shareSheetTitle => 'COMPARTIR';

  @override
  String get shareToInstagram => 'Instagram';

  @override
  String get shareToStories => 'Historias';

  @override
  String get shareToWhatsapp => 'WhatsApp';

  @override
  String get shareToX => 'X';

  @override
  String get shareToSave => 'Guardar';

  @override
  String get shareToMore => 'Más';

  @override
  String get shareFondoVolt => 'Fondo Volt';

  @override
  String get shareFondoInk => 'Fondo Ink';

  @override
  String get shareAchievementNote => 'Se genera al desbloquear. Sin editar nada.';

  @override
  String get shareAchievementCta => 'COMPARTIR LOGRO';

  @override
  String get shareStreakCta => 'COMPARTIR RACHA';

  @override
  String get shareSaved => 'Imagen guardada en tu galería';

  @override
  String shareNotInstalled(Object app) {
    return '$app no está instalada. Prueba con Más.';
  }

  @override
  String get shareFailed => 'No se pudo compartir. Prueba con Más.';

  @override
  String get recoveryTitle => 'Recuperación';

  @override
  String get recoveryReady => 'Listo';

  @override
  String get recoveryRecovering => 'Recuperando';

  @override
  String get recoveryFatigued => 'Fatigado';

  @override
  String get recoveryCheckin => 'CHECK-IN · 1 TOQUE';

  @override
  String get recoverySleep => 'SUEÑO';

  @override
  String get recoveryEnergy => 'ENERGÍA';

  @override
  String recoverySleepValue(int h, int m) {
    return '$h h $m';
  }

  @override
  String recoverySleepHours(int h) {
    return '$h h';
  }

  @override
  String get recoverySleepTap => 'Toca';

  @override
  String get recoverySuggestKicker => 'QUÉ ENTRENAR HOY';

  @override
  String recoveryReadyOne(Object muscles) {
    return '$muscles está listo';
  }

  @override
  String recoveryReadyMany(Object muscles) {
    return '$muscles están listos';
  }

  @override
  String get recoveryAnd => ' y ';

  @override
  String get recoveryRestTitle => 'DESCANSO ACTIVO';

  @override
  String get recoveryRestBody => 'Casi todo está recuperando. Movilidad o cardio suave.';

  @override
  String get recoveryWeekly => 'CARGA SEMANAL';

  @override
  String get recoveryLoadLow => 'BAJA';

  @override
  String get recoveryLoadNormal => 'NORMAL';

  @override
  String get recoveryLoadHigh => 'ALTA';

  @override
  String recoveryWeekLabel(int n) {
    return 'S$n';
  }

  @override
  String get recoveryDeloadTitle => 'SEMANA DE DESCARGA';

  @override
  String recoveryDeloadBody(int n, int pct) {
    return 'Carga alta $n semanas.\nPropuesta: −$pct% series.';
  }

  @override
  String get recoveryApply => 'APLICAR';

  @override
  String recoveryDeloadApplied(int pct) {
    return 'Descarga aplicada: −$pct% de series 7 días';
  }

  @override
  String get recoveryNotice =>
      'Orientativo: se calcula con tus series, sueño y energía. No es consejo médico; escucha a tu cuerpo.';

  @override
  String recoveryEmptyTitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ENTRENA $n VECES',
      one: 'ENTRENA 1 VEZ',
    );
    return '$_temp0';
  }

  @override
  String get recoveryEmptyBody => 'y verás qué músculos están listos.';

  @override
  String get recoveryEmptyKicker => 'MIENTRAS TANTO · ¿CÓMO DORMISTE?';

  @override
  String recoveryStart(Object name) {
    return 'Empezar $name';
  }

  @override
  String get sleepTitle => 'Sueño';

  @override
  String get sleepHowMuch => '¿CUÁNTO DORMISTE?';

  @override
  String get sleepHoursMax => '9 h+';

  @override
  String get sleepQuality => 'CALIDAD';

  @override
  String get sleepQ1 => 'Mal';

  @override
  String get sleepQ2 => 'Regular';

  @override
  String get sleepQ3 => 'Bien';

  @override
  String get sleepQ4 => 'Genial';

  @override
  String get sleepBedWake => 'ACOSTARSE · LEVANTARSE';

  @override
  String get sleepPrefill => 'Prellenado con tu media. Toca GUARDAR y listo.';

  @override
  String sleepSaved(Object value) {
    return 'Sueño guardado: $value';
  }

  @override
  String energySaved(int n) {
    return 'Energía $n de 5';
  }

  @override
  String energyLevel(int n) {
    return 'Energía $n';
  }

  @override
  String get recoveryTile => 'Recuperación';

  @override
  String get recoveryTileHint => 'Qué entrenar hoy y tu sueño';

  @override
  String get restRecoveryPlan => 'PLAN DE RECUPERACIÓN';

  @override
  String get restSleepRow => 'Sueño';

  @override
  String get restSleepEmpty => 'Toca para registrar';

  @override
  String get restSeeRecovery => 'VER RECUPERACIÓN';

  @override
  String widgetMeta(int n, int min) {
    return '$n ej · $min min';
  }

  @override
  String widgetVolume(Object t, Object delta) {
    return '$t t esta semana · $delta';
  }

  @override
  String widgetActiveMeta(int min, int sets) {
    return '$min min · $sets series';
  }

  @override
  String get widgetContinue => 'CONTINUAR';

  @override
  String get prNotifKicker => 'NUEVO PR';

  @override
  String get prNotifView => 'VER';

  @override
  String get pfKicker => 'Paso 1 de 4 · Todo opcional';

  @override
  String get pfTitle => 'Tu perfil|en 10 segundos';

  @override
  String get pfBody => 'Afinamos pesos sugeridos y tu IMC. Desliza.';

  @override
  String get pfGender => 'Género';

  @override
  String get genderMale => 'Hombre';

  @override
  String get genderFemale => 'Mujer';

  @override
  String get genderOther => 'Otro';

  @override
  String get genderNone => 'Prefiero no decir';

  @override
  String get pfAge => 'Edad';

  @override
  String get pfHeight => 'Altura';

  @override
  String get pfWeight => 'Peso';

  @override
  String get pfYears => 'años';

  @override
  String pfYearsN(int n) {
    return '$n años';
  }

  @override
  String get bmiTitle => 'Tu IMC';

  @override
  String get bmiLow => 'Bajo';

  @override
  String get bmiNormal => 'Normal';

  @override
  String get bmiOver => 'Sobrepeso';

  @override
  String get bmiObese => 'Obesidad';

  @override
  String get bmiBadgeLow => 'Peso bajo';

  @override
  String get bmiBadgeNormal => 'Normal';

  @override
  String get bmiBadgeOverLight => 'Sobrepeso leve';

  @override
  String get bmiBadgeOver => 'Sobrepeso';

  @override
  String get bmiBadgeObese => 'Obesidad';

  @override
  String get bmiEmpty => 'Desliza altura y peso para verlo.';

  @override
  String get bmiNote => 'El IMC es orientativo: no distingue músculo de grasa.';

  @override
  String get bmiNote2 => 'Puedes cambiar todo en Ajustes › Perfil.';

  @override
  String get injKicker => 'Paso 3 de 4';

  @override
  String get injTitle => '¿Algo te|molesta?';

  @override
  String get injBody => 'Toca las zonas. Adaptamos ejercicios y planes.';

  @override
  String get injFront => 'Frontal';

  @override
  String get injBack => 'Posterior';

  @override
  String get injNone => 'Ninguna';

  @override
  String injMore(int n) {
    return '+$n';
  }

  @override
  String get injWarn => '⚠ Orientativo. No reemplaza a un médico o fisio.';

  @override
  String get zone_cuello => 'Cuello';

  @override
  String get zone_hombro => 'Hombro';

  @override
  String get zone_codo => 'Codo';

  @override
  String get zone_muneca => 'Muñeca';

  @override
  String get zone_cadera => 'Cadera';

  @override
  String get zone_rodilla => 'Rodilla';

  @override
  String get zone_tobillo => 'Tobillo';

  @override
  String get zone_lumbar => 'Espalda baja';

  @override
  String sideLeft(Object zone) {
    return '$zone izq.';
  }

  @override
  String sideRight(Object zone) {
    return '$zone der.';
  }

  @override
  String sideLeftLong(Object zone) {
    return '$zone izquierda';
  }

  @override
  String sideRightLong(Object zone) {
    return '$zone derecha';
  }

  @override
  String get sevLeve => 'Leve';

  @override
  String get sevModerada => 'Moderada';

  @override
  String get sevFuerte => 'Fuerte';

  @override
  String get sevLeveSub => 'Entreno normal';

  @override
  String get sevModeradaSub => 'Evito cargas';

  @override
  String get sevFuerteSub => 'Me duele ya';

  @override
  String get injAcute => 'Aguda · reciente';

  @override
  String get injChronic => 'Crónica · +6 sem';

  @override
  String get injAcuteShort => 'aguda';

  @override
  String get injChronicShort => 'crónica';

  @override
  String get injSheetKicker => 'Zona seleccionada';

  @override
  String get injHowMuch => '¿Cuánto molesta?';

  @override
  String get injSince => '¿Desde cuándo?';

  @override
  String injSheetNote(Object zone) {
    return 'Marcaremos ejercicios que cargan la $zone y te sugeriremos alternativas.';
  }

  @override
  String get injRemove => 'Quitar zona';

  @override
  String injLoadBadge(Object zone) {
    return '⚠ Carga tu $zone';
  }

  @override
  String injCardTitle(Object zone, Object sev, Object since) {
    return 'Tienes $zone marcada ($sev, $since).';
  }

  @override
  String get injCardBody => 'Si duele, baja el rango o cambia el ejercicio.';

  @override
  String get injSeeZone => 'Ver mi zona ›';

  @override
  String get altTitle => 'Alternativas sugeridas';

  @override
  String altHint(Object zone) {
    return 'Menos carga en $zone';
  }

  @override
  String get altIdeal => 'Ideal';

  @override
  String get altCare => 'Con cuidado';

  @override
  String altNoLoad(Object muscle, Object zone) {
    return '$muscle · sin carga en $zone';
  }

  @override
  String altSomeLoad(Object muscle) {
    return '$muscle · carga moderada';
  }

  @override
  String plansForMy(Object zone) {
    return 'Para mi $zone';
  }

  @override
  String planAdaptedHero(Object zone) {
    return '✓ Adaptado a tu $zone';
  }

  @override
  String get planTagAdapted => 'Adaptado';

  @override
  String planTagLoads(Object zone) {
    return 'Carga $zone';
  }

  @override
  String planTagChanges(int n) {
    return '$n cambios';
  }

  @override
  String get planTagChange1 => '1 cambio';

  @override
  String planChangedLine(int n, Object zone) {
    return '$n ejercicios cambiados por tu $zone';
  }

  @override
  String planNoneLoad(Object zone) {
    return 'Ningún ejercicio carga tu $zone';
  }

  @override
  String injSwapToast(Object from, Object to, Object zone) {
    return 'Cambiamos $from por $to por tu $zone';
  }

  @override
  String get secMyBody => 'Mi cuerpo';

  @override
  String get rowQuickProfile => 'Perfil rápido';

  @override
  String get rowInjuries => 'Lesiones y molestias';

  @override
  String get rowTutorial => 'Ver tutorial';

  @override
  String get injuriesNoneValue => 'Ninguna';

  @override
  String get bodyPageTitle => 'Perfil rápido';

  @override
  String get injPageTitle => 'Lesiones y molestias';

  @override
  String get tut1Kicker => 'Bienvenido';

  @override
  String get tut1Title => 'Baja hondo.|Sube fuerte.';

  @override
  String get tut1Body => 'Registra. Supera. Repite. Te explicamos lo básico en 30 segundos.';

  @override
  String get tut2Kicker => 'Pocos toques';

  @override
  String get tut2Title => 'Entrena|sin escribir';

  @override
  String get tut2Body =>
      'Toca SERIE HECHA y listo. Repetimos tus pesos de la última vez y el descanso arranca solo.';

  @override
  String get tut2Art => 'Serie hecha';

  @override
  String get tut2Hint => '1 toque = 1 serie';

  @override
  String get tut3Kicker => 'Kilos movidos';

  @override
  String get tut3Title => 'Todo lo que|levantaste';

  @override
  String get tut3Body => 'Antes «volumen semanal». Suma peso × reps de todas tus series.';

  @override
  String get tut3Formula => 'series × reps × peso';

  @override
  String get tut4Kicker => '1RM';

  @override
  String get tut4Title => 'Tu repetición|máxima';

  @override
  String get tut4Body =>
      'El peso que podrías levantar una sola vez. Lo estimamos sin que lo pruebes.';

  @override
  String get tut4Use => 'Úsalo para elegir pesos: 75 % ≈ 76 kg';

  @override
  String get tut5Kicker => 'Racha y recuperación';

  @override
  String get tut5Title => 'Constancia|y descanso';

  @override
  String get tut5Body =>
      'Tu racha cuenta semanas cumplidas. El mapa te dice qué músculos están listos.';

  @override
  String get tutWeeks => 'Semanas';

  @override
  String tutStep(int n, int total, Object kicker) {
    return '$n/$total · $kicker';
  }

  @override
  String get tutStart => 'EMPEZAR';

  @override
  String get helpKicker => 'Ayuda';

  @override
  String get helpExample => 'Ejemplo';

  @override
  String get helpOk => 'ENTENDIDO';

  @override
  String get helpKgTitle => '¿Qué son los kilos movidos?';

  @override
  String get helpKgBody =>
      'Todo lo que levantaste: peso × reps de cada serie, sumado. Antes lo llamábamos «volumen».';

  @override
  String get helpKgFrom => '3 × 10 × 50';

  @override
  String get helpKgTo => '1.500 kg';

  @override
  String get helpKgFormula => 'series × reps × peso · el calentamiento no cuenta';

  @override
  String get helpKgWhy =>
      '¿Para qué sirve? Para ver si esta semana moviste más o menos que la anterior.';

  @override
  String get helpRmTitle => '¿Qué es el 1RM?';

  @override
  String get helpRmBody =>
      'Tu repetición máxima: el peso más alto que podrías levantar una sola vez. No hace falta probarlo, lo estimamos.';

  @override
  String get helpRmFrom => '80 kg × 8';

  @override
  String get helpRmTo => '≈101 kg';

  @override
  String get helpRmFormula => 'Fórmula de Epley: peso × (1 + reps/30)';

  @override
  String get helpRmWhy =>
      '¿Para qué sirve? Para elegir pesos (p. ej. 75 %) y ver si progresas aunque cambies las reps.';

  @override
  String get helpStreakTitle => '¿Qué es la racha?';

  @override
  String get helpStreakBody =>
      'Semanas seguidas cumpliendo tu meta de días. Un día flojo no la rompe: tienes comodines.';

  @override
  String get helpStreakFrom => '4 de 4 días';

  @override
  String get helpStreakTo => '+1 sem.';

  @override
  String get helpStreakFormula => 'Tu meta son tus días por semana (Ajustes)';

  @override
  String get helpStreakWhy =>
      '¿Para qué sirve? Para la constancia, que es lo que más te hace progresar.';

  @override
  String get helpRecTitle => '¿Qué es la recuperación?';

  @override
  String get helpRecBody =>
      'Estimamos cuánto ha descansado cada músculo según tus series, los días y tu sueño.';

  @override
  String get helpRecFrom => 'Pierna ayer';

  @override
  String get helpRecTo => '48 h';

  @override
  String get helpRecFormula => 'Rojo: cansado · Ámbar: casi · Volt: listo';

  @override
  String get helpRecWhy => '¿Para qué sirve? Para elegir qué entrenar hoy sin adivinar.';

  @override
  String helpSemantic(Object term) {
    return 'Ayuda: $term';
  }

  @override
  String get tutLeg => 'Pierna';

  @override
  String get tutBack => 'Espalda';

  @override
  String get tutChest => 'Pecho';

  @override
  String get stKicker => 'Compartir';

  @override
  String get stTitle => 'Elige estilo';

  @override
  String get stTransparent => '▦ Transparente (PNG)';

  @override
  String get stWithBg => 'Con fondo';

  @override
  String get stPreviewHint => 'Vista previa sobre transparente';

  @override
  String get stShowWeight => 'Mostrar peso';

  @override
  String get stColor => 'Color';

  @override
  String get stColorVolt => 'Volt';

  @override
  String get stColorBone => 'Hueso';

  @override
  String get stCta => 'Compartir PNG';

  @override
  String get stCtaBg => 'Compartir imagen';

  @override
  String get stMore => 'Más estilos';

  @override
  String get stName_minimal => 'Mínima';

  @override
  String get stName_heatmap => 'Mapa de calor';

  @override
  String get stName_bigStats => 'Estadísticas';

  @override
  String get stName_timeline => 'Línea';

  @override
  String get stName_prCard => 'Tarjeta PR';

  @override
  String get stName_weekCard => 'Semanal';

  @override
  String get stName_calendar => 'Calendario';

  @override
  String get stName_pngStat => 'Stat';

  @override
  String get stName_pngMetrics => 'Métricas';

  @override
  String get stName_pngList => 'Lista';

  @override
  String get stName_pngMuscles => 'Músculos';

  @override
  String get stName_pngStreak => 'Racha';

  @override
  String get stName_pngAchievement => 'Logro';

  @override
  String get stName_pngPrSeal => 'Sello PR';

  @override
  String get stName_pngWeek => 'Semana';

  @override
  String get stCalInk => 'Fondo Ink';

  @override
  String get stCalVolt => 'Fondo Volt';

  @override
  String get stSets => 'Series';

  @override
  String get stPrs => 'PRs';

  @override
  String get stTime => 'Tiempo';

  @override
  String get stMuscleMap => 'Mapa de músculos';

  @override
  String get stSetLine => 'Línea de series';

  @override
  String get stNewPr => 'Nuevo PR';

  @override
  String stPrMeta(int reps, Object kg) {
    return '$reps reps · 1RM estimado ≈ $kg kg';
  }

  @override
  String stPrMetaNoKg(int reps) {
    return '$reps reps · mejor serie del día';
  }

  @override
  String stPrCount(int n) {
    return '$n PRs hoy';
  }

  @override
  String stWeekN(int n) {
    return 'Semana $n';
  }

  @override
  String get stMyWeek => 'Mi semana';

  @override
  String get stKilosMoved => 'Kilos movidos';

  @override
  String get stSessions => 'Entrenos';

  @override
  String get stStreakDays => 'Días racha';

  @override
  String get stStreakBig1 => 'Días';

  @override
  String get stStreakBig2 => 'De racha';

  @override
  String get stThisWeek => 'Kilos movidos · esta semana';

  @override
  String get stWorked => 'Trabajado';

  @override
  String get stAchUnlocked => 'Logro desbloqueado';

  @override
  String get stNoAch => 'Sigue entrenando';

  @override
  String get stPrSeal => '★ Nuevo PR ★';

  @override
  String stKgOf(Object exercise) {
    return 'kg · $exercise';
  }

  @override
  String stRepsOf(Object exercise) {
    return 'reps · $exercise';
  }

  @override
  String stOfGoal(int done, int goal) {
    return '$done / $goal entrenos';
  }

  @override
  String get stSlogan => 'Baja hondo. Sube fuerte.';

  @override
  String get stNoPr => 'Sin PR hoy';

  @override
  String get stSessionsWeek => 'Entrenos esta semana';

  @override
  String get stSetsDone => 'Series hechas';

  @override
  String get nPrKicker => 'NUEVO PR';

  @override
  String get nShare => 'COMPARTIR';

  @override
  String get nView => 'VER';

  @override
  String get nNext => 'SIGUIENTE';

  @override
  String nOf(Object total) {
    return 'DE $total';
  }

  @override
  String get nSub => '−15 S';

  @override
  String get nAdd => '+15 S';

  @override
  String get nSubShort => '−15 s';

  @override
  String get nAddShort => '+15 s';

  @override
  String get nSkip => 'SALTAR';

  @override
  String get nRestHeader => 'Descanso';

  @override
  String get nChRest => 'Descanso entre series';

  @override
  String get nChRestDesc => 'Cuenta atrás visible también con el móvil bloqueado';

  @override
  String get nChDone => 'Fin del descanso';

  @override
  String get nChDoneDesc => 'Aviso cuando toca la siguiente serie';

  @override
  String get nChRem => 'Recordatorios';

  @override
  String get nChRemDesc => 'Recordatorio de entreno, racha en riesgo y resumen semanal';

  @override
  String get shareAchievementMotto => 'Baja hondo. Sube fuerte.';

  @override
  String get pfCompleteTitle => 'COMPLETA TU PERFIL';

  @override
  String get pfCompleteSub => '10 segundos · todo opcional · mejora tus pesos';

  @override
  String get pfCompleteCta => 'EMPEZAR';

  @override
  String get secInjuries => 'Lesiones y molestias';

  @override
  String injZonesN(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n zonas marcadas · orientativo',
      one: '1 zona marcada · orientativo',
    );
    return '$_temp0';
  }

  @override
  String get injNoneTap => 'Ninguna marcada · toca para añadir';

  @override
  String get recoveryEmptyBody2 => 'y aquí verás qué músculos\nestán listos para mañana.';

  @override
  String get recLegendMid => 'Medio';

  @override
  String get recLegendTired => 'Cansado';

  @override
  String get recoverySleepAsk => '¿CÓMO DORMISTE?';

  @override
  String get recoverySleepHint => 'Toca una opción · 1 toque';

  @override
  String get recoveryStarterTitle => 'CUERPO COMPLETO';

  @override
  String get recoveryStarterBody => 'Sugerencia para empezar';

  @override
  String get recoverySleepSetHours => 'Horas';

  @override
  String get stName_f22Reloj => 'Reloj';

  @override
  String get stName_f22RelojBone => 'Reloj Bone';

  @override
  String get stName_f22FraseBajaHondo => 'Baja hondo';

  @override
  String get stName_f22FraseNoSeNegocia => 'No se negocia';

  @override
  String get stName_f22FraseSinExcusas => 'Sin excusas';

  @override
  String get stName_f22FraseConstancia => 'Constancia';

  @override
  String get stName_f22FraseUnaSerie => 'Una serie más';

  @override
  String get stName_f22FrasePrQueda => 'El PR queda';

  @override
  String get stName_f22FraseDropLow => 'Drop low';

  @override
  String get stName_f22FraseTimeToLift => 'Time to lift';

  @override
  String get stName_f22FraseNoDaysOff => 'No days off';

  @override
  String get stName_f22FrasePierna => 'Pierna';

  @override
  String get stName_f22DiaPierna => 'Día de pierna';

  @override
  String get stName_f22DiaPecho => 'Día de pecho';

  @override
  String get stName_f22DiaEspalda => 'Día de espalda';

  @override
  String get stName_f22DiaHombro => 'Día de hombro';

  @override
  String get stName_f22DiaBrazo => 'Día de brazo';

  @override
  String get stName_f22MunecoMetricas => 'Muñeco';

  @override
  String get stName_f22SelloConstancia => 'Sello';

  @override
  String get stName_f22RachaCompacta => 'Racha compacta';

  @override
  String get stName_f22PrGrande => 'PR grande';

  @override
  String get stName_f22SemanaBarras => 'Semana';

  @override
  String get stName_f22ListaEjercicios => 'Lista';

  @override
  String get stName_f22MinimalCentrado => 'Minimal centrado';

  @override
  String get equipCardio => 'Cardio';

  @override
  String get equipBand => 'Banda elástica';

  @override
  String get sheetSuits => 'A quién conviene';

  @override
  String get sheetAdjust => 'Ajustes';

  @override
  String get sheetCautions => 'Precauciones por lesión';

  @override
  String get sheetVariants => 'Variantes y progresiones';

  @override
  String get monthsLong =>
      'Enero,Febrero,Marzo,Abril,Mayo,Junio,Julio,Agosto,Septiembre,Octubre,Noviembre,Diciembre';

  @override
  String get achTitle_streak7 => 'RACHA 7';

  @override
  String get achDesc_streak7 => '7 días sin soltarla.';

  @override
  String get achTitle_firstpr => 'PRIMER PR';

  @override
  String get achDesc_firstpr => 'Tu primera marca personal.';

  @override
  String get achTitle_vol10 => '10 T';

  @override
  String get achDesc_vol10 => '10 toneladas levantadas en total.';

  @override
  String get achTitle_early => 'MADRUGADOR';

  @override
  String get achDesc_early => 'Entrenaste antes de las 7:00.';

  @override
  String get achTitle_streak30 => 'RACHA 30';

  @override
  String get achDesc_streak30 => '30 días sin soltarla. Bestia.';

  @override
  String get achTitle_club150 => 'CLUB 150';

  @override
  String get achDesc_club150 => 'Un básico con 150 kg o más.';

  @override
  String get achTitle_s100 => '100 SESIONES';

  @override
  String get achDesc_s100 => '100 entrenos terminados.';

  @override
  String get achTitle_double => 'DOBLE DÍA';

  @override
  String get achDesc_double => 'Dos entrenos el mismo día.';

  @override
  String get achTitle_constant => 'CONSTANTE';

  @override
  String get achDesc_constant => '4 semanas seguidas con 3 entrenos o más.';

  @override
  String get achTitle_club100 => 'CLUB 100';

  @override
  String get achDesc_club100 => 'Un básico con 100 kg o más.';

  @override
  String get achTitle_first => 'PRIMERA SESIÓN';

  @override
  String get achDesc_first => 'Terminaste tu primer entreno.';

  @override
  String get achTitle_s10 => '10 SESIONES';

  @override
  String get achDesc_s10 => '10 entrenos terminados.';

  @override
  String get achTitle_s50 => '50 SESIONES';

  @override
  String get achDesc_s50 => '50 entrenos terminados.';

  @override
  String get achTitle_streak100 => 'RACHA 100';

  @override
  String get achDesc_streak100 => '100 días de racha. Leyenda.';

  @override
  String get achTitle_s25 => '25 SESIONES';

  @override
  String get achDesc_s25 => '25 entrenos terminados.';

  @override
  String get achTitle_s250 => '250 SESIONES';

  @override
  String get achDesc_s250 => '250 entrenos terminados.';

  @override
  String get achTitle_streak14 => 'RACHA 14';

  @override
  String get achDesc_streak14 => 'Dos semanas sin fallar.';

  @override
  String get achTitle_streak60 => 'RACHA 60';

  @override
  String get achDesc_streak60 => '60 días de racha.';

  @override
  String get achTitle_vol50 => '50 T';

  @override
  String get achDesc_vol50 => '50 toneladas levantadas en total.';

  @override
  String get achTitle_vol100 => '100 T';

  @override
  String get achDesc_vol100 => '100 toneladas levantadas en total.';

  @override
  String get achTitle_vol500 => '500 T';

  @override
  String get achDesc_vol500 => '500 toneladas levantadas en total.';

  @override
  String get achTitle_vol1000 => '1000 T';

  @override
  String get achDesc_vol1000 => 'Mil toneladas. Una montaña.';

  @override
  String get achTitle_pr10 => '10 RÉCORDS';

  @override
  String get achDesc_pr10 => '10 marcas personales.';

  @override
  String get achTitle_pr25 => '25 RÉCORDS';

  @override
  String get achDesc_pr25 => '25 marcas personales.';

  @override
  String get achTitle_pr50 => '50 RÉCORDS';

  @override
  String get achDesc_pr50 => '50 marcas personales.';

  @override
  String get achTitle_club60 => 'CLUB 60';

  @override
  String get achDesc_club60 => 'Un básico con 60 kg o más.';

  @override
  String get achTitle_club200 => 'CLUB 200';

  @override
  String get achDesc_club200 => 'Un básico con 200 kg o más.';

  @override
  String get achTitle_night => 'NOCTÁMBULO';

  @override
  String get achDesc_night => 'Entrenaste después de las 22:00.';

  @override
  String get achTitle_weekend => 'FINDE ACTIVO';

  @override
  String get achDesc_weekend => 'Sábado y domingo entrenando.';

  @override
  String get achTitle_bigday => 'DÍA GRANDE';

  @override
  String get achDesc_bigday => '10 toneladas en una sola sesión.';

  @override
  String get achTitle_longsession => 'MARATÓN';

  @override
  String get achDesc_longsession => '30 series en una sola sesión.';

  @override
  String get achTitle_sets1000 => '1000 SERIES';

  @override
  String get achDesc_sets1000 => 'Mil series registradas.';

  @override
  String get achTitle_constant12 => 'IMPARABLE';

  @override
  String get achDesc_constant12 => '12 semanas seguidas con 3 entrenos o más.';

  @override
  String get achTitle_variety => 'VARIADO';

  @override
  String get achDesc_variety => '20 ejercicios distintos.';

  @override
  String get achTitle_comeback => 'DE VUELTA';

  @override
  String get achDesc_comeback => 'Volviste tras 2 semanas parado.';

  @override
  String get achTitle_freeze => 'SALVADO';

  @override
  String get achDesc_freeze => 'El comodín te salvó la racha.';

  @override
  String get achTitle_weight => 'EN LA BÁSCULA';

  @override
  String get achDesc_weight => 'Primer registro de peso.';

  @override
  String get achTitle_measure => 'A MEDIDA';

  @override
  String get achDesc_measure => 'Primera medida corporal.';

  @override
  String get achTitle_photo => 'ANTES Y DESPUÉS';

  @override
  String get achDesc_photo => 'Tu primera foto de progreso.';

  @override
  String get achTitle_veteran => 'VETERANO';

  @override
  String get achDesc_veteran => 'Un año entrenando con SQWAT.';

  @override
  String get planName_fullbody_3 => 'Full body 3 días';

  @override
  String get planName_upper_lower_4 => 'Upper/Lower 4 días';

  @override
  String get planName_ppl_6 => 'PPL 6 días';

  @override
  String get stPhraseBajaHondo => 'BAJA|HONDO. SUBE|FUERTE.';

  @override
  String get stPhraseNoSeNegocia => 'HOY NO|SE|NEGOCIA';

  @override
  String get stPhraseNoSeNegociaLine => 'HOY NO SE NEGOCIA.';

  @override
  String get stPhraseSinExcusas => 'SIN|EXCUSAS';

  @override
  String stWeekSessionsOf(int done, int goal) {
    return '$done DE $goal ENTRENOS ESTA SEMANA';
  }

  @override
  String get stPhraseConstancia => 'LA|CONSTANCIA|GANA';

  @override
  String get stPhraseConstanciaLine => 'LA CONSTANCIA GANA';

  @override
  String get stWeeksWord => 'SEMANAS';

  @override
  String get stOfStreakWord => 'DE RACHA';

  @override
  String get stPhraseUnaSerie => 'UNA|SERIE|MÁS';

  @override
  String get stPhrasePrQueda => 'EL DOLOR|PASA, EL PR|QUEDA';

  @override
  String get stPhrasePrQuedaLine => 'EL DOLOR PASA, EL PR QUEDA';

  @override
  String get stPhrasePierna => 'PIERNA|CADA|SEMANA';

  @override
  String get stTodayIs => 'HOY ES';

  @override
  String get stDayOf => 'DÍA DE';

  @override
  String get stDayLeg => 'PIERNA';

  @override
  String get stDayLegSub => 'Las escaleras de mañana son tu problema.';

  @override
  String get stDayChest => 'PECHO';

  @override
  String get stDayChestSub => 'Empuja hoy, presume después.';

  @override
  String get stDayBack => 'ESPALDA';

  @override
  String get stDayBackSub => 'Lo que no ves, también se entrena.';

  @override
  String get stDayShoulder => 'HOMBRO';

  @override
  String get stDayShoulderSub => 'Hombros anchos, cabeza alta.';

  @override
  String get stDayArm => 'BRAZO';

  @override
  String get stDayArmSub => 'Mangas cortas, series largas.';

  @override
  String get stConsistencySeal => 'SELLO DE CONSTANCIA';

  @override
  String get stStreakWord => 'RACHA';

  @override
  String get stWeeksNoMiss1 => 'SEMANAS SIN';

  @override
  String get stWeeksNoMiss2 => 'FALLAR';

  @override
  String stBeforeKg(String kg) {
    return 'ANTES $kg KG';
  }

  @override
  String stWeekShortPrefix(int n) {
    return 'S$n';
  }

  @override
  String get planCat_upper_lower_4 => 'Torso/Pierna 4 días';

  @override
  String get planCat_fullbody_3 => 'Full body 3 días';

  @override
  String get planCat_cat_inicio_2 => 'Primeros pasos 2 días';

  @override
  String get planCat_cat_fuerza_3 => 'Fuerza base 3 días';

  @override
  String get planCat_cat_fuerza_4 => 'Fuerza 4 días';

  @override
  String get planCat_cat_hipertrofia_5 => 'Hipertrofia 5 días';

  @override
  String get planCat_ppl_6 => 'PPL 6 días';

  @override
  String get planCat_cat_grasa_3 => 'Quema y fuerza 3 días';

  @override
  String get planCat_cat_mancuernas_3 => 'Mancuernas 3 días';

  @override
  String get planCat_cat_mancuernas_4 => 'Mancuernas+ 4 días';

  @override
  String get planCat_cat_casa_3 => 'En casa 3 días';

  @override
  String get planCat_cat_casa_4 => 'En casa+ 4 días';

  @override
  String planMineName(int days) {
    return 'Mi plan $days días';
  }

  @override
  String get planDay_full_a => 'Full body A';

  @override
  String get planDay_full_b => 'Full body B';

  @override
  String get planDay_full_c => 'Full body C';

  @override
  String get planDay_upper_a => 'Torso A';

  @override
  String get planDay_upper_b => 'Torso B';

  @override
  String get planDay_lower_a => 'Pierna A';

  @override
  String get planDay_lower_b => 'Pierna B';

  @override
  String get planDay_push => 'Empuje A';

  @override
  String get planDay_pull => 'Tirón A';

  @override
  String get planDay_legs => 'Pierna A';

  @override
  String get planDay_push_2 => 'Empuje B';

  @override
  String get planDay_pull_2 => 'Tirón B';

  @override
  String get planDay_legs_2 => 'Pierna B';

  @override
  String get equipGym => 'Gimnasio';

  @override
  String get equipGymSub => 'Máquinas, poleas, barras y más';

  @override
  String get equipDumbbells => 'Mancuernas';

  @override
  String get equipDumbbellsSub => 'Mancuernas, banco, banda y tu peso';

  @override
  String get equipHome => 'En casa';

  @override
  String get equipHomeSub => 'Tu peso, banda elástica y barra fija';

  @override
  String get equipTitle => '¿DÓNDE|ENTRENAS?';

  @override
  String get equipBody =>
      'Armamos tu plan solo con lo que tienes a mano. Lo puedes cambiar luego en Perfil.';

  @override
  String get equipRow => 'Equipo';

  @override
  String get equipSheetTitle => 'TU EQUIPO';

  @override
  String get planBuildCta => 'ARMAR MI PLAN';

  @override
  String get planBuildHint => 'Según tu objetivo, nivel, equipo y molestias';

  @override
  String get planBuildKicker => 'Hecho a tu medida';

  @override
  String get planBuildTitle => 'TU PLAN';

  @override
  String get planBuildGoal => 'Objetivo';

  @override
  String get planBuildLevel => 'Nivel';

  @override
  String get planBuildDays => 'Días';

  @override
  String planBuildDaysValue(int days) {
    return '$days días/sem';
  }

  @override
  String get planBuildEquipment => 'Equipo';

  @override
  String planBuildCaring(Object zones) {
    return 'Cuidando: $zones';
  }

  @override
  String get planBuildStart => 'EMPEZAR PLAN';

  @override
  String get planBuildSwapTitle => 'CAMBIAR EJERCICIO';

  @override
  String get planBuildSwapHint => 'Mismo movimiento, mismas reglas.';

  @override
  String get planBuildNoAlternatives => 'No hay alternativas con tu equipo y tus molestias.';

  @override
  String get planBuildSwapTooltip => 'Cambiar ejercicio';

  @override
  String get planBuildWarnTitle => 'AJUSTAMOS TU PLAN';

  @override
  String planWarnLevel(Object pattern) {
    return 'Faltaban opciones de tu nivel para $pattern: usamos alguna del siguiente.';
  }

  @override
  String planWarnSwap(Object pattern) {
    return 'Sin ejercicios de $pattern con tu equipo: lo cubrimos con uno parecido.';
  }

  @override
  String planWarnDrop(Object pattern) {
    return 'Ningún ejercicio de $pattern encaja: lo quitamos.';
  }

  @override
  String planSets(int sets, int reps) {
    return '$sets × $reps';
  }

  @override
  String planSetsTime(int sets, int secs) {
    return '$sets × $secs s';
  }

  @override
  String planSetsMinutes(int min) {
    return '$min min';
  }

  @override
  String planParamsLine(Object goal, Object level, Object equipment) {
    return '$goal · $level · $equipment';
  }

  @override
  String get planFilterAll => 'Todos';

  @override
  String get pattern_sentadilla => 'sentadilla';

  @override
  String get pattern_bisagra => 'bisagra de cadera';

  @override
  String get pattern_unilateral => 'pierna a una';

  @override
  String get pattern_ext_cuadriceps => 'cuádriceps';

  @override
  String get pattern_curl_femoral => 'femoral';

  @override
  String get pattern_gluteo => 'glúteo';

  @override
  String get pattern_aductor => 'aductores';

  @override
  String get pattern_gemelo => 'gemelo';

  @override
  String get pattern_empuje_h => 'empuje horizontal';

  @override
  String get pattern_aperturas => 'aperturas';

  @override
  String get pattern_empuje_v => 'empuje vertical';

  @override
  String get pattern_lateral => 'hombro lateral';

  @override
  String get pattern_deltoide_post => 'hombro posterior';

  @override
  String get pattern_tiron_h => 'remo';

  @override
  String get pattern_tiron_v => 'tirón vertical';

  @override
  String get pattern_trapecio => 'trapecio';

  @override
  String get pattern_biceps => 'bíceps';

  @override
  String get pattern_antebrazo => 'antebrazo';

  @override
  String get pattern_triceps => 'tríceps';

  @override
  String get pattern_core => 'core';

  @override
  String get pattern_lumbar => 'lumbar';

  @override
  String get pattern_cardio => 'cardio';

  @override
  String get pattern_potencia => 'potencia';

  @override
  String get pattern_rehab => 'movilidad';

  @override
  String get motionResumeLabel => 'Reanudar animación';

  @override
  String get motionPauseLabel => 'Pausar animación';

  @override
  String planBuildKickerWeeks(int weeks) {
    return 'Armado para ti · $weeks semanas';
  }

  @override
  String get planBuildChipHint => 'Puedes cambiar cualquier chip';

  @override
  String planBuildDaysPerWeek(int days) {
    return '$days por semana';
  }

  @override
  String planSheetKicker(Object what) {
    return 'Cambiar · $what';
  }

  @override
  String get planSheetGoalTitle => '¿Qué buscas?';

  @override
  String get planSheetLevelTitle => '¿Qué nivel tienes?';

  @override
  String get planSheetDaysTitle => '¿Cuántos días?';

  @override
  String get planSheetDaysKicker => 'Días por semana';

  @override
  String get planSheetEquipKicker => 'Equipo';

  @override
  String get planSheetDone => 'LISTO';

  @override
  String get planSheetEquipNote =>
      'Al cambiar el equipo se vuelve a armar la vista previa. Tus registros no se tocan.';

  @override
  String get planSplit_2 => 'Cuerpo completo A/B';

  @override
  String get planSplit_3 => 'Cuerpo completo A/B/C';

  @override
  String get planSplit_4 => 'Torso / Pierna';

  @override
  String get planSplit_5 => 'Torso / Pierna + 1';

  @override
  String get planSplit_6 => 'Empuje / Tirón / Pierna ×2';

  @override
  String planBuildWeekHeader(Object split) {
    return 'Tu semana · $split';
  }

  @override
  String planBuildProgress(Object kg) {
    return '+$kg kg/sem';
  }

  @override
  String planDayMeta(int count, int min) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ejercicios',
      one: '1 ejercicio',
    );
    return '$_temp0 · ~$min min';
  }

  @override
  String planDayCare(Object zone) {
    return 'cuida $zone';
  }

  @override
  String planDayKicker(Object day) {
    return 'Tu plan · $day · semana 1';
  }

  @override
  String planDayMin(int min) {
    return '~$min min';
  }

  @override
  String planDayCaringChip(Object zone) {
    return 'Cuidando $zone';
  }

  @override
  String get planDayHelp => 'Toca el botón para cambiar por otro del mismo patrón';

  @override
  String get planRole_main => 'Principal';

  @override
  String get planRole_accessory => 'Accesorio';

  @override
  String get planRole_isolation => 'Aislado';

  @override
  String get planRole_cardio => 'Cardio';

  @override
  String planRowRest(Object sets, int rest) {
    return '$sets · $rest s';
  }

  @override
  String planRowCare(Object zone) {
    return 'cuida tu $zone';
  }

  @override
  String planAltTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count alternativas',
      one: '1 alternativa',
    );
    return '$_temp0';
  }

  @override
  String planAltBody(Object pattern) {
    return 'Mismo patrón ($pattern) y músculo, con tu equipo.';
  }

  @override
  String planAltBodyCaring(Object pattern, Object zone) {
    return 'Mismo patrón ($pattern) y músculo, con tu equipo y cuidando tu $zone.';
  }

  @override
  String get planAltTagSame => 'Mismo patrón';

  @override
  String planAltTagIdeal(Object zone) {
    return 'Ideal · sin carga en $zone';
  }

  @override
  String planAltTagCare(Object zone) {
    return 'Con cuidado · carga media en $zone';
  }

  @override
  String get planAltConfirm => 'CAMBIAR EJERCICIO';

  @override
  String planBuildCaringSub(Object zone) {
    return 'Sin ejercicios de carga alta en $zone';
  }

  @override
  String planBuildWarnCardTitle(Object equipment) {
    return 'Con $equipment, tu plan sale ajustado';
  }

  @override
  String get planBuildWarnCardBody =>
      'Algunos huecos no tienen ejercicios que encajen con tu equipo y tus molestias. Los cubrimos con uno parecido o los quitamos.';

  @override
  String planBuildUseEquip(Object equipment) {
    return 'USAR $equipment';
  }

  @override
  String get planBuildStartAsIs => 'EMPEZAR ASÍ';

  @override
  String get planBuildDone => 'LISTO';

  @override
  String planEquipCount(Object sub, int count) {
    return '$sub · $count ejercicios';
  }

  @override
  String get equipInjuryNote =>
      'Si algo te molesta, lo marcas en el siguiente paso y lo evitamos al armar el plan.';

  @override
  String planDaysCount(int days) {
    return '$days días';
  }

  @override
  String get planTodayTag => 'Sin plan activo';

  @override
  String get planTodayTitle => 'Armemos|tu plan';

  @override
  String get planTodayBody =>
      'Con tu objetivo, nivel, días, equipo y lesiones. Dos toques y listo.';

  @override
  String planTodayCaring(Object zone) {
    return 'Cuidando $zone';
  }
}
