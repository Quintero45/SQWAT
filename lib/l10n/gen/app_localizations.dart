import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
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
  static const List<Locale> supportedLocales = <Locale>[Locale('en'), Locale('es')];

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
  /// **'REGISTRA.|SUPERA.|REPITE.'**
  String get onboardingTitle;

  /// No description provided for @onboardingFinish.
  ///
  /// In es, this message translates to:
  /// **'SIGUIENTE'**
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
  /// **'Tus series y tus PRs. Sin cuentas, 100% local.'**
  String get onboardingBody;

  /// No description provided for @onboardingStart.
  ///
  /// In es, this message translates to:
  /// **'EMPEZAR'**
  String get onboardingStart;

  /// No description provided for @onboardingLevelCta.
  ///
  /// In es, this message translates to:
  /// **'LISTO, A ENTRENAR'**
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
  /// **'¿A QUÉ|VIENES?'**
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
  /// **'¿CUÁNTO|LLEVAS?'**
  String get levelTitle;

  /// No description provided for @levelBody.
  ///
  /// In es, this message translates to:
  /// **'Ajustamos pesos y descansos a tu nivel.'**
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
  /// **'¿CÓMO TE|LLAMAMOS?'**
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
  /// **'Está en tu semana ({days}).'**
  String deleteRoutineInPlan(Object days);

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

  /// No description provided for @notifTitle1.
  ///
  /// In es, this message translates to:
  /// **'QUE NO SE TE'**
  String get notifTitle1;

  /// No description provided for @notifTitle2.
  ///
  /// In es, this message translates to:
  /// **'PASE EL DÍA.'**
  String get notifTitle2;

  /// No description provided for @notifBody.
  ///
  /// In es, this message translates to:
  /// **'Un recordatorio a la hora de tu entreno. Nada más.'**
  String get notifBody;

  /// No description provided for @notifEnable.
  ///
  /// In es, this message translates to:
  /// **'ACTIVAR RECORDATORIOS'**
  String get notifEnable;

  /// No description provided for @notNow.
  ///
  /// In es, this message translates to:
  /// **'Ahora no'**
  String get notNow;

  /// No description provided for @addSet.
  ///
  /// In es, this message translates to:
  /// **'AÑADIR SERIE'**
  String get addSet;

  /// No description provided for @change.
  ///
  /// In es, this message translates to:
  /// **'Cambiar'**
  String get change;

  /// No description provided for @colKg.
  ///
  /// In es, this message translates to:
  /// **'KG'**
  String get colKg;

  /// No description provided for @colReps.
  ///
  /// In es, this message translates to:
  /// **'REPS'**
  String get colReps;

  /// No description provided for @colSet.
  ///
  /// In es, this message translates to:
  /// **'SERIE'**
  String get colSet;

  /// No description provided for @discardWorkout.
  ///
  /// In es, this message translates to:
  /// **'Descartar entreno'**
  String get discardWorkout;

  /// No description provided for @doneLabel.
  ///
  /// In es, this message translates to:
  /// **'Hecha'**
  String get doneLabel;

  /// No description provided for @dragHint.
  ///
  /// In es, this message translates to:
  /// **'Desliza el peso ← → para ±2,5 kg · Desliza la fila ← para borrar'**
  String get dragHint;

  /// No description provided for @exerciseOf.
  ///
  /// In es, this message translates to:
  /// **'EJERCICIO {n} DE {total} · {time}'**
  String exerciseOf(Object n, Object total, Object time);

  /// No description provided for @exercisesTitle.
  ///
  /// In es, this message translates to:
  /// **'Ejercicios'**
  String get exercisesTitle;

  /// No description provided for @finishBody.
  ///
  /// In es, this message translates to:
  /// **'{done} de {total} series hechas. Lo que falte no cuenta.'**
  String finishBody(Object done, Object total);

  /// No description provided for @finishConfirm.
  ///
  /// In es, this message translates to:
  /// **'TERMINAR'**
  String get finishConfirm;

  /// No description provided for @finishQuestion.
  ///
  /// In es, this message translates to:
  /// **'¿Terminar entreno?'**
  String get finishQuestion;

  /// No description provided for @finishWorkout.
  ///
  /// In es, this message translates to:
  /// **'TERMINAR ENTRENO'**
  String get finishWorkout;

  /// No description provided for @firstTime.
  ///
  /// In es, this message translates to:
  /// **'Primera vez: elige tu peso'**
  String get firstTime;

  /// No description provided for @keepGoing.
  ///
  /// In es, this message translates to:
  /// **'SEGUIR'**
  String get keepGoing;

  /// No description provided for @markSet.
  ///
  /// In es, this message translates to:
  /// **'Marcar serie {n} como hecha'**
  String markSet(Object n);

  /// No description provided for @nextExercise.
  ///
  /// In es, this message translates to:
  /// **'SIGUIENTE EJERCICIO'**
  String get nextExercise;

  /// No description provided for @notes.
  ///
  /// In es, this message translates to:
  /// **'Notas'**
  String get notes;

  /// No description provided for @notesHint.
  ///
  /// In es, this message translates to:
  /// **'Agarre, sensaciones, ajustes de máquina…'**
  String get notesHint;

  /// No description provided for @optional.
  ///
  /// In es, this message translates to:
  /// **'Opcional'**
  String get optional;

  /// No description provided for @prDelta.
  ///
  /// In es, this message translates to:
  /// **'+{delta} kg vs tu mejor marca · {set}'**
  String prDelta(Object delta, Object set);

  /// No description provided for @prE1rm.
  ///
  /// In es, this message translates to:
  /// **'1RM ESTIMADO {kg} KG'**
  String prE1rm(Object kg);

  /// No description provided for @prMaxKg.
  ///
  /// In es, this message translates to:
  /// **'PESO MÁXIMO {kg} KG'**
  String prMaxKg(Object kg);

  /// No description provided for @prRepsAt.
  ///
  /// In es, this message translates to:
  /// **'{reps} REPS CON {kg} KG'**
  String prRepsAt(Object reps, Object kg);

  /// No description provided for @prRow.
  ///
  /// In es, this message translates to:
  /// **'Récord'**
  String get prRow;

  /// No description provided for @prTitle.
  ///
  /// In es, this message translates to:
  /// **'¡RÉCORD!'**
  String get prTitle;

  /// No description provided for @previousSet.
  ///
  /// In es, this message translates to:
  /// **'Anterior: {value}'**
  String previousSet(Object value);

  /// No description provided for @restLabel.
  ///
  /// In es, this message translates to:
  /// **'DESCANSO'**
  String get restLabel;

  /// No description provided for @restNext.
  ///
  /// In es, this message translates to:
  /// **'Siguiente: {next}'**
  String restNext(Object next);

  /// No description provided for @rirN.
  ///
  /// In es, this message translates to:
  /// **'RIR {n}'**
  String rirN(Object n);

  /// No description provided for @rirQuestion.
  ///
  /// In es, this message translates to:
  /// **'¿CUÁNTAS TE QUEDABAN? (RIR)'**
  String get rirQuestion;

  /// No description provided for @save.
  ///
  /// In es, this message translates to:
  /// **'GUARDAR'**
  String get save;

  /// No description provided for @setDeleted.
  ///
  /// In es, this message translates to:
  /// **'Serie borrada'**
  String get setDeleted;

  /// No description provided for @setDoneCta.
  ///
  /// In es, this message translates to:
  /// **'SERIE HECHA · {value}'**
  String setDoneCta(Object value);

  /// No description provided for @setN.
  ///
  /// In es, this message translates to:
  /// **'Serie {n}'**
  String setN(Object n);

  /// No description provided for @setTypeTitle.
  ///
  /// In es, this message translates to:
  /// **'Tipo de serie'**
  String get setTypeTitle;

  /// No description provided for @setTypeDrop.
  ///
  /// In es, this message translates to:
  /// **'Drop set'**
  String get setTypeDrop;

  /// No description provided for @setTypeDropBody.
  ///
  /// In es, this message translates to:
  /// **'Baja el peso sin descanso'**
  String get setTypeDropBody;

  /// No description provided for @setTypeFailure.
  ///
  /// In es, this message translates to:
  /// **'Al fallo'**
  String get setTypeFailure;

  /// No description provided for @setTypeFailureBody.
  ///
  /// In es, this message translates to:
  /// **'Hasta no poder otra rep'**
  String get setTypeFailureBody;

  /// No description provided for @setTypeNormal.
  ///
  /// In es, this message translates to:
  /// **'Normal'**
  String get setTypeNormal;

  /// No description provided for @setTypeNormalBody.
  ///
  /// In es, this message translates to:
  /// **'Cuenta para kilos movidos y récords'**
  String get setTypeNormalBody;

  /// No description provided for @setTypeWarmup.
  ///
  /// In es, this message translates to:
  /// **'Calentamiento'**
  String get setTypeWarmup;

  /// No description provided for @setTypeWarmupBody.
  ///
  /// In es, this message translates to:
  /// **'No cuenta para kilos movidos ni récords'**
  String get setTypeWarmupBody;

  /// No description provided for @setTypeFooter.
  ///
  /// In es, this message translates to:
  /// **'Toca el número de serie para cambiar su tipo.'**
  String get setTypeFooter;

  /// No description provided for @setTypeOf.
  ///
  /// In es, this message translates to:
  /// **'Tipo de la serie {n}'**
  String setTypeOf(Object n);

  /// No description provided for @skipRest.
  ///
  /// In es, this message translates to:
  /// **'SALTAR'**
  String get skipRest;

  /// No description provided for @suggestedLabel.
  ///
  /// In es, this message translates to:
  /// **'Sugerido: sube un poco'**
  String get suggestedLabel;

  /// No description provided for @supersetTag.
  ///
  /// In es, this message translates to:
  /// **'SUPERSERIE {g}'**
  String supersetTag(Object g);

  /// No description provided for @upNext.
  ///
  /// In es, this message translates to:
  /// **'Siguiente: {name}'**
  String upNext(Object name);

  /// No description provided for @workoutOptions.
  ///
  /// In es, this message translates to:
  /// **'Opciones del entreno'**
  String get workoutOptions;

  /// No description provided for @copied.
  ///
  /// In es, this message translates to:
  /// **'Resumen copiado'**
  String get copied;

  /// No description provided for @done.
  ///
  /// In es, this message translates to:
  /// **'LISTO'**
  String get done;

  /// No description provided for @durationLabel.
  ///
  /// In es, this message translates to:
  /// **'Duración'**
  String get durationLabel;

  /// No description provided for @newPrTitle.
  ///
  /// In es, this message translates to:
  /// **'¡NUEVO|RÉCORD!'**
  String get newPrTitle;

  /// No description provided for @otherPrs.
  ///
  /// In es, this message translates to:
  /// **'Otros récords hoy'**
  String get otherPrs;

  /// No description provided for @prCardKicker.
  ///
  /// In es, this message translates to:
  /// **'NUEVO PR · {name}'**
  String prCardKicker(Object name);

  /// No description provided for @sessionDoneKicker.
  ///
  /// In es, this message translates to:
  /// **'SESIÓN COMPLETA · {min} MIN'**
  String sessionDoneKicker(Object min);

  /// No description provided for @sessionDoneTitle.
  ///
  /// In es, this message translates to:
  /// **'SESIÓN|COMPLETA.'**
  String get sessionDoneTitle;

  /// No description provided for @setsLabel.
  ///
  /// In es, this message translates to:
  /// **'Series'**
  String get setsLabel;

  /// No description provided for @share.
  ///
  /// In es, this message translates to:
  /// **'COMPARTIR'**
  String get share;

  /// No description provided for @shareText.
  ///
  /// In es, this message translates to:
  /// **'SQWAT · {routine}: {min} min, {kg} kg, {sets} series. Hoy no se negoció nada.'**
  String shareText(Object routine, Object min, Object kg, Object sets);

  /// No description provided for @streakLine.
  ///
  /// In es, this message translates to:
  /// **'{days, plural, =1{Racha de 1 día. Sigue así.} other{Racha de {days} días. Sigue así.}}'**
  String streakLine(int days);

  /// No description provided for @volumeLabel.
  ///
  /// In es, this message translates to:
  /// **'Kilos del entreno'**
  String get volumeLabel;

  /// No description provided for @todayFree.
  ///
  /// In es, this message translates to:
  /// **'ENTRENO LIBRE'**
  String get todayFree;

  /// No description provided for @todayFreeBody.
  ///
  /// In es, this message translates to:
  /// **'Sin rutina asignada hoy. Elige una en Entrenos.'**
  String get todayFreeBody;

  /// No description provided for @hello.
  ///
  /// In es, this message translates to:
  /// **'Hola'**
  String get hello;

  /// No description provided for @helloName.
  ///
  /// In es, this message translates to:
  /// **'Hola, {name}'**
  String helloName(Object name);

  /// No description provided for @reminders.
  ///
  /// In es, this message translates to:
  /// **'Recordatorios'**
  String get reminders;

  /// No description provided for @todayDay.
  ///
  /// In es, this message translates to:
  /// **'DÍA DE {name}'**
  String todayDay(Object name);

  /// No description provided for @streakTitle.
  ///
  /// In es, this message translates to:
  /// **'{days, plural, =1{1 DÍA} other{{days} DÍAS}}'**
  String streakTitle(int days);

  /// No description provided for @streakSub.
  ///
  /// In es, this message translates to:
  /// **'Racha activa. No la sueltes.'**
  String get streakSub;

  /// No description provided for @inProgress.
  ///
  /// In es, this message translates to:
  /// **'EN CURSO'**
  String get inProgress;

  /// No description provided for @todayMeta.
  ///
  /// In es, this message translates to:
  /// **'{exercises} ejercicios · {min} min · {sets} series'**
  String todayMeta(Object exercises, Object min, Object sets);

  /// No description provided for @continueWorkout.
  ///
  /// In es, this message translates to:
  /// **'CONTINUAR'**
  String get continueWorkout;

  /// No description provided for @weekVolume.
  ///
  /// In es, this message translates to:
  /// **'Kilos movidos'**
  String get weekVolume;

  /// No description provided for @prLabel.
  ///
  /// In es, this message translates to:
  /// **'Último PR'**
  String get prLabel;

  /// No description provided for @prOf.
  ///
  /// In es, this message translates to:
  /// **'PR {name}'**
  String prOf(Object name);

  /// No description provided for @footerTagline.
  ///
  /// In es, this message translates to:
  /// **'Baja hondo, sube fuerte.'**
  String get footerTagline;

  /// No description provided for @restDayKicker.
  ///
  /// In es, this message translates to:
  /// **'HOY TOCA'**
  String get restDayKicker;

  /// No description provided for @restDayTitle.
  ///
  /// In es, this message translates to:
  /// **'DESCANSAR.'**
  String get restDayTitle;

  /// No description provided for @restDayBody.
  ///
  /// In es, this message translates to:
  /// **'El músculo crece cuando paras.'**
  String get restDayBody;

  /// No description provided for @trainAnyway.
  ///
  /// In es, this message translates to:
  /// **'ENTRENAR IGUAL'**
  String get trainAnyway;

  /// No description provided for @startWorkout.
  ///
  /// In es, this message translates to:
  /// **'EMPEZAR'**
  String get startWorkout;

  /// No description provided for @last7Days.
  ///
  /// In es, this message translates to:
  /// **'Últimos 7 días'**
  String get last7Days;

  /// No description provided for @last12Weeks.
  ///
  /// In es, this message translates to:
  /// **'Últimas 12 semanas'**
  String get last12Weeks;

  /// No description provided for @last12Months.
  ///
  /// In es, this message translates to:
  /// **'Últimos 12 meses'**
  String get last12Months;

  /// No description provided for @progressTitle.
  ///
  /// In es, this message translates to:
  /// **'PROGRESO'**
  String get progressTitle;

  /// No description provided for @noProgressTitle.
  ///
  /// In es, this message translates to:
  /// **'Aún sin datos'**
  String get noProgressTitle;

  /// No description provided for @noProgressBody.
  ///
  /// In es, this message translates to:
  /// **'Registra tu primera sesión y aquí verás cómo subes.'**
  String get noProgressBody;

  /// No description provided for @week.
  ///
  /// In es, this message translates to:
  /// **'Semana'**
  String get week;

  /// No description provided for @month.
  ///
  /// In es, this message translates to:
  /// **'Mes'**
  String get month;

  /// No description provided for @year.
  ///
  /// In es, this message translates to:
  /// **'Año'**
  String get year;

  /// No description provided for @bestSetOf.
  ///
  /// In es, this message translates to:
  /// **'{name} · MEJOR SERIE'**
  String bestSetOf(Object name);

  /// No description provided for @todayShort.
  ///
  /// In es, this message translates to:
  /// **'HOY'**
  String get todayShort;

  /// No description provided for @sessionsLabel.
  ///
  /// In es, this message translates to:
  /// **'Sesiones'**
  String get sessionsLabel;

  /// No description provided for @vsPrevious.
  ///
  /// In es, this message translates to:
  /// **'{n} vs anterior'**
  String vsPrevious(Object n);

  /// No description provided for @consistency.
  ///
  /// In es, this message translates to:
  /// **'Constancia'**
  String get consistency;

  /// No description provided for @bestStreakN.
  ///
  /// In es, this message translates to:
  /// **'mejor racha {n} d'**
  String bestStreakN(Object n);

  /// No description provided for @volumePerDay.
  ///
  /// In es, this message translates to:
  /// **'KILOS MOVIDOS POR DÍA'**
  String get volumePerDay;

  /// No description provided for @unlockedOf.
  ///
  /// In es, this message translates to:
  /// **'{n} de {total} desbloqueados'**
  String unlockedOf(Object n, Object total);

  /// No description provided for @achievementsTitle.
  ///
  /// In es, this message translates to:
  /// **'LOGROS'**
  String get achievementsTitle;

  /// No description provided for @unlockedOn.
  ///
  /// In es, this message translates to:
  /// **'Desbloqueado el {date}'**
  String unlockedOn(Object date);

  /// No description provided for @locked.
  ///
  /// In es, this message translates to:
  /// **'Bloqueado'**
  String get locked;

  /// No description provided for @lastAchievement.
  ///
  /// In es, this message translates to:
  /// **'ÚLTIMO LOGRO'**
  String get lastAchievement;

  /// No description provided for @nextAchievement.
  ///
  /// In es, this message translates to:
  /// **'PRÓXIMO LOGRO'**
  String get nextAchievement;

  /// No description provided for @athlete.
  ///
  /// In es, this message translates to:
  /// **'Atleta'**
  String get athlete;

  /// No description provided for @levelDays.
  ///
  /// In es, this message translates to:
  /// **'{level} · {days} días/sem'**
  String levelDays(Object level, Object days);

  /// No description provided for @streakTag.
  ///
  /// In es, this message translates to:
  /// **'RACHA {n}'**
  String streakTag(Object n);

  /// No description provided for @sessionsTag.
  ///
  /// In es, this message translates to:
  /// **'{n} SESIONES'**
  String sessionsTag(Object n);

  /// No description provided for @settings.
  ///
  /// In es, this message translates to:
  /// **'AJUSTES'**
  String get settings;

  /// No description provided for @restNotifications.
  ///
  /// In es, this message translates to:
  /// **'Avisos de descanso'**
  String get restNotifications;

  /// No description provided for @sounds.
  ///
  /// In es, this message translates to:
  /// **'Sonidos'**
  String get sounds;

  /// No description provided for @vibration.
  ///
  /// In es, this message translates to:
  /// **'Vibración'**
  String get vibration;

  /// No description provided for @defaultRest.
  ///
  /// In es, this message translates to:
  /// **'Descanso por defecto'**
  String get defaultRest;

  /// No description provided for @trainingDays.
  ///
  /// In es, this message translates to:
  /// **'Días de entreno'**
  String get trainingDays;

  /// No description provided for @exportCsv.
  ///
  /// In es, this message translates to:
  /// **'Exportar datos (CSV)'**
  String get exportCsv;

  /// No description provided for @localBackup.
  ///
  /// In es, this message translates to:
  /// **'Copia de seguridad local'**
  String get localBackup;

  /// No description provided for @comingPhase2.
  ///
  /// In es, this message translates to:
  /// **'Llega en la fase 2.'**
  String get comingPhase2;

  /// No description provided for @profileFooter.
  ///
  /// In es, this message translates to:
  /// **'SQWAT 1.0 · Tus datos viven en este teléfono.'**
  String get profileFooter;

  /// No description provided for @progressPrs.
  ///
  /// In es, this message translates to:
  /// **'TUS RÉCORDS'**
  String get progressPrs;

  /// No description provided for @progressCalendar.
  ///
  /// In es, this message translates to:
  /// **'CALENDARIO'**
  String get progressCalendar;

  /// No description provided for @progressHistory.
  ///
  /// In es, this message translates to:
  /// **'HISTORIAL'**
  String get progressHistory;

  /// No description provided for @historySets.
  ///
  /// In es, this message translates to:
  /// **'{n} series'**
  String historySets(Object n);

  /// No description provided for @errorTitle.
  ///
  /// In es, this message translates to:
  /// **'ALGO FALLÓ'**
  String get errorTitle;

  /// No description provided for @errorBody.
  ///
  /// In es, this message translates to:
  /// **'No perdiste nada: tus series ya están guardadas. Prueba otra vez.'**
  String get errorBody;

  /// No description provided for @retry.
  ///
  /// In es, this message translates to:
  /// **'REINTENTAR'**
  String get retry;

  /// No description provided for @backHome.
  ///
  /// In es, this message translates to:
  /// **'VOLVER A INICIO'**
  String get backHome;

  /// No description provided for @testSound.
  ///
  /// In es, this message translates to:
  /// **'Probar sonido'**
  String get testSound;

  /// No description provided for @testVibration.
  ///
  /// In es, this message translates to:
  /// **'Probar vibración'**
  String get testVibration;

  /// No description provided for @testAction.
  ///
  /// In es, this message translates to:
  /// **'PROBAR'**
  String get testAction;

  /// No description provided for @comingSoon.
  ///
  /// In es, this message translates to:
  /// **'Próximamente'**
  String get comingSoon;

  /// No description provided for @tabDemo.
  ///
  /// In es, this message translates to:
  /// **'Demo'**
  String get tabDemo;

  /// No description provided for @tabTech.
  ///
  /// In es, this message translates to:
  /// **'Técnica'**
  String get tabTech;

  /// No description provided for @demoHint.
  ///
  /// In es, this message translates to:
  /// **'Bucle activo · toca un fotograma para ir a ese paso'**
  String get demoHint;

  /// No description provided for @demoHintOff.
  ///
  /// In es, this message translates to:
  /// **'Bucle apagado · toca un fotograma para ir a ese paso'**
  String get demoHintOff;

  /// No description provided for @mapLegendPrimary.
  ///
  /// In es, this message translates to:
  /// **'Principal'**
  String get mapLegendPrimary;

  /// No description provided for @mapLegendSecondary.
  ///
  /// In es, this message translates to:
  /// **'Secundario'**
  String get mapLegendSecondary;

  /// No description provided for @mapLegendNone.
  ///
  /// In es, this message translates to:
  /// **'No trabaja'**
  String get mapLegendNone;

  /// No description provided for @mapFront.
  ///
  /// In es, this message translates to:
  /// **'FRENTE'**
  String get mapFront;

  /// No description provided for @mapBack.
  ///
  /// In es, this message translates to:
  /// **'ESPALDA'**
  String get mapBack;

  /// No description provided for @breathing.
  ///
  /// In es, this message translates to:
  /// **'Respiración'**
  String get breathing;

  /// No description provided for @mistakeWhy.
  ///
  /// In es, this message translates to:
  /// **'Por qué: {why}'**
  String mistakeWhy(Object why);

  /// No description provided for @play.
  ///
  /// In es, this message translates to:
  /// **'Reproducir'**
  String get play;

  /// No description provided for @pause.
  ///
  /// In es, this message translates to:
  /// **'Pausar'**
  String get pause;

  /// No description provided for @loopToggle.
  ///
  /// In es, this message translates to:
  /// **'Repetir en bucle'**
  String get loopToggle;

  /// No description provided for @demoSpeed.
  ///
  /// In es, this message translates to:
  /// **'Velocidad {x}'**
  String demoSpeed(Object x);

  /// No description provided for @timedNote.
  ///
  /// In es, this message translates to:
  /// **'En este ejercicio las repeticiones son segundos.'**
  String get timedNote;

  /// No description provided for @timedTitle.
  ///
  /// In es, this message translates to:
  /// **'Por tiempo'**
  String get timedTitle;

  /// No description provided for @streakDetailTitle.
  ///
  /// In es, this message translates to:
  /// **'Racha'**
  String get streakDetailTitle;

  /// No description provided for @streakDaysBig.
  ///
  /// In es, this message translates to:
  /// **'{n, plural, =1{DÍA|DE RACHA} other{DÍAS|DE RACHA}}'**
  String streakDaysBig(int n);

  /// No description provided for @streakRecord.
  ///
  /// In es, this message translates to:
  /// **'récord: {n}'**
  String streakRecord(Object n);

  /// No description provided for @last5Weeks.
  ///
  /// In es, this message translates to:
  /// **'Últimas 5 semanas'**
  String get last5Weeks;

  /// No description provided for @rules.
  ///
  /// In es, this message translates to:
  /// **'Reglas'**
  String get rules;

  /// No description provided for @ruleTrain.
  ///
  /// In es, this message translates to:
  /// **'Entrenar o descansar en un día planificado suma.'**
  String get ruleTrain;

  /// No description provided for @ruleMiss.
  ///
  /// In es, this message translates to:
  /// **'Saltarte un día de entreno la rompe.'**
  String get ruleMiss;

  /// No description provided for @ruleFreeze.
  ///
  /// In es, this message translates to:
  /// **'1 comodín por mes para salvarla.'**
  String get ruleFreeze;

  /// No description provided for @freezeAvailable.
  ///
  /// In es, this message translates to:
  /// **'Comodín de este mes: disponible. Se usa solo si fallas un día.'**
  String get freezeAvailable;

  /// No description provided for @freezeUsed.
  ///
  /// In es, this message translates to:
  /// **'Comodín de este mes: ya usado.'**
  String get freezeUsed;

  /// No description provided for @achievementUnlocked.
  ///
  /// In es, this message translates to:
  /// **'LOGRO DESBLOQUEADO'**
  String get achievementUnlocked;

  /// No description provided for @achievementContinue.
  ///
  /// In es, this message translates to:
  /// **'Seguir'**
  String get achievementContinue;

  /// No description provided for @menuDuplicate.
  ///
  /// In es, this message translates to:
  /// **'Duplicar'**
  String get menuDuplicate;

  /// No description provided for @oneTap.
  ///
  /// In es, this message translates to:
  /// **'1 toque'**
  String get oneTap;

  /// No description provided for @copyToDays.
  ///
  /// In es, this message translates to:
  /// **'Copiar a otros días'**
  String get copyToDays;

  /// No description provided for @startNow.
  ///
  /// In es, this message translates to:
  /// **'Empezar ahora'**
  String get startNow;

  /// No description provided for @changeRoutine.
  ///
  /// In es, this message translates to:
  /// **'Cambiar rutina'**
  String get changeRoutine;

  /// No description provided for @markRest.
  ///
  /// In es, this message translates to:
  /// **'Marcar descanso'**
  String get markRest;

  /// No description provided for @clearDay.
  ///
  /// In es, this message translates to:
  /// **'Dejar sin asignar'**
  String get clearDay;

  /// No description provided for @withUndo.
  ///
  /// In es, this message translates to:
  /// **'con deshacer'**
  String get withUndo;

  /// No description provided for @deleteMenu.
  ///
  /// In es, this message translates to:
  /// **'Eliminar'**
  String get deleteMenu;

  /// No description provided for @copyToDaysTitle.
  ///
  /// In es, this message translates to:
  /// **'COPIAR A OTROS DÍAS'**
  String get copyToDaysTitle;

  /// No description provided for @copyHint.
  ///
  /// In es, this message translates to:
  /// **'Toca los días. Se copia tal cual.'**
  String get copyHint;

  /// No description provided for @alreadyHave.
  ///
  /// In es, this message translates to:
  /// **'{days} ya tienen esta rutina'**
  String alreadyHave(Object days);

  /// No description provided for @copyToDay.
  ///
  /// In es, this message translates to:
  /// **'COPIAR A {day}'**
  String copyToDay(Object day);

  /// No description provided for @copyToNDays.
  ///
  /// In es, this message translates to:
  /// **'COPIAR A {n} DÍAS'**
  String copyToNDays(int n);

  /// No description provided for @copyPickDays.
  ///
  /// In es, this message translates to:
  /// **'ELIGE DÍAS'**
  String get copyPickDays;

  /// No description provided for @routineDuplicated.
  ///
  /// In es, this message translates to:
  /// **'“{name}” duplicada'**
  String routineDuplicated(Object name);

  /// No description provided for @copiedToDays.
  ///
  /// In es, this message translates to:
  /// **'Copiada a {days}'**
  String copiedToDays(Object days);

  /// No description provided for @confirmOnlyHere.
  ///
  /// In es, this message translates to:
  /// **'Solo pedimos confirmación en este caso.'**
  String get confirmOnlyHere;

  /// No description provided for @deleteRoutineQBig.
  ///
  /// In es, this message translates to:
  /// **'¿ELIMINAR RUTINA?'**
  String get deleteRoutineQBig;

  /// No description provided for @advancedSettings.
  ///
  /// In es, this message translates to:
  /// **'AJUSTES AVANZADOS'**
  String get advancedSettings;

  /// No description provided for @weightLabel.
  ///
  /// In es, this message translates to:
  /// **'PESO'**
  String get weightLabel;

  /// No description provided for @repRange.
  ///
  /// In es, this message translates to:
  /// **'RANGO DE REPS'**
  String get repRange;

  /// No description provided for @advRest.
  ///
  /// In es, this message translates to:
  /// **'DESCANSO'**
  String get advRest;

  /// No description provided for @supersetLabel.
  ///
  /// In es, this message translates to:
  /// **'SUPERSERIE'**
  String get supersetLabel;

  /// No description provided for @supersetNo.
  ///
  /// In es, this message translates to:
  /// **'No'**
  String get supersetNo;

  /// No description provided for @supersetNext.
  ///
  /// In es, this message translates to:
  /// **'Con siguiente'**
  String get supersetNext;

  /// No description provided for @noteHint.
  ///
  /// In es, this message translates to:
  /// **'Nota: agarre, tempo, pausa…'**
  String get noteHint;

  /// No description provided for @lastTime.
  ///
  /// In es, this message translates to:
  /// **'Última vez: {kg} kg'**
  String lastTime(Object kg);

  /// No description provided for @restPill.
  ///
  /// In es, this message translates to:
  /// **'{s} s'**
  String restPill(Object s);

  /// No description provided for @restPillMin.
  ///
  /// In es, this message translates to:
  /// **'{m} min'**
  String restPillMin(Object m);

  /// No description provided for @removeExercise.
  ///
  /// In es, this message translates to:
  /// **'Quitar ejercicio'**
  String get removeExercise;

  /// No description provided for @summaryTitle.
  ///
  /// In es, this message translates to:
  /// **'Resumen'**
  String get summaryTitle;

  /// No description provided for @sumDuration.
  ///
  /// In es, this message translates to:
  /// **'DURACIÓN'**
  String get sumDuration;

  /// No description provided for @sumSets.
  ///
  /// In es, this message translates to:
  /// **'SERIES'**
  String get sumSets;

  /// No description provided for @volumeEst.
  ///
  /// In es, this message translates to:
  /// **'KILOS EST.'**
  String get volumeEst;

  /// No description provided for @musclesWorked.
  ///
  /// In es, this message translates to:
  /// **'MÚSCULOS TRABAJADOS'**
  String get musclesWorked;

  /// No description provided for @saveRoutineBig.
  ///
  /// In es, this message translates to:
  /// **'GUARDAR RUTINA'**
  String get saveRoutineBig;

  /// No description provided for @minUnit.
  ///
  /// In es, this message translates to:
  /// **'min'**
  String get minUnit;

  /// No description provided for @tonUnit.
  ///
  /// In es, this message translates to:
  /// **'t'**
  String get tonUnit;

  /// No description provided for @bodyKicker.
  ///
  /// In es, this message translates to:
  /// **'MEDIDAS CORPORALES'**
  String get bodyKicker;

  /// No description provided for @tabWeight.
  ///
  /// In es, this message translates to:
  /// **'Peso'**
  String get tabWeight;

  /// No description provided for @tabMeasures.
  ///
  /// In es, this message translates to:
  /// **'Medidas'**
  String get tabMeasures;

  /// No description provided for @tabPhotos.
  ///
  /// In es, this message translates to:
  /// **'Fotos'**
  String get tabPhotos;

  /// No description provided for @weightTitle.
  ///
  /// In es, this message translates to:
  /// **'PESO'**
  String get weightTitle;

  /// No description provided for @measuresTitle.
  ///
  /// In es, this message translates to:
  /// **'MEDIDAS'**
  String get measuresTitle;

  /// No description provided for @photosTitle.
  ///
  /// In es, this message translates to:
  /// **'FOTOS'**
  String get photosTitle;

  /// No description provided for @currentLabel.
  ///
  /// In es, this message translates to:
  /// **'ACTUAL'**
  String get currentLabel;

  /// No description provided for @trend30.
  ///
  /// In es, this message translates to:
  /// **'{delta} KG / 30 D'**
  String trend30(Object delta);

  /// No description provided for @todayWord.
  ///
  /// In es, this message translates to:
  /// **'Hoy'**
  String get todayWord;

  /// No description provided for @todayUpper.
  ///
  /// In es, this message translates to:
  /// **'HOY'**
  String get todayUpper;

  /// No description provided for @monthsShort.
  ///
  /// In es, this message translates to:
  /// **'ene,feb,mar,abr,may,jun,jul,ago,sep,oct,nov,dic'**
  String get monthsShort;

  /// No description provided for @logWeight.
  ///
  /// In es, this message translates to:
  /// **'REGISTRAR PESO'**
  String get logWeight;

  /// No description provided for @logWeightTitle.
  ///
  /// In es, this message translates to:
  /// **'Tu peso de hoy'**
  String get logWeightTitle;

  /// No description provided for @logMeasures.
  ///
  /// In es, this message translates to:
  /// **'REGISTRAR MEDIDAS'**
  String get logMeasures;

  /// No description provided for @logMeasuresTitle.
  ///
  /// In es, this message translates to:
  /// **'Medidas de hoy'**
  String get logMeasuresTitle;

  /// No description provided for @saveBig.
  ///
  /// In es, this message translates to:
  /// **'GUARDAR'**
  String get saveBig;

  /// No description provided for @noWeightTitle.
  ///
  /// In es, this message translates to:
  /// **'Aún no te has pesado'**
  String get noWeightTitle;

  /// No description provided for @noWeightBody.
  ///
  /// In es, this message translates to:
  /// **'Pésate en ayunas, 2–3 veces por semana. La línea muestra tu media de 7 días.'**
  String get noWeightBody;

  /// No description provided for @lastMeasure.
  ///
  /// In es, this message translates to:
  /// **'Última medición: {date} · cada 2 semanas'**
  String lastMeasure(Object date);

  /// No description provided for @noMeasures.
  ///
  /// In es, this message translates to:
  /// **'Mide cintura, pecho, brazo, muslo, cadera y cuello cada 2 semanas.'**
  String get noMeasures;

  /// No description provided for @partCintura.
  ///
  /// In es, this message translates to:
  /// **'CINTURA'**
  String get partCintura;

  /// No description provided for @partPecho.
  ///
  /// In es, this message translates to:
  /// **'PECHO'**
  String get partPecho;

  /// No description provided for @partBrazo.
  ///
  /// In es, this message translates to:
  /// **'BRAZO'**
  String get partBrazo;

  /// No description provided for @partMuslo.
  ///
  /// In es, this message translates to:
  /// **'MUSLO'**
  String get partMuslo;

  /// No description provided for @partCadera.
  ///
  /// In es, this message translates to:
  /// **'CADERA'**
  String get partCadera;

  /// No description provided for @partCuello.
  ///
  /// In es, this message translates to:
  /// **'CUELLO'**
  String get partCuello;

  /// No description provided for @weightDeleted.
  ///
  /// In es, this message translates to:
  /// **'Registro borrado'**
  String get weightDeleted;

  /// No description provided for @bodyEntry.
  ///
  /// In es, this message translates to:
  /// **'Medidas corporales'**
  String get bodyEntry;

  /// No description provided for @bodyEntryHint.
  ///
  /// In es, this message translates to:
  /// **'Peso, medidas y fotos'**
  String get bodyEntryHint;

  /// No description provided for @trendHint.
  ///
  /// In es, this message translates to:
  /// **'Media de 7 días'**
  String get trendHint;

  /// No description provided for @compareLabel.
  ///
  /// In es, this message translates to:
  /// **'COMPARAR'**
  String get compareLabel;

  /// No description provided for @allPhotos.
  ///
  /// In es, this message translates to:
  /// **'TODAS · {n}'**
  String allPhotos(int n);

  /// No description provided for @onlyThisPhone.
  ///
  /// In es, this message translates to:
  /// **'Solo en este teléfono'**
  String get onlyThisPhone;

  /// No description provided for @addPhoto.
  ///
  /// In es, this message translates to:
  /// **'Añadir foto'**
  String get addPhoto;

  /// No description provided for @takePhoto.
  ///
  /// In es, this message translates to:
  /// **'Hacer foto'**
  String get takePhoto;

  /// No description provided for @fromGallery.
  ///
  /// In es, this message translates to:
  /// **'Elegir de la galería'**
  String get fromGallery;

  /// No description provided for @noPhotosTitle.
  ///
  /// In es, this message translates to:
  /// **'Tu primera foto'**
  String get noPhotosTitle;

  /// No description provided for @noPhotosBody.
  ///
  /// In es, this message translates to:
  /// **'Misma luz, misma pose, cada 2 semanas. Las fotos se quedan solo en este teléfono.'**
  String get noPhotosBody;

  /// No description provided for @deletePhotoQ.
  ///
  /// In es, this message translates to:
  /// **'¿Borrar esta foto?'**
  String get deletePhotoQ;

  /// No description provided for @photoDeleted.
  ///
  /// In es, this message translates to:
  /// **'Foto borrada'**
  String get photoDeleted;

  /// No description provided for @deleteWord.
  ///
  /// In es, this message translates to:
  /// **'BORRAR'**
  String get deleteWord;

  /// No description provided for @cancelWord.
  ///
  /// In es, this message translates to:
  /// **'CANCELAR'**
  String get cancelWord;

  /// No description provided for @noSpaceTitle.
  ///
  /// In es, this message translates to:
  /// **'SIN ESPACIO.'**
  String get noSpaceTitle;

  /// No description provided for @noSpaceBody.
  ///
  /// In es, this message translates to:
  /// **'No podemos guardar fotos nuevas.\nTus series siguen guardándose.'**
  String get noSpaceBody;

  /// No description provided for @freeSpace.
  ///
  /// In es, this message translates to:
  /// **'LIBERAR ESPACIO'**
  String get freeSpace;

  /// No description provided for @later.
  ///
  /// In es, this message translates to:
  /// **'MÁS TARDE'**
  String get later;

  /// No description provided for @fullWord.
  ///
  /// In es, this message translates to:
  /// **'LLENO'**
  String get fullWord;

  /// No description provided for @vsWord.
  ///
  /// In es, this message translates to:
  /// **'VS'**
  String get vsWord;

  /// No description provided for @photoSaved.
  ///
  /// In es, this message translates to:
  /// **'Foto guardada'**
  String get photoSaved;

  /// No description provided for @photoPickError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo abrir la cámara'**
  String get photoPickError;

  /// No description provided for @setAsAfter.
  ///
  /// In es, this message translates to:
  /// **'Toca una miniatura para compararla'**
  String get setAsAfter;

  /// No description provided for @dayMonthUpper.
  ///
  /// In es, this message translates to:
  /// **'{d} {m}'**
  String dayMonthUpper(int d, String m);

  /// No description provided for @notifTitle.
  ///
  /// In es, this message translates to:
  /// **'Notificaciones'**
  String get notifTitle;

  /// No description provided for @notifPresetLabel.
  ///
  /// In es, this message translates to:
  /// **'Preset · 1 toque'**
  String get notifPresetLabel;

  /// No description provided for @notifPresetFew.
  ///
  /// In es, this message translates to:
  /// **'Pocas'**
  String get notifPresetFew;

  /// No description provided for @notifPresetNormal.
  ///
  /// In es, this message translates to:
  /// **'Normales'**
  String get notifPresetNormal;

  /// No description provided for @notifPresetAll.
  ///
  /// In es, this message translates to:
  /// **'Todas'**
  String get notifPresetAll;

  /// No description provided for @notifPresetCustom.
  ///
  /// In es, this message translates to:
  /// **'Personalizado'**
  String get notifPresetCustom;

  /// No description provided for @notifTypeReminder.
  ///
  /// In es, this message translates to:
  /// **'Recordatorio de entreno'**
  String get notifTypeReminder;

  /// No description provided for @notifTypeRest.
  ///
  /// In es, this message translates to:
  /// **'Fin del descanso'**
  String get notifTypeRest;

  /// No description provided for @notifTypeStreak.
  ///
  /// In es, this message translates to:
  /// **'Racha en riesgo'**
  String get notifTypeStreak;

  /// No description provided for @notifTypePr.
  ///
  /// In es, this message translates to:
  /// **'PR logrado'**
  String get notifTypePr;

  /// No description provided for @notifTypeWeekly.
  ///
  /// In es, this message translates to:
  /// **'Resumen semanal'**
  String get notifTypeWeekly;

  /// No description provided for @notifTypeRecovery.
  ///
  /// In es, this message translates to:
  /// **'Sugerencia de recuperación'**
  String get notifTypeRecovery;

  /// No description provided for @notifSubRest.
  ///
  /// In es, this message translates to:
  /// **'Vibración + sonido'**
  String get notifSubRest;

  /// No description provided for @notifSubStreak.
  ///
  /// In es, this message translates to:
  /// **'21:00 si no entrenaste'**
  String get notifSubStreak;

  /// No description provided for @notifSubPr.
  ///
  /// In es, this message translates to:
  /// **'Con botón Compartir'**
  String get notifSubPr;

  /// No description provided for @notifSubWeekly.
  ///
  /// In es, this message translates to:
  /// **'Domingo 20:00'**
  String get notifSubWeekly;

  /// No description provided for @notifSubRecovery.
  ///
  /// In es, this message translates to:
  /// **'Cuando estés listo'**
  String get notifSubRecovery;

  /// No description provided for @notifSubReminderNoDays.
  ///
  /// In es, this message translates to:
  /// **'Sin días en el plan · {time}'**
  String notifSubReminderNoDays(Object time);

  /// No description provided for @notifQuiet.
  ///
  /// In es, this message translates to:
  /// **'Horas de silencio'**
  String get notifQuiet;

  /// No description provided for @notifPresetNote.
  ///
  /// In es, this message translates to:
  /// **'\"{preset}\": {on} de {total} activas. Cambia uno y pasa a Personalizado.'**
  String notifPresetNote(Object preset, Object on, Object total);

  /// No description provided for @notifCustomNote.
  ///
  /// In es, this message translates to:
  /// **'Personalizado: {on} de {total} activas. Toca un preset para volver.'**
  String notifCustomNote(Object on, Object total);

  /// No description provided for @notifReminderTime.
  ///
  /// In es, this message translates to:
  /// **'Hora del recordatorio'**
  String get notifReminderTime;

  /// No description provided for @notifDenied.
  ///
  /// In es, this message translates to:
  /// **'Activa las notificaciones de SQWAT en los ajustes de Android para recibir avisos.'**
  String get notifDenied;

  /// No description provided for @notifRemTitle.
  ///
  /// In es, this message translates to:
  /// **'Hoy toca {routine}'**
  String notifRemTitle(Object routine);

  /// No description provided for @notifRemBody.
  ///
  /// In es, this message translates to:
  /// **'{time} · {count} ejercicios'**
  String notifRemBody(Object time, Object count);

  /// No description provided for @notifRemTitleGeneric.
  ///
  /// In es, this message translates to:
  /// **'Hoy toca entrenar'**
  String get notifRemTitleGeneric;

  /// No description provided for @notifRemBodyGeneric.
  ///
  /// In es, this message translates to:
  /// **'{time} · Tu plan te espera'**
  String notifRemBodyGeneric(Object time);

  /// No description provided for @notifActStart.
  ///
  /// In es, this message translates to:
  /// **'EMPEZAR'**
  String get notifActStart;

  /// No description provided for @notifActSnooze.
  ///
  /// In es, this message translates to:
  /// **'POSPONER 1 H'**
  String get notifActSnooze;

  /// No description provided for @notifStreakTitle.
  ///
  /// In es, this message translates to:
  /// **'Racha en riesgo'**
  String get notifStreakTitle;

  /// No description provided for @notifStreakBody.
  ///
  /// In es, this message translates to:
  /// **'{days} días. Entrena hoy o usa tu comodín.'**
  String notifStreakBody(Object days);

  /// No description provided for @notifActTrain.
  ///
  /// In es, this message translates to:
  /// **'ENTRENAR'**
  String get notifActTrain;

  /// No description provided for @notifWeeklyTitle.
  ///
  /// In es, this message translates to:
  /// **'Resumen semanal'**
  String get notifWeeklyTitle;

  /// No description provided for @notifWeeklyBody.
  ///
  /// In es, this message translates to:
  /// **'Mira tu semana: entrenos, kilos movidos y PR.'**
  String get notifWeeklyBody;

  /// No description provided for @notifActWeekly.
  ///
  /// In es, this message translates to:
  /// **'VER RESUMEN'**
  String get notifActWeekly;

  /// No description provided for @notifQuietFrom.
  ///
  /// In es, this message translates to:
  /// **'Desde'**
  String get notifQuietFrom;

  /// No description provided for @notifQuietTo.
  ///
  /// In es, this message translates to:
  /// **'Hasta'**
  String get notifQuietTo;

  /// No description provided for @backupTitle.
  ///
  /// In es, this message translates to:
  /// **'Copia de seguridad'**
  String get backupTitle;

  /// No description provided for @backupLast.
  ///
  /// In es, this message translates to:
  /// **'Última copia'**
  String get backupLast;

  /// No description provided for @backupNever.
  ///
  /// In es, this message translates to:
  /// **'Aún no hay copias'**
  String get backupNever;

  /// No description provided for @backupToday.
  ///
  /// In es, this message translates to:
  /// **'Hoy · {time}'**
  String backupToday(Object time);

  /// No description provided for @backupCreate.
  ///
  /// In es, this message translates to:
  /// **'Crear copia ahora'**
  String get backupCreate;

  /// No description provided for @backupCreateSub.
  ///
  /// In es, this message translates to:
  /// **'Guarda un archivo en tu teléfono'**
  String get backupCreateSub;

  /// No description provided for @backupRestore.
  ///
  /// In es, this message translates to:
  /// **'Restaurar copia'**
  String get backupRestore;

  /// No description provided for @backupRestoreSub.
  ///
  /// In es, this message translates to:
  /// **'Reemplaza los datos actuales'**
  String get backupRestoreSub;

  /// No description provided for @backupCsv.
  ///
  /// In es, this message translates to:
  /// **'Exportar CSV'**
  String get backupCsv;

  /// No description provided for @backupCsvSub.
  ///
  /// In es, this message translates to:
  /// **'Series, sesiones y medidas'**
  String get backupCsvSub;

  /// No description provided for @backupAuto.
  ///
  /// In es, this message translates to:
  /// **'Copia automática semanal'**
  String get backupAuto;

  /// No description provided for @backupAutoSub.
  ///
  /// In es, this message translates to:
  /// **'Domingos 22:00'**
  String get backupAutoSub;

  /// No description provided for @backupNoCloud.
  ///
  /// In es, this message translates to:
  /// **'Sin nube: tú controlas tus datos.'**
  String get backupNoCloud;

  /// No description provided for @backupSaved.
  ///
  /// In es, this message translates to:
  /// **'Copia guardada'**
  String get backupSaved;

  /// No description provided for @csvSaved.
  ///
  /// In es, this message translates to:
  /// **'CSV exportado'**
  String get csvSaved;

  /// No description provided for @backupInvalid.
  ///
  /// In es, this message translates to:
  /// **'Ese archivo no es una copia de SQWAT.'**
  String get backupInvalid;

  /// No description provided for @backupTooNew.
  ///
  /// In es, this message translates to:
  /// **'Esta copia es de una versión más nueva de SQWAT. Actualiza la app para restaurarla.'**
  String get backupTooNew;

  /// No description provided for @backupConfirmTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Restaurar esta copia?'**
  String get backupConfirmTitle;

  /// No description provided for @backupConfirmBody.
  ///
  /// In es, this message translates to:
  /// **'Se reemplazarán todos tus datos actuales por los de la copia ({date}).'**
  String backupConfirmBody(Object date);

  /// No description provided for @backupConfirmOk.
  ///
  /// In es, this message translates to:
  /// **'RESTAURAR'**
  String get backupConfirmOk;

  /// No description provided for @restoringTitle.
  ///
  /// In es, this message translates to:
  /// **'Restaurando'**
  String get restoringTitle;

  /// No description provided for @restoringProgress.
  ///
  /// In es, this message translates to:
  /// **'{pct}% · {done} de {total} sesiones'**
  String restoringProgress(Object pct, Object done, Object total);

  /// No description provided for @restoreStepVerified.
  ///
  /// In es, this message translates to:
  /// **'Archivo verificado'**
  String get restoreStepVerified;

  /// No description provided for @restoreStepRoutines.
  ///
  /// In es, this message translates to:
  /// **'Rutinas y ejercicios'**
  String get restoreStepRoutines;

  /// No description provided for @restoreStepSessions.
  ///
  /// In es, this message translates to:
  /// **'Sesiones y series'**
  String get restoreStepSessions;

  /// No description provided for @restoreStepBody.
  ///
  /// In es, this message translates to:
  /// **'Medidas y fotos'**
  String get restoreStepBody;

  /// No description provided for @restoringDontClose.
  ///
  /// In es, this message translates to:
  /// **'No cierres la app.'**
  String get restoringDontClose;

  /// No description provided for @restoreDone.
  ///
  /// In es, this message translates to:
  /// **'Copia restaurada'**
  String get restoreDone;

  /// No description provided for @restoreFailed.
  ///
  /// In es, this message translates to:
  /// **'No se pudo restaurar. Tus datos no se han tocado.'**
  String get restoreFailed;

  /// No description provided for @backupDateDay.
  ///
  /// In es, this message translates to:
  /// **'{day} · {time}'**
  String backupDateDay(Object day, Object time);

  /// No description provided for @themeTitle.
  ///
  /// In es, this message translates to:
  /// **'Tema'**
  String get themeTitle;

  /// No description provided for @themeAppearance.
  ///
  /// In es, this message translates to:
  /// **'Apariencia'**
  String get themeAppearance;

  /// No description provided for @themeDark.
  ///
  /// In es, this message translates to:
  /// **'Oscuro'**
  String get themeDark;

  /// No description provided for @themeLight.
  ///
  /// In es, this message translates to:
  /// **'Claro'**
  String get themeLight;

  /// No description provided for @themeAccent.
  ///
  /// In es, this message translates to:
  /// **'Acento'**
  String get themeAccent;

  /// No description provided for @themeFollowSystem.
  ///
  /// In es, this message translates to:
  /// **'Seguir tema del sistema'**
  String get themeFollowSystem;

  /// No description provided for @themeSystem.
  ///
  /// In es, this message translates to:
  /// **'Sistema'**
  String get themeSystem;

  /// No description provided for @prsEmptyKicker.
  ///
  /// In es, this message translates to:
  /// **'Marcas personales'**
  String get prsEmptyKicker;

  /// No description provided for @prsEmptyTitle.
  ///
  /// In es, this message translates to:
  /// **'Récords'**
  String get prsEmptyTitle;

  /// No description provided for @prsEmptyHeadline.
  ///
  /// In es, this message translates to:
  /// **'Tu primer PR te espera'**
  String get prsEmptyHeadline;

  /// No description provided for @prsEmptyBody.
  ///
  /// In es, this message translates to:
  /// **'Registra series y aquí verás tus marcas.'**
  String get prsEmptyBody;

  /// No description provided for @prsActive.
  ///
  /// In es, this message translates to:
  /// **'{n} récords activos'**
  String prsActive(Object n);

  /// No description provided for @prsTitle.
  ///
  /// In es, this message translates to:
  /// **'Tus PRs'**
  String get prsTitle;

  /// No description provided for @todayLower.
  ///
  /// In es, this message translates to:
  /// **'hoy'**
  String get todayLower;

  /// No description provided for @prNew.
  ///
  /// In es, this message translates to:
  /// **'NUEVO'**
  String get prNew;

  /// No description provided for @bodyweightShort.
  ///
  /// In es, this message translates to:
  /// **'PC'**
  String get bodyweightShort;

  /// No description provided for @calendarTitle.
  ///
  /// In es, this message translates to:
  /// **'Calendario'**
  String get calendarTitle;

  /// No description provided for @calendarTrained.
  ///
  /// In es, this message translates to:
  /// **'Entreno'**
  String get calendarTrained;

  /// No description provided for @calendarRest.
  ///
  /// In es, this message translates to:
  /// **'Descanso'**
  String get calendarRest;

  /// No description provided for @calendarNone.
  ///
  /// In es, this message translates to:
  /// **'Sin registro'**
  String get calendarNone;

  /// No description provided for @calendarSessionsIn.
  ///
  /// In es, this message translates to:
  /// **'SESIONES {m}'**
  String calendarSessionsIn(Object m);

  /// No description provided for @calendarVsPrev.
  ///
  /// In es, this message translates to:
  /// **'{d} vs {m}'**
  String calendarVsPrev(Object d, Object m);

  /// No description provided for @currentStreak.
  ///
  /// In es, this message translates to:
  /// **'RACHA ACTUAL'**
  String get currentStreak;

  /// No description provided for @daysUnit.
  ///
  /// In es, this message translates to:
  /// **'días'**
  String get daysUnit;

  /// No description provided for @historyCount.
  ///
  /// In es, this message translates to:
  /// **'{n} sesiones'**
  String historyCount(Object n);

  /// No description provided for @historyTitle.
  ///
  /// In es, this message translates to:
  /// **'Historial'**
  String get historyTitle;

  /// No description provided for @freeWorkout.
  ///
  /// In es, this message translates to:
  /// **'Entreno libre'**
  String get freeWorkout;

  /// No description provided for @progressPrsTile.
  ///
  /// In es, this message translates to:
  /// **'Récords'**
  String get progressPrsTile;

  /// No description provided for @progressPrsHint.
  ///
  /// In es, this message translates to:
  /// **'{n} marcas personales'**
  String progressPrsHint(Object n);

  /// No description provided for @progressCalendarTile.
  ///
  /// In es, this message translates to:
  /// **'Calendario'**
  String get progressCalendarTile;

  /// No description provided for @progressCalendarHint.
  ///
  /// In es, this message translates to:
  /// **'{n} sesiones este mes'**
  String progressCalendarHint(Object n);

  /// No description provided for @progressHistoryTile.
  ///
  /// In es, this message translates to:
  /// **'Historial'**
  String get progressHistoryTile;

  /// No description provided for @progressHistoryHint.
  ///
  /// In es, this message translates to:
  /// **'{n} sesiones en total'**
  String progressHistoryHint(Object n);

  /// No description provided for @plansKicker.
  ///
  /// In es, this message translates to:
  /// **'Elige y listo · Progresión automática'**
  String get plansKicker;

  /// No description provided for @plansTitle.
  ///
  /// In es, this message translates to:
  /// **'Planes'**
  String get plansTitle;

  /// No description provided for @planActiveTag.
  ///
  /// In es, this message translates to:
  /// **'Activo'**
  String get planActiveTag;

  /// No description provided for @planTagPopular.
  ///
  /// In es, this message translates to:
  /// **'Popular'**
  String get planTagPopular;

  /// No description provided for @planMeta.
  ///
  /// In es, this message translates to:
  /// **'{days} días · +{kg} kg/semana'**
  String planMeta(Object days, Object kg);

  /// No description provided for @planWeeksDays.
  ///
  /// In es, this message translates to:
  /// **'{weeks} semanas · {days} días'**
  String planWeeksDays(Object weeks, Object days);

  /// No description provided for @planAutoProgression.
  ///
  /// In es, this message translates to:
  /// **'PROGRESIÓN AUTOMÁTICA'**
  String get planAutoProgression;

  /// No description provided for @planProgressionRule.
  ///
  /// In es, this message translates to:
  /// **'+{kg} kg si completas todas las reps.'**
  String planProgressionRule(Object kg);

  /// No description provided for @planDeloadRule.
  ///
  /// In es, this message translates to:
  /// **'Descarga en semana {weeks} ({pct} %).'**
  String planDeloadRule(Object weeks, Object pct);

  /// No description provided for @planProgressionOff.
  ///
  /// In es, this message translates to:
  /// **'Sin subidas: repites el peso cada semana.'**
  String get planProgressionOff;

  /// No description provided for @planTypicalWeek.
  ///
  /// In es, this message translates to:
  /// **'SEMANA TIPO'**
  String get planTypicalWeek;

  /// No description provided for @planLoadPerWeek.
  ///
  /// In es, this message translates to:
  /// **'CARGA POR SEMANA'**
  String get planLoadPerWeek;

  /// No description provided for @planStart.
  ///
  /// In es, this message translates to:
  /// **'EMPEZAR PLAN'**
  String get planStart;

  /// No description provided for @planSwitchTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Cambiar de plan?'**
  String get planSwitchTitle;

  /// No description provided for @planSwitchBody.
  ///
  /// In es, this message translates to:
  /// **'Dejarás {name}. Tus rutinas y sesiones se quedan.'**
  String planSwitchBody(Object name);

  /// No description provided for @planSwitchOk.
  ///
  /// In es, this message translates to:
  /// **'CAMBIAR'**
  String get planSwitchOk;

  /// No description provided for @planWeekOf.
  ///
  /// In es, this message translates to:
  /// **'Semana {week}/{total}'**
  String planWeekOf(Object week, Object total);

  /// No description provided for @planThisWeek.
  ///
  /// In es, this message translates to:
  /// **'ESTA SEMANA'**
  String get planThisWeek;

  /// No description provided for @planDeloadBadge.
  ///
  /// In es, this message translates to:
  /// **'DESCARGA'**
  String get planDeloadBadge;

  /// No description provided for @planBumpedTitle.
  ///
  /// In es, this message translates to:
  /// **'Subimos +{kg} kg: completaste'**
  String planBumpedTitle(Object kg);

  /// No description provided for @planBumpedBody.
  ///
  /// In es, this message translates to:
  /// **'todas las series la semana pasada.'**
  String get planBumpedBody;

  /// No description provided for @planKeptTitle.
  ///
  /// In es, this message translates to:
  /// **'Mantenemos el peso:'**
  String get planKeptTitle;

  /// No description provided for @planKeptBody.
  ///
  /// In es, this message translates to:
  /// **'completa todas las reps y subimos.'**
  String get planKeptBody;

  /// No description provided for @planFirstTitle.
  ///
  /// In es, this message translates to:
  /// **'Semana 1: encuentra tu peso.'**
  String get planFirstTitle;

  /// No description provided for @planFirstBody.
  ///
  /// In es, this message translates to:
  /// **'Si completas todas las reps, subimos solos.'**
  String get planFirstBody;

  /// No description provided for @planDeloadTitle.
  ///
  /// In es, this message translates to:
  /// **'Semana de descarga (−10 %):'**
  String get planDeloadTitle;

  /// No description provided for @planDeloadBody.
  ///
  /// In es, this message translates to:
  /// **'recupera y vuelve más fuerte.'**
  String get planDeloadBody;

  /// No description provided for @planStartDay.
  ///
  /// In es, this message translates to:
  /// **'EMPEZAR {day}'**
  String planStartDay(Object day);

  /// No description provided for @planAllDone.
  ///
  /// In es, this message translates to:
  /// **'SEMANA COMPLETA'**
  String get planAllDone;

  /// No description provided for @planAbandon.
  ///
  /// In es, this message translates to:
  /// **'Abandonar plan'**
  String get planAbandon;

  /// No description provided for @planAbandoned.
  ///
  /// In es, this message translates to:
  /// **'Plan abandonado'**
  String get planAbandoned;

  /// No description provided for @planEditTitle.
  ///
  /// In es, this message translates to:
  /// **'PROGRESIÓN'**
  String get planEditTitle;

  /// No description provided for @planIncrement.
  ///
  /// In es, this message translates to:
  /// **'Subida por semana'**
  String get planIncrement;

  /// No description provided for @planDeloadPct.
  ///
  /// In es, this message translates to:
  /// **'Descarga'**
  String get planDeloadPct;

  /// No description provided for @planEditHint.
  ///
  /// In es, this message translates to:
  /// **'Se aplica al cerrar cada semana. Nada es obligatorio.'**
  String get planEditHint;

  /// No description provided for @plansTileTitle.
  ///
  /// In es, this message translates to:
  /// **'Planes'**
  String get plansTileTitle;

  /// No description provided for @plansTileHint.
  ///
  /// In es, this message translates to:
  /// **'Programas que suben el peso por ti'**
  String get plansTileHint;

  /// No description provided for @planActiveTileHint.
  ///
  /// In es, this message translates to:
  /// **'{name} · semana {week}/{total}'**
  String planActiveTileHint(Object name, Object week, Object total);

  /// No description provided for @planFinished.
  ///
  /// In es, this message translates to:
  /// **'¡Plan terminado!'**
  String get planFinished;

  /// No description provided for @and.
  ///
  /// In es, this message translates to:
  /// **' y '**
  String get and;

  /// No description provided for @toolsKicker.
  ///
  /// In es, this message translates to:
  /// **'Calcula sin salir del entreno'**
  String get toolsKicker;

  /// No description provided for @toolsTitle.
  ///
  /// In es, this message translates to:
  /// **'Herramientas'**
  String get toolsTitle;

  /// No description provided for @toolOneRm.
  ///
  /// In es, this message translates to:
  /// **'1RM'**
  String get toolOneRm;

  /// No description provided for @toolOneRmHint.
  ///
  /// In es, this message translates to:
  /// **'Estima tu máximo'**
  String get toolOneRmHint;

  /// No description provided for @toolPlates.
  ///
  /// In es, this message translates to:
  /// **'Discos'**
  String get toolPlates;

  /// No description provided for @toolPlatesHint.
  ///
  /// In es, this message translates to:
  /// **'Qué poner en la barra'**
  String get toolPlatesHint;

  /// No description provided for @toolWarmup.
  ///
  /// In es, this message translates to:
  /// **'Calentamiento'**
  String get toolWarmup;

  /// No description provided for @toolWarmupHint.
  ///
  /// In es, this message translates to:
  /// **'Series de aproximación'**
  String get toolWarmupHint;

  /// No description provided for @toolRest.
  ///
  /// In es, this message translates to:
  /// **'Descanso'**
  String get toolRest;

  /// No description provided for @toolRestHint.
  ///
  /// In es, this message translates to:
  /// **'Temporizador libre'**
  String get toolRestHint;

  /// No description provided for @toolsLast.
  ///
  /// In es, this message translates to:
  /// **'ÚLTIMO CÁLCULO'**
  String get toolsLast;

  /// No description provided for @toolsLastOneRm.
  ///
  /// In es, this message translates to:
  /// **'{sets} → 1RM {kg} kg'**
  String toolsLastOneRm(Object sets, Object kg);

  /// No description provided for @oneRmTitle.
  ///
  /// In es, this message translates to:
  /// **'Calculadora 1RM'**
  String get oneRmTitle;

  /// No description provided for @oneRmEstimated.
  ///
  /// In es, this message translates to:
  /// **'1RM ESTIMADO'**
  String get oneRmEstimated;

  /// No description provided for @oneRmEpley.
  ///
  /// In es, this message translates to:
  /// **'Epley'**
  String get oneRmEpley;

  /// No description provided for @oneRmBrzycki.
  ///
  /// In es, this message translates to:
  /// **'Brzycki'**
  String get oneRmBrzycki;

  /// No description provided for @oneRmPercents.
  ///
  /// In es, this message translates to:
  /// **'PORCENTAJES'**
  String get oneRmPercents;

  /// No description provided for @oneRmReps.
  ///
  /// In es, this message translates to:
  /// **'{min, plural, =1{1 rep} other{{min} reps}}'**
  String oneRmReps(num min);

  /// No description provided for @oneRmRepsRange.
  ///
  /// In es, this message translates to:
  /// **'{min}–{max} reps'**
  String oneRmRepsRange(Object min, Object max);

  /// No description provided for @oneRmUse.
  ///
  /// In es, this message translates to:
  /// **'USAR EN MI RUTINA'**
  String get oneRmUse;

  /// No description provided for @oneRmUseTitle.
  ///
  /// In es, this message translates to:
  /// **'¿EN QUÉ EJERCICIO?'**
  String get oneRmUseTitle;

  /// No description provided for @oneRmUseEmpty.
  ///
  /// In es, this message translates to:
  /// **'Aún no tienes rutinas con ejercicios.'**
  String get oneRmUseEmpty;

  /// No description provided for @oneRmUsed.
  ///
  /// In es, this message translates to:
  /// **'{name}: {kg} kg'**
  String oneRmUsed(Object name, Object kg);

  /// No description provided for @kgUnit.
  ///
  /// In es, this message translates to:
  /// **'kg'**
  String get kgUnit;

  /// No description provided for @repsUnit.
  ///
  /// In es, this message translates to:
  /// **'reps'**
  String get repsUnit;

  /// No description provided for @platesTitle.
  ///
  /// In es, this message translates to:
  /// **'Calculadora de discos'**
  String get platesTitle;

  /// No description provided for @platesBar.
  ///
  /// In es, this message translates to:
  /// **'BARRA'**
  String get platesBar;

  /// No description provided for @platesPerSide.
  ///
  /// In es, this message translates to:
  /// **'POR LADO'**
  String get platesPerSide;

  /// No description provided for @platesQuick.
  ///
  /// In es, this message translates to:
  /// **'RÁPIDO'**
  String get platesQuick;

  /// No description provided for @platesAvailable.
  ///
  /// In es, this message translates to:
  /// **'Discos disponibles: {list}'**
  String platesAvailable(Object list);

  /// No description provided for @platesOnlyBar.
  ///
  /// In es, this message translates to:
  /// **'Solo la barra'**
  String get platesOnlyBar;

  /// No description provided for @platesNotExact.
  ///
  /// In es, this message translates to:
  /// **'Con tus discos: {kg} kg'**
  String platesNotExact(Object kg);

  /// No description provided for @platesEditTitle.
  ///
  /// In es, this message translates to:
  /// **'MIS DISCOS'**
  String get platesEditTitle;

  /// No description provided for @platesEditHint.
  ///
  /// In es, this message translates to:
  /// **'Toca para quitar o poner. Número = discos por lado.'**
  String get platesEditHint;

  /// No description provided for @platesTarget.
  ///
  /// In es, this message translates to:
  /// **'Peso total'**
  String get platesTarget;

  /// No description provided for @warmupTitle.
  ///
  /// In es, this message translates to:
  /// **'Calentamiento'**
  String get warmupTitle;

  /// No description provided for @warmupTarget.
  ///
  /// In es, this message translates to:
  /// **'OBJETIVO'**
  String get warmupTarget;

  /// No description provided for @warmupWork.
  ///
  /// In es, this message translates to:
  /// **'TRABAJO'**
  String get warmupWork;

  /// No description provided for @warmupSets.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 serie} other{{count} series}}'**
  String warmupSets(num count);

  /// No description provided for @warmupScheme.
  ///
  /// In es, this message translates to:
  /// **'ESQUEMA'**
  String get warmupScheme;

  /// No description provided for @warmupShort.
  ///
  /// In es, this message translates to:
  /// **'Corto'**
  String get warmupShort;

  /// No description provided for @warmupStandard.
  ///
  /// In es, this message translates to:
  /// **'Estándar'**
  String get warmupStandard;

  /// No description provided for @warmupLong.
  ///
  /// In es, this message translates to:
  /// **'Largo'**
  String get warmupLong;

  /// No description provided for @warmupAdd.
  ///
  /// In es, this message translates to:
  /// **'AÑADIR AL ENTRENO'**
  String get warmupAdd;

  /// No description provided for @warmupAdded.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 serie de calentamiento añadida} other{{count} series de calentamiento añadidas}}'**
  String warmupAdded(num count);

  /// No description provided for @warmupNoSession.
  ///
  /// In es, this message translates to:
  /// **'Empieza un entreno para añadirlas.'**
  String get warmupNoSession;

  /// No description provided for @warmupBarLetter.
  ///
  /// In es, this message translates to:
  /// **'B'**
  String get warmupBarLetter;

  /// No description provided for @restToolTitle.
  ///
  /// In es, this message translates to:
  /// **'Descanso'**
  String get restToolTitle;

  /// No description provided for @restToolStart.
  ///
  /// In es, this message translates to:
  /// **'EMPEZAR'**
  String get restToolStart;

  /// No description provided for @restToolPause.
  ///
  /// In es, this message translates to:
  /// **'PAUSAR'**
  String get restToolPause;

  /// No description provided for @restToolResume.
  ///
  /// In es, this message translates to:
  /// **'SEGUIR'**
  String get restToolResume;

  /// No description provided for @restToolReset.
  ///
  /// In es, this message translates to:
  /// **'Reiniciar'**
  String get restToolReset;

  /// No description provided for @restToolDone.
  ///
  /// In es, this message translates to:
  /// **'¡A por la siguiente!'**
  String get restToolDone;

  /// No description provided for @tools.
  ///
  /// In es, this message translates to:
  /// **'Herramientas'**
  String get tools;

  /// No description provided for @minus15.
  ///
  /// In es, this message translates to:
  /// **'−15 s'**
  String get minus15;

  /// No description provided for @plus15.
  ///
  /// In es, this message translates to:
  /// **'+15 s'**
  String get plus15;

  /// No description provided for @gymMode.
  ///
  /// In es, this message translates to:
  /// **'Modo gimnasio'**
  String get gymMode;

  /// No description provided for @gymTitle.
  ///
  /// In es, this message translates to:
  /// **'MODO GIMNASIO'**
  String get gymTitle;

  /// No description provided for @gymSetOf.
  ///
  /// In es, this message translates to:
  /// **'SERIE {n} DE {total}'**
  String gymSetOf(Object n, Object total);

  /// No description provided for @gymDone.
  ///
  /// In es, this message translates to:
  /// **'HECHO'**
  String get gymDone;

  /// No description provided for @gymNext.
  ///
  /// In es, this message translates to:
  /// **'SIGUIENTE'**
  String get gymNext;

  /// No description provided for @gymNextLine.
  ///
  /// In es, this message translates to:
  /// **'{name} · {sets} × {reps}'**
  String gymNextLine(Object name, Object sets, Object reps);

  /// No description provided for @gymFinish.
  ///
  /// In es, this message translates to:
  /// **'TERMINAR'**
  String get gymFinish;

  /// No description provided for @gymPrev.
  ///
  /// In es, this message translates to:
  /// **'Anterior: {list}'**
  String gymPrev(Object list);

  /// No description provided for @gymPlatesLine.
  ///
  /// In es, this message translates to:
  /// **'{list} por lado'**
  String gymPlatesLine(Object list);

  /// No description provided for @gymSee.
  ///
  /// In es, this message translates to:
  /// **'Ver'**
  String get gymSee;

  /// No description provided for @gymRightHand.
  ///
  /// In es, this message translates to:
  /// **'Mano derecha'**
  String get gymRightHand;

  /// No description provided for @gymLeftHand.
  ///
  /// In es, this message translates to:
  /// **'Mano izquierda'**
  String get gymLeftHand;

  /// No description provided for @gymHand.
  ///
  /// In es, this message translates to:
  /// **'MANO'**
  String get gymHand;

  /// No description provided for @gymLeft.
  ///
  /// In es, this message translates to:
  /// **'Izquierda'**
  String get gymLeft;

  /// No description provided for @gymRight.
  ///
  /// In es, this message translates to:
  /// **'Derecha'**
  String get gymRight;

  /// No description provided for @gymScreenOn.
  ///
  /// In es, this message translates to:
  /// **'Pantalla siempre encendida'**
  String get gymScreenOn;

  /// No description provided for @gymScreenOnHint.
  ///
  /// In es, this message translates to:
  /// **'Solo en modo gimnasio'**
  String get gymScreenOnHint;

  /// No description provided for @gymVibration.
  ///
  /// In es, this message translates to:
  /// **'Vibración'**
  String get gymVibration;

  /// No description provided for @gymVibrationHint.
  ///
  /// In es, this message translates to:
  /// **'Al terminar serie y descanso'**
  String get gymVibrationHint;

  /// No description provided for @gymSound.
  ///
  /// In es, this message translates to:
  /// **'Sonido'**
  String get gymSound;

  /// No description provided for @gymSoundHint.
  ///
  /// In es, this message translates to:
  /// **'Pitido 3-2-1 al final'**
  String get gymSoundHint;

  /// No description provided for @gymAutoLock.
  ///
  /// In es, this message translates to:
  /// **'Bloqueo automático'**
  String get gymAutoLock;

  /// No description provided for @gymAutoLockHint.
  ///
  /// In es, this message translates to:
  /// **'Tras marcar HECHO'**
  String get gymAutoLockHint;

  /// No description provided for @gymReady.
  ///
  /// In es, this message translates to:
  /// **'LISTO'**
  String get gymReady;

  /// No description provided for @gymRestKicker.
  ///
  /// In es, this message translates to:
  /// **'{name} · SERIE {n} HECHA'**
  String gymRestKicker(Object name, Object n);

  /// No description provided for @gymRestOf.
  ///
  /// In es, this message translates to:
  /// **'DE {clock}'**
  String gymRestOf(Object clock);

  /// No description provided for @gymSkip.
  ///
  /// In es, this message translates to:
  /// **'SALTAR'**
  String get gymSkip;

  /// No description provided for @gymRestNext.
  ///
  /// In es, this message translates to:
  /// **'SIGUIENTE · {label}'**
  String gymRestNext(Object label);

  /// No description provided for @gymRestNextSet.
  ///
  /// In es, this message translates to:
  /// **'SERIE {n} · {kg} × {reps}'**
  String gymRestNextSet(Object n, Object kg, Object reps);

  /// No description provided for @gymLocked.
  ///
  /// In es, this message translates to:
  /// **'PANTALLA BLOQUEADA'**
  String get gymLocked;

  /// No description provided for @gymLockHint.
  ///
  /// In es, this message translates to:
  /// **'Mantén pulsado 1 s para desbloquear'**
  String get gymLockHint;

  /// No description provided for @gymLockPocket.
  ///
  /// In es, this message translates to:
  /// **'Los toques del bolsillo no cuentan series.'**
  String get gymLockPocket;

  /// No description provided for @gymLock.
  ///
  /// In es, this message translates to:
  /// **'Bloquear pantalla'**
  String get gymLock;

  /// No description provided for @gymSettings.
  ///
  /// In es, this message translates to:
  /// **'Ajustes del modo'**
  String get gymSettings;

  /// No description provided for @gymPlatesTitle.
  ///
  /// In es, this message translates to:
  /// **'DISCOS'**
  String get gymPlatesTitle;

  /// No description provided for @gymPlatesMeta.
  ///
  /// In es, this message translates to:
  /// **'{kg} KG · BARRA {bar}'**
  String gymPlatesMeta(Object kg, Object bar);

  /// No description provided for @gymPlatesFoot.
  ///
  /// In es, this message translates to:
  /// **'Por lado · toca fuera para cerrar'**
  String get gymPlatesFoot;

  /// No description provided for @gymAllDone.
  ///
  /// In es, this message translates to:
  /// **'¡ENTRENO COMPLETO!'**
  String get gymAllDone;

  /// No description provided for @gymBodyweight.
  ///
  /// In es, this message translates to:
  /// **'Peso corporal'**
  String get gymBodyweight;

  /// No description provided for @gymExit.
  ///
  /// In es, this message translates to:
  /// **'Salir del modo gimnasio'**
  String get gymExit;

  /// No description provided for @swapTitle.
  ///
  /// In es, this message translates to:
  /// **'CAMBIAR EJERCICIO'**
  String get swapTitle;

  /// No description provided for @swapSub.
  ///
  /// In es, this message translates to:
  /// **'Mismo músculo y equipo disponible'**
  String get swapSub;

  /// No description provided for @swapToday.
  ///
  /// In es, this message translates to:
  /// **'Solo hoy'**
  String get swapToday;

  /// No description provided for @swapAlways.
  ///
  /// In es, this message translates to:
  /// **'Siempre'**
  String get swapAlways;

  /// No description provided for @swapBest.
  ///
  /// In es, this message translates to:
  /// **'MEJOR'**
  String get swapBest;

  /// No description provided for @swapSearch.
  ///
  /// In es, this message translates to:
  /// **'Buscar otro ejercicio…'**
  String get swapSearch;

  /// No description provided for @swapFoot.
  ///
  /// In es, this message translates to:
  /// **'1 toque cambia. Peso sugerido según tu historial.'**
  String get swapFoot;

  /// No description provided for @swapEmpty.
  ///
  /// In es, this message translates to:
  /// **'No hay alternativas parecidas. Busca otro ejercicio.'**
  String get swapEmpty;

  /// No description provided for @swapDone.
  ///
  /// In es, this message translates to:
  /// **'Cambiado a {name}'**
  String swapDone(Object name);

  /// No description provided for @swapDoneAlways.
  ///
  /// In es, this message translates to:
  /// **'Cambiado a {name} también en la rutina'**
  String swapDoneAlways(Object name);

  /// No description provided for @swapTooltip.
  ///
  /// In es, this message translates to:
  /// **'Cambiar ejercicio'**
  String get swapTooltip;

  /// No description provided for @swappedFromTag.
  ///
  /// In es, this message translates to:
  /// **'EN LUGAR DE {name}'**
  String swappedFromTag(Object name);

  /// No description provided for @progTag.
  ///
  /// In es, this message translates to:
  /// **'PROGRESIÓN'**
  String get progTag;

  /// No description provided for @progAccept.
  ///
  /// In es, this message translates to:
  /// **'ACEPTAR'**
  String get progAccept;

  /// No description provided for @progIgnore.
  ///
  /// In es, this message translates to:
  /// **'IGNORAR'**
  String get progIgnore;

  /// No description provided for @progUp.
  ///
  /// In es, this message translates to:
  /// **'SUBE A {kg} KG'**
  String progUp(Object kg);

  /// No description provided for @progDown.
  ///
  /// In es, this message translates to:
  /// **'BAJA A {kg} KG'**
  String progDown(Object kg);

  /// No description provided for @progDid.
  ///
  /// In es, this message translates to:
  /// **'Hiciste {sets} × {reps} con {kg} kg'**
  String progDid(Object sets, Object reps, Object kg);

  /// No description provided for @progFailed.
  ///
  /// In es, this message translates to:
  /// **'2 sesiones sin completar las reps'**
  String get progFailed;

  /// No description provided for @progFoot.
  ///
  /// In es, this message translates to:
  /// **'Aceptar actualiza todas las series. Ignorar mantiene {kg} kg.'**
  String progFoot(Object kg);

  /// No description provided for @progDelta.
  ///
  /// In es, this message translates to:
  /// **'{d} kg'**
  String progDelta(Object d);

  /// No description provided for @progTitle.
  ///
  /// In es, this message translates to:
  /// **'Progresión automática'**
  String get progTitle;

  /// No description provided for @progSuggest.
  ///
  /// In es, this message translates to:
  /// **'Sugerir subidas'**
  String get progSuggest;

  /// No description provided for @progSuggestSub.
  ///
  /// In es, this message translates to:
  /// **'Activado por defecto'**
  String get progSuggestSub;

  /// No description provided for @progWhen.
  ///
  /// In es, this message translates to:
  /// **'CUÁNDO SUBIR'**
  String get progWhen;

  /// No description provided for @progAllReps.
  ///
  /// In es, this message translates to:
  /// **'Al completar todas las reps'**
  String get progAllReps;

  /// No description provided for @progRecommended.
  ///
  /// In es, this message translates to:
  /// **'Recomendado'**
  String get progRecommended;

  /// No description provided for @progRir2.
  ///
  /// In es, this message translates to:
  /// **'Con RIR 2 o más'**
  String get progRir2;

  /// No description provided for @progRir2Sub.
  ///
  /// In es, this message translates to:
  /// **'Si registras esfuerzo'**
  String get progRir2Sub;

  /// No description provided for @progHowMuch.
  ///
  /// In es, this message translates to:
  /// **'CUÁNTO SUBIR'**
  String get progHowMuch;

  /// No description provided for @progUpper.
  ///
  /// In es, this message translates to:
  /// **'Tren superior'**
  String get progUpper;

  /// No description provided for @progLower.
  ///
  /// In es, this message translates to:
  /// **'Tren inferior'**
  String get progLower;

  /// No description provided for @progDumbbell.
  ///
  /// In es, this message translates to:
  /// **'Mancuernas'**
  String get progDumbbell;

  /// No description provided for @progDeload.
  ///
  /// In es, this message translates to:
  /// **'Bajar 10% tras 2 fallos'**
  String get progDeload;

  /// No description provided for @progDeloadSub.
  ///
  /// In es, this message translates to:
  /// **'Si no completas las reps'**
  String get progDeloadSub;

  /// No description provided for @progNote.
  ///
  /// In es, this message translates to:
  /// **'Nada es obligatorio: cada sugerencia se puede ignorar.'**
  String get progNote;

  /// No description provided for @progAccepted.
  ///
  /// In es, this message translates to:
  /// **'Subida aceptada: {kg} kg'**
  String progAccepted(Object kg);

  /// No description provided for @musclesTitle.
  ///
  /// In es, this message translates to:
  /// **'Series por músculo'**
  String get musclesTitle;

  /// No description provided for @musclesThisWeek.
  ///
  /// In es, this message translates to:
  /// **'Esta semana'**
  String get musclesThisWeek;

  /// No description provided for @musclesLastWeek.
  ///
  /// In es, this message translates to:
  /// **'Semana pasada'**
  String get musclesLastWeek;

  /// No description provided for @musclesLegendHigh.
  ///
  /// In es, this message translates to:
  /// **'10+ series'**
  String get musclesLegendHigh;

  /// No description provided for @musclesLegendMid.
  ///
  /// In es, this message translates to:
  /// **'5–9'**
  String get musclesLegendMid;

  /// No description provided for @musclesLegendLow.
  ///
  /// In es, this message translates to:
  /// **'Menos de 5'**
  String get musclesLegendLow;

  /// No description provided for @musclesCardTitle.
  ///
  /// In es, this message translates to:
  /// **'SERIES POR MÚSCULO · SEMANA'**
  String get musclesCardTitle;

  /// No description provided for @musclesLow.
  ///
  /// In es, this message translates to:
  /// **'{muscle} bajo esta semana. Hoy suma {n} series.'**
  String musclesLow(Object muscle, Object n);

  /// No description provided for @musclesEmpty.
  ///
  /// In es, this message translates to:
  /// **'Aún no hay series esta semana. Entrena y verás tu mapa.'**
  String get musclesEmpty;

  /// No description provided for @musclesTile.
  ///
  /// In es, this message translates to:
  /// **'Series por músculo'**
  String get musclesTile;

  /// No description provided for @musclesTileHint.
  ///
  /// In es, this message translates to:
  /// **'{n} series esta semana'**
  String musclesTileHint(Object n);

  /// No description provided for @importTitle.
  ///
  /// In es, this message translates to:
  /// **'Importar historial'**
  String get importTitle;

  /// No description provided for @importHeadline.
  ///
  /// In es, this message translates to:
  /// **'Trae tus entrenos'**
  String get importHeadline;

  /// No description provided for @importLead.
  ///
  /// In es, this message translates to:
  /// **'Tus récords y progreso vienen contigo. Todo queda en este teléfono.'**
  String get importLead;

  /// No description provided for @importCsvExported.
  ///
  /// In es, this message translates to:
  /// **'Archivo CSV exportado'**
  String get importCsvExported;

  /// No description provided for @importOther.
  ///
  /// In es, this message translates to:
  /// **'Otro CSV'**
  String get importOther;

  /// No description provided for @importOtherSub.
  ///
  /// In es, this message translates to:
  /// **'Detectamos las columnas'**
  String get importOtherSub;

  /// No description provided for @importHowStrong.
  ///
  /// In es, this message translates to:
  /// **'Cómo exportar de Strong'**
  String get importHowStrong;

  /// No description provided for @importHowStrongPath.
  ///
  /// In es, this message translates to:
  /// **'Perfil > Ajustes > Exportar datos.'**
  String get importHowStrongPath;

  /// No description provided for @importHowHint.
  ///
  /// In es, this message translates to:
  /// **'Guarda el .csv y elígelo aquí.'**
  String get importHowHint;

  /// No description provided for @importHowHevy.
  ///
  /// In es, this message translates to:
  /// **'Cómo exportar de Hevy'**
  String get importHowHevy;

  /// No description provided for @importHowHevyPath.
  ///
  /// In es, this message translates to:
  /// **'Perfil > Ajustes > Exportar y respaldar.'**
  String get importHowHevyPath;

  /// No description provided for @importHowCsv.
  ///
  /// In es, this message translates to:
  /// **'Qué columnas necesitas'**
  String get importHowCsv;

  /// No description provided for @importHowCsvPath.
  ///
  /// In es, this message translates to:
  /// **'Fecha, Ejercicio, Peso y Reps.'**
  String get importHowCsvPath;

  /// No description provided for @importHowCsvHint.
  ///
  /// In es, this message translates to:
  /// **'RPE y tipo de serie son opcionales.'**
  String get importHowCsvHint;

  /// No description provided for @importPick.
  ///
  /// In es, this message translates to:
  /// **'Elegir archivo'**
  String get importPick;

  /// No description provided for @importBadFile.
  ///
  /// In es, this message translates to:
  /// **'No reconocemos ese archivo. Elige un .csv con fecha, ejercicio y reps.'**
  String get importBadFile;

  /// No description provided for @importFailed.
  ///
  /// In es, this message translates to:
  /// **'No se pudo importar. No se ha cambiado nada.'**
  String get importFailed;

  /// No description provided for @importPreviewTitle.
  ///
  /// In es, this message translates to:
  /// **'Vista previa'**
  String get importPreviewTitle;

  /// No description provided for @importDetected.
  ///
  /// In es, this message translates to:
  /// **'Detectado: {source} · {size}'**
  String importDetected(Object source, Object size);

  /// No description provided for @importWorkouts.
  ///
  /// In es, this message translates to:
  /// **'entrenos'**
  String get importWorkouts;

  /// No description provided for @importExercises.
  ///
  /// In es, this message translates to:
  /// **'ejercicios'**
  String get importExercises;

  /// No description provided for @importSince.
  ///
  /// In es, this message translates to:
  /// **'desde'**
  String get importSince;

  /// No description provided for @importColumns.
  ///
  /// In es, this message translates to:
  /// **'Columnas · auto'**
  String get importColumns;

  /// No description provided for @importColDate.
  ///
  /// In es, this message translates to:
  /// **'Fecha'**
  String get importColDate;

  /// No description provided for @importColExercise.
  ///
  /// In es, this message translates to:
  /// **'Ejercicio'**
  String get importColExercise;

  /// No description provided for @importColWeight.
  ///
  /// In es, this message translates to:
  /// **'Peso (kg)'**
  String get importColWeight;

  /// No description provided for @importColReps.
  ///
  /// In es, this message translates to:
  /// **'Reps'**
  String get importColReps;

  /// No description provided for @importColRpe.
  ///
  /// In es, this message translates to:
  /// **'RIR (convertido)'**
  String get importColRpe;

  /// No description provided for @importColType.
  ///
  /// In es, this message translates to:
  /// **'Tipo de serie'**
  String get importColType;

  /// No description provided for @importColWorkout.
  ///
  /// In es, this message translates to:
  /// **'Entreno'**
  String get importColWorkout;

  /// No description provided for @importColEnd.
  ///
  /// In es, this message translates to:
  /// **'Fin'**
  String get importColEnd;

  /// No description provided for @importExercisesLabel.
  ///
  /// In es, this message translates to:
  /// **'Ejercicios'**
  String get importExercisesLabel;

  /// No description provided for @importLinked.
  ///
  /// In es, this message translates to:
  /// **'{n} enlazados'**
  String importLinked(int n);

  /// No description provided for @importUnlinked.
  ///
  /// In es, this message translates to:
  /// **'{n} sin enlazar'**
  String importUnlinked(int n);

  /// No description provided for @importReview.
  ///
  /// In es, this message translates to:
  /// **'Revisar'**
  String get importReview;

  /// No description provided for @importUnlinkedHint.
  ///
  /// In es, this message translates to:
  /// **'Los sin enlazar se crean como ejercicios propios.'**
  String get importUnlinkedHint;

  /// No description provided for @importRun.
  ///
  /// In es, this message translates to:
  /// **'Importar {n} entrenos'**
  String importRun(int n);

  /// No description provided for @importDoneTitle.
  ///
  /// In es, this message translates to:
  /// **'Importado'**
  String get importDoneTitle;

  /// No description provided for @importDoneSub.
  ///
  /// In es, this message translates to:
  /// **'Tu historial ya está en SQWAT.'**
  String get importDoneSub;

  /// No description provided for @importRecords.
  ///
  /// In es, this message translates to:
  /// **'récords'**
  String get importRecords;

  /// No description provided for @importYears.
  ///
  /// In es, this message translates to:
  /// **'{n, plural, =1{1 año} other{{n} años}}'**
  String importYears(int n);

  /// No description provided for @importYearsLabel.
  ///
  /// In es, this message translates to:
  /// **'de datos'**
  String get importYearsLabel;

  /// No description provided for @importDoneNote.
  ///
  /// In es, this message translates to:
  /// **'Progresión y PR ya usan estos datos.'**
  String get importDoneNote;

  /// No description provided for @importSeeProgress.
  ///
  /// In es, this message translates to:
  /// **'Ver progreso'**
  String get importSeeProgress;

  /// No description provided for @importFinish.
  ///
  /// In es, this message translates to:
  /// **'Listo'**
  String get importFinish;

  /// No description provided for @backupImport.
  ///
  /// In es, this message translates to:
  /// **'Importar de Strong o Hevy'**
  String get backupImport;

  /// No description provided for @backupImportSub.
  ///
  /// In es, this message translates to:
  /// **'Trae tu historial desde un CSV'**
  String get backupImportSub;

  /// No description provided for @shareMinutes.
  ///
  /// In es, this message translates to:
  /// **'{n} MIN'**
  String shareMinutes(int n);

  /// No description provided for @shareTonnes.
  ///
  /// In es, this message translates to:
  /// **'{t} t'**
  String shareTonnes(Object t);

  /// No description provided for @shareSets.
  ///
  /// In es, this message translates to:
  /// **'{n} series'**
  String shareSets(int n);

  /// No description provided for @sharePrLine.
  ///
  /// In es, this message translates to:
  /// **'PR · {name} {kg} KG × {reps}'**
  String sharePrLine(Object name, Object kg, int reps);

  /// No description provided for @sharePrLineReps.
  ///
  /// In es, this message translates to:
  /// **'PR · {name} · {reps} REPS'**
  String sharePrLineReps(Object name, int reps);

  /// No description provided for @shareSessionDone.
  ///
  /// In es, this message translates to:
  /// **'SESIÓN COMPLETA'**
  String get shareSessionDone;

  /// No description provided for @shareDuration.
  ///
  /// In es, this message translates to:
  /// **'DURACIÓN'**
  String get shareDuration;

  /// No description provided for @shareVolume.
  ///
  /// In es, this message translates to:
  /// **'KILOS DEL ENTRENO'**
  String get shareVolume;

  /// No description provided for @shareSetsLabel.
  ///
  /// In es, this message translates to:
  /// **'SERIES'**
  String get shareSetsLabel;

  /// No description provided for @shareRecords.
  ///
  /// In es, this message translates to:
  /// **'RÉCORDS'**
  String get shareRecords;

  /// No description provided for @shareMinUnit.
  ///
  /// In es, this message translates to:
  /// **'MIN'**
  String get shareMinUnit;

  /// No description provided for @shareTonUnit.
  ///
  /// In es, this message translates to:
  /// **'T'**
  String get shareTonUnit;

  /// No description provided for @sharePrUnit.
  ///
  /// In es, this message translates to:
  /// **'PR'**
  String get sharePrUnit;

  /// No description provided for @shareReps.
  ///
  /// In es, this message translates to:
  /// **'{n} reps'**
  String shareReps(int n);

  /// No description provided for @shareTonnesCaps.
  ///
  /// In es, this message translates to:
  /// **'{t} T'**
  String shareTonnesCaps(Object t);

  /// No description provided for @shareSetsCaps.
  ///
  /// In es, this message translates to:
  /// **'{n} SERIES'**
  String shareSetsCaps(int n);

  /// No description provided for @shareNewPr.
  ///
  /// In es, this message translates to:
  /// **'NUEVO PR'**
  String get shareNewPr;

  /// No description provided for @shareAchievementUnlocked.
  ///
  /// In es, this message translates to:
  /// **'LOGRO DESBLOQUEADO'**
  String get shareAchievementUnlocked;

  /// No description provided for @shareStreakDays.
  ///
  /// In es, this message translates to:
  /// **'DÍAS DE RACHA'**
  String get shareStreakDays;

  /// No description provided for @shareStreakRecord.
  ///
  /// In es, this message translates to:
  /// **'Récord: {record} · Semana {week}'**
  String shareStreakRecord(int record, int week);

  /// No description provided for @shareWorkoutTitle.
  ///
  /// In es, this message translates to:
  /// **'Compartir entreno'**
  String get shareWorkoutTitle;

  /// No description provided for @shareOptionsTitle.
  ///
  /// In es, this message translates to:
  /// **'Opciones'**
  String get shareOptionsTitle;

  /// No description provided for @shareAchievementTitle.
  ///
  /// In es, this message translates to:
  /// **'Compartir logro'**
  String get shareAchievementTitle;

  /// No description provided for @shareStreakTitle.
  ///
  /// In es, this message translates to:
  /// **'Compartir racha'**
  String get shareStreakTitle;

  /// No description provided for @shareTplPoster.
  ///
  /// In es, this message translates to:
  /// **'Póster'**
  String get shareTplPoster;

  /// No description provided for @shareTplStats.
  ///
  /// In es, this message translates to:
  /// **'Datos'**
  String get shareTplStats;

  /// No description provided for @shareTplMinimal.
  ///
  /// In es, this message translates to:
  /// **'Mínimo'**
  String get shareTplMinimal;

  /// No description provided for @shareTplStreak.
  ///
  /// In es, this message translates to:
  /// **'Racha'**
  String get shareTplStreak;

  /// No description provided for @sharePost.
  ///
  /// In es, this message translates to:
  /// **'Post 4:5'**
  String get sharePost;

  /// No description provided for @shareStory.
  ///
  /// In es, this message translates to:
  /// **'Historia 9:16'**
  String get shareStory;

  /// No description provided for @shareOptionsCta.
  ///
  /// In es, this message translates to:
  /// **'OPCIONES'**
  String get shareOptionsCta;

  /// No description provided for @shareCta.
  ///
  /// In es, this message translates to:
  /// **'COMPARTIR'**
  String get shareCta;

  /// No description provided for @shareFooter.
  ///
  /// In es, this message translates to:
  /// **'1 toque: plantilla · 1 toque: compartir'**
  String get shareFooter;

  /// No description provided for @shareShowWeight.
  ///
  /// In es, this message translates to:
  /// **'Mostrar peso'**
  String get shareShowWeight;

  /// No description provided for @sharePrBadge.
  ///
  /// In es, this message translates to:
  /// **'Insignia de PR'**
  String get sharePrBadge;

  /// No description provided for @shareBgLabel.
  ///
  /// In es, this message translates to:
  /// **'FONDO'**
  String get shareBgLabel;

  /// No description provided for @shareBgVolt.
  ///
  /// In es, this message translates to:
  /// **'Volt'**
  String get shareBgVolt;

  /// No description provided for @shareBgInk.
  ///
  /// In es, this message translates to:
  /// **'Ink'**
  String get shareBgInk;

  /// No description provided for @shareTemplateLabel.
  ///
  /// In es, this message translates to:
  /// **'PLANTILLA'**
  String get shareTemplateLabel;

  /// No description provided for @shareSheetTitle.
  ///
  /// In es, this message translates to:
  /// **'COMPARTIR'**
  String get shareSheetTitle;

  /// No description provided for @shareToInstagram.
  ///
  /// In es, this message translates to:
  /// **'Instagram'**
  String get shareToInstagram;

  /// No description provided for @shareToStories.
  ///
  /// In es, this message translates to:
  /// **'Historias'**
  String get shareToStories;

  /// No description provided for @shareToWhatsapp.
  ///
  /// In es, this message translates to:
  /// **'WhatsApp'**
  String get shareToWhatsapp;

  /// No description provided for @shareToX.
  ///
  /// In es, this message translates to:
  /// **'X'**
  String get shareToX;

  /// No description provided for @shareToSave.
  ///
  /// In es, this message translates to:
  /// **'Guardar'**
  String get shareToSave;

  /// No description provided for @shareToMore.
  ///
  /// In es, this message translates to:
  /// **'Más'**
  String get shareToMore;

  /// No description provided for @shareFondoVolt.
  ///
  /// In es, this message translates to:
  /// **'Fondo Volt'**
  String get shareFondoVolt;

  /// No description provided for @shareFondoInk.
  ///
  /// In es, this message translates to:
  /// **'Fondo Ink'**
  String get shareFondoInk;

  /// No description provided for @shareAchievementNote.
  ///
  /// In es, this message translates to:
  /// **'Se genera al desbloquear. Sin editar nada.'**
  String get shareAchievementNote;

  /// No description provided for @shareAchievementCta.
  ///
  /// In es, this message translates to:
  /// **'COMPARTIR LOGRO'**
  String get shareAchievementCta;

  /// No description provided for @shareStreakCta.
  ///
  /// In es, this message translates to:
  /// **'COMPARTIR RACHA'**
  String get shareStreakCta;

  /// No description provided for @shareSaved.
  ///
  /// In es, this message translates to:
  /// **'Imagen guardada en tu galería'**
  String get shareSaved;

  /// No description provided for @shareNotInstalled.
  ///
  /// In es, this message translates to:
  /// **'{app} no está instalada. Prueba con Más.'**
  String shareNotInstalled(Object app);

  /// No description provided for @shareFailed.
  ///
  /// In es, this message translates to:
  /// **'No se pudo compartir. Prueba con Más.'**
  String get shareFailed;

  /// No description provided for @recoveryTitle.
  ///
  /// In es, this message translates to:
  /// **'Recuperación'**
  String get recoveryTitle;

  /// No description provided for @recoveryReady.
  ///
  /// In es, this message translates to:
  /// **'Listo'**
  String get recoveryReady;

  /// No description provided for @recoveryRecovering.
  ///
  /// In es, this message translates to:
  /// **'Recuperando'**
  String get recoveryRecovering;

  /// No description provided for @recoveryFatigued.
  ///
  /// In es, this message translates to:
  /// **'Fatigado'**
  String get recoveryFatigued;

  /// No description provided for @recoveryCheckin.
  ///
  /// In es, this message translates to:
  /// **'CHECK-IN · 1 TOQUE'**
  String get recoveryCheckin;

  /// No description provided for @recoverySleep.
  ///
  /// In es, this message translates to:
  /// **'SUEÑO'**
  String get recoverySleep;

  /// No description provided for @recoveryEnergy.
  ///
  /// In es, this message translates to:
  /// **'ENERGÍA'**
  String get recoveryEnergy;

  /// No description provided for @recoverySleepValue.
  ///
  /// In es, this message translates to:
  /// **'{h} h {m}'**
  String recoverySleepValue(int h, int m);

  /// No description provided for @recoverySleepHours.
  ///
  /// In es, this message translates to:
  /// **'{h} h'**
  String recoverySleepHours(int h);

  /// No description provided for @recoverySleepTap.
  ///
  /// In es, this message translates to:
  /// **'Toca'**
  String get recoverySleepTap;

  /// No description provided for @recoverySuggestKicker.
  ///
  /// In es, this message translates to:
  /// **'QUÉ ENTRENAR HOY'**
  String get recoverySuggestKicker;

  /// No description provided for @recoveryReadyOne.
  ///
  /// In es, this message translates to:
  /// **'{muscles} está listo'**
  String recoveryReadyOne(Object muscles);

  /// No description provided for @recoveryReadyMany.
  ///
  /// In es, this message translates to:
  /// **'{muscles} están listos'**
  String recoveryReadyMany(Object muscles);

  /// No description provided for @recoveryAnd.
  ///
  /// In es, this message translates to:
  /// **' y '**
  String get recoveryAnd;

  /// No description provided for @recoveryRestTitle.
  ///
  /// In es, this message translates to:
  /// **'DESCANSO ACTIVO'**
  String get recoveryRestTitle;

  /// No description provided for @recoveryRestBody.
  ///
  /// In es, this message translates to:
  /// **'Casi todo está recuperando. Movilidad o cardio suave.'**
  String get recoveryRestBody;

  /// No description provided for @recoveryWeekly.
  ///
  /// In es, this message translates to:
  /// **'CARGA SEMANAL'**
  String get recoveryWeekly;

  /// No description provided for @recoveryLoadLow.
  ///
  /// In es, this message translates to:
  /// **'BAJA'**
  String get recoveryLoadLow;

  /// No description provided for @recoveryLoadNormal.
  ///
  /// In es, this message translates to:
  /// **'NORMAL'**
  String get recoveryLoadNormal;

  /// No description provided for @recoveryLoadHigh.
  ///
  /// In es, this message translates to:
  /// **'ALTA'**
  String get recoveryLoadHigh;

  /// No description provided for @recoveryWeekLabel.
  ///
  /// In es, this message translates to:
  /// **'S{n}'**
  String recoveryWeekLabel(int n);

  /// No description provided for @recoveryDeloadTitle.
  ///
  /// In es, this message translates to:
  /// **'SEMANA DE DESCARGA'**
  String get recoveryDeloadTitle;

  /// No description provided for @recoveryDeloadBody.
  ///
  /// In es, this message translates to:
  /// **'Carga alta {n} semanas.\nPropuesta: −{pct}% series.'**
  String recoveryDeloadBody(int n, int pct);

  /// No description provided for @recoveryApply.
  ///
  /// In es, this message translates to:
  /// **'APLICAR'**
  String get recoveryApply;

  /// No description provided for @recoveryDeloadApplied.
  ///
  /// In es, this message translates to:
  /// **'Descarga aplicada: −{pct}% de series 7 días'**
  String recoveryDeloadApplied(int pct);

  /// No description provided for @recoveryNotice.
  ///
  /// In es, this message translates to:
  /// **'Orientativo: se calcula con tus series, sueño y energía. No es consejo médico; escucha a tu cuerpo.'**
  String get recoveryNotice;

  /// No description provided for @recoveryEmptyTitle.
  ///
  /// In es, this message translates to:
  /// **'{n, plural, =1{ENTRENA 1 VEZ} other{ENTRENA {n} VECES}}'**
  String recoveryEmptyTitle(int n);

  /// No description provided for @recoveryEmptyBody.
  ///
  /// In es, this message translates to:
  /// **'y verás qué músculos están listos.'**
  String get recoveryEmptyBody;

  /// No description provided for @recoveryEmptyKicker.
  ///
  /// In es, this message translates to:
  /// **'MIENTRAS TANTO · ¿CÓMO DORMISTE?'**
  String get recoveryEmptyKicker;

  /// No description provided for @recoveryStart.
  ///
  /// In es, this message translates to:
  /// **'Empezar {name}'**
  String recoveryStart(Object name);

  /// No description provided for @sleepTitle.
  ///
  /// In es, this message translates to:
  /// **'Sueño'**
  String get sleepTitle;

  /// No description provided for @sleepHowMuch.
  ///
  /// In es, this message translates to:
  /// **'¿CUÁNTO DORMISTE?'**
  String get sleepHowMuch;

  /// No description provided for @sleepHoursMax.
  ///
  /// In es, this message translates to:
  /// **'9 h+'**
  String get sleepHoursMax;

  /// No description provided for @sleepQuality.
  ///
  /// In es, this message translates to:
  /// **'CALIDAD'**
  String get sleepQuality;

  /// No description provided for @sleepQ1.
  ///
  /// In es, this message translates to:
  /// **'Mal'**
  String get sleepQ1;

  /// No description provided for @sleepQ2.
  ///
  /// In es, this message translates to:
  /// **'Regular'**
  String get sleepQ2;

  /// No description provided for @sleepQ3.
  ///
  /// In es, this message translates to:
  /// **'Bien'**
  String get sleepQ3;

  /// No description provided for @sleepQ4.
  ///
  /// In es, this message translates to:
  /// **'Genial'**
  String get sleepQ4;

  /// No description provided for @sleepBedWake.
  ///
  /// In es, this message translates to:
  /// **'ACOSTARSE · LEVANTARSE'**
  String get sleepBedWake;

  /// No description provided for @sleepPrefill.
  ///
  /// In es, this message translates to:
  /// **'Prellenado con tu media. Toca GUARDAR y listo.'**
  String get sleepPrefill;

  /// No description provided for @sleepSaved.
  ///
  /// In es, this message translates to:
  /// **'Sueño guardado: {value}'**
  String sleepSaved(Object value);

  /// No description provided for @energySaved.
  ///
  /// In es, this message translates to:
  /// **'Energía {n} de 5'**
  String energySaved(int n);

  /// No description provided for @energyLevel.
  ///
  /// In es, this message translates to:
  /// **'Energía {n}'**
  String energyLevel(int n);

  /// No description provided for @recoveryTile.
  ///
  /// In es, this message translates to:
  /// **'Recuperación'**
  String get recoveryTile;

  /// No description provided for @recoveryTileHint.
  ///
  /// In es, this message translates to:
  /// **'Qué entrenar hoy y tu sueño'**
  String get recoveryTileHint;

  /// No description provided for @restRecoveryPlan.
  ///
  /// In es, this message translates to:
  /// **'PLAN DE RECUPERACIÓN'**
  String get restRecoveryPlan;

  /// No description provided for @restSleepRow.
  ///
  /// In es, this message translates to:
  /// **'Sueño'**
  String get restSleepRow;

  /// No description provided for @restSleepEmpty.
  ///
  /// In es, this message translates to:
  /// **'Toca para registrar'**
  String get restSleepEmpty;

  /// No description provided for @restSeeRecovery.
  ///
  /// In es, this message translates to:
  /// **'VER RECUPERACIÓN'**
  String get restSeeRecovery;

  /// No description provided for @widgetMeta.
  ///
  /// In es, this message translates to:
  /// **'{n} ej · {min} min'**
  String widgetMeta(int n, int min);

  /// No description provided for @widgetVolume.
  ///
  /// In es, this message translates to:
  /// **'{t} t esta semana · {delta}'**
  String widgetVolume(Object t, Object delta);

  /// No description provided for @widgetActiveMeta.
  ///
  /// In es, this message translates to:
  /// **'{min} min · {sets} series'**
  String widgetActiveMeta(int min, int sets);

  /// No description provided for @widgetContinue.
  ///
  /// In es, this message translates to:
  /// **'CONTINUAR'**
  String get widgetContinue;

  /// No description provided for @prNotifKicker.
  ///
  /// In es, this message translates to:
  /// **'NUEVO PR'**
  String get prNotifKicker;

  /// No description provided for @prNotifView.
  ///
  /// In es, this message translates to:
  /// **'VER'**
  String get prNotifView;

  /// No description provided for @pfKicker.
  ///
  /// In es, this message translates to:
  /// **'Paso 1 de 4 · Todo opcional'**
  String get pfKicker;

  /// No description provided for @pfTitle.
  ///
  /// In es, this message translates to:
  /// **'Tu perfil|en 10 segundos'**
  String get pfTitle;

  /// No description provided for @pfBody.
  ///
  /// In es, this message translates to:
  /// **'Afinamos pesos sugeridos y tu IMC. Desliza.'**
  String get pfBody;

  /// No description provided for @pfGender.
  ///
  /// In es, this message translates to:
  /// **'Género'**
  String get pfGender;

  /// No description provided for @genderMale.
  ///
  /// In es, this message translates to:
  /// **'Hombre'**
  String get genderMale;

  /// No description provided for @genderFemale.
  ///
  /// In es, this message translates to:
  /// **'Mujer'**
  String get genderFemale;

  /// No description provided for @genderOther.
  ///
  /// In es, this message translates to:
  /// **'Otro'**
  String get genderOther;

  /// No description provided for @genderNone.
  ///
  /// In es, this message translates to:
  /// **'Prefiero no decir'**
  String get genderNone;

  /// No description provided for @pfAge.
  ///
  /// In es, this message translates to:
  /// **'Edad'**
  String get pfAge;

  /// No description provided for @pfHeight.
  ///
  /// In es, this message translates to:
  /// **'Altura'**
  String get pfHeight;

  /// No description provided for @pfWeight.
  ///
  /// In es, this message translates to:
  /// **'Peso'**
  String get pfWeight;

  /// No description provided for @pfYears.
  ///
  /// In es, this message translates to:
  /// **'años'**
  String get pfYears;

  /// No description provided for @pfYearsN.
  ///
  /// In es, this message translates to:
  /// **'{n} años'**
  String pfYearsN(int n);

  /// No description provided for @bmiTitle.
  ///
  /// In es, this message translates to:
  /// **'Tu IMC'**
  String get bmiTitle;

  /// No description provided for @bmiLow.
  ///
  /// In es, this message translates to:
  /// **'Bajo'**
  String get bmiLow;

  /// No description provided for @bmiNormal.
  ///
  /// In es, this message translates to:
  /// **'Normal'**
  String get bmiNormal;

  /// No description provided for @bmiOver.
  ///
  /// In es, this message translates to:
  /// **'Sobrepeso'**
  String get bmiOver;

  /// No description provided for @bmiObese.
  ///
  /// In es, this message translates to:
  /// **'Obesidad'**
  String get bmiObese;

  /// No description provided for @bmiBadgeLow.
  ///
  /// In es, this message translates to:
  /// **'Peso bajo'**
  String get bmiBadgeLow;

  /// No description provided for @bmiBadgeNormal.
  ///
  /// In es, this message translates to:
  /// **'Normal'**
  String get bmiBadgeNormal;

  /// No description provided for @bmiBadgeOverLight.
  ///
  /// In es, this message translates to:
  /// **'Sobrepeso leve'**
  String get bmiBadgeOverLight;

  /// No description provided for @bmiBadgeOver.
  ///
  /// In es, this message translates to:
  /// **'Sobrepeso'**
  String get bmiBadgeOver;

  /// No description provided for @bmiBadgeObese.
  ///
  /// In es, this message translates to:
  /// **'Obesidad'**
  String get bmiBadgeObese;

  /// No description provided for @bmiEmpty.
  ///
  /// In es, this message translates to:
  /// **'Desliza altura y peso para verlo.'**
  String get bmiEmpty;

  /// No description provided for @bmiNote.
  ///
  /// In es, this message translates to:
  /// **'El IMC es orientativo: no distingue músculo de grasa.'**
  String get bmiNote;

  /// No description provided for @bmiNote2.
  ///
  /// In es, this message translates to:
  /// **'Puedes cambiar todo en Ajustes › Perfil.'**
  String get bmiNote2;

  /// No description provided for @injKicker.
  ///
  /// In es, this message translates to:
  /// **'Paso 3 de 4'**
  String get injKicker;

  /// No description provided for @injTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Algo te|molesta?'**
  String get injTitle;

  /// No description provided for @injBody.
  ///
  /// In es, this message translates to:
  /// **'Toca las zonas. Adaptamos ejercicios y planes.'**
  String get injBody;

  /// No description provided for @injFront.
  ///
  /// In es, this message translates to:
  /// **'Frontal'**
  String get injFront;

  /// No description provided for @injBack.
  ///
  /// In es, this message translates to:
  /// **'Posterior'**
  String get injBack;

  /// No description provided for @injNone.
  ///
  /// In es, this message translates to:
  /// **'Ninguna'**
  String get injNone;

  /// No description provided for @injMore.
  ///
  /// In es, this message translates to:
  /// **'+{n}'**
  String injMore(int n);

  /// No description provided for @injWarn.
  ///
  /// In es, this message translates to:
  /// **'⚠ Orientativo. No reemplaza a un médico o fisio.'**
  String get injWarn;

  /// No description provided for @zone_cuello.
  ///
  /// In es, this message translates to:
  /// **'Cuello'**
  String get zone_cuello;

  /// No description provided for @zone_hombro.
  ///
  /// In es, this message translates to:
  /// **'Hombro'**
  String get zone_hombro;

  /// No description provided for @zone_codo.
  ///
  /// In es, this message translates to:
  /// **'Codo'**
  String get zone_codo;

  /// No description provided for @zone_muneca.
  ///
  /// In es, this message translates to:
  /// **'Muñeca'**
  String get zone_muneca;

  /// No description provided for @zone_cadera.
  ///
  /// In es, this message translates to:
  /// **'Cadera'**
  String get zone_cadera;

  /// No description provided for @zone_rodilla.
  ///
  /// In es, this message translates to:
  /// **'Rodilla'**
  String get zone_rodilla;

  /// No description provided for @zone_tobillo.
  ///
  /// In es, this message translates to:
  /// **'Tobillo'**
  String get zone_tobillo;

  /// No description provided for @zone_lumbar.
  ///
  /// In es, this message translates to:
  /// **'Espalda baja'**
  String get zone_lumbar;

  /// No description provided for @sideLeft.
  ///
  /// In es, this message translates to:
  /// **'{zone} izq.'**
  String sideLeft(Object zone);

  /// No description provided for @sideRight.
  ///
  /// In es, this message translates to:
  /// **'{zone} der.'**
  String sideRight(Object zone);

  /// No description provided for @sideLeftLong.
  ///
  /// In es, this message translates to:
  /// **'{zone} izquierda'**
  String sideLeftLong(Object zone);

  /// No description provided for @sideRightLong.
  ///
  /// In es, this message translates to:
  /// **'{zone} derecha'**
  String sideRightLong(Object zone);

  /// No description provided for @sevLeve.
  ///
  /// In es, this message translates to:
  /// **'Leve'**
  String get sevLeve;

  /// No description provided for @sevModerada.
  ///
  /// In es, this message translates to:
  /// **'Moderada'**
  String get sevModerada;

  /// No description provided for @sevFuerte.
  ///
  /// In es, this message translates to:
  /// **'Fuerte'**
  String get sevFuerte;

  /// No description provided for @sevLeveSub.
  ///
  /// In es, this message translates to:
  /// **'Entreno normal'**
  String get sevLeveSub;

  /// No description provided for @sevModeradaSub.
  ///
  /// In es, this message translates to:
  /// **'Evito cargas'**
  String get sevModeradaSub;

  /// No description provided for @sevFuerteSub.
  ///
  /// In es, this message translates to:
  /// **'Me duele ya'**
  String get sevFuerteSub;

  /// No description provided for @injAcute.
  ///
  /// In es, this message translates to:
  /// **'Aguda · reciente'**
  String get injAcute;

  /// No description provided for @injChronic.
  ///
  /// In es, this message translates to:
  /// **'Crónica · +6 sem'**
  String get injChronic;

  /// No description provided for @injAcuteShort.
  ///
  /// In es, this message translates to:
  /// **'aguda'**
  String get injAcuteShort;

  /// No description provided for @injChronicShort.
  ///
  /// In es, this message translates to:
  /// **'crónica'**
  String get injChronicShort;

  /// No description provided for @injSheetKicker.
  ///
  /// In es, this message translates to:
  /// **'Zona seleccionada'**
  String get injSheetKicker;

  /// No description provided for @injHowMuch.
  ///
  /// In es, this message translates to:
  /// **'¿Cuánto molesta?'**
  String get injHowMuch;

  /// No description provided for @injSince.
  ///
  /// In es, this message translates to:
  /// **'¿Desde cuándo?'**
  String get injSince;

  /// No description provided for @injSheetNote.
  ///
  /// In es, this message translates to:
  /// **'Marcaremos ejercicios que cargan la {zone} y te sugeriremos alternativas.'**
  String injSheetNote(Object zone);

  /// No description provided for @injRemove.
  ///
  /// In es, this message translates to:
  /// **'Quitar zona'**
  String get injRemove;

  /// No description provided for @injLoadBadge.
  ///
  /// In es, this message translates to:
  /// **'⚠ Carga tu {zone}'**
  String injLoadBadge(Object zone);

  /// No description provided for @injCardTitle.
  ///
  /// In es, this message translates to:
  /// **'Tienes {zone} marcada ({sev}, {since}).'**
  String injCardTitle(Object zone, Object sev, Object since);

  /// No description provided for @injCardBody.
  ///
  /// In es, this message translates to:
  /// **'Si duele, baja el rango o cambia el ejercicio.'**
  String get injCardBody;

  /// No description provided for @injSeeZone.
  ///
  /// In es, this message translates to:
  /// **'Ver mi zona ›'**
  String get injSeeZone;

  /// No description provided for @altTitle.
  ///
  /// In es, this message translates to:
  /// **'Alternativas sugeridas'**
  String get altTitle;

  /// No description provided for @altHint.
  ///
  /// In es, this message translates to:
  /// **'Menos carga en {zone}'**
  String altHint(Object zone);

  /// No description provided for @altIdeal.
  ///
  /// In es, this message translates to:
  /// **'Ideal'**
  String get altIdeal;

  /// No description provided for @altCare.
  ///
  /// In es, this message translates to:
  /// **'Con cuidado'**
  String get altCare;

  /// No description provided for @altNoLoad.
  ///
  /// In es, this message translates to:
  /// **'{muscle} · sin carga en {zone}'**
  String altNoLoad(Object muscle, Object zone);

  /// No description provided for @altSomeLoad.
  ///
  /// In es, this message translates to:
  /// **'{muscle} · carga moderada'**
  String altSomeLoad(Object muscle);

  /// No description provided for @plansForMy.
  ///
  /// In es, this message translates to:
  /// **'Para mi {zone}'**
  String plansForMy(Object zone);

  /// No description provided for @planAdaptedHero.
  ///
  /// In es, this message translates to:
  /// **'✓ Adaptado a tu {zone}'**
  String planAdaptedHero(Object zone);

  /// No description provided for @planTagAdapted.
  ///
  /// In es, this message translates to:
  /// **'Adaptado'**
  String get planTagAdapted;

  /// No description provided for @planTagLoads.
  ///
  /// In es, this message translates to:
  /// **'Carga {zone}'**
  String planTagLoads(Object zone);

  /// No description provided for @planTagChanges.
  ///
  /// In es, this message translates to:
  /// **'{n} cambios'**
  String planTagChanges(int n);

  /// No description provided for @planTagChange1.
  ///
  /// In es, this message translates to:
  /// **'1 cambio'**
  String get planTagChange1;

  /// No description provided for @planChangedLine.
  ///
  /// In es, this message translates to:
  /// **'{n} ejercicios cambiados por tu {zone}'**
  String planChangedLine(int n, Object zone);

  /// No description provided for @planNoneLoad.
  ///
  /// In es, this message translates to:
  /// **'Ningún ejercicio carga tu {zone}'**
  String planNoneLoad(Object zone);

  /// No description provided for @injSwapToast.
  ///
  /// In es, this message translates to:
  /// **'Cambiamos {from} por {to} por tu {zone}'**
  String injSwapToast(Object from, Object to, Object zone);

  /// No description provided for @secMyBody.
  ///
  /// In es, this message translates to:
  /// **'Mi cuerpo'**
  String get secMyBody;

  /// No description provided for @rowQuickProfile.
  ///
  /// In es, this message translates to:
  /// **'Perfil rápido'**
  String get rowQuickProfile;

  /// No description provided for @rowInjuries.
  ///
  /// In es, this message translates to:
  /// **'Lesiones y molestias'**
  String get rowInjuries;

  /// No description provided for @rowTutorial.
  ///
  /// In es, this message translates to:
  /// **'Ver tutorial'**
  String get rowTutorial;

  /// No description provided for @injuriesNoneValue.
  ///
  /// In es, this message translates to:
  /// **'Ninguna'**
  String get injuriesNoneValue;

  /// No description provided for @bodyPageTitle.
  ///
  /// In es, this message translates to:
  /// **'Perfil rápido'**
  String get bodyPageTitle;

  /// No description provided for @injPageTitle.
  ///
  /// In es, this message translates to:
  /// **'Lesiones y molestias'**
  String get injPageTitle;

  /// No description provided for @tut1Kicker.
  ///
  /// In es, this message translates to:
  /// **'Bienvenido'**
  String get tut1Kicker;

  /// No description provided for @tut1Title.
  ///
  /// In es, this message translates to:
  /// **'Baja hondo.|Sube fuerte.'**
  String get tut1Title;

  /// No description provided for @tut1Body.
  ///
  /// In es, this message translates to:
  /// **'Registra. Supera. Repite. Te explicamos lo básico en 30 segundos.'**
  String get tut1Body;

  /// No description provided for @tut2Kicker.
  ///
  /// In es, this message translates to:
  /// **'Pocos toques'**
  String get tut2Kicker;

  /// No description provided for @tut2Title.
  ///
  /// In es, this message translates to:
  /// **'Entrena|sin escribir'**
  String get tut2Title;

  /// No description provided for @tut2Body.
  ///
  /// In es, this message translates to:
  /// **'Toca SERIE HECHA y listo. Repetimos tus pesos de la última vez y el descanso arranca solo.'**
  String get tut2Body;

  /// No description provided for @tut2Art.
  ///
  /// In es, this message translates to:
  /// **'Serie hecha'**
  String get tut2Art;

  /// No description provided for @tut2Hint.
  ///
  /// In es, this message translates to:
  /// **'1 toque = 1 serie'**
  String get tut2Hint;

  /// No description provided for @tut3Kicker.
  ///
  /// In es, this message translates to:
  /// **'Kilos movidos'**
  String get tut3Kicker;

  /// No description provided for @tut3Title.
  ///
  /// In es, this message translates to:
  /// **'Todo lo que|levantaste'**
  String get tut3Title;

  /// No description provided for @tut3Body.
  ///
  /// In es, this message translates to:
  /// **'Antes «volumen semanal». Suma peso × reps de todas tus series.'**
  String get tut3Body;

  /// No description provided for @tut3Formula.
  ///
  /// In es, this message translates to:
  /// **'series × reps × peso'**
  String get tut3Formula;

  /// No description provided for @tut4Kicker.
  ///
  /// In es, this message translates to:
  /// **'1RM'**
  String get tut4Kicker;

  /// No description provided for @tut4Title.
  ///
  /// In es, this message translates to:
  /// **'Tu repetición|máxima'**
  String get tut4Title;

  /// No description provided for @tut4Body.
  ///
  /// In es, this message translates to:
  /// **'El peso que podrías levantar una sola vez. Lo estimamos sin que lo pruebes.'**
  String get tut4Body;

  /// No description provided for @tut4Use.
  ///
  /// In es, this message translates to:
  /// **'Úsalo para elegir pesos: 75 % ≈ 76 kg'**
  String get tut4Use;

  /// No description provided for @tut5Kicker.
  ///
  /// In es, this message translates to:
  /// **'Racha y recuperación'**
  String get tut5Kicker;

  /// No description provided for @tut5Title.
  ///
  /// In es, this message translates to:
  /// **'Constancia|y descanso'**
  String get tut5Title;

  /// No description provided for @tut5Body.
  ///
  /// In es, this message translates to:
  /// **'Tu racha cuenta semanas cumplidas. El mapa te dice qué músculos están listos.'**
  String get tut5Body;

  /// No description provided for @tutWeeks.
  ///
  /// In es, this message translates to:
  /// **'Semanas'**
  String get tutWeeks;

  /// No description provided for @tutStep.
  ///
  /// In es, this message translates to:
  /// **'{n}/{total} · {kicker}'**
  String tutStep(int n, int total, Object kicker);

  /// No description provided for @tutStart.
  ///
  /// In es, this message translates to:
  /// **'EMPEZAR'**
  String get tutStart;

  /// No description provided for @helpKicker.
  ///
  /// In es, this message translates to:
  /// **'Ayuda'**
  String get helpKicker;

  /// No description provided for @helpExample.
  ///
  /// In es, this message translates to:
  /// **'Ejemplo'**
  String get helpExample;

  /// No description provided for @helpOk.
  ///
  /// In es, this message translates to:
  /// **'ENTENDIDO'**
  String get helpOk;

  /// No description provided for @helpKgTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Qué son los kilos movidos?'**
  String get helpKgTitle;

  /// No description provided for @helpKgBody.
  ///
  /// In es, this message translates to:
  /// **'Todo lo que levantaste: peso × reps de cada serie, sumado. Antes lo llamábamos «volumen».'**
  String get helpKgBody;

  /// No description provided for @helpKgFrom.
  ///
  /// In es, this message translates to:
  /// **'3 × 10 × 50'**
  String get helpKgFrom;

  /// No description provided for @helpKgTo.
  ///
  /// In es, this message translates to:
  /// **'1.500 kg'**
  String get helpKgTo;

  /// No description provided for @helpKgFormula.
  ///
  /// In es, this message translates to:
  /// **'series × reps × peso · el calentamiento no cuenta'**
  String get helpKgFormula;

  /// No description provided for @helpKgWhy.
  ///
  /// In es, this message translates to:
  /// **'¿Para qué sirve? Para ver si esta semana moviste más o menos que la anterior.'**
  String get helpKgWhy;

  /// No description provided for @helpRmTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Qué es el 1RM?'**
  String get helpRmTitle;

  /// No description provided for @helpRmBody.
  ///
  /// In es, this message translates to:
  /// **'Tu repetición máxima: el peso más alto que podrías levantar una sola vez. No hace falta probarlo, lo estimamos.'**
  String get helpRmBody;

  /// No description provided for @helpRmFrom.
  ///
  /// In es, this message translates to:
  /// **'80 kg × 8'**
  String get helpRmFrom;

  /// No description provided for @helpRmTo.
  ///
  /// In es, this message translates to:
  /// **'≈101 kg'**
  String get helpRmTo;

  /// No description provided for @helpRmFormula.
  ///
  /// In es, this message translates to:
  /// **'Fórmula de Epley: peso × (1 + reps/30)'**
  String get helpRmFormula;

  /// No description provided for @helpRmWhy.
  ///
  /// In es, this message translates to:
  /// **'¿Para qué sirve? Para elegir pesos (p. ej. 75 %) y ver si progresas aunque cambies las reps.'**
  String get helpRmWhy;

  /// No description provided for @helpStreakTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Qué es la racha?'**
  String get helpStreakTitle;

  /// No description provided for @helpStreakBody.
  ///
  /// In es, this message translates to:
  /// **'Semanas seguidas cumpliendo tu meta de días. Un día flojo no la rompe: tienes comodines.'**
  String get helpStreakBody;

  /// No description provided for @helpStreakFrom.
  ///
  /// In es, this message translates to:
  /// **'4 de 4 días'**
  String get helpStreakFrom;

  /// No description provided for @helpStreakTo.
  ///
  /// In es, this message translates to:
  /// **'+1 sem.'**
  String get helpStreakTo;

  /// No description provided for @helpStreakFormula.
  ///
  /// In es, this message translates to:
  /// **'Tu meta son tus días por semana (Ajustes)'**
  String get helpStreakFormula;

  /// No description provided for @helpStreakWhy.
  ///
  /// In es, this message translates to:
  /// **'¿Para qué sirve? Para la constancia, que es lo que más te hace progresar.'**
  String get helpStreakWhy;

  /// No description provided for @helpRecTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Qué es la recuperación?'**
  String get helpRecTitle;

  /// No description provided for @helpRecBody.
  ///
  /// In es, this message translates to:
  /// **'Estimamos cuánto ha descansado cada músculo según tus series, los días y tu sueño.'**
  String get helpRecBody;

  /// No description provided for @helpRecFrom.
  ///
  /// In es, this message translates to:
  /// **'Pierna ayer'**
  String get helpRecFrom;

  /// No description provided for @helpRecTo.
  ///
  /// In es, this message translates to:
  /// **'48 h'**
  String get helpRecTo;

  /// No description provided for @helpRecFormula.
  ///
  /// In es, this message translates to:
  /// **'Rojo: cansado · Ámbar: casi · Volt: listo'**
  String get helpRecFormula;

  /// No description provided for @helpRecWhy.
  ///
  /// In es, this message translates to:
  /// **'¿Para qué sirve? Para elegir qué entrenar hoy sin adivinar.'**
  String get helpRecWhy;

  /// No description provided for @helpSemantic.
  ///
  /// In es, this message translates to:
  /// **'Ayuda: {term}'**
  String helpSemantic(Object term);

  /// No description provided for @tutLeg.
  ///
  /// In es, this message translates to:
  /// **'Pierna'**
  String get tutLeg;

  /// No description provided for @tutBack.
  ///
  /// In es, this message translates to:
  /// **'Espalda'**
  String get tutBack;

  /// No description provided for @tutChest.
  ///
  /// In es, this message translates to:
  /// **'Pecho'**
  String get tutChest;

  /// No description provided for @stKicker.
  ///
  /// In es, this message translates to:
  /// **'Compartir'**
  String get stKicker;

  /// No description provided for @stTitle.
  ///
  /// In es, this message translates to:
  /// **'Elige estilo'**
  String get stTitle;

  /// No description provided for @stTransparent.
  ///
  /// In es, this message translates to:
  /// **'▦ Transparente (PNG)'**
  String get stTransparent;

  /// No description provided for @stWithBg.
  ///
  /// In es, this message translates to:
  /// **'Con fondo'**
  String get stWithBg;

  /// No description provided for @stPreviewHint.
  ///
  /// In es, this message translates to:
  /// **'Vista previa sobre transparente'**
  String get stPreviewHint;

  /// No description provided for @stShowWeight.
  ///
  /// In es, this message translates to:
  /// **'Mostrar peso'**
  String get stShowWeight;

  /// No description provided for @stColor.
  ///
  /// In es, this message translates to:
  /// **'Color'**
  String get stColor;

  /// No description provided for @stColorVolt.
  ///
  /// In es, this message translates to:
  /// **'Volt'**
  String get stColorVolt;

  /// No description provided for @stColorBone.
  ///
  /// In es, this message translates to:
  /// **'Hueso'**
  String get stColorBone;

  /// No description provided for @stCta.
  ///
  /// In es, this message translates to:
  /// **'Compartir PNG'**
  String get stCta;

  /// No description provided for @stCtaBg.
  ///
  /// In es, this message translates to:
  /// **'Compartir imagen'**
  String get stCtaBg;

  /// No description provided for @stMore.
  ///
  /// In es, this message translates to:
  /// **'Más estilos'**
  String get stMore;

  /// No description provided for @stName_minimal.
  ///
  /// In es, this message translates to:
  /// **'Mínima'**
  String get stName_minimal;

  /// No description provided for @stName_heatmap.
  ///
  /// In es, this message translates to:
  /// **'Mapa de calor'**
  String get stName_heatmap;

  /// No description provided for @stName_bigStats.
  ///
  /// In es, this message translates to:
  /// **'Estadísticas'**
  String get stName_bigStats;

  /// No description provided for @stName_timeline.
  ///
  /// In es, this message translates to:
  /// **'Línea'**
  String get stName_timeline;

  /// No description provided for @stName_prCard.
  ///
  /// In es, this message translates to:
  /// **'Tarjeta PR'**
  String get stName_prCard;

  /// No description provided for @stName_weekCard.
  ///
  /// In es, this message translates to:
  /// **'Semanal'**
  String get stName_weekCard;

  /// No description provided for @stName_calendar.
  ///
  /// In es, this message translates to:
  /// **'Calendario'**
  String get stName_calendar;

  /// No description provided for @stName_pngStat.
  ///
  /// In es, this message translates to:
  /// **'Stat'**
  String get stName_pngStat;

  /// No description provided for @stName_pngMetrics.
  ///
  /// In es, this message translates to:
  /// **'Métricas'**
  String get stName_pngMetrics;

  /// No description provided for @stName_pngList.
  ///
  /// In es, this message translates to:
  /// **'Lista'**
  String get stName_pngList;

  /// No description provided for @stName_pngMuscles.
  ///
  /// In es, this message translates to:
  /// **'Músculos'**
  String get stName_pngMuscles;

  /// No description provided for @stName_pngStreak.
  ///
  /// In es, this message translates to:
  /// **'Racha'**
  String get stName_pngStreak;

  /// No description provided for @stName_pngAchievement.
  ///
  /// In es, this message translates to:
  /// **'Logro'**
  String get stName_pngAchievement;

  /// No description provided for @stName_pngPrSeal.
  ///
  /// In es, this message translates to:
  /// **'Sello PR'**
  String get stName_pngPrSeal;

  /// No description provided for @stName_pngWeek.
  ///
  /// In es, this message translates to:
  /// **'Semana'**
  String get stName_pngWeek;

  /// No description provided for @stCalInk.
  ///
  /// In es, this message translates to:
  /// **'Fondo Ink'**
  String get stCalInk;

  /// No description provided for @stCalVolt.
  ///
  /// In es, this message translates to:
  /// **'Fondo Volt'**
  String get stCalVolt;

  /// No description provided for @stSets.
  ///
  /// In es, this message translates to:
  /// **'Series'**
  String get stSets;

  /// No description provided for @stPrs.
  ///
  /// In es, this message translates to:
  /// **'PRs'**
  String get stPrs;

  /// No description provided for @stTime.
  ///
  /// In es, this message translates to:
  /// **'Tiempo'**
  String get stTime;

  /// No description provided for @stMuscleMap.
  ///
  /// In es, this message translates to:
  /// **'Mapa de músculos'**
  String get stMuscleMap;

  /// No description provided for @stSetLine.
  ///
  /// In es, this message translates to:
  /// **'Línea de series'**
  String get stSetLine;

  /// No description provided for @stNewPr.
  ///
  /// In es, this message translates to:
  /// **'Nuevo PR'**
  String get stNewPr;

  /// No description provided for @stPrMeta.
  ///
  /// In es, this message translates to:
  /// **'{reps} reps · 1RM estimado ≈ {kg} kg'**
  String stPrMeta(int reps, Object kg);

  /// No description provided for @stPrMetaNoKg.
  ///
  /// In es, this message translates to:
  /// **'{reps} reps · mejor serie del día'**
  String stPrMetaNoKg(int reps);

  /// No description provided for @stPrCount.
  ///
  /// In es, this message translates to:
  /// **'{n} PRs hoy'**
  String stPrCount(int n);

  /// No description provided for @stWeekN.
  ///
  /// In es, this message translates to:
  /// **'Semana {n}'**
  String stWeekN(int n);

  /// No description provided for @stMyWeek.
  ///
  /// In es, this message translates to:
  /// **'Mi semana'**
  String get stMyWeek;

  /// No description provided for @stKilosMoved.
  ///
  /// In es, this message translates to:
  /// **'Kilos movidos'**
  String get stKilosMoved;

  /// No description provided for @stSessions.
  ///
  /// In es, this message translates to:
  /// **'Entrenos'**
  String get stSessions;

  /// No description provided for @stStreakDays.
  ///
  /// In es, this message translates to:
  /// **'Días racha'**
  String get stStreakDays;

  /// No description provided for @stStreakBig1.
  ///
  /// In es, this message translates to:
  /// **'Días'**
  String get stStreakBig1;

  /// No description provided for @stStreakBig2.
  ///
  /// In es, this message translates to:
  /// **'De racha'**
  String get stStreakBig2;

  /// No description provided for @stThisWeek.
  ///
  /// In es, this message translates to:
  /// **'Kilos movidos · esta semana'**
  String get stThisWeek;

  /// No description provided for @stWorked.
  ///
  /// In es, this message translates to:
  /// **'Trabajado'**
  String get stWorked;

  /// No description provided for @stAchUnlocked.
  ///
  /// In es, this message translates to:
  /// **'Logro desbloqueado'**
  String get stAchUnlocked;

  /// No description provided for @stNoAch.
  ///
  /// In es, this message translates to:
  /// **'Sigue entrenando'**
  String get stNoAch;

  /// No description provided for @stPrSeal.
  ///
  /// In es, this message translates to:
  /// **'★ Nuevo PR ★'**
  String get stPrSeal;

  /// No description provided for @stKgOf.
  ///
  /// In es, this message translates to:
  /// **'kg · {exercise}'**
  String stKgOf(Object exercise);

  /// No description provided for @stRepsOf.
  ///
  /// In es, this message translates to:
  /// **'reps · {exercise}'**
  String stRepsOf(Object exercise);

  /// No description provided for @stOfGoal.
  ///
  /// In es, this message translates to:
  /// **'{done} / {goal} entrenos'**
  String stOfGoal(int done, int goal);

  /// No description provided for @stSlogan.
  ///
  /// In es, this message translates to:
  /// **'Baja hondo. Sube fuerte.'**
  String get stSlogan;

  /// No description provided for @stNoPr.
  ///
  /// In es, this message translates to:
  /// **'Sin PR hoy'**
  String get stNoPr;

  /// No description provided for @stSessionsWeek.
  ///
  /// In es, this message translates to:
  /// **'Entrenos esta semana'**
  String get stSessionsWeek;

  /// No description provided for @stSetsDone.
  ///
  /// In es, this message translates to:
  /// **'Series hechas'**
  String get stSetsDone;

  /// No description provided for @nPrKicker.
  ///
  /// In es, this message translates to:
  /// **'NUEVO PR'**
  String get nPrKicker;

  /// No description provided for @nShare.
  ///
  /// In es, this message translates to:
  /// **'COMPARTIR'**
  String get nShare;

  /// No description provided for @nView.
  ///
  /// In es, this message translates to:
  /// **'VER'**
  String get nView;

  /// No description provided for @nNext.
  ///
  /// In es, this message translates to:
  /// **'SIGUIENTE'**
  String get nNext;

  /// No description provided for @nOf.
  ///
  /// In es, this message translates to:
  /// **'DE {total}'**
  String nOf(Object total);

  /// No description provided for @nSub.
  ///
  /// In es, this message translates to:
  /// **'−15 S'**
  String get nSub;

  /// No description provided for @nAdd.
  ///
  /// In es, this message translates to:
  /// **'+15 S'**
  String get nAdd;

  /// No description provided for @nSubShort.
  ///
  /// In es, this message translates to:
  /// **'−15 s'**
  String get nSubShort;

  /// No description provided for @nAddShort.
  ///
  /// In es, this message translates to:
  /// **'+15 s'**
  String get nAddShort;

  /// No description provided for @nSkip.
  ///
  /// In es, this message translates to:
  /// **'SALTAR'**
  String get nSkip;

  /// No description provided for @nRestHeader.
  ///
  /// In es, this message translates to:
  /// **'Descanso'**
  String get nRestHeader;

  /// No description provided for @nChRest.
  ///
  /// In es, this message translates to:
  /// **'Descanso entre series'**
  String get nChRest;

  /// No description provided for @nChRestDesc.
  ///
  /// In es, this message translates to:
  /// **'Cuenta atrás visible también con el móvil bloqueado'**
  String get nChRestDesc;

  /// No description provided for @nChDone.
  ///
  /// In es, this message translates to:
  /// **'Fin del descanso'**
  String get nChDone;

  /// No description provided for @nChDoneDesc.
  ///
  /// In es, this message translates to:
  /// **'Aviso cuando toca la siguiente serie'**
  String get nChDoneDesc;

  /// No description provided for @nChRem.
  ///
  /// In es, this message translates to:
  /// **'Recordatorios'**
  String get nChRem;

  /// No description provided for @nChRemDesc.
  ///
  /// In es, this message translates to:
  /// **'Recordatorio de entreno, racha en riesgo y resumen semanal'**
  String get nChRemDesc;

  /// No description provided for @shareAchievementMotto.
  ///
  /// In es, this message translates to:
  /// **'Baja hondo. Sube fuerte.'**
  String get shareAchievementMotto;

  /// No description provided for @pfCompleteTitle.
  ///
  /// In es, this message translates to:
  /// **'COMPLETA TU PERFIL'**
  String get pfCompleteTitle;

  /// No description provided for @pfCompleteSub.
  ///
  /// In es, this message translates to:
  /// **'10 segundos · todo opcional · mejora tus pesos'**
  String get pfCompleteSub;

  /// No description provided for @pfCompleteCta.
  ///
  /// In es, this message translates to:
  /// **'EMPEZAR'**
  String get pfCompleteCta;

  /// No description provided for @secInjuries.
  ///
  /// In es, this message translates to:
  /// **'Lesiones y molestias'**
  String get secInjuries;

  /// No description provided for @injZonesN.
  ///
  /// In es, this message translates to:
  /// **'{n, plural, =1{1 zona marcada · orientativo} other{{n} zonas marcadas · orientativo}}'**
  String injZonesN(int n);

  /// No description provided for @injNoneTap.
  ///
  /// In es, this message translates to:
  /// **'Ninguna marcada · toca para añadir'**
  String get injNoneTap;

  /// No description provided for @recoveryEmptyBody2.
  ///
  /// In es, this message translates to:
  /// **'y aquí verás qué músculos\nestán listos para mañana.'**
  String get recoveryEmptyBody2;

  /// No description provided for @recLegendMid.
  ///
  /// In es, this message translates to:
  /// **'Medio'**
  String get recLegendMid;

  /// No description provided for @recLegendTired.
  ///
  /// In es, this message translates to:
  /// **'Cansado'**
  String get recLegendTired;

  /// No description provided for @recoverySleepAsk.
  ///
  /// In es, this message translates to:
  /// **'¿CÓMO DORMISTE?'**
  String get recoverySleepAsk;

  /// No description provided for @recoverySleepHint.
  ///
  /// In es, this message translates to:
  /// **'Toca una opción · 1 toque'**
  String get recoverySleepHint;

  /// No description provided for @recoveryStarterTitle.
  ///
  /// In es, this message translates to:
  /// **'CUERPO COMPLETO'**
  String get recoveryStarterTitle;

  /// No description provided for @recoveryStarterBody.
  ///
  /// In es, this message translates to:
  /// **'Sugerencia para empezar'**
  String get recoveryStarterBody;

  /// No description provided for @recoverySleepSetHours.
  ///
  /// In es, this message translates to:
  /// **'Horas'**
  String get recoverySleepSetHours;

  /// No description provided for @stName_f22Reloj.
  ///
  /// In es, this message translates to:
  /// **'Reloj'**
  String get stName_f22Reloj;

  /// No description provided for @stName_f22RelojBone.
  ///
  /// In es, this message translates to:
  /// **'Reloj Bone'**
  String get stName_f22RelojBone;

  /// No description provided for @stName_f22FraseBajaHondo.
  ///
  /// In es, this message translates to:
  /// **'Baja hondo'**
  String get stName_f22FraseBajaHondo;

  /// No description provided for @stName_f22FraseNoSeNegocia.
  ///
  /// In es, this message translates to:
  /// **'No se negocia'**
  String get stName_f22FraseNoSeNegocia;

  /// No description provided for @stName_f22FraseSinExcusas.
  ///
  /// In es, this message translates to:
  /// **'Sin excusas'**
  String get stName_f22FraseSinExcusas;

  /// No description provided for @stName_f22FraseConstancia.
  ///
  /// In es, this message translates to:
  /// **'Constancia'**
  String get stName_f22FraseConstancia;

  /// No description provided for @stName_f22FraseUnaSerie.
  ///
  /// In es, this message translates to:
  /// **'Una serie más'**
  String get stName_f22FraseUnaSerie;

  /// No description provided for @stName_f22FrasePrQueda.
  ///
  /// In es, this message translates to:
  /// **'El PR queda'**
  String get stName_f22FrasePrQueda;

  /// No description provided for @stName_f22FraseDropLow.
  ///
  /// In es, this message translates to:
  /// **'Drop low'**
  String get stName_f22FraseDropLow;

  /// No description provided for @stName_f22FraseTimeToLift.
  ///
  /// In es, this message translates to:
  /// **'Time to lift'**
  String get stName_f22FraseTimeToLift;

  /// No description provided for @stName_f22FraseNoDaysOff.
  ///
  /// In es, this message translates to:
  /// **'No days off'**
  String get stName_f22FraseNoDaysOff;

  /// No description provided for @stName_f22FrasePierna.
  ///
  /// In es, this message translates to:
  /// **'Pierna'**
  String get stName_f22FrasePierna;

  /// No description provided for @stName_f22DiaPierna.
  ///
  /// In es, this message translates to:
  /// **'Día de pierna'**
  String get stName_f22DiaPierna;

  /// No description provided for @stName_f22DiaPecho.
  ///
  /// In es, this message translates to:
  /// **'Día de pecho'**
  String get stName_f22DiaPecho;

  /// No description provided for @stName_f22DiaEspalda.
  ///
  /// In es, this message translates to:
  /// **'Día de espalda'**
  String get stName_f22DiaEspalda;

  /// No description provided for @stName_f22DiaHombro.
  ///
  /// In es, this message translates to:
  /// **'Día de hombro'**
  String get stName_f22DiaHombro;

  /// No description provided for @stName_f22DiaBrazo.
  ///
  /// In es, this message translates to:
  /// **'Día de brazo'**
  String get stName_f22DiaBrazo;

  /// No description provided for @stName_f22MunecoMetricas.
  ///
  /// In es, this message translates to:
  /// **'Muñeco'**
  String get stName_f22MunecoMetricas;

  /// No description provided for @stName_f22SelloConstancia.
  ///
  /// In es, this message translates to:
  /// **'Sello'**
  String get stName_f22SelloConstancia;

  /// No description provided for @stName_f22RachaCompacta.
  ///
  /// In es, this message translates to:
  /// **'Racha compacta'**
  String get stName_f22RachaCompacta;

  /// No description provided for @stName_f22PrGrande.
  ///
  /// In es, this message translates to:
  /// **'PR grande'**
  String get stName_f22PrGrande;

  /// No description provided for @stName_f22SemanaBarras.
  ///
  /// In es, this message translates to:
  /// **'Semana'**
  String get stName_f22SemanaBarras;

  /// No description provided for @stName_f22ListaEjercicios.
  ///
  /// In es, this message translates to:
  /// **'Lista'**
  String get stName_f22ListaEjercicios;

  /// No description provided for @stName_f22MinimalCentrado.
  ///
  /// In es, this message translates to:
  /// **'Minimal centrado'**
  String get stName_f22MinimalCentrado;

  /// No description provided for @equipCardio.
  ///
  /// In es, this message translates to:
  /// **'Cardio'**
  String get equipCardio;

  /// No description provided for @equipBand.
  ///
  /// In es, this message translates to:
  /// **'Banda elástica'**
  String get equipBand;

  /// No description provided for @sheetSuits.
  ///
  /// In es, this message translates to:
  /// **'A quién conviene'**
  String get sheetSuits;

  /// No description provided for @sheetAdjust.
  ///
  /// In es, this message translates to:
  /// **'Ajustes'**
  String get sheetAdjust;

  /// No description provided for @sheetCautions.
  ///
  /// In es, this message translates to:
  /// **'Precauciones por lesión'**
  String get sheetCautions;

  /// No description provided for @sheetVariants.
  ///
  /// In es, this message translates to:
  /// **'Variantes y progresiones'**
  String get sheetVariants;

  /// No description provided for @monthsLong.
  ///
  /// In es, this message translates to:
  /// **'Enero,Febrero,Marzo,Abril,Mayo,Junio,Julio,Agosto,Septiembre,Octubre,Noviembre,Diciembre'**
  String get monthsLong;

  /// No description provided for @achTitle_streak7.
  ///
  /// In es, this message translates to:
  /// **'RACHA 7'**
  String get achTitle_streak7;

  /// No description provided for @achDesc_streak7.
  ///
  /// In es, this message translates to:
  /// **'7 días sin soltarla.'**
  String get achDesc_streak7;

  /// No description provided for @achTitle_firstpr.
  ///
  /// In es, this message translates to:
  /// **'PRIMER PR'**
  String get achTitle_firstpr;

  /// No description provided for @achDesc_firstpr.
  ///
  /// In es, this message translates to:
  /// **'Tu primera marca personal.'**
  String get achDesc_firstpr;

  /// No description provided for @achTitle_vol10.
  ///
  /// In es, this message translates to:
  /// **'10 T'**
  String get achTitle_vol10;

  /// No description provided for @achDesc_vol10.
  ///
  /// In es, this message translates to:
  /// **'10 toneladas levantadas en total.'**
  String get achDesc_vol10;

  /// No description provided for @achTitle_early.
  ///
  /// In es, this message translates to:
  /// **'MADRUGADOR'**
  String get achTitle_early;

  /// No description provided for @achDesc_early.
  ///
  /// In es, this message translates to:
  /// **'Entrenaste antes de las 7:00.'**
  String get achDesc_early;

  /// No description provided for @achTitle_streak30.
  ///
  /// In es, this message translates to:
  /// **'RACHA 30'**
  String get achTitle_streak30;

  /// No description provided for @achDesc_streak30.
  ///
  /// In es, this message translates to:
  /// **'30 días sin soltarla. Bestia.'**
  String get achDesc_streak30;

  /// No description provided for @achTitle_club150.
  ///
  /// In es, this message translates to:
  /// **'CLUB 150'**
  String get achTitle_club150;

  /// No description provided for @achDesc_club150.
  ///
  /// In es, this message translates to:
  /// **'Un básico con 150 kg o más.'**
  String get achDesc_club150;

  /// No description provided for @achTitle_s100.
  ///
  /// In es, this message translates to:
  /// **'100 SESIONES'**
  String get achTitle_s100;

  /// No description provided for @achDesc_s100.
  ///
  /// In es, this message translates to:
  /// **'100 entrenos terminados.'**
  String get achDesc_s100;

  /// No description provided for @achTitle_double.
  ///
  /// In es, this message translates to:
  /// **'DOBLE DÍA'**
  String get achTitle_double;

  /// No description provided for @achDesc_double.
  ///
  /// In es, this message translates to:
  /// **'Dos entrenos el mismo día.'**
  String get achDesc_double;

  /// No description provided for @achTitle_constant.
  ///
  /// In es, this message translates to:
  /// **'CONSTANTE'**
  String get achTitle_constant;

  /// No description provided for @achDesc_constant.
  ///
  /// In es, this message translates to:
  /// **'4 semanas seguidas con 3 entrenos o más.'**
  String get achDesc_constant;

  /// No description provided for @achTitle_club100.
  ///
  /// In es, this message translates to:
  /// **'CLUB 100'**
  String get achTitle_club100;

  /// No description provided for @achDesc_club100.
  ///
  /// In es, this message translates to:
  /// **'Un básico con 100 kg o más.'**
  String get achDesc_club100;

  /// No description provided for @achTitle_first.
  ///
  /// In es, this message translates to:
  /// **'PRIMERA SESIÓN'**
  String get achTitle_first;

  /// No description provided for @achDesc_first.
  ///
  /// In es, this message translates to:
  /// **'Terminaste tu primer entreno.'**
  String get achDesc_first;

  /// No description provided for @achTitle_s10.
  ///
  /// In es, this message translates to:
  /// **'10 SESIONES'**
  String get achTitle_s10;

  /// No description provided for @achDesc_s10.
  ///
  /// In es, this message translates to:
  /// **'10 entrenos terminados.'**
  String get achDesc_s10;

  /// No description provided for @achTitle_s50.
  ///
  /// In es, this message translates to:
  /// **'50 SESIONES'**
  String get achTitle_s50;

  /// No description provided for @achDesc_s50.
  ///
  /// In es, this message translates to:
  /// **'50 entrenos terminados.'**
  String get achDesc_s50;

  /// No description provided for @achTitle_streak100.
  ///
  /// In es, this message translates to:
  /// **'RACHA 100'**
  String get achTitle_streak100;

  /// No description provided for @achDesc_streak100.
  ///
  /// In es, this message translates to:
  /// **'100 días de racha. Leyenda.'**
  String get achDesc_streak100;

  /// No description provided for @achTitle_s25.
  ///
  /// In es, this message translates to:
  /// **'25 SESIONES'**
  String get achTitle_s25;

  /// No description provided for @achDesc_s25.
  ///
  /// In es, this message translates to:
  /// **'25 entrenos terminados.'**
  String get achDesc_s25;

  /// No description provided for @achTitle_s250.
  ///
  /// In es, this message translates to:
  /// **'250 SESIONES'**
  String get achTitle_s250;

  /// No description provided for @achDesc_s250.
  ///
  /// In es, this message translates to:
  /// **'250 entrenos terminados.'**
  String get achDesc_s250;

  /// No description provided for @achTitle_streak14.
  ///
  /// In es, this message translates to:
  /// **'RACHA 14'**
  String get achTitle_streak14;

  /// No description provided for @achDesc_streak14.
  ///
  /// In es, this message translates to:
  /// **'Dos semanas sin fallar.'**
  String get achDesc_streak14;

  /// No description provided for @achTitle_streak60.
  ///
  /// In es, this message translates to:
  /// **'RACHA 60'**
  String get achTitle_streak60;

  /// No description provided for @achDesc_streak60.
  ///
  /// In es, this message translates to:
  /// **'60 días de racha.'**
  String get achDesc_streak60;

  /// No description provided for @achTitle_vol50.
  ///
  /// In es, this message translates to:
  /// **'50 T'**
  String get achTitle_vol50;

  /// No description provided for @achDesc_vol50.
  ///
  /// In es, this message translates to:
  /// **'50 toneladas levantadas en total.'**
  String get achDesc_vol50;

  /// No description provided for @achTitle_vol100.
  ///
  /// In es, this message translates to:
  /// **'100 T'**
  String get achTitle_vol100;

  /// No description provided for @achDesc_vol100.
  ///
  /// In es, this message translates to:
  /// **'100 toneladas levantadas en total.'**
  String get achDesc_vol100;

  /// No description provided for @achTitle_vol500.
  ///
  /// In es, this message translates to:
  /// **'500 T'**
  String get achTitle_vol500;

  /// No description provided for @achDesc_vol500.
  ///
  /// In es, this message translates to:
  /// **'500 toneladas levantadas en total.'**
  String get achDesc_vol500;

  /// No description provided for @achTitle_vol1000.
  ///
  /// In es, this message translates to:
  /// **'1000 T'**
  String get achTitle_vol1000;

  /// No description provided for @achDesc_vol1000.
  ///
  /// In es, this message translates to:
  /// **'Mil toneladas. Una montaña.'**
  String get achDesc_vol1000;

  /// No description provided for @achTitle_pr10.
  ///
  /// In es, this message translates to:
  /// **'10 RÉCORDS'**
  String get achTitle_pr10;

  /// No description provided for @achDesc_pr10.
  ///
  /// In es, this message translates to:
  /// **'10 marcas personales.'**
  String get achDesc_pr10;

  /// No description provided for @achTitle_pr25.
  ///
  /// In es, this message translates to:
  /// **'25 RÉCORDS'**
  String get achTitle_pr25;

  /// No description provided for @achDesc_pr25.
  ///
  /// In es, this message translates to:
  /// **'25 marcas personales.'**
  String get achDesc_pr25;

  /// No description provided for @achTitle_pr50.
  ///
  /// In es, this message translates to:
  /// **'50 RÉCORDS'**
  String get achTitle_pr50;

  /// No description provided for @achDesc_pr50.
  ///
  /// In es, this message translates to:
  /// **'50 marcas personales.'**
  String get achDesc_pr50;

  /// No description provided for @achTitle_club60.
  ///
  /// In es, this message translates to:
  /// **'CLUB 60'**
  String get achTitle_club60;

  /// No description provided for @achDesc_club60.
  ///
  /// In es, this message translates to:
  /// **'Un básico con 60 kg o más.'**
  String get achDesc_club60;

  /// No description provided for @achTitle_club200.
  ///
  /// In es, this message translates to:
  /// **'CLUB 200'**
  String get achTitle_club200;

  /// No description provided for @achDesc_club200.
  ///
  /// In es, this message translates to:
  /// **'Un básico con 200 kg o más.'**
  String get achDesc_club200;

  /// No description provided for @achTitle_night.
  ///
  /// In es, this message translates to:
  /// **'NOCTÁMBULO'**
  String get achTitle_night;

  /// No description provided for @achDesc_night.
  ///
  /// In es, this message translates to:
  /// **'Entrenaste después de las 22:00.'**
  String get achDesc_night;

  /// No description provided for @achTitle_weekend.
  ///
  /// In es, this message translates to:
  /// **'FINDE ACTIVO'**
  String get achTitle_weekend;

  /// No description provided for @achDesc_weekend.
  ///
  /// In es, this message translates to:
  /// **'Sábado y domingo entrenando.'**
  String get achDesc_weekend;

  /// No description provided for @achTitle_bigday.
  ///
  /// In es, this message translates to:
  /// **'DÍA GRANDE'**
  String get achTitle_bigday;

  /// No description provided for @achDesc_bigday.
  ///
  /// In es, this message translates to:
  /// **'10 toneladas en una sola sesión.'**
  String get achDesc_bigday;

  /// No description provided for @achTitle_longsession.
  ///
  /// In es, this message translates to:
  /// **'MARATÓN'**
  String get achTitle_longsession;

  /// No description provided for @achDesc_longsession.
  ///
  /// In es, this message translates to:
  /// **'30 series en una sola sesión.'**
  String get achDesc_longsession;

  /// No description provided for @achTitle_sets1000.
  ///
  /// In es, this message translates to:
  /// **'1000 SERIES'**
  String get achTitle_sets1000;

  /// No description provided for @achDesc_sets1000.
  ///
  /// In es, this message translates to:
  /// **'Mil series registradas.'**
  String get achDesc_sets1000;

  /// No description provided for @achTitle_constant12.
  ///
  /// In es, this message translates to:
  /// **'IMPARABLE'**
  String get achTitle_constant12;

  /// No description provided for @achDesc_constant12.
  ///
  /// In es, this message translates to:
  /// **'12 semanas seguidas con 3 entrenos o más.'**
  String get achDesc_constant12;

  /// No description provided for @achTitle_variety.
  ///
  /// In es, this message translates to:
  /// **'VARIADO'**
  String get achTitle_variety;

  /// No description provided for @achDesc_variety.
  ///
  /// In es, this message translates to:
  /// **'20 ejercicios distintos.'**
  String get achDesc_variety;

  /// No description provided for @achTitle_comeback.
  ///
  /// In es, this message translates to:
  /// **'DE VUELTA'**
  String get achTitle_comeback;

  /// No description provided for @achDesc_comeback.
  ///
  /// In es, this message translates to:
  /// **'Volviste tras 2 semanas parado.'**
  String get achDesc_comeback;

  /// No description provided for @achTitle_freeze.
  ///
  /// In es, this message translates to:
  /// **'SALVADO'**
  String get achTitle_freeze;

  /// No description provided for @achDesc_freeze.
  ///
  /// In es, this message translates to:
  /// **'El comodín te salvó la racha.'**
  String get achDesc_freeze;

  /// No description provided for @achTitle_weight.
  ///
  /// In es, this message translates to:
  /// **'EN LA BÁSCULA'**
  String get achTitle_weight;

  /// No description provided for @achDesc_weight.
  ///
  /// In es, this message translates to:
  /// **'Primer registro de peso.'**
  String get achDesc_weight;

  /// No description provided for @achTitle_measure.
  ///
  /// In es, this message translates to:
  /// **'A MEDIDA'**
  String get achTitle_measure;

  /// No description provided for @achDesc_measure.
  ///
  /// In es, this message translates to:
  /// **'Primera medida corporal.'**
  String get achDesc_measure;

  /// No description provided for @achTitle_photo.
  ///
  /// In es, this message translates to:
  /// **'ANTES Y DESPUÉS'**
  String get achTitle_photo;

  /// No description provided for @achDesc_photo.
  ///
  /// In es, this message translates to:
  /// **'Tu primera foto de progreso.'**
  String get achDesc_photo;

  /// No description provided for @achTitle_veteran.
  ///
  /// In es, this message translates to:
  /// **'VETERANO'**
  String get achTitle_veteran;

  /// No description provided for @achDesc_veteran.
  ///
  /// In es, this message translates to:
  /// **'Un año entrenando con SQWAT.'**
  String get achDesc_veteran;

  /// No description provided for @planName_fullbody_3.
  ///
  /// In es, this message translates to:
  /// **'Full body 3 días'**
  String get planName_fullbody_3;

  /// No description provided for @planName_upper_lower_4.
  ///
  /// In es, this message translates to:
  /// **'Upper/Lower 4 días'**
  String get planName_upper_lower_4;

  /// No description provided for @planName_ppl_6.
  ///
  /// In es, this message translates to:
  /// **'PPL 6 días'**
  String get planName_ppl_6;

  /// No description provided for @stPhraseBajaHondo.
  ///
  /// In es, this message translates to:
  /// **'BAJA|HONDO. SUBE|FUERTE.'**
  String get stPhraseBajaHondo;

  /// No description provided for @stPhraseNoSeNegocia.
  ///
  /// In es, this message translates to:
  /// **'HOY NO|SE|NEGOCIA'**
  String get stPhraseNoSeNegocia;

  /// No description provided for @stPhraseNoSeNegociaLine.
  ///
  /// In es, this message translates to:
  /// **'HOY NO SE NEGOCIA.'**
  String get stPhraseNoSeNegociaLine;

  /// No description provided for @stPhraseSinExcusas.
  ///
  /// In es, this message translates to:
  /// **'SIN|EXCUSAS'**
  String get stPhraseSinExcusas;

  /// No description provided for @stWeekSessionsOf.
  ///
  /// In es, this message translates to:
  /// **'{done} DE {goal} ENTRENOS ESTA SEMANA'**
  String stWeekSessionsOf(int done, int goal);

  /// No description provided for @stPhraseConstancia.
  ///
  /// In es, this message translates to:
  /// **'LA|CONSTANCIA|GANA'**
  String get stPhraseConstancia;

  /// No description provided for @stPhraseConstanciaLine.
  ///
  /// In es, this message translates to:
  /// **'LA CONSTANCIA GANA'**
  String get stPhraseConstanciaLine;

  /// No description provided for @stWeeksWord.
  ///
  /// In es, this message translates to:
  /// **'SEMANAS'**
  String get stWeeksWord;

  /// No description provided for @stOfStreakWord.
  ///
  /// In es, this message translates to:
  /// **'DE RACHA'**
  String get stOfStreakWord;

  /// No description provided for @stPhraseUnaSerie.
  ///
  /// In es, this message translates to:
  /// **'UNA|SERIE|MÁS'**
  String get stPhraseUnaSerie;

  /// No description provided for @stPhrasePrQueda.
  ///
  /// In es, this message translates to:
  /// **'EL DOLOR|PASA, EL PR|QUEDA'**
  String get stPhrasePrQueda;

  /// No description provided for @stPhrasePrQuedaLine.
  ///
  /// In es, this message translates to:
  /// **'EL DOLOR PASA, EL PR QUEDA'**
  String get stPhrasePrQuedaLine;

  /// No description provided for @stPhrasePierna.
  ///
  /// In es, this message translates to:
  /// **'PIERNA|CADA|SEMANA'**
  String get stPhrasePierna;

  /// No description provided for @stTodayIs.
  ///
  /// In es, this message translates to:
  /// **'HOY ES'**
  String get stTodayIs;

  /// No description provided for @stDayOf.
  ///
  /// In es, this message translates to:
  /// **'DÍA DE'**
  String get stDayOf;

  /// No description provided for @stDayLeg.
  ///
  /// In es, this message translates to:
  /// **'PIERNA'**
  String get stDayLeg;

  /// No description provided for @stDayLegSub.
  ///
  /// In es, this message translates to:
  /// **'Las escaleras de mañana son tu problema.'**
  String get stDayLegSub;

  /// No description provided for @stDayChest.
  ///
  /// In es, this message translates to:
  /// **'PECHO'**
  String get stDayChest;

  /// No description provided for @stDayChestSub.
  ///
  /// In es, this message translates to:
  /// **'Empuja hoy, presume después.'**
  String get stDayChestSub;

  /// No description provided for @stDayBack.
  ///
  /// In es, this message translates to:
  /// **'ESPALDA'**
  String get stDayBack;

  /// No description provided for @stDayBackSub.
  ///
  /// In es, this message translates to:
  /// **'Lo que no ves, también se entrena.'**
  String get stDayBackSub;

  /// No description provided for @stDayShoulder.
  ///
  /// In es, this message translates to:
  /// **'HOMBRO'**
  String get stDayShoulder;

  /// No description provided for @stDayShoulderSub.
  ///
  /// In es, this message translates to:
  /// **'Hombros anchos, cabeza alta.'**
  String get stDayShoulderSub;

  /// No description provided for @stDayArm.
  ///
  /// In es, this message translates to:
  /// **'BRAZO'**
  String get stDayArm;

  /// No description provided for @stDayArmSub.
  ///
  /// In es, this message translates to:
  /// **'Mangas cortas, series largas.'**
  String get stDayArmSub;

  /// No description provided for @stConsistencySeal.
  ///
  /// In es, this message translates to:
  /// **'SELLO DE CONSTANCIA'**
  String get stConsistencySeal;

  /// No description provided for @stStreakWord.
  ///
  /// In es, this message translates to:
  /// **'RACHA'**
  String get stStreakWord;

  /// No description provided for @stWeeksNoMiss1.
  ///
  /// In es, this message translates to:
  /// **'SEMANAS SIN'**
  String get stWeeksNoMiss1;

  /// No description provided for @stWeeksNoMiss2.
  ///
  /// In es, this message translates to:
  /// **'FALLAR'**
  String get stWeeksNoMiss2;

  /// No description provided for @stBeforeKg.
  ///
  /// In es, this message translates to:
  /// **'ANTES {kg} KG'**
  String stBeforeKg(String kg);

  /// No description provided for @stWeekShortPrefix.
  ///
  /// In es, this message translates to:
  /// **'S{n}'**
  String stWeekShortPrefix(int n);

  /// No description provided for @planCat_upper_lower_4.
  ///
  /// In es, this message translates to:
  /// **'Torso/Pierna 4 días'**
  String get planCat_upper_lower_4;

  /// No description provided for @planCat_fullbody_3.
  ///
  /// In es, this message translates to:
  /// **'Full body 3 días'**
  String get planCat_fullbody_3;

  /// No description provided for @planCat_cat_inicio_2.
  ///
  /// In es, this message translates to:
  /// **'Primeros pasos 2 días'**
  String get planCat_cat_inicio_2;

  /// No description provided for @planCat_cat_fuerza_3.
  ///
  /// In es, this message translates to:
  /// **'Fuerza base 3 días'**
  String get planCat_cat_fuerza_3;

  /// No description provided for @planCat_cat_fuerza_4.
  ///
  /// In es, this message translates to:
  /// **'Fuerza 4 días'**
  String get planCat_cat_fuerza_4;

  /// No description provided for @planCat_cat_hipertrofia_5.
  ///
  /// In es, this message translates to:
  /// **'Hipertrofia 5 días'**
  String get planCat_cat_hipertrofia_5;

  /// No description provided for @planCat_ppl_6.
  ///
  /// In es, this message translates to:
  /// **'PPL 6 días'**
  String get planCat_ppl_6;

  /// No description provided for @planCat_cat_grasa_3.
  ///
  /// In es, this message translates to:
  /// **'Quema y fuerza 3 días'**
  String get planCat_cat_grasa_3;

  /// No description provided for @planCat_cat_mancuernas_3.
  ///
  /// In es, this message translates to:
  /// **'Mancuernas 3 días'**
  String get planCat_cat_mancuernas_3;

  /// No description provided for @planCat_cat_mancuernas_4.
  ///
  /// In es, this message translates to:
  /// **'Mancuernas+ 4 días'**
  String get planCat_cat_mancuernas_4;

  /// No description provided for @planCat_cat_casa_3.
  ///
  /// In es, this message translates to:
  /// **'En casa 3 días'**
  String get planCat_cat_casa_3;

  /// No description provided for @planCat_cat_casa_4.
  ///
  /// In es, this message translates to:
  /// **'En casa+ 4 días'**
  String get planCat_cat_casa_4;

  /// No description provided for @planMineName.
  ///
  /// In es, this message translates to:
  /// **'Mi plan {days} días'**
  String planMineName(int days);

  /// No description provided for @planDay_full_a.
  ///
  /// In es, this message translates to:
  /// **'Full body A'**
  String get planDay_full_a;

  /// No description provided for @planDay_full_b.
  ///
  /// In es, this message translates to:
  /// **'Full body B'**
  String get planDay_full_b;

  /// No description provided for @planDay_full_c.
  ///
  /// In es, this message translates to:
  /// **'Full body C'**
  String get planDay_full_c;

  /// No description provided for @planDay_upper_a.
  ///
  /// In es, this message translates to:
  /// **'Torso A'**
  String get planDay_upper_a;

  /// No description provided for @planDay_upper_b.
  ///
  /// In es, this message translates to:
  /// **'Torso B'**
  String get planDay_upper_b;

  /// No description provided for @planDay_lower_a.
  ///
  /// In es, this message translates to:
  /// **'Pierna A'**
  String get planDay_lower_a;

  /// No description provided for @planDay_lower_b.
  ///
  /// In es, this message translates to:
  /// **'Pierna B'**
  String get planDay_lower_b;

  /// No description provided for @planDay_push.
  ///
  /// In es, this message translates to:
  /// **'Empuje A'**
  String get planDay_push;

  /// No description provided for @planDay_pull.
  ///
  /// In es, this message translates to:
  /// **'Tirón A'**
  String get planDay_pull;

  /// No description provided for @planDay_legs.
  ///
  /// In es, this message translates to:
  /// **'Pierna A'**
  String get planDay_legs;

  /// No description provided for @planDay_push_2.
  ///
  /// In es, this message translates to:
  /// **'Empuje B'**
  String get planDay_push_2;

  /// No description provided for @planDay_pull_2.
  ///
  /// In es, this message translates to:
  /// **'Tirón B'**
  String get planDay_pull_2;

  /// No description provided for @planDay_legs_2.
  ///
  /// In es, this message translates to:
  /// **'Pierna B'**
  String get planDay_legs_2;

  /// No description provided for @equipGym.
  ///
  /// In es, this message translates to:
  /// **'Gimnasio'**
  String get equipGym;

  /// No description provided for @equipGymSub.
  ///
  /// In es, this message translates to:
  /// **'Máquinas, poleas, barras y más'**
  String get equipGymSub;

  /// No description provided for @equipDumbbells.
  ///
  /// In es, this message translates to:
  /// **'Mancuernas'**
  String get equipDumbbells;

  /// No description provided for @equipDumbbellsSub.
  ///
  /// In es, this message translates to:
  /// **'Mancuernas, banco, banda y tu peso'**
  String get equipDumbbellsSub;

  /// No description provided for @equipHome.
  ///
  /// In es, this message translates to:
  /// **'En casa'**
  String get equipHome;

  /// No description provided for @equipHomeSub.
  ///
  /// In es, this message translates to:
  /// **'Tu peso, banda elástica y barra fija'**
  String get equipHomeSub;

  /// No description provided for @equipTitle.
  ///
  /// In es, this message translates to:
  /// **'¿DÓNDE|ENTRENAS?'**
  String get equipTitle;

  /// No description provided for @equipBody.
  ///
  /// In es, this message translates to:
  /// **'Armamos tu plan solo con lo que tienes a mano. Lo puedes cambiar luego en Perfil.'**
  String get equipBody;

  /// No description provided for @equipRow.
  ///
  /// In es, this message translates to:
  /// **'Equipo'**
  String get equipRow;

  /// No description provided for @equipSheetTitle.
  ///
  /// In es, this message translates to:
  /// **'TU EQUIPO'**
  String get equipSheetTitle;

  /// No description provided for @planBuildCta.
  ///
  /// In es, this message translates to:
  /// **'ARMAR MI PLAN'**
  String get planBuildCta;

  /// No description provided for @planBuildHint.
  ///
  /// In es, this message translates to:
  /// **'Según tu objetivo, nivel, equipo y molestias'**
  String get planBuildHint;

  /// No description provided for @planBuildKicker.
  ///
  /// In es, this message translates to:
  /// **'Hecho a tu medida'**
  String get planBuildKicker;

  /// No description provided for @planBuildTitle.
  ///
  /// In es, this message translates to:
  /// **'TU PLAN'**
  String get planBuildTitle;

  /// No description provided for @planBuildGoal.
  ///
  /// In es, this message translates to:
  /// **'Objetivo'**
  String get planBuildGoal;

  /// No description provided for @planBuildLevel.
  ///
  /// In es, this message translates to:
  /// **'Nivel'**
  String get planBuildLevel;

  /// No description provided for @planBuildDays.
  ///
  /// In es, this message translates to:
  /// **'Días'**
  String get planBuildDays;

  /// No description provided for @planBuildDaysValue.
  ///
  /// In es, this message translates to:
  /// **'{days} días/sem'**
  String planBuildDaysValue(int days);

  /// No description provided for @planBuildEquipment.
  ///
  /// In es, this message translates to:
  /// **'Equipo'**
  String get planBuildEquipment;

  /// No description provided for @planBuildCaring.
  ///
  /// In es, this message translates to:
  /// **'Cuidando: {zones}'**
  String planBuildCaring(Object zones);

  /// No description provided for @planBuildStart.
  ///
  /// In es, this message translates to:
  /// **'EMPEZAR PLAN'**
  String get planBuildStart;

  /// No description provided for @planBuildSwapTitle.
  ///
  /// In es, this message translates to:
  /// **'CAMBIAR EJERCICIO'**
  String get planBuildSwapTitle;

  /// No description provided for @planBuildSwapHint.
  ///
  /// In es, this message translates to:
  /// **'Mismo movimiento, mismas reglas.'**
  String get planBuildSwapHint;

  /// No description provided for @planBuildNoAlternatives.
  ///
  /// In es, this message translates to:
  /// **'No hay alternativas con tu equipo y tus molestias.'**
  String get planBuildNoAlternatives;

  /// No description provided for @planBuildSwapTooltip.
  ///
  /// In es, this message translates to:
  /// **'Cambiar ejercicio'**
  String get planBuildSwapTooltip;

  /// No description provided for @planBuildWarnTitle.
  ///
  /// In es, this message translates to:
  /// **'AJUSTAMOS TU PLAN'**
  String get planBuildWarnTitle;

  /// No description provided for @planWarnLevel.
  ///
  /// In es, this message translates to:
  /// **'Faltaban opciones de tu nivel para {pattern}: usamos alguna del siguiente.'**
  String planWarnLevel(Object pattern);

  /// No description provided for @planWarnSwap.
  ///
  /// In es, this message translates to:
  /// **'Sin ejercicios de {pattern} con tu equipo: lo cubrimos con uno parecido.'**
  String planWarnSwap(Object pattern);

  /// No description provided for @planWarnDrop.
  ///
  /// In es, this message translates to:
  /// **'Ningún ejercicio de {pattern} encaja: lo quitamos.'**
  String planWarnDrop(Object pattern);

  /// No description provided for @planSets.
  ///
  /// In es, this message translates to:
  /// **'{sets} × {reps}'**
  String planSets(int sets, int reps);

  /// No description provided for @planSetsTime.
  ///
  /// In es, this message translates to:
  /// **'{sets} × {secs} s'**
  String planSetsTime(int sets, int secs);

  /// No description provided for @planSetsMinutes.
  ///
  /// In es, this message translates to:
  /// **'{min} min'**
  String planSetsMinutes(int min);

  /// No description provided for @planParamsLine.
  ///
  /// In es, this message translates to:
  /// **'{goal} · {level} · {equipment}'**
  String planParamsLine(Object goal, Object level, Object equipment);

  /// No description provided for @planFilterAll.
  ///
  /// In es, this message translates to:
  /// **'Todos'**
  String get planFilterAll;

  /// No description provided for @pattern_sentadilla.
  ///
  /// In es, this message translates to:
  /// **'sentadilla'**
  String get pattern_sentadilla;

  /// No description provided for @pattern_bisagra.
  ///
  /// In es, this message translates to:
  /// **'bisagra de cadera'**
  String get pattern_bisagra;

  /// No description provided for @pattern_unilateral.
  ///
  /// In es, this message translates to:
  /// **'pierna a una'**
  String get pattern_unilateral;

  /// No description provided for @pattern_ext_cuadriceps.
  ///
  /// In es, this message translates to:
  /// **'cuádriceps'**
  String get pattern_ext_cuadriceps;

  /// No description provided for @pattern_curl_femoral.
  ///
  /// In es, this message translates to:
  /// **'femoral'**
  String get pattern_curl_femoral;

  /// No description provided for @pattern_gluteo.
  ///
  /// In es, this message translates to:
  /// **'glúteo'**
  String get pattern_gluteo;

  /// No description provided for @pattern_aductor.
  ///
  /// In es, this message translates to:
  /// **'aductores'**
  String get pattern_aductor;

  /// No description provided for @pattern_gemelo.
  ///
  /// In es, this message translates to:
  /// **'gemelo'**
  String get pattern_gemelo;

  /// No description provided for @pattern_empuje_h.
  ///
  /// In es, this message translates to:
  /// **'empuje horizontal'**
  String get pattern_empuje_h;

  /// No description provided for @pattern_aperturas.
  ///
  /// In es, this message translates to:
  /// **'aperturas'**
  String get pattern_aperturas;

  /// No description provided for @pattern_empuje_v.
  ///
  /// In es, this message translates to:
  /// **'empuje vertical'**
  String get pattern_empuje_v;

  /// No description provided for @pattern_lateral.
  ///
  /// In es, this message translates to:
  /// **'hombro lateral'**
  String get pattern_lateral;

  /// No description provided for @pattern_deltoide_post.
  ///
  /// In es, this message translates to:
  /// **'hombro posterior'**
  String get pattern_deltoide_post;

  /// No description provided for @pattern_tiron_h.
  ///
  /// In es, this message translates to:
  /// **'remo'**
  String get pattern_tiron_h;

  /// No description provided for @pattern_tiron_v.
  ///
  /// In es, this message translates to:
  /// **'tirón vertical'**
  String get pattern_tiron_v;

  /// No description provided for @pattern_trapecio.
  ///
  /// In es, this message translates to:
  /// **'trapecio'**
  String get pattern_trapecio;

  /// No description provided for @pattern_biceps.
  ///
  /// In es, this message translates to:
  /// **'bíceps'**
  String get pattern_biceps;

  /// No description provided for @pattern_antebrazo.
  ///
  /// In es, this message translates to:
  /// **'antebrazo'**
  String get pattern_antebrazo;

  /// No description provided for @pattern_triceps.
  ///
  /// In es, this message translates to:
  /// **'tríceps'**
  String get pattern_triceps;

  /// No description provided for @pattern_core.
  ///
  /// In es, this message translates to:
  /// **'core'**
  String get pattern_core;

  /// No description provided for @pattern_lumbar.
  ///
  /// In es, this message translates to:
  /// **'lumbar'**
  String get pattern_lumbar;

  /// No description provided for @pattern_cardio.
  ///
  /// In es, this message translates to:
  /// **'cardio'**
  String get pattern_cardio;

  /// No description provided for @pattern_potencia.
  ///
  /// In es, this message translates to:
  /// **'potencia'**
  String get pattern_potencia;

  /// No description provided for @pattern_rehab.
  ///
  /// In es, this message translates to:
  /// **'movilidad'**
  String get pattern_rehab;

  /// No description provided for @motionResumeLabel.
  ///
  /// In es, this message translates to:
  /// **'Reanudar animación'**
  String get motionResumeLabel;

  /// No description provided for @motionPauseLabel.
  ///
  /// In es, this message translates to:
  /// **'Pausar animación'**
  String get motionPauseLabel;

  /// No description provided for @planBuildKickerWeeks.
  ///
  /// In es, this message translates to:
  /// **'Armado para ti · {weeks} semanas'**
  String planBuildKickerWeeks(int weeks);

  /// No description provided for @planBuildChipHint.
  ///
  /// In es, this message translates to:
  /// **'Puedes cambiar cualquier chip'**
  String get planBuildChipHint;

  /// No description provided for @planBuildDaysPerWeek.
  ///
  /// In es, this message translates to:
  /// **'{days} por semana'**
  String planBuildDaysPerWeek(int days);

  /// No description provided for @planSheetKicker.
  ///
  /// In es, this message translates to:
  /// **'Cambiar · {what}'**
  String planSheetKicker(Object what);

  /// No description provided for @planSheetGoalTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Qué buscas?'**
  String get planSheetGoalTitle;

  /// No description provided for @planSheetLevelTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Qué nivel tienes?'**
  String get planSheetLevelTitle;

  /// No description provided for @planSheetDaysTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Cuántos días?'**
  String get planSheetDaysTitle;

  /// No description provided for @planSheetDaysKicker.
  ///
  /// In es, this message translates to:
  /// **'Días por semana'**
  String get planSheetDaysKicker;

  /// No description provided for @planSheetEquipKicker.
  ///
  /// In es, this message translates to:
  /// **'Equipo'**
  String get planSheetEquipKicker;

  /// No description provided for @planSheetDone.
  ///
  /// In es, this message translates to:
  /// **'LISTO'**
  String get planSheetDone;

  /// No description provided for @planSheetEquipNote.
  ///
  /// In es, this message translates to:
  /// **'Al cambiar el equipo se vuelve a armar la vista previa. Tus registros no se tocan.'**
  String get planSheetEquipNote;

  /// No description provided for @planSplit_2.
  ///
  /// In es, this message translates to:
  /// **'Cuerpo completo A/B'**
  String get planSplit_2;

  /// No description provided for @planSplit_3.
  ///
  /// In es, this message translates to:
  /// **'Cuerpo completo A/B/C'**
  String get planSplit_3;

  /// No description provided for @planSplit_4.
  ///
  /// In es, this message translates to:
  /// **'Torso / Pierna'**
  String get planSplit_4;

  /// No description provided for @planSplit_5.
  ///
  /// In es, this message translates to:
  /// **'Torso / Pierna + 1'**
  String get planSplit_5;

  /// No description provided for @planSplit_6.
  ///
  /// In es, this message translates to:
  /// **'Empuje / Tirón / Pierna ×2'**
  String get planSplit_6;

  /// No description provided for @planBuildWeekHeader.
  ///
  /// In es, this message translates to:
  /// **'Tu semana · {split}'**
  String planBuildWeekHeader(Object split);

  /// No description provided for @planBuildProgress.
  ///
  /// In es, this message translates to:
  /// **'+{kg} kg/sem'**
  String planBuildProgress(Object kg);

  /// No description provided for @planDayMeta.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 ejercicio} other{{count} ejercicios}} · ~{min} min'**
  String planDayMeta(int count, int min);

  /// No description provided for @planDayCare.
  ///
  /// In es, this message translates to:
  /// **'cuida {zone}'**
  String planDayCare(Object zone);

  /// No description provided for @planDayKicker.
  ///
  /// In es, this message translates to:
  /// **'Tu plan · {day} · semana 1'**
  String planDayKicker(Object day);

  /// No description provided for @planDayMin.
  ///
  /// In es, this message translates to:
  /// **'~{min} min'**
  String planDayMin(int min);

  /// No description provided for @planDayCaringChip.
  ///
  /// In es, this message translates to:
  /// **'Cuidando {zone}'**
  String planDayCaringChip(Object zone);

  /// No description provided for @planDayHelp.
  ///
  /// In es, this message translates to:
  /// **'Toca el botón para cambiar por otro del mismo patrón'**
  String get planDayHelp;

  /// No description provided for @planRole_main.
  ///
  /// In es, this message translates to:
  /// **'Principal'**
  String get planRole_main;

  /// No description provided for @planRole_accessory.
  ///
  /// In es, this message translates to:
  /// **'Accesorio'**
  String get planRole_accessory;

  /// No description provided for @planRole_isolation.
  ///
  /// In es, this message translates to:
  /// **'Aislado'**
  String get planRole_isolation;

  /// No description provided for @planRole_cardio.
  ///
  /// In es, this message translates to:
  /// **'Cardio'**
  String get planRole_cardio;

  /// No description provided for @planRowRest.
  ///
  /// In es, this message translates to:
  /// **'{sets} · {rest} s'**
  String planRowRest(Object sets, int rest);

  /// No description provided for @planRowCare.
  ///
  /// In es, this message translates to:
  /// **'cuida tu {zone}'**
  String planRowCare(Object zone);

  /// No description provided for @planAltTitle.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 alternativa} other{{count} alternativas}}'**
  String planAltTitle(int count);

  /// No description provided for @planAltBody.
  ///
  /// In es, this message translates to:
  /// **'Mismo patrón ({pattern}) y músculo, con tu equipo.'**
  String planAltBody(Object pattern);

  /// No description provided for @planAltBodyCaring.
  ///
  /// In es, this message translates to:
  /// **'Mismo patrón ({pattern}) y músculo, con tu equipo y cuidando tu {zone}.'**
  String planAltBodyCaring(Object pattern, Object zone);

  /// No description provided for @planAltTagSame.
  ///
  /// In es, this message translates to:
  /// **'Mismo patrón'**
  String get planAltTagSame;

  /// No description provided for @planAltTagIdeal.
  ///
  /// In es, this message translates to:
  /// **'Ideal · sin carga en {zone}'**
  String planAltTagIdeal(Object zone);

  /// No description provided for @planAltTagCare.
  ///
  /// In es, this message translates to:
  /// **'Con cuidado · carga media en {zone}'**
  String planAltTagCare(Object zone);

  /// No description provided for @planAltConfirm.
  ///
  /// In es, this message translates to:
  /// **'CAMBIAR EJERCICIO'**
  String get planAltConfirm;

  /// No description provided for @planBuildCaringSub.
  ///
  /// In es, this message translates to:
  /// **'Sin ejercicios de carga alta en {zone}'**
  String planBuildCaringSub(Object zone);

  /// No description provided for @planBuildWarnCardTitle.
  ///
  /// In es, this message translates to:
  /// **'Con {equipment}, tu plan sale ajustado'**
  String planBuildWarnCardTitle(Object equipment);

  /// No description provided for @planBuildWarnCardBody.
  ///
  /// In es, this message translates to:
  /// **'Algunos huecos no tienen ejercicios que encajen con tu equipo y tus molestias. Los cubrimos con uno parecido o los quitamos.'**
  String get planBuildWarnCardBody;

  /// No description provided for @planBuildUseEquip.
  ///
  /// In es, this message translates to:
  /// **'USAR {equipment}'**
  String planBuildUseEquip(Object equipment);

  /// No description provided for @planBuildStartAsIs.
  ///
  /// In es, this message translates to:
  /// **'EMPEZAR ASÍ'**
  String get planBuildStartAsIs;

  /// No description provided for @planBuildDone.
  ///
  /// In es, this message translates to:
  /// **'LISTO'**
  String get planBuildDone;

  /// No description provided for @planEquipCount.
  ///
  /// In es, this message translates to:
  /// **'{sub} · {count} ejercicios'**
  String planEquipCount(Object sub, int count);

  /// No description provided for @equipInjuryNote.
  ///
  /// In es, this message translates to:
  /// **'Si algo te molesta, lo marcas en el siguiente paso y lo evitamos al armar el plan.'**
  String get equipInjuryNote;

  /// No description provided for @planDaysCount.
  ///
  /// In es, this message translates to:
  /// **'{days} días'**
  String planDaysCount(int days);

  /// No description provided for @planTodayTag.
  ///
  /// In es, this message translates to:
  /// **'Sin plan activo'**
  String get planTodayTag;

  /// No description provided for @planTodayTitle.
  ///
  /// In es, this message translates to:
  /// **'Armemos|tu plan'**
  String get planTodayTitle;

  /// No description provided for @planTodayBody.
  ///
  /// In es, this message translates to:
  /// **'Con tu objetivo, nivel, días, equipo y lesiones. Dos toques y listo.'**
  String get planTodayBody;

  /// No description provided for @planTodayCaring.
  ///
  /// In es, this message translates to:
  /// **'Cuidando {zone}'**
  String planTodayCaring(Object zone);
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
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
