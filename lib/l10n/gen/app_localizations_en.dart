// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'SQWAT';

  @override
  String get tagline => 'Go deep. Lift hard.';

  @override
  String get welcomeTagline => 'Log. Beat it. Repeat.';

  @override
  String get tabToday => 'Today';

  @override
  String get tabWorkouts => 'Workouts';

  @override
  String get tabProgress => 'Progress';

  @override
  String get tabAchievements => 'Achievements';

  @override
  String get tabProfile => 'Profile';

  @override
  String get startSet => 'START SET';

  @override
  String get start => 'START';

  @override
  String get skip => 'Skip';

  @override
  String get onboardingTitle => 'LOG IT.|BEAT IT.|REPEAT.';

  @override
  String get onboardingFinish => 'NEXT';

  @override
  String get placeholderSoon => 'This screen arrives in the next phase 1 block.';

  @override
  String exercisesLoaded(int count) {
    return '$count exercises in your library';
  }

  @override
  String get emptyRoutinesTitle => 'NO ROUTINES YET';

  @override
  String get emptyRoutinesBody => 'Create your first routine or use a template.';

  @override
  String get createRoutine => 'CREATE ROUTINE';

  @override
  String get onboardingKicker => 'Welcome';

  @override
  String get onboardingBody => 'Your sets and your PRs. No accounts, 100% local.';

  @override
  String get onboardingStart => 'START';

  @override
  String get onboardingLevelCta => 'GOT IT, LET’S TRAIN';

  @override
  String get next => 'NEXT';

  @override
  String stepOf(int n, int total) {
    return 'Step $n of $total';
  }

  @override
  String get goalTitle => 'WHAT ARE|YOU HERE FOR?';

  @override
  String get goalBody => 'Pick one. You can change it later.';

  @override
  String get goalStrength => 'Build strength';

  @override
  String get goalStrengthSub => 'More weight on the bar';

  @override
  String get goalMuscle => 'Build muscle';

  @override
  String get goalMuscleSub => 'Volume and consistency';

  @override
  String get goalConsistency => 'Stay consistent';

  @override
  String get goalConsistencySub => 'Keep the streak alive';

  @override
  String get goalFat => 'Lose fat';

  @override
  String get goalFatSub => 'Move more every week';

  @override
  String get levelTitle => 'HOW LONG|HAVE YOU TRAINED?';

  @override
  String get levelBody => 'We adjust weights and rest to your level.';

  @override
  String get levelBeginner => 'Beginner';

  @override
  String get levelBeginnerSub => 'Less than 6 months';

  @override
  String get levelIntermediate => 'Intermediate';

  @override
  String get levelIntermediateSub => '6 months – 2 years';

  @override
  String get levelAdvanced => 'Advanced';

  @override
  String get levelAdvancedSub => 'More than 2 years';

  @override
  String get daysPerWeek => 'Days per week';

  @override
  String get almostDone => 'Almost done';

  @override
  String get nameTitle => 'WHAT SHOULD|WE CALL YOU?';

  @override
  String get yourName => 'Your name';

  @override
  String get nameHint => 'Optional';

  @override
  String get units => 'Units';

  @override
  String get bodyweightOptional => 'Bodyweight (optional)';

  @override
  String get bodyweight => 'Bodyweight';

  @override
  String get bodyweightHelp => 'We use it for exercises that involve your bodyweight.';

  @override
  String get sectionWeek => 'Week';

  @override
  String get sectionRoutines => 'Routines';

  @override
  String get sectionTemplates => 'Templates';

  @override
  String get sectionLibrary => 'Library';

  @override
  String get searchExercises => 'Search exercise…';

  @override
  String get filters => 'Filters';

  @override
  String get all => 'All';

  @override
  String get clear => 'CLEAR';

  @override
  String showCount(int count) {
    return 'SHOW $count';
  }

  @override
  String get muscleGroup => 'Muscle';

  @override
  String get equipment => 'Equipment';

  @override
  String get type => 'Type';

  @override
  String get noResultsTitle => 'Nothing with that name';

  @override
  String get noResultsBody => 'Create it with one tap and it will stay in your library.';

  @override
  String createNamed(String name) {
    return 'CREATE “$name”';
  }

  @override
  String exerciseCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count exercises',
      one: '1 exercise',
    );
    return '$_temp0';
  }

  @override
  String get custom => 'CUSTOM';

  @override
  String get favorite => 'Mark as favorite';

  @override
  String get unfavorite => 'Remove from favorites';

  @override
  String get tabSummary => 'Summary';

  @override
  String get tabTechnique => 'Technique & mistakes';

  @override
  String get tabMuscles => 'Muscles';

  @override
  String get whatIsIt => 'What it is';

  @override
  String get whatFor => 'What it’s for';

  @override
  String get benefits => 'Benefits';

  @override
  String get howTo => 'How to do it';

  @override
  String get commonMistakes => 'What not to do';

  @override
  String get primary => 'Primary';

  @override
  String get secondary => 'Secondary';

  @override
  String get noSheetTitle => 'This exercise doesn’t have a guide yet';

  @override
  String get noSheetBody =>
      'We’ll add its technique soon. Meanwhile, you can use it in your routines.';

  @override
  String get notFound => 'Not found';

  @override
  String get addToRoutine => 'ADD TO ROUTINE';

  @override
  String get noRoutinesYet => 'You don’t have routines yet. Create one in Workouts.';

  @override
  String addedTo(String exercise, String routine) {
    return '$exercise added to $routine';
  }

  @override
  String get newRoutine => 'New routine';

  @override
  String get editRoutine => 'Edit routine';

  @override
  String get routineNameHint => 'Name (e.g. Heavy legs)';

  @override
  String routineStats(int exercises, int sets, int minutes) {
    return '$exercises exercises · $sets sets · ~$minutes min';
  }

  @override
  String get addExercises => 'ADD EXERCISES';

  @override
  String addN(int count) {
    return 'ADD $count';
  }

  @override
  String get remove => 'Remove';

  @override
  String get sets => 'Sets';

  @override
  String get reps => 'Reps';

  @override
  String get exercises => 'Exercises';

  @override
  String get minutes => 'Min';

  @override
  String restSeconds(int seconds) {
    return '$seconds s rest';
  }

  @override
  String get restTapToChange => 'Tap to change the rest';

  @override
  String get saveRoutine => 'SAVE ROUTINE';

  @override
  String routineCardSub(int exercises, int sets) {
    String _temp0 = intl.Intl.pluralLogic(
      exercises,
      locale: localeName,
      other: '$exercises exercises',
      one: '1 exercise',
    );
    return '$_temp0 · $sets sets';
  }

  @override
  String get orStartWithTemplate => 'Or start with a template · 1 tap';

  @override
  String get useTemplate => 'USE TEMPLATE';

  @override
  String templateAdded(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count routines created',
      one: '1 routine created',
    );
    return '$name: $_temp0';
  }

  @override
  String daysPerWeekN(int count) {
    return '$count days/week';
  }

  @override
  String get edit => 'Edit';

  @override
  String get more => 'More options';

  @override
  String get delete => 'DELETE';

  @override
  String get cancel => 'CANCEL';

  @override
  String get undo => 'UNDO';

  @override
  String routineDeleted(String name) {
    return '“$name” deleted';
  }

  @override
  String get deleteRoutineQ => 'Delete routine?';

  @override
  String deleteRoutineInPlan(Object days) {
    return 'It’s in your week ($days).';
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
      other: '$count workouts this week',
      one: '1 workout this week',
      zero: 'No workouts scheduled',
    );
    return '$_temp0';
  }

  @override
  String get rest => 'Rest';

  @override
  String get tapToAssign => 'Tap to assign';

  @override
  String get unassigned => 'Unassigned';

  @override
  String get todayTag => 'TODAY';

  @override
  String get weekdaysShort => 'M,T,W,T,F,S,S';

  @override
  String get weekdaysLong => 'Monday,Tuesday,Wednesday,Thursday,Friday,Saturday,Sunday';

  @override
  String get typeCompound => 'Compound';

  @override
  String get typeIsolation => 'Isolation';

  @override
  String get muscleChest => 'Chest';

  @override
  String get muscleShoulders => 'Shoulders';

  @override
  String get muscleBiceps => 'Biceps';

  @override
  String get muscleTriceps => 'Triceps';

  @override
  String get muscleAbs => 'Abs';

  @override
  String get muscleLats => 'Lats';

  @override
  String get muscleTraps => 'Traps';

  @override
  String get muscleLowerBack => 'Lower back';

  @override
  String get muscleGlutes => 'Glutes';

  @override
  String get muscleQuads => 'Quads';

  @override
  String get muscleHamstrings => 'Hamstrings';

  @override
  String get muscleAdductors => 'Adductors';

  @override
  String get muscleCalves => 'Calves';

  @override
  String get equipBarbell => 'Barbell';

  @override
  String get equipDumbbell => 'Dumbbell';

  @override
  String get equipMachine => 'Machine';

  @override
  String get equipCable => 'Cable';

  @override
  String get equipBodyweight => 'Bodyweight';

  @override
  String get equipKettlebell => 'Kettlebell';

  @override
  String get equipBench => 'Bench';

  @override
  String get equipRack => 'Rack';

  @override
  String get equipPullupBar => 'Pull-up bar';

  @override
  String get equipDipBars => 'Dip bars';

  @override
  String get notifTitle1 => 'DON’T LET';

  @override
  String get notifTitle2 => 'THE DAY SLIP.';

  @override
  String get notifBody => 'A reminder at your workout time. Nothing else.';

  @override
  String get notifEnable => 'TURN ON REMINDERS';

  @override
  String get notNow => 'Not now';

  @override
  String get addSet => 'ADD SET';

  @override
  String get change => 'Change';

  @override
  String get colKg => 'KG';

  @override
  String get colReps => 'REPS';

  @override
  String get colSet => 'SET';

  @override
  String get discardWorkout => 'Discard workout';

  @override
  String get doneLabel => 'Done';

  @override
  String get dragHint => 'Swipe the weight ← → for ±2.5 kg · Swipe the row ← to delete';

  @override
  String exerciseOf(Object n, Object total, Object time) {
    return 'EXERCISE $n OF $total · $time';
  }

  @override
  String get exercisesTitle => 'Exercises';

  @override
  String finishBody(Object done, Object total) {
    return '$done of $total sets done. Unfinished sets don’t count.';
  }

  @override
  String get finishConfirm => 'FINISH';

  @override
  String get finishQuestion => 'Finish workout?';

  @override
  String get finishWorkout => 'FINISH WORKOUT';

  @override
  String get firstTime => 'First time: choose your weight';

  @override
  String get keepGoing => 'KEEP GOING';

  @override
  String markSet(Object n) {
    return 'Mark set $n as done';
  }

  @override
  String get nextExercise => 'NEXT EXERCISE';

  @override
  String get notes => 'Notes';

  @override
  String get notesHint => 'Grip, feel, machine settings…';

  @override
  String get optional => 'Optional';

  @override
  String prDelta(Object delta, Object set) {
    return '+$delta kg vs your best · $set';
  }

  @override
  String prE1rm(Object kg) {
    return 'ESTIMATED 1RM $kg KG';
  }

  @override
  String prMaxKg(Object kg) {
    return 'MAX WEIGHT $kg KG';
  }

  @override
  String prRepsAt(Object reps, Object kg) {
    return '$reps REPS AT $kg KG';
  }

  @override
  String get prRow => 'Record';

  @override
  String get prTitle => 'NEW PR!';

  @override
  String previousSet(Object value) {
    return 'Previous: $value';
  }

  @override
  String get restLabel => 'REST';

  @override
  String restNext(Object next) {
    return 'Next: $next';
  }

  @override
  String rirN(Object n) {
    return 'RIR $n';
  }

  @override
  String get rirQuestion => 'HOW MANY WERE LEFT? (RIR)';

  @override
  String get save => 'SAVE';

  @override
  String get setDeleted => 'Set deleted';

  @override
  String setDoneCta(Object value) {
    return 'SET DONE · $value';
  }

  @override
  String setN(Object n) {
    return 'Set $n';
  }

  @override
  String get setTypeTitle => 'Set type';

  @override
  String get setTypeDrop => 'Drop set';

  @override
  String get setTypeDropBody => 'Drop the weight without rest';

  @override
  String get setTypeFailure => 'To failure';

  @override
  String get setTypeFailureBody => 'Until you can’t do another rep';

  @override
  String get setTypeNormal => 'Normal';

  @override
  String get setTypeNormalBody => 'Counts toward weight lifted and records';

  @override
  String get setTypeWarmup => 'Warm-up';

  @override
  String get setTypeWarmupBody => 'Doesn’t count toward weight lifted or records';

  @override
  String get setTypeFooter => 'Tap the set number to change its type.';

  @override
  String setTypeOf(Object n) {
    return 'Type of set $n';
  }

  @override
  String get skipRest => 'SKIP';

  @override
  String get suggestedLabel => 'Suggested: go up a little';

  @override
  String supersetTag(Object g) {
    return 'SUPERSET $g';
  }

  @override
  String upNext(Object name) {
    return 'Next: $name';
  }

  @override
  String get workoutOptions => 'Workout options';

  @override
  String get copied => 'Summary copied';

  @override
  String get done => 'DONE';

  @override
  String get durationLabel => 'Duration';

  @override
  String get newPrTitle => 'NEW|PR!';

  @override
  String get otherPrs => 'Other PRs today';

  @override
  String prCardKicker(Object name) {
    return 'NEW PR · $name';
  }

  @override
  String sessionDoneKicker(Object min) {
    return 'SESSION COMPLETE · $min MIN';
  }

  @override
  String get sessionDoneTitle => 'SESSION|COMPLETE.';

  @override
  String get setsLabel => 'Sets';

  @override
  String get share => 'SHARE';

  @override
  String shareText(Object routine, Object min, Object kg, Object sets) {
    return 'SQWAT · $routine: $min min, $kg kg, $sets sets. Nothing was negotiated today.';
  }

  @override
  String streakLine(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days-day streak. Keep it going.',
      one: '1-day streak. Keep it going.',
    );
    return '$_temp0';
  }

  @override
  String get volumeLabel => 'Workout weight';

  @override
  String get todayFree => 'FREE WORKOUT';

  @override
  String get todayFreeBody => 'No routine assigned today. Pick one in Workouts.';

  @override
  String get hello => 'Hi';

  @override
  String helloName(Object name) {
    return 'Hi, $name';
  }

  @override
  String get reminders => 'Reminders';

  @override
  String todayDay(Object name) {
    return '$name DAY';
  }

  @override
  String streakTitle(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days DAYS',
      one: '1 DAY',
    );
    return '$_temp0';
  }

  @override
  String get streakSub => 'Streak active. Don’t let go.';

  @override
  String get inProgress => 'IN PROGRESS';

  @override
  String todayMeta(Object exercises, Object min, Object sets) {
    return '$exercises exercises · $min min · $sets sets';
  }

  @override
  String get continueWorkout => 'CONTINUE';

  @override
  String get weekVolume => 'Weight lifted';

  @override
  String get prLabel => 'Latest PR';

  @override
  String prOf(Object name) {
    return 'PR $name';
  }

  @override
  String get footerTagline => 'Go deep. Lift hard.';

  @override
  String get restDayKicker => 'TODAY IS';

  @override
  String get restDayTitle => 'REST.';

  @override
  String get restDayBody => 'Muscle grows when you rest.';

  @override
  String get trainAnyway => 'TRAIN ANYWAY';

  @override
  String get startWorkout => 'START';

  @override
  String get last7Days => 'Last 7 days';

  @override
  String get last12Weeks => 'Last 12 weeks';

  @override
  String get last12Months => 'Last 12 months';

  @override
  String get progressTitle => 'PROGRESS';

  @override
  String get noProgressTitle => 'No data yet';

  @override
  String get noProgressBody => 'Log your first session and you’ll see how you’re improving here.';

  @override
  String get week => 'Week';

  @override
  String get month => 'Month';

  @override
  String get year => 'Year';

  @override
  String bestSetOf(Object name) {
    return '$name · BEST SET';
  }

  @override
  String get todayShort => 'TODAY';

  @override
  String get sessionsLabel => 'Sessions';

  @override
  String vsPrevious(Object n) {
    return '$n vs previous';
  }

  @override
  String get consistency => 'Consistency';

  @override
  String bestStreakN(Object n) {
    return 'best streak $n d';
  }

  @override
  String get volumePerDay => 'WEIGHT LIFTED PER DAY';

  @override
  String unlockedOf(Object n, Object total) {
    return '$n of $total unlocked';
  }

  @override
  String get achievementsTitle => 'ACHIEVEMENTS';

  @override
  String unlockedOn(Object date) {
    return 'Unlocked on $date';
  }

  @override
  String get locked => 'Locked';

  @override
  String get lastAchievement => 'LATEST ACHIEVEMENT';

  @override
  String get nextAchievement => 'NEXT ACHIEVEMENT';

  @override
  String get athlete => 'Athlete';

  @override
  String levelDays(Object level, Object days) {
    return '$level · $days days/wk';
  }

  @override
  String streakTag(Object n) {
    return 'STREAK $n';
  }

  @override
  String sessionsTag(Object n) {
    return '$n SESSIONS';
  }

  @override
  String get settings => 'SETTINGS';

  @override
  String get restNotifications => 'Rest alerts';

  @override
  String get sounds => 'Sounds';

  @override
  String get vibration => 'Vibration';

  @override
  String get defaultRest => 'Default rest';

  @override
  String get trainingDays => 'Training days';

  @override
  String get exportCsv => 'Export data (CSV)';

  @override
  String get localBackup => 'Local backup';

  @override
  String get comingPhase2 => 'Coming in phase 2.';

  @override
  String get profileFooter => 'SQWAT 1.0 · Your data lives on this phone.';

  @override
  String get progressPrs => 'YOUR RECORDS';

  @override
  String get progressCalendar => 'CALENDAR';

  @override
  String get progressHistory => 'HISTORY';

  @override
  String historySets(Object n) {
    return '$n sets';
  }

  @override
  String get errorTitle => 'SOMETHING WENT WRONG';

  @override
  String get errorBody => 'You lost nothing: your sets are already saved. Try again.';

  @override
  String get retry => 'TRY AGAIN';

  @override
  String get backHome => 'BACK TO HOME';

  @override
  String get testSound => 'Test sound';

  @override
  String get testVibration => 'Test vibration';

  @override
  String get testAction => 'TEST';

  @override
  String get comingSoon => 'Coming soon';

  @override
  String get tabDemo => 'Demo';

  @override
  String get tabTech => 'Technique';

  @override
  String get demoHint => 'Loop on · tap a frame to jump to that step';

  @override
  String get demoHintOff => 'Loop off · tap a frame to jump to that step';

  @override
  String get mapLegendPrimary => 'Primary';

  @override
  String get mapLegendSecondary => 'Secondary';

  @override
  String get mapLegendNone => 'Not worked';

  @override
  String get mapFront => 'FRONT';

  @override
  String get mapBack => 'BACK';

  @override
  String get breathing => 'Breathing';

  @override
  String mistakeWhy(Object why) {
    return 'Why: $why';
  }

  @override
  String get play => 'Play';

  @override
  String get pause => 'Pause';

  @override
  String get loopToggle => 'Loop';

  @override
  String demoSpeed(Object x) {
    return 'Speed $x';
  }

  @override
  String get timedNote => 'For this exercise, reps are seconds.';

  @override
  String get timedTitle => 'Timed';

  @override
  String get streakDetailTitle => 'Streak';

  @override
  String streakDaysBig(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'DAYS|OF STREAK',
      one: 'DAY|OF STREAK',
    );
    return '$_temp0';
  }

  @override
  String streakRecord(Object n) {
    return 'record: $n';
  }

  @override
  String get last5Weeks => 'Last 5 weeks';

  @override
  String get rules => 'Rules';

  @override
  String get ruleTrain => 'Training or resting on a planned day counts.';

  @override
  String get ruleMiss => 'Skipping a planned workout day breaks it.';

  @override
  String get ruleFreeze => '1 freeze per month to save it.';

  @override
  String get freezeAvailable => 'This month’s freeze: available. It’s only used if you miss a day.';

  @override
  String get freezeUsed => 'This month’s freeze: already used.';

  @override
  String get achievementUnlocked => 'ACHIEVEMENT UNLOCKED';

  @override
  String get achievementContinue => 'Continue';

  @override
  String get menuDuplicate => 'Duplicate';

  @override
  String get oneTap => '1 tap';

  @override
  String get copyToDays => 'Copy to other days';

  @override
  String get startNow => 'Start now';

  @override
  String get changeRoutine => 'Change routine';

  @override
  String get markRest => 'Mark as rest';

  @override
  String get clearDay => 'Leave unassigned';

  @override
  String get withUndo => 'with undo';

  @override
  String get deleteMenu => 'Delete';

  @override
  String get copyToDaysTitle => 'COPY TO OTHER DAYS';

  @override
  String get copyHint => 'Tap the days. It’s copied as is.';

  @override
  String alreadyHave(Object days) {
    return '$days already have this routine';
  }

  @override
  String copyToDay(Object day) {
    return 'COPY TO $day';
  }

  @override
  String copyToNDays(int n) {
    return 'COPY TO $n DAYS';
  }

  @override
  String get copyPickDays => 'PICK DAYS';

  @override
  String routineDuplicated(Object name) {
    return '“$name” duplicated';
  }

  @override
  String copiedToDays(Object days) {
    return 'Copied to $days';
  }

  @override
  String get confirmOnlyHere => 'We only ask for confirmation in this case.';

  @override
  String get deleteRoutineQBig => 'DELETE ROUTINE?';

  @override
  String get advancedSettings => 'ADVANCED SETTINGS';

  @override
  String get weightLabel => 'WEIGHT';

  @override
  String get repRange => 'REP RANGE';

  @override
  String get advRest => 'REST';

  @override
  String get supersetLabel => 'SUPERSET';

  @override
  String get supersetNo => 'No';

  @override
  String get supersetNext => 'With next';

  @override
  String get noteHint => 'Note: grip, tempo, pause…';

  @override
  String lastTime(Object kg) {
    return 'Last time: $kg kg';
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
  String get removeExercise => 'Remove exercise';

  @override
  String get summaryTitle => 'Summary';

  @override
  String get sumDuration => 'DURATION';

  @override
  String get sumSets => 'SETS';

  @override
  String get volumeEst => 'EST. KG';

  @override
  String get musclesWorked => 'MUSCLES WORKED';

  @override
  String get saveRoutineBig => 'SAVE ROUTINE';

  @override
  String get minUnit => 'min';

  @override
  String get tonUnit => 't';

  @override
  String get bodyKicker => 'BODY MEASUREMENTS';

  @override
  String get tabWeight => 'Weight';

  @override
  String get tabMeasures => 'Measurements';

  @override
  String get tabPhotos => 'Photos';

  @override
  String get weightTitle => 'WEIGHT';

  @override
  String get measuresTitle => 'MEASUREMENTS';

  @override
  String get photosTitle => 'PHOTOS';

  @override
  String get currentLabel => 'CURRENT';

  @override
  String trend30(Object delta) {
    return '$delta KG / 30 D';
  }

  @override
  String get todayWord => 'Today';

  @override
  String get todayUpper => 'TODAY';

  @override
  String get monthsShort => 'Jan,Feb,Mar,Apr,May,Jun,Jul,Aug,Sep,Oct,Nov,Dec';

  @override
  String get logWeight => 'LOG WEIGHT';

  @override
  String get logWeightTitle => 'Your weight today';

  @override
  String get logMeasures => 'LOG MEASUREMENTS';

  @override
  String get logMeasuresTitle => 'Today’s measurements';

  @override
  String get saveBig => 'SAVE';

  @override
  String get noWeightTitle => 'You haven’t weighed yourself yet';

  @override
  String get noWeightBody =>
      'Weigh yourself fasting, 2–3 times a week. The line shows your 7-day average.';

  @override
  String lastMeasure(Object date) {
    return 'Last measurement: $date · every 2 weeks';
  }

  @override
  String get noMeasures => 'Measure waist, chest, arm, thigh, hip and neck every 2 weeks.';

  @override
  String get partCintura => 'WAIST';

  @override
  String get partPecho => 'CHEST';

  @override
  String get partBrazo => 'ARM';

  @override
  String get partMuslo => 'THIGH';

  @override
  String get partCadera => 'HIP';

  @override
  String get partCuello => 'NECK';

  @override
  String get weightDeleted => 'Entry deleted';

  @override
  String get bodyEntry => 'Body measurements';

  @override
  String get bodyEntryHint => 'Weight, measurements and photos';

  @override
  String get trendHint => '7-day average';

  @override
  String get compareLabel => 'COMPARE';

  @override
  String allPhotos(int n) {
    return 'ALL · $n';
  }

  @override
  String get onlyThisPhone => 'Only on this phone';

  @override
  String get addPhoto => 'Add photo';

  @override
  String get takePhoto => 'Take photo';

  @override
  String get fromGallery => 'Choose from gallery';

  @override
  String get noPhotosTitle => 'Your first photo';

  @override
  String get noPhotosBody =>
      'Same light, same pose, every 2 weeks. Photos stay only on this phone.';

  @override
  String get deletePhotoQ => 'Delete this photo?';

  @override
  String get photoDeleted => 'Photo deleted';

  @override
  String get deleteWord => 'DELETE';

  @override
  String get cancelWord => 'CANCEL';

  @override
  String get noSpaceTitle => 'OUT OF SPACE.';

  @override
  String get noSpaceBody => 'We can’t save new photos.\nYour sets are still being saved.';

  @override
  String get freeSpace => 'FREE UP SPACE';

  @override
  String get later => 'LATER';

  @override
  String get fullWord => 'FULL';

  @override
  String get vsWord => 'VS';

  @override
  String get photoSaved => 'Photo saved';

  @override
  String get photoPickError => 'The camera couldn’t open';

  @override
  String get setAsAfter => 'Tap a thumbnail to compare it';

  @override
  String dayMonthUpper(int d, String m) {
    return '$d $m';
  }

  @override
  String get notifTitle => 'Notifications';

  @override
  String get notifPresetLabel => 'Preset · 1 tap';

  @override
  String get notifPresetFew => 'Few';

  @override
  String get notifPresetNormal => 'Normal';

  @override
  String get notifPresetAll => 'All';

  @override
  String get notifPresetCustom => 'Custom';

  @override
  String get notifTypeReminder => 'Workout reminder';

  @override
  String get notifTypeRest => 'Rest over';

  @override
  String get notifTypeStreak => 'Streak at risk';

  @override
  String get notifTypePr => 'PR achieved';

  @override
  String get notifTypeWeekly => 'Weekly summary';

  @override
  String get notifTypeRecovery => 'Recovery tip';

  @override
  String get notifSubRest => 'Vibration + sound';

  @override
  String get notifSubStreak => '21:00 if you didn’t train';

  @override
  String get notifSubPr => 'With a Share button';

  @override
  String get notifSubWeekly => 'Sunday 20:00';

  @override
  String get notifSubRecovery => 'When you’re ready';

  @override
  String notifSubReminderNoDays(Object time) {
    return 'No days in the plan · $time';
  }

  @override
  String get notifQuiet => 'Quiet hours';

  @override
  String notifPresetNote(Object preset, Object on, Object total) {
    return '\"$preset\": $on of $total active. Change one and it switches to Custom.';
  }

  @override
  String notifCustomNote(Object on, Object total) {
    return 'Custom: $on of $total active. Tap a preset to go back.';
  }

  @override
  String get notifReminderTime => 'Reminder time';

  @override
  String get notifDenied => 'Turn on SQWAT notifications in Android settings to receive alerts.';

  @override
  String notifRemTitle(Object routine) {
    return 'Today is $routine';
  }

  @override
  String notifRemBody(Object time, Object count) {
    return '$time · $count exercises';
  }

  @override
  String get notifRemTitleGeneric => 'Today is a workout day';

  @override
  String notifRemBodyGeneric(Object time) {
    return '$time · Your plan is waiting';
  }

  @override
  String get notifActStart => 'START';

  @override
  String get notifActSnooze => 'SNOOZE 1 H';

  @override
  String get notifStreakTitle => 'Streak at risk';

  @override
  String notifStreakBody(Object days) {
    return '$days days. Train today or use your freeze.';
  }

  @override
  String get notifActTrain => 'TRAIN';

  @override
  String get notifWeeklyTitle => 'Weekly summary';

  @override
  String get notifWeeklyBody => 'Check your week: workouts, weight lifted and PRs.';

  @override
  String get notifActWeekly => 'VIEW SUMMARY';

  @override
  String get notifQuietFrom => 'From';

  @override
  String get notifQuietTo => 'To';

  @override
  String get backupTitle => 'Backup';

  @override
  String get backupLast => 'Last backup';

  @override
  String get backupNever => 'No backups yet';

  @override
  String backupToday(Object time) {
    return 'Today · $time';
  }

  @override
  String get backupCreate => 'Create backup now';

  @override
  String get backupCreateSub => 'Saves a file to your phone';

  @override
  String get backupRestore => 'Restore backup';

  @override
  String get backupRestoreSub => 'Replaces your current data';

  @override
  String get backupCsv => 'Export CSV';

  @override
  String get backupCsvSub => 'Sets, sessions and measurements';

  @override
  String get backupAuto => 'Automatic weekly backup';

  @override
  String get backupAutoSub => 'Sundays 22:00';

  @override
  String get backupNoCloud => 'No cloud: you control your data.';

  @override
  String get backupSaved => 'Backup saved';

  @override
  String get csvSaved => 'CSV exported';

  @override
  String get backupInvalid => 'That file isn’t a SQWAT backup.';

  @override
  String get backupTooNew =>
      'This backup is from a newer version of SQWAT. Update the app to restore it.';

  @override
  String get backupConfirmTitle => 'Restore this backup?';

  @override
  String backupConfirmBody(Object date) {
    return 'All your current data will be replaced with the data in the backup ($date).';
  }

  @override
  String get backupConfirmOk => 'RESTORE';

  @override
  String get restoringTitle => 'Restoring';

  @override
  String restoringProgress(Object pct, Object done, Object total) {
    return '$pct% · $done of $total sessions';
  }

  @override
  String get restoreStepVerified => 'File verified';

  @override
  String get restoreStepRoutines => 'Routines and exercises';

  @override
  String get restoreStepSessions => 'Sessions and sets';

  @override
  String get restoreStepBody => 'Measurements and photos';

  @override
  String get restoringDontClose => 'Don’t close the app.';

  @override
  String get restoreDone => 'Backup restored';

  @override
  String get restoreFailed => 'Couldn’t restore. Your data hasn’t been touched.';

  @override
  String backupDateDay(Object day, Object time) {
    return '$day · $time';
  }

  @override
  String get themeTitle => 'Theme';

  @override
  String get themeAppearance => 'Appearance';

  @override
  String get themeDark => 'Dark';

  @override
  String get themeLight => 'Light';

  @override
  String get themeAccent => 'Accent';

  @override
  String get themeFollowSystem => 'Follow system theme';

  @override
  String get themeSystem => 'System';

  @override
  String get prsEmptyKicker => 'Personal bests';

  @override
  String get prsEmptyTitle => 'Records';

  @override
  String get prsEmptyHeadline => 'Your first PR is waiting';

  @override
  String get prsEmptyBody => 'Log sets and your bests will show up here.';

  @override
  String prsActive(Object n) {
    return '$n active records';
  }

  @override
  String get prsTitle => 'Your PRs';

  @override
  String get todayLower => 'today';

  @override
  String get prNew => 'NEW';

  @override
  String get bodyweightShort => 'BW';

  @override
  String get calendarTitle => 'Calendar';

  @override
  String get calendarTrained => 'Trained';

  @override
  String get calendarRest => 'Rest';

  @override
  String get calendarNone => 'No record';

  @override
  String calendarSessionsIn(Object m) {
    return 'SESSIONS $m';
  }

  @override
  String calendarVsPrev(Object d, Object m) {
    return '$d vs $m';
  }

  @override
  String get currentStreak => 'CURRENT STREAK';

  @override
  String get daysUnit => 'days';

  @override
  String historyCount(Object n) {
    return '$n sessions';
  }

  @override
  String get historyTitle => 'History';

  @override
  String get freeWorkout => 'Free workout';

  @override
  String get progressPrsTile => 'Records';

  @override
  String progressPrsHint(Object n) {
    return '$n personal bests';
  }

  @override
  String get progressCalendarTile => 'Calendar';

  @override
  String progressCalendarHint(Object n) {
    return '$n sessions this month';
  }

  @override
  String get progressHistoryTile => 'History';

  @override
  String progressHistoryHint(Object n) {
    return '$n sessions in total';
  }

  @override
  String get plansKicker => 'Pick one and go · Automatic progression';

  @override
  String get plansTitle => 'Plans';

  @override
  String get planActiveTag => 'Active';

  @override
  String get planTagPopular => 'Popular';

  @override
  String planMeta(Object days, Object kg) {
    return '$days days · +$kg kg/week';
  }

  @override
  String planWeeksDays(Object weeks, Object days) {
    return '$weeks weeks · $days days';
  }

  @override
  String get planAutoProgression => 'AUTOMATIC PROGRESSION';

  @override
  String planProgressionRule(Object kg) {
    return '+$kg kg if you complete every rep.';
  }

  @override
  String planDeloadRule(Object weeks, Object pct) {
    return 'Deload in week $weeks ($pct %).';
  }

  @override
  String get planProgressionOff => 'No increases: you repeat the same weight every week.';

  @override
  String get planTypicalWeek => 'TYPICAL WEEK';

  @override
  String get planLoadPerWeek => 'LOAD PER WEEK';

  @override
  String get planStart => 'START PLAN';

  @override
  String get planSwitchTitle => 'Switch plans?';

  @override
  String planSwitchBody(Object name) {
    return 'You’ll leave $name. Your routines and sessions stay.';
  }

  @override
  String get planSwitchOk => 'SWITCH';

  @override
  String planWeekOf(Object week, Object total) {
    return 'Week $week/$total';
  }

  @override
  String get planThisWeek => 'THIS WEEK';

  @override
  String get planDeloadBadge => 'DELOAD';

  @override
  String planBumpedTitle(Object kg) {
    return 'We added +$kg kg: you completed';
  }

  @override
  String get planBumpedBody => 'every set last week.';

  @override
  String get planKeptTitle => 'We’re keeping the weight:';

  @override
  String get planKeptBody => 'complete every rep and we’ll go up.';

  @override
  String get planFirstTitle => 'Week 1: find your weight.';

  @override
  String get planFirstBody => 'If you complete every rep, we’ll increase it automatically.';

  @override
  String get planDeloadTitle => 'Deload week (−10 %):';

  @override
  String get planDeloadBody => 'recover and come back stronger.';

  @override
  String planStartDay(Object day) {
    return 'START $day';
  }

  @override
  String get planAllDone => 'WEEK COMPLETE';

  @override
  String get planAbandon => 'Quit plan';

  @override
  String get planAbandoned => 'Plan quit';

  @override
  String get planEditTitle => 'PROGRESSION';

  @override
  String get planIncrement => 'Increase per week';

  @override
  String get planDeloadPct => 'Deload';

  @override
  String get planEditHint => 'Applied when each week closes. Nothing is mandatory.';

  @override
  String get plansTileTitle => 'Plans';

  @override
  String get plansTileHint => 'Programs that increase the weight for you';

  @override
  String planActiveTileHint(Object name, Object week, Object total) {
    return '$name · week $week/$total';
  }

  @override
  String get planFinished => 'Plan finished!';

  @override
  String get and => ' and ';

  @override
  String get toolsKicker => 'Calculate without leaving your workout';

  @override
  String get toolsTitle => 'Tools';

  @override
  String get toolOneRm => '1RM';

  @override
  String get toolOneRmHint => 'Estimate your max';

  @override
  String get toolPlates => 'Plates';

  @override
  String get toolPlatesHint => 'What to load on the bar';

  @override
  String get toolWarmup => 'Warm-up';

  @override
  String get toolWarmupHint => 'Ramp-up sets';

  @override
  String get toolRest => 'Rest';

  @override
  String get toolRestHint => 'Free timer';

  @override
  String get toolsLast => 'LAST CALCULATION';

  @override
  String toolsLastOneRm(Object sets, Object kg) {
    return '$sets → 1RM $kg kg';
  }

  @override
  String get oneRmTitle => '1RM calculator';

  @override
  String get oneRmEstimated => 'ESTIMATED 1RM';

  @override
  String get oneRmEpley => 'Epley';

  @override
  String get oneRmBrzycki => 'Brzycki';

  @override
  String get oneRmPercents => 'PERCENTAGES';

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
  String get oneRmUse => 'USE IN MY ROUTINE';

  @override
  String get oneRmUseTitle => 'WHICH EXERCISE?';

  @override
  String get oneRmUseEmpty => 'You don’t have routines with exercises yet.';

  @override
  String oneRmUsed(Object name, Object kg) {
    return '$name: $kg kg';
  }

  @override
  String get kgUnit => 'kg';

  @override
  String get repsUnit => 'reps';

  @override
  String get platesTitle => 'Plate calculator';

  @override
  String get platesBar => 'BAR';

  @override
  String get platesPerSide => 'PER SIDE';

  @override
  String get platesQuick => 'QUICK';

  @override
  String platesAvailable(Object list) {
    return 'Available plates: $list';
  }

  @override
  String get platesOnlyBar => 'Just the bar';

  @override
  String platesNotExact(Object kg) {
    return 'With your plates: $kg kg';
  }

  @override
  String get platesEditTitle => 'MY PLATES';

  @override
  String get platesEditHint => 'Tap to remove or add. Number = plates per side.';

  @override
  String get platesTarget => 'Total weight';

  @override
  String get warmupTitle => 'Warm-up';

  @override
  String get warmupTarget => 'TARGET';

  @override
  String get warmupWork => 'WORK';

  @override
  String warmupSets(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sets',
      one: '1 set',
    );
    return '$_temp0';
  }

  @override
  String get warmupScheme => 'SCHEME';

  @override
  String get warmupShort => 'Short';

  @override
  String get warmupStandard => 'Standard';

  @override
  String get warmupLong => 'Long';

  @override
  String get warmupAdd => 'ADD TO WORKOUT';

  @override
  String warmupAdded(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count warm-up sets added',
      one: '1 warm-up set added',
    );
    return '$_temp0';
  }

  @override
  String get warmupNoSession => 'Start a workout to add them.';

  @override
  String get warmupBarLetter => 'B';

  @override
  String get restToolTitle => 'Rest';

  @override
  String get restToolStart => 'START';

  @override
  String get restToolPause => 'PAUSE';

  @override
  String get restToolResume => 'RESUME';

  @override
  String get restToolReset => 'Reset';

  @override
  String get restToolDone => 'On to the next one!';

  @override
  String get tools => 'Tools';

  @override
  String get minus15 => '−15 s';

  @override
  String get plus15 => '+15 s';

  @override
  String get gymMode => 'Gym mode';

  @override
  String get gymTitle => 'GYM MODE';

  @override
  String gymSetOf(Object n, Object total) {
    return 'SET $n OF $total';
  }

  @override
  String get gymDone => 'DONE';

  @override
  String get gymNext => 'NEXT';

  @override
  String gymNextLine(Object name, Object sets, Object reps) {
    return '$name · $sets × $reps';
  }

  @override
  String get gymFinish => 'FINISH';

  @override
  String gymPrev(Object list) {
    return 'Previous: $list';
  }

  @override
  String gymPlatesLine(Object list) {
    return '$list per side';
  }

  @override
  String get gymSee => 'View';

  @override
  String get gymRightHand => 'Right hand';

  @override
  String get gymLeftHand => 'Left hand';

  @override
  String get gymHand => 'HAND';

  @override
  String get gymLeft => 'Left';

  @override
  String get gymRight => 'Right';

  @override
  String get gymScreenOn => 'Screen always on';

  @override
  String get gymScreenOnHint => 'Gym mode only';

  @override
  String get gymVibration => 'Vibration';

  @override
  String get gymVibrationHint => 'When a set and rest finish';

  @override
  String get gymSound => 'Sound';

  @override
  String get gymSoundHint => '3-2-1 beep at the end';

  @override
  String get gymAutoLock => 'Auto lock';

  @override
  String get gymAutoLockHint => 'After tapping DONE';

  @override
  String get gymReady => 'READY';

  @override
  String gymRestKicker(Object name, Object n) {
    return '$name · SET $n DONE';
  }

  @override
  String gymRestOf(Object clock) {
    return 'OF $clock';
  }

  @override
  String get gymSkip => 'SKIP';

  @override
  String gymRestNext(Object label) {
    return 'NEXT · $label';
  }

  @override
  String gymRestNextSet(Object n, Object kg, Object reps) {
    return 'SET $n · $kg × $reps';
  }

  @override
  String get gymLocked => 'SCREEN LOCKED';

  @override
  String get gymLockHint => 'Hold for 1 s to unlock';

  @override
  String get gymLockPocket => 'Taps from your pocket don’t count as sets.';

  @override
  String get gymLock => 'Lock screen';

  @override
  String get gymSettings => 'Mode settings';

  @override
  String get gymPlatesTitle => 'PLATES';

  @override
  String gymPlatesMeta(Object kg, Object bar) {
    return '$kg KG · BAR $bar';
  }

  @override
  String get gymPlatesFoot => 'Per side · tap outside to close';

  @override
  String get gymAllDone => 'WORKOUT COMPLETE!';

  @override
  String get gymBodyweight => 'Bodyweight';

  @override
  String get gymExit => 'Exit gym mode';

  @override
  String get swapTitle => 'SWAP EXERCISE';

  @override
  String get swapSub => 'Same muscle and equipment available';

  @override
  String get swapToday => 'Today only';

  @override
  String get swapAlways => 'Always';

  @override
  String get swapBest => 'BEST';

  @override
  String get swapSearch => 'Search for another exercise…';

  @override
  String get swapFoot => '1 tap to swap. Suggested weight based on your history.';

  @override
  String get swapEmpty => 'No similar alternatives. Search for another exercise.';

  @override
  String swapDone(Object name) {
    return 'Switched to $name';
  }

  @override
  String swapDoneAlways(Object name) {
    return 'Switched to $name in the routine too';
  }

  @override
  String get swapTooltip => 'Swap exercise';

  @override
  String swappedFromTag(Object name) {
    return 'INSTEAD OF $name';
  }

  @override
  String get progTag => 'PROGRESSION';

  @override
  String get progAccept => 'ACCEPT';

  @override
  String get progIgnore => 'IGNORE';

  @override
  String progUp(Object kg) {
    return 'GO UP TO $kg KG';
  }

  @override
  String progDown(Object kg) {
    return 'GO DOWN TO $kg KG';
  }

  @override
  String progDid(Object sets, Object reps, Object kg) {
    return 'You did $sets × $reps with $kg kg';
  }

  @override
  String get progFailed => '2 sessions without completing the reps';

  @override
  String progFoot(Object kg) {
    return 'Accepting updates all sets. Ignoring keeps $kg kg.';
  }

  @override
  String progDelta(Object d) {
    return '$d kg';
  }

  @override
  String get progTitle => 'Automatic progression';

  @override
  String get progSuggest => 'Suggest increases';

  @override
  String get progSuggestSub => 'On by default';

  @override
  String get progWhen => 'WHEN TO INCREASE';

  @override
  String get progAllReps => 'When you complete every rep';

  @override
  String get progRecommended => 'Recommended';

  @override
  String get progRir2 => 'With RIR 2 or more';

  @override
  String get progRir2Sub => 'If you log effort';

  @override
  String get progHowMuch => 'HOW MUCH TO INCREASE';

  @override
  String get progUpper => 'Upper body';

  @override
  String get progLower => 'Lower body';

  @override
  String get progDumbbell => 'Dumbbells';

  @override
  String get progDeload => 'Drop 10% after 2 failures';

  @override
  String get progDeloadSub => 'If you don’t complete the reps';

  @override
  String get progNote => 'Nothing is mandatory: every suggestion can be ignored.';

  @override
  String progAccepted(Object kg) {
    return 'Increase accepted: $kg kg';
  }

  @override
  String get musclesTitle => 'Sets per muscle';

  @override
  String get musclesThisWeek => 'This week';

  @override
  String get musclesLastWeek => 'Last week';

  @override
  String get musclesLegendHigh => '10+ sets';

  @override
  String get musclesLegendMid => '5–9';

  @override
  String get musclesLegendLow => 'Under 5';

  @override
  String get musclesCardTitle => 'SETS PER MUSCLE · WEEK';

  @override
  String musclesLow(Object muscle, Object n) {
    return '$muscle is low this week. Today adds $n sets.';
  }

  @override
  String get musclesEmpty => 'No sets this week yet. Train and you’ll see your map.';

  @override
  String get musclesTile => 'Sets per muscle';

  @override
  String musclesTileHint(Object n) {
    return '$n sets this week';
  }

  @override
  String get importTitle => 'Import history';

  @override
  String get importHeadline => 'Bring your workouts';

  @override
  String get importLead =>
      'Your records and progress come with you. Everything stays on this phone.';

  @override
  String get importCsvExported => 'CSV file exported';

  @override
  String get importOther => 'Other CSV';

  @override
  String get importOtherSub => 'We detect the columns';

  @override
  String get importHowStrong => 'How to export from Strong';

  @override
  String get importHowStrongPath => 'Profile > Settings > Export data.';

  @override
  String get importHowHint => 'Save the .csv and choose it here.';

  @override
  String get importHowHevy => 'How to export from Hevy';

  @override
  String get importHowHevyPath => 'Profile > Settings > Export and back up.';

  @override
  String get importHowCsv => 'Which columns you need';

  @override
  String get importHowCsvPath => 'Date, Exercise, Weight and Reps.';

  @override
  String get importHowCsvHint => 'RPE and set type are optional.';

  @override
  String get importPick => 'Choose file';

  @override
  String get importBadFile =>
      'We don’t recognize that file. Choose a .csv with date, exercise and reps.';

  @override
  String get importFailed => 'Couldn’t import. Nothing was changed.';

  @override
  String get importPreviewTitle => 'Preview';

  @override
  String importDetected(Object source, Object size) {
    return 'Detected: $source · $size';
  }

  @override
  String get importWorkouts => 'workouts';

  @override
  String get importExercises => 'exercises';

  @override
  String get importSince => 'since';

  @override
  String get importColumns => 'Columns · auto';

  @override
  String get importColDate => 'Date';

  @override
  String get importColExercise => 'Exercise';

  @override
  String get importColWeight => 'Weight (kg)';

  @override
  String get importColReps => 'Reps';

  @override
  String get importColRpe => 'RIR (converted)';

  @override
  String get importColType => 'Set type';

  @override
  String get importColWorkout => 'Workout';

  @override
  String get importColEnd => 'End';

  @override
  String get importExercisesLabel => 'Exercises';

  @override
  String importLinked(int n) {
    return '$n linked';
  }

  @override
  String importUnlinked(int n) {
    return '$n unlinked';
  }

  @override
  String get importReview => 'Review';

  @override
  String get importUnlinkedHint => 'Unlinked ones are created as your own exercises.';

  @override
  String importRun(int n) {
    return 'Import $n workouts';
  }

  @override
  String get importDoneTitle => 'Imported';

  @override
  String get importDoneSub => 'Your history is now in SQWAT.';

  @override
  String get importRecords => 'records';

  @override
  String importYears(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n years', one: '1 year');
    return '$_temp0';
  }

  @override
  String get importYearsLabel => 'of data';

  @override
  String get importDoneNote => 'Progression and PRs now use this data.';

  @override
  String get importSeeProgress => 'See progress';

  @override
  String get importFinish => 'Done';

  @override
  String get backupImport => 'Import from Strong or Hevy';

  @override
  String get backupImportSub => 'Bring your history from a CSV';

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
    return '$n sets';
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
  String get shareSessionDone => 'SESSION COMPLETE';

  @override
  String get shareDuration => 'DURATION';

  @override
  String get shareVolume => 'WORKOUT KG';

  @override
  String get shareSetsLabel => 'SETS';

  @override
  String get shareRecords => 'RECORDS';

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
    return '$n SETS';
  }

  @override
  String get shareNewPr => 'NEW PR';

  @override
  String get shareAchievementUnlocked => 'ACHIEVEMENT UNLOCKED';

  @override
  String get shareStreakDays => 'STREAK DAYS';

  @override
  String shareStreakRecord(int record, int week) {
    return 'Record: $record · Week $week';
  }

  @override
  String get shareWorkoutTitle => 'Share workout';

  @override
  String get shareOptionsTitle => 'Options';

  @override
  String get shareAchievementTitle => 'Share achievement';

  @override
  String get shareStreakTitle => 'Share streak';

  @override
  String get shareTplPoster => 'Poster';

  @override
  String get shareTplStats => 'Stats';

  @override
  String get shareTplMinimal => 'Minimal';

  @override
  String get shareTplStreak => 'Streak';

  @override
  String get sharePost => 'Post 4:5';

  @override
  String get shareStory => 'Story 9:16';

  @override
  String get shareOptionsCta => 'OPTIONS';

  @override
  String get shareCta => 'SHARE';

  @override
  String get shareFooter => '1 tap: template · 1 tap: share';

  @override
  String get shareShowWeight => 'Show weight';

  @override
  String get sharePrBadge => 'PR badge';

  @override
  String get shareBgLabel => 'BACKGROUND';

  @override
  String get shareBgVolt => 'Volt';

  @override
  String get shareBgInk => 'Ink';

  @override
  String get shareTemplateLabel => 'TEMPLATE';

  @override
  String get shareSheetTitle => 'SHARE';

  @override
  String get shareToInstagram => 'Instagram';

  @override
  String get shareToStories => 'Stories';

  @override
  String get shareToWhatsapp => 'WhatsApp';

  @override
  String get shareToX => 'X';

  @override
  String get shareToSave => 'Save';

  @override
  String get shareToMore => 'More';

  @override
  String get shareFondoVolt => 'Volt background';

  @override
  String get shareFondoInk => 'Ink background';

  @override
  String get shareAchievementNote => 'Generated when unlocked. Nothing to edit.';

  @override
  String get shareAchievementCta => 'SHARE ACHIEVEMENT';

  @override
  String get shareStreakCta => 'SHARE STREAK';

  @override
  String get shareSaved => 'Image saved to your gallery';

  @override
  String shareNotInstalled(Object app) {
    return '$app isn’t installed. Try More.';
  }

  @override
  String get shareFailed => 'Couldn’t share. Try More.';

  @override
  String get recoveryTitle => 'Recovery';

  @override
  String get recoveryReady => 'Ready';

  @override
  String get recoveryRecovering => 'Recovering';

  @override
  String get recoveryFatigued => 'Fatigued';

  @override
  String get recoveryCheckin => 'CHECK-IN · 1 TAP';

  @override
  String get recoverySleep => 'SLEEP';

  @override
  String get recoveryEnergy => 'ENERGY';

  @override
  String recoverySleepValue(int h, int m) {
    return '$h h $m';
  }

  @override
  String recoverySleepHours(int h) {
    return '$h h';
  }

  @override
  String get recoverySleepTap => 'Tap';

  @override
  String get recoverySuggestKicker => 'WHAT TO TRAIN TODAY';

  @override
  String recoveryReadyOne(Object muscles) {
    return '$muscles is ready';
  }

  @override
  String recoveryReadyMany(Object muscles) {
    return '$muscles are ready';
  }

  @override
  String get recoveryAnd => ' and ';

  @override
  String get recoveryRestTitle => 'ACTIVE REST';

  @override
  String get recoveryRestBody => 'Almost everything is recovering. Mobility or light cardio.';

  @override
  String get recoveryWeekly => 'WEEKLY LOAD';

  @override
  String get recoveryLoadLow => 'LOW';

  @override
  String get recoveryLoadNormal => 'NORMAL';

  @override
  String get recoveryLoadHigh => 'HIGH';

  @override
  String recoveryWeekLabel(int n) {
    return 'W$n';
  }

  @override
  String get recoveryDeloadTitle => 'DELOAD WEEK';

  @override
  String recoveryDeloadBody(int n, int pct) {
    return 'High load for $n weeks.\nSuggestion: −$pct% sets.';
  }

  @override
  String get recoveryApply => 'APPLY';

  @override
  String recoveryDeloadApplied(int pct) {
    return 'Deload applied: −$pct% sets for 7 days';
  }

  @override
  String get recoveryNotice =>
      'Guidance only: calculated from your sets, sleep and energy. Not medical advice; listen to your body.';

  @override
  String recoveryEmptyTitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'TRAIN $n TIMES',
      one: 'TRAIN 1 TIME',
    );
    return '$_temp0';
  }

  @override
  String get recoveryEmptyBody => 'and you’ll see which muscles are ready.';

  @override
  String get recoveryEmptyKicker => 'MEANWHILE · HOW DID YOU SLEEP?';

  @override
  String recoveryStart(Object name) {
    return 'Start $name';
  }

  @override
  String get sleepTitle => 'Sleep';

  @override
  String get sleepHowMuch => 'HOW MUCH DID YOU SLEEP?';

  @override
  String get sleepHoursMax => '9 h+';

  @override
  String get sleepQuality => 'QUALITY';

  @override
  String get sleepQ1 => 'Poor';

  @override
  String get sleepQ2 => 'Fair';

  @override
  String get sleepQ3 => 'Good';

  @override
  String get sleepQ4 => 'Great';

  @override
  String get sleepBedWake => 'BED · WAKE UP';

  @override
  String get sleepPrefill => 'Prefilled with your average. Tap SAVE and done.';

  @override
  String sleepSaved(Object value) {
    return 'Sleep saved: $value';
  }

  @override
  String energySaved(int n) {
    return 'Energy $n of 5';
  }

  @override
  String energyLevel(int n) {
    return 'Energy $n';
  }

  @override
  String get recoveryTile => 'Recovery';

  @override
  String get recoveryTileHint => 'What to train today and your sleep';

  @override
  String get restRecoveryPlan => 'RECOVERY PLAN';

  @override
  String get restSleepRow => 'Sleep';

  @override
  String get restSleepEmpty => 'Tap to log';

  @override
  String get restSeeRecovery => 'VIEW RECOVERY';

  @override
  String widgetMeta(int n, int min) {
    return '$n ex · $min min';
  }

  @override
  String widgetVolume(Object t, Object delta) {
    return '$t t this week · $delta';
  }

  @override
  String widgetActiveMeta(int min, int sets) {
    return '$min min · $sets sets';
  }

  @override
  String get widgetContinue => 'CONTINUE';

  @override
  String get prNotifKicker => 'NEW PR';

  @override
  String get prNotifView => 'VIEW';

  @override
  String get pfKicker => 'Step 1 of 4 · All optional';

  @override
  String get pfTitle => 'Your profile|in 10 seconds';

  @override
  String get pfBody => 'We fine-tune suggested weights and your BMI. Swipe.';

  @override
  String get pfGender => 'Gender';

  @override
  String get genderMale => 'Male';

  @override
  String get genderFemale => 'Female';

  @override
  String get genderOther => 'Other';

  @override
  String get genderNone => 'Prefer not to say';

  @override
  String get pfAge => 'Age';

  @override
  String get pfHeight => 'Height';

  @override
  String get pfWeight => 'Weight';

  @override
  String get pfYears => 'years';

  @override
  String pfYearsN(int n) {
    return '$n years';
  }

  @override
  String get bmiTitle => 'Your BMI';

  @override
  String get bmiLow => 'Underweight';

  @override
  String get bmiNormal => 'Normal';

  @override
  String get bmiOver => 'Overweight';

  @override
  String get bmiObese => 'Obese';

  @override
  String get bmiBadgeLow => 'Underweight';

  @override
  String get bmiBadgeNormal => 'Normal';

  @override
  String get bmiBadgeOverLight => 'Slightly overweight';

  @override
  String get bmiBadgeOver => 'Overweight';

  @override
  String get bmiBadgeObese => 'Obese';

  @override
  String get bmiEmpty => 'Swipe height and weight to see it.';

  @override
  String get bmiNote => 'BMI is a guideline: it can’t tell muscle from fat.';

  @override
  String get bmiNote2 => 'You can change everything in Settings › Profile.';

  @override
  String get injKicker => 'Step 3 of 4';

  @override
  String get injTitle => 'Does anything|hurt?';

  @override
  String get injBody => 'Tap the areas. We adapt exercises and plans.';

  @override
  String get injFront => 'Front';

  @override
  String get injBack => 'Back';

  @override
  String get injNone => 'None';

  @override
  String injMore(int n) {
    return '+$n';
  }

  @override
  String get injWarn => '⚠ Guidance only. It doesn’t replace a doctor or physio.';

  @override
  String get zone_cuello => 'Neck';

  @override
  String get zone_hombro => 'Shoulder';

  @override
  String get zone_codo => 'Elbow';

  @override
  String get zone_muneca => 'Wrist';

  @override
  String get zone_cadera => 'Hip';

  @override
  String get zone_rodilla => 'Knee';

  @override
  String get zone_tobillo => 'Ankle';

  @override
  String get zone_lumbar => 'Lower back';

  @override
  String sideLeft(Object zone) {
    return '$zone L';
  }

  @override
  String sideRight(Object zone) {
    return '$zone R';
  }

  @override
  String sideLeftLong(Object zone) {
    return 'Left $zone';
  }

  @override
  String sideRightLong(Object zone) {
    return 'Right $zone';
  }

  @override
  String get sevLeve => 'Mild';

  @override
  String get sevModerada => 'Moderate';

  @override
  String get sevFuerte => 'Severe';

  @override
  String get sevLeveSub => 'Normal training';

  @override
  String get sevModeradaSub => 'I avoid heavy loads';

  @override
  String get sevFuerteSub => 'It hurts already';

  @override
  String get injAcute => 'Acute · recent';

  @override
  String get injChronic => 'Chronic · +6 wk';

  @override
  String get injAcuteShort => 'acute';

  @override
  String get injChronicShort => 'chronic';

  @override
  String get injSheetKicker => 'Selected area';

  @override
  String get injHowMuch => 'How much does it bother you?';

  @override
  String get injSince => 'Since when?';

  @override
  String injSheetNote(Object zone) {
    return 'We’ll flag exercises that load your $zone and suggest alternatives.';
  }

  @override
  String get injRemove => 'Remove area';

  @override
  String injLoadBadge(Object zone) {
    return '⚠ Loads your $zone';
  }

  @override
  String injCardTitle(Object zone, Object sev, Object since) {
    return 'You have $zone flagged ($sev, $since).';
  }

  @override
  String get injCardBody => 'If it hurts, lower the range or change the exercise.';

  @override
  String get injSeeZone => 'View my area ›';

  @override
  String get altTitle => 'Suggested alternatives';

  @override
  String altHint(Object zone) {
    return 'Less load on $zone';
  }

  @override
  String get altIdeal => 'Ideal';

  @override
  String get altCare => 'Use caution';

  @override
  String altNoLoad(Object muscle, Object zone) {
    return '$muscle · no load on $zone';
  }

  @override
  String altSomeLoad(Object muscle) {
    return '$muscle · moderate load';
  }

  @override
  String plansForMy(Object zone) {
    return 'For my $zone';
  }

  @override
  String planAdaptedHero(Object zone) {
    return '✓ Adapted to your $zone';
  }

  @override
  String get planTagAdapted => 'Adapted';

  @override
  String planTagLoads(Object zone) {
    return 'Loads $zone';
  }

  @override
  String planTagChanges(int n) {
    return '$n changes';
  }

  @override
  String get planTagChange1 => '1 change';

  @override
  String planChangedLine(int n, Object zone) {
    return '$n exercises changed for your $zone';
  }

  @override
  String planNoneLoad(Object zone) {
    return 'No exercise loads your $zone';
  }

  @override
  String injSwapToast(Object from, Object to, Object zone) {
    return 'We swapped $from for $to because of your $zone';
  }

  @override
  String get secMyBody => 'My body';

  @override
  String get rowQuickProfile => 'Quick profile';

  @override
  String get rowInjuries => 'Injuries and discomfort';

  @override
  String get rowTutorial => 'Watch tutorial';

  @override
  String get injuriesNoneValue => 'None';

  @override
  String get bodyPageTitle => 'Quick profile';

  @override
  String get injPageTitle => 'Injuries and discomfort';

  @override
  String get tut1Kicker => 'Welcome';

  @override
  String get tut1Title => 'Go deep.|Lift hard.';

  @override
  String get tut1Body => 'Log. Beat it. Repeat. We’ll explain the basics in 30 seconds.';

  @override
  String get tut2Kicker => 'Few taps';

  @override
  String get tut2Title => 'Train|without typing';

  @override
  String get tut2Body =>
      'Tap SET DONE and that’s it. We repeat your last weights and the rest timer starts on its own.';

  @override
  String get tut2Art => 'Set done';

  @override
  String get tut2Hint => '1 tap = 1 set';

  @override
  String get tut3Kicker => 'Weight lifted';

  @override
  String get tut3Title => 'Everything|you lifted';

  @override
  String get tut3Body => 'Formerly “weekly volume”. Adds weight × reps across all your sets.';

  @override
  String get tut3Formula => 'sets × reps × weight';

  @override
  String get tut4Kicker => '1RM';

  @override
  String get tut4Title => 'Your one|rep max';

  @override
  String get tut4Body =>
      'The weight you could lift just once. We estimate it without you having to test it.';

  @override
  String get tut4Use => 'Use it to pick weights: 75 % ≈ 76 kg';

  @override
  String get tut5Kicker => 'Streak and recovery';

  @override
  String get tut5Title => 'Consistency|and rest';

  @override
  String get tut5Body =>
      'Your streak counts completed weeks. The map shows which muscles are ready.';

  @override
  String get tutWeeks => 'Weeks';

  @override
  String tutStep(int n, int total, Object kicker) {
    return '$n/$total · $kicker';
  }

  @override
  String get tutStart => 'START';

  @override
  String get helpKicker => 'Help';

  @override
  String get helpExample => 'Example';

  @override
  String get helpOk => 'GOT IT';

  @override
  String get helpKgTitle => 'What is weight lifted?';

  @override
  String get helpKgBody =>
      'Everything you lifted: weight × reps for each set, added up. We used to call it “volume”.';

  @override
  String get helpKgFrom => '3 × 10 × 50';

  @override
  String get helpKgTo => '1,500 kg';

  @override
  String get helpKgFormula => 'sets × reps × weight · warm-ups don’t count';

  @override
  String get helpKgWhy => 'What’s it for? To see whether you moved more or less than last week.';

  @override
  String get helpRmTitle => 'What is 1RM?';

  @override
  String get helpRmBody =>
      'Your one-rep max: the heaviest weight you could lift just once. No need to test it, we estimate it.';

  @override
  String get helpRmFrom => '80 kg × 8';

  @override
  String get helpRmTo => '≈101 kg';

  @override
  String get helpRmFormula => 'Epley formula: weight × (1 + reps/30)';

  @override
  String get helpRmWhy =>
      'What’s it for? To choose weights (e.g. 75 %) and see if you’re progressing even when you change reps.';

  @override
  String get helpStreakTitle => 'What is a streak?';

  @override
  String get helpStreakBody =>
      'Consecutive weeks meeting your day goal. One weak day won’t break it: you have freezes.';

  @override
  String get helpStreakFrom => '4 of 4 days';

  @override
  String get helpStreakTo => '+1 wk';

  @override
  String get helpStreakFormula => 'Your goal is your days per week (Settings)';

  @override
  String get helpStreakWhy => 'What’s it for? Consistency is what makes you progress the most.';

  @override
  String get helpRecTitle => 'What is recovery?';

  @override
  String get helpRecBody =>
      'We estimate how long each muscle has rested based on your sets, days and sleep.';

  @override
  String get helpRecFrom => 'Legs yesterday';

  @override
  String get helpRecTo => '48 h';

  @override
  String get helpRecFormula => 'Red: fatigued · Amber: almost · Volt: ready';

  @override
  String get helpRecWhy => 'What’s it for? To choose what to train today without guessing.';

  @override
  String helpSemantic(Object term) {
    return 'Help: $term';
  }

  @override
  String get tutLeg => 'Legs';

  @override
  String get tutBack => 'Back';

  @override
  String get tutChest => 'Chest';

  @override
  String get stKicker => 'Share';

  @override
  String get stTitle => 'Choose a style';

  @override
  String get stTransparent => '▦ Transparent (PNG)';

  @override
  String get stWithBg => 'With background';

  @override
  String get stPreviewHint => 'Preview over transparent';

  @override
  String get stShowWeight => 'Show weight';

  @override
  String get stColor => 'Color';

  @override
  String get stColorVolt => 'Volt';

  @override
  String get stColorBone => 'Bone';

  @override
  String get stCta => 'Share PNG';

  @override
  String get stCtaBg => 'Share image';

  @override
  String get stMore => 'More styles';

  @override
  String get stName_minimal => 'Minimal';

  @override
  String get stName_heatmap => 'Heat map';

  @override
  String get stName_bigStats => 'Stats';

  @override
  String get stName_timeline => 'Line';

  @override
  String get stName_prCard => 'PR card';

  @override
  String get stName_weekCard => 'Weekly';

  @override
  String get stName_calendar => 'Calendar';

  @override
  String get stName_pngStat => 'Stat';

  @override
  String get stName_pngMetrics => 'Metrics';

  @override
  String get stName_pngList => 'List';

  @override
  String get stName_pngMuscles => 'Muscles';

  @override
  String get stName_pngStreak => 'Streak';

  @override
  String get stName_pngAchievement => 'Achievement';

  @override
  String get stName_pngPrSeal => 'PR seal';

  @override
  String get stName_pngWeek => 'Week';

  @override
  String get stCalInk => 'Ink background';

  @override
  String get stCalVolt => 'Volt background';

  @override
  String get stSets => 'Sets';

  @override
  String get stPrs => 'PRs';

  @override
  String get stTime => 'Time';

  @override
  String get stMuscleMap => 'Muscle map';

  @override
  String get stSetLine => 'Set line';

  @override
  String get stNewPr => 'New PR';

  @override
  String stPrMeta(int reps, Object kg) {
    return '$reps reps · estimated 1RM ≈ $kg kg';
  }

  @override
  String stPrMetaNoKg(int reps) {
    return '$reps reps · best set of the day';
  }

  @override
  String stPrCount(int n) {
    return '$n PRs today';
  }

  @override
  String stWeekN(int n) {
    return 'Week $n';
  }

  @override
  String get stMyWeek => 'My week';

  @override
  String get stKilosMoved => 'Weight lifted';

  @override
  String get stSessions => 'Workouts';

  @override
  String get stStreakDays => 'Streak days';

  @override
  String get stStreakBig1 => 'Days';

  @override
  String get stStreakBig2 => 'Of streak';

  @override
  String get stThisWeek => 'Weight lifted · this week';

  @override
  String get stWorked => 'Worked';

  @override
  String get stAchUnlocked => 'Achievement unlocked';

  @override
  String get stNoAch => 'Keep training';

  @override
  String get stPrSeal => '★ New PR ★';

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
    return '$done / $goal workouts';
  }

  @override
  String get stSlogan => 'Go deep. Lift hard.';

  @override
  String get stNoPr => 'No PR today';

  @override
  String get stSessionsWeek => 'Workouts this week';

  @override
  String get stSetsDone => 'Sets done';

  @override
  String get nPrKicker => 'NEW PR';

  @override
  String get nShare => 'SHARE';

  @override
  String get nView => 'VIEW';

  @override
  String get nNext => 'NEXT';

  @override
  String nOf(Object total) {
    return 'OF $total';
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
  String get nSkip => 'SKIP';

  @override
  String get nRestHeader => 'Rest';

  @override
  String get nChRest => 'Rest between sets';

  @override
  String get nChRestDesc => 'Countdown also visible with the phone locked';

  @override
  String get nChDone => 'Rest over';

  @override
  String get nChDoneDesc => 'Alert when it’s time for the next set';

  @override
  String get nChRem => 'Reminders';

  @override
  String get nChRemDesc => 'Workout reminder, streak at risk and weekly summary';

  @override
  String get shareAchievementMotto => 'Go deep. Lift hard.';

  @override
  String get pfCompleteTitle => 'COMPLETE YOUR PROFILE';

  @override
  String get pfCompleteSub => '10 seconds · all optional · improves your weights';

  @override
  String get pfCompleteCta => 'START';

  @override
  String get secInjuries => 'Injuries and discomfort';

  @override
  String injZonesN(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n areas flagged · guidance only',
      one: '1 area flagged · guidance only',
    );
    return '$_temp0';
  }

  @override
  String get injNoneTap => 'None flagged · tap to add';

  @override
  String get recoveryEmptyBody2 => 'and here you’ll see which muscles\nare ready for tomorrow.';

  @override
  String get recLegendMid => 'Medium';

  @override
  String get recLegendTired => 'Tired';

  @override
  String get recoverySleepAsk => 'HOW DID YOU SLEEP?';

  @override
  String get recoverySleepHint => 'Tap an option · 1 tap';

  @override
  String get recoveryStarterTitle => 'FULL BODY';

  @override
  String get recoveryStarterBody => 'Suggestion to get started';

  @override
  String get recoverySleepSetHours => 'Hours';

  @override
  String get stName_f22Reloj => 'Clock';

  @override
  String get stName_f22RelojBone => 'Clock Bone';

  @override
  String get stName_f22FraseBajaHondo => 'Go deep';

  @override
  String get stName_f22FraseNoSeNegocia => 'Not negotiable';

  @override
  String get stName_f22FraseSinExcusas => 'No excuses';

  @override
  String get stName_f22FraseConstancia => 'Consistency';

  @override
  String get stName_f22FraseUnaSerie => 'One more set';

  @override
  String get stName_f22FrasePrQueda => 'The PR stays';

  @override
  String get stName_f22FraseDropLow => 'Drop low';

  @override
  String get stName_f22FraseTimeToLift => 'Time to lift';

  @override
  String get stName_f22FraseNoDaysOff => 'No days off';

  @override
  String get stName_f22FrasePierna => 'Legs';

  @override
  String get stName_f22DiaPierna => 'Leg day';

  @override
  String get stName_f22DiaPecho => 'Chest day';

  @override
  String get stName_f22DiaEspalda => 'Back day';

  @override
  String get stName_f22DiaHombro => 'Shoulder day';

  @override
  String get stName_f22DiaBrazo => 'Arm day';

  @override
  String get stName_f22MunecoMetricas => 'Figure';

  @override
  String get stName_f22SelloConstancia => 'Seal';

  @override
  String get stName_f22RachaCompacta => 'Compact streak';

  @override
  String get stName_f22PrGrande => 'Big PR';

  @override
  String get stName_f22SemanaBarras => 'Week';

  @override
  String get stName_f22ListaEjercicios => 'List';

  @override
  String get stName_f22MinimalCentrado => 'Centered minimal';

  @override
  String get equipCardio => 'Cardio';

  @override
  String get equipBand => 'Resistance band';

  @override
  String get sheetSuits => 'Who it suits';

  @override
  String get sheetAdjust => 'Adjustments';

  @override
  String get sheetCautions => 'Injury precautions';

  @override
  String get sheetVariants => 'Variants and progressions';

  @override
  String get monthsLong =>
      'January,February,March,April,May,June,July,August,September,October,November,December';

  @override
  String get achTitle_streak7 => '7-DAY STREAK';

  @override
  String get achDesc_streak7 => '7 days without letting go.';

  @override
  String get achTitle_firstpr => 'FIRST PR';

  @override
  String get achDesc_firstpr => 'Your first personal record.';

  @override
  String get achTitle_vol10 => '10 T';

  @override
  String get achDesc_vol10 => '10 tonnes lifted in total.';

  @override
  String get achTitle_early => 'EARLY BIRD';

  @override
  String get achDesc_early => 'Trained before 7:00.';

  @override
  String get achTitle_streak30 => '30-DAY STREAK';

  @override
  String get achDesc_streak30 => '30 days without letting go. Beast.';

  @override
  String get achTitle_club150 => 'CLUB 150';

  @override
  String get achDesc_club150 => 'A main lift of 150 kg or more.';

  @override
  String get achTitle_s100 => '100 SESSIONS';

  @override
  String get achDesc_s100 => '100 workouts completed.';

  @override
  String get achTitle_double => 'DOUBLE DAY';

  @override
  String get achDesc_double => 'Two workouts on the same day.';

  @override
  String get achTitle_constant => 'CONSISTENT';

  @override
  String get achDesc_constant => '4 weeks in a row with 3+ workouts.';

  @override
  String get achTitle_club100 => 'CLUB 100';

  @override
  String get achDesc_club100 => 'A main lift of 100 kg or more.';

  @override
  String get achTitle_first => 'FIRST SESSION';

  @override
  String get achDesc_first => 'You completed your first workout.';

  @override
  String get achTitle_s10 => '10 SESSIONS';

  @override
  String get achDesc_s10 => '10 workouts completed.';

  @override
  String get achTitle_s50 => '50 SESSIONS';

  @override
  String get achDesc_s50 => '50 workouts completed.';

  @override
  String get achTitle_streak100 => '100-DAY STREAK';

  @override
  String get achDesc_streak100 => '100-day streak. Legend.';

  @override
  String get achTitle_s25 => '25 SESSIONS';

  @override
  String get achDesc_s25 => '25 workouts completed.';

  @override
  String get achTitle_s250 => '250 SESSIONS';

  @override
  String get achDesc_s250 => '250 workouts completed.';

  @override
  String get achTitle_streak14 => '14-DAY STREAK';

  @override
  String get achDesc_streak14 => 'Two weeks without slipping.';

  @override
  String get achTitle_streak60 => '60-DAY STREAK';

  @override
  String get achDesc_streak60 => '60-day streak.';

  @override
  String get achTitle_vol50 => '50 T';

  @override
  String get achDesc_vol50 => '50 tonnes lifted in total.';

  @override
  String get achTitle_vol100 => '100 T';

  @override
  String get achDesc_vol100 => '100 tonnes lifted in total.';

  @override
  String get achTitle_vol500 => '500 T';

  @override
  String get achDesc_vol500 => '500 tonnes lifted in total.';

  @override
  String get achTitle_vol1000 => '1000 T';

  @override
  String get achDesc_vol1000 => 'A thousand tonnes. A mountain.';

  @override
  String get achTitle_pr10 => '10 RECORDS';

  @override
  String get achDesc_pr10 => '10 personal bests.';

  @override
  String get achTitle_pr25 => '25 RECORDS';

  @override
  String get achDesc_pr25 => '25 personal bests.';

  @override
  String get achTitle_pr50 => '50 RECORDS';

  @override
  String get achDesc_pr50 => '50 personal bests.';

  @override
  String get achTitle_club60 => 'CLUB 60';

  @override
  String get achDesc_club60 => 'A main lift of 60 kg or more.';

  @override
  String get achTitle_club200 => 'CLUB 200';

  @override
  String get achDesc_club200 => 'A main lift of 200 kg or more.';

  @override
  String get achTitle_night => 'NIGHT OWL';

  @override
  String get achDesc_night => 'Trained after 22:00.';

  @override
  String get achTitle_weekend => 'WEEKEND WARRIOR';

  @override
  String get achDesc_weekend => 'Training on Saturday and Sunday.';

  @override
  String get achTitle_bigday => 'BIG DAY';

  @override
  String get achDesc_bigday => '10 tonnes in a single session.';

  @override
  String get achTitle_longsession => 'MARATHON';

  @override
  String get achDesc_longsession => '30 sets in a single session.';

  @override
  String get achTitle_sets1000 => '1000 SETS';

  @override
  String get achDesc_sets1000 => 'A thousand sets logged.';

  @override
  String get achTitle_constant12 => 'UNSTOPPABLE';

  @override
  String get achDesc_constant12 => '12 weeks in a row with 3+ workouts.';

  @override
  String get achTitle_variety => 'VARIED';

  @override
  String get achDesc_variety => '20 different exercises.';

  @override
  String get achTitle_comeback => 'COMEBACK';

  @override
  String get achDesc_comeback => 'You came back after 2 weeks off.';

  @override
  String get achTitle_freeze => 'SAVED';

  @override
  String get achDesc_freeze => 'The freeze saved your streak.';

  @override
  String get achTitle_weight => 'ON THE SCALE';

  @override
  String get achDesc_weight => 'First weight entry.';

  @override
  String get achTitle_measure => 'MEASURED';

  @override
  String get achDesc_measure => 'First body measurement.';

  @override
  String get achTitle_photo => 'BEFORE AND AFTER';

  @override
  String get achDesc_photo => 'Your first progress photo.';

  @override
  String get achTitle_veteran => 'VETERAN';

  @override
  String get achDesc_veteran => 'A year training with SQWAT.';

  @override
  String get planName_fullbody_3 => 'Full body 3 days';

  @override
  String get planName_upper_lower_4 => 'Upper/Lower 4 days';

  @override
  String get planName_ppl_6 => 'PPL 6 days';

  @override
  String get stPhraseBajaHondo => 'GO|DEEP. LIFT|HARD.';

  @override
  String get stPhraseNoSeNegocia => 'TODAY|IS NOT|NEGOTIABLE';

  @override
  String get stPhraseNoSeNegociaLine => 'TODAY IS NOT NEGOTIABLE.';

  @override
  String get stPhraseSinExcusas => 'NO|EXCUSES';

  @override
  String stWeekSessionsOf(int done, int goal) {
    return '$done OF $goal WORKOUTS THIS WEEK';
  }

  @override
  String get stPhraseConstancia => 'THE|CONSISTENCY|WINS';

  @override
  String get stPhraseConstanciaLine => 'THE CONSISTENCY WINS';

  @override
  String get stWeeksWord => 'WEEKS';

  @override
  String get stOfStreakWord => 'OF STREAK';

  @override
  String get stPhraseUnaSerie => 'ONE|MORE|SET';

  @override
  String get stPhrasePrQueda => 'THE PAIN|PASSES, THE PR|STAYS';

  @override
  String get stPhrasePrQuedaLine => 'THE PAIN PASSES, THE PR STAYS';

  @override
  String get stPhrasePierna => 'LEGS|EVERY|WEEK';

  @override
  String get stTodayIs => 'TODAY IS';

  @override
  String get stDayOf => 'DAY OF';

  @override
  String get stDayLeg => 'LEGS';

  @override
  String get stDayLegSub => 'Tomorrow’s stairs are your problem.';

  @override
  String get stDayChest => 'CHEST';

  @override
  String get stDayChestSub => 'Push today, brag later.';

  @override
  String get stDayBack => 'BACK';

  @override
  String get stDayBackSub => 'What you don’t see gets trained too.';

  @override
  String get stDayShoulder => 'SHOULDERS';

  @override
  String get stDayShoulderSub => 'Broad shoulders, head up.';

  @override
  String get stDayArm => 'ARMS';

  @override
  String get stDayArmSub => 'Short sleeves, long sets.';

  @override
  String get stConsistencySeal => 'CONSISTENCY SEAL';

  @override
  String get stStreakWord => 'STREAK';

  @override
  String get stWeeksNoMiss1 => 'WEEKS WITHOUT';

  @override
  String get stWeeksNoMiss2 => 'MISSING';

  @override
  String stBeforeKg(String kg) {
    return 'BEFORE $kg KG';
  }

  @override
  String stWeekShortPrefix(int n) {
    return 'W$n';
  }

  @override
  String get planCat_upper_lower_4 => 'Upper/Lower 4 days';

  @override
  String get planCat_fullbody_3 => 'Full body 3 days';

  @override
  String get planCat_cat_inicio_2 => 'First steps 2 days';

  @override
  String get planCat_cat_fuerza_3 => 'Strength base 3 days';

  @override
  String get planCat_cat_fuerza_4 => 'Strength 4 days';

  @override
  String get planCat_cat_hipertrofia_5 => 'Hypertrophy 5 days';

  @override
  String get planCat_ppl_6 => 'PPL 6 days';

  @override
  String get planCat_cat_grasa_3 => 'Burn & strength 3 days';

  @override
  String get planCat_cat_mancuernas_3 => 'Dumbbells 3 days';

  @override
  String get planCat_cat_mancuernas_4 => 'Dumbbells+ 4 days';

  @override
  String get planCat_cat_casa_3 => 'At home 3 days';

  @override
  String get planCat_cat_casa_4 => 'At home+ 4 days';

  @override
  String planMineName(int days) {
    return 'My plan $days days';
  }

  @override
  String get planDay_full_a => 'Full body A';

  @override
  String get planDay_full_b => 'Full body B';

  @override
  String get planDay_full_c => 'Full body C';

  @override
  String get planDay_upper_a => 'Upper A';

  @override
  String get planDay_upper_b => 'Upper B';

  @override
  String get planDay_lower_a => 'Lower A';

  @override
  String get planDay_lower_b => 'Lower B';

  @override
  String get planDay_push => 'Push A';

  @override
  String get planDay_pull => 'Pull A';

  @override
  String get planDay_legs => 'Legs A';

  @override
  String get planDay_push_2 => 'Push B';

  @override
  String get planDay_pull_2 => 'Pull B';

  @override
  String get planDay_legs_2 => 'Legs B';

  @override
  String get equipGym => 'Gym';

  @override
  String get equipGymSub => 'Machines, cables, barbells and more';

  @override
  String get equipDumbbells => 'Dumbbells';

  @override
  String get equipDumbbellsSub => 'Dumbbells, bench, band and your bodyweight';

  @override
  String get equipHome => 'At home';

  @override
  String get equipHomeSub => 'Your bodyweight, resistance band and pull-up bar';

  @override
  String get equipTitle => 'WHERE DO|YOU TRAIN?';

  @override
  String get equipBody =>
      'We build your plan only with what you have at hand. You can change it later in Profile.';

  @override
  String get equipRow => 'Equipment';

  @override
  String get equipSheetTitle => 'YOUR EQUIPMENT';

  @override
  String get planBuildCta => 'BUILD MY PLAN';

  @override
  String get planBuildHint => 'Based on your goal, level, equipment and aches';

  @override
  String get planBuildKicker => 'Made for you';

  @override
  String get planBuildTitle => 'YOUR PLAN';

  @override
  String get planBuildGoal => 'Goal';

  @override
  String get planBuildLevel => 'Level';

  @override
  String get planBuildDays => 'Days';

  @override
  String planBuildDaysValue(int days) {
    return '$days days/wk';
  }

  @override
  String get planBuildEquipment => 'Equipment';

  @override
  String planBuildCaring(Object zones) {
    return 'Protecting: $zones';
  }

  @override
  String get planBuildStart => 'START PLAN';

  @override
  String get planBuildSwapTitle => 'SWAP EXERCISE';

  @override
  String get planBuildSwapHint => 'Same movement, same rules.';

  @override
  String get planBuildNoAlternatives => 'No alternatives with your equipment and your aches.';

  @override
  String get planBuildSwapTooltip => 'Swap exercise';

  @override
  String get planBuildWarnTitle => 'WE ADJUSTED YOUR PLAN';

  @override
  String planWarnLevel(Object pattern) {
    return 'There were not enough options at your level for $pattern: we used one from the next level.';
  }

  @override
  String planWarnSwap(Object pattern) {
    return 'Nothing for $pattern fits your equipment: we covered it with something similar.';
  }

  @override
  String planWarnDrop(Object pattern) {
    return 'Nothing for $pattern fits: we removed it.';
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
  String get planFilterAll => 'All';

  @override
  String get pattern_sentadilla => 'squat';

  @override
  String get pattern_bisagra => 'hip hinge';

  @override
  String get pattern_unilateral => 'single-leg work';

  @override
  String get pattern_ext_cuadriceps => 'quadriceps';

  @override
  String get pattern_curl_femoral => 'hamstring curl';

  @override
  String get pattern_gluteo => 'glute work';

  @override
  String get pattern_aductor => 'adductors';

  @override
  String get pattern_gemelo => 'calves';

  @override
  String get pattern_empuje_h => 'horizontal push';

  @override
  String get pattern_aperturas => 'chest flyes';

  @override
  String get pattern_empuje_v => 'vertical push';

  @override
  String get pattern_lateral => 'lateral shoulder';

  @override
  String get pattern_deltoide_post => 'rear shoulder';

  @override
  String get pattern_tiron_h => 'rowing';

  @override
  String get pattern_tiron_v => 'vertical pull';

  @override
  String get pattern_trapecio => 'trapezius';

  @override
  String get pattern_biceps => 'biceps';

  @override
  String get pattern_antebrazo => 'forearm';

  @override
  String get pattern_triceps => 'triceps';

  @override
  String get pattern_core => 'core';

  @override
  String get pattern_lumbar => 'lower back';

  @override
  String get pattern_cardio => 'cardio';

  @override
  String get pattern_potencia => 'power';

  @override
  String get pattern_rehab => 'mobility';

  @override
  String get motionResumeLabel => 'Resume animation';

  @override
  String get motionPauseLabel => 'Pause animation';

  @override
  String planBuildKickerWeeks(int weeks) {
    return 'Built for you · $weeks weeks';
  }

  @override
  String get planBuildChipHint => 'You can change any chip';

  @override
  String planBuildDaysPerWeek(int days) {
    return '$days per week';
  }

  @override
  String planSheetKicker(Object what) {
    return 'Change · $what';
  }

  @override
  String get planSheetGoalTitle => 'What are you after?';

  @override
  String get planSheetLevelTitle => 'What is your level?';

  @override
  String get planSheetDaysTitle => 'How many days?';

  @override
  String get planSheetDaysKicker => 'Days per week';

  @override
  String get planSheetEquipKicker => 'Equipment';

  @override
  String get planSheetDone => 'DONE';

  @override
  String get planSheetEquipNote =>
      'Changing the equipment rebuilds the preview. Your logs are not touched.';

  @override
  String get planSplit_2 => 'Full body A/B';

  @override
  String get planSplit_3 => 'Full body A/B/C';

  @override
  String get planSplit_4 => 'Upper / Lower';

  @override
  String get planSplit_5 => 'Upper / Lower + 1';

  @override
  String get planSplit_6 => 'Push / Pull / Legs ×2';

  @override
  String planBuildWeekHeader(Object split) {
    return 'Your week · $split';
  }

  @override
  String planBuildProgress(Object kg) {
    return '+$kg kg/wk';
  }

  @override
  String planDayMeta(int count, int min) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count exercises',
      one: '1 exercise',
    );
    return '$_temp0 · ~$min min';
  }

  @override
  String planDayCare(Object zone) {
    return 'watch your $zone';
  }

  @override
  String planDayKicker(Object day) {
    return 'Your plan · $day · week 1';
  }

  @override
  String planDayMin(int min) {
    return '~$min min';
  }

  @override
  String planDayCaringChip(Object zone) {
    return 'Protecting $zone';
  }

  @override
  String get planDayHelp => 'Tap the button to swap for another one of the same pattern';

  @override
  String get planRole_main => 'Main';

  @override
  String get planRole_accessory => 'Accessory';

  @override
  String get planRole_isolation => 'Isolation';

  @override
  String get planRole_cardio => 'Cardio';

  @override
  String planRowRest(Object sets, int rest) {
    return '$sets · $rest s';
  }

  @override
  String planRowCare(Object zone) {
    return 'watch your $zone';
  }

  @override
  String planAltTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count alternatives',
      one: '1 alternative',
    );
    return '$_temp0';
  }

  @override
  String planAltBody(Object pattern) {
    return 'Same pattern ($pattern) and muscle, with your equipment.';
  }

  @override
  String planAltBodyCaring(Object pattern, Object zone) {
    return 'Same pattern ($pattern) and muscle, with your equipment and protecting your $zone.';
  }

  @override
  String get planAltTagSame => 'Same pattern';

  @override
  String planAltTagIdeal(Object zone) {
    return 'Ideal · no load on $zone';
  }

  @override
  String planAltTagCare(Object zone) {
    return 'Careful · medium load on $zone';
  }

  @override
  String get planAltConfirm => 'SWAP EXERCISE';

  @override
  String planBuildCaringSub(Object zone) {
    return 'No high-load exercises for $zone';
  }

  @override
  String planBuildWarnCardTitle(Object equipment) {
    return 'With $equipment, your plan comes out tight';
  }

  @override
  String get planBuildWarnCardBody =>
      'Some slots have no exercise that fits your equipment and your discomforts. We cover them with a similar one or drop them.';

  @override
  String planBuildUseEquip(Object equipment) {
    return 'USE $equipment';
  }

  @override
  String get planBuildStartAsIs => 'START LIKE THIS';

  @override
  String get planBuildDone => 'DONE';

  @override
  String planEquipCount(Object sub, int count) {
    return '$sub · $count exercises';
  }

  @override
  String get equipInjuryNote =>
      'If something bothers you, mark it in the next step and we avoid it when building the plan.';

  @override
  String planDaysCount(int days) {
    return '$days days';
  }

  @override
  String get planTodayTag => 'No active plan';

  @override
  String get planTodayTitle => 'Let\'s build|your plan';

  @override
  String get planTodayBody =>
      'With your goal, level, days, equipment and injuries. Two taps and done.';

  @override
  String planTodayCaring(Object zone) {
    return 'Protecting $zone';
  }
}
