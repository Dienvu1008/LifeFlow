// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Norwegian Bokmål (`nb`).
class AppLocalizationsNb extends AppLocalizations {
  AppLocalizationsNb([String locale = 'nb']) : super(locale);

  @override
  String get profiles => 'Profiler';

  @override
  String get couldNotLoadProfiles => 'Kunne ikke laste profiler.';

  @override
  String get profilesOnThisDevice => 'Profiler på denne enheten';

  @override
  String get active => 'Aktiv';

  @override
  String get signInToOpen => 'Logg inn for å åpne';

  @override
  String get switchLabel => 'Bytt';

  @override
  String deleteValue(Object value) {
    return 'Slette «$value»?';
  }

  @override
  String get cancel => 'Avbryt';

  @override
  String get deleteProfile => 'Slett profil';

  @override
  String get loadingProfiles => 'Laster profiler';

  @override
  String deleteValue2(Object value) {
    return 'Slett $value';
  }

  @override
  String get appearance => 'Utseende';

  @override
  String get system => 'System';

  @override
  String get light => 'Lys';

  @override
  String get dark => 'Mørk';

  @override
  String get settings => 'Innstillinger';

  @override
  String get tasks => 'Oppgaver';

  @override
  String get movingATaskWithSubtasksTo =>
      'Når en oppgave med deloppgaver flyttes til papirkurven';

  @override
  String get keptSubtasksMoveUpOneLevel =>
      'Deloppgaver som beholdes, flyttes ett nivå opp.';

  @override
  String get thisSettingCouldNotBeLoaded =>
      'Denne innstillingen kunne ikke lastes.';

  @override
  String get askEveryTime => 'Spør hver gang';

  @override
  String get moveTheSubtasksToTheTrash =>
      'Flytt deloppgavene til papirkurven også';

  @override
  String get keepTheSubtasks => 'Behold deloppgavene';

  @override
  String get about => 'Om';

  @override
  String get openSourceLicenses => 'Åpen kildekode-lisenser';

  @override
  String get theLicensesOfTheSoftwareLifeflow =>
      'Lisensene til programvaren LifeFlow er bygget med.';

  @override
  String get calendar => 'Kalender';

  @override
  String get theseSettingsCouldNotBeLoaded =>
      'Disse innstillingene kunne ikke lastes.';

  @override
  String get weekStartsOn => 'Uken starter på';

  @override
  String get monday => 'Mandag';

  @override
  String get sunday => 'Søndag';

  @override
  String get newMonthlyRepeatsInAMonth =>
      'Nye månedlige gjentakelser i en måned uten den dagen';

  @override
  String get forExampleThe31stInApril =>
      'For eksempel den 31. i april. Eksisterende gjentakelser beholder sitt valg.';

  @override
  String get skipThatMonth => 'Hopp over den måneden';

  @override
  String get useTheLastDayOfThe => 'Bruk siste dag i måneden';

  @override
  String get mostItemsInOneView => 'Flest elementer i én visning';

  @override
  String settingMaxOccurrences(Object maxOccurrences) {
    return '$maxOccurrences';
  }

  @override
  String get longestRangeInDays => 'Lengste periode i dager';

  @override
  String settingMaxWindowDays(Object maxWindowDays) {
    return '$maxWindowDays';
  }

  @override
  String get reminders => 'Påminnelser';

  @override
  String get theReminderStatusCouldNotBe =>
      'Påminnelsesstatusen kunne ikke leses.';

  @override
  String get thisDeviceDoesNotShowReminders =>
      'Denne enheten viser ikke påminnelser.';

  @override
  String get notificationsAreOffForLifeflow => 'Varsler er av for LifeFlow';

  @override
  String get turnLifeflowOnInYourSystem =>
      'Slå på LifeFlow i systemets varslingsinnstillinger for å se påminnelser.';

  @override
  String get remindersWillNotShowUntilYou =>
      'Påminnelser vises ikke før de tillates.';

  @override
  String get allow => 'Tillat';

  @override
  String get remindersAreOn => 'Påminnelser er på';

  @override
  String get remindersMayArriveAFewMinutes =>
      'Påminnelser kan komme noen minutter for sent';

  @override
  String get allowExactRemindersToGetThem =>
      'Tillat nøyaktige påminnelser for å få dem på minuttet.';

  @override
  String get save => 'Lagre';

  @override
  String fromMinToMax(Object min, Object max) {
    return 'Fra $min til $max';
  }

  @override
  String get account => 'Konto';

  @override
  String get signOut => 'Logg ut';

  @override
  String get signIn => 'Logg inn';

  @override
  String get signInIsNotConfiguredIn =>
      'Innlogging er ikke satt opp i denne versjonen.';

  @override
  String get signOut2 => 'Logge ut?';

  @override
  String get moveYourDataToThisAccount =>
      'Flytte dataene dine til denne kontoen?';

  @override
  String get newSpace => 'Nytt område';

  @override
  String get moveMyData => 'Flytt dataene mine';

  @override
  String get orUseEmail => 'eller bruk e-post';

  @override
  String get signingIn => 'Logger inn';

  @override
  String get email => 'E-post';

  @override
  String get password => 'Passord';

  @override
  String get yourData => 'Dine data';

  @override
  String get exportThisProfile => 'Eksporter denne profilen';

  @override
  String get restoreFromAFile => 'Gjenopprett fra en fil';

  @override
  String get undoLastRestore => 'Angre siste gjenoppretting';

  @override
  String get exportThisProfile2 => 'Eksportere denne profilen?';

  @override
  String get exportLabel => 'Eksporter';

  @override
  String get thisFileDiffersFromThisProfile =>
      'Denne filen er forskjellig fra profilen';

  @override
  String restoreOnlyInFile(Object onlyInFile) {
    return 'Bare i filen: $onlyInFile';
  }

  @override
  String restoreOnlyOnDevice(Object onlyOnDevice) {
    return 'Bare på denne enheten: $onlyOnDevice';
  }

  @override
  String get overwriteEverything => 'Overskriv alt';

  @override
  String get merge => 'Slå sammen';

  @override
  String get useTheNewerVersion => 'Bruk den nyeste versjonen';

  @override
  String get addWhatIsOnlyInThe => 'Legg til det som bare finnes i filen';

  @override
  String get someSubtasksWouldNotFit => 'Noen deloppgaver passer ikke inn';

  @override
  String get keepThisDeviceSParents => 'Behold overordnede fra denne enheten';

  @override
  String get ok => 'OK';

  @override
  String get aFocusSessionIsRunning => 'En fokusøkt pågår';

  @override
  String get endItFirstOnlyOneSession =>
      'Avslutt den først: bare én økt kan pågå om gangen.';

  @override
  String get openIt => 'Åpne den';

  @override
  String get endTheSession => 'Avslutte økten?';

  @override
  String get keepGoing => 'Fortsett';

  @override
  String get pomodoro => 'Pomodoro';

  @override
  String get stopwatch => 'Stoppeklokke';

  @override
  String get countsUpUntilYouEndIt => 'Teller opp til den avsluttes.';

  @override
  String get start => 'Start';

  @override
  String get focus => 'Fokus';

  @override
  String get timeIsUp => 'Tiden er ute';

  @override
  String get paused => 'Pauset';

  @override
  String focusedValue(Object value) {
    return 'Fokusert $value';
  }

  @override
  String get end => 'Avslutt';

  @override
  String get cancelTheSession => 'Avbryte økten?';

  @override
  String get nothingIsRecorded => 'Ingenting registreres.';

  @override
  String get keepIt => 'Behold den';

  @override
  String get cancelIt => 'Avbryt den';

  @override
  String get cancelSession => 'Avbryt økt';

  @override
  String get yourStopwatchIsStillRunning => 'Stoppeklokken går fortsatt';

  @override
  String get endNow => 'Avslutt nå';

  @override
  String get resume => 'Gjenoppta';

  @override
  String get yourPomodoroEndedWhileLifeflowWas =>
      'Pomodoroen ble ferdig mens LifeFlow var lukket';

  @override
  String get discard => 'Forkast';

  @override
  String get countUntilNow => 'Tell til nå';

  @override
  String get countUntilItEnded => 'Tell til den ble ferdig';

  @override
  String get aFocusSessionCouldNotBe => 'En fokusøkt kunne ikke gjenopprettes';

  @override
  String get minutes => 'Minutter';

  @override
  String get close => 'Lukk';

  @override
  String get endFocus => 'Avslutt fokus';

  @override
  String get changeAClosedPeriod => 'Endre en avsluttet periode?';

  @override
  String get changeIt => 'Endre den';

  @override
  String habitPageTitle(Object taskTitle) {
    return 'Vane og mål: $taskTitle';
  }

  @override
  String get couldNotLoadThisTask => 'Kunne ikke laste denne oppgaven.';

  @override
  String get thisTaskNoLongerExists => 'Denne oppgaven finnes ikke lenger.';

  @override
  String get trackAsAHabit => 'Følg som vane';

  @override
  String get eachPeriodIsSavedAsDone =>
      'Hver periode lagres som gjort eller oversett (eller nådd, med et mål).';

  @override
  String get habitsUsuallyRepeat => 'Vaner gjentas vanligvis';

  @override
  String get withoutARepeatThisHabitHas =>
      'Uten gjentakelse har denne vanen én periode.';

  @override
  String get everyDay => 'Hver dag';

  @override
  String get addATargetToMeasureProgress =>
      'Legg til et mål for å måle fremgang.';

  @override
  String get iTickIt => 'Jeg krysser av';

  @override
  String get fromMeasurements => 'Fra målinger';

  @override
  String get add => 'Legg til';

  @override
  String get noRunningPeriod => 'Ingen pågående periode';

  @override
  String get addAPastValue => 'Legg til en tidligere verdi';

  @override
  String get noEndedPeriodsYet => 'Ingen avsluttede perioder ennå.';

  @override
  String get noMeasurementsYet => 'Ingen målinger ennå.';

  @override
  String get correct => 'Korriger…';

  @override
  String get withdraw => 'Trekk tilbake';

  @override
  String get theDayItCountsFor => 'Dagen den teller for';

  @override
  String get target => 'Mål';

  @override
  String get loading => 'Laster';

  @override
  String get removeTarget => 'Fjern mål';

  @override
  String get currentStreak => 'Nåværende rekke';

  @override
  String get last30Days => 'Siste 30 dager';

  @override
  String get allTime => 'Totalt';

  @override
  String labelValue(Object label, Object value) {
    return '$label: $value';
  }

  @override
  String measurementActions(Object value, Object value2) {
    return 'Handlinger for verdien $value av $value2';
  }

  @override
  String get correctTheValue => 'Korriger verdien';

  @override
  String get value2 => 'Verdi';

  @override
  String get noteOptional => 'Notat (valgfritt)';

  @override
  String get typeLabel => 'Type';

  @override
  String get unit => 'Enhet';

  @override
  String get eachPeriodCountsThe => 'Hver periode teller';

  @override
  String get goals => 'Mål';

  @override
  String get archived => 'Arkivert';

  @override
  String get trash => 'Papirkurv';

  @override
  String get couldNotLoadTheGoals => 'Kunne ikke laste målene.';

  @override
  String get restore => 'Gjenopprett';

  @override
  String get edit => 'Rediger…';

  @override
  String get markAsDone => 'Merk som ferdig';

  @override
  String get markAsActive => 'Merk som aktiv';

  @override
  String get archive => 'Arkiver';

  @override
  String get unarchive => 'Fjern fra arkiv';

  @override
  String get moveToTrash => 'Flytt til papirkurven';

  @override
  String get thisGoalIsInTheTrash =>
      'Dette målet ligger i papirkurven eller finnes ikke lenger.';

  @override
  String get archivedUnarchiveItToChangeIt =>
      'Arkivert: fjern det fra arkivet for å endre det.';

  @override
  String get withMilestonesProgressCountsTheMilestones =>
      'Med delmål teller fremgangen delmålene som er krysset av.';

  @override
  String get noMilestonesWithoutThemProgressComes =>
      'Ingen delmål. Uten dem kommer fremgangen fra de koblede oppgavene og vanene.';

  @override
  String dueValue(Object value) {
    return 'Frist $value';
  }

  @override
  String get remove => 'Fjern';

  @override
  String get addMilestone => 'Legg til delmål';

  @override
  String get nothingLinkedYet => 'Ingenting koblet ennå.';

  @override
  String get linkATaskOrHabit => 'Koble til en oppgave eller vane';

  @override
  String get linkAnEvent => 'Koble til en hendelse';

  @override
  String goalsForTitle(Object title) {
    return 'Mål for $title';
  }

  @override
  String get noGoalsYetAddOneIn => 'Ingen mål ennå. Legg til ett i Mål-fanen.';

  @override
  String twoPartsDot(Object value, Object value2) {
    return '$value · $value2';
  }

  @override
  String get goal => 'Mål';

  @override
  String get project => 'Prosjekt';

  @override
  String get newGoalOrProject => 'Nytt mål eller prosjekt';

  @override
  String get loadingGoals => 'Laster mål';

  @override
  String progressValue(Object value) {
    return 'Fremgang: $value';
  }

  @override
  String actionsForTitle(Object title) {
    return 'Handlinger for $title';
  }

  @override
  String actionsForTheMilestoneTitle(Object title) {
    return 'Handlinger for delmålet $title';
  }

  @override
  String clearLabel(Object label) {
    return 'Tøm $label';
  }

  @override
  String get title => 'Tittel';

  @override
  String get descriptionOptional => 'Beskrivelse (valgfritt)';

  @override
  String get targetDate => 'Måldato';

  @override
  String get due => 'Frist';

  @override
  String goalTrashedKeepsItems(Object title) {
    return '«$title» ble flyttet til papirkurven. Oppgavene og hendelsene beholdes.';
  }

  @override
  String eventSavedRemindersFailed(Object value) {
    return 'Hendelsen ble lagret, men ikke påminnelsene: $value';
  }

  @override
  String get eventMovedToTheTrash => 'Hendelsen ble flyttet til papirkurven.';

  @override
  String get allDayAllDayEventsNever =>
      'Hele dagen. Heldagshendelser regnes aldri som overlappende.';

  @override
  String get noCalendar => 'Ingen kalender';

  @override
  String get undo => 'Angre';

  @override
  String get locationOptional => 'Sted (valgfritt)';

  @override
  String schedulePageTitle(Object taskTitle) {
    return 'Tidsplan: $taskTitle';
  }

  @override
  String get removeSchedule => 'Fjern tidsplan';

  @override
  String get calendars => 'Kalendere';

  @override
  String get couldNotLoadTheCalendars => 'Kunne ikke laste kalenderne.';

  @override
  String get noCalendarsYetEventsCanAlso =>
      'Ingen kalendere ennå. Hendelser kan også være uten kalender.';

  @override
  String moveNameToTheTrash(Object name) {
    return 'Flytte «$name» til papirkurven?';
  }

  @override
  String get itsEventsStayWithoutACalendar =>
      'Hendelsene beholdes, uten kalender.';

  @override
  String get newCalendar => 'Ny kalender';

  @override
  String editName(Object name) {
    return 'Rediger $name';
  }

  @override
  String get editCalendar => 'Rediger kalender';

  @override
  String moveNameToTheTrash2(Object name) {
    return 'Flytt $name til papirkurven';
  }

  @override
  String get name => 'Navn';

  @override
  String get timeZone => 'Tidssone';

  @override
  String get repeat => 'Gjenta';

  @override
  String get every => 'Hver';

  @override
  String get withNoDayChosenItRepeats =>
      'Uten valgt dag gjentas det på ukedagen til starten.';

  @override
  String get lastDate => 'Siste dato';

