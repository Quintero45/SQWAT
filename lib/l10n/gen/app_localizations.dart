import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('es')];

  /// No description provided for @appTitle.
  ///
  /// In es, this message translates to:
  /// **'SQWAT'**
  String get appTitle;

  /// No description provided for @tagline.
  ///
  /// In es, this message translates to:
  /// **'Baja hondo, sube fuerte.'**
  String get tagline;

  /// No description provided for @welcomeTagline.
  ///
  /// In es, this message translates to:
  /// **'Registra. Supera. Repite.'**
  String get welcomeTagline;

  /// No description provided for @tabToday.
  ///
  /// In es, this message translates to:
  /// **'Hoy'**
  String get tabToday;

  /// No description provided for @tabWorkouts.
  ///
  /// In es, this message translates to:
  /// **'Entrenos'**
  String get tabWorkouts;

  /// No description provided for @tabProgress.
  ///
  /// In es, this message translates to:
  /// **'Progreso'**
  String get tabProgress;

  /// No description provided for @tabAchievements.
  ///
  /// In es, this message translates to:
  /// **'Logros'**
  String get tabAchievements;

  /// No description provided for @tabProfile.
  ///
  /// In es, this message translates to:
  /// **'Perfil'**
  String get tabProfile;

  /// No description provided for @startSet.
  ///
  /// In es, this message translates to:
  /// **'EMPEZAR SERIE'**
  String get startSet;

  /// No description provided for @start.
  ///
  /// In es, this message translates to:
  /// **'EMPEZAR'**
  String get start;

  /// No description provided for @skip.
  ///
  /// In es, this message translates to:
  /// **'Saltar'**
  String get skip;

  /// No description provided for @onboardingTitle.
  ///
  /// In es, this message translates to:
  /// **'REGISTRA.\nSUPERA.\nREPITE.'**
  String get onboardingTitle;

  /// No description provided for @onboardingFinish.
  ///
  /// In es, this message translates to:
  /// **'LISTO, A ENTRENAR'**
  String get onboardingFinish;

  /// No description provided for @placeholderSoon.
  ///
  /// In es, this message translates to:
  /// **'Esta pantalla llega en el próximo bloque de la fase 1.'**
  String get placeholderSoon;

  /// No description provided for @exercisesLoaded.
  ///
  /// In es, this message translates to:
  /// **'{count} ejercicios en tu biblioteca'**
  String exercisesLoaded(int count);

  /// No description provided for @emptyRoutinesTitle.
  ///
  /// In es, this message translates to:
  /// **'AÚN NO HAY RUTINAS'**
  String get emptyRoutinesTitle;

  /// No description provided for @emptyRoutinesBody.
  ///
  /// In es, this message translates to:
  /// **'Crea tu primera rutina o usa una plantilla.'**
  String get emptyRoutinesBody;

  /// No description provided for @createRoutine.
  ///
  /// In es, this message translates to:
  /// **'CREAR RUTINA'**
  String get createRoutine;

  /// No description provided for @onboardingKicker.
  ///
  /// In es, this message translates to:
  /// **'Bienvenido'**
  String get onboardingKicker;

  /// No description provided for @onboardingBody.
  ///
  /// In es, this message translates to:
  /// **'Tus series y tus PRs. Sin cuentas. 100 % local.'**
  String get onboardingBody;

  /// No description provided for @onboardingStart.
  ///
  /// In es, this message translates to:
  /// **'EMPEZAR'**
  String get onboardingStart;

  /// No description provided for @onboardingLevelCta.
  ///
  /// In es, this message translates to:
  /// **'SIGUIENTE'**
  String get onboardingLevelCta;

  /// No description provided for @next.
  ///
  /// In es, this message translates to:
  /// **'SIGUIENTE'**
  String get next;

  /// No description provided for @stepOf.
  ///
  /// In es, this message translates to:
  /// **'Paso {n} de {total}'**
  String stepOf(int n, int total);

  /// No description provided for @goalTitle.
  ///
  /// In es, this message translates to:
  /// **'¿A QUÉ VIENES?'**
  String get goalTitle;

  /// No description provided for @goalBody.
  ///
  /// In es, this message translates to:
  /// **'Elige uno. Lo puedes cambiar luego.'**
  String get goalBody;

  /// No description provided for @goalStrength.
  ///
  /// In es, this message translates to:
  /// **'Ganar fuerza'**
  String get goalStrength;

  /// No description provided for @goalStrengthSub.
  ///
  /// In es, this message translates to:
  /// **'Más kilos en la barra'**
  String get goalStrengthSub;

  /// No description provided for @goalMuscle.
  ///
  /// In es, this message translates to:
  /// **'Ganar músculo'**
  String get goalMuscle;

  /// No description provided for @goalMuscleSub.
  ///
  /// In es, this message translates to:
  /// **'Volumen y constancia'**
  String get goalMuscleSub;

  /// No description provided for @goalConsistency.
  ///
  /// In es, this message translates to:
  /// **'Ser constante'**
  String get goalConsistency;

  /// No description provided for @goalConsistencySub.
  ///
  /// In es, this message translates to:
  /// **'No romper la racha'**
  String get goalConsistencySub;

  /// No description provided for @goalFat.
  ///
  /// In es, this message translates to:
  /// **'Perder grasa'**
  String get goalFat;

  /// No description provided for @goalFatSub.
  ///
  /// In es, this message translates to:
  /// **'Moverte más cada semana'**
  String get goalFatSub;

  /// No description provided for @levelTitle.
  ///
  /// In es, this message translates to:
  /// **'¿CUÁNTO LLEVAS?'**
  String get levelTitle;

  /// No description provided for @levelBody.
  ///
  /// In es, this message translates to:
  /// **'Ajustamos series y descansos a tu nivel.'**
  String get levelBody;

  /// No description provided for @levelBeginner.
  ///
  /// In es, this message translates to:
  /// **'Novato'**
  String get levelBeginner;

  /// No description provided for @levelBeginnerSub.
  ///
  /// In es, this message translates to:
  /// **'Menos de 6 meses'**
  String get levelBeginnerSub;

  /// No description provided for @levelIntermediate.
  ///
  /// In es, this message translates to:
  /// **'Intermedio'**
  String get levelIntermediate;

  /// No description provided for @levelIntermediateSub.
  ///
  /// In es, this message translates to:
  /// **'6 meses – 2 años'**
  String get levelIntermediateSub;

  /// No description provided for @levelAdvanced.
  ///
  /// In es, this message translates to:
  /// **'Avanzado'**
  String get levelAdvanced;

  /// No description provided for @levelAdvancedSub.
  ///
  /// In es, this message translates to:
  /// **'Más de 2 años'**
  String get levelAdvancedSub;

  /// No description provided for @daysPerWeek.
  ///
  /// In es, this message translates to:
  /// **'Días por semana'**
  String get daysPerWeek;

  /// No description provided for @almostDone.
  ///
  /// In es, this message translates to:
  /// **'Casi listo'**
  String get almostDone;

  /// No description provided for @nameTitle.
  ///
  /// In es, this message translates to:
  /// **'¿CÓMO TE LLAMAMOS?'**
  String get nameTitle;

  /// No description provided for @yourName.
  ///
  /// In es, this message translates to:
  /// **'Tu nombre'**
  String get yourName;

  /// No description provided for @nameHint.
  ///
  /// In es, this message translates to:
  /// **'Opcional'**
  String get nameHint;

  /// No description provided for @units.
  ///
  /// In es, this message translates to:
  /// **'Unidades'**
  String get units;

  /// No description provided for @bodyweightOptional.
  ///
  /// In es, this message translates to:
  /// **'Peso corporal (opcional)'**
  String get bodyweightOptional;

  /// No description provided for @bodyweight.
  ///
  /// In es, this message translates to:
  /// **'Peso corporal'**
  String get bodyweight;

  /// No description provided for @bodyweightHelp.
  ///
  /// In es, this message translates to:
  /// **'Lo usamos para ejercicios con tu peso.'**
  String get bodyweightHelp;

  /// No description provided for @sectionWeek.
  ///
  /// In es, this message translates to:
  /// **'Semana'**
  String get sectionWeek;

  /// No description provided for @sectionRoutines.
  ///
  /// In es, this message translates to:
  /// **'Rutinas'**
  String get sectionRoutines;

  /// No description provided for @sectionTemplates.
  ///
  /// In es, this message translates to:
  /// **'Plantillas'**
  String get sectionTemplates;

  /// No description provided for @sectionLibrary.
  ///
  /// In es, this message translates to:
  /// **'Biblioteca'**
  String get sectionLibrary;

  /// No description provided for @searchExercises.
  ///
  /// In es, this message translates to:
  /// **'Buscar ejercicio…'**
  String get searchExercises;

  /// No description provided for @filters.
  ///
  /// In es, this message translates to:
  /// **'Filtros'**
  String get filters;

  /// No description provided for @all.
  ///
  /// In es, this message translates to:
  /// **'Todos'**
  String get all;

  /// No description provided for @clear.
  ///
  /// In es, this message translates to:
  /// **'LIMPIAR'**
  String get clear;

  /// No description provided for @showCount.
  ///
  /// In es, this message translates to:
  /// **'VER {count}'**
  String showCount(int count);

  /// No description provided for @muscleGroup.
  ///
  /// In es, this message translates to:
  /// **'Músculo'**
  String get muscleGroup;

  /// No description provided for @equipment.
  ///
  /// In es, this message translates to:
  /// **'Equipo'**
  String get equipment;

  /// No description provided for @type.
  ///
  /// In es, this message translates to:
  /// **'Tipo'**
  String get type;

  /// No description provided for @noResultsTitle.
  ///
  /// In es, this message translates to:
  /// **'Nada con ese nombre'**
  String get noResultsTitle;

  /// No description provided for @noResultsBody.
  ///
  /// In es, this message translates to:
  /// **'Créalo con un toque y quedará en tu biblioteca.'**
  String get noResultsBody;

  /// No description provided for @createNamed.
  ///
  /// In es, this message translates to:
  /// **'CREAR “{name}”'**
  String createNamed(String name);

  /// No description provided for @exerciseCount.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 ejercicio} other{{count} ejercicios}}'**
  String exerciseCount(int count);

  /// No description provided for @custom.
  ///
  /// In es, this message translates to:
  /// **'PROPIO'**
  String get custom;

  /// No description provided for @favorite.
  ///
  /// In es, this message translates to:
  /// **'Marcar favorito'**
  String get favorite;

  /// No description provided for @unfavorite.
  ///
  /// In es, this message translates to:
  /// **'Quitar de favoritos'**
  String get unfavorite;

  /// No description provided for @tabSummary.
  ///
  /// In es, this message translates to:
  /// **'Resumen'**
  String get tabSummary;

  /// No description provided for @tabTechnique.
  ///
  /// In es, this message translates to:
  /// **'Técnica y errores'**
  String get tabTechnique;

  /// No description provided for @tabMuscles.
  ///
  /// In es, this message translates to:
  /// **'Músculos'**
  String get tabMuscles;

  /// No description provided for @whatIsIt.
  ///
  /// In es, this message translates to:
  /// **'Qué es'**
  String get whatIsIt;

  /// No description provided for @whatFor.
  ///
  /// In es, this message translates to:
  /// **'Para qué sirve'**
  String get whatFor;

  /// No description provided for @benefits.
  ///
  /// In es, this message translates to:
  /// **'Beneficios'**
  String get benefits;

  /// No description provided for @howTo.
  ///
  /// In es, this message translates to:
  /// **'Cómo hacerlo'**
  String get howTo;

  /// No description provided for @commonMistakes.
  ///
  /// In es, this message translates to:
  /// **'Lo que no debes hacer'**
  String get commonMistakes;

  /// No description provided for @primary.
  ///
  /// In es, this message translates to:
  /// **'Principales'**
  String get primary;

  /// No description provided for @secondary.
  ///
  /// In es, this message translates to:
  /// **'Secundarios'**
  String get secondary;

  /// No description provided for @noSheetTitle.
  ///
  /// In es, this message translates to:
  /// **'Este ejercicio aún no tiene guía'**
  String get noSheetTitle;

  /// No description provided for @noSheetBody.
  ///
  /// In es, this message translates to:
  /// **'Pronto añadiremos su técnica. Mientras, puedes usarlo en tus rutinas.'**
  String get noSheetBody;

  /// No description provided for @notFound.
  ///
  /// In es, this message translates to:
  /// **'No encontrado'**
  String get notFound;

  /// No description provided for @addToRoutine.
  ///
  /// In es, this message translates to:
  /// **'AÑADIR A RUTINA'**
  String get addToRoutine;

  /// No description provided for @noRoutinesYet.
  ///
  /// In es, this message translates to:
  /// **'Aún no tienes rutinas. Crea una en Entrenos.'**
  String get noRoutinesYet;

  /// No description provided for @addedTo.
  ///
  /// In es, this message translates to:
  /// **'{exercise} añadido a {routine}'**
  String addedTo(String exercise, String routine);

  /// No description provided for @newRoutine.
  ///
  /// In es, this message translates to:
  /// **'Nueva rutina'**
  String get newRoutine;

  /// No description provided for @editRoutine.
  ///
  /// In es, this message translates to:
  /// **'Editar rutina'**
  String get editRoutine;

  /// No description provided for @routineNameHint.
  ///
  /// In es, this message translates to:
  /// **'Nombre (p. ej. Pierna pesada)'**
  String get routineNameHint;

  /// No description provided for @routineStats.
  ///
  /// In es, this message translates to:
  /// **'{exercises} ejercicios · {sets} series · ~{minutes} min'**
  String routineStats(int exercises, int sets, int minutes);

  /// No description provided for @addExercises.
  ///
  /// In es, this message translates to:
  /// **'AÑADIR EJERCICIOS'**
  String get addExercises;

  /// No description provided for @addN.
  ///
  /// In es, this message translates to:
  /// **'AÑADIR {count}'**
  String addN(int count);

  /// No description provided for @remove.
  ///
  /// In es, this message translates to:
  /// **'Quitar'**
  String get remove;

  /// No description provided for @sets.
  ///
  /// In es, this message translates to:
  /// **'Series'**
  String get sets;

  /// No description provided for @reps.
  ///
  /// In es, this message translates to:
  /// **'Reps'**
  String get reps;

  /// No description provided for @exercises.
  ///
  /// In es, this message translates to:
  /// **'Ejercicios'**
  String get exercises;

  /// No description provided for @minutes.
  ///
  /// In es, this message translates to:
  /// **'Min'**
  String get minutes;

  /// No description provided for @restSeconds.
  ///
  /// In es, this message translates to:
  /// **'{seconds} s descanso'**
  String restSeconds(int seconds);

  /// No description provided for @restTapToChange.
  ///
  /// In es, this message translates to:
  /// **'Toca para cambiar el descanso'**
  String get restTapToChange;

  /// No description provided for @saveRoutine.
  ///
  /// In es, this message translates to:
  /// **'GUARDAR RUTINA'**
  String get saveRoutine;

  /// No description provided for @routineCardSub.
  ///
  /// In es, this message translates to:
  /// **'{exercises, plural, =1{1 ejercicio} other{{exercises} ejercicios}} · {sets} series'**
  String routineCardSub(int exercises, int sets);

  /// No description provided for @orStartWithTemplate.
  ///
  /// In es, this message translates to:
  /// **'O empieza con una plantilla · 1 toque'**
  String get orStartWithTemplate;

  /// No description provided for @useTemplate.
  ///
  /// In es, this message translates to:
  /// **'USAR PLANTILLA'**
  String get useTemplate;

  /// No description provided for @templateAdded.
  ///
  /// In es, this message translates to:
  /// **'{name}: {count, plural, =1{1 rutina creada} other{{count} rutinas creadas}}'**
  String templateAdded(String name, int count);

  /// No description provided for @daysPerWeekN.
  ///
  /// In es, this message translates to:
  /// **'{count} días/semana'**
  String daysPerWeekN(int count);

  /// No description provided for @edit.
  ///
  /// In es, this message translates to:
  /// **'Editar'**
  String get edit;

  /// No description provided for @more.
  ///
  /// In es, this message translates to:
  /// **'Más opciones'**
  String get more;

  /// No description provided for @delete.
  ///
  /// In es, this message translates to:
  /// **'ELIMINAR'**
  String get delete;

  /// No description provided for @cancel.
  ///
  /// In es, this message translates to:
  /// **'CANCELAR'**
  String get cancel;

  /// No description provided for @undo.
  ///
  /// In es, this message translates to:
  /// **'DESHACER'**
  String get undo;

  /// No description provided for @routineDeleted.
  ///
  /// In es, this message translates to:
  /// **'“{name}” eliminada'**
  String routineDeleted(String name);

  /// No description provided for @deleteRoutineQ.
  ///
  /// In es, this message translates to:
  /// **'¿Eliminar rutina?'**
  String get deleteRoutineQ;

  /// No description provided for @deleteRoutineInPlan.
  ///
  /// In es, this message translates to:
  /// **'“{name}” está en tu semana ({days}). También se quitará de esos días.'**
  String deleteRoutineInPlan(String name, String days);

  /// No description provided for @setsReps.
  ///
  /// In es, this message translates to:
  /// **'{sets} × {reps} · {rest} s'**
  String setsReps(int sets, int reps, int rest);

  /// No description provided for @weekTrainings.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =0{Sin entrenos asignados} =1{1 entreno esta semana} other{{count} entrenos esta semana}}'**
  String weekTrainings(int count);

  /// No description provided for @rest.
  ///
  /// In es, this message translates to:
  /// **'Descanso'**
  String get rest;

  /// No description provided for @tapToAssign.
  ///
  /// In es, this message translates to:
  /// **'Toca para asignar'**
  String get tapToAssign;

  /// No description provided for @unassigned.
  ///
  /// In es, this message translates to:
  /// **'Sin asignar'**
  String get unassigned;

  /// No description provided for @todayTag.
  ///
  /// In es, this message translates to:
  /// **'HOY'**
  String get todayTag;

  /// No description provided for @weekdaysShort.
  ///
  /// In es, this message translates to:
  /// **'L,M,X,J,V,S,D'**
  String get weekdaysShort;

  /// No description provided for @weekdaysLong.
  ///
  /// In es, this message translates to:
  /// **'Lunes,Martes,Miércoles,Jueves,Viernes,Sábado,Domingo'**
  String get weekdaysLong;

  /// No description provided for @typeCompound.
  ///
  /// In es, this message translates to:
  /// **'Compuesto'**
  String get typeCompound;

  /// No description provided for @typeIsolation.
  ///
  /// In es, this message translates to:
  /// **'Aislado'**
  String get typeIsolation;

  /// No description provided for @muscleChest.
  ///
  /// In es, this message translates to:
  /// **'Pecho'**
  String get muscleChest;

  /// No description provided for @muscleShoulders.
  ///
  /// In es, this message translates to:
  /// **'Hombros'**
  String get muscleShoulders;

  /// No description provided for @muscleBiceps.
  ///
  /// In es, this message translates to:
  /// **'Bíceps'**
  String get muscleBiceps;

  /// No description provided for @muscleTriceps.
  ///
  /// In es, this message translates to:
  /// **'Tríceps'**
  String get muscleTriceps;

  /// No description provided for @muscleAbs.
  ///
  /// In es, this message translates to:
  /// **'Abdomen'**
  String get muscleAbs;

  /// No description provided for @muscleLats.
  ///
  /// In es, this message translates to:
  /// **'Dorsales'**
  String get muscleLats;

  /// No description provided for @muscleTraps.
  ///
  /// In es, this message translates to:
  /// **'Trapecio'**
  String get muscleTraps;

  /// No description provided for @muscleLowerBack.
  ///
  /// In es, this message translates to:
  /// **'Lumbar'**
  String get muscleLowerBack;

  /// No description provided for @muscleGlutes.
  ///
  /// In es, this message translates to:
  /// **'Glúteos'**
  String get muscleGlutes;

  /// No description provided for @muscleQuads.
  ///
  /// In es, this message translates to:
  /// **'Cuádriceps'**
  String get muscleQuads;

  /// No description provided for @muscleHamstrings.
  ///
  /// In es, this message translates to:
  /// **'Isquios'**
  String get muscleHamstrings;

  /// No description provided for @muscleAdductors.
  ///
  /// In es, this message translates to:
  /// **'Aductores'**
  String get muscleAdductors;

  /// No description provided for @muscleCalves.
  ///
  /// In es, this message translates to:
  /// **'Pantorrillas'**
  String get muscleCalves;

  /// No description provided for @equipBarbell.
  ///
  /// In es, this message translates to:
  /// **'Barra'**
  String get equipBarbell;

  /// No description provided for @equipDumbbell.
  ///
  /// In es, this message translates to:
  /// **'Mancuerna'**
  String get equipDumbbell;

  /// No description provided for @equipMachine.
  ///
  /// In es, this message translates to:
  /// **'Máquina'**
  String get equipMachine;

  /// No description provided for @equipCable.
  ///
  /// In es, this message translates to:
  /// **'Polea'**
  String get equipCable;

  /// No description provided for @equipBodyweight.
  ///
  /// In es, this message translates to:
  /// **'Peso corporal'**
  String get equipBodyweight;

  /// No description provided for @equipKettlebell.
  ///
  /// In es, this message translates to:
  /// **'Kettlebell'**
  String get equipKettlebell;

  /// No description provided for @equipBench.
  ///
  /// In es, this message translates to:
  /// **'Banco'**
  String get equipBench;

  /// No description provided for @equipRack.
  ///
  /// In es, this message translates to:
  /// **'Rack'**
  String get equipRack;

  /// No description provided for @equipPullupBar.
  ///
  /// In es, this message translates to:
  /// **'Barra fija'**
  String get equipPullupBar;

  /// No description provided for @equipDipBars.
  ///
  /// In es, this message translates to:
  /// **'Paralelas'**
  String get equipDipBars;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
