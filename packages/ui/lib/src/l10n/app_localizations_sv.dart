// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swedish (`sv`).
class AppLocalizationsSv extends AppLocalizations {
  AppLocalizationsSv([String locale = 'sv']) : super(locale);

  @override
  String get profiles => 'Profiler';

  @override
  String get couldNotLoadProfiles => 'Det gick inte att läsa in profilerna.';

  @override
  String get profilesOnThisDevice => 'Profiler på den här enheten';

  @override
  String get active => 'Aktiv';

  @override
  String get signInToOpen => 'Logga in för att öppna';

  @override
  String get switchLabel => 'Byt';

  @override
  String deleteValue(Object value) {
    return 'Ta bort \"$value\"?';
  }

  @override
  String get cancel => 'Avbryt';

  @override
  String get deleteProfile => 'Ta bort profil';

  @override
  String get loadingProfiles => 'Läser in profiler';

  @override
  String deleteValue2(Object value) {
    return 'Ta bort $value';
  }

  @override
  String get appearance => 'Utseende';

  @override
  String get system => 'System';

  @override
  String get light => 'Ljust';

  @override
  String get dark => 'Mörkt';

  @override
  String get settings => 'Inställningar';

  @override
  String get tasks => 'Uppgifter';

  @override
  String get movingATaskWithSubtasksTo =>
      'När en uppgift med deluppgifter flyttas till papperskorgen';

  @override
  String get keptSubtasksMoveUpOneLevel =>
      'Behållna deluppgifter flyttas upp en nivå.';

  @override
  String get thisSettingCouldNotBeLoaded =>
      'Inställningen kunde inte läsas in.';

  @override
  String get askEveryTime => 'Fråga varje gång';

  @override
  String get moveTheSubtasksToTheTrash =>
      'Flytta även deluppgifterna till papperskorgen';

  @override
  String get keepTheSubtasks => 'Behåll deluppgifterna';

  @override
  String get about => 'Om';

  @override
  String get openSourceLicenses => 'Licenser för öppen källkod';

  @override
  String get theLicensesOfTheSoftwareLifeflow =>
      'Licenserna för den programvara som LifeFlow är byggt med.';

  @override
  String get calendar => 'Kalender';

  @override
  String get theseSettingsCouldNotBeLoaded =>
      'Inställningarna kunde inte läsas in.';

  @override
  String get weekStartsOn => 'Veckan börjar på';

  @override
  String get monday => 'Måndag';

  @override
  String get sunday => 'Söndag';

  @override
  String get newMonthlyRepeatsInAMonth =>
      'Nya månadsupprepningar i en månad utan den dagen';

  @override
  String get forExampleThe31stInApril =>
      'Till exempel den 31 april. Befintliga upprepningar behåller sitt val.';

  @override
  String get skipThatMonth => 'Hoppa över månaden';

  @override
  String get useTheLastDayOfThe => 'Använd månadens sista dag';

  @override
  String get mostItemsInOneView => 'Flest objekt i en vy';

  @override
  String settingMaxOccurrences(Object maxOccurrences) {
    return '$maxOccurrences';
  }

  @override
  String get longestRangeInDays => 'Längsta intervall i dagar';

  @override
  String settingMaxWindowDays(Object maxWindowDays) {
    return '$maxWindowDays';
  }

  @override
  String get reminders => 'Påminnelser';

  @override
  String get theReminderStatusCouldNotBe =>
      'Påminnelsestatusen kunde inte läsas.';

  @override
  String get thisDeviceDoesNotShowReminders =>
      'Den här enheten visar inte påminnelser.';

  @override
  String get notificationsAreOffForLifeflow =>
      'Aviseringar är avstängda för LifeFlow';

  @override
  String get turnLifeflowOnInYourSystem =>
      'Aktivera LifeFlow i systemets aviseringsinställningar för att se påminnelser.';

  @override
  String get remindersWillNotShowUntilYou =>
      'Påminnelser visas inte förrän de tillåts.';

  @override
  String get allow => 'Tillåt';

  @override
  String get remindersAreOn => 'Påminnelser är på';

  @override
  String get remindersMayArriveAFewMinutes =>
      'Påminnelser kan komma några minuter sent';

  @override
  String get allowExactRemindersToGetThem =>
      'Tillåt exakta påminnelser för att få dem på minuten.';

  @override
  String get save => 'Spara';

  @override
  String fromMinToMax(Object min, Object max) {
    return 'Från $min till $max';
  }

  @override
  String get account => 'Konto';

  @override
  String get signOut => 'Logga ut';

  @override
  String get signIn => 'Logga in';

  @override
  String get signInIsNotConfiguredIn =>
      'Inloggning är inte konfigurerad i den här versionen.';

  @override
  String get signOut2 => 'Logga ut?';

  @override
  String get moveYourDataToThisAccount => 'Flytta data till det här kontot?';

  @override
  String get newSpace => 'Nytt utrymme';

  @override
  String get moveMyData => 'Flytta min data';

  @override
  String get orUseEmail => 'eller använd e-post';

  @override
  String get signingIn => 'Loggar in';

  @override
  String get email => 'E-post';

  @override
  String get password => 'Lösenord';

  @override
  String get yourData => 'Din data';

  @override
  String get exportThisProfile => 'Exportera den här profilen';

  @override
  String get restoreFromAFile => 'Återställ från fil';

  @override
  String get undoLastRestore => 'Ångra senaste återställning';

  @override
  String get exportThisProfile2 => 'Exportera den här profilen?';

  @override
  String get exportLabel => 'Exportera';

  @override
  String get thisFileDiffersFromThisProfile =>
      'Filen skiljer sig från den här profilen';

  @override
  String restoreOnlyInFile(Object onlyInFile) {
    return 'Bara i filen: $onlyInFile';
  }

  @override
  String restoreOnlyOnDevice(Object onlyOnDevice) {
    return 'Bara på den här enheten: $onlyOnDevice';
  }

  @override
  String get overwriteEverything => 'Skriv över allt';

  @override
  String get merge => 'Slå ihop';

  @override
  String get useTheNewerVersion => 'Använd den nyare versionen';

  @override
  String get addWhatIsOnlyInThe => 'Lägg till det som bara finns i filen';

  @override
  String get someSubtasksWouldNotFit => 'Vissa deluppgifter får inte plats';

  @override
  String get keepThisDeviceSParents => 'Behåll den här enhetens överordnade';

  @override
  String get ok => 'OK';

  @override
  String get aFocusSessionIsRunning => 'En fokussession pågår';

  @override
  String get endItFirstOnlyOneSession =>
      'Avsluta den först: bara en session kan pågå åt gången.';

  @override
  String get openIt => 'Öppna den';

  @override
  String get endTheSession => 'Avsluta sessionen?';

  @override
  String get keepGoing => 'Fortsätt';

  @override
  String get pomodoro => 'Pomodoro';

  @override
  String get stopwatch => 'Stoppur';

  @override
  String get countsUpUntilYouEndIt => 'Räknar uppåt tills den avslutas.';

  @override
  String get start => 'Starta';

  @override
  String get focus => 'Fokus';

  @override
  String get timeIsUp => 'Tiden är slut';

  @override
  String get paused => 'Pausad';

  @override
  String focusedValue(Object value) {
    return 'Fokuserat $value';
  }

  @override
  String get end => 'Avsluta';

  @override
  String get cancelTheSession => 'Avbryta sessionen?';

  @override
  String get nothingIsRecorded => 'Inget sparas.';

  @override
  String get keepIt => 'Behåll den';

  @override
  String get cancelIt => 'Avbryt den';

  @override
  String get cancelSession => 'Avbryt session';

  @override
  String get yourStopwatchIsStillRunning => 'Stoppuret går fortfarande';

  @override
  String get endNow => 'Avsluta nu';

  @override
  String get resume => 'Återuppta';

  @override
  String get yourPomodoroEndedWhileLifeflowWas =>
      'Pomodoron tog slut medan LifeFlow var stängt';

  @override
  String get discard => 'Släng';

  @override
  String get countUntilNow => 'Räkna till nu';

  @override
  String get countUntilItEnded => 'Räkna till slutet';

  @override
  String get aFocusSessionCouldNotBe =>
      'En fokussession kunde inte återställas';

  @override
  String get minutes => 'Minuter';

  @override
  String get close => 'Stäng';

  @override
  String get endFocus => 'Avsluta fokus';

  @override
  String get changeAClosedPeriod => 'Ändra en stängd period?';

  @override
  String get changeIt => 'Ändra';

  @override
  String habitPageTitle(Object taskTitle) {
    return 'Vana och mål: $taskTitle';
  }

  @override
  String get couldNotLoadThisTask => 'Uppgiften kunde inte läsas in.';

  @override
  String get thisTaskNoLongerExists => 'Uppgiften finns inte längre.';

  @override
  String get trackAsAHabit => 'Följ som vana';

  @override
  String get eachPeriodIsSavedAsDone =>
      'Varje period sparas som klar eller missad (eller uppnådd, med ett mål).';

  @override
  String get habitsUsuallyRepeat => 'Vanor upprepas oftast';

  @override
  String get withoutARepeatThisHabitHas =>
      'Utan upprepning har vanan en period.';

  @override
  String get everyDay => 'Varje dag';

  @override
  String get addATargetToMeasureProgress =>
      'Lägg till ett mål för att mäta framsteg.';

  @override
  String get iTickIt => 'Jag bockar av den';

  @override
  String get fromMeasurements => 'Från mätvärden';

  @override
  String get add => 'Lägg till';

  @override
  String get noRunningPeriod => 'Ingen pågående period';

  @override
  String get addAPastValue => 'Lägg till ett tidigare värde';

  @override
  String get noEndedPeriodsYet => 'Inga avslutade perioder ännu.';

  @override
  String get noMeasurementsYet => 'Inga mätvärden ännu.';

  @override
  String get correct => 'Korrigera…';

  @override
  String get withdraw => 'Dra tillbaka';

  @override
  String get theDayItCountsFor => 'Dagen det räknas för';

  @override
  String get target => 'Mål';

  @override
  String get loading => 'Läser in';

  @override
  String get removeTarget => 'Ta bort mål';

  @override
  String get currentStreak => 'Nuvarande svit';

  @override
  String get last30Days => 'Senaste 30 dagarna';

  @override
  String get allTime => 'Totalt';

  @override
  String labelValue(Object label, Object value) {
    return '$label: $value';
  }

  @override
  String measurementActions(Object value, Object value2) {
    return 'Åtgärder för värdet $value av $value2';
  }

  @override
  String get correctTheValue => 'Korrigera värdet';

  @override
  String get value2 => 'Värde';

  @override
  String get noteOptional => 'Anteckning (valfritt)';

  @override
  String get typeLabel => 'Typ';

  @override
  String get unit => 'Enhet';

  @override
  String get eachPeriodCountsThe => 'Varje period räknar';

  @override
  String get goals => 'Mål';

  @override
  String get archived => 'Arkiverade';

  @override
  String get trash => 'Papperskorg';

  @override
  String get couldNotLoadTheGoals => 'Målen kunde inte läsas in.';

  @override
  String get restore => 'Återställ';

  @override
  String get edit => 'Redigera…';

  @override
  String get markAsDone => 'Markera som klar';

  @override
  String get markAsActive => 'Markera som aktiv';

  @override
  String get archive => 'Arkivera';

  @override
  String get unarchive => 'Avarkivera';

  @override
  String get moveToTrash => 'Flytta till papperskorgen';

  @override
  String get thisGoalIsInTheTrash =>
      'Målet ligger i papperskorgen eller finns inte längre.';

  @override
  String get archivedUnarchiveItToChangeIt =>
      'Arkiverat: avarkivera för att ändra.';

  @override
  String get withMilestonesProgressCountsTheMilestones =>
      'Med delmål räknas framstegen från de delmål som bockats av.';

  @override
  String get noMilestonesWithoutThemProgressComes =>
      'Inga delmål. Utan dem kommer framstegen från länkade uppgifter och vanor.';

  @override
  String dueValue(Object value) {
    return 'Förfaller $value';
  }

  @override
  String get remove => 'Ta bort';

  @override
  String get addMilestone => 'Lägg till delmål';

  @override
  String get nothingLinkedYet => 'Inget länkat ännu.';

  @override
  String get linkATaskOrHabit => 'Länka en uppgift eller vana';

  @override
  String get linkAnEvent => 'Länka en händelse';

  @override
  String goalsForTitle(Object title) {
    return 'Mål för $title';
  }

  @override
  String get noGoalsYetAddOneIn =>
      'Inga mål ännu. Lägg till ett under fliken Mål.';

  @override
  String twoPartsDot(Object value, Object value2) {
    return '$value · $value2';
  }

  @override
  String get goal => 'Mål';

  @override
  String get project => 'Projekt';

  @override
  String get newGoalOrProject => 'Nytt mål eller projekt';

  @override
  String get loadingGoals => 'Läser in mål';

  @override
  String progressValue(Object value) {
    return 'Framsteg: $value';
  }

  @override
  String actionsForTitle(Object title) {
    return 'Åtgärder för $title';
  }

  @override
  String actionsForTheMilestoneTitle(Object title) {
    return 'Åtgärder för delmålet $title';
  }

  @override
  String clearLabel(Object label) {
    return 'Rensa $label';
  }

  @override
  String get title => 'Titel';

  @override
  String get descriptionOptional => 'Beskrivning (valfritt)';

  @override
  String get targetDate => 'Måldatum';

  @override
  String get due => 'Förfaller';

  @override
  String goalTrashedKeepsItems(Object title) {
    return '\"$title\" flyttades till papperskorgen. Dess uppgifter och händelser behålls.';
  }

  @override
  String eventSavedRemindersFailed(Object value) {
    return 'Händelsen sparades, men inte dess påminnelser: $value';
  }

  @override
  String get eventMovedToTheTrash => 'Händelsen flyttades till papperskorgen.';

  @override
  String get allDayAllDayEventsNever =>
      'Heldag. Heldagshändelser räknas aldrig som överlappande.';

  @override
  String get noCalendar => 'Ingen kalender';

  @override
  String get undo => 'Ångra';

  @override
  String get locationOptional => 'Plats (valfritt)';

  @override
  String schedulePageTitle(Object taskTitle) {
    return 'Schema: $taskTitle';
  }

  @override
  String get removeSchedule => 'Ta bort schema';

  @override
  String get calendars => 'Kalendrar';

  @override
  String get couldNotLoadTheCalendars => 'Kalendrarna kunde inte läsas in.';

  @override
  String get noCalendarsYetEventsCanAlso =>
      'Inga kalendrar ännu. Händelser kan också sakna kalender.';

  @override
  String moveNameToTheTrash(Object name) {
    return 'Flytta \"$name\" till papperskorgen?';
  }

  @override
  String get itsEventsStayWithoutACalendar =>
      'Dess händelser blir kvar, utan kalender.';

  @override
  String get newCalendar => 'Ny kalender';

  @override
  String editName(Object name) {
    return 'Redigera $name';
  }

  @override
  String get editCalendar => 'Redigera kalender';

  @override
  String moveNameToTheTrash2(Object name) {
    return 'Flytta $name till papperskorgen';
  }

  @override
  String get name => 'Namn';

  @override
  String get timeZone => 'Tidszon';

  @override
  String get repeat => 'Upprepa';

  @override
  String get every => 'Var';

  @override
  String get withNoDayChosenItRepeats =>
      'Om ingen dag väljs upprepas det på startdagens veckodag.';