  @override
  String get thisDevice => 'Denne enheten';

  @override
  String get custom => 'Egendefinert…';

  @override
  String get atADateAndTime => 'På en dato og et tidspunkt…';

  @override
  String get addReminder => 'Legg til påminnelse';

  @override
  String get setADateToBeReminded => 'Angi en dato for å bli påminnet før den.';

  @override
  String get remindBefore => 'Påminn før';

  @override
  String labelTime(Object label) {
    return '$label tidspunkt';
  }

  @override
  String removeLabelTime(Object label) {
    return 'Fjern $label tidspunkt';
  }

  @override
  String removeLabel(Object label) {
    return 'Fjern $label';
  }

  @override
  String get number => 'Antall';

  @override
  String get times => 'Ganger';

  @override
  String get search => 'Søk';

  @override
  String get remindAt => 'Påminn kl.';

  @override
  String get openNavigationMenu => 'Åpne navigasjonsmenyen';

  @override
  String storageWarningMessage(Object message) {
    return 'Lagringsadvarsel. $message';
  }

  @override
  String restoreInBothDifferent(Object differing, Object newerInFile) {
    return 'I begge, men forskjellige: $differing (nyere i filen: $newerInFile)';
  }

  @override
  String get restoreOverwriteHint =>
      'Denne profilen blir nøyaktig lik filen. Elementer som bare finnes på denne enheten, flyttes til papirkurven.';

  @override
  String get restoreMergeHint =>
      'Behold dataene på denne enheten og ta fra filen det du velger nedenfor.';

  @override
  String get restoreNewerHint =>
      'For elementer som finnes i begge, beholdes det som sist ble endret.';

  @override
  String get restoreUndoHint =>
      'Dagens data beholdes, slik at du kan angre denne gjenopprettingen etterpå.';

  @override
  String focusEndQuestion(Object duration) {
    return 'Fokusert i $duration. Når du lagrer, registreres tiden du jobbet. Oppgaven fullføres ikke.';
  }

  @override
  String get timeIsUpLower => 'tiden er ute';

  @override
  String focusBarLabel(Object what, Object time) {
    return 'Fokus: $what, $time. Åpne';
  }

  @override
  String focusBarLabelPaused(Object what, Object time) {
    return 'Fokus: $what, $time, pauset. Åpne';
  }

  @override
  String focusBarText(Object time, Object what) {
    return '$time · $what';
  }

  @override
  String focusBarTextPaused(Object time, Object what) {
    return '$time · $what · pauset';
  }

  @override
  String focusOverdueContent(Object title, Object minutes) {
    return '$title: $minutes minutter. Hvordan skal det lagres?';
  }

  @override
  String focusUnrecoverableContent(Object reason) {
    return 'Den beholdes slik den ble lagret, og ingenting ble registrert for den ($reason). Du kan starte en ny økt.';
  }

  @override
  String get eventRepeatHint =>
      'Endringer her gjelder hver gang denne hendelsen gjentas. Bruk handlingene i kalenderen for å endre bare én gang.';

  @override
  String get closedPeriodContent =>
      'Denne perioden er avsluttet og resultatet er lagret. Endringen vurderes mot målet perioden hadde, og endringen blir registrert.';

  @override
  String goalUnlink(Object item) {
    return 'Fjern kobling til $item';
  }

  @override
  String get goalUnlinkItem => 'element';

  @override
  String drawerProfileLabel(Object name) {
    return 'Profil: $name. Åpne profiler';
  }

  @override
  String drawerProfileLabelWithStatus(Object name, Object status) {
    return 'Profil: $name, $status. Åpne profiler';
  }

  @override
  String get ovEmpty =>
      'Ingen oppgaver ennå. Bruk +-knappen for å legge til den første.';

  @override
  String get ovLoading => 'Laster oppgaver';

  @override
  String get ovLoadError => 'Kunne ikke laste oppgaver.';

  @override
  String get ovNotInAList => 'Ikke i en liste';

  @override
  String get ovAddMenu => 'Legg til';

  @override
  String get ovCloseAddMenu => 'Lukk legg til-menyen';

  @override
  String get ovAddTask => 'Legg til oppgave';

  @override
  String get ovNewList => 'Ny liste';

  @override
  String get ovNewEvent => 'Ny hendelse';

  @override
  String get ovNewTask => 'Ny oppgave';

  @override
  String get ovNewSubtask => 'Ny deloppgave';

  @override
  String get ovRenameTask => 'Gi oppgaven nytt navn';

  @override
  String get ovRenameList => 'Gi listen nytt navn';

  @override
  String get ovRename => 'Gi nytt navn';

  @override
  String get ovFocus => 'Fokus…';

  @override
  String get ovSchedule => 'Tidsplan…';

  @override
  String get ovHabitAndTarget => 'Vane og mål…';

  @override
  String get ovGoals => 'Mål…';

  @override
  String get ovAddSubtask => 'Legg til deloppgave';

  @override
  String get ovAddEvent => 'Legg til hendelse';

  @override
  String get ovColour => 'Farge…';

  @override
  String get ovMoveUp => 'Flytt opp';

  @override
  String get ovMoveDown => 'Flytt ned';

  @override
  String get ovIndent => 'Gjør til deloppgave av oppgaven over';

  @override
  String get ovOutdent => 'Flytt ett nivå opp';

  @override
  String get ovMoveToList => 'Flytt til liste…';

  @override
  String get ovMoveToListTitle => 'Flytt til liste';

  @override
  String get ovNoList => 'Ingen liste';

  @override
  String get ovColourTitle => 'Farge';

  @override
  String get ovNoColour => 'Ingen farge';

  @override
  String get ovColorRed => 'Rød';

  @override
  String get ovColorOrange => 'Oransje';

  @override
  String get ovColorAmber => 'Rav';

  @override
  String get ovColorOlive => 'Oliven';

  @override
  String get ovColorGreen => 'Grønn';

  @override
  String get ovColorTeal => 'Blågrønn';

  @override
  String get ovColorCyan => 'Cyan';

  @override
  String get ovColorBlue => 'Blå';

  @override
  String get ovColorIndigo => 'Indigo';

  @override
  String get ovColorPurple => 'Lilla';

  @override
  String get ovColorPink => 'Rosa';

  @override
  String get ovColorBrown => 'Brun';

  @override
  String ovComplete(Object title) {
    return 'Fullfør $title';
  }

  @override
  String ovMarkNotDone(Object title) {
    return 'Merk som ikke ferdig: $title';
  }

  @override
  String ovDoneFromMeasurements(Object title) {
    return 'Ferdig fra målinger: $title';
  }

  @override
  String ovExpand(Object title) {
    return 'Utvid $title';
  }

  @override
  String ovCollapse(Object title) {
    return 'Skjul $title';
  }

  @override
  String ovDragHandle(Object title) {
    return 'Dra $title for å flytte';
  }

  @override
  String ovListTrashed(Object title) {
    return '«$title» ble flyttet til papirkurven sammen med oppgavene og hendelsene.';
  }

  @override
  String ovColourSwatch(Object name) {
    return '$name';
  }

  @override
  String ovEventLabel(Object title) {
    return 'Hendelse: $title';
  }

  @override
  String ovItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementer',
      one: '1 element',
      zero: 'Tom',
    );
    return '$_temp0';
  }

  @override
  String get tlTimeline => 'Tidslinje';

  @override
  String get tlGoToToday => 'Gå til i dag';

  @override
  String get tlAllDay => 'Hele dagen';

  @override
  String get tlNothingPlanned =>
      'Ingenting planlagt ennå. Oppgaver og hendelser du planlegger, vises her.';

  @override
  String get tlNothingThisDay => 'Ingenting planlagt.';

  @override
  String get tlShowMonth => 'Vis månedskalenderen';

  @override
  String get tlHideMonth => 'Skjul månedskalenderen';

  @override
  String get tlTruncated => 'Ikke alt vises';

  @override
  String get tlTruncatedHint =>
      'Det finnes flere elementer enn grensen i Innstillinger → Kalender.';

  @override
  String get tlLoading => 'Laster tidslinjen';

  @override
  String tlOverdue(int count) {
    return 'Forfalt ($count)';
  }

  @override
  String get tlShowOverdue => 'Vis forfalte oppgaver';

  @override
  String get tlHideOverdue => 'Skjul forfalte oppgaver';

  @override
  String tlDayHeader(Object relative, Object date) {
    return '$relative · $date';
  }

  @override
  String get calDay => 'Dag';

  @override
  String get calWeek => 'Uke';

  @override
  String get calMonth => 'Måned';

  @override
  String get calYear => 'År';

  @override
  String get calGoToToday => 'Gå til i dag';

  @override
  String get calPrevious => 'Forrige';

  @override
  String get calNext => 'Neste';

  @override
  String get calZoomIn => 'Zoom inn';

  @override
  String get calZoomOut => 'Zoom ut';

  @override
  String get calShowNight => 'Vis nattetimene';

  @override
  String get calHideNight => 'Skjul nattetimene';

  @override
  String calNightFold(Object from, Object to) {
    return '$from–$to skjult. Vis';
  }

  @override
  String get calOpenTimeline => 'Åpne tidslinjen';

  @override
  String get calMore => 'Mer';

  @override
  String get moreOptions => 'Flere valg';

  @override
  String get calManageCalendars => 'Administrer kalendere';

  @override
  String get calNewEvent => 'Ny hendelse';

  @override
  String get calNewTask => 'Ny oppgave';

  @override
  String get calScheduleTask => 'Planlegg en oppgave her…';

  @override
  String calSlotTitle(Object date, Object time) {
    return '$date kl. $time';
  }

  @override
  String get calPickTask => 'Hvilken oppgave skal planlegges?';

  @override
  String get calNoUnscheduled => 'Alle åpne oppgaver har allerede en tidsplan.';

  @override
  String get calNow => 'Nå';

  @override
  String get calLoading => 'Laster kalenderen';

  @override
  String get calLoadError => 'Kunne ikke laste kalenderen.';

  @override
  String calDayItems(Object date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementer',
      one: '1 element',
      zero: 'ingenting planlagt',
    );
    return '$date, $_temp0';
  }

  @override
  String calAllDayMore(int count) {
    return '+$count';
  }

  @override
  String get calNightHours => 'Nattetimer';

  @override
  String get calNightHoursHint =>
      'Skjult i dag- og ukerutenettet til du viser dem.';

  @override
  String calNightFrom(Object time) {
    return 'Fra $time';
  }

  @override
  String calNightTo(Object time) {
    return 'Til $time';
  }

  @override
  String get navOverview => 'Oversikt';

  @override
  String get navTimeline => 'Tidslinje';

  @override
  String get navCalendar => 'Kalender';

  @override
  String get navHabits => 'Vaner';

  @override
  String get navFocus => 'Fokus';

  @override
  String get fsToday => 'I dag';

  @override
  String get fsLast7 => 'Siste 7 dager';

  @override
  String get fsAllTime => 'Totalt';

  @override
  String fsSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count økter',
      one: '1 økt',
      zero: 'Ingen økter',
    );
    return '$_temp0';
  }

  @override
  String get fsLast14 => 'De siste 14 dagene';

  @override
  String get fsByTask => 'Etter oppgave';

  @override
  String get fsNoTask => 'Fokus uten oppgave';

  @override
  String get fsGoneTask => 'En slettet oppgave';

  @override
  String fsLastDay(String date) {
    return 'Sist: $date';
  }

  @override
  String get fsEmpty =>
      'Ingen fokusøkt er telt ennå. Start en med tidtakerknappen og lagre den når den er ferdig.';

  @override
  String get fsStart => 'Start en fokusøkt';

  @override
  String fsHoursMinutes(int hours, int minutes) {
    return '$hours t $minutes min';
  }

  @override
  String fsMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get fsLessThanMinute => 'Under ett minutt';

  @override
  String fsDayBar(String day, String time) {
    return '$day: $time';
  }

  @override
  String get fsTaskSection => 'Fokus på denne oppgaven';

  @override
  String get fsTaskNone => 'Ingen fokus er telt på denne oppgaven ennå.';

  @override
  String fsTaskSummary(String time, String sessions) {
    return '$time · $sessions';
  }

  @override
  String fsTaskAverage(String time) {
    return '$time per økt i snitt';
  }

  @override
  String get fsRecent => 'Siste økter';

  @override
  String continueWithProvider(String provider) {
    return 'Fortsett med $provider';
  }

  @override
  String get createAccount => 'Opprett en konto';

  @override
  String get createAccountButton => 'Opprett konto';

  @override
  String get forgotPassword => 'Glemt passordet?';

  @override
  String get yourName => 'Navnet ditt';

  @override
  String get confirmPassword => 'Bekreft passordet';

  @override
  String get newPassword => 'Nytt passord';

  @override
  String passwordHint(int count) {
    return 'Minst $count tegn';
  }

  @override
  String passwordTooShort(int count) {
    return 'Bruk minst $count tegn.';
  }

  @override
  String get passwordsDiffer => 'De to passordene er ikke like.';

  @override
  String get enterValidEmail => 'Skriv inn en gyldig e-postadresse.';

  @override
  String get emailCodeTitle => 'Skriv inn koden';

  @override
  String codeSentConfirm(String email) {
    return 'Vi sendte en 6-sifret kode til $email for å bekrefte den nye kontoen. Har denne e-posten allerede en konto, kommer det ingen kode: logg inn, eller tilbakestill passordet.';
  }

  @override
  String codeSentReset(String email) {
    return 'Hvis $email har en konto, er en 6-sifret kode for å velge nytt passord på vei.';
  }

  @override
  String get checkSpam =>
      'Ikke der? Se i søppelpostmappen, eller send en ny kode.';

  @override
  String get emailCode => '6-sifret kode';

  @override
  String get enterSixDigits => 'Skriv inn de 6 sifrene fra e-posten.';

  @override
  String get sendNewCode => 'Send en ny kode';

  @override
  String get newCodeSent => 'En ny kode er på vei.';

  @override
  String get confirmAndSignIn => 'Bekreft og logg inn';

  @override
  String get resetPasswordTitle => 'Tilbakestill passordet';

  @override
  String get resetPasswordIntro =>
      'Skriv inn e-posten til kontoen din. Vi sender deg en kode for å velge et nytt passord.';

  @override
  String get sendCode => 'Send kode';

  @override
  String get savePasswordAndSignIn => 'Lagre og logg inn';

  @override
  String get passwordChanged => 'Passordet er endret. Du er logget inn.';

  @override
  String get accountCreated => 'Kontoen er opprettet. Du er logget inn.';

  @override
  String get authWrongCode => 'Koden er feil eller utløpt. Send en ny.';

  @override
  String get authTooMany => 'For mange forsøk. Prøv igjen om noen minutter.';

  @override
  String get authWeakPassword =>
      'Passordet er for svakt. Bruk et lengre, med bokstaver og sifre.';

  @override
  String get authAccountExists =>
      'Det finnes allerede en konto med denne e-posten. Logg inn, eller tilbakestill passordet.';

  @override
  String get authInvalidEmail => 'Denne e-postadressen kan ikke brukes.';

  @override
  String get apCompleteButton => 'Fullført-boks på elementer';

  @override
  String get apCompleteButtonHint =>
      'I oversikten, på tidslinjen og i kalenderen. Av: merk et element som fullført fra valgmenyen.';

  @override
  String get itMarkCompleted => 'Merk som fullført';

  @override
  String get itMarkNotCompleted => 'Merk som ikke fullført';

  @override
  String tpColourFromRoot(String title) {
    return 'Samme som $title';
  }

  @override
  String get placeSection => 'Sted';

  @override
  String get placeNameHint => 'For eksempel: Bygg A';

  @override
  String get placeDetail => 'Detaljer';

  @override
  String get placeDetailHint => 'For eksempel: port B, 10. etasje, rom 1016';

  @override
  String get placePoint => 'Kartpunkt';

  @override
  String get placePointHint =>
      'Lim inn en kartlenke, eller skriv 21.0285, 105.8542';

  @override
  String placeFound(String point) {
    return 'På kartet ved $point';
  }

  @override
  String get placeNotFound =>
      'Ingen kartpunkt i denne teksten. Lim inn en kartlenke eller to tall.';

  @override
  String get placeReadShortLink => 'Les denne kortlenken';

  @override
  String get placeShortLinkFailed =>
      'Kortlenken kunne ikke leses. Åpne den i nettleseren og kopier hele adressen.';

  @override
  String get placeAdd => 'Legg til sted';

  @override
  String get placeEdit => 'Endre stedet';

  @override
  String get placeRemove => 'Fjern';

  @override
  String get placeOpenMap => 'Åpne i kart';

  @override
  String get linksSection => 'Lenker';

  @override
  String get linkAdd => 'Legg til lenke';

  @override
  String get linkEdit => 'Endre lenken';

  @override
  String get linkRemove => 'Fjern lenken';

  @override
  String get linkUrl => 'Nettadresse';

  @override
  String get linkTitle => 'Tittel (valgfritt)';

  @override
  String get linkInvalid =>
      'Skriv inn en nettadresse, for eksempel https://example.com.';

  @override
  String get linkOpenFailed => 'Dette kunne ikke åpnes.';

  @override
  String get docLinkOne => 'Koble til et dokument';

  @override
  String docUnlinkFrom(String title) {
    return 'Fjern koblingen til $title';
  }

  @override
  String get clSection => 'Sjekkliste';

  @override
  String clForDate(String date) {
    return 'Sjekkliste for $date';
  }

  @override
  String get clForThisTime => 'Sjekkliste for denne gangen';

  @override
  String get clAddHint => 'Legg til et punkt';

  @override
  String get clAdd => 'Legg til';

  @override
  String get clEdit => 'Endre punktet';

  @override
  String clRemove(String text) {
    return 'Fjern $text';
  }

  @override
  String clTick(String text) {
    return 'Kryss av $text';
  }

  @override
  String clUntick(String text) {
    return 'Fjern avkryssing for $text';
  }

  @override
  String clProgress(int done, int total) {
    return '$done av $total';
  }

  @override
  String get clPerTimeHint =>
      'Krysses av for hver gang: åpne en gang i tidslinjen eller kalenderen. Endringer her gjelder hver gang.';

  @override
  String get clOwnNote => 'Denne gangen har en egen liste.';

  @override
  String get clFollowNote =>
      'Oppgavens liste, krysset av for denne gangen. En endring her gjelder bare denne gangen.';

  @override
  String get clEmptyOwn => 'Ingenting på listen denne gangen.';

  @override
  String get clCopyEarlier => 'Kopier listen fra en tidligere gang…';

  @override
  String get clEarlierTitle => 'Hvilken liste skal kopieres?';

  @override
  String get clNoEarlier => 'Ingen annen gang har en egen liste ennå.';

  @override
  String get clAnotherTime => 'En annen gang';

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
  String get clMenu => 'Handlinger for sjekklisten';

  @override
  String clTooMany(int max) {
    return 'En sjekkliste har høyst $max punkter.';
  }

  @override
  String get filesSection => 'Filer';

  @override
  String get filesAdd => 'Legg til en fil eller et bilde';

  @override
  String get filesRemove => 'Fjern filen';

  @override
  String filesAlready(String name) {
    return '$name er allerede her.';
  }

  @override
  String filesElsewhere(String size) {
    return '$size · på en annen enhet';
  }

  @override
  String get filesElsewhereShort => 'På en annen enhet';

  @override
  String get filesUnreadableShort => 'Kan ikke leses';

  @override
  String get filesOnThisDevice =>
      'Filer blir på enheten de ble lagt til på; andre enheter viser navnene deres.';

  @override
  String get tvScope => 'Endringer gjelder';

  @override
  String get tvEveryTime => 'Hver gang';

  @override
  String get tvThisRepeat => 'Denne gjentakelsen';

  @override
  String tvOnlyDate(String date) {
    return 'Bare $date';
  }

  @override
  String get tvOnlyThisTime => 'Bare denne gangen';

  @override
  String get tvFromTask => 'Som oppgaven har det';

  @override
  String get tvFromRepeat => 'Som hver gang i denne gjentakelsen har det';

  @override
  String get tvSetHere => 'Endret her';

  @override
  String get tvClear => 'Fjern denne endringen';

  @override
  String get tvChooseSubtasks => 'Velg deloppgavene…';

  @override
  String get tvSubtasksTitle => 'Deloppgaver for disse gangene';

  @override
  String get tvAllSubtasks => 'Alle deloppgaver';

  @override
  String tvSomeSubtasks(int shown, int total) {
    return '$shown av $total deloppgaver';
  }

  @override
  String get clRepeatOwnNote =>
      'Hver gang i denne gjentakelsen starter fra denne listen.';

  @override
  String get clRepeatFollowNote =>
      'Oppgavens liste. En endring her gjelder hver gang i denne gjentakelsen.';

  @override
  String get clFollowRepeatNote =>
      'Listen til denne gjentakelsen, krysset av for denne gangen. En endring her gjelder bare denne gangen.';

  @override
  String get lockTitle => 'Lås deloppgavene';

  @override
  String get lockHint =>
      'De beholder plassen sin i Oversikt: ingen dra eller flytt.';

  @override
  String get lockLock => 'Lås deloppgavene';

  @override
  String get lockUnlock => 'Lås opp deloppgavene';

  @override
  String subtreeCount(int done, int total) {
    return '$done av $total deloppgaver';
  }

  @override
  String subtreeRemove(String title) {
    return 'Ta $title ut av denne gangen';
  }

  @override
  String get timePageTitle => 'Denne gangen';

  @override
  String get timeOpenDetails => 'Detaljer om denne gangen';

  @override
  String get timeOpenWholeTask => 'Se hele oppgaven';

  @override
  String get timeOpenWholeEvent => 'Se hele hendelsen';

  @override
  String get timeRenameThis => 'Gi denne gangen nytt navn';

  @override
  String get timeChangePlaceThis => 'Endre stedet for denne gangen';

  @override
  String get timeUndoThis => 'Angre endringene for denne gangen';

  @override
  String timeRenamedFrom(String title) {
    return 'Bare denne gangen; hendelsen heter $title';
  }

  @override
  String get timeOnce => 'Én gang';

  @override
  String get timeRepeats => 'Gjentas';

  @override
  String get timeExtra => 'En annen gang';

  @override
  String get timeMoved => 'Flyttet';

  @override
  String get timeCancelled => 'Avlyst';

  @override
  String get evNotesFromEvent => 'Som hendelsen har det';

  @override
  String get apWorkspace => 'Arbeidsområde i brede vinduer';

  @override
  String get apWorkspaceHint =>
      'Sidefelt og faner: skjermer, oppgaver, ganger, hendelser og dokumenter åpnes som faner. Av: én skjerm om gangen.';

  @override
  String get wsOpenToSide => 'Åpne ved siden av';

  @override
  String get wsMoveLeft => 'Flytt til ruten til venstre';

  @override
  String get wsMoveRight => 'Flytt til ruten til høyre';

  @override
  String get wsCloseOthers => 'Lukk de andre fanene';

  @override
  String get wsQuickOpenHint =>
      'Gå til en fane, skjerm, oppgave, hendelse, et dokument eller mål';

  @override
  String get wsQuickOpenNothing => 'Ingen treff';

  @override
  String get wsEventGone => 'Denne hendelsen finnes ikke lenger.';

  @override
  String get stResults => 'Målte oppgaver';

  @override
  String get stSyncAssistant => 'Synkronisering og assistent';

  @override
  String get apCardStyle => 'Kort';

  @override
  String get apCardStyleHint =>
      'Hvordan oppgaver, hendelser og lister viser fargen sin i oversikten og på tidslinjen.';

  @override
  String get apCardSideBar => 'Sidelinje';

  @override
  String get apCardFilled => 'Fylt';

  @override
  String get calColours => 'Farger';

  @override
  String get calColoursHint =>
      'Lørdag og søndag i kalenderne og på tidslinjen, og tidslinjens dagoverskrifter.';

  @override
  String get calSaturday => 'Lørdag';

  @override
  String get calSunday => 'Søndag';

  @override
  String get calDayHeaders => 'Dagoverskrifter på tidslinjen';

  @override
  String get calDayHeadersHint =>
      'Som temaet. I dag, lørdag og søndag beholder sin egen.';

  @override
  String get calColourNone => 'Ingen (som temaet)';

  @override
  String get cpHex => 'Hex-kode';

  @override
  String get cpSample => 'lør. 12 · søn. 13';

  @override
  String get cpNone => 'Ingen farge';

  @override
  String get cpUse => 'Bruk';

  @override
  String get cpShade => 'Nyanse: metning og lysstyrke';

  @override
  String get cpHue => 'Fargetone';

  @override
  String get docNewMindmap => 'Nytt tankekart';

  @override
  String get docNewFlowchart => 'Nytt flytskjema';

  @override
  String get docNewSketch => 'Ny skisse';

  @override
  String get docNewFlashcards => 'Nye minnekort';

  @override
  String docComingSoon(String what) {
    return '$what: kommer i en senere versjon.';
  }

  @override
  String get tlShowGrid => 'Vis som tidsrutenett';

  @override
  String get tlShowList => 'Vis som liste';

  @override
  String get tlSkipEmptyDays => 'Hopp over dager uten elementer';

  @override
  String get tlShowEveryDay => 'Vis alle dager';

  @override
  String get stLinkPreview => 'Et koblet dokument';

  @override
  String get stLinkPreviewHint =>
      'Et trykk på en lenke viser starten av dokumentet; åpne det eller les videre';

  @override
  String get stLinkPreviewSheet => 'Nederst';

  @override
  String get stLinkPreviewPopup => 'I et vindu';

  @override
  String get docToolToggle => 'Sammenleggbar (veksle)';

  @override
  String get docToggleOpen => 'Vis innholdet';

  @override
  String get docToggleClose => 'Skjul innholdet';

  @override
  String docFoldedLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count linjer til',
      one: '1 linje til',
    );
    return '$_temp0';
  }

  @override
  String get addKindTask => 'Oppgave';

  @override
  String get addKindEvent => 'Hendelse';

  @override
  String get addNewSubtask => 'Ny deloppgave';

  @override
  String get addWhen => 'Når';

  @override
  String get addStart => 'Start';

  @override
  String get addEnd => 'Slutt';

  @override
  String get addDue => 'Frist';

  @override
  String get addRepeat => 'Gjenta';

  @override
  String get addFullPage => 'Åpne hele siden';

  @override
  String get addTitleNeeded => 'Skriv en tittel.';

  @override
  String get addStartNeeded => 'Velg når det starter.';

  @override
  String addSavedNotAll(String why) {
    return 'Lagt til, men ikke alt: $why';
  }

  @override
  String spanLabel(int n, String when) {
    return '$n. $when';
  }

  @override
  String get whenOnGrid => 'Velg i tidsrutenettet';

  @override
  String get whenOnFields => 'Velg med feltene';

  @override
  String get gridSpansHint =>
      'Trykk på en ledig tid for å legge den til. Den første er dens egen tid; de andre er andre tider.';

  @override
  String get gridZoneFirst =>
      'Rutenettet bruker klokken på denne enheten: still tidssonen til enhetens først.';

  @override
  String spanRemove(String when) {
    return 'Fjern $when';
  }

  @override
  String get itemTimes => 'Tidene';

  @override
  String get itemTimesGrid => 'Rutenett';

  @override
  String get itemTimesList => 'Liste';

  @override
  String get itemTimesNone => 'Ingenting er planlagt ennå.';

  @override
  String get calPinDocument => 'Fest et dokument her';

  @override
  String get calPickDocument => 'Hvilket dokument skal festes?';

  @override
  String get calNoDocuments => 'Ingen dokumenter ennå.';

  @override
  String pinToRead(String time) {
    return 'Til lesing, $time';
  }

  @override
  String get pinRemove => 'Løsne';

  @override
  String get pinOpen => 'Åpne dokumentet';

  @override
  String get navArrange => 'Ordne menyen';

  @override
  String get navArrangeSetting =>
      'Rekkefølgen og det den viser, på denne enheten';

  @override
  String get navArrangeTitle => 'Ordne menyen';

  @override
  String get navArrangeHint =>
      'Dra i håndtaket for å endre rekkefølgen; fjern haken for å skjule. Bare på denne enheten.';

  @override
  String navArrangeDrag(String name) {
    return 'Dra $name';
  }

  @override
  String get navArrangeAlways => 'Alltid synlig';

  @override
  String get navArrangeReset => 'Som i starten';

  @override
  String get navArrangeDone => 'Ferdig';

  @override
  String get docNewFolder => 'Ny mappe';

  @override
  String get docRenameFolder => 'Gi mappen nytt navn';

  @override
  String get docNotInFolder => 'Ikke i en mappe';

  @override
  String get docMoveToFolder => 'Flytt til mappe…';

  @override
  String get docPickFolder => 'Til hvilken mappe?';

  @override
  String get docNoFolder => 'Ingen mappe';

  @override
  String docFolderTrashed(String title) {
    return '«$title» ble flyttet til papirkurven med dokumentene sine.';
  }

  @override
  String docFolderCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dokumenter',
      one: '1 dokument',
      zero: 'Tom',
    );
    return '$_temp0';
  }

  @override
  String get docFolderEmpty => 'Det er ingen dokumenter i denne mappen ennå.';

  @override
  String get mmUndo => 'Angre';

  @override
  String get mmRedo => 'Gjør om';

  @override
  String get mmAddChild => 'Legg til under';

  @override
  String get mmAddSibling => 'Legg til på samme nivå';

  @override
  String get mmEdit => 'Rediger tekst';

  @override
  String get mmDelete => 'Slett';

  @override
  String get mmDeleteNodeOnly => 'Slett noden, behold undernodene';

  @override
  String get mmDuplicate => 'Dupliser grenen';

  @override
  String get mmPromote => 'Flytt ett nivå opp';

  @override
  String get mmDemote => 'Flytt ett nivå ned';

  @override
  String get mmMoveUp => 'Flytt opp';

  @override
  String get mmMoveDown => 'Flytt ned';

  @override
  String get mmCollapse => 'Skjul';

  @override
  String get mmExpand => 'Utvid';

  @override
  String get mmExpandAll => 'Utvid alle';

  @override
  String get mmCollapseAll => 'Skjul alle';

  @override
  String get mmFocusBranch => 'Fokuser på grenen';

  @override
  String get mmShowWholeMap => 'Vis hele kartet';

  @override
  String get mmFitToScreen => 'Tilpass skjermen';

  @override
  String get mmCenterRoot => 'Midtstill roten';

  @override
  String get mmCenterSelected => 'Midtstill valgt';

  @override
  String get mmZoomIn => 'Zoom inn';

  @override
  String get mmZoomOut => 'Zoom ut';

  @override
  String get mmLink => 'Koble til en annen node';

  @override
  String get mmLinkHint => 'Trykk på noden du vil koble til';

  @override
  String get mmCancel => 'Avbryt';

  @override
  String get mmDone => 'Ferdig';

  @override
  String get mmSearch => 'Søk';

  @override
  String get mmSearchHint => 'Søk i tekst og notater';

  @override
  String get mmNoResults => 'Ingen treff';

  @override
  String get mmLayout => 'Oppsett';

  @override
  String get mmTheme => 'Tema';

  @override
  String get mmExportTitle => 'Eksporter';

  @override
  String get mmImportTitle => 'Importer';

  @override
  String get mmProperties => 'Egenskaper';

  @override
  String get mmOutline => 'Disposisjon';

  @override
  String get mmText => 'Tekst';

  @override
  String get mmNotes => 'Notater';

  @override
  String get mmTags => 'Merker';

  @override
  String get mmAddTag => 'Legg til merke';

  @override
  String get mmReferences => 'Lenker til elementer';

  @override
  String get mmAddReference => 'Koble til et element';

  @override
  String get mmRelationships => 'Koblinger mellom noder';

  @override
  String get mmRelationshipLabel => 'Etikett';

  @override
  String get mmRemoveRelationship => 'Fjern koblingen';

  @override
  String get mmReverseRelationship => 'Snu retningen';

  @override
  String get mmBackground => 'Fyll';

  @override
  String get mmTextColor => 'Tekstfarge';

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
  String get mmClear => 'Fjern';

  @override
  String get mmNoSelection => 'Velg en node for å se egenskapene';

  @override
  String get mmMore => 'Mer';

  @override
  String get mmHiddenNodes => 'skjult';

  @override
  String get mmMissingReference => 'Ikke tilgjengelig';

  @override
  String get mmMinimap => 'Minikart';

  @override
  String get mmLayoutLeftToRight => 'Venstre til høyre';

  @override
  String get mmLayoutRightToLeft => 'Høyre til venstre';

  @override
  String get mmLayoutTopToBottom => 'Topp til bunn';

  @override
  String get mmLayoutBalanced => 'Begge sider';

  @override
  String get mmLayoutRadial => 'Radiell';

  @override
  String get mmShapeRounded => 'Avrundet';

  @override
  String get mmShapeRectangle => 'Rektangel';

  @override
  String get mmShapeEllipse => 'Ellipse';

  @override
  String get mmShapePill => 'Pille';

  @override
  String get mmShapeUnderline => 'Understreking';

  @override
  String get mmShapeNone => 'Ingen form';

  @override
  String get mmBorderSolid => 'Heltrukket';

  @override
  String get mmBorderDashed => 'Stiplet';

  @override
  String get mmBorderDotted => 'Prikket';

  @override
  String get mmBorderNone => 'Ingen';

  @override
  String get mmAlignStart => 'Start';

  @override
  String get mmAlignCenter => 'Midten';

  @override
  String get mmAlignEnd => 'Slutt';

  @override
  String get mmExportPng => 'Eksporter som bilde (PNG)';

  @override
  String get mmExportPdf => 'Eksporter som PDF';

  @override
  String get mmExportSvg => 'Eksporter som SVG';

  @override
  String get mmExportOpml => 'Eksporter som disposisjon (OPML)';

  @override
  String get mmExportMarkdown => 'Eksporter som Markdown';

  @override
  String get mmExportFailed => 'Tankekartet kunne ikke eksporteres.';

  @override
  String get fcCanvasLabel => 'Flytskjemaområde';

  @override
  String get fcUndo => 'Angre';

  @override
  String get fcRedo => 'Gjør om';

  @override
  String get fcDelete => 'Slett';

  @override
  String get fcDuplicate => 'Dupliser';

  @override
  String get fcCopy => 'Kopier';

  @override
  String get fcCut => 'Klipp ut';

  @override
  String get fcPaste => 'Lim inn';

  @override
  String get fcSelectAll => 'Merk alt';

  @override
  String get fcGroup => 'Grupper';

  @override
  String get fcUngroup => 'Del opp gruppe';

  @override
  String get fcEditText => 'Rediger tekst';

  @override
  String get fcZoomIn => 'Zoom inn';

  @override
  String get fcZoomOut => 'Zoom ut';

  @override
  String get fcFitToScreen => 'Tilpass skjermen';

  @override
  String get fcActualSize => 'Faktisk størrelse';

  @override
  String get fcCenterOnSelection => 'Midtstill utvalget';

  @override
  String get fcSnapToGrid => 'Fest til rutenett';

  @override
  String get fcShowGrid => 'Vis rutenett';

  @override
  String get fcPanTool => 'Panoreringsverktøy';

  @override
  String get fcSelectTool => 'Markeringsverktøy';

  @override
  String get fcAddStep => 'Legg til steg her';

  @override
  String get fcPalette => 'Former';

  @override
  String get fcProperties => 'Egenskaper';

  @override
  String get fcText => 'Tekst';

  @override
  String get fcNote => 'Notat';

  @override
  String get fcType => 'Type';

  @override
  String get fcShape => 'Form';

  @override
  String get fcFillColor => 'Fyllfarge';

  @override
  String get fcLabel => 'Etikett';

  @override
  String get fcCondition => 'Betingelse';

  @override
  String get fcRoute => 'Kobling';

  @override
  String get fcDirection => 'Piler';

  @override
  String get fcLineStyle => 'Linje';

  @override
  String get fcTitle => 'Tittel';

  @override
  String get fcNothingSelected => 'Ingenting er valgt';

  @override
  String get fcManySelected => 'Flere elementer er valgt';

  @override
  String get fcDefaultColor => 'Standard';

  @override
  String get fcTextColor => 'Tekstfarge';

  @override
  String get fcLineColor => 'Linjefarge';

  @override
  String get fcBold => 'Fet';

  @override
  String get fcItalic => 'Kursiv';

  @override
  String get fcFontSize => 'Tekststørrelse';

  @override
  String get fcTags => 'Etiketter (atskilt med komma)';

  @override
  String get fcIcon => 'Ikon';

  @override
  String get fcLineWidth => 'Linjetykkelse';

  @override
  String get fcResetRoute => 'Tilbakestill linjeføring';

  @override
  String get fcWaypoints => 'Knekkpunkter';

  @override
  String get fcLanes => 'Svømmebaner';

  @override
  String get fcAddLane => 'Legg til bane';

  @override
  String get fcLaneSize => 'Banebredde';

  @override
  String get fcMoveEarlier => 'Flytt opp';

  @override
  String get fcMoveLater => 'Flytt ned';

  @override
  String get fcDeleteLane => 'Slett bane';

  @override
  String get fcLaneOrientation => 'Baneretning';

  @override
  String get fcLaneRows => 'Rader';

  @override
  String get fcLaneColumns => 'Kolonner';

  @override
  String get fcProfile => 'Kontroller';

  @override
  String get fcProfileBasic => 'Grunnleggende';

  @override
  String get fcProfileProcess => 'Prosess';

  @override
  String get fcProfileStrict => 'Streng';

  @override
  String get fcOpenSubprocess => 'Åpne delprosess';

  @override
  String get fcCreateSubprocess => 'Opprett delprosess';

  @override
  String get fcAutoLayout => 'Automatisk oppsett';

  @override
  String get fcLayoutTb => 'Ovenfra og ned';

  @override
  String get fcLayoutBt => 'Nedenfra og opp';

  @override
  String get fcLayoutLr => 'Fra venstre mot høyre';

  @override
  String get fcLayoutRl => 'Fra høyre mot venstre';

  @override
  String get fcApply => 'Bruk';

  @override
  String get fcCancel => 'Avbryt';

  @override
  String get fcSearch => 'Søk';

  @override
  String get fcAllTypes => 'Alle typer';

  @override
  String get fcNoMatches => 'Ingen treff';

  @override
  String get fcPrevious => 'Forrige';

  @override
  String get fcNext => 'Neste';

  @override
  String get fcSelectUpstream => 'Merk innkommende bane';

  @override
  String get fcSelectDownstream => 'Merk utgående bane';

  @override
  String get fcSelectConnected => 'Merk tilkoblede';

  @override
  String get fcEditLabel => 'Rediger etikett';

  @override
  String get fcDiagnostics => 'Kontroll av diagrammet';

  @override
  String get fcNoProblems => 'Fant ingen problemer.';

  @override
  String get fcMiniMap => 'Oversiktskart';

  @override
  String get fcTypeStart => 'Start';

  @override
  String get fcTypeEnd => 'Slutt';

  @override
  String get fcTypeProcess => 'Prosess';

  @override
  String get fcTypeDecision => 'Beslutning';

  @override
  String get fcTypeInput => 'Inndata';

  @override
  String get fcTypeOutput => 'Utdata';

  @override
  String get fcTypeDocument => 'Dokument';

  @override
  String get fcTypeDatabase => 'Database';

  @override
  String get fcTypeSubprocess => 'Delprosess';

  @override
  String get fcTypeConnector => 'Kobling';

  @override
  String get fcTypeManualOperation => 'Manuell operasjon';

  @override
  String get fcTypeAnnotation => 'Merknad';

  @override
  String get fcExportPng => 'Eksporter som bilde (PNG)';

  @override
  String get fcExportJson => 'Eksporter som flytskjemafil (JSON)';

  @override
  String get fcExportFailed => 'Flytskjemaet kunne ikke eksporteres.';

  @override
  String get skToolPen => 'Penn';

  @override
  String get skToolEraser => 'Strekradergummi';

  @override
  String get skToolSelect => 'Velg og transformer';

  @override
  String get skToolPan => 'Panorer';

  @override
  String get skToolShape => 'Form';

  @override
  String get skToolText => 'Tekst';

  @override
  String get skToolSticky => 'Post-it-lapp';

  @override
  String get skToolFrame => 'Ramme';

  @override
  String get skToolConnector => 'Kobling';

  @override
  String get skShapeRectangle => 'Rektangel';

  @override
  String get skShapeRoundedRectangle => 'Avrundet rektangel';

  @override
  String get skShapeEllipse => 'Ellipse';

  @override
  String get skShapeTriangle => 'Trekant';

  @override
  String get skShapePolygon => 'Mangekant';

  @override
  String get skShapeLine => 'Linje';

  @override
  String get skShapeArrow => 'Pil';

  @override
  String get skShapeFreeform => 'Fri form';

  @override
  String get skModeWhiteboard => 'Tavlemodus (bytt til Skisse)';

  @override
  String get skModeSketch => 'Skissemodus (bytt til Tavle)';

  @override
  String skShapeTool(String kind) {
    return 'Form: $kind';
  }

  @override
  String get skInsertImage => 'Sett inn bilde';

  @override
  String get skFrames => 'Rammer';

  @override
  String get skFrameSelection => 'Ramme inn utvalget';

  @override
  String get skAddToFrame => 'Legg til i valgt ramme';

  @override
  String get skRemoveFromFrame => 'Fjern fra ramme';

  @override
  String get skDeleteFrameWithContents => 'Slett ramme med innhold';

  @override
  String get skFillNone => 'Ingen fyll';

  @override
  String get skFillLight => 'Lys fyll';

  @override
  String get skFillSolid => 'Solid fyll';

  @override
  String skFillTooltip(String fill) {
    return 'Formfyll: $fill';
  }

  @override
  String skPolygonSidesTooltip(int sides) {
    return 'Polygonsider: $sides';
  }

  @override
  String skPolygonSidesOption(int sides) {
    return '$sides sider';
  }

  @override
  String get skRoutingStraight => 'Rett';

  @override
  String get skRoutingOrthogonal => 'Ortogonal';

  @override
  String skRoutingTooltip(String name) {
    return 'Føring: $name';
  }

  @override
  String get skHeadNone => 'Ingen';

  @override
  String get skHeadArrow => 'Pil';

  @override
  String get skHeadTriangle => 'Trekant';

  @override
  String skHeadStartTooltip(String head) {
    return 'Start: $head';
  }

  @override
  String skHeadEndTooltip(String head) {
    return 'Slutt: $head';
  }

  @override
  String get skDashSolid => 'Hel';

  @override
  String get skDashDashed => 'Stiplet';

  @override
  String get skDashDotted => 'Prikket';

  @override
  String skDashTooltip(String dash) {
    return 'Linje: $dash';
  }

  @override
  String get skRemoveWaypoints => 'Fjern veipunkter';

  @override
  String skFontSizeTooltip(String size) {
    return 'Skriftstørrelse: $size';
  }

  @override
  String get skBold => 'Fet';

  @override
  String get skAlignStart => 'Start';

  @override
  String get skAlignCenter => 'Midtstilt';

  @override
  String get skAlignEnd => 'Slutt';

  @override
  String skAlignTooltip(String align) {
    return 'Justering: $align';
  }

  @override
  String get skStickyColor => 'Post-it-farge';

  @override
  String get skBrushPen => 'Penn';

  @override
  String get skBrushPencil => 'Blyant';

  @override
  String get skBrushBasic => 'Enkel';

  @override
  String get skBrushHighlighter => 'Merkepenn';

  @override
  String skBrushTooltip(String type) {
    return 'Pensel: $type';
  }

  @override
  String skColorSwatch(String hex) {
    return 'Farge #$hex';
  }

  @override
  String skColorSwatchSelected(String hex) {
    return 'Farge #$hex, valgt';
  }

  @override
  String skBrushWidth(String width) {
    return 'Bredde $width';
  }

  @override
  String skBrushOpacity(int percent) {
    return 'Dekkevne $percent %';
  }

  @override
  String get skUndo => 'Angre';

  @override
  String get skRedo => 'Gjør om';

  @override
  String get skDeleteSelection => 'Slett utvalget';

  @override
  String get skDuplicate => 'Dupliser';

  @override
  String get skArrange => 'Ordne';

  @override
  String get skZToFront => 'Hent fremst';

  @override
  String get skZForward => 'Hent frem';

  @override
  String get skZBackward => 'Send bakover';

  @override
  String get skZToBack => 'Send bakerst';

  @override
  String get skAlignAndDistribute => 'Juster og fordel';

  @override
  String get skAlignLeft => 'Venstrejuster';

  @override
  String get skAlignCenterX => 'Midtstill horisontalt';

  @override
  String get skAlignRight => 'Høyrejuster';

  @override
  String get skAlignTop => 'Juster øverst';

  @override
  String get skAlignMiddle => 'Midtstill vertikalt';

  @override
  String get skAlignBottom => 'Juster nederst';

  @override
  String get skDistributeH => 'Fordel horisontalt';

  @override
  String get skDistributeV => 'Fordel vertikalt';

  @override
  String get skFitToContent => 'Tilpass innholdet';

  @override
  String get skZoom100 => 'Zoom til 100 %';

  @override
  String get skLayers => 'Lag';

  @override
  String get skAddLayer => 'Legg til lag';

  @override
  String skLayerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementer',
      one: '1 element',
      zero: 'Ingen elementer',
    );
    return '$_temp0';
  }

  @override
  String get skHideLayer => 'Skjul';

  @override
  String get skShowLayer => 'Vis';

  @override
  String get skLockLayer => 'Lås';

  @override
  String get skUnlockLayer => 'Lås opp';

  @override
  String get skUntitled => 'Skisse uten navn';

  @override
  String skLayerName(int number) {
    return 'Lag $number';
  }

  @override
  String skFrameTitle(int number) {
    return 'Ramme $number';
  }

  @override
  String get skLossyTitle => 'Noen bilder kan ikke vises';

  @override
  String skLossyMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bilder mangler',
      one: '1 bilde mangler',
    );
    return '$_temp0';
  }

  @override
  String skLossyDamaged(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bilder er skadet',
      one: '1 bilde er skadet',
    );
    return '$_temp0';
  }

  @override
  String skLossyBoth(String first, String second) {
    return '$first og $second';
  }

  @override
  String skLossyMessage(String parts) {
    return '$parts. De lagres som de er (referanser og skadede data beholdes uendret), så ingenting går tapt, men de vises fortsatt som plassholdere.';
  }

  @override
  String get skLossyConfirm => 'Lagre likevel';

  @override
  String get skActiveLayerMissing => 'Det aktive laget finnes ikke lenger.';

  @override
  String skLayerLocked(String layer) {
    return 'Laget «$layer» er låst. Lås det opp eller velg et annet lag å tegne på.';
  }

  @override
  String skLayerHidden(String layer) {
    return 'Laget «$layer» er skjult. Vis det eller velg et annet lag å tegne på.';
  }

  @override
  String get skSelectOneFrame =>
      'Velg én ramme sammen med elementene som skal legges til i den.';

  @override
  String get skElementLocked => 'Dette elementet er låst.';

  @override
  String get skImageMissing =>
      'Et bilde mangler. Plassholderen beholdes; ingenting er fjernet.';

  @override
  String get skImageDamaged =>
      'Et bilde er skadet. Plassholderen beholdes; ingenting er fjernet.';

  @override
  String skConnectorEnds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count koblingsender er festet til objekter som mangler eller ikke kan ta imot koblinger; de tegnes på siste kjente posisjon og beholdes.',
      one:
          '1 koblingsende er festet til et objekt som mangler eller ikke kan ta imot koblinger; den tegnes på siste kjente posisjon og beholdes.',
    );
    return '$_temp0';
  }

  @override
  String skConnectorValues(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count stilverdier for kobling støttes ikke av denne versjonen; standarden vises og originalene beholdes ved lagring.',
      one:
          '1 stilverdi for kobling støttes ikke av denne versjonen; standarden vises og originalen beholdes ved lagring.',
    );
    return '$_temp0';
  }

  @override
  String get skRejNotFound => 'Dette elementet finnes ikke lenger.';

  @override
  String get skRejAlreadyExists =>
      'Et element med denne identiteten finnes allerede.';

  @override
  String get skRejInsideGroup =>
      'Dette elementet er i en gruppe. Del opp gruppen først.';

  @override
  String get skRejNotTopLevel =>
      'Dette fungerer bare på elementer som ikke er i en gruppe.';

  @override
  String get skRejConnectorsTopLevel =>
      'Koblinger kan ikke legges i en gruppe.';

  @override
  String get skRejCannotAttach =>
      'Koblinger kan bare festes til former, tekst, post-it-lapper og bilder.';

  @override
  String get skRejInvalidAnchor =>
      'Dette punktet kan ikke brukes til å feste en kobling.';

  @override
  String get skRejNoGeometry => 'Dette elementet har ingen kontur å jobbe med.';

  @override
  String get skRejNotALine => 'Dette fungerer bare på rette linjer og piler.';

  @override
  String get skRejEndpointsCoincide =>
      'De to endene kan ikke ligge i samme punkt.';

  @override
  String get skRejNotFinite => 'Denne posisjonen er utenfor lerretet.';

  @override
  String get skRejWouldFlip => 'Formen kan ikke gjøres mindre enn ingenting.';

  @override
  String get skRejRotatedNonUniform =>
      'Roterte elementer kan bare endres proporsjonalt.';

  @override
  String get skRejFrameNotRotatable => 'Rammer kan ikke roteres.';

  @override
  String get skRejNotAFrame => 'Velg en ramme til dette.';

  @override
  String get skRejFrameInFrame =>
      'En ramme kan ikke legges inni en annen ramme.';

  @override
  String get skRejAlreadyInFrame => 'Dette elementet er allerede i rammen.';

  @override
  String get skRejNotInFrame => 'Dette elementet er ikke i en ramme.';

  @override
  String get skRejFrameNeedsSize => 'Dra for å gi rammen en størrelse.';

  @override
  String get skRejNothingSelected => 'Velg noe først.';

  @override
  String get skRejNoExtent => 'Utvalget har ingen størrelse.';

  @override
  String get skRejGroupNeedsTwo => 'Velg minst to elementer for å gruppere.';

  @override
  String get skRejDifferentLayers =>
      'De valgte elementene er på forskjellige lag.';

  @override
  String get skRejNotAGroup => 'Dette er ikke en gruppe.';

  @override
  String get skRejNothingToDuplicate => 'Det er ingenting å duplisere.';

  @override
  String get skRejAlignNeedsTwo => 'Velg minst to elementer for å justere.';

  @override
  String get skRejDistributeNeedsThree =>
      'Velg minst tre elementer for å fordele.';

  @override
  String get skRejLastLayer => 'Det siste laget kan ikke fjernes.';

  @override
  String get skRejInvalid => 'Denne endringen kunne ikke gjøres.';

  @override
  String skImportTooLarge(String size, String limit) {
    return 'Bildet er $size MB; grensen er $limit MB.';
  }

  @override
  String get skImportType =>
      'Denne filen er ikke et PNG-, JPEG-, WebP- eller GIF-bilde.';

  @override
  String get skImportHeader =>
      'Bildet kunne ikke leses; filen kan være skadet.';

  @override
  String skImportPixels(String width, String height, String limit) {
    return 'Bildet er $width x $height piksler; grensen er $limit piksler per side.';
  }

  @override
  String get skPlaceholderMissing => 'Bilde mangler';

  @override
  String get skPlaceholderDamaged => 'Bilde skadet';

  @override
  String get skPlaceholderUnreadable => 'Bildet kan ikke leses';

  @override
  String skImageNotExported(String id) {
    return 'Et bilde kunne ikke tegnes ($id); en plassholder ble tegnet i stedet.';
  }

  @override
  String get skCanvasLabel => 'Skisseområde';

  @override
  String get skTextEditorLabel => 'Tekst';

  @override
  String get skThisDeviceOnly => 'Bare på denne enheten';

  @override
  String get skNeedsUpdate =>
      'Denne skissen ble lagret av en nyere versjon av LifeFlow. Oppdater LifeFlow for å åpne den; den beholdes som den er.';

  @override
  String get skFileMissing =>
      'Filen til denne skissen er ikke på denne enheten eller kan ikke leses.';

  @override
  String get skReasonAutosave => 'Lagret automatisk';

  @override
  String get skNotSavedBanner => 'Ikke lagret: noen bilder mangler.';

  @override
  String get skExportPng => 'Eksporter som PNG';

  @override
  String get skExportSkch => 'Eksporter som Sketch-fil';

  @override
  String get skExportSizeTitle => 'Velg størrelse';

  @override
  String skExportSize(String scale, int width, int height) {
    return '$scale× · $width × $height px';
  }

  @override
  String skExportTooBig(int limit, int side) {
    return 'For stor: over $side px per side eller $limit MB piksler';
  }

  @override
  String get skExportEmpty => 'Ingenting å eksportere: skissen er tom.';

  @override
  String get skExportFailed => 'Eksporten kunne ikke gjøres.';

  @override
  String get skExportBigTitle => 'En stor fil';

  @override
  String skExportBigBody(int mb) {
    return 'Denne filen blir omtrent $mb MB. Den lages i minnet og kan ta litt tid. Fortsette?';
  }

  @override
  String get skExportContinue => 'Eksporter';

  @override
  String skExportFileTooBig(int limit, int mb) {
    return 'For stor til eksport: omtrent $mb MB; maksimum er $limit MB.';
  }

  @override
  String get dataPreparingExport => 'Forbereder eksporten …';

  @override
  String get dataReadingFile => 'Leser filen …';

  @override
  String get dataRestoring => 'Gjenoppretter …';

  @override
  String get dataExportBigTitle => 'En stor eksport';

  @override
  String dataExportBigBody(int mb) {
    return 'Denne eksporten blir omtrent $mb MB. Den skrives først på denne enheten og kopieres så dit du velger. Fortsette?';
  }

  @override
  String dataExportOverLimit(int limit, int mb) {
    return 'Denne eksporten blir omtrent $mb MB, mer enn de $limit MB en gjenoppretting tar. Du kan lagre den, men denne versjonen kan ikke gjenopprette den. Fortsette?';
  }

  @override
  String get syReviewSketch =>
      'Begge enhetene endret denne tegningen. Den nyeste vises; den andre beholdes i skissens historikk som en konfliktkopi.';

  @override
  String get syFilesNoRoomTitle => 'Ikke plass på serveren til tegninger';

  @override
  String get syFilesNoRoomBody =>
      'Serverens lagring er full. Skisser blir på denne enheten og venter; alt annet synkroniseres. Skisser som er slettet for godt, forsvinner fra serveren 30 dager senere, eller en større plan gir mer plass.';

  @override
  String get syFilesUnreachableTitle => 'Tegninger venter på å bli sendt';

  @override
  String get syFilesUnreachableBody =>
      'Serverens fillagring kunne ikke nås. Skisser blir på denne enheten og sendes ved neste synkronisering; alt annet ble synkronisert.';

  @override
  String get syFilesFailedTitle => 'Serveren tok ikke imot tegninger';

  @override
  String get syFilesFailedBody =>
      'Den er kanskje ikke satt opp for filer ennå. Skisser blir på denne enheten og venter; alt annet synkroniseres.';

  @override
  String syFilesRoom(String used) {
    return 'Tegninger på serveren: $used';
  }

  @override
  String get syFilesRoomHint => 'En gratisplan rommer 1 GB filer til sammen.';

  @override
  String get syFilesRoomNearlyFull =>
      'Nesten full: en gratisplan rommer 1 GB filer til sammen. Slett skisser du ikke lenger trenger, for å få plass.';

  @override
  String get navGoals => 'Mål';

  @override
  String get navSettings => 'Innstillinger';

  @override
  String get navProfiles => 'Profiler';

  @override
  String get habitsAdd => 'Legg til vane';

  @override
  String get habitsNew => 'Ny vane';

  @override
  String get habitsLoadError => 'Kunne ikke laste vanene.';

  @override
  String get habitsLoading => 'Laster vaner';

  @override
  String get habitsEmpty =>
      'Ingen vaner ennå. Legg til en med +, eller åpne menyen til en oppgave og velg «Vane og mål…».';

  @override
  String get habitsNoRepeat => 'Ingen gjentakelse';

  @override
  String habitsAddMeasurement(Object title) {
    return 'Legg til en måling for $title';
  }

  @override
  String get resultsTitle => 'Målte oppgaver du krysser av selv';

  @override
  String get resultsHint =>
      'Det som beholdes for hver periode. Perioder som avsluttes etter en endring følger den. Det som allerede er beholdt, forblir.';

  @override
  String get resultsTarget => 'Vurder etter målet';

  @override
  String get resultsTargetHint => 'Nådd, ikke nådd eller ingen data.';

  @override
  String get resultsTick => 'Tell avkrysningen';

  @override
  String get resultsTickHint => 'Ferdig når avkrysset, ellers oversett.';

  @override
  String get resultsCouldNotLoad => 'Denne innstillingen kunne ikke lastes.';

  @override
  String get calNewAllDayEvent => 'Ny heldagshendelse';

  @override
  String get apDragHandles => 'Draghåndtak';

  @override
  String get apDragHandlesHint =>
      'I Oversikt. Uten dem trykker og holder du en rad for å flytte den.';

  @override
  String get apAuto => 'Auto';

  @override
  String get apAlways => 'Alltid';

  @override
  String get apNever => 'Aldri';

  @override
  String get apFont => 'Skrift';

  @override
  String get apFontSystem => 'System';

  @override
  String get apTextSize => 'Tekststørrelse';

  @override
  String apTextSizeValue(int percent) {
    return '$percent %';
  }

  @override
  String get apTextSizeHint => 'I tillegg til tekststørrelsen på enheten.';

  @override
  String get tpTitle => 'Oppgave';

  @override
  String get tpGone => 'Denne oppgaven finnes ikke lenger.';

  @override
  String get tpFocus => 'Fokus';

  @override
  String get tpTrash => 'Flytt til papirkurven';

  @override
  String get tpRename => 'Gi nytt navn';

  @override
  String tpUnder(Object title) {
    return 'Deloppgave av $title';
  }

  @override
  String get tpList => 'Liste';

  @override
  String get tpColour => 'Farge';

  @override
  String get tpNotes => 'Notater';

  @override
  String get tpNotesHint => 'Legg til notater';

  @override
  String get tpSaveNotes => 'Lagre notater';

  @override
  String get tpPlan => 'Plan';

  @override
  String get tpSchedule => 'Tidsplan og påminnelser';

  @override
  String get tpNotScheduled => 'Ikke planlagt';

  @override
  String get tpNotTracked => 'Ikke fulgt';

  @override
  String get tpSubtasks => 'Deloppgaver';

  @override
  String get sySync => 'Synkronisering';

  @override
  String get sySyncOff => 'Av · dataene dine blir på denne enheten';

  @override
  String get syUpToDate => 'Synkronisert';

  @override
  String syUpToDateAt(Object time) {
    return 'Synkronisert $time';
  }

  @override
  String get syNotSyncedYet => 'Ikke synkronisert ennå';

  @override
  String get sySyncing => 'Synkroniserer…';

  @override
  String syWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count endringer å sende',
      one: '1 endring å sende',
    );
    return '$_temp0';
  }

  @override
  String get syOffline => 'Får ikke kontakt med serveren · prøver igjen';

  @override
  String get sySignedOut => 'Logget ut · logg inn for å synkronisere';

  @override
  String get syUpdateNeeded =>
      'Oppdater LifeFlow for å fortsette å synkronisere';

  @override
  String get syKeyChanged =>
      'Satt opp på nytt på en annen enhet · slå synkronisering av og på';

  @override
  String get syWorkspaceGone => 'Den synkroniserte kopien ble slettet';

  @override
  String get syNotYours => 'Denne kontoen kan ikke synkronisere denne profilen';

  @override
  String get syFailed => 'Synkroniseringen mislyktes · prøver igjen';

  @override
  String syReviewsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count endringer å gjennomgå',
      one: '1 endring å gjennomgå',
    );
    return '$_temp0';
  }

  @override
  String syStatusAndReviews(Object status, Object reviews) {
    return '$status · $reviews';
  }

  @override
  String get sySyncThisProfile => 'Synkroniser denne profilen';

  @override
  String get sySyncThisProfileHint =>
      'Holder denne profilen lik på enhetene dine som er logget inn på denne kontoen. Ende-til-ende-kryptert: serveren kan ikke lese dataene dine.';

  @override
  String get syNotAvailable =>
      'Synkronisering er ikke tilgjengelig i denne versjonen av LifeFlow.';

  @override
  String get sySignInFirst =>
      'Logg inn på en konto for å synkronisere denne profilen.';

  @override
  String get syLockedProfile =>
      'Logget ut. Logg inn igjen for å synkronisere denne profilen.';

  @override
  String get syOpenProfiles => 'Åpne profiler';

  @override
  String get sySyncNow => 'Synkroniser nå';

  @override
  String get syWhenToSync => 'Når skal det synkroniseres';

  @override
  String get syAutomatic => 'Automatisk';

  @override
  String get syAutomaticHint =>
      'Når appen åpnes, noen sekunder etter en endring og hvert par minutter mens den er åpen';

  @override
  String get syOnlySyncNow => 'Bare når jeg trykker «Synkroniser nå»';

  @override
  String get syOnlySyncNowHint =>
      'Ingenting sendes eller mottas før du trykker';

  @override
  String get syUndoJoin => 'Angre tilkobling';

  @override
  String get syUndoJoinHint =>
      'Setter denne enheten tilbake slik den var før den ble med. Det den allerede har sendt, blir på de andre enhetene dine.';

  @override
  String get syUndoJoinTitle => 'Angre tilkobling?';

  @override
  String get syUndoJoinBody =>
      'Denne enheten går tilbake til dataene den hadde før den ble med, og synkroniseringen slås av. Det den allerede har sendt, blir på de andre enhetene dine.';

  @override
  String get syUndo => 'Angre';

  @override
  String get syUndone =>
      'Denne enheten er tilbake slik den var før den ble med.';

  @override
  String get syTurnOffTitle => 'Slå av synkronisering?';

  @override
  String get syTurnOffBody =>
      'Denne enheten slutter å synkronisere denne profilen. Dataene blir her, og de andre enhetene beholder kopiene sine.';

  @override
  String get syTurnOff => 'Slå av';

  @override
  String get syTurnedOff =>
      'Synkronisering er av. Dataene dine blir på denne enheten.';

  @override
  String get syDeleteServer => 'Slett dataene mine fra serveren';

  @override
  String get syDeleteServerHint =>
      'Fjerner den synkroniserte kopien. Dataene på denne enheten blir værende.';

  @override
  String get syDeleteServerTitle => 'Slette dataene dine fra serveren?';

  @override
  String get syDeleteServerBody =>
      'Den krypterte kopien på serveren slettes, og synkroniseringen slås av. Denne enheten beholder dataene sine. De andre enhetene beholder sine, men kan ikke lenger synkronisere.';

  @override
  String get syDelete => 'Slett';

  @override
  String get syDeleted => 'Dataene dine ble slettet fra serveren.';

  @override
  String get syUpdateTitle => 'Oppdater LifeFlow';

  @override
  String get syUpdateBody =>
      'En annen enhet bruker en nyere LifeFlow. Denne enheten sender fortsatt endringene sine, men kan ikke ta imot de nyere før du oppdaterer.';

  @override
  String get syKeyChangedTitle => 'Synkronisering ble satt opp på nytt';

  @override
  String get syKeyChangedBody =>
      'En annen enhet satte opp synkronisering på nytt med en ny nøkkel. Slå av synkronisering her, og slå den på igjen med den nye gjenopprettingsnøkkelen eller passfrasen.';

  @override
  String get syWorkspaceGoneTitle => 'Den synkroniserte kopien ble slettet';

  @override
  String get syWorkspaceGoneBody =>
      'Den synkroniserte kopien av denne profilen ble slettet fra serveren. Slå av synkronisering her. Hvis du slår den på igjen, startes en ny synkronisert kopi.';

  @override
  String get syReviewsTitle => 'Endringer å gjennomgå';

  @override
  String get syNoReviews => 'Ingenting å gjennomgå.';

  @override
  String get syReviewChanged =>
      'Endret på to enheter. Den nyeste endringen ble beholdt.';

  @override
  String get syReviewDeleted =>
      'Slettet på én enhet og redigert på en annen. Elementet ligger i papirkurven med endringene: gjenopprett det fra papirkurven for å få det tilbake.';

  @override
  String get syReviewUnreadable =>
      'En endring som denne versjonen av LifeFlow ikke kan lese.';

  @override
  String get syKeptValue => 'Beholdt';

  @override
  String get syOtherValue => 'Den andre endringen';

  @override
  String get syEmptyValue => '(tom)';

  @override
  String get syKeepThis => 'Behold denne';

  @override
  String get syTakeOther => 'Ta den andre';

  @override
  String get syDismiss => 'OK';

  @override
  String syRecordKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'task': 'Oppgave',
        'event': 'Hendelse',
        'taskList': 'Liste',
        'calendar': 'Kalender',
        'schedule': 'Tidsplan',
        'reminder': 'Påminnelse',
        'exception': 'Endring av én forekomst',
        'goal': 'Mål',
        'milestone': 'Delmål',
        'goalLink': 'Målkobling',
        'focusSession': 'Fokusøkt',
        'periodResult': 'Vaneresultat',
        'workspaceSettings': 'Innstillinger',
        'document': 'Dokument',
        'documentRevision': 'Dokumentversjon',
        'documentLink': 'Dokumentlenke',
        'aiSession': 'Assistentøkt',
        'aiMessage': 'Assistentmelding',
        'aiProposal': 'Assistentforslag',
        'sketch': 'Skisse',
        'other': 'Element',
      },
    );
    return '$_temp0';
  }

  @override
  String syRecordOf(Object kind, Object title) {
    return '$kind: $title';
  }

  @override
  String get syTurnOnTitle => 'Slå på synkronisering';

  @override
  String get syChecking => 'Sjekker kontoen din…';

  @override
  String get syTryAgain => 'Prøv igjen';

  @override
  String get syProtectTitle => 'Hvordan vil du beskytte dataene dine?';

  @override
  String get syProtectBody =>
      'Dataene dine krypteres på denne enheten før de sendes. For å åpne dem på en annen enhet trenger du ett av disse. Hvis du mister det, kan den synkroniserte kopien ikke åpnes, heller ikke av oss.';

  @override
  String get syUseRecoveryKey => 'Gjenopprettingsnøkkel (anbefalt)';

  @override
  String get syUseRecoveryKeyHint =>
      '24 ord, laget for deg. Skriv dem ned eller lagre dem.';

  @override
  String get syUsePassphrase => 'Passfrase';

  @override
  String get syUsePassphraseHint =>
      'En lang frase du velger selv, minst 12 tegn.';

  @override
  String get syYourRecoveryKey => 'Gjenopprettingsnøkkelen din';

  @override
  String get syRecoveryKeyBody =>
      'Skriv ned disse 24 ordene i rekkefølge, eller lagre dem i en fil, og oppbevar dem trygt. Du trenger dem for å synkronisere en annen enhet.';

  @override
  String get syRecoveryKeyQr => 'QR-kode for gjenopprettingsnøkkelen';

  @override
  String get sySaveToFile => 'Lagre i en fil';

  @override
  String get sySaved => 'Lagret.';

  @override
  String get syRecoveryKeyFileHeader =>
      'LifeFlow-gjenopprettingsnøkkel. Oppbevar den trygt: alle som har den og kontoen din, kan lese de synkroniserte dataene dine.';

  @override
  String get syNext => 'Neste';

  @override
  String get syBack => 'Tilbake';

  @override
  String get syConfirmKeyTitle => 'Bekreft gjenopprettingsnøkkelen';

  @override
  String syConfirmKeyBody(int first, int second) {
    return 'Skriv inn ord $first og $second i gjenopprettingsnøkkelen.';
  }

  @override
  String syWordN(int n) {
    return 'Ord $n';
  }

  @override
  String get syTurnOn => 'Slå på synkronisering';

  @override
  String get syChoosePassphrase => 'Velg en passfrase';

  @override
  String get syPassphrase => 'Passfrase';

  @override
  String get syRepeatPassphrase => 'Gjenta passfrasen';

  @override
  String get syPassphraseHint =>
      'Minst 12 tegn. Noen få urelaterte ord er lette å huske og vanskelige å gjette.';

  @override
  String get syPassphrasesDiffer => 'De to passfrasene er ikke like.';

  @override
  String get syJoinTitle => 'Koble til de synkroniserte dataene';

  @override
  String get syJoinBody =>
      'Denne kontoen synkroniserer allerede fra en annen enhet. Lås opp dataene:';

  @override
  String get syRecoveryKey => 'Gjenopprettingsnøkkel';

  @override
  String get syRecoveryKeyHint => 'De 24 ordene, atskilt med mellomrom';

  @override
  String get syJoinWhat => 'Og dataene som allerede er på denne enheten?';

  @override
  String get syJoinMerge =>
      'Legg dem til i de synkroniserte dataene (anbefalt)';

  @override
  String get syJoinMergeHint =>
      'Begge beholdes: dataene på denne enheten og dataene på kontoen.';

  @override
  String get syJoinReplace => 'Bruk bare de synkroniserte dataene';

  @override
  String get syJoinReplaceHint =>
      'Dataene på denne enheten lagres først i en fil og erstattes deretter. Dette kan angres.';

  @override
  String get syJoin => 'Koble til';

  @override
  String get syTurnedOn => 'Synkronisering er på.';

  @override
  String get syJoined => 'Denne enheten synkroniserer nå med kontoen din.';

  @override
  String get syExportSaved =>
      'Tidligere data på denne enheten ble lagret i en fil.';

  @override
  String get syExportNotSaved =>
      'Tidligere data på denne enheten ble ikke lagret i en fil. Du kan fortsatt angre tilkoblingen.';

  @override
  String syProblem(String problem) {
    String _temp0 = intl.Intl.selectLogic(
      problem,
      {
        'offline':
            'Får ikke kontakt med serveren. Sjekk tilkoblingen og prøv igjen.',
        'signedOut': 'Du er logget ut. Logg inn igjen under Profiler.',
        'notYours': 'Denne kontoen kan ikke synkronisere denne profilen.',
        'recoveryKeyNotConfirmed':
            'Ordene stemmer ikke. Sjekk ordene på disse plassene.',
        'recoveryKeyInvalid': 'Dette er ikke en gyldig gjenopprettingsnøkkel.',
        'wrongRecoveryKey':
            'Denne gjenopprettingsnøkkelen åpner ikke dataene på kontoen.',
        'wrongPassphrase': 'Denne passfrasen åpner ikke dataene på kontoen.',
        'passphraseTooShort': 'Bruk minst 12 tegn.',
        'passphraseTooCommon': 'Passfrasen er for vanlig. Velg en annen.',
        'alreadyOn': 'Synkronisering er allerede på.',
        'notOn': 'Synkronisering er av.',
        'nothingToUndo': 'Det er ingenting å angre.',
        'reviewGone':
            'Dette er allerede lukket, eller elementet finnes ikke lenger.',
        'other': 'Noe gikk galt. Prøv igjen.',
      },
    );
    return '$_temp0';
  }

  @override
  String get spSpaces => 'Områder';

  @override
  String get spPersonal => 'Personlig';

  @override
  String get spNewSpace => 'Nytt område…';

  @override
  String get spJoinSpace => 'Bli med med en kode…';

  @override
  String spChooseSpace(String name) {
    return 'Områder: $name';
  }

  @override
  String get spUnnamed => 'Et delt område';

  @override
  String spRole(String role) {
    String _temp0 = intl.Intl.selectLogic(
      role,
      {
        'owner': 'Eier',
        'editor': 'Redaktør',
        'viewer': 'Leser',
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
  String get spViewOnly => 'Kun visning';

  @override
  String get spLeftCopy =>
      'En skrivebeskyttet kopi: du er ikke lenger med i dette området';

  @override
  String get spLeftExport =>
      'Du er ikke lenger med i dette området. Eksporter en kopi, og fjern det deretter.';

  @override
  String spBarLabel(String name, String details) {
    return '$name, $details. Områdedetaljer';
  }

  @override
  String get spSpaceName => 'Navn på området';

  @override
  String get spCreate => 'Opprett';

  @override
  String get spCreated => 'Området er klart. Inviter noen fra detaljene.';

  @override
  String get spJoinTitle => 'Bli med i et område';

  @override
  String get spJoinHint => 'Koden eller lifeflow://join/-lenken du har fått';

  @override
  String get spJoinNameHint => 'Slik vil de andre i området kjenne deg';

  @override
  String get spJoinNameNeeded =>
      'Skriv inn navnet ditt: de andre i området kjenner deg på det.';

  @override
  String get spLook => 'Se på';

  @override
  String spInvitedAs(String role) {
    return 'Du er invitert som $role.';
  }

  @override
  String get spJoinApproveNote =>
      'Eieren slipper deg inn etter at du har spurt. Til da ser du ingenting av området.';

  @override
  String get spJoinAtOnceNote => 'Du er med så snart du blir med.';

  @override
  String get spRulesTitle => 'Områdets regler';

  @override
  String spLeaveRuleText(String rule) {
    String _temp0 = intl.Intl.selectLogic(
      rule,
      {
        'disappear':
            'Hvis du forlater området eller fjernes, forsvinner det fra enhetene dine.',
        'disappearWithExport':
            'Hvis du forlater området eller fjernes, kan du eksportere en kopi først. Deretter forsvinner det fra enhetene dine.',
        'keepReadOnly':
            'Hvis du forlater området eller fjernes, beholder du en skrivebeskyttet kopi av innholdet.',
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
        'ownerOnly': 'Bare eieren kan eksportere området.',
        'everyMember': 'Alle medlemmer kan eksportere området.',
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
        'approve': 'Eieren godkjenner hvem som blir med.',
        'joinAtOnce': 'Folk blir med med en gang med en kode.',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String get spCannotEnforce =>
      'LifeFlow følger disse reglene, men alle i området kan lese alt så lenge de er med, og kan ta skjermbilder eller kopiere det for hånd.';

  @override
  String get spJoin => 'Bli med';

  @override
  String get spAskedToJoin =>
      'Du har bedt om å bli med. Eieren slipper deg inn.';

  @override
  String get spJoined => 'Du er med i området.';

  @override
  String spProblem(String problem) {
    String _temp0 = intl.Intl.selectLogic(
      problem,
      {
        'notSignedIn': 'Logg inn på en konto først (Profiler).',
        'syncOff':
            'Slå på synkronisering først (Innstillinger → Synkronisering): den bærer nøklene til områdene dine.',
        'offline':
            'Får ikke kontakt med serveren. Sjekk tilkoblingen og prøv igjen.',
        'notAllowed': 'Rollen din i dette området tillater ikke det.',
        'noSuchInvitation':
            'Koden er ikke gyldig: den er brukt, kansellert eller utløpt.',
        'alreadyMember': 'Du er allerede med i dette området.',
        'spaceFull': 'Dette området har allerede 10 medlemmer.',
        'tooManySpaces': 'Du er allerede med i 10 områder.',
        'ownerMustHandOver':
            'Gjør noen andre til eier før du forlater området.',
        'changedSinceShown': 'Noe har endret seg siden du så. Se på nytt.',
        'cannotMove': 'Dette kan ikke flyttes.',
        'exportNotAllowed':
            'Områdets eksportregel tillater ikke at du eksporterer det.',
        'other': 'Noe gikk galt. Prøv igjen.',
      },
    );
    return '$_temp0';
  }

  @override
  String get spDetails => 'Områdedetaljer';

  @override
  String get spRename => 'Gi området nytt navn';

  @override
  String get spYourName => 'Navnet ditt i dette området';

  @override
  String get spYourNameHint => 'Vises for de andre medlemmene';

  @override
  String get spMembers => 'Medlemmer';

  @override
  String get spWaiting => 'Ber om å bli med';

  @override
  String get spApprove => 'Slipp inn';

  @override
  String get spTurnDown => 'Avslå';

  @override
  String get spRemove => 'Fjern fra området';

  @override
  String spRemoveConfirm(String name) {
    return 'Fjerne $name? Vedkommende kan ikke lenger åpne området. Det som blir igjen på enhetene, bestemmes av områdets regel for å forlate det.';
  }

  @override
  String spMakeRole(String role) {
    return 'Gjør til $role';
  }

  @override
  String get spHandOver => 'Gjør til eier';

  @override
  String spHandOverConfirm(String name) {
    return 'Gjøre $name til eier? Du blir redaktør.';
  }

  @override
  String spYou(String name) {
    return '$name (du)';
  }

  @override
  String get spSomeone => 'Et medlem';

  @override
  String spMemberActions(String name) {
    return 'Handlinger for $name';
  }

  @override
  String get spInvite => 'Inviter noen';

  @override
  String get spInviteRole => 'Som';

  @override
  String get spInviteKind => 'Hvordan de kommer inn';

  @override
  String get spInviteApprove => 'Jeg godkjenner hvem som blir med';

  @override
  String get spInviteAtOnce => 'Bli med med en gang';

  @override
  String get spInviteAtOnceWarning =>
      'Alle som får denne koden før den er brukt, kan bli med. Send den bare til personen.';

  @override
  String get spInviteMake => 'Lag invitasjonen';

  @override
  String get spInviteReady =>
      'Send dette til personen, med en valgfri meldingstjeneste';

  @override
  String get spInviteCode => 'Kode';

  @override
  String get spInviteLink => 'Lenke';

  @override
  String get spCopy => 'Kopier';

  @override
  String get spCopied => 'Kopiert.';

  @override
  String get spInviteQr => 'QR-kode for invitasjonen';

  @override
  String get spInviteOnce => 'For én person, gyldig i 7 dager.';

  @override
  String get spOpenInvitations => 'Åpne invitasjoner';

  @override
  String spInvitationLine(String role, String kind, String date) {
    return '$role · $kind · til $date';
  }

  @override
  String get spCancelInvitation => 'Kanseller invitasjonen';

  @override
  String get spRules => 'Regler';

  @override
  String get spRuleLeave => 'Når noen forlater området';

  @override
  String spRuleLeaveOption(String rule) {
    String _temp0 = intl.Intl.selectLogic(
      rule,
      {
        'disappear': 'Området forsvinner',
        'disappearWithExport': 'De kan eksportere først',
        'keepReadOnly': 'De beholder en skrivebeskyttet kopi',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String get spRuleExport => 'Hvem kan eksportere';

  @override
  String spRuleExportOption(String rule) {
    String _temp0 = intl.Intl.selectLogic(
      rule,
      {
        'ownerOnly': 'Bare eieren',
        'everyMember': 'Alle medlemmer',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String get spRuleInvite => 'Invitasjoner som standard';

  @override
  String spRulesChanged(String name) {
    return 'Eieren endret reglene for $name.';
  }

  @override
  String get spGotIt => 'Greit';

  @override
  String get spExport => 'Eksporter en kopi';

  @override
  String get spExported => 'Lagret.';

  @override
  String get spLeave => 'Forlat området';

  @override
  String spLeaveConfirm(String name) {
    return 'Forlate $name?';
  }

  @override
  String get spDelete => 'Slett området for alle';

  @override
  String spDeleteConfirm(String name) {
    return 'Slette $name for alle? Ingen kan åpne det lenger.';
  }

  @override
  String get spForget => 'Fjern denne kopien';

  @override
  String get spMoveTo => 'Flytt til et område…';

  @override
  String get spMoveOut => 'Flytt til Personlig…';

  @override
  String get spPickSpace => 'Flytt til hvilket område?';

  @override
  String spMoveTitle(String name) {
    return 'Flytte til $name?';
  }

  @override
  String spMoveBody(String name) {
    return 'Alle i $name vil se:';
  }

  @override
  String get spMoveOutBody =>
      'Det forlater området: for de andre er det som en sletting. Dette flyttes:';

  @override
  String get spMoveNotes => 'Notatene';

  @override
  String get spMoveDates => 'Datoene og gjentakelsene';

  @override
  String spMoveMore(int n) {
    return 'og $n til';
  }

  @override
  String get spMoveStays => 'Påminnelser og oppfølging blir hos deg.';

  @override
  String get spMove => 'Flytt';

  @override
  String get spMoved => 'Flyttet.';

  @override
  String spCannotMove(String reason) {
    return 'Dette kan ikke flyttes: $reason';
  }

  @override
  String get spAssignedTo => 'Tildelt';

  @override
  String get spNobody => 'Ingen';

  @override
  String get spAssignedToMe => 'Tildelt meg';

  @override
  String spChangedBy(String name, String time) {
    return 'Endret av $name, $time';
  }

  @override
  String get spSpaceDetails => 'Detaljer';

  @override
  String get spNoSpaces => 'Områder er ikke tilgjengelige i denne versjonen.';

  @override
  String get spSyncNow => 'Synkroniser nå';

  @override
  String get navDocuments => 'Dokumenter';

  @override
  String get docNew => 'Nytt dokument';

  @override
  String get docNewSub => 'Nytt underdokument';

  @override
  String get docTitleLabel => 'Tittel';

  @override
  String get docUntitled => 'Uten tittel';

  @override
  String get docSearchHint => 'Søk i dokumenter og oppgaver';

  @override
  String get docEmpty =>
      'Ingen dokumenter ennå. Legg til ett med +, og skriv deretter [[ i det for å lenke til et annet.';

  @override
  String get docTrash => 'Papirkurv';

  @override
  String get docTrashEmpty => 'Papirkurven er tom.';

  @override
  String get docLoading => 'Laster dokumenter';

  @override
  String get docCouldNotLoad => 'Kunne ikke laste dokumentene.';

  @override
  String docNoResults(String query) {
    return 'Fant ingenting for «$query».';
  }

  @override
  String get docResultsDocuments => 'Dokumenter';

  @override
  String get docResultsTasks => 'Oppgaver';

  @override
  String get docMoveUnder => 'Flytt under…';

  @override
  String get docPickParent => 'Flytt under';

  @override
  String get docTopLevel => 'Øverst';

  @override
  String get docHistory => 'Historikk';

  @override
  String get docLinkItem => 'Lenk til en oppgave eller et mål…';

  @override
  String get docSaved => 'Lagret';

  @override
  String get docSaving => 'Lagrer…';

  @override
  String get docUnsaved => 'Ikke lagret ennå';

  @override
  String get docViewOnly => 'Kun visning';

  @override
  String get docTitleEdit => 'Rediger tittelen';

  @override
  String get docTitleDone => 'Ferdig med tittelen';

  @override
  String get docStopReading => 'Stopp opplesing';

  @override
  String get docLinksMenu => 'Tilbakelenker og lenkede elementer';

  @override
  String get docInTrash =>
      'Dette dokumentet ligger i papirkurven. Gjenopprett det for å endre det.';

  @override
  String get docUnreadable =>
      'Dette dokumentet kan ikke vises: det er skrevet av en nyere versjon av LifeFlow, eller det er skadet. Historikken kan inneholde en versjon som lar seg åpne.';

  @override
  String get docGone => 'Dette dokumentet finnes ikke lenger.';

  @override
  String get docBacklinks => 'Tilbakelenker';

  @override
  String get docNoBacklinks => 'Ingen dokumentlenker her ennå.';

  @override
  String get docLinked => 'Lenket';

  @override
  String get docNoLinked =>
      'Ikke lenket til en oppgave, en hendelse eller et mål.';

  @override
  String docLinksSummary(int backlinks, int linked) {
    String _temp0 = intl.Intl.pluralLogic(
      backlinks,
      locale: localeName,
      other: '$backlinks tilbakelenker',
      one: '1 tilbakelenke',
      zero: 'Ingen tilbakelenker',
    );
    String _temp1 = intl.Intl.pluralLogic(
      linked,
      locale: localeName,
      other: '$linked lenket',
      one: '1 lenket',
      zero: 'ingenting lenket',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get docUnlink => 'Fjern lenke';

  @override
  String docRevision(int version) {
    return 'Versjon $version';
  }

  @override
  String get docReasonSave => 'Lagret';

  @override
  String get docReasonConflict => 'Beholdt fra en endring på to enheter';

  @override
  String get docReasonRestore => 'En tidligere versjon ble gjenopprettet';

  @override
  String docRevisionMeta(String reason, String when, String who) {
    return '$reason · $when · $who';
  }

  @override
  String get docByYou => 'deg';

  @override
  String docOnDevice(String who, String device) {
    return '$who, på $device';
  }

  @override
  String get docRestoreVersion => 'Gjenopprett denne versjonen';

  @override
  String get docRestored => 'Gjenopprettet som en ny versjon.';

  @override
  String get docVersionUnreadable => 'Denne versjonen kan ikke vises.';

  @override
  String get docLinkPickerTitle => 'Lenk til et dokument';

  @override
  String get docLinkPickerHint => 'Finn et dokument';

  @override
  String docCreateNamed(String title) {
    return 'Opprett «$title»';
  }

  @override
  String docLinkInTrash(String title) {
    return '«$title» ligger i papirkurven. Gjenopprett det for å åpne det.';
  }

  @override
  String get docLinkMissing =>
      'Denne lenken peker til et dokument som ikke finnes.';

  @override
  String docLinkCopied(String url) {
    return 'Kopierte adressen $url';
  }

  @override
  String get docAttach => 'Legg ved en fil';

  @override
  String docFileTooLarge(String size) {
    return 'Denne filen er større enn $size.';
  }

  @override
  String get docFileNotKept => 'Filen kunne ikke beholdes.';

  @override
  String docFileElsewhere(String name, String size) {
    return 'På en annen enhet · $name · $size';
  }

  @override
  String docFileUnreadable(String name) {
    return 'Kan ikke leses · $name';
  }

  @override
  String docFileHere(String name, String size) {
    return '$name · $size';
  }

  @override
  String get docFileSaveCopy => 'Lagre en kopi';

  @override
  String docFileSaved(String name) {
    return 'Lagret en kopi av $name.';
  }

  @override
  String docTrashed(String title) {
    return '«$title» og underdokumentene ligger i papirkurven.';
  }

  @override
  String get docItemDocuments => 'Dokumenter';

  @override
  String get docPickItemTitle => 'Lenk til en oppgave eller et mål';

  @override
  String get docPickItemHint => 'Finn en oppgave';

  @override
  String get docGoalsHeader => 'Mål';

  @override
  String docItemType(String type) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'task': 'Oppgave',
        'event': 'Hendelse',
        'goal': 'Mål',
        'other': 'Element',
      },
    );
    return '$_temp0';
  }

  @override
  String get docItemMissing => 'Finnes ikke lenger';

  @override
  String get docItemTrashed => 'I papirkurven';

  @override
  String get docItemDone => 'Ferdig';

  @override
  String get docItemCancelled => 'Avbrutt';

  @override
  String get docPlaceholder =>
      'Skriv her. Skriv [[ for å lenke til et dokument.';

  @override
  String get docToolParagraph => 'Tekst';

  @override
  String get docToolHeading1 => 'Overskrift 1';

  @override
  String get docToolHeading2 => 'Overskrift 2';

  @override
  String get docToolHeading3 => 'Overskrift 3';

  @override
  String get docToolBullet => 'Punktliste';

  @override
  String get docToolNumbered => 'Nummerert liste';

  @override
  String get docToolTodo => 'Gjøremål';

  @override
  String get docToolQuote => 'Sitat';

  @override
  String get docToolCode => 'Kodeblokk';

  @override
  String get docToolBold => 'Fet';

  @override
  String get docToolItalic => 'Kursiv';

  @override
  String get docToolUnderline => 'Understrek';

  @override
  String get docToolStrike => 'Gjennomstreking';

  @override
  String get docToolInlineCode => 'Kode';

  @override
  String get docToolLink => 'Lenke til et dokument';

  @override
  String get docToolIndent => 'Rykk inn';

  @override
  String get docToolOutdent => 'Rykk ut';

  @override
  String get docToolUndo => 'Angre';

  @override
  String get docToolRedo => 'Gjør om';

  @override
  String get docChangedElsewhere =>
      'Dette dokumentet ble også endret på en annen enhet mens du skrev. Begge versjonene ligger i historikken.';

  @override
  String get docOpenAgain => 'Åpne på nytt';

  @override
  String pdfOpen(String name) {
    return 'Åpne $name';
  }

  @override
  String get pdfFind => 'Søk i PDF-en';

  @override
  String get pdfFindHint => 'Søk';

  @override
  String pdfMatchOf(int index, int count) {
    return '$index av $count';
  }

  @override
  String get pdfNoMatches => 'Ingen treff';

  @override
  String pdfMatchCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count treff',
      one: '1 treff',
    );
    return '$_temp0';
  }

  @override
  String get pdfFinding => 'Søker…';

  @override
  String get pdfPreviousMatch => 'Forrige treff';

  @override
  String get pdfNextMatch => 'Neste treff';

  @override
  String get pdfCloseFind => 'Lukk søk';

  @override
  String get pdfZoomIn => 'Zoom inn';

  @override
  String get pdfZoomOut => 'Zoom ut';

  @override
  String get pdfPreviousPage => 'Forrige side';

  @override
  String get pdfNextPage => 'Neste side';

  @override
  String pdfPageOf(int page, int count) {
    return 'Side $page av $count';
  }

  @override
  String get pdfCopy => 'Kopier den merkede teksten';

  @override
  String get pdfCopied => 'Kopierte den merkede teksten.';

  @override
  String get pdfCopyNotAllowed =>
      'Denne PDF-en tillater ikke kopiering av teksten.';

  @override
  String get pdfPasswordTitle => 'Passord';

  @override
  String pdfPasswordPrompt(String name) {
    return '«$name» er beskyttet med passord.';
  }

  @override
  String get pdfPasswordWrong => 'Passordet er feil. Prøv igjen.';

  @override
  String get pdfPasswordOpen => 'Åpne';

  @override
  String get pdfNeedsPassword => 'Denne PDF-en kan bare åpnes med passordet.';

  @override
  String get pdfCannotOpen =>
      'Denne PDF-en kan ikke åpnes. Den kan være skadet.';

  @override
  String get pdfTryAgain => 'Prøv igjen';

  @override
  String get docResultsFiles => 'I PDF-filer';

  @override
  String docFileHitTitle(String name, int page) {
    return '$name, side $page';
  }

  @override
  String docFileHitIn(String title) {
    return 'I «$title»';
  }

  @override
  String get docReadAloud => 'Les opp';

  @override
  String get ttsPlay => 'Les';

  @override
  String get ttsPause => 'Pause';

  @override
  String get ttsClose => 'Stopp opplesing';

  @override
  String get ttsPrevious => 'Forrige setning';

  @override
  String get ttsNext => 'Neste setning';

  @override
  String ttsSentenceOf(int n, int count) {
    return 'Setning $n av $count';
  }

  @override
  String get ttsSpeed => 'Hastighet';

  @override
  String ttsSpeedValue(String speed) {
    return '$speed×';
  }

  @override
  String get ttsVoice => 'Stemme';

  @override
  String ttsVoiceItem(String name, String locale) {
    return '$name ($locale)';
  }

  @override
  String ttsLanguage(String language) {
    String _temp0 = intl.Intl.selectLogic(
      language,
      {
        'vi': 'vietnamesisk',
        'en': 'engelsk',
        'other': 'dette språket',
      },
    );
    return '$_temp0';
  }

  @override
  String ttsNoVoiceFor(String language) {
    return 'Denne enheten har ingen stemme for $language. Du kan velge en annen stemme.';
  }

  @override
  String get ttsAddVoiceWindows =>
      'Slik legger du til en: Windows-innstillinger → Tid og språk → Tale → Legg til stemmer.';

  @override
  String get ttsAddVoiceAndroid =>
      'Slik legger du til en: Android-innstillinger → Tekst-til-tale, og installer deretter stemmedataene til talemotoren (for eksempel Talekomponenter fra Google).';

  @override
  String get ttsNoVoices => 'Denne enheten har ingen stemmer for opplesing.';

  @override
  String get ttsNothingToRead => 'Dette dokumentet har ingen tekst å lese.';

  @override
  String get ttsCouldNotRead =>
      'Stemmen stoppet: den kunne ikke lese denne setningen.';

  @override
  String get ttsLoading => 'Finner stemmer…';

  @override
  String get aiAssistant => 'Assistent';

  @override
  String get aiPlanMyDay => 'Planlegg dagen min';

  @override
  String get aiFixConflicts => 'Løs konflikter';

  @override
  String get aiPlanThisDay => 'Planlegg denne dagen med assistenten';

  @override
  String get aiAskAssistant => 'Spør assistenten';

  @override
  String aiDayLabel(String date) {
    return 'Dag: $date';
  }

  @override
  String get aiChangeDay => 'Endre dag';

  @override
  String get aiYourNote => 'Noe å legge til? (valgfritt)';

  @override
  String get aiWorking => 'Assistenten jobber…';

  @override
  String get aiStop => 'Stopp';

  @override
  String get aiApprove => 'Godkjenn';

  @override
  String get aiApproveAll => 'Godkjenn alle';

  @override
  String get aiDismiss => 'Avvis';

  @override
  String get aiRegenerate => 'Lag på nytt';

  @override
  String get aiStatusProposed => 'Foreslått';

  @override
  String get aiStatusApplied => 'Brukt';

  @override
  String get aiStatusStale => 'Utdatert: noe har endret seg siden';

  @override
  String get aiStatusFailed => 'Kunne ikke brukes';

  @override
  String get aiStatusDismissed => 'Avvist';

  @override
  String get aiNothingChangesUntil => 'Ingenting endres før du godkjenner det.';

  @override
  String get aiNothingToPlan =>
      'Det finnes ingen åpen oppgave uten tidspunkt å planlegge den dagen.';

  @override
  String get aiNoConflicts => 'Ingen konflikter den dagen.';

  @override
  String get aiNothingPlaced => 'Assistenten la ikke inn noe.';

  @override
  String get aiDeclinedNoEngine =>
      'Sett opp en modell først: Innstillinger → Assistent.';

  @override
  String get aiDeclinedPrivacy =>
      'Ingen modell du har tillatt kan motta disse dataene, så ingenting ble sendt.';

  @override
  String get aiDeclinedSpace =>
      'Assistenten jobber bare i ditt personlige område.';

  @override
  String get aiFailNotReady =>
      'Modellen er ikke klar. Sjekk Innstillinger → Assistent.';

  @override
  String get aiFailUnauthorized => 'Leverandøren avviste nøkkelen.';

  @override
  String get aiFailRateLimited =>
      'Leverandøren ber deg vente litt. Prøv igjen senere.';

  @override
  String get aiFailNetwork => 'Ingen forbindelse til leverandøren.';

  @override
  String get aiFailCap =>
      'Dette ville overskredet den månedlige tokengrensen, så det ble ikke sendt.';

  @override
  String get aiFailRefused => 'Modellen avslo å svare.';

  @override
  String get aiFailMalformed => 'Modellens svar kunne ikke leses. Prøv igjen.';

  @override
  String get aiFailStopped => 'Stoppet.';

  @override
  String aiFailOther(String reason) {
    return 'Noe gikk galt: $reason';
  }

  @override
  String aiUnplaced(String names) {
    return 'Ingen plass den dagen til: $names';
  }

  @override
  String aiViaDevice(String model) {
    return 'På denne enheten · $model';
  }

  @override
  String aiViaCloud(String model) {
    return 'Sky · $model';
  }

  @override
  String get aiConsentTitle => 'Sende til skymodellen?';

  @override
  String get aiConsentBody =>
      'Disse elementene er private. De sendes til skymodellen bare hvis du godtar det, kun for denne forespørselen.';

  @override
  String get aiConsentWaiting => 'Venter på samtykket ditt';

  @override
  String get aiConsentLeftOut => 'Sendes aldri (ikke tillatt)';

  @override
  String get aiConsentSend => 'Send';

  @override
  String get aiConsentWithout => 'Send uten disse';

  @override
  String get aiClassPublic => 'Offentlig';

  @override
  String get aiClassPersonal => 'Personlig';

  @override
  String get aiClassConfidential => 'Privat';

  @override
  String get aiClassRestricted => 'Helse eller hemmelig';

  @override
  String get aiHistory => 'Historikk';

  @override
  String get aiNoHistory => 'Ingen samtaler ennå.';

  @override
  String get navArchive => 'Arkiv';

  @override
  String get navTrash => 'Papirkurv';

  @override
  String get shelfArchive => 'Arkiver';

  @override
  String get shelfInside => 'Vis innholdet';

  @override
  String get shelfUnarchive => 'Fjern fra arkiv';

  @override
  String shelfArchived(String title) {
    return '«$title» arkivert';
  }

  @override
  String shelfUnarchived(String title) {
    return '«$title» er tilbake';
  }

  @override
  String get shelfArchiveEmpty =>
      'Ingenting er arkivert. Arkiver det du er ferdig med: det legges til side, ikke slettes.';

  @override
  String get shelfTrashEmpty => 'Papirkurven er tom.';

  @override
  String get shelfAll => 'Alle';

  @override
  String get shelfTasks => 'Oppgaver';

  @override
  String get shelfLists => 'Lister';

  @override
  String get shelfEvents => 'Hendelser';

  @override
  String get shelfDocuments => 'Dokumenter';

  @override
  String shelfContents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'og $count til',
      one: 'og 1 til',
    );
    return '$_temp0';
  }

  @override
  String shelfIn(String place) {
    return 'i $place';
  }

  @override
  String shelfWhenArchived(String date) {
    return 'Arkivert $date';
  }

  @override
  String shelfWhenTrashed(String date) {
    return 'Flyttet til papirkurven $date';
  }

  @override
  String get shelfMoveToTrash => 'Flytt til papirkurven';

  @override
  String get shelfRestore => 'Gjenopprett';

  @override
  String shelfRestored(String title) {
    return '«$title» gjenopprettet';
  }

  @override
  String get shelfDeleteForever => 'Slett for godt';

  @override
  String get shelfDeleteTitle => 'Slette for godt?';

  @override
  String shelfDeleteBody(String title) {
    return '«$title» og det som hører til, slettes for godt, på denne enheten og på de andre. Dette kan ikke angres.';
  }

  @override
  String get shelfDeletedForever => 'Slettet for godt';

  @override
  String get shelfEmptyTrash => 'Tøm papirkurven';

  @override
  String shelfEmptyTrashBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementer',
      one: '1 element',
    );
    return '$_temp0 i papirkurven slettes for godt, på denne enheten og på de andre. Dette kan ikke angres.';
  }

  @override
  String shelfTrashEmptied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementer slettet for godt',
      one: '1 element slettet for godt',
    );
    return '$_temp0';
  }

  @override
  String get shelfKeepFor => 'Behold elementer i papirkurven i';

  @override
  String get shelfKeepHelp => 'Etter det slettes de for godt.';

  @override
  String shelfDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dager',
      one: '1 dag',
    );
    return '$_temp0';
  }

  @override
  String get shelfNever => 'Til jeg tømmer papirkurven';

  @override
  String get shelfShowScheduled =>
      'Vis arkiverte elementer i Kalender og Tidslinje';

  @override
  String get shelfShowScheduledHelp =>
      'Arkiverte oppgaver og hendelser som er planlagt, beholder plassen sin der. Av: de skjules.';

  @override
  String get navAssistant => 'Assistent';

  @override
  String get aiChatHint =>
      'Spør om planene og dokumentene dine, eller be om en endring';

  @override
  String get aiChatSend => 'Send';

  @override
  String get aiNewChat => 'Ny samtale';

  @override
  String get aiChatIntro =>
      'Spør om oppgavene, hendelsene og dokumentene dine i alle områdene. Assistenten kan også foreslå endringer i oppgavene i ditt personlige område. Ingenting endres før du godkjenner det.';

  @override
  String get aiNotAvailable =>
      'Assistenten er ikke tilgjengelig i denne versjonen av appen.';

  @override
  String get aiSettingsMenu => 'Assistentinnstillinger';

  @override
  String get aiYou => 'Du';

  @override
  String get aiDeleteSession => 'Slett samtalen';

  @override
  String get aiSessionDeleted => 'Samtalen ble flyttet til papirkurven';

  @override
  String get aiAskTitle => 'Spør om dette dokumentet';

  @override
  String get aiAskHint => 'Spørsmålet ditt';

  @override
  String get aiAsk => 'Spør';

  @override
  String get aiSettingsHint =>
      'Modeller på denne enheten, en skymodell, timene i en plan';

  @override
  String get aiLocalModels => 'Modeller på denne enheten';

  @override
  String get aiRecommended => 'Anbefalt';

  @override
  String get aiSlowHere => 'Treg på denne enheten: ikke anbefalt';

  @override
  String aiModelFacts(String size, String license, String memory) {
    return '$size · $license · omtrent $memory GB minne';
  }

  @override
  String get aiDownload => 'Last ned';

  @override
  String aiDownloading(int percent) {
    return 'Laster ned… $percent %';
  }

  @override
  String get aiUse => 'Bruk';

  @override
  String get aiInUse => 'I bruk';

  @override
  String get aiDelete => 'Slett';

  @override
  String get aiOwnFile => 'Din egen fil';

  @override
  String get aiUseModelFile => 'Bruk en modellfil (GGUF)';

  @override
  String get aiModelFilePath => 'Sti til GGUF-filen';

  @override
  String get aiSlowWarningTitle => 'Lokale modeller er trege på telefoner';

  @override
  String get aiSlowWarningBody =>
      'På en telefon bruker selv den minste modellen omtrent 2 minutter på å laste og opptil flere minutter per svar. En skymodell med din egen nøkkel fungerer bedre her. Laste ned likevel?';

  @override
  String get aiDownloadAnyway => 'Last ned likevel';

  @override
  String aiDownloadBody(String size) {
    return 'Dette laster ned $size. Bruk Wi-Fi hvis du kan.';
  }

  @override
  String get aiPreferred => 'Prøv først';

  @override
  String get aiEngineDevice => 'Modellen på denne enheten';

  @override
  String get aiEngineCloud => 'Skymodellen';

  @override
  String get aiCloud => 'Skymodell';

  @override
  String get aiCloudOn => 'Bruk en skymodell';

  @override
  String get aiCloudOnHint =>
      'Av som standard. Private elementer sendes bare med ditt samtykke, helsedata aldri.';

  @override
  String get aiProvider => 'Leverandør';

  @override
  String get aiAddress => 'Adresse (https://…)';

  @override
  String get aiKey => 'API-nøkkel';

  @override
  String get aiKeySaved => 'En nøkkel er lagret for denne leverandøren';

  @override
  String get aiNoKey => 'Ingen nøkkel lagret for denne leverandøren';

  @override
  String get aiSaveKey => 'Lagre nøkkelen';

  @override
  String get aiForgetKey => 'Glem nøkkelen';

  @override
  String get aiModel => 'Modell';

  @override
  String get aiLoadModels => 'Last inn modellene';

  @override
  String get aiCap => 'Månedlig tokengrense (tom: ingen)';

  @override
  String aiUsed(int count) {
    return '$count tokens brukt denne måneden';
  }

  @override
  String get aiHours => 'Timer i en dagsplan';

  @override
  String get aiFrom => 'Fra';

  @override
  String get aiTo => 'Til';

  @override
  String get aiLanguage => 'Språk for planer';

  @override
  String get aiLangVi => 'Tiếng Việt';

  @override
  String get aiLangEn => 'English';

  @override
  String get aiSaved => 'Lagret';

  @override
  String aiModelsFailed(String reason) {
    return 'Modellene kunne ikke lastes inn: $reason';
  }

  @override
  String aiDownloadFailed(String reason) {
    return 'Nedlastingen mislyktes: $reason';
  }

  @override
  String get aiNotGguf => 'Dette er ikke en GGUF-modellfil.';

  @override
  String get extraOtherTimes => 'Andre tidspunkter';

  @override
  String get extraNone => 'Ingen andre tidspunkter';

  @override
  String get extraAdd => 'Legg til et annet tidspunkt…';

  @override
  String extraAddTitle(String title) {
    return 'Et annet tidspunkt for $title';
  }

  @override
  String extraChangeTitle(String title) {
    return 'Endre dette tidspunktet for $title';
  }

  @override
  String get extraChange => 'Endre dette tidspunktet…';

  @override
  String get extraEditRepeat => 'Rediger denne gjentakelsen…';

  @override
  String get extraRemove => 'Fjern dette tidspunktet';

  @override
  String get extraRemoveAll => 'Fjern alle disse tidspunktene';

  @override
  String extraRemoveTooltip(String what) {
    return 'Fjern $what';
  }

  @override
  String get extraAnother => 'Et annet tidspunkt';

  @override
  String get extraMove => 'Flytt dette tidspunktet…';

  @override
  String get extraUndoChange => 'Angre endringen av dette tidspunktet';

  @override
  String aiTerms(String provider) {
    return 'Slik bruker $provider dataene dine (vilkår)';
  }

  @override
  String get aiTermsCopied => 'Lenken er kopiert: åpne den i nettleseren';

  @override
  String get calScheduleEvent => 'Planlegg en hendelse her…';

  @override
  String get calPickEvent => 'Hvilken hendelse skal planlegges?';

  @override
  String get calFilterTitle => 'Filtrer etter tittel';

  @override
  String get calNoTasks => 'Det finnes ingen oppgaver ennå.';

  @override
  String get calNoEvents =>
      'Det finnes ingen hendelse å planlegge. En avlyst hendelse må gjenopprettes først.';

  @override
  String get calNoMatch => 'Ingenting passer.';

  @override
  String spSpaceNow(String name) {
    return 'Område: $name';
  }

  @override
  String get spCollapse => 'Skjul områdene';

  @override
  String get docToolColor => 'Tekstfarge';

  @override
  String get docToolHighlight => 'Markering';

  @override
  String get docColorNone => 'Ingen farge';

  @override
  String get docHighlightNone => 'Ingen markering';

  @override
  String get colRed => 'Rød';

  @override
  String get colOrange => 'Oransje';

  @override
  String get colGreen => 'Grønn';

  @override
  String get colBlue => 'Blå';

  @override
  String get colPurple => 'Lilla';

  @override
  String get colGrey => 'Grå';

  @override
  String get colYellow => 'Gul';

  @override
  String get colPink => 'Rosa';

  @override
  String get docKeepReading => 'Les videre';

  @override
  String get docAdd => 'Legg til';

  @override
  String get language => 'Språk';

  @override
  String get languageSystem => 'Systemspråk';

  @override
  String get languageSystemHint =>
      'Bruker språket på denne enheten hvis LifeFlow har det, ellers engelsk.';

  @override
  String get languageChoose => 'Velg et språk';

  @override
  String get languageNote =>
      'Noen deler av appen er ikke oversatt ennå og forblir på engelsk.';

  @override
  String get docViewAs => 'Vis som';

  @override
  String get docViewList => 'Liste';

  @override
  String get docViewGrid => 'Rutenett';

  @override
  String docSubCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count underdokumenter',
      one: '1 underdokument',
    );
    return '$_temp0';
  }

  @override
  String get docGridUp => 'Ett nivå opp';

  @override
  String get docGridFolderEmpty => 'Det er ingen underdokumenter her.';

  @override
  String docCardLabel(String title, String date) {
    return '$title, $date';
  }

  @override
  String get docAddPdf => 'Legg til en PDF';

  @override
  String get docAddPdfHint => 'Et dokument med filen i';

  @override
  String docNotPdf(String name) {
    return '$name er ikke en PDF-fil.';
  }

  @override
  String get docPdfNotAttached =>
      'Dokumentet ble opprettet, men PDF-en kunne ikke legges inn i det.';

  @override
  String get docOpenLinked => 'Åpne';

  @override
  String get docPreviewEmpty => 'Dette dokumentet er tomt.';

  @override
  String get docPreviewMore => 'Dokumentet fortsetter.';

  @override
  String get docPreviewOpenHint =>
      'Åpne det for å lese alt, eller fortsett å lese her.';

  @override
  String get spExpand => 'Vis områdene';

  @override
  String get calDoneReopens => 'Ferdig · planlegging åpner den igjen';

  @override
  String get calCancelledEvent => 'Avlyst · gjenopprett den først';
}