  @override
  String get lastDate => 'Sista datum';

  @override
  String get thisDevice => 'Den här enheten';

  @override
  String get custom => 'Anpassad…';

  @override
  String get atADateAndTime => 'Vid ett datum och en tid…';

  @override
  String get addReminder => 'Lägg till påminnelse';

  @override
  String get setADateToBeReminded =>
      'Ange ett datum för att få en påminnelse före det.';

  @override
  String get remindBefore => 'Påminn före';

  @override
  String labelTime(Object label) {
    return 'Tid för $label';
  }

  @override
  String removeLabelTime(Object label) {
    return 'Ta bort tid för $label';
  }

  @override
  String removeLabel(Object label) {
    return 'Ta bort $label';
  }

  @override
  String get number => 'Antal';

  @override
  String get times => 'Tider';

  @override
  String get search => 'Sök';

  @override
  String get remindAt => 'Påminn kl.';

  @override
  String get openNavigationMenu => 'Öppna navigeringsmenyn';

  @override
  String storageWarningMessage(Object message) {
    return 'Lagringsvarning. $message';
  }

  @override
  String restoreInBothDifferent(Object differing, Object newerInFile) {
    return 'I båda, men olika: $differing (nyare i filen: $newerInFile)';
  }

  @override
  String get restoreOverwriteHint =>
      'Profilen blir exakt som filen. Objekt som bara finns på den här enheten flyttas till papperskorgen.';

  @override
  String get restoreMergeHint =>
      'Behåll den här enhetens data och ta från filen det som väljs nedan.';

  @override
  String get restoreNewerHint =>
      'För objekt som finns i båda behålls det som ändrades senast.';

  @override
  String get restoreUndoHint =>
      'Nuvarande data sparas, så att återställningen kan ångras efteråt.';

  @override
  String focusEndQuestion(Object duration) {
    return 'Fokuserat i $duration. När det sparas registreras arbetstiden, men uppgiften markeras inte som klar.';
  }

  @override
  String get timeIsUpLower => 'tiden är slut';

  @override
  String focusBarLabel(Object what, Object time) {
    return 'Fokus: $what, $time. Öppna';
  }

  @override
  String focusBarLabelPaused(Object what, Object time) {
    return 'Fokus: $what, $time, pausad. Öppna';
  }

  @override
  String focusBarText(Object time, Object what) {
    return '$time · $what';
  }

  @override
  String focusBarTextPaused(Object time, Object what) {
    return '$time · $what · pausad';
  }

  @override
  String focusOverdueContent(Object title, Object minutes) {
    return '$title: $minutes minuter. Hur ska det sparas?';
  }

  @override
  String focusUnrecoverableContent(Object reason) {
    return 'Den behålls som den lagrades och ingenting registrerades för den ($reason). En ny session kan startas.';
  }

  @override
  String get eventRepeatHint =>
      'Ändringar här gäller varje gång händelsen upprepas. Om du bara vill ändra ett tillfälle, använd dess åtgärder i kalendern.';

  @override
  String get closedPeriodContent =>
      'Perioden har avslutats och dess resultat är sparat. Ändringen bedöms mot det mål perioden hade, och ändringen registreras.';

  @override
  String goalUnlink(Object item) {
    return 'Ta bort länken till $item';
  }

  @override
  String get goalUnlinkItem => 'objekt';

  @override
  String drawerProfileLabel(Object name) {
    return 'Profil: $name. Öppna profiler';
  }

  @override
  String drawerProfileLabelWithStatus(Object name, Object status) {
    return 'Profil: $name, $status. Öppna profiler';
  }

  @override
  String get ovEmpty =>
      'Inga uppgifter ännu. Lägg till din första med +-knappen.';

  @override
  String get ovLoading => 'Läser in uppgifter';

  @override
  String get ovLoadError => 'Uppgifterna kunde inte läsas in.';

  @override
  String get ovNotInAList => 'Inte i en lista';

  @override
  String get ovAddMenu => 'Lägg till';

  @override
  String get ovCloseAddMenu => 'Stäng menyn Lägg till';

  @override
  String get ovAddTask => 'Lägg till uppgift';

  @override
  String get ovNewList => 'Ny lista';

  @override
  String get ovNewEvent => 'Ny händelse';

  @override
  String get ovNewTask => 'Ny uppgift';

  @override
  String get ovNewSubtask => 'Ny deluppgift';

  @override
  String get ovRenameTask => 'Byt namn på uppgift';

  @override
  String get ovRenameList => 'Byt namn på lista';

  @override
  String get ovRename => 'Byt namn';

  @override
  String get ovFocus => 'Fokus…';

  @override
  String get ovSchedule => 'Schema…';

  @override
  String get ovHabitAndTarget => 'Vana och mål…';

  @override
  String get ovGoals => 'Mål…';

  @override
  String get ovAddSubtask => 'Lägg till deluppgift';

  @override
  String get ovAddEvent => 'Lägg till händelse';

  @override
  String get ovColour => 'Färg…';

  @override
  String get ovMoveUp => 'Flytta upp';

  @override
  String get ovMoveDown => 'Flytta ned';

  @override
  String get ovIndent => 'Gör till deluppgift av uppgiften ovanför';

  @override
  String get ovOutdent => 'Flytta upp en nivå';

  @override
  String get ovMoveToList => 'Flytta till lista…';

  @override
  String get ovMoveToListTitle => 'Flytta till lista';

  @override
  String get ovNoList => 'Ingen lista';

  @override
  String get ovColourTitle => 'Färg';

  @override
  String get ovNoColour => 'Ingen färg';

  @override
  String get ovColorRed => 'Röd';

  @override
  String get ovColorOrange => 'Orange';

  @override
  String get ovColorAmber => 'Bärnsten';

  @override
  String get ovColorOlive => 'Oliv';

  @override
  String get ovColorGreen => 'Grön';

  @override
  String get ovColorTeal => 'Blågrön';

  @override
  String get ovColorCyan => 'Cyan';

  @override
  String get ovColorBlue => 'Blå';

  @override
  String get ovColorIndigo => 'Indigo';

  @override
  String get ovColorPurple => 'Lila';

  @override
  String get ovColorPink => 'Rosa';

  @override
  String get ovColorBrown => 'Brun';

  @override
  String ovComplete(Object title) {
    return 'Slutför $title';
  }

  @override
  String ovMarkNotDone(Object title) {
    return 'Markera som ej klar: $title';
  }

  @override
  String ovDoneFromMeasurements(Object title) {
    return 'Klar utifrån mätvärden: $title';
  }

  @override
  String ovExpand(Object title) {
    return 'Expandera $title';
  }

  @override
  String ovCollapse(Object title) {
    return 'Komprimera $title';
  }

  @override
  String ovDragHandle(Object title) {
    return 'Dra $title för att flytta';
  }

  @override
  String ovListTrashed(Object title) {
    return '\"$title\" flyttades till papperskorgen tillsammans med dess uppgifter och händelser.';
  }

  @override
  String ovColourSwatch(Object name) {
    return '$name';
  }

  @override
  String ovEventLabel(Object title) {
    return 'Händelse: $title';
  }

  @override
  String ovItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count objekt',
      one: '1 objekt',
      zero: 'Tom',
    );
    return '$_temp0';
  }

  @override
  String get tlTimeline => 'Tidslinje';

  @override
  String get tlGoToToday => 'Gå till idag';

  @override
  String get tlAllDay => 'Heldag';

  @override
  String get tlNothingPlanned =>
      'Inget planerat ännu. Uppgifter och händelser du planerar visas här.';

  @override
  String get tlNothingThisDay => 'Inget planerat.';

  @override
  String get tlShowMonth => 'Visa månadskalendern';

  @override
  String get tlHideMonth => 'Dölj månadskalendern';

  @override
  String get tlTruncated => 'Allt visas inte';

  @override
  String get tlTruncatedHint =>
      'Det finns fler objekt än gränsen i Inställningar → Kalender.';

  @override
  String get tlLoading => 'Läser in tidslinjen';

  @override
  String tlOverdue(int count) {
    return 'Försenade ($count)';
  }

  @override
  String get tlShowOverdue => 'Visa försenade uppgifter';

  @override
  String get tlHideOverdue => 'Dölj försenade uppgifter';

  @override
  String tlDayHeader(Object relative, Object date) {
    return '$relative · $date';
  }

  @override
  String get calDay => 'Dag';

  @override
  String get calWeek => 'Vecka';

  @override
  String get calMonth => 'Månad';

  @override
  String get calYear => 'År';

  @override
  String get calGoToToday => 'Gå till idag';

  @override
  String get calPrevious => 'Föregående';

  @override
  String get calNext => 'Nästa';

  @override
  String get calZoomIn => 'Zooma in';

  @override
  String get calZoomOut => 'Zooma ut';

  @override
  String get calShowNight => 'Visa nattimmarna';

  @override
  String get calHideNight => 'Dölj nattimmarna';

  @override
  String calNightFold(Object from, Object to) {
    return '$from–$to dolda. Visa';
  }

  @override
  String get calOpenTimeline => 'Öppna tidslinjen';

  @override
  String get calMore => 'Mer';

  @override
  String get moreOptions => 'Fler alternativ';

  @override
  String get calManageCalendars => 'Hantera kalendrar';

  @override
  String get calNewEvent => 'Ny händelse';

  @override
  String get calNewTask => 'Ny uppgift';

  @override
  String get calScheduleTask => 'Schemalägg en uppgift här…';

  @override
  String calSlotTitle(Object date, Object time) {
    return '$date kl. $time';
  }

  @override
  String get calPickTask => 'Vilken uppgift ska schemaläggas?';

  @override
  String get calNoUnscheduled => 'Alla öppna uppgifter har redan ett schema.';

  @override
  String get calNow => 'Nu';

  @override
  String get calLoading => 'Läser in kalendern';

  @override
  String get calLoadError => 'Kalendern kunde inte läsas in.';

  @override
  String calDayItems(Object date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count objekt',
      one: '1 objekt',
      zero: 'inget planerat',
    );
    return '$date, $_temp0';
  }

  @override
  String calAllDayMore(int count) {
    return '+$count';
  }

  @override
  String get calNightHours => 'Nattimmar';

  @override
  String get calNightHoursHint =>
      'Dolda i dag- och veckovyerna tills de visas.';

  @override
  String calNightFrom(Object time) {
    return 'Från $time';
  }

  @override
  String calNightTo(Object time) {
    return 'Till $time';
  }

  @override
  String get navOverview => 'Översikt';

  @override
  String get navTimeline => 'Tidslinje';

  @override
  String get navCalendar => 'Kalender';

  @override
  String get navHabits => 'Vanor';

  @override
  String get navFocus => 'Fokus';

  @override
  String get fsToday => 'I dag';

  @override
  String get fsLast7 => 'Senaste 7 dagarna';

  @override
  String get fsAllTime => 'Totalt';

  @override
  String fsSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pass',
      one: '1 pass',
      zero: 'Inga pass',
    );
    return '$_temp0';
  }

  @override
  String get fsLast14 => 'De senaste 14 dagarna';

  @override
  String get fsByTask => 'Per uppgift';

  @override
  String get fsNoTask => 'Fokus utan uppgift';

  @override
  String get fsGoneTask => 'En borttagen uppgift';

  @override
  String fsLastDay(String date) {
    return 'Senast: $date';
  }

  @override
  String get fsEmpty =>
      'Inget fokuspass har räknats ännu. Starta ett med timerknappen och spara det när det är slut.';

  @override
  String get fsStart => 'Starta ett fokuspass';

  @override
  String fsHoursMinutes(int hours, int minutes) {
    return '$hours tim $minutes min';
  }

  @override
  String fsMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get fsLessThanMinute => 'Under en minut';

  @override
  String fsDayBar(String day, String time) {
    return '$day: $time';
  }

  @override
  String get fsTaskSection => 'Fokus på den här uppgiften';

  @override
  String get fsTaskNone => 'Inget fokus har räknats på den här uppgiften ännu.';

  @override
  String fsTaskSummary(String time, String sessions) {
    return '$time · $sessions';
  }

  @override
  String fsTaskAverage(String time) {
    return '$time per pass i snitt';
  }

  @override
  String get fsRecent => 'Senaste passen';

  @override
  String continueWithProvider(String provider) {
    return 'Fortsätt med $provider';
  }

  @override
  String get createAccount => 'Skapa ett konto';

  @override
  String get createAccountButton => 'Skapa konto';

  @override
  String get forgotPassword => 'Glömt lösenordet?';

  @override
  String get yourName => 'Ditt namn';

  @override
  String get confirmPassword => 'Bekräfta lösenordet';

  @override
  String get newPassword => 'Nytt lösenord';

  @override
  String passwordHint(int count) {
    return 'Minst $count tecken';
  }

  @override
  String passwordTooShort(int count) {
    return 'Använd minst $count tecken.';
  }

  @override
  String get passwordsDiffer => 'Lösenorden är inte likadana.';

  @override
  String get enterValidEmail => 'Ange en giltig e-postadress.';

  @override
  String get emailCodeTitle => 'Ange koden';

  @override
  String codeSentConfirm(String email) {
    return 'Vi skickade en 6-siffrig kod till $email för att bekräfta det nya kontot. Har e-postadressen redan ett konto kommer ingen kod: logga in, eller återställ lösenordet.';
  }

  @override
  String codeSentReset(String email) {
    return 'Om $email har ett konto är en 6-siffrig kod för ett nytt lösenord på väg.';
  }

  @override
  String get checkSpam =>
      'Inte där? Titta i skräpposten, eller skicka en ny kod.';

  @override
  String get emailCode => '6-siffrig kod';

  @override
  String get enterSixDigits => 'Ange de 6 siffrorna från mejlet.';

  @override
  String get sendNewCode => 'Skicka en ny kod';

  @override
  String get newCodeSent => 'En ny kod är på väg.';

  @override
  String get confirmAndSignIn => 'Bekräfta och logga in';

  @override
  String get resetPasswordTitle => 'Återställ lösenordet';

  @override
  String get resetPasswordIntro =>
      'Ange kontots e-postadress. Vi skickar en kod så att du kan välja ett nytt lösenord.';

  @override
  String get sendCode => 'Skicka kod';

  @override
  String get savePasswordAndSignIn => 'Spara och logga in';

  @override
  String get passwordChanged => 'Lösenordet är ändrat. Du är inloggad.';

  @override
  String get accountCreated => 'Kontot är skapat. Du är inloggad.';

  @override
  String get authWrongCode => 'Koden är fel eller har gått ut. Skicka en ny.';

  @override
  String get authTooMany => 'För många försök. Försök igen om några minuter.';

  @override
  String get authWeakPassword =>
      'Lösenordet är för svagt. Använd ett längre, med bokstäver och siffror.';

  @override
  String get authAccountExists =>
      'Det finns redan ett konto med den här e-postadressen. Logga in, eller återställ lösenordet.';

  @override
  String get authInvalidEmail => 'Den här e-postadressen kan inte användas.';

  @override
  String get apCompleteButton => 'Klar-ruta på objekt';

  @override
  String get apCompleteButtonHint =>
      'I översikten, på tidslinjen och i kalendern. Av: markera ett objekt som klart i dess alternativmeny.';

  @override
  String get itMarkCompleted => 'Markera som klar';

  @override
  String get itMarkNotCompleted => 'Markera som inte klar';

  @override
  String tpColourFromRoot(String title) {
    return 'Samma som $title';
  }

  @override
  String get placeSection => 'Plats';

  @override
  String get placeNameHint => 'Till exempel: Byggnad A';

  @override
  String get placeDetail => 'Detaljer';

  @override
  String get placeDetailHint => 'Till exempel: port B, våning 10, rum 1016';

  @override
  String get placePoint => 'Kartpunkt';

  @override
  String get placePointHint =>
      'Klistra in en kartlänk, eller skriv 21.0285, 105.8542';

  @override
  String placeFound(String point) {
    return 'På kartan vid $point';
  }

  @override
  String get placeNotFound =>
      'Ingen kartpunkt i texten. Klistra in en kartlänk eller två tal.';

  @override
  String get placeReadShortLink => 'Läs den här kortlänken';

  @override
  String get placeShortLinkFailed =>
      'Kortlänken kunde inte läsas. Öppna den i webbläsaren och kopiera hela adressen.';

  @override
  String get placeAdd => 'Lägg till plats';

  @override
  String get placeEdit => 'Ändra platsen';

  @override
  String get placeRemove => 'Ta bort';

  @override
  String get placeOpenMap => 'Öppna i karta';

  @override
  String get linksSection => 'Länkar';

  @override
  String get linkAdd => 'Lägg till länk';

  @override
  String get linkEdit => 'Ändra länken';

  @override
  String get linkRemove => 'Ta bort länken';

  @override
  String get linkUrl => 'Webbadress';

  @override
  String get linkTitle => 'Rubrik (valfritt)';

  @override
  String get linkInvalid =>
      'Ange en webbadress, till exempel https://example.com.';

  @override
  String get linkOpenFailed => 'Det gick inte att öppna.';

  @override
  String get docLinkOne => 'Länka ett dokument';

  @override
  String docUnlinkFrom(String title) {
    return 'Ta bort länken till $title';
  }

  @override
  String get clSection => 'Checklista';

  @override
  String clForDate(String date) {
    return 'Checklista för $date';
  }

  @override
  String get clForThisTime => 'Checklista för den här gången';

  @override
  String get clAddHint => 'Lägg till en punkt';

  @override
  String get clAdd => 'Lägg till';

  @override
  String get clEdit => 'Ändra punkten';

  @override
  String clRemove(String text) {
    return 'Ta bort $text';
  }

  @override
  String clTick(String text) {
    return 'Bocka av $text';
  }

  @override
  String clUntick(String text) {
    return 'Ta bort bocken för $text';
  }

  @override
  String clProgress(int done, int total) {
    return '$done av $total';
  }

  @override
  String get clPerTimeHint =>
      'Bockas av för varje gång: öppna en gång i tidslinjen eller kalendern. Ändringar här gäller varje gång.';

  @override
  String get clOwnNote => 'Den här gången har en egen lista.';

  @override
  String get clFollowNote =>
      'Uppgiftens lista, avbockad för den här gången. En ändring här gäller bara den här gången.';

  @override
  String get clEmptyOwn => 'Inget på listan den här gången.';

  @override
  String get clCopyEarlier => 'Kopiera listan från en tidigare gång…';

  @override
  String get clEarlierTitle => 'Vilken lista ska kopieras?';

  @override
  String get clNoEarlier => 'Ingen annan gång har en egen lista än.';

  @override
  String get clAnotherTime => 'En annan gång';

  @override
  String clItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count punkter',
      one: '1 punkt',
    );
    return '$_temp0';
  }

  @override
  String get clMenu => 'Åtgärder för checklistan';

  @override
  String clTooMany(int max) {
    return 'En checklista har högst $max punkter.';
  }

  @override
  String get filesSection => 'Filer';

  @override
  String get filesAdd => 'Lägg till en fil eller bild';

  @override
  String get filesRemove => 'Ta bort filen';

  @override
  String filesAlready(String name) {
    return '$name finns redan här.';
  }

  @override
  String filesElsewhere(String size) {
    return '$size · på en annan enhet';
  }

  @override
  String get filesElsewhereShort => 'På en annan enhet';

  @override
  String get filesUnreadableShort => 'Kan inte läsas';

  @override
  String get filesOnThisDevice =>
      'Filer stannar på enheten där de lades till; andra enheter visar deras namn.';

  @override
  String get tvScope => 'Ändringar gäller';

  @override
  String get tvEveryTime => 'Varje gång';

  @override
  String get tvThisRepeat => 'Den här upprepningen';

  @override
  String tvOnlyDate(String date) {
    return 'Bara $date';
  }

  @override
  String get tvOnlyThisTime => 'Bara den här gången';

  @override
  String get tvFromTask => 'Som uppgiften har det';

  @override
  String get tvFromRepeat => 'Som varje gång i den här upprepningen har det';

  @override
  String get tvSetHere => 'Ändrat här';

  @override
  String get tvClear => 'Ta bort den här ändringen';

  @override
  String get tvChooseSubtasks => 'Välj deluppgifterna…';

  @override
  String get tvSubtasksTitle => 'Deluppgifter för de här gångerna';

  @override
  String get tvAllSubtasks => 'Alla deluppgifter';

  @override
  String tvSomeSubtasks(int shown, int total) {
    return '$shown av $total deluppgifter';
  }

  @override
  String get clRepeatOwnNote =>
      'Varje gång i den här upprepningen börjar från den här listan.';

  @override
  String get clRepeatFollowNote =>
      'Uppgiftens lista. En ändring här gäller varje gång i den här upprepningen.';

  @override
  String get clFollowRepeatNote =>
      'Den här upprepningens lista, avbockad för den här gången. En ändring här gäller bara den här gången.';

  @override
  String get lockTitle => 'Lås deluppgifterna';

  @override
  String get lockHint =>
      'De behåller sin plats i Översikt: ingen dra eller flytta.';

  @override
  String get lockLock => 'Lås deluppgifterna';

  @override
  String get lockUnlock => 'Lås upp deluppgifterna';

  @override
  String subtreeCount(int done, int total) {
    return '$done av $total deluppgifter';
  }

  @override
  String subtreeRemove(String title) {
    return 'Ta bort $title från den här gången';
  }

  @override
  String get timePageTitle => 'Den här gången';

  @override
  String get timeOpenDetails => 'Detaljer för den här gången';

  @override
  String get timeOpenWholeTask => 'Visa hela uppgiften';

  @override
  String get timeOpenWholeEvent => 'Visa hela händelsen';

  @override
  String get timeRenameThis => 'Byt namn på den här gången';

  @override
  String get timeChangePlaceThis => 'Ändra platsen för den här gången';

  @override
  String get timeUndoThis => 'Ångra ändringarna för den här gången';

  @override
  String timeRenamedFrom(String title) {
    return 'Bara den här gången; händelsen heter $title';
  }

  @override
  String get timeOnce => 'En gång';

  @override
  String get timeRepeats => 'Upprepas';

  @override
  String get timeExtra => 'En annan gång';

  @override
  String get timeMoved => 'Flyttad';

  @override
  String get timeCancelled => 'Inställd';

  @override
  String get evNotesFromEvent => 'Som händelsen har det';

  @override
  String get apWorkspace => 'Arbetsyta i breda fönster';

  @override
  String get apWorkspaceHint =>
      'Sidofält och flikar: skärmar, uppgifter, gånger, händelser och dokument öppnas som flikar. Av: en skärm i taget.';

  @override
  String get wsOpenToSide => 'Öppna vid sidan';

  @override
  String get wsMoveLeft => 'Flytta till rutan till vänster';

  @override
  String get wsMoveRight => 'Flytta till rutan till höger';

  @override
  String get wsCloseOthers => 'Stäng de andra flikarna';

  @override
  String get wsQuickOpenHint =>
      'Gå till en flik, skärm, uppgift, händelse, ett dokument eller mål';

  @override
  String get wsQuickOpenNothing => 'Inga träffar';

  @override
  String get wsEventGone => 'Den här händelsen finns inte längre.';

  @override
  String get stResults => 'Mätta uppgifter';

  @override
  String get stSyncAssistant => 'Synkronisering och assistent';

  @override
  String get apCardStyle => 'Kort';

  @override
  String get apCardStyleHint =>
      'Hur uppgifter, händelser och listor visar sin färg i översikten och på tidslinjen.';

  @override
  String get apCardSideBar => 'Sidofält';

  @override
  String get apCardFilled => 'Fylld';

  @override
  String get calColours => 'Färger';

  @override
  String get calColoursHint =>
      'Lördag och söndag i kalendrarna och på tidslinjen, och tidslinjens dagrubriker.';

  @override
  String get calSaturday => 'Lördag';

  @override
  String get calSunday => 'Söndag';

  @override
  String get calDayHeaders => 'Dagrubriker på tidslinjen';

  @override
  String get calDayHeadersHint =>
      'Som temat. I dag, lördag och söndag behåller sin egen.';

  @override
  String get calColourNone => 'Ingen (som temat)';

  @override
  String get cpHex => 'Hex-kod';

  @override
  String get cpSample => 'lör 12 · sön 13';

  @override
  String get cpNone => 'Ingen färg';

  @override
  String get cpUse => 'Använd';

  @override
  String get cpShade => 'Nyans: mättnad och ljusstyrka';

  @override
  String get cpHue => 'Färgton';

  @override
  String get docNewMindmap => 'Ny tankekarta';

  @override
  String get docNewFlowchart => 'Nytt flödesschema';

  @override
  String get docNewSketch => 'Ny skiss';

  @override
  String get docNewFlashcards => 'Nya minneskort';

  @override
  String docComingSoon(String what) {
    return '$what: kommer i en senare version.';
  }

  @override
  String get tlShowGrid => 'Visa som tidsrutnät';

  @override
  String get tlShowList => 'Visa som lista';

  @override
  String get tlSkipEmptyDays => 'Hoppa över dagar utan objekt';

  @override
  String get tlShowEveryDay => 'Visa alla dagar';

  @override
  String get stLinkPreview => 'Ett länkat dokument';

  @override
  String get stLinkPreviewHint =>
      'Ett tryck på en länk visar början av dokumentet; öppna det eller läs vidare';

  @override
  String get stLinkPreviewSheet => 'Längst ned';

  @override
  String get stLinkPreviewPopup => 'I ett fönster';

  @override
  String get docToolToggle => 'Hopfällbar (växla)';

  @override
  String get docToggleOpen => 'Visa innehållet';

  @override
  String get docToggleClose => 'Dölj innehållet';

  @override
  String docFoldedLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rader till',
      one: '1 rad till',
    );
    return '$_temp0';
  }

  @override
  String get addKindTask => 'Uppgift';

  @override
  String get addKindEvent => 'Händelse';

  @override
  String get addNewSubtask => 'Ny deluppgift';

  @override
  String get addWhen => 'När';

  @override
  String get addStart => 'Start';

  @override
  String get addEnd => 'Slut';

  @override
  String get addDue => 'Förfaller';

  @override
  String get addRepeat => 'Upprepa';

  @override
  String get addFullPage => 'Öppna hela sidan';

  @override
  String get addTitleNeeded => 'Skriv en titel.';

  @override
  String get addStartNeeded => 'Välj när det börjar.';

  @override
  String addSavedNotAll(String why) {
    return 'Tillagd, men inte allt: $why';
  }

  @override
  String spanLabel(int n, String when) {
    return '$n. $when';
  }

  @override
  String get whenOnGrid => 'Välj i tidsrutnätet';

  @override
  String get whenOnFields => 'Välj med fälten';

  @override
  String get gridSpansHint =>
      'Tryck på en ledig tid för att lägga till den. Den första är dess egen tid; de andra är andra tider.';

  @override
  String get gridZoneFirst =>
      'Rutnätet använder den här enhetens klocka: ställ först tidszonen till enhetens.';

  @override
  String spanRemove(String when) {
    return 'Ta bort $when';
  }

  @override
  String get itemTimes => 'Tiderna';

  @override
  String get itemTimesGrid => 'Rutnät';

  @override
  String get itemTimesList => 'Lista';

  @override
  String get itemTimesNone => 'Inget är planerat än.';

  @override
  String get calPinDocument => 'Fäst ett dokument här';

  @override
  String get calPickDocument => 'Vilket dokument ska fästas?';

  @override
  String get calNoDocuments => 'Inga dokument än.';

  @override
  String pinToRead(String time) {
    return 'Att läsa, $time';
  }

  @override
  String get pinRemove => 'Lossa';

  @override
  String get pinOpen => 'Öppna dokumentet';

  @override
  String get navArrange => 'Ordna menyn';

  @override
  String get navArrangeSetting =>
      'Ordningen och det den visar, på den här enheten';

  @override
  String get navArrangeTitle => 'Ordna menyn';

  @override
  String get navArrangeHint =>
      'Dra i handtaget för att ändra ordningen; avmarkera för att dölja. Bara på den här enheten.';

  @override
  String navArrangeDrag(String name) {
    return 'Dra $name';
  }

  @override
  String get navArrangeAlways => 'Visas alltid';

  @override
  String get navArrangeReset => 'Som från början';

  @override
  String get navArrangeDone => 'Klar';

  @override
  String get docNewFolder => 'Ny mapp';

  @override
  String get docRenameFolder => 'Byt namn på mappen';

  @override
  String get docNotInFolder => 'Inte i någon mapp';

  @override
  String get docMoveToFolder => 'Flytta till mapp…';

  @override
  String get docPickFolder => 'Till vilken mapp?';

  @override
  String get docNoFolder => 'Ingen mapp';

  @override
  String docFolderTrashed(String title) {
    return '”$title” flyttades till papperskorgen med sina dokument.';
  }

  @override
  String docFolderCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dokument',
      one: '1 dokument',
      zero: 'Tom',
    );
    return '$_temp0';
  }

  @override
  String get docFolderEmpty => 'Det finns inga dokument i den här mappen än.';

  @override
  String get mmUndo => 'Ångra';

  @override
  String get mmRedo => 'Gör om';

  @override
  String get mmAddChild => 'Lägg till under';

  @override
  String get mmAddSibling => 'Lägg till på samma nivå';

  @override
  String get mmEdit => 'Redigera text';

  @override
  String get mmDelete => 'Ta bort';

  @override
  String get mmDeleteNodeOnly => 'Ta bort noden, behåll undernoderna';

  @override
  String get mmDuplicate => 'Duplicera grenen';

  @override
  String get mmPromote => 'Flytta upp en nivå';

  @override
  String get mmDemote => 'Flytta ned en nivå';

  @override
  String get mmMoveUp => 'Flytta upp';

  @override
  String get mmMoveDown => 'Flytta ned';

  @override
  String get mmCollapse => 'Fäll ihop';

  @override
  String get mmExpand => 'Fäll ut';

  @override
  String get mmExpandAll => 'Fäll ut alla';

  @override
  String get mmCollapseAll => 'Fäll ihop alla';

  @override
  String get mmFocusBranch => 'Fokusera på grenen';

  @override
  String get mmShowWholeMap => 'Visa hela kartan';

  @override
  String get mmFitToScreen => 'Anpassa till skärmen';

  @override
  String get mmCenterRoot => 'Centrera roten';

  @override
  String get mmCenterSelected => 'Centrera markerad';

  @override
  String get mmZoomIn => 'Zooma in';

  @override
  String get mmZoomOut => 'Zooma ut';

  @override
  String get mmLink => 'Länka till en annan nod';

  @override
  String get mmLinkHint => 'Tryck på noden att länka till';

  @override
  String get mmCancel => 'Avbryt';

  @override
  String get mmDone => 'Klar';

  @override
  String get mmSearch => 'Sök';

  @override
  String get mmSearchHint => 'Sök i text och anteckningar';

  @override
  String get mmNoResults => 'Inga träffar';

  @override
  String get mmLayout => 'Layout';

  @override
  String get mmTheme => 'Tema';

  @override
  String get mmExportTitle => 'Exportera';

  @override
  String get mmImportTitle => 'Importera';

  @override
  String get mmProperties => 'Egenskaper';

  @override
  String get mmOutline => 'Disposition';

  @override
  String get mmText => 'Text';

  @override
  String get mmNotes => 'Anteckningar';

  @override
  String get mmTags => 'Taggar';

  @override
  String get mmAddTag => 'Lägg till tagg';

  @override
  String get mmReferences => 'Länkar till objekt';

  @override
  String get mmAddReference => 'Länka ett objekt';

  @override
  String get mmRelationships => 'Länkar mellan noder';

  @override
  String get mmRelationshipLabel => 'Etikett';

  @override
  String get mmRemoveRelationship => 'Ta bort länken';

  @override
  String get mmReverseRelationship => 'Vänd riktning';

  @override
  String get mmBackground => 'Fyllning';

  @override
  String get mmTextColor => 'Textfärg';

  @override
  String get mmShape => 'Form';

  @override
  String get mmBorder => 'Kantlinje';

  @override
  String get mmIcon => 'Ikon';

  @override
  String get mmBold => 'Fet';

  @override
  String get mmItalic => 'Kursiv';

  @override
  String get mmAlignment => 'Justering';

  @override
  String get mmClear => 'Rensa';

  @override
  String get mmNoSelection => 'Välj en nod för att se dess egenskaper';

  @override
  String get mmMore => 'Mer';

  @override
  String get mmHiddenNodes => 'dolda';

  @override
  String get mmMissingReference => 'Inte tillgänglig';

  @override
  String get mmMinimap => 'Minikarta';

  @override
  String get mmLayoutLeftToRight => 'Vänster till höger';

  @override
  String get mmLayoutRightToLeft => 'Höger till vänster';

  @override
  String get mmLayoutTopToBottom => 'Uppifrån och ned';

  @override
  String get mmLayoutBalanced => 'Båda sidor';

  @override
  String get mmLayoutRadial => 'Radiell';

  @override
  String get mmShapeRounded => 'Rundad';

  @override
  String get mmShapeRectangle => 'Rektangel';

  @override
  String get mmShapeEllipse => 'Ellips';

  @override
  String get mmShapePill => 'Kapsel';

  @override
  String get mmShapeUnderline => 'Understrykning';

  @override
  String get mmShapeNone => 'Ingen form';

  @override
  String get mmBorderSolid => 'Heldragen';

  @override
  String get mmBorderDashed => 'Streckad';

  @override
  String get mmBorderDotted => 'Prickad';

  @override
  String get mmBorderNone => 'Ingen';

  @override
  String get mmAlignStart => 'Början';

  @override
  String get mmAlignCenter => 'Mitten';

  @override
  String get mmAlignEnd => 'Slut';

  @override
  String get mmExportPng => 'Exportera som bild (PNG)';

  @override
  String get mmExportPdf => 'Exportera som PDF';

  @override
  String get mmExportSvg => 'Exportera som SVG';

  @override
  String get mmExportOpml => 'Exportera som disposition (OPML)';

  @override
  String get mmExportMarkdown => 'Exportera som Markdown';

  @override
  String get mmExportFailed => 'Tankekartan kunde inte exporteras.';

  @override
  String get fcCanvasLabel => 'Flödesschemats yta';

  @override
  String get fcUndo => 'Ångra';

  @override
  String get fcRedo => 'Gör om';

  @override
  String get fcDelete => 'Ta bort';

  @override
  String get fcDuplicate => 'Duplicera';

  @override
  String get fcCopy => 'Kopiera';

  @override
  String get fcCut => 'Klipp ut';

  @override
  String get fcPaste => 'Klistra in';

  @override
  String get fcSelectAll => 'Markera allt';

  @override
  String get fcGroup => 'Gruppera';

  @override
  String get fcUngroup => 'Dela upp grupp';

  @override
  String get fcEditText => 'Redigera text';

  @override
  String get fcZoomIn => 'Zooma in';

  @override
  String get fcZoomOut => 'Zooma ut';

  @override
  String get fcFitToScreen => 'Anpassa till skärmen';

  @override
  String get fcActualSize => 'Verklig storlek';

  @override
  String get fcCenterOnSelection => 'Centrera markeringen';

  @override
  String get fcSnapToGrid => 'Fäst mot rutnät';

  @override
  String get fcShowGrid => 'Visa rutnät';

  @override
  String get fcPanTool => 'Panoreringsverktyg';

  @override
  String get fcSelectTool => 'Markeringsverktyg';

  @override
  String get fcAddStep => 'Lägg till steg här';

  @override
  String get fcPalette => 'Former';

  @override
  String get fcProperties => 'Egenskaper';

  @override
  String get fcText => 'Text';

  @override
  String get fcNote => 'Anteckning';

  @override
  String get fcType => 'Typ';

  @override
  String get fcShape => 'Form';

  @override
  String get fcFillColor => 'Fyllnadsfärg';

  @override
  String get fcLabel => 'Etikett';

  @override
  String get fcCondition => 'Villkor';

  @override
  String get fcRoute => 'Koppling';

  @override
  String get fcDirection => 'Pilar';

  @override
  String get fcLineStyle => 'Linje';

  @override
  String get fcTitle => 'Rubrik';

  @override
  String get fcNothingSelected => 'Inget markerat';

  @override
  String get fcManySelected => 'Flera objekt markerade';

  @override
  String get fcDefaultColor => 'Standard';

  @override
  String get fcTextColor => 'Textfärg';

  @override
  String get fcLineColor => 'Linjefärg';

  @override
  String get fcBold => 'Fet';

  @override
  String get fcItalic => 'Kursiv';

  @override
  String get fcFontSize => 'Textstorlek';

  @override
  String get fcTags => 'Taggar (kommaseparerade)';

  @override
  String get fcIcon => 'Ikon';

  @override
  String get fcLineWidth => 'Linjebredd';

  @override
  String get fcResetRoute => 'Återställ dragning';

  @override
  String get fcWaypoints => 'Brytpunkter';

  @override
  String get fcLanes => 'Simbanor';

  @override
  String get fcAddLane => 'Lägg till bana';

  @override
  String get fcLaneSize => 'Banbredd';

  @override
  String get fcMoveEarlier => 'Flytta upp';

  @override
  String get fcMoveLater => 'Flytta ned';

  @override
  String get fcDeleteLane => 'Ta bort bana';

  @override
  String get fcLaneOrientation => 'Banriktning';

  @override
  String get fcLaneRows => 'Rader';

  @override
  String get fcLaneColumns => 'Kolumner';

  @override
  String get fcProfile => 'Kontroller';

  @override
  String get fcProfileBasic => 'Grundläggande';

  @override
  String get fcProfileProcess => 'Process';

  @override
  String get fcProfileStrict => 'Strikt';

  @override
  String get fcOpenSubprocess => 'Öppna delprocess';

  @override
  String get fcCreateSubprocess => 'Skapa delprocess';

  @override
  String get fcAutoLayout => 'Automatisk layout';

  @override
  String get fcLayoutTb => 'Uppifrån och ned';

  @override
  String get fcLayoutBt => 'Nedifrån och upp';

  @override
  String get fcLayoutLr => 'Vänster till höger';

  @override
  String get fcLayoutRl => 'Höger till vänster';

  @override
  String get fcApply => 'Verkställ';

  @override
  String get fcCancel => 'Avbryt';

  @override
  String get fcSearch => 'Sök';

  @override
  String get fcAllTypes => 'Alla typer';

  @override
  String get fcNoMatches => 'Inga träffar';

  @override
  String get fcPrevious => 'Föregående';

  @override
  String get fcNext => 'Nästa';

  @override
  String get fcSelectUpstream => 'Markera inkommande väg';

  @override
  String get fcSelectDownstream => 'Markera utgående väg';

  @override
  String get fcSelectConnected => 'Markera anslutna';

  @override
  String get fcEditLabel => 'Redigera etikett';

  @override
  String get fcDiagnostics => 'Kontroll av diagrammet';

  @override
  String get fcNoProblems => 'Inga problem hittades.';

  @override
  String get fcMiniMap => 'Översiktskarta';

  @override
  String get fcTypeStart => 'Start';

  @override
  String get fcTypeEnd => 'Slut';

  @override
  String get fcTypeProcess => 'Process';

  @override
  String get fcTypeDecision => 'Beslut';

  @override
  String get fcTypeInput => 'Indata';

  @override
  String get fcTypeOutput => 'Utdata';

  @override
  String get fcTypeDocument => 'Dokument';

  @override
  String get fcTypeDatabase => 'Databas';

  @override
  String get fcTypeSubprocess => 'Delprocess';

  @override
  String get fcTypeConnector => 'Anslutning';

  @override
  String get fcTypeManualOperation => 'Manuell åtgärd';

  @override
  String get fcTypeAnnotation => 'Kommentar';

  @override
  String get fcExportPng => 'Exportera som bild (PNG)';

  @override
  String get fcExportJson => 'Exportera som flödesschemafil (JSON)';

  @override
  String get fcExportFailed => 'Flödesschemat kunde inte exporteras.';

  @override
  String get skToolPen => 'Penna';

  @override
  String get skToolEraser => 'Strykradergummi';

  @override
  String get skToolSelect => 'Markera och transformera';

  @override
  String get skToolPan => 'Panorera';

  @override
  String get skToolShape => 'Form';

  @override
  String get skToolText => 'Text';

  @override
  String get skToolSticky => 'Klisterlapp';

  @override
  String get skToolFrame => 'Ram';

  @override
  String get skToolConnector => 'Koppling';

  @override
  String get skShapeRectangle => 'Rektangel';

  @override
  String get skShapeRoundedRectangle => 'Rundad rektangel';

  @override
  String get skShapeEllipse => 'Ellips';

  @override
  String get skShapeTriangle => 'Triangel';

  @override
  String get skShapePolygon => 'Polygon';

  @override
  String get skShapeLine => 'Linje';

  @override
  String get skShapeArrow => 'Pil';

  @override
  String get skShapeFreeform => 'Fri form';

  @override
  String get skModeWhiteboard => 'Whiteboardläge (växla till Skiss)';

  @override
  String get skModeSketch => 'Skissläge (växla till Whiteboard)';

  @override
  String skShapeTool(String kind) {
    return 'Form: $kind';
  }

  @override
  String get skInsertImage => 'Infoga bild';

  @override
  String get skFrames => 'Ramar';

  @override
  String get skFrameSelection => 'Rama in markeringen';

  @override
  String get skAddToFrame => 'Lägg till i vald ram';

  @override
  String get skRemoveFromFrame => 'Ta bort från ram';

  @override
  String get skDeleteFrameWithContents => 'Ta bort ram med innehåll';

  @override
  String get skFillNone => 'Ingen fyllning';

  @override
  String get skFillLight => 'Ljus fyllning';

  @override
  String get skFillSolid => 'Solid fyllning';

  @override
  String skFillTooltip(String fill) {
    return 'Formfyllning: $fill';
  }

  @override
  String skPolygonSidesTooltip(int sides) {
    return 'Polygonsidor: $sides';
  }

  @override
  String skPolygonSidesOption(int sides) {
    return '$sides sidor';
  }

  @override
  String get skRoutingStraight => 'Rak';

  @override
  String get skRoutingOrthogonal => 'Ortogonal';

  @override
  String skRoutingTooltip(String name) {
    return 'Dragning: $name';
  }

  @override
  String get skHeadNone => 'Ingen';

  @override
  String get skHeadArrow => 'Pil';

  @override
  String get skHeadTriangle => 'Triangel';

  @override
  String skHeadStartTooltip(String head) {
    return 'Start: $head';
  }

  @override
  String skHeadEndTooltip(String head) {
    return 'Slut: $head';
  }

  @override
  String get skDashSolid => 'Heldragen';

  @override
  String get skDashDashed => 'Streckad';

  @override
  String get skDashDotted => 'Prickad';

  @override
  String skDashTooltip(String dash) {
    return 'Linje: $dash';
  }

  @override
  String get skRemoveWaypoints => 'Ta bort mellanpunkter';

  @override
  String skFontSizeTooltip(String size) {
    return 'Teckenstorlek: $size';
  }

  @override
  String get skBold => 'Fet';

  @override
  String get skAlignStart => 'Start';

  @override
  String get skAlignCenter => 'Centrerad';

  @override
  String get skAlignEnd => 'Slut';

  @override
  String skAlignTooltip(String align) {
    return 'Justering: $align';
  }

  @override
  String get skStickyColor => 'Färg på klisterlapp';

  @override
  String get skBrushPen => 'Penna';

  @override
  String get skBrushPencil => 'Blyerts';

  @override
  String get skBrushBasic => 'Enkel';

  @override
  String get skBrushHighlighter => 'Överstrykningspenna';

  @override
  String skBrushTooltip(String type) {
    return 'Pensel: $type';
  }

  @override
  String skColorSwatch(String hex) {
    return 'Färg #$hex';
  }

  @override
  String skColorSwatchSelected(String hex) {
    return 'Färg #$hex, vald';
  }

  @override
  String skBrushWidth(String width) {
    return 'Bredd $width';
  }

  @override
  String skBrushOpacity(int percent) {
    return 'Opacitet $percent %';
  }

  @override
  String get skUndo => 'Ångra';

  @override
  String get skRedo => 'Gör om';

  @override
  String get skDeleteSelection => 'Ta bort markeringen';

  @override
  String get skDuplicate => 'Duplicera';

  @override
  String get skArrange => 'Ordna';

  @override
  String get skZToFront => 'Flytta längst fram';

  @override
  String get skZForward => 'Flytta framåt';

  @override
  String get skZBackward => 'Flytta bakåt';

  @override
  String get skZToBack => 'Flytta längst bak';

  @override
  String get skAlignAndDistribute => 'Justera och fördela';

  @override
  String get skAlignLeft => 'Vänsterjustera';

  @override
  String get skAlignCenterX => 'Centrera horisontellt';

  @override
  String get skAlignRight => 'Högerjustera';

  @override
  String get skAlignTop => 'Justera överkant';

  @override
  String get skAlignMiddle => 'Centrera vertikalt';

  @override
  String get skAlignBottom => 'Justera underkant';

  @override
  String get skDistributeH => 'Fördela horisontellt';

  @override
  String get skDistributeV => 'Fördela vertikalt';

  @override
  String get skFitToContent => 'Anpassa till innehållet';

  @override
  String get skZoom100 => 'Zooma till 100 %';

  @override
  String get skLayers => 'Lager';

  @override
  String get skAddLayer => 'Lägg till lager';

  @override
  String skLayerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count element',
      one: '1 element',
      zero: 'Inga element',
    );
    return '$_temp0';
  }

  @override
  String get skHideLayer => 'Dölj';

  @override
  String get skShowLayer => 'Visa';

  @override
  String get skLockLayer => 'Lås';

  @override
  String get skUnlockLayer => 'Lås upp';

  @override
  String get skUntitled => 'Namnlös skiss';

  @override
  String skLayerName(int number) {
    return 'Lager $number';
  }

  @override
  String skFrameTitle(int number) {
    return 'Ram $number';
  }

  @override
  String get skLossyTitle => 'Vissa bilder kan inte visas';

  @override
  String skLossyMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bilder saknas',
      one: '1 bild saknas',
    );
    return '$_temp0';
  }

  @override
  String skLossyDamaged(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bilder är skadade',
      one: '1 bild är skadad',
    );
    return '$_temp0';
  }

  @override
  String skLossyBoth(String first, String second) {
    return '$first och $second';
  }

  @override
  String skLossyMessage(String parts) {
    return '$parts. De sparas som de är (referenser och skadade data lämnas oförändrade), så inget går förlorat, men de visas fortfarande som platshållare.';
  }

  @override
  String get skLossyConfirm => 'Spara ändå';

  @override
  String get skActiveLayerMissing => 'Det aktiva lagret finns inte längre.';

  @override
  String skLayerLocked(String layer) {
    return 'Lagret \"$layer\" är låst. Lås upp det eller välj ett annat lager att rita på.';
  }

  @override
  String skLayerHidden(String layer) {
    return 'Lagret \"$layer\" är dolt. Visa det eller välj ett annat lager att rita på.';
  }

  @override
  String get skSelectOneFrame =>
      'Markera en ram tillsammans med de element som ska läggas till i den.';

  @override
  String get skElementLocked => 'Det här elementet är låst.';

  @override
  String get skImageMissing =>
      'En bild saknas. Platshållaren behålls; inget har tagits bort.';

  @override
  String get skImageDamaged =>
      'En bild är skadad. Platshållaren behålls; inget har tagits bort.';

  @override
  String skConnectorEnds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count kopplingsändar är fästa vid objekt som saknas eller inte kan ta emot kopplingar; de ritas på sin senast kända plats och behålls.',
      one:
          '1 kopplingsände är fäst vid ett objekt som saknas eller inte kan ta emot kopplingar; den ritas på sin senast kända plats och behålls.',
    );
    return '$_temp0';
  }

  @override
  String skConnectorValues(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count stilvärden för koppling stöds inte av den här versionen; standardvärdena visas och originalen behålls vid sparning.',
      one:
          '1 stilvärde för koppling stöds inte av den här versionen; standardvärdet visas och originalet behålls vid sparning.',
    );
    return '$_temp0';
  }

  @override
  String get skRejNotFound => 'Det här objektet finns inte längre.';

  @override
  String get skRejAlreadyExists =>
      'Ett objekt med den här identiteten finns redan.';

  @override
  String get skRejInsideGroup =>
      'Det här elementet ligger i en grupp. Dela först upp gruppen.';

  @override
  String get skRejNotTopLevel =>
      'Det här fungerar bara på element som inte ligger i en grupp.';

  @override
  String get skRejConnectorsTopLevel =>
      'Kopplingar kan inte läggas i en grupp.';

  @override
  String get skRejCannotAttach =>
      'Kopplingar kan bara fästas vid former, text, klisterlappar och bilder.';

  @override
  String get skRejInvalidAnchor =>
      'Den här punkten kan inte användas för att fästa en koppling.';

  @override
  String get skRejNoGeometry =>
      'Det här elementet har ingen kontur att arbeta med.';

  @override
  String get skRejNotALine => 'Det här fungerar bara på raka linjer och pilar.';

  @override
  String get skRejEndpointsCoincide =>
      'De två ändarna kan inte vara i samma punkt.';

  @override
  String get skRejNotFinite => 'Den här positionen ligger utanför ytan.';

  @override
  String get skRejWouldFlip => 'Formen kan inte göras mindre än ingenting.';

  @override
  String get skRejRotatedNonUniform =>
      'Roterade element kan bara ändras proportionellt.';

  @override
  String get skRejFrameNotRotatable => 'Ramar kan inte roteras.';

  @override
  String get skRejNotAFrame => 'Välj en ram för detta.';

  @override
  String get skRejFrameInFrame => 'En ram kan inte läggas i en annan ram.';

  @override
  String get skRejAlreadyInFrame => 'Det här elementet ligger redan i ramen.';

  @override
  String get skRejNotInFrame => 'Det här elementet ligger inte i en ram.';

  @override
  String get skRejFrameNeedsSize => 'Dra för att ge ramen en storlek.';

  @override
  String get skRejNothingSelected => 'Markera något först.';

  @override
  String get skRejNoExtent => 'Markeringen har ingen storlek.';

  @override
  String get skRejGroupNeedsTwo =>
      'Markera minst två element för att gruppera.';

  @override
  String get skRejDifferentLayers =>
      'De markerade elementen ligger på olika lager.';

  @override
  String get skRejNotAGroup => 'Det här är inte en grupp.';

  @override
  String get skRejNothingToDuplicate => 'Det finns inget att duplicera.';

  @override
  String get skRejAlignNeedsTwo => 'Markera minst två element för att justera.';

  @override
  String get skRejDistributeNeedsThree =>
      'Markera minst tre element för att fördela.';

  @override
  String get skRejLastLayer => 'Det sista lagret kan inte tas bort.';

  @override
  String get skRejInvalid => 'Ändringen kunde inte göras.';

  @override
  String skImportTooLarge(String size, String limit) {
    return 'Bilden är $size MB; gränsen är $limit MB.';
  }

  @override
  String get skImportType =>
      'Den här filen är inte en PNG-, JPEG-, WebP- eller GIF-bild.';

  @override
  String get skImportHeader =>
      'Bilden kunde inte läsas; filen kan vara skadad.';

  @override
  String skImportPixels(String width, String height, String limit) {
    return 'Bilden är $width x $height pixlar; gränsen är $limit pixlar per sida.';
  }

  @override
  String get skPlaceholderMissing => 'Bild saknas';

  @override
  String get skPlaceholderDamaged => 'Bild skadad';

  @override
  String get skPlaceholderUnreadable => 'Bilden kan inte läsas';

  @override
  String skImageNotExported(String id) {
    return 'En bild kunde inte ritas ($id); en platshållare ritades i stället.';
  }

  @override
  String get skCanvasLabel => 'Skissyta';

  @override
  String get skTextEditorLabel => 'Text';

  @override
  String get skThisDeviceOnly => 'Endast på den här enheten';

  @override
  String get skNeedsUpdate =>
      'Den här skissen sparades av en nyare version av LifeFlow. Uppdatera LifeFlow för att öppna den; den behålls som den är.';

  @override
  String get skFileMissing =>
      'Filen för den här skissen finns inte på den här enheten eller kan inte läsas.';

  @override
  String get skReasonAutosave => 'Sparades automatiskt';

  @override
  String get skNotSavedBanner => 'Inte sparad: vissa bilder saknas.';

  @override
  String get skExportPng => 'Exportera som PNG';

  @override
  String get skExportSkch => 'Exportera som Sketch-fil';

  @override
  String get skExportSizeTitle => 'Välj storlek';

  @override
  String skExportSize(String scale, int width, int height) {
    return '$scale× · $width × $height px';
  }

  @override
  String skExportTooBig(int limit, int side) {
    return 'För stor: mer än $side px per sida eller $limit MB pixlar';
  }

  @override
  String get skExportEmpty => 'Inget att exportera: skissen är tom.';

  @override
  String get skExportFailed => 'Exporten gick inte att göra.';

  @override
  String get skExportBigTitle => 'En stor fil';

  @override
  String skExportBigBody(int mb) {
    return 'Filen blir cirka $mb MB. Den skapas i minnet och kan ta en stund. Fortsätta?';
  }

  @override
  String get skExportContinue => 'Exportera';

  @override
  String skExportFileTooBig(int limit, int mb) {
    return 'För stor att exportera: cirka $mb MB; högst $limit MB.';
  }

  @override
  String get dataPreparingExport => 'Förbereder exporten …';

  @override
  String get dataReadingFile => 'Läser filen …';

  @override
  String get dataRestoring => 'Återställer …';

  @override
  String get dataExportBigTitle => 'En stor export';

  @override
  String dataExportBigBody(int mb) {
    return 'Exporten blir cirka $mb MB. Den skrivs först på den här enheten och kopieras sedan dit du väljer. Fortsätta?';
  }

  @override
  String dataExportOverLimit(int limit, int mb) {
    return 'Exporten blir cirka $mb MB, mer än de $limit MB en återställning tar. Du kan spara den, men den här versionen kan inte återställa den. Fortsätta?';
  }

  @override
  String get syReviewSketch =>
      'Båda enheterna ändrade den här teckningen. Den nyare visas; den andra finns kvar i skissens historik som en konfliktkopia.';

  @override
  String get syFilesNoRoomTitle => 'Inget utrymme på servern för teckningar';

  @override
  String get syFilesNoRoomBody =>
      'Serverns lagring är full. Skisser stannar på den här enheten och väntar; allt annat synkroniseras. Skisser som raderats för gott lämnar servern 30 dagar senare, eller så ger en större plan mer utrymme.';

  @override
  String get syFilesUnreachableTitle => 'Teckningar väntar på att skickas';

  @override
  String get syFilesUnreachableBody =>
      'Serverns fillagring kunde inte nås. Skisser stannar på den här enheten och skickas vid nästa synkronisering; allt annat synkroniserades.';

  @override
  String get syFilesFailedTitle => 'Servern tog inte emot teckningar';

  @override
  String get syFilesFailedBody =>
      'Den kanske inte är konfigurerad för filer än. Skisser stannar på den här enheten och väntar; allt annat synkroniseras.';

  @override
  String syFilesRoom(String used) {
    return 'Teckningar på servern: $used';
  }

  @override
  String get syFilesRoomHint => 'En gratisplan rymmer 1 GB filer totalt.';

  @override
  String get syFilesRoomNearlyFull =>
      'Nästan fullt: en gratisplan rymmer 1 GB filer totalt. Radera skisser du inte längre behöver för att få plats.';

  @override
  String get navGoals => 'Mål';

  @override
  String get navSettings => 'Inställningar';

  @override
  String get navProfiles => 'Profiler';

  @override
  String get habitsAdd => 'Lägg till vana';

  @override
  String get habitsNew => 'Ny vana';

  @override
  String get habitsLoadError => 'Vanorna kunde inte läsas in.';

  @override
  String get habitsLoading => 'Läser in vanor';

  @override
  String get habitsEmpty =>
      'Inga vanor ännu. Lägg till en med + eller öppna en uppgifts meny och välj \"Vana och mål…\".';

  @override
  String get habitsNoRepeat => 'Ingen upprepning';

  @override
  String habitsAddMeasurement(Object title) {
    return 'Lägg till ett mätvärde för $title';
  }

  @override
  String get resultsTitle => 'Mätta uppgifter som du bockar av själv';

  @override
  String get resultsHint =>
      'Det som sparas för varje period. Perioder som slutar efter en ändring följer den. Det som redan sparats ligger kvar.';

  @override
  String get resultsTarget => 'Bedöm efter målet';

  @override
  String get resultsTargetHint => 'Uppnått, ej uppnått eller inga data.';

  @override
  String get resultsTick => 'Räkna avbockningen';

  @override
  String get resultsTickHint => 'Klar när den är avbockad, annars missad.';

  @override
  String get resultsCouldNotLoad => 'Inställningen kunde inte läsas in.';

  @override
  String get calNewAllDayEvent => 'Ny heldagshändelse';

  @override
  String get apDragHandles => 'Dragreglage';

  @override
  String get apDragHandlesHint =>
      'I Översikt. Utan dem trycker och håller du på en rad för att flytta den.';

  @override
  String get apAuto => 'Auto';

  @override
  String get apAlways => 'Alltid';

  @override
  String get apNever => 'Aldrig';

  @override
  String get apFont => 'Teckensnitt';

  @override
  String get apFontSystem => 'System';

  @override
  String get apTextSize => 'Textstorlek';

  @override
  String apTextSizeValue(int percent) {
    return '$percent %';
  }

  @override
  String get apTextSizeHint => 'Utöver enhetens textstorlek.';

  @override
  String get tpTitle => 'Uppgift';

  @override
  String get tpGone => 'Uppgiften finns inte längre.';

  @override
  String get tpFocus => 'Fokus';

  @override
  String get tpTrash => 'Flytta till papperskorgen';

  @override
  String get tpRename => 'Byt namn';

  @override
  String tpUnder(Object title) {
    return 'Deluppgift av $title';
  }

  @override
  String get tpList => 'Lista';

  @override
  String get tpColour => 'Färg';

  @override
  String get tpNotes => 'Anteckningar';

  @override
  String get tpNotesHint => 'Lägg till anteckningar';

  @override
  String get tpSaveNotes => 'Spara anteckningar';

  @override
  String get tpPlan => 'Planera';

  @override
  String get tpSchedule => 'Schema och påminnelser';

  @override
  String get tpNotScheduled => 'Inte schemalagd';

  @override
  String get tpNotTracked => 'Följs inte';

  @override
  String get tpSubtasks => 'Deluppgifter';

  @override
  String get sySync => 'Synk';

  @override
  String get sySyncOff => 'Av · data stannar på den här enheten';

  @override
  String get syUpToDate => 'Synkad';

  @override
  String syUpToDateAt(Object time) {
    return 'Synkad $time';
  }

  @override
  String get syNotSyncedYet => 'Inte synkad ännu';

  @override
  String get sySyncing => 'Synkar…';

  @override
  String syWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ändringar att skicka',
      one: '1 ändring att skicka',
    );
    return '$_temp0';
  }

  @override
  String get syOffline => 'Servern kan inte nås · försöker igen';

  @override
  String get sySignedOut => 'Utloggad · logga in för att synka';

  @override
  String get syUpdateNeeded => 'Uppdatera LifeFlow för att fortsätta synka';

  @override
  String get syKeyChanged =>
      'Konfigurerad igen på en annan enhet · stäng av och slå på synk';

  @override
  String get syWorkspaceGone => 'Den synkade kopian togs bort';

  @override
  String get syNotYours => 'Det här kontot kan inte synka den här profilen';

  @override
  String get syFailed => 'Synkningen misslyckades · försöker igen';

  @override
  String syReviewsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ändringar att granska',
      one: '1 ändring att granska',
    );
    return '$_temp0';
  }

  @override
  String syStatusAndReviews(Object status, Object reviews) {
    return '$status · $reviews';
  }

  @override
  String get sySyncThisProfile => 'Synka den här profilen';

  @override
  String get sySyncThisProfileHint =>
      'Håller profilen likadan på de enheter som är inloggade på kontot. Helt krypterat: servern kan inte läsa din data.';

  @override
  String get syNotAvailable =>
      'Synk är inte tillgängligt i den här versionen av LifeFlow.';

  @override
  String get sySignInFirst =>
      'Logga in på ett konto för att synka den här profilen.';

  @override
  String get syLockedProfile =>
      'Utloggad. Logga in igen för att synka den här profilen.';

  @override
  String get syOpenProfiles => 'Öppna profiler';

  @override
  String get sySyncNow => 'Synka nu';

  @override
  String get syWhenToSync => 'När ska synk ske';

  @override
  String get syAutomatic => 'Automatiskt';

  @override
  String get syAutomaticHint =>
      'När appen öppnas, några sekunder efter en ändring och med några minuters mellanrum medan den är öppen';

  @override
  String get syOnlySyncNow => 'Bara när jag trycker på ”Synka nu”';

  @override
  String get syOnlySyncNowHint =>
      'Inget skickas eller tas emot förrän du trycker';

  @override
  String get syUndoJoin => 'Ångra anslutningen';

  @override
  String get syUndoJoinHint =>
      'Återställer enheten som den var innan den anslöt. Det som redan skickats finns kvar på dina andra enheter.';

  @override
  String get syUndoJoinTitle => 'Ångra anslutningen?';

  @override
  String get syUndoJoinBody =>
      'Enheten går tillbaka till sin data från före anslutningen och synk stängs av. Det som redan skickats finns kvar på dina andra enheter.';

  @override
  String get syUndo => 'Ångra';

  @override
  String get syUndone => 'Enheten är tillbaka som den var innan den anslöt.';

  @override
  String get syTurnOffTitle => 'Stänga av synk?';

  @override
  String get syTurnOffBody =>
      'Enheten slutar synka den här profilen. Datan finns kvar här och dina andra enheter behåller sina kopior.';

  @override
  String get syTurnOff => 'Stäng av';

  @override
  String get syTurnedOff => 'Synk är av. Datan stannar på den här enheten.';

  @override
  String get syDeleteServer => 'Ta bort min data från servern';

  @override
  String get syDeleteServerHint =>
      'Tar bort den synkade kopian. Datan på den här enheten finns kvar.';

  @override
  String get syDeleteServerTitle => 'Ta bort din data från servern?';

  @override
  String get syDeleteServerBody =>
      'Den krypterade kopian på servern tas bort och synk stängs av. Den här enheten behåller sin data. Dina andra enheter behåller sin, men kan inte längre synka.';

  @override
  String get syDelete => 'Ta bort';

  @override
  String get syDeleted => 'Din data har tagits bort från servern.';

  @override
  String get syUpdateTitle => 'Uppdatera LifeFlow';

  @override
  String get syUpdateBody =>
      'En annan enhet använder en nyare LifeFlow. Den här enheten skickar fortfarande sina ändringar, men kan inte ta emot de nyare förrän den uppdateras.';

  @override
  String get syKeyChangedTitle => 'Synk konfigurerades igen';

  @override
  String get syKeyChangedBody =>
      'En annan enhet konfigurerade synk igen med en ny nyckel. Stäng av synk här och slå sedan på den med den nya återställningsnyckeln eller lösenfrasen.';

  @override
  String get syWorkspaceGoneTitle => 'Den synkade kopian togs bort';

  @override
  String get syWorkspaceGoneBody =>
      'Den synkade kopian av den här profilen togs bort från servern. Stäng av synk här. Om du slår på den igen skapas en ny synkad kopia.';

  @override
  String get syReviewsTitle => 'Ändringar att granska';

  @override
  String get syNoReviews => 'Inget att granska.';

  @override
  String get syReviewChanged =>
      'Ändrad på två enheter. Den nyare ändringen behölls.';

  @override
  String get syReviewDeleted =>
      'Borttagen på en enhet och redigerad på en annan. Den ligger i papperskorgen med redigeringarna: återställ den därifrån för att få tillbaka den.';

  @override
  String get syReviewUnreadable =>
      'En ändring som den här versionen av LifeFlow inte kan läsa.';

  @override
  String get syKeptValue => 'Behölls';

  @override
  String get syOtherValue => 'Den andra ändringen';

  @override
  String get syEmptyValue => '(tomt)';

  @override
  String get syKeepThis => 'Behåll den här';

  @override
  String get syTakeOther => 'Ta den andra';

  @override
  String get syDismiss => 'OK';

  @override
  String syRecordKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'task': 'Uppgift',
        'event': 'Händelse',
        'taskList': 'Lista',
        'calendar': 'Kalender',
        'schedule': 'Schema',
        'reminder': 'Påminnelse',
        'exception': 'Ändring av ett tillfälle',
        'goal': 'Mål',
        'milestone': 'Delmål',
        'goalLink': 'Mållänk',
        'focusSession': 'Fokussession',
        'periodResult': 'Vanaresultat',
        'workspaceSettings': 'Inställningar',
        'document': 'Dokument',
        'documentRevision': 'Dokumentversion',
        'documentLink': 'Dokumentlänk',
        'aiSession': 'Assistentsession',
        'aiMessage': 'Assistentmeddelande',
        'aiProposal': 'Assistentförslag',
        'sketch': 'Skiss',
        'other': 'Objekt',
      },
    );
    return '$_temp0';
  }

  @override
  String syRecordOf(Object kind, Object title) {
    return '$kind: $title';
  }

  @override
  String get syTurnOnTitle => 'Slå på synk';

  @override
  String get syChecking => 'Kontrollerar kontot…';

  @override
  String get syTryAgain => 'Försök igen';

  @override
  String get syProtectTitle => 'Hur vill du skydda din data?';

  @override
  String get syProtectBody =>
      'Datan krypteras på den här enheten innan den skickas. För att öppna den på en annan enhet behövs en av dessa. Om den går förlorad kan den synkade kopian inte öppnas, inte ens av oss.';

  @override
  String get syUseRecoveryKey => 'Återställningsnyckel (rekommenderas)';

  @override
  String get syUseRecoveryKeyHint =>
      '24 ord, skapade åt dig. Skriv ner eller spara dem.';

  @override
  String get syUsePassphrase => 'Lösenfras';

  @override
  String get syUsePassphraseHint =>
      'En lång fras som du väljer, minst 12 tecken.';

  @override
  String get syYourRecoveryKey => 'Din återställningsnyckel';

  @override
  String get syRecoveryKeyBody =>
      'Skriv ner de 24 orden i ordning eller spara dem i en fil, och förvara dem säkert. De behövs för att synka en annan enhet.';

  @override
  String get syRecoveryKeyQr => 'QR-kod för återställningsnyckeln';

  @override
  String get sySaveToFile => 'Spara i en fil';

  @override
  String get sySaved => 'Sparad.';

  @override
  String get syRecoveryKeyFileHeader =>
      'Återställningsnyckel för LifeFlow. Förvara den säkert: den som har den och ditt konto kan läsa din synkade data.';

  @override
  String get syNext => 'Nästa';

  @override
  String get syBack => 'Tillbaka';

  @override
  String get syConfirmKeyTitle => 'Bekräfta återställningsnyckeln';

  @override
  String syConfirmKeyBody(int first, int second) {
    return 'Skriv ord $first och $second i återställningsnyckeln.';
  }

  @override
  String syWordN(int n) {
    return 'Ord $n';
  }

  @override
  String get syTurnOn => 'Slå på synk';

  @override
  String get syChoosePassphrase => 'Välj en lösenfras';

  @override
  String get syPassphrase => 'Lösenfras';

  @override
  String get syRepeatPassphrase => 'Upprepa lösenfrasen';

  @override
  String get syPassphraseHint =>
      'Minst 12 tecken. Några orsakslösa ord är lätta att komma ihåg och svåra att gissa.';

  @override
  String get syPassphrasesDiffer => 'De två lösenfraserna är inte lika.';

  @override
  String get syJoinTitle => 'Anslut till din synkade data';

  @override
  String get syJoinBody =>
      'Kontot synkar redan från en annan enhet. Lås upp dess data:';

  @override
  String get syRecoveryKey => 'Återställningsnyckel';

  @override
  String get syRecoveryKeyHint => 'De 24 orden, åtskilda av mellanslag';

  @override
  String get syJoinWhat => 'Och datan som redan finns på den här enheten?';

  @override
  String get syJoinMerge => 'Lägg till den i den synkade datan (rekommenderas)';

  @override
  String get syJoinMergeHint =>
      'Båda behålls: den här enhetens data och kontots.';

  @override
  String get syJoinReplace => 'Använd bara den synkade datan';

  @override
  String get syJoinReplaceHint =>
      'Enhetens data sparas först i en fil och ersätts sedan. Det går att ångra.';

  @override
  String get syJoin => 'Anslut';

  @override
  String get syTurnedOn => 'Synk är på.';

  @override
  String get syJoined => 'Den här enheten synkar nu med ditt konto.';

  @override
  String get syExportSaved => 'Enhetens tidigare data sparades i en fil.';

  @override
  String get syExportNotSaved =>
      'Enhetens tidigare data sparades inte i en fil. Du kan fortfarande ångra anslutningen.';

  @override
  String syProblem(String problem) {
    String _temp0 = intl.Intl.selectLogic(
      problem,
      {
        'offline':
            'Servern kan inte nås. Kontrollera anslutningen och försök igen.',
        'signedOut': 'Du är utloggad. Logga in igen under Profiler.',
        'notYours': 'Det här kontot kan inte synka den här profilen.',
        'recoveryKeyNotConfirmed':
            'Orden stämmer inte. Kontrollera orden på de platserna.',
        'recoveryKeyInvalid': 'Det är inte en giltig återställningsnyckel.',
        'wrongRecoveryKey':
            'Den återställningsnyckeln öppnar inte kontots data.',
        'wrongPassphrase': 'Den lösenfrasen öppnar inte kontots data.',
        'passphraseTooShort': 'Använd minst 12 tecken.',
        'passphraseTooCommon': 'Lösenfrasen är för vanlig. Välj en annan.',
        'alreadyOn': 'Synk är redan på.',
        'notOn': 'Synk är av.',
        'nothingToUndo': 'Det finns inget att ångra.',
        'reviewGone':
            'Detta är redan stängt, eller så finns objektet inte längre.',
        'other': 'Något gick fel. Försök igen.',
      },
    );
    return '$_temp0';
  }

  @override
  String get spSpaces => 'Utrymmen';

  @override
  String get spPersonal => 'Personligt';

  @override
  String get spNewSpace => 'Nytt utrymme…';

  @override
  String get spJoinSpace => 'Anslut med kod…';

  @override
  String spChooseSpace(String name) {
    return 'Utrymmen: $name';
  }

  @override
  String get spUnnamed => 'Ett delat utrymme';

  @override
  String spRole(String role) {
    String _temp0 = intl.Intl.selectLogic(
      role,
      {
        'owner': 'Ägare',
        'editor': 'Redaktör',
        'viewer': 'Läsare',
        'other': 'Medlem',
      },
    );
    return '$_temp0';
  }

  @override
  String spPeople(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n personer',
      one: '1 person',
    );
    return '$_temp0';
  }

  @override
  String get spViewOnly => 'Endast visning';

  @override
  String get spLeftCopy =>
      'En skrivskyddad kopia: du är inte längre med i det här utrymmet';

  @override
  String get spLeftExport =>
      'Du är inte längre med i det här utrymmet. Exportera en kopia och ta sedan bort det.';

  @override
  String spBarLabel(String name, String details) {
    return '$name, $details. Utrymmesinformation';
  }

  @override
  String get spSpaceName => 'Utrymmets namn';

  @override
  String get spCreate => 'Skapa';

  @override
  String get spCreated =>
      'Utrymmet är klart. Bjud in någon från dess information.';

  @override
  String get spJoinTitle => 'Anslut till ett utrymme';

  @override
  String get spJoinHint =>
      'Koden eller länken lifeflow://join/ som du har fått';

  @override
  String get spJoinNameHint => 'Hur de andra i utrymmet känner igen dig';

  @override
  String get spJoinNameNeeded =>
      'Skriv ditt namn: de andra i utrymmet känner igen dig på det.';

  @override
  String get spLook => 'Titta';

  @override
  String spInvitedAs(String role) {
    return 'Du är inbjuden som $role.';
  }

  @override
  String get spJoinApproveNote =>
      'Ägaren släpper in dig efter att du har frågat. Tills dess syns inget av utrymmet.';

  @override
  String get spJoinAtOnceNote => 'Du kommer in så fort du ansluter.';

  @override
  String get spRulesTitle => 'Utrymmets regler';

  @override
  String spLeaveRuleText(String rule) {
    String _temp0 = intl.Intl.selectLogic(
      rule,
      {
        'disappear':
            'Om du lämnar eller tas bort försvinner utrymmet från dina enheter.',
        'disappearWithExport':
            'Om du lämnar eller tas bort kan du först exportera en kopia. Därefter försvinner det från dina enheter.',
        'keepReadOnly':
            'Om du lämnar eller tas bort behåller du en skrivskyddad kopia av innehållet.',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String spExportRuleText(String rule) {
    String _temp0 = intl.Intl.selectLogic(
      rule,
      {
        'ownerOnly': 'Bara ägaren kan exportera utrymmet.',
        'everyMember': 'Alla medlemmar kan exportera utrymmet.',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String spInviteRuleText(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'approve': 'Ägaren godkänner vem som ansluter.',
        'joinAtOnce': 'Personer ansluter direkt med en kod.',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String get spCannotEnforce =>
      'LifeFlow följer reglerna, men alla i utrymmet kan läsa allt medan de är med, och kan ta skärmbilder eller kopiera för hand.';

  @override
  String get spJoin => 'Anslut';

  @override
  String get spAskedToJoin =>
      'Du har bett om att få ansluta. Ägaren släpper in dig.';

  @override
  String get spJoined => 'Du är med i utrymmet.';

  @override
  String spProblem(String problem) {
    String _temp0 = intl.Intl.selectLogic(
      problem,
      {
        'notSignedIn': 'Logga först in på ett konto (Profiler).',
        'syncOff':
            'Slå först på synk (Inställningar → Synk): den för med sig nycklarna till dina utrymmen.',
        'offline':
            'Servern kan inte nås. Kontrollera anslutningen och försök igen.',
        'notAllowed': 'Din roll i utrymmet tillåter inte det.',
        'noSuchInvitation':
            'Koden är inte giltig: den har använts, avbrutits eller gått ut.',
        'alreadyMember': 'Du är redan med i det här utrymmet.',
        'spaceFull': 'Utrymmet har redan 10 medlemmar.',
        'tooManySpaces': 'Du är redan med i 10 utrymmen.',
        'ownerMustHandOver': 'Gör någon annan till ägare innan du lämnar.',
        'changedSinceShown': 'Något har ändrats sedan du tittade. Titta igen.',
        'cannotMove': 'Det här kan inte flyttas.',
        'exportNotAllowed':
            'Utrymmets exportregel tillåter inte att du exporterar det.',
        'other': 'Något gick fel. Försök igen.',
      },
    );
    return '$_temp0';
  }

  @override
  String get spDetails => 'Utrymmesinformation';

  @override
  String get spRename => 'Byt namn på utrymmet';

  @override
  String get spYourName => 'Ditt namn i utrymmet';

  @override
  String get spYourNameHint => 'Visas för de andra medlemmarna';

  @override
  String get spMembers => 'Medlemmar';

  @override
  String get spWaiting => 'Ber om att få ansluta';

  @override
  String get spApprove => 'Släpp in';

  @override
  String get spTurnDown => 'Avslå';

  @override
  String get spRemove => 'Ta bort från utrymmet';

  @override
  String spRemoveConfirm(String name) {
    return 'Ta bort $name? Personen kan inte längre öppna utrymmet. Det som blir kvar på personens enheter styrs av utrymmets regel för att lämna.';
  }

  @override
  String spMakeRole(String role) {
    return 'Gör till $role';
  }

  @override
  String get spHandOver => 'Gör till ägare';

  @override
  String spHandOverConfirm(String name) {
    return 'Göra $name till ägare? Du blir redaktör.';
  }

  @override
  String spYou(String name) {
    return '$name (du)';
  }

  @override
  String get spSomeone => 'En medlem';

  @override
  String spMemberActions(String name) {
    return 'Åtgärder för $name';
  }

  @override
  String get spInvite => 'Bjud in någon';

  @override
  String get spInviteRole => 'Som';

  @override
  String get spInviteKind => 'Hur personen kommer in';

  @override
  String get spInviteApprove => 'Jag godkänner vem som ansluter';

  @override
  String get spInviteAtOnce => 'Anslut direkt';

  @override
  String get spInviteAtOnceWarning =>
      'Alla som får koden innan den används kan ansluta. Skicka den bara till den personen.';

  @override
  String get spInviteMake => 'Skapa inbjudan';

  @override
  String get spInviteReady =>
      'Skicka detta till personen, via valfri meddelandetjänst';

  @override
  String get spInviteCode => 'Kod';

  @override
  String get spInviteLink => 'Länk';

  @override
  String get spCopy => 'Kopiera';

  @override
  String get spCopied => 'Kopierad.';

  @override
  String get spInviteQr => 'QR-kod för inbjudan';

  @override
  String get spInviteOnce => 'För en person, giltig i 7 dagar.';

  @override
  String get spOpenInvitations => 'Öppna inbjudningar';

  @override
  String spInvitationLine(String role, String kind, String date) {
    return '$role · $kind · till $date';
  }

  @override
  String get spCancelInvitation => 'Avbryt inbjudan';

  @override
  String get spRules => 'Regler';

  @override
  String get spRuleLeave => 'När någon lämnar';

  @override
  String spRuleLeaveOption(String rule) {
    String _temp0 = intl.Intl.selectLogic(
      rule,
      {
        'disappear': 'Utrymmet försvinner',
        'disappearWithExport': 'Personen får exportera först',
        'keepReadOnly': 'Personen behåller en skrivskyddad kopia',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String get spRuleExport => 'Vem kan exportera';

  @override
  String spRuleExportOption(String rule) {
    String _temp0 = intl.Intl.selectLogic(
      rule,
      {
        'ownerOnly': 'Bara ägaren',
        'everyMember': 'Alla medlemmar',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String get spRuleInvite => 'Standard för inbjudningar';

  @override
  String spRulesChanged(String name) {
    return 'Ägaren ändrade reglerna för $name.';
  }

  @override
  String get spGotIt => 'Uppfattat';

  @override
  String get spExport => 'Exportera en kopia';

  @override
  String get spExported => 'Sparad.';

  @override
  String get spLeave => 'Lämna utrymmet';

  @override
  String spLeaveConfirm(String name) {
    return 'Lämna $name?';
  }

  @override
  String get spDelete => 'Ta bort utrymmet för alla';

  @override
  String spDeleteConfirm(String name) {
    return 'Ta bort $name för alla? Ingen kan öppna det längre.';
  }

  @override
  String get spForget => 'Ta bort den här kopian';

  @override
  String get spMoveTo => 'Flytta till ett utrymme…';

  @override
  String get spMoveOut => 'Flytta till Personligt…';

  @override
  String get spPickSpace => 'Flytta till vilket utrymme?';

  @override
  String spMoveTitle(String name) {
    return 'Flytta till $name?';
  }

  @override
  String spMoveBody(String name) {
    return 'Alla i $name ser:';
  }

  @override
  String get spMoveOutBody =>
      'Det lämnar utrymmet: för de andra är det som en borttagning. Det flyttas:';

  @override
  String get spMoveNotes => 'Anteckningarna';

  @override
  String get spMoveDates => 'Datum och upprepningar';

  @override
  String spMoveMore(int n) {
    return 'och $n till';
  }

  @override
  String get spMoveStays => 'Påminnelser och uppföljning stannar hos dig.';

  @override
  String get spMove => 'Flytta';

  @override
  String get spMoved => 'Flyttad.';

  @override
  String spCannotMove(String reason) {
    return 'Det här kan inte flyttas: $reason';
  }

  @override
  String get spAssignedTo => 'Tilldelad';

  @override
  String get spNobody => 'Ingen';

  @override
  String get spAssignedToMe => 'Tilldelade mig';

  @override
  String spChangedBy(String name, String time) {
    return 'Ändrad av $name, $time';
  }

  @override
  String get spSpaceDetails => 'Information';

  @override
  String get spNoSpaces => 'Utrymmen finns inte i den här versionen.';

  @override
  String get spSyncNow => 'Synka nu';

  @override
  String get navDocuments => 'Dokument';

  @override
  String get docNew => 'Nytt dokument';

  @override
  String get docNewSub => 'Nytt underdokument';

  @override
  String get docTitleLabel => 'Titel';

  @override
  String get docUntitled => 'Namnlöst';

  @override
  String get docSearchHint => 'Sök i dokument och uppgifter';

  @override
  String get docEmpty =>
      'Inga dokument ännu. Lägg till ett med + och skriv sedan [[ i det för att länka till ett annat.';

  @override
  String get docTrash => 'Papperskorg';

  @override
  String get docTrashEmpty => 'Papperskorgen är tom.';

  @override
  String get docLoading => 'Läser in dokument';

  @override
  String get docCouldNotLoad => 'Dokumenten kunde inte läsas in.';

  @override
  String docNoResults(String query) {
    return 'Inget hittades för “$query”.';
  }

  @override
  String get docResultsDocuments => 'Dokument';

  @override
  String get docResultsTasks => 'Uppgifter';

  @override
  String get docMoveUnder => 'Flytta under…';

  @override
  String get docPickParent => 'Flytta under';

  @override
  String get docTopLevel => 'Högst upp';

  @override
  String get docHistory => 'Historik';

  @override
  String get docLinkItem => 'Länka till en uppgift eller ett mål…';

  @override
  String get docSaved => 'Sparad';

  @override
  String get docSaving => 'Sparar…';

  @override
  String get docUnsaved => 'Inte sparad ännu';

  @override
  String get docViewOnly => 'Endast visning';

  @override
  String get docTitleEdit => 'Redigera titeln';

  @override
  String get docTitleDone => 'Klar med titeln';

  @override
  String get docStopReading => 'Sluta läsa upp';

  @override
  String get docLinksMenu => 'Bakåtlänkar och länkade objekt';

  @override
  String get docInTrash =>
      'Dokumentet ligger i papperskorgen. Återställ det för att ändra.';

  @override
  String get docUnreadable =>
      'Dokumentet kan inte visas: det skrevs av en nyare version av LifeFlow, eller så är det skadat. Historiken kan innehålla en version som går att öppna.';

  @override
  String get docGone => 'Dokumentet finns inte längre.';

  @override
  String get docBacklinks => 'Bakåtlänkar';

  @override
  String get docNoBacklinks => 'Inga dokumentlänkar hhit ännu.';

  @override
  String get docLinked => 'Länkade';

  @override
  String get docNoLinked =>
      'Inte länkat till en uppgift, en händelse eller ett mål.';

  @override
  String docLinksSummary(int backlinks, int linked) {
    String _temp0 = intl.Intl.pluralLogic(
      backlinks,
      locale: localeName,
      other: '$backlinks bakåtlänkar',
      one: '1 bakåtlänk',
      zero: 'Inga bakåtlänkar',
    );
    String _temp1 = intl.Intl.pluralLogic(
      linked,
      locale: localeName,
      other: '$linked länkade',
      one: '1 länkat',
      zero: 'inget länkat',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get docUnlink => 'Ta bort länk';

  @override
  String docRevision(int version) {
    return 'Version $version';
  }

  @override
  String get docReasonSave => 'Sparad';

  @override
  String get docReasonConflict => 'Behållen efter en ändring på två enheter';

  @override
  String get docReasonRestore => 'En tidigare version återställdes';

  @override
  String docRevisionMeta(String reason, String when, String who) {
    return '$reason · $when · $who';
  }

  @override
  String get docByYou => 'du';

  @override
  String docOnDevice(String who, String device) {
    return '$who, på $device';
  }

  @override
  String get docRestoreVersion => 'Återställ den här versionen';

  @override
  String get docRestored => 'Återställd som en ny version.';

  @override
  String get docVersionUnreadable => 'Den här versionen kan inte visas.';

  @override
  String get docLinkPickerTitle => 'Länka till ett dokument';

  @override
  String get docLinkPickerHint => 'Hitta ett dokument';

  @override
  String docCreateNamed(String title) {
    return 'Skapa “$title”';
  }

  @override
  String docLinkInTrash(String title) {
    return '“$title” ligger i papperskorgen. Återställ det för att öppna.';
  }

  @override
  String get docLinkMissing => 'Länken pekar på ett dokument som inte finns.';

  @override
  String docLinkCopied(String url) {
    return 'Kopierade adressen $url';
  }

  @override
  String get docAttach => 'Bifoga en fil';

  @override
  String docFileTooLarge(String size) {
    return 'Filen är större än $size.';
  }

  @override
  String get docFileNotKept => 'Filen kunde inte sparas.';

  @override
  String docFileElsewhere(String name, String size) {
    return 'På en annan enhet · $name · $size';
  }

  @override
  String docFileUnreadable(String name) {
    return 'Kan inte läsas · $name';
  }

  @override
  String docFileHere(String name, String size) {
    return '$name · $size';
  }

  @override
  String get docFileSaveCopy => 'Spara en kopia';

  @override
  String docFileSaved(String name) {
    return 'Sparade en kopia av $name.';
  }

  @override
  String docTrashed(String title) {
    return '“$title” och dess underdokument ligger i papperskorgen.';
  }

  @override
  String get docItemDocuments => 'Dokument';

  @override
  String get docPickItemTitle => 'Länka till en uppgift eller ett mål';

  @override
  String get docPickItemHint => 'Hitta en uppgift';

  @override
  String get docGoalsHeader => 'Mål';

  @override
  String docItemType(String type) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'task': 'Uppgift',
        'event': 'Händelse',
        'goal': 'Mål',
        'other': 'Objekt',
      },
    );
    return '$_temp0';
  }

  @override
  String get docItemMissing => 'Finns inte längre';

  @override
  String get docItemTrashed => 'I papperskorgen';

  @override
  String get docItemDone => 'Klar';

  @override
  String get docItemCancelled => 'Avbruten';

  @override
  String get docPlaceholder =>
      'Skriv här. Skriv [[ för att länka till ett dokument.';

  @override
  String get docToolParagraph => 'Text';

  @override
  String get docToolHeading1 => 'Rubrik 1';

  @override
  String get docToolHeading2 => 'Rubrik 2';

  @override
  String get docToolHeading3 => 'Rubrik 3';

  @override
  String get docToolBullet => 'Punktlista';

  @override
  String get docToolNumbered => 'Numrerad lista';

  @override
  String get docToolTodo => 'Att göra';

  @override
  String get docToolQuote => 'Citat';

  @override
  String get docToolCode => 'Kodblock';

  @override
  String get docToolBold => 'Fet';

  @override
  String get docToolItalic => 'Kursiv';

  @override
  String get docToolUnderline => 'Understruken';

  @override
  String get docToolStrike => 'Genomstruken';

  @override
  String get docToolInlineCode => 'Kod';

  @override
  String get docToolLink => 'Länk till ett dokument';

  @override
  String get docToolIndent => 'Öka indrag';

  @override
  String get docToolOutdent => 'Minska indrag';

  @override
  String get docToolUndo => 'Ångra';

  @override
  String get docToolRedo => 'Gör om';

  @override
  String get docChangedElsewhere =>
      'Dokumentet ändrades också på en annan enhet medan du skrev. Båda versionerna finns i historiken.';

  @override
  String get docOpenAgain => 'Öppna igen';

  @override
  String pdfOpen(String name) {
    return 'Öppna $name';
  }

  @override
  String get pdfFind => 'Sök i PDF-filen';

  @override
  String get pdfFindHint => 'Sök';

  @override
  String pdfMatchOf(int index, int count) {
    return '$index av $count';
  }

  @override
  String get pdfNoMatches => 'Inga träffar';

  @override
  String pdfMatchCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count träffar',
      one: '1 träff',
    );
    return '$_temp0';
  }

  @override
  String get pdfFinding => 'Söker…';

  @override
  String get pdfPreviousMatch => 'Föregående träff';

  @override
  String get pdfNextMatch => 'Nästa träff';

  @override
  String get pdfCloseFind => 'Stäng sökningen';

  @override
  String get pdfZoomIn => 'Zooma in';

  @override
  String get pdfZoomOut => 'Zooma ut';

  @override
  String get pdfPreviousPage => 'Föregående sida';

  @override
  String get pdfNextPage => 'Nästa sida';

  @override
  String pdfPageOf(int page, int count) {
    return 'Sida $page av $count';
  }

  @override
  String get pdfCopy => 'Kopiera den markerade texten';

  @override
  String get pdfCopied => 'Kopierade den markerade texten.';

  @override
  String get pdfCopyNotAllowed => 'PDF-filen tillåter inte kopiering av text.';

  @override
  String get pdfPasswordTitle => 'Lösenord';

  @override
  String pdfPasswordPrompt(String name) {
    return '“$name” är skyddad med lösenord.';
  }

  @override
  String get pdfPasswordWrong => 'Fel lösenord. Försök igen.';

  @override
  String get pdfPasswordOpen => 'Öppna';

  @override
  String get pdfNeedsPassword => 'PDF-filen kan bara öppnas med sitt lösenord.';

  @override
  String get pdfCannotOpen => 'PDF-filen kan inte öppnas. Den kan vara skadad.';

  @override
  String get pdfTryAgain => 'Försök igen';

  @override
  String get docResultsFiles => 'I PDF-filer';

  @override
  String docFileHitTitle(String name, int page) {
    return '$name, sida $page';
  }

  @override
  String docFileHitIn(String title) {
    return 'I “$title”';
  }

  @override
  String get docReadAloud => 'Läs upp';

  @override
  String get ttsPlay => 'Läs';

  @override
  String get ttsPause => 'Paus';

  @override
  String get ttsClose => 'Sluta läsa';

  @override
  String get ttsPrevious => 'Föregående mening';

  @override
  String get ttsNext => 'Nästa mening';

  @override
  String ttsSentenceOf(int n, int count) {
    return 'Mening $n av $count';
  }

  @override
  String get ttsSpeed => 'Hastighet';

  @override
  String ttsSpeedValue(String speed) {
    return '$speed×';
  }

  @override
  String get ttsVoice => 'Röst';

  @override
  String ttsVoiceItem(String name, String locale) {
    return '$name ($locale)';
  }

  @override
  String ttsLanguage(String language) {
    String _temp0 = intl.Intl.selectLogic(
      language,
      {
        'vi': 'vietnamesiska',
        'en': 'engelska',
        'other': 'det här språket',
      },
    );
    return '$_temp0';
  }

  @override
  String ttsNoVoiceFor(String language) {
    return 'Den här enheten har ingen röst för $language. Du kan välja en annan röst.';
  }

  @override
  String get ttsAddVoiceWindows =>
      'Så här lägger du till en: Windows-inställningar → Tid och språk → Tal → Lägg till röster.';

  @override
  String get ttsAddVoiceAndroid =>
      'Så här lägger du till en: Android-inställningar → Text-till-tal, och installera sedan röstdata för talmotorn (till exempel Talsyntes från Google).';

  @override
  String get ttsNoVoices => 'Den här enheten har inga röster för uppläsning.';

  @override
  String get ttsNothingToRead => 'Det finns ingen text att läsa i dokumentet.';

  @override
  String get ttsCouldNotRead =>
      'Rösten stannade: den kunde inte läsa meningen.';

  @override
  String get ttsLoading => 'Söker efter röster…';

  @override
  String get aiAssistant => 'Assistent';

  @override
  String get aiPlanMyDay => 'Planera min dag';

  @override
  String get aiFixConflicts => 'Åtgärda konflikter';

  @override
  String get aiPlanThisDay => 'Planera dagen med assistenten';

  @override
  String get aiAskAssistant => 'Fråga assistenten';

  @override
  String aiDayLabel(String date) {
    return 'Dag: $date';
  }

  @override
  String get aiChangeDay => 'Byt dag';

  @override
  String get aiYourNote => 'Något att tillägga? (valfritt)';

  @override
  String get aiWorking => 'Assistenten arbetar…';

  @override
  String get aiStop => 'Stoppa';

  @override
  String get aiApprove => 'Godkänn';

  @override
  String get aiApproveAll => 'Godkänn alla';

  @override
  String get aiDismiss => 'Avfärda';

  @override
  String get aiRegenerate => 'Generera igen';

  @override
  String get aiStatusProposed => 'Föreslagen';

  @override
  String get aiStatusApplied => 'Tillämpad';

  @override
  String get aiStatusStale => 'Inaktuell: något har ändrats sedan dess';

  @override
  String get aiStatusFailed => 'Kunde inte tillämpas';

  @override
  String get aiStatusDismissed => 'Avfärdad';

  @override
  String get aiNothingChangesUntil => 'Inget ändras förrän det godkänns.';

  @override
  String get aiNothingToPlan =>
      'Det finns ingen öppen uppgift utan tid att planera den dagen.';

  @override
  String get aiNoConflicts => 'Inga konflikter den dagen.';

  @override
  String get aiNothingPlaced => 'Assistenten placerade ingenting.';

  @override
  String get aiDeclinedNoEngine =>
      'Konfigurera först en modell: Inställningar → Assistent.';

  @override
  String get aiDeclinedPrivacy =>
      'Ingen modell du har tillåtit får ta emot den här datan, så ingenting skickades.';

  @override
  String get aiDeclinedSpace =>
      'Assistenten arbetar bara i ditt personliga utrymme.';

  @override
  String get aiFailNotReady =>
      'Modellen är inte redo. Kontrollera Inställningar → Assistent.';

  @override
  String get aiFailUnauthorized => 'Leverantören avvisade nyckeln.';

  @override
  String get aiFailRateLimited =>
      'Leverantören ber om en stunds väntan. Försök igen senare.';

  @override
  String get aiFailNetwork => 'Ingen anslutning till leverantören.';

  @override
  String get aiFailCap =>
      'Det skulle överskrida din månatliga tokengräns, så det skickades inte.';

  @override
  String get aiFailRefused => 'Modellen avböjde att svara.';

  @override
  String get aiFailMalformed => 'Modellens svar kunde inte läsas. Försök igen.';

  @override
  String get aiFailStopped => 'Stoppad.';

  @override
  String aiFailOther(String reason) {
    return 'Något gick fel: $reason';
  }

  @override
  String aiUnplaced(String names) {
    return 'Ingen plats den dagen för: $names';
  }

  @override
  String aiViaDevice(String model) {
    return 'På den här enheten · $model';
  }

  @override
  String aiViaCloud(String model) {
    return 'Moln · $model';
  }

  @override
  String get aiConsentTitle => 'Skicka till molnmodellen?';

  @override
  String get aiConsentBody =>
      'Dessa objekt är privata. De skickas till molnmodellen bara om du godkänner, och bara för den här begäran.';

  @override
  String get aiConsentWaiting => 'Väntar på ditt samtycke';

  @override
  String get aiConsentLeftOut => 'Skickas aldrig (inte tillåtet)';

  @override
  String get aiConsentSend => 'Skicka';

  @override
  String get aiConsentWithout => 'Skicka utan dessa';

  @override
  String get aiClassPublic => 'Offentligt';

  @override
  String get aiClassPersonal => 'Personligt';

  @override
  String get aiClassConfidential => 'Privat';

  @override
  String get aiClassRestricted => 'Hälsa eller hemligt';

  @override
  String get aiHistory => 'Historik';

  @override
  String get aiNoHistory => 'Inga konversationer ännu.';

  @override
  String get navArchive => 'Arkiv';

  @override
  String get navTrash => 'Papperskorg';

  @override
  String get shelfArchive => 'Arkivera';

  @override
  String get shelfInside => 'Visa innehållet';

  @override
  String get shelfUnarchive => 'Avarkivera';

  @override
  String shelfArchived(String title) {
    return '“$title” arkiverades';
  }

  @override
  String shelfUnarchived(String title) {
    return '“$title” är tillbaka';
  }

  @override
  String get shelfArchiveEmpty =>
      'Inget är arkiverat. Arkivera det du är klar med: det läggs undan, inte tas bort.';

  @override
  String get shelfTrashEmpty => 'Papperskorgen är tom.';

  @override
  String get shelfAll => 'Alla';

  @override
  String get shelfTasks => 'Uppgifter';

  @override
  String get shelfLists => 'Listor';

  @override
  String get shelfEvents => 'Händelser';

  @override
  String get shelfDocuments => 'Dokument';

  @override
  String shelfContents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'och $count till',
      one: 'och 1 till',
    );
    return '$_temp0';
  }

  @override
  String shelfIn(String place) {
    return 'i $place';
  }

  @override
  String shelfWhenArchived(String date) {
    return 'Arkiverad $date';
  }

  @override
  String shelfWhenTrashed(String date) {
    return 'Kastad $date';
  }

  @override
  String get shelfMoveToTrash => 'Flytta till papperskorgen';

  @override
  String get shelfRestore => 'Återställ';

  @override
  String shelfRestored(String title) {
    return '“$title” återställdes';
  }

  @override
  String get shelfDeleteForever => 'Ta bort permanent';

  @override
  String get shelfDeleteTitle => 'Ta bort permanent?';

  @override
  String shelfDeleteBody(String title) {
    return '“$title” och det som hör till tas bort permanent, på den här enheten och på dina andra. Det går inte att ångra.';
  }

  @override
  String get shelfDeletedForever => 'Permanent borttagen';

  @override
  String get shelfEmptyTrash => 'Töm papperskorgen';

  @override
  String shelfEmptyTrashBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count objekt',
      one: '1 objekt',
    );
    return '$_temp0 i papperskorgen tas bort permanent, på den här enheten och på dina andra. Det går inte att ångra.';
  }

  @override
  String shelfTrashEmptied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count objekt togs bort permanent',
      one: '1 objekt togs bort permanent',
    );
    return '$_temp0';
  }

  @override
  String get shelfKeepFor => 'Behåll objekt i papperskorgen i';

  @override
  String get shelfKeepHelp => 'Därefter tas de bort permanent.';

  @override
  String shelfDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dagar',
      one: '1 dag',
    );
    return '$_temp0';
  }

  @override
  String get shelfNever => 'Tills jag tömmer papperskorgen';

  @override
  String get shelfShowScheduled =>
      'Visa arkiverade objekt i Kalender och Tidslinje';

  @override
  String get shelfShowScheduledHelp =>
      'Arkiverade uppgifter och händelser som är schemalagda behåller sin plats där. Av: de döljs.';

  @override
  String get navAssistant => 'Assistent';

  @override
  String get aiChatHint =>
      'Fråga om dina planer och dokument, eller be om en ändring';

  @override
  String get aiChatSend => 'Skicka';

  @override
  String get aiNewChat => 'Ny chatt';

  @override
  String get aiChatIntro =>
      'Fråga om dina uppgifter, händelser och dokument i alla dina utrymmen. Assistenten kan också föreslå ändringar av uppgifterna i ditt personliga utrymme. Inget ändras förrän det godkänns.';

  @override
  String get aiNotAvailable =>
      'Assistenten finns inte i den här versionen av appen.';

  @override
  String get aiSettingsMenu => 'Assistentinställningar';

  @override
  String get aiYou => 'Du';

  @override
  String get aiDeleteSession => 'Ta bort konversationen';

  @override
  String get aiSessionDeleted => 'Konversationen flyttades till papperskorgen';

  @override
  String get aiAskTitle => 'Fråga om det här dokumentet';

  @override
  String get aiAskHint => 'Din fråga';

  @override
  String get aiAsk => 'Fråga';

  @override
  String get aiSettingsHint =>
      'Modeller på den här enheten, en molnmodell, timmarna i en plan';

  @override
  String get aiLocalModels => 'Modeller på den här enheten';

  @override
  String get aiRecommended => 'Rekommenderas';

  @override
  String get aiSlowHere => 'Långsam på den här enheten: rekommenderas inte';

  @override
  String aiModelFacts(String size, String license, String memory) {
    return '$size · $license · cirka $memory GB minne';
  }

  @override
  String get aiDownload => 'Ladda ned';

  @override
  String aiDownloading(int percent) {
    return 'Laddar ned… $percent %';
  }

  @override
  String get aiUse => 'Använd';

  @override
  String get aiInUse => 'Används';

  @override
  String get aiDelete => 'Ta bort';

  @override
  String get aiOwnFile => 'Din egen fil';

  @override
  String get aiUseModelFile => 'Använd en modellfil (GGUF)';

  @override
  String get aiModelFilePath => 'Sökväg till GGUF-filen';

  @override
  String get aiSlowWarningTitle => 'Lokala modeller är långsamma på mobiler';

  @override
  String get aiSlowWarningBody =>
      'På en mobil tar även den minsta modellen cirka 2 minuter att läsa in och upp till flera minuter per svar. En molnmodell med din egen nyckel fungerar bättre här. Ladda ned ändå?';

  @override
  String get aiDownloadAnyway => 'Ladda ned ändå';

  @override
  String aiDownloadBody(String size) {
    return 'Detta laddar ned $size. Använd Wi-Fi om möjligt.';
  }

  @override
  String get aiPreferred => 'Försök först';

  @override
  String get aiEngineDevice => 'Modellen på den här enheten';

  @override
  String get aiEngineCloud => 'Molnmodellen';

  @override
  String get aiCloud => 'Molnmodell';

  @override
  String get aiCloudOn => 'Använd en molnmodell';

  @override
  String get aiCloudOnHint =>
      'Av som standard. Privata objekt skickas bara med ditt samtycke, hälsodata aldrig.';

  @override
  String get aiProvider => 'Leverantör';

  @override
  String get aiAddress => 'Adress (https://…)';

  @override
  String get aiKey => 'API-nyckel';

  @override
  String get aiKeySaved => 'En nyckel är sparad för den här leverantören';

  @override
  String get aiNoKey => 'Ingen nyckel sparad för den här leverantören';

  @override
  String get aiSaveKey => 'Spara nyckeln';

  @override
  String get aiForgetKey => 'Glöm nyckeln';

  @override
  String get aiModel => 'Modell';

  @override
  String get aiLoadModels => 'Läs in modellerna';

  @override
  String get aiCap => 'Månatlig tokengräns (tomt: ingen)';

  @override
  String aiUsed(int count) {
    return '$count tokens använda den här månaden';
  }

  @override
  String get aiHours => 'Timmar för en dagsplan';

  @override
  String get aiFrom => 'Från';

  @override
  String get aiTo => 'Till';

  @override
  String get aiLanguage => 'Planernas språk';

  @override
  String get aiLangVi => 'Tiếng Việt';

  @override
  String get aiLangEn => 'English';

  @override
  String get aiSaved => 'Sparad';

  @override
  String aiModelsFailed(String reason) {
    return 'Modellerna kunde inte läsas in: $reason';
  }

  @override
  String aiDownloadFailed(String reason) {
    return 'Nedladdningen misslyckades: $reason';
  }

  @override
  String get aiNotGguf => 'Det här är inte en GGUF-modellfil.';

  @override
  String get extraOtherTimes => 'Andra tider';

  @override
  String get extraNone => 'Inga andra tider';

  @override
  String get extraAdd => 'Lägg till en annan tid…';

  @override
  String extraAddTitle(String title) {
    return 'En annan tid för $title';
  }

  @override
  String extraChangeTitle(String title) {
    return 'Ändra den här tiden för $title';
  }

  @override
  String get extraChange => 'Ändra den här tiden…';

  @override
  String get extraEditRepeat => 'Redigera den här upprepningen…';

  @override
  String get extraRemove => 'Ta bort den här tiden';

  @override
  String get extraRemoveAll => 'Ta bort alla dessa tider';

  @override
  String extraRemoveTooltip(String what) {
    return 'Ta bort $what';
  }

  @override
  String get extraAnother => 'En annan tid';

  @override
  String get extraMove => 'Flytta den här tiden…';

  @override
  String get extraUndoChange => 'Ångra ändringen av den här tiden';

  @override
  String aiTerms(String provider) {
    return 'Hur $provider använder din data (villkor)';
  }

  @override
  String get aiTermsCopied => 'Länken kopierades: öppna den i webbläsaren';

  @override
  String get calScheduleEvent => 'Schemalägg en händelse här…';

  @override
  String get calPickEvent => 'Vilken händelse ska schemaläggas?';

  @override
  String get calFilterTitle => 'Filtrera efter titel';

  @override
  String get calNoTasks => 'Det finns inga uppgifter ännu.';

  @override
  String get calNoEvents =>
      'Det finns ingen händelse att schemalägga. En inställd händelse måste först göras aktiv igen.';

  @override
  String get calNoMatch => 'Inget matchar.';

  @override
  String spSpaceNow(String name) {
    return 'Utrymme: $name';
  }

  @override
  String get spCollapse => 'Komprimera utrymmena';

  @override
  String get docToolColor => 'Textfärg';

  @override
  String get docToolHighlight => 'Markering';

  @override
  String get docColorNone => 'Ingen färg';

  @override
  String get docHighlightNone => 'Ingen markering';

  @override
  String get colRed => 'Röd';

  @override
  String get colOrange => 'Orange';

  @override
  String get colGreen => 'Grön';

  @override
  String get colBlue => 'Blå';

  @override
  String get colPurple => 'Lila';

  @override
  String get colGrey => 'Grå';

  @override
  String get colYellow => 'Gul';

  @override
  String get colPink => 'Rosa';

  @override
  String get docKeepReading => 'Fortsätt läsa';

  @override
  String get docAdd => 'Lägg till';

  @override
  String get language => 'Språk';

  @override
  String get languageSystem => 'Systemspråk';

  @override
  String get languageSystemHint =>
      'Använder enhetens språk om LifeFlow har det, annars engelska.';

  @override
  String get languageChoose => 'Välj språk';

  @override
  String get languageNote =>
      'Vissa delar av appen är inte översatta ännu och förblir på engelska.';

  @override
  String get docViewAs => 'Visa som';

  @override
  String get docViewList => 'Lista';

  @override
  String get docViewGrid => 'Rutnät';

  @override
  String docSubCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count underdokument',
      one: '1 underdokument',
    );
    return '$_temp0';
  }

  @override
  String get docGridUp => 'Upp en nivå';

  @override
  String get docGridFolderEmpty => 'Det finns inga underdokument här.';

  @override
  String docCardLabel(String title, String date) {
    return '$title, $date';
  }

  @override
  String get docAddPdf => 'Lägg till en PDF';

  @override
  String get docAddPdfHint => 'Ett dokument med filen i';

  @override
  String docNotPdf(String name) {
    return '$name är inte en PDF-fil.';
  }

  @override
  String get docPdfNotAttached =>
      'Dokumentet skapades, men PDF-filen kunde inte läggas i det.';

  @override
  String get docOpenLinked => 'Öppna';

  @override
  String get docPreviewEmpty => 'Dokumentet är tomt.';

  @override
  String get docPreviewMore => 'Dokumentet fortsätter.';

  @override
  String get docPreviewOpenHint =>
      'Öppna det för att läsa allt, eller fortsätt läsa här.';

  @override
  String get spExpand => 'Visa utrymmena';

  @override
  String get calDoneReopens => 'Klar · om den schemaläggs öppnas den igen';

  @override
  String get calCancelledEvent => 'Inställd · gör den aktiv igen först';
}
