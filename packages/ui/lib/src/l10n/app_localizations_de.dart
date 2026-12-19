// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get profiles => 'Profile';

  @override
  String get couldNotLoadProfiles => 'Profile konnten nicht geladen werden.';

  @override
  String get profilesOnThisDevice => 'Profile auf diesem Gerät';

  @override
  String get active => 'Aktiv';

  @override
  String get signInToOpen => 'Zum Öffnen anmelden';

  @override
  String get switchLabel => 'Wechseln';

  @override
  String deleteValue(Object value) {
    return '„$value“ löschen?';
  }

  @override
  String get cancel => 'Abbrechen';

  @override
  String get deleteProfile => 'Profil löschen';

  @override
  String get loadingProfiles => 'Profile werden geladen';

  @override
  String deleteValue2(Object value) {
    return '$value löschen';
  }

  @override
  String get appearance => 'Darstellung';

  @override
  String get system => 'System';

  @override
  String get light => 'Hell';

  @override
  String get dark => 'Dunkel';

  @override
  String get settings => 'Einstellungen';

  @override
  String get tasks => 'Aufgaben';

  @override
  String get movingATaskWithSubtasksTo =>
      'Aufgabe mit Unteraufgaben in den Papierkorb verschieben';

  @override
  String get keptSubtasksMoveUpOneLevel =>
      'Behaltene Unteraufgaben rücken eine Ebene nach oben.';

  @override
  String get thisSettingCouldNotBeLoaded =>
      'Diese Einstellung konnte nicht geladen werden.';

  @override
  String get askEveryTime => 'Jedes Mal fragen';

  @override
  String get moveTheSubtasksToTheTrash =>
      'Unteraufgaben ebenfalls in den Papierkorb verschieben';

  @override
  String get keepTheSubtasks => 'Unteraufgaben behalten';

  @override
  String get about => 'Über';

  @override
  String get openSourceLicenses => 'Open-Source-Lizenzen';

  @override
  String get theLicensesOfTheSoftwareLifeflow =>
      'Die Lizenzen der Software, mit der LifeFlow erstellt ist.';

  @override
  String get calendar => 'Kalender';

  @override
  String get theseSettingsCouldNotBeLoaded =>
      'Diese Einstellungen konnten nicht geladen werden.';

  @override
  String get weekStartsOn => 'Woche beginnt am';

  @override
  String get monday => 'Montag';

  @override
  String get sunday => 'Sonntag';

  @override
  String get newMonthlyRepeatsInAMonth =>
      'Neue monatliche Wiederholungen in einem Monat ohne diesen Tag';

  @override
  String get forExampleThe31stInApril =>
      'Zum Beispiel der 31. im April. Bestehende Wiederholungen behalten ihre Wahl.';

  @override
  String get skipThatMonth => 'Diesen Monat überspringen';

  @override
  String get useTheLastDayOfThe => 'Letzten Tag des Monats verwenden';

  @override
  String get mostItemsInOneView => 'Meiste Einträge in einer Ansicht';

  @override
  String settingMaxOccurrences(Object maxOccurrences) {
    return '$maxOccurrences';
  }

  @override
  String get longestRangeInDays => 'Längster Zeitraum in Tagen';

  @override
  String settingMaxWindowDays(Object maxWindowDays) {
    return '$maxWindowDays';
  }

  @override
  String get reminders => 'Erinnerungen';

  @override
  String get theReminderStatusCouldNotBe =>
      'Der Erinnerungsstatus konnte nicht gelesen werden.';

  @override
  String get thisDeviceDoesNotShowReminders =>
      'Dieses Gerät zeigt keine Erinnerungen an.';

  @override
  String get notificationsAreOffForLifeflow =>
      'Benachrichtigungen für LifeFlow sind aus';

  @override
  String get turnLifeflowOnInYourSystem =>
      'LifeFlow in den Benachrichtigungseinstellungen des Systems aktivieren, um Erinnerungen zu sehen.';

  @override
  String get remindersWillNotShowUntilYou =>
      'Erinnerungen werden erst angezeigt, wenn sie erlaubt sind.';

  @override
  String get allow => 'Erlauben';

  @override
  String get remindersAreOn => 'Erinnerungen sind an';

  @override
  String get remindersMayArriveAFewMinutes =>
      'Erinnerungen kommen eventuell einige Minuten zu spät';

  @override
  String get allowExactRemindersToGetThem =>
      'Genaue Erinnerungen erlauben, damit sie minutengenau erscheinen.';

  @override
  String get save => 'Speichern';

  @override
  String fromMinToMax(Object min, Object max) {
    return 'Von $min bis $max';
  }

  @override
  String get account => 'Konto';

  @override
  String get signOut => 'Abmelden';

  @override
  String get signIn => 'Anmelden';

  @override
  String get signInIsNotConfiguredIn =>
      'Die Anmeldung ist in dieser Version nicht eingerichtet.';

  @override
  String get signOut2 => 'Abmelden?';

  @override
  String get moveYourDataToThisAccount => 'Daten in dieses Konto verschieben?';

  @override
  String get newSpace => 'Neuer Space';

  @override
  String get moveMyData => 'Meine Daten verschieben';

  @override
  String get orUseEmail => 'oder E-Mail verwenden';

  @override
  String get signingIn => 'Anmeldung läuft';

  @override
  String get email => 'E-Mail';

  @override
  String get password => 'Passwort';

  @override
  String get yourData => 'Ihre Daten';

  @override
  String get exportThisProfile => 'Dieses Profil exportieren';

  @override
  String get restoreFromAFile => 'Aus Datei wiederherstellen';

  @override
  String get undoLastRestore => 'Letzte Wiederherstellung rückgängig machen';

  @override
  String get exportThisProfile2 => 'Dieses Profil exportieren?';

  @override
  String get exportLabel => 'Exportieren';

  @override
  String get thisFileDiffersFromThisProfile =>
      'Diese Datei unterscheidet sich von diesem Profil';

  @override
  String restoreOnlyInFile(Object onlyInFile) {
    return 'Nur in der Datei: $onlyInFile';
  }

  @override
  String restoreOnlyOnDevice(Object onlyOnDevice) {
    return 'Nur auf diesem Gerät: $onlyOnDevice';
  }

  @override
  String get overwriteEverything => 'Alles überschreiben';

  @override
  String get merge => 'Zusammenführen';

  @override
  String get useTheNewerVersion => 'Neuere Version verwenden';

  @override
  String get addWhatIsOnlyInThe => 'Hinzufügen, was nur in der Datei ist';

  @override
  String get someSubtasksWouldNotFit =>
      'Einige Unteraufgaben würden nicht passen';

  @override
  String get keepThisDeviceSParents =>
      'Übergeordnete Aufgaben dieses Geräts behalten';

  @override
  String get ok => 'OK';

  @override
  String get aFocusSessionIsRunning => 'Eine Fokussitzung läuft';

  @override
  String get endItFirstOnlyOneSession =>
      'Zuerst beenden: Es kann nur eine Sitzung gleichzeitig laufen.';

  @override
  String get openIt => 'Öffnen';

  @override
  String get endTheSession => 'Sitzung beenden?';

  @override
  String get keepGoing => 'Weitermachen';

  @override
  String get pomodoro => 'Pomodoro';

  @override
  String get stopwatch => 'Stoppuhr';

  @override
  String get countsUpUntilYouEndIt =>
      'Zählt hoch, bis die Sitzung beendet wird.';

  @override
  String get start => 'Starten';

  @override
  String get focus => 'Fokus';

  @override
  String get timeIsUp => 'Zeit ist um';

  @override
  String get paused => 'Pausiert';

  @override
  String focusedValue(Object value) {
    return 'Fokus: $value';
  }

  @override
  String get end => 'Beenden';

  @override
  String get cancelTheSession => 'Sitzung abbrechen?';

  @override
  String get nothingIsRecorded => 'Es wird nichts aufgezeichnet.';

  @override
  String get keepIt => 'Behalten';

  @override
  String get cancelIt => 'Abbrechen';

  @override
  String get cancelSession => 'Sitzung abbrechen';

  @override
  String get yourStopwatchIsStillRunning => 'Die Stoppuhr läuft noch';

  @override
  String get endNow => 'Jetzt beenden';

  @override
  String get resume => 'Fortsetzen';

  @override
  String get yourPomodoroEndedWhileLifeflowWas =>
      'Das Pomodoro ist beendet worden, während LifeFlow geschlossen war';

  @override
  String get discard => 'Verwerfen';

  @override
  String get countUntilNow => 'Bis jetzt zählen';

  @override
  String get countUntilItEnded => 'Bis zum Ende zählen';

  @override
  String get aFocusSessionCouldNotBe =>
      'Eine Fokussitzung konnte nicht wiederhergestellt werden';

  @override
  String get minutes => 'Minuten';

  @override
  String get close => 'Schließen';

  @override
  String get endFocus => 'Fokus beenden';

  @override
  String get changeAClosedPeriod => 'Abgeschlossenen Zeitraum ändern?';

  @override
  String get changeIt => 'Ändern';

  @override
  String habitPageTitle(Object taskTitle) {
    return 'Habit und Ziel: $taskTitle';
  }

  @override
  String get couldNotLoadThisTask =>
      'Diese Aufgabe konnte nicht geladen werden.';

  @override
  String get thisTaskNoLongerExists => 'Diese Aufgabe existiert nicht mehr.';

  @override
  String get trackAsAHabit => 'Als Habit verfolgen';

  @override
  String get eachPeriodIsSavedAsDone =>
      'Jeder Zeitraum wird als erledigt oder verpasst gespeichert (mit Ziel: als erreicht).';

  @override
  String get habitsUsuallyRepeat => 'Habits wiederholen sich meist';

  @override
  String get withoutARepeatThisHabitHas =>
      'Ohne Wiederholung hat dieses Habit einen Zeitraum.';

  @override
  String get everyDay => 'Jeden Tag';

  @override
  String get addATargetToMeasureProgress =>
      'Ein Ziel hinzufügen, um den Fortschritt zu messen.';

  @override
  String get iTickIt => 'Ich hake es ab';

  @override
  String get fromMeasurements => 'Aus Messwerten';

  @override
  String get add => 'Hinzufügen';

  @override
  String get noRunningPeriod => 'Kein laufender Zeitraum';

  @override
  String get addAPastValue => 'Vergangenen Wert hinzufügen';

  @override
  String get noEndedPeriodsYet => 'Noch keine beendeten Zeiträume.';

  @override
  String get noMeasurementsYet => 'Noch keine Messwerte.';

  @override
  String get correct => 'Korrigieren…';

  @override
  String get withdraw => 'Zurückziehen';

  @override
  String get theDayItCountsFor => 'Der Tag, für den es zählt';

  @override
  String get target => 'Ziel';

  @override
  String get loading => 'Wird geladen';

  @override
  String get removeTarget => 'Ziel entfernen';

  @override
  String get currentStreak => 'Aktuelle Serie';

  @override
  String get last30Days => 'Letzte 30 Tage';

  @override
  String get allTime => 'Gesamt';

  @override
  String labelValue(Object label, Object value) {
    return '$label: $value';
  }

  @override
  String measurementActions(Object value, Object value2) {
    return 'Aktionen für den Wert $value von $value2';
  }

  @override
  String get correctTheValue => 'Wert korrigieren';

  @override
  String get value2 => 'Wert';

  @override
  String get noteOptional => 'Notiz (optional)';

  @override
  String get typeLabel => 'Typ';

  @override
  String get unit => 'Einheit';

  @override
  String get eachPeriodCountsThe => 'Jeder Zeitraum zählt';

  @override
  String get goals => 'Ziele';

  @override
  String get archived => 'Archiviert';

  @override
  String get trash => 'Papierkorb';

  @override
  String get couldNotLoadTheGoals => 'Ziele konnten nicht geladen werden.';

  @override
  String get restore => 'Wiederherstellen';

  @override
  String get edit => 'Bearbeiten…';

  @override
  String get markAsDone => 'Als erledigt markieren';

  @override
  String get markAsActive => 'Als aktiv markieren';

  @override
  String get archive => 'Archivieren';

  @override
  String get unarchive => 'Aus Archiv holen';

  @override
  String get moveToTrash => 'In den Papierkorb';

  @override
  String get thisGoalIsInTheTrash =>
      'Dieses Ziel ist im Papierkorb oder existiert nicht mehr.';

  @override
  String get archivedUnarchiveItToChangeIt =>
      'Archiviert: Zum Ändern aus dem Archiv holen.';

  @override
  String get withMilestonesProgressCountsTheMilestones =>
      'Mit Meilensteinen zählt der Fortschritt die abgehakten Meilensteine.';

  @override
  String get noMilestonesWithoutThemProgressComes =>
      'Keine Meilensteine. Ohne sie ergibt sich der Fortschritt aus den verknüpften Aufgaben und Habits.';

  @override
  String dueValue(Object value) {
    return 'Fällig $value';
  }

  @override
  String get remove => 'Entfernen';

  @override
  String get addMilestone => 'Meilenstein hinzufügen';

  @override
  String get nothingLinkedYet => 'Noch nichts verknüpft.';

  @override
  String get linkATaskOrHabit => 'Aufgabe oder Habit verknüpfen';

  @override
  String get linkAnEvent => 'Termin verknüpfen';

  @override
  String goalsForTitle(Object title) {
    return 'Ziele für $title';
  }

  @override
  String get noGoalsYetAddOneIn =>
      'Noch keine Ziele. Eines im Tab „Ziele“ hinzufügen.';

  @override
  String twoPartsDot(Object value, Object value2) {
    return '$value · $value2';
  }

  @override
  String get goal => 'Ziel';

  @override
  String get project => 'Projekt';

  @override
  String get newGoalOrProject => 'Neues Ziel oder Projekt';

  @override
  String get loadingGoals => 'Ziele werden geladen';

  @override
  String progressValue(Object value) {
    return 'Fortschritt: $value';
  }

  @override
  String actionsForTitle(Object title) {
    return 'Aktionen für $title';
  }

  @override
  String actionsForTheMilestoneTitle(Object title) {
    return 'Aktionen für den Meilenstein $title';
  }

  @override
  String clearLabel(Object label) {
    return '$label leeren';
  }

  @override
  String get title => 'Titel';

  @override
  String get descriptionOptional => 'Beschreibung (optional)';

  @override
  String get targetDate => 'Zieldatum';

  @override
  String get due => 'Fällig';

  @override
  String goalTrashedKeepsItems(Object title) {
    return '„$title“ wurde in den Papierkorb verschoben. Zugehörige Aufgaben und Termine bleiben erhalten.';
  }

  @override
  String eventSavedRemindersFailed(Object value) {
    return 'Termin gespeichert, die Erinnerungen jedoch nicht: $value';
  }

  @override
  String get eventMovedToTheTrash => 'Termin in den Papierkorb verschoben.';

  @override
  String get allDayAllDayEventsNever =>
      'Ganztägig. Ganztägige Termine gelten nie als überschneidend.';

  @override
  String get noCalendar => 'Kein Kalender';

  @override
  String get undo => 'Rückgängig';

  @override
  String get locationOptional => 'Ort (optional)';

  @override
  String schedulePageTitle(Object taskTitle) {
    return 'Zeitplan: $taskTitle';
  }

  @override
  String get removeSchedule => 'Zeitplan entfernen';

  @override
  String get calendars => 'Kalender';

  @override
  String get couldNotLoadTheCalendars =>
      'Kalender konnten nicht geladen werden.';

  @override
  String get noCalendarsYetEventsCanAlso =>
      'Noch keine Kalender. Termine können auch ohne Kalender sein.';

  @override
  String moveNameToTheTrash(Object name) {
    return '„$name“ in den Papierkorb verschieben?';
  }

  @override
  String get itsEventsStayWithoutACalendar =>
      'Die Termine bleiben ohne Kalender erhalten.';

  @override
  String get newCalendar => 'Neuer Kalender';

  @override
  String editName(Object name) {
    return '$name bearbeiten';
  }

  @override
  String get editCalendar => 'Kalender bearbeiten';

  @override
  String moveNameToTheTrash2(Object name) {
    return '$name in den Papierkorb verschieben';
  }

  @override
  String get name => 'Name';

  @override
  String get timeZone => 'Zeitzone';

  @override
  String get repeat => 'Wiederholen';

  @override
  String get every => 'Alle';

  @override
  String get withNoDayChosenItRepeats =>
      'Ist kein Tag gewählt, wiederholt es sich am Wochentag des Beginns.';

  @override
  String get lastDate => 'Letztes Datum';

  @override
  String get thisDevice => 'Dieses Gerät';

  @override
  String get custom => 'Benutzerdefiniert…';

  @override
  String get atADateAndTime => 'Zu Datum und Uhrzeit…';

  @override
  String get addReminder => 'Erinnerung hinzufügen';

  @override
  String get setADateToBeReminded =>
      'Ein Datum festlegen, um davor erinnert zu werden.';

  @override
  String get remindBefore => 'Erinnern vor';

  @override
  String labelTime(Object label) {
    return 'Zeit $label';
  }

  @override
  String removeLabelTime(Object label) {
    return 'Zeit $label entfernen';
  }

  @override
  String removeLabel(Object label) {
    return '$label entfernen';
  }

  @override
  String get number => 'Anzahl';

  @override
  String get times => 'Zeiten';

  @override
  String get search => 'Suche';

  @override
  String get remindAt => 'Erinnern um';

  @override
  String get openNavigationMenu => 'Navigationsmenü öffnen';

  @override
  String storageWarningMessage(Object message) {
    return 'Speicherwarnung. $message';
  }

  @override
  String restoreInBothDifferent(Object differing, Object newerInFile) {
    return 'In beiden, aber unterschiedlich: $differing (neuer in der Datei: $newerInFile)';
  }

  @override
  String get restoreOverwriteHint =>
      'Dieses Profil entspricht danach genau der Datei. Einträge, die nur auf diesem Gerät sind, kommen in den Papierkorb.';

  @override
  String get restoreMergeHint =>
      'Die Daten dieses Geräts bleiben erhalten, und aus der Datei wird übernommen, was unten gewählt ist.';

  @override
  String get restoreNewerHint =>
      'Bei Einträgen in beiden bleibt der zuletzt geänderte erhalten.';

  @override
  String get restoreUndoHint =>
      'Die aktuellen Daten bleiben erhalten, sodass die Wiederherstellung danach rückgängig gemacht werden kann.';

  @override
  String focusEndQuestion(Object duration) {
    return 'Fokus für $duration. Beim Speichern wird die gearbeitete Zeit erfasst; die Aufgabe wird nicht abgeschlossen.';
  }

  @override
  String get timeIsUpLower => 'Zeit ist um';

  @override
  String focusBarLabel(Object what, Object time) {
    return 'Fokus: $what, $time. Öffnen';
  }

  @override
  String focusBarLabelPaused(Object what, Object time) {
    return 'Fokus: $what, $time, pausiert. Öffnen';
  }

  @override
  String focusBarText(Object time, Object what) {
    return '$time · $what';
  }

  @override
  String focusBarTextPaused(Object time, Object what) {
    return '$time · $what · pausiert';
  }

  @override
  String focusOverdueContent(Object title, Object minutes) {
    return '$title: $minutes Minuten. Wie soll gespeichert werden?';
  }

  @override
  String focusUnrecoverableContent(Object reason) {
    return 'Sie bleibt so erhalten, wie sie gespeichert war, und es wurde nichts dafür erfasst ($reason). Eine neue Sitzung kann gestartet werden.';
  }

  @override
  String get eventRepeatHint =>
      'Änderungen hier gelten für jede Wiederholung dieses Termins. Um nur einen Termin zu ändern, die Aktionen im Kalender verwenden.';

  @override
  String get closedPeriodContent =>
      'Dieser Zeitraum ist beendet und sein Ergebnis gespeichert. Die Änderung wird mit dem damaligen Ziel bewertet und festgehalten.';

  @override
  String goalUnlink(Object item) {
    return '$item trennen';
  }

  @override
  String get goalUnlinkItem => 'Eintrag';

  @override
  String drawerProfileLabel(Object name) {
    return 'Profil: $name. Profile öffnen';
  }

  @override
  String drawerProfileLabelWithStatus(Object name, Object status) {
    return 'Profil: $name, $status. Profile öffnen';
  }

  @override
  String get ovEmpty =>
      'Noch keine Aufgaben. Mit der Schaltfläche + die erste hinzufügen.';

  @override
  String get ovLoading => 'Aufgaben werden geladen';

  @override
  String get ovLoadError => 'Aufgaben konnten nicht geladen werden.';

  @override
  String get ovNotInAList => 'In keiner Liste';

  @override
  String get ovAddMenu => 'Hinzufügen';

  @override
  String get ovCloseAddMenu => 'Hinzufügen-Menü schließen';

  @override
  String get ovAddTask => 'Aufgabe hinzufügen';

  @override
  String get ovNewList => 'Neue Liste';

  @override
  String get ovNewEvent => 'Neuer Termin';

  @override
  String get ovNewTask => 'Neue Aufgabe';

  @override
  String get ovNewSubtask => 'Neue Unteraufgabe';

  @override
  String get ovRenameTask => 'Aufgabe umbenennen';

  @override
  String get ovRenameList => 'Liste umbenennen';

  @override
  String get ovRename => 'Umbenennen';

  @override
  String get ovFocus => 'Fokus…';

  @override
  String get ovSchedule => 'Zeitplan…';

  @override
  String get ovHabitAndTarget => 'Habit und Ziel…';

  @override
  String get ovGoals => 'Ziele…';

  @override
  String get ovAddSubtask => 'Unteraufgabe hinzufügen';

  @override
  String get ovAddEvent => 'Termin hinzufügen';

  @override
  String get ovColour => 'Farbe…';

  @override
  String get ovMoveUp => 'Nach oben';

  @override
  String get ovMoveDown => 'Nach unten';

  @override
  String get ovIndent => 'Zur Unteraufgabe der Aufgabe darüber machen';

  @override
  String get ovOutdent => 'Eine Ebene nach oben';

  @override
  String get ovMoveToList => 'In Liste verschieben…';

  @override
  String get ovMoveToListTitle => 'In Liste verschieben';

  @override
  String get ovNoList => 'Keine Liste';

  @override
  String get ovColourTitle => 'Farbe';

  @override
  String get ovNoColour => 'Keine Farbe';

  @override
  String get ovColorRed => 'Rot';

  @override
  String get ovColorOrange => 'Orange';

  @override
  String get ovColorAmber => 'Bernstein';

  @override
  String get ovColorOlive => 'Oliv';

  @override
  String get ovColorGreen => 'Grün';

  @override
  String get ovColorTeal => 'Petrol';

  @override
  String get ovColorCyan => 'Cyan';

  @override
  String get ovColorBlue => 'Blau';

  @override
  String get ovColorIndigo => 'Indigo';

  @override
  String get ovColorPurple => 'Violett';

  @override
  String get ovColorPink => 'Rosa';

  @override
  String get ovColorBrown => 'Braun';

  @override
  String ovComplete(Object title) {
    return '$title abschließen';
  }

  @override
  String ovMarkNotDone(Object title) {
    return 'Als nicht erledigt markieren: $title';
  }

  @override
  String ovDoneFromMeasurements(Object title) {
    return 'Erledigt durch Messwerte: $title';
  }

  @override
  String ovExpand(Object title) {
    return '$title aufklappen';
  }

  @override
  String ovCollapse(Object title) {
    return '$title zuklappen';
  }

  @override
  String ovDragHandle(Object title) {
    return '$title zum Verschieben ziehen';
  }

  @override
  String ovListTrashed(Object title) {
    return '„$title“ wurde mit den Aufgaben und Terminen in den Papierkorb verschoben.';
  }

  @override
  String ovColourSwatch(Object name) {
    return '$name';
  }

  @override
  String ovEventLabel(Object title) {
    return 'Termin: $title';
  }

  @override
  String ovItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einträge',
      one: '1 Eintrag',
      zero: 'Leer',
    );
    return '$_temp0';
  }

  @override
  String get tlTimeline => 'Timeline';

  @override
  String get tlGoToToday => 'Zu heute';

  @override
  String get tlAllDay => 'Ganztägig';

  @override
  String get tlNothingPlanned =>
      'Noch nichts geplant. Geplante Aufgaben und Termine erscheinen hier.';

  @override
  String get tlNothingThisDay => 'Nichts geplant.';

  @override
  String get tlShowMonth => 'Monatskalender anzeigen';

  @override
  String get tlHideMonth => 'Monatskalender ausblenden';

  @override
  String get tlTruncated => 'Nicht alles wird angezeigt';

  @override
  String get tlTruncatedHint =>
      'Es gibt mehr Einträge als das Limit unter Einstellungen → Kalender.';

  @override
  String get tlLoading => 'Timeline wird geladen';

  @override
  String tlOverdue(int count) {
    return 'Überfällig ($count)';
  }

  @override
  String get tlShowOverdue => 'Überfällige Aufgaben anzeigen';

  @override
  String get tlHideOverdue => 'Überfällige Aufgaben ausblenden';

  @override
  String tlDayHeader(Object relative, Object date) {
    return '$relative · $date';
  }

  @override
  String get calDay => 'Tag';

  @override
  String get calWeek => 'Woche';

  @override
  String get calMonth => 'Monat';

  @override
  String get calYear => 'Jahr';

  @override
  String get calGoToToday => 'Zu heute';

  @override
  String get calPrevious => 'Zurück';

  @override
  String get calNext => 'Weiter';

  @override
  String get calZoomIn => 'Vergrößern';

  @override
  String get calZoomOut => 'Verkleinern';

  @override
  String get calShowNight => 'Nachtstunden anzeigen';

  @override
  String get calHideNight => 'Nachtstunden ausblenden';

  @override
  String calNightFold(Object from, Object to) {
    return '$from–$to ausgeblendet. Anzeigen';
  }

  @override
  String get calOpenTimeline => 'Timeline öffnen';

  @override
  String get calMore => 'Mehr';

  @override
  String get moreOptions => 'Weitere Optionen';

  @override
  String get calManageCalendars => 'Kalender verwalten';

  @override
  String get calNewEvent => 'Neuer Termin';

  @override
  String get calNewTask => 'Neue Aufgabe';

  @override
  String get calScheduleTask => 'Aufgabe hier planen…';

  @override
  String calSlotTitle(Object date, Object time) {
    return '$date um $time';
  }

  @override
  String get calPickTask => 'Welche Aufgabe planen?';

  @override
  String get calNoUnscheduled =>
      'Jede offene Aufgabe hat bereits einen Zeitplan.';

  @override
  String get calNow => 'Jetzt';

  @override
  String get calLoading => 'Kalender wird geladen';

  @override
  String get calLoadError => 'Kalender konnte nicht geladen werden.';

  @override
  String calDayItems(Object date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einträge',
      one: '1 Eintrag',
      zero: 'nichts geplant',
    );
    return '$date, $_temp0';
  }

  @override
  String calAllDayMore(int count) {
    return '+$count';
  }

  @override
  String get calNightHours => 'Nachtstunden';

  @override
  String get calNightHoursHint =>
      'In den Tages- und Wochenansichten ausgeblendet, bis sie angezeigt werden.';

  @override
  String calNightFrom(Object time) {
    return 'Ab $time';
  }

  @override
  String calNightTo(Object time) {
    return 'Bis $time';
  }

  @override
  String get navOverview => 'Übersicht';

  @override
  String get navTimeline => 'Timeline';

  @override
  String get navCalendar => 'Kalender';

  @override
  String get navHabits => 'Habits';

  @override
  String get navFocus => 'Fokus';

  @override
  String get fsToday => 'Heute';

  @override
  String get fsLast7 => 'Letzte 7 Tage';

  @override
  String get fsAllTime => 'Gesamt';

  @override
  String fsSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Sitzungen',
      one: '1 Sitzung',
      zero: 'Keine Sitzungen',
    );
    return '$_temp0';
  }

  @override
  String get fsLast14 => 'Die letzten 14 Tage';

  @override
  String get fsByTask => 'Nach Aufgabe';

  @override
  String get fsNoTask => 'Fokus ohne Aufgabe';

  @override
  String get fsGoneTask => 'Eine gelöschte Aufgabe';

  @override
  String fsLastDay(String date) {
    return 'Zuletzt: $date';
  }

  @override
  String get fsEmpty =>
      'Noch keine Fokus-Sitzung gezählt. Starte eine mit der Timer-Taste und speichere sie am Ende.';

  @override
  String get fsStart => 'Fokus-Sitzung starten';

  @override
  String fsHoursMinutes(int hours, int minutes) {
    return '$hours Std. $minutes Min.';
  }

  @override
  String fsMinutes(int minutes) {
    return '$minutes Min.';
  }

  @override
  String get fsLessThanMinute => 'Weniger als eine Minute';

  @override
  String fsDayBar(String day, String time) {
    return '$day: $time';
  }

  @override
  String get fsTaskSection => 'Fokus auf diese Aufgabe';

  @override
  String get fsTaskNone => 'Für diese Aufgabe wurde noch kein Fokus gezählt.';

  @override
  String fsTaskSummary(String time, String sessions) {
    return '$time · $sessions';
  }

  @override
  String fsTaskAverage(String time) {
    return '$time pro Sitzung im Schnitt';
  }

  @override
  String get fsRecent => 'Letzte Sitzungen';

  @override
  String continueWithProvider(String provider) {
    return 'Weiter mit $provider';
  }

  @override
  String get createAccount => 'Konto erstellen';

  @override
  String get createAccountButton => 'Konto erstellen';

  @override
  String get forgotPassword => 'Passwort vergessen?';

  @override
  String get yourName => 'Ihr Name';

  @override
  String get confirmPassword => 'Passwort bestätigen';

  @override
  String get newPassword => 'Neues Passwort';

  @override
  String passwordHint(int count) {
    return 'Mindestens $count Zeichen';
  }

  @override
  String passwordTooShort(int count) {
    return 'Verwenden Sie mindestens $count Zeichen.';
  }

  @override
  String get passwordsDiffer => 'Die beiden Passwörter stimmen nicht überein.';

  @override
  String get enterValidEmail => 'Geben Sie eine gültige E-Mail-Adresse ein.';

  @override
  String get emailCodeTitle => 'Code eingeben';

  @override
  String codeSentConfirm(String email) {
    return 'Wir haben einen 6-stelligen Code an $email gesendet, um das neue Konto zu bestätigen. Hat diese E-Mail schon ein Konto, kommt kein Code: Melden Sie sich an oder setzen Sie das Passwort zurück.';
  }

  @override
  String codeSentReset(String email) {
    return 'Wenn $email ein Konto hat, ist ein 6-stelliger Code für ein neues Passwort unterwegs.';
  }

  @override
  String get checkSpam =>
      'Nicht da? Sehen Sie im Spam-Ordner nach oder senden Sie einen neuen Code.';

  @override
  String get emailCode => '6-stelliger Code';

  @override
  String get enterSixDigits => 'Geben Sie die 6 Ziffern aus der E-Mail ein.';

  @override
  String get sendNewCode => 'Neuen Code senden';

  @override
  String get newCodeSent => 'Ein neuer Code ist unterwegs.';

  @override
  String get confirmAndSignIn => 'Bestätigen und anmelden';

  @override
  String get resetPasswordTitle => 'Passwort zurücksetzen';

  @override
  String get resetPasswordIntro =>
      'Geben Sie die E-Mail Ihres Kontos ein. Wir senden Ihnen einen Code, um ein neues Passwort zu wählen.';

  @override
  String get sendCode => 'Code senden';

  @override
  String get savePasswordAndSignIn => 'Speichern und anmelden';

  @override
  String get passwordChanged => 'Passwort geändert. Sie sind angemeldet.';

  @override
  String get accountCreated => 'Konto erstellt. Sie sind angemeldet.';

  @override
  String get authWrongCode =>
      'Der Code ist falsch oder abgelaufen. Senden Sie einen neuen.';

  @override
  String get authTooMany =>
      'Zu viele Versuche. Versuchen Sie es in ein paar Minuten erneut.';

  @override
  String get authWeakPassword =>
      'Dieses Passwort ist zu schwach. Verwenden Sie ein längeres mit Buchstaben und Ziffern.';

  @override
  String get authAccountExists =>
      'Für diese E-Mail gibt es bereits ein Konto. Melden Sie sich an oder setzen Sie das Passwort zurück.';

  @override
  String get authInvalidEmail =>
      'Diese E-Mail-Adresse kann nicht verwendet werden.';

  @override
  String get apCompleteButton => 'Erledigt-Kästchen an Einträgen';

  @override
  String get apCompleteButtonHint =>
      'In der Übersicht, der Zeitleiste und im Kalender. Aus: als erledigt markieren im Optionsmenü des Eintrags.';

  @override
  String get itMarkCompleted => 'Als erledigt markieren';

  @override
  String get itMarkNotCompleted => 'Als nicht erledigt markieren';

  @override
  String tpColourFromRoot(String title) {
    return 'Wie $title';
  }

  @override
  String get placeSection => 'Ort';

  @override
  String get placeNameHint => 'Zum Beispiel: Gebäude A';

  @override
  String get placeDetail => 'Details';

  @override
  String get placeDetailHint => 'Zum Beispiel: Tor B, 10. Stock, Raum 1016';

  @override
  String get placePoint => 'Kartenpunkt';

  @override
  String get placePointHint =>
      'Einen Kartenlink einfügen oder 21.0285, 105.8542 eingeben';

  @override
  String placeFound(String point) {
    return 'Auf der Karte bei $point';
  }

  @override
  String get placeNotFound =>
      'Kein Kartenpunkt in diesem Text. Einen Kartenlink oder zwei Zahlen einfügen.';

  @override
  String get placeReadShortLink => 'Diesen Kurzlink lesen';

  @override
  String get placeShortLinkFailed =>
      'Dieser Kurzlink konnte nicht gelesen werden. Im Browser öffnen und die ganze Adresse kopieren.';

  @override
  String get placeAdd => 'Ort hinzufügen';

  @override
  String get placeEdit => 'Ort ändern';

  @override
  String get placeRemove => 'Entfernen';

  @override
  String get placeOpenMap => 'In der Karte öffnen';

  @override
  String get linksSection => 'Links';

  @override
  String get linkAdd => 'Link hinzufügen';

  @override
  String get linkEdit => 'Link ändern';

  @override
  String get linkRemove => 'Link entfernen';

  @override
  String get linkUrl => 'Webadresse';

  @override
  String get linkTitle => 'Titel (optional)';

  @override
  String get linkInvalid =>
      'Eine Webadresse eingeben, z. B. https://example.com.';

  @override
  String get linkOpenFailed => 'Das konnte nicht geöffnet werden.';

  @override
  String get docLinkOne => 'Dokument verknüpfen';

  @override
  String docUnlinkFrom(String title) {
    return 'Verknüpfung mit $title entfernen';
  }

  @override
  String get clSection => 'Checkliste';

  @override
  String clForDate(String date) {
    return 'Checkliste für $date';
  }

  @override
  String get clForThisTime => 'Checkliste für diesen Termin';

  @override
  String get clAddHint => 'Eintrag hinzufügen';

  @override
  String get clAdd => 'Hinzufügen';

  @override
  String get clEdit => 'Eintrag ändern';

  @override
  String clRemove(String text) {
    return '$text entfernen';
  }

  @override
  String clTick(String text) {
    return '$text abhaken';
  }

  @override
  String clUntick(String text) {
    return 'Haken bei $text entfernen';
  }

  @override
  String clProgress(int done, int total) {
    return '$done von $total';
  }

  @override
  String get clPerTimeHint =>
      'Wird für jeden Termin einzeln abgehakt: Öffne einen Termin in der Timeline oder im Kalender. Änderungen hier gelten für jeden Termin.';

  @override
  String get clOwnNote => 'Dieser Termin hat eine eigene Liste.';

  @override
  String get clFollowNote =>
      'Die Liste der Aufgabe, für diesen Termin abgehakt. Eine Änderung hier gilt nur für diesen Termin.';

  @override
  String get clEmptyOwn => 'Für diesen Termin steht nichts auf der Liste.';

  @override
  String get clCopyEarlier => 'Liste eines früheren Termins kopieren…';

  @override
  String get clEarlierTitle => 'Welche Liste kopieren?';

  @override
  String get clNoEarlier => 'Noch hat kein anderer Termin eine eigene Liste.';

  @override
  String get clAnotherTime => 'Weiterer Termin';

  @override
  String clItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einträge',
      one: '1 Eintrag',
    );
    return '$_temp0';
  }

  @override
  String get clMenu => 'Aktionen der Checkliste';

  @override
  String clTooMany(int max) {
    return 'Eine Checkliste hat höchstens $max Einträge.';
  }

  @override
  String get filesSection => 'Dateien';

  @override
  String get filesAdd => 'Datei oder Bild hinzufügen';

  @override
  String get filesRemove => 'Datei entfernen';

  @override
  String filesAlready(String name) {
    return '$name ist schon da.';
  }

  @override
  String filesElsewhere(String size) {
    return '$size · auf einem anderen Gerät';
  }

  @override
  String get filesElsewhereShort => 'Auf einem anderen Gerät';

  @override
  String get filesUnreadableShort => 'Nicht lesbar';

  @override
  String get filesOnThisDevice =>
      'Dateien bleiben auf dem Gerät, auf dem sie hinzugefügt wurden; andere Geräte zeigen ihre Namen.';

  @override
  String get tvScope => 'Änderungen gelten für';

  @override
  String get tvEveryTime => 'Jeden Termin';

  @override
  String get tvThisRepeat => 'Diese Wiederholung';

  @override
  String tvOnlyDate(String date) {
    return 'Nur $date';
  }

  @override
  String get tvOnlyThisTime => 'Nur diesen Termin';

  @override
  String get tvFromTask => 'Wie bei der Aufgabe';

  @override
  String get tvFromRepeat => 'Wie bei jedem Termin dieser Wiederholung';

  @override
  String get tvSetHere => 'Hier geändert';

  @override
  String get tvClear => 'Diese Änderung entfernen';

  @override
  String get tvChooseSubtasks => 'Unteraufgaben wählen…';

  @override
  String get tvSubtasksTitle => 'Unteraufgaben dieser Termine';

  @override
  String get tvAllSubtasks => 'Alle Unteraufgaben';

  @override
  String tvSomeSubtasks(int shown, int total) {
    return '$shown von $total Unteraufgaben';
  }

  @override
  String get clRepeatOwnNote =>
      'Jeder Termin dieser Wiederholung beginnt mit dieser Liste.';

  @override
  String get clRepeatFollowNote =>
      'Die Liste der Aufgabe. Eine Änderung hier gilt für jeden Termin dieser Wiederholung.';

  @override
  String get clFollowRepeatNote =>
      'Die Liste dieser Wiederholung, für diesen Termin abgehakt. Eine Änderung hier gilt nur für diesen Termin.';

  @override
  String get lockTitle => 'Unteraufgaben sperren';

  @override
  String get lockHint =>
      'Sie bleiben in der Übersicht an ihrem Platz: kein Ziehen, kein Verschieben.';

  @override
  String get lockLock => 'Unteraufgaben sperren';

  @override
  String get lockUnlock => 'Unteraufgaben entsperren';

  @override
  String subtreeCount(int done, int total) {
    return '$done von $total Unteraufgaben';
  }

  @override
  String subtreeRemove(String title) {
    return '$title aus diesem Termin nehmen';
  }

  @override
  String get timePageTitle => 'Dieser Termin';

  @override
  String get timeOpenDetails => 'Details dieses Termins';

  @override
  String get timeOpenWholeTask => 'Ganze Aufgabe ansehen';

  @override
  String get timeOpenWholeEvent => 'Ganzes Ereignis ansehen';

  @override
  String get timeRenameThis => 'Diesen Termin umbenennen';

  @override
  String get timeChangePlaceThis => 'Ort dieses Termins ändern';

  @override
  String get timeUndoThis => 'Änderungen an diesem Termin zurücknehmen';

  @override
  String timeRenamedFrom(String title) {
    return 'Nur für diesen Termin; das Ereignis heißt $title';
  }

  @override
  String get timeOnce => 'Einmalig';

  @override
  String get timeRepeats => 'Wiederholt sich';

  @override
  String get timeExtra => 'Weiterer Termin';

  @override
  String get timeMoved => 'Verschoben';

  @override
  String get timeCancelled => 'Abgesagt';

  @override
  String get evNotesFromEvent => 'Wie beim Ereignis';

  @override
  String get apWorkspace => 'Arbeitsbereich in breiten Fenstern';

  @override
  String get apWorkspaceHint =>
      'Seitenleiste und Tabs: Ansichten, Aufgaben, Termine, Ereignisse und Dokumente öffnen sich als Tabs. Aus: eine Ansicht nach der anderen.';

  @override
  String get wsOpenToSide => 'Daneben öffnen';

  @override
  String get wsMoveLeft => 'In den linken Bereich verschieben';

  @override
  String get wsMoveRight => 'In den rechten Bereich verschieben';

  @override
  String get wsCloseOthers => 'Andere Tabs schließen';

  @override
  String get wsQuickOpenHint =>
      'Zu einem Tab, einer Ansicht, Aufgabe, einem Termin, Dokument oder Ziel';

  @override
  String get wsQuickOpenNothing => 'Nichts passt';

  @override
  String get wsEventGone => 'Dieser Termin existiert nicht mehr.';

  @override
  String get stResults => 'Gemessene Aufgaben';

  @override
  String get stSyncAssistant => 'Synchronisierung und Assistent';

  @override
  String get apCardStyle => 'Karten';

  @override
  String get apCardStyleHint =>
      'Wie Aufgaben, Termine und Listen ihre Farbe in der Übersicht und der Zeitleiste zeigen.';

  @override
  String get apCardSideBar => 'Seitenleiste';

  @override
  String get apCardFilled => 'Gefüllt';

  @override
  String get calColours => 'Farben';

  @override
  String get calColoursHint =>
      'Samstag und Sonntag in den Kalendern und der Zeitleiste sowie die Tagesüberschriften der Zeitleiste.';

  @override
  String get calSaturday => 'Samstag';

  @override
  String get calSunday => 'Sonntag';

  @override
  String get calDayHeaders => 'Tagesüberschriften in der Zeitleiste';

  @override
  String get calDayHeadersHint =>
      'Wie das Design. Heute, Samstag und Sonntag behalten ihre eigene.';

  @override
  String get calColourNone => 'Keine (wie das Design)';

  @override
  String get cpHex => 'Hex-Code';

  @override
  String get cpSample => 'Sa 12 · So 13';

  @override
  String get cpNone => 'Keine Farbe';

  @override
  String get cpUse => 'Verwenden';

  @override
  String get cpShade => 'Ton: Sättigung und Helligkeit';

  @override
  String get cpHue => 'Farbton';

  @override
  String get docNewMindmap => 'Neue Mindmap';

  @override
  String get docNewFlowchart => 'Neues Flussdiagramm';

  @override
  String get docNewSketch => 'Neue Skizze';

  @override
  String get docNewFlashcards => 'Neue Lernkarten';

  @override
  String docComingSoon(String what) {
    return '$what: kommt in einer späteren Version.';
  }

  @override
  String get tlShowGrid => 'Als Zeitraster anzeigen';

  @override
  String get tlShowList => 'Als Liste anzeigen';

  @override
  String get tlSkipEmptyDays => 'Tage ohne Einträge überspringen';

  @override
  String get tlShowEveryDay => 'Alle Tage anzeigen';

  @override
  String get stLinkPreview => 'Ein verknüpftes Dokument';

  @override
  String get stLinkPreviewHint =>
      'Ein Tippen auf einen Link zeigt den Anfang des Dokuments; dann öffnen oder weiterlesen';

  @override
  String get stLinkPreviewSheet => 'Unten';

  @override
  String get stLinkPreviewPopup => 'In einem Fenster';

  @override
  String get docToolToggle => 'Einklappbar (Toggle)';

  @override
  String get docToggleOpen => 'Inhalt zeigen';

  @override
  String get docToggleClose => 'Inhalt ausblenden';

  @override
  String docFoldedLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weitere Zeilen',
      one: '1 weitere Zeile',
    );
    return '$_temp0';
  }

  @override
  String get addKindTask => 'Aufgabe';

  @override
  String get addKindEvent => 'Termin';

  @override
  String get addNewSubtask => 'Neue Unteraufgabe';

  @override
  String get addWhen => 'Wann';

  @override
  String get addStart => 'Beginn';

  @override
  String get addEnd => 'Ende';

  @override
  String get addDue => 'Fällig';

  @override
  String get addRepeat => 'Wiederholen';

  @override
  String get addFullPage => 'Ganze Seite öffnen';

  @override
  String get addTitleNeeded => 'Gib einen Titel ein.';

  @override
  String get addStartNeeded => 'Wähle, wann es beginnt.';

  @override
  String addSavedNotAll(String why) {
    return 'Hinzugefügt, aber nicht alles: $why';
  }

  @override
  String spanLabel(int n, String when) {
    return '$n. $when';
  }

  @override
  String get whenOnGrid => 'Im Zeitraster wählen';

  @override
  String get whenOnFields => 'Mit den Feldern wählen';

  @override
  String get gridSpansHint =>
      'Tippe auf eine freie Zeit, um sie hinzuzufügen. Die erste ist seine Zeit; die anderen sind weitere Zeiten.';

  @override
  String get gridZoneFirst =>
      'Das Raster nutzt die Uhr dieses Geräts: stelle zuerst die Zeitzone dieses Geräts ein.';

  @override
  String spanRemove(String when) {
    return '$when entfernen';
  }

  @override
  String get itemTimes => 'Seine Zeiten';

  @override
  String get itemTimesGrid => 'Raster';

  @override
  String get itemTimesList => 'Liste';

  @override
  String get itemTimesNone => 'Noch nichts geplant.';

  @override
  String get calPinDocument => 'Hier ein Dokument anheften';

  @override
  String get calPickDocument => 'Welches Dokument anheften?';

  @override
  String get calNoDocuments => 'Noch keine Dokumente.';

  @override
  String pinToRead(String time) {
    return 'Zum Lesen, $time';
  }

  @override
  String get pinRemove => 'Nicht mehr anheften';

  @override
  String get pinOpen => 'Dokument öffnen';

  @override
  String get navArrange => 'Menü anordnen';

  @override
  String get navArrangeSetting => 'Reihenfolge und Einträge, auf diesem Gerät';

  @override
  String get navArrangeTitle => 'Menü anordnen';

  @override
  String get navArrangeHint =>
      'Am Griff ziehen, um die Reihenfolge zu ändern; abwählen zum Ausblenden. Nur auf diesem Gerät.';

  @override
  String navArrangeDrag(String name) {
    return '$name ziehen';
  }

  @override
  String get navArrangeAlways => 'Immer sichtbar';

  @override
  String get navArrangeReset => 'Wie am Anfang';

  @override
  String get navArrangeDone => 'Fertig';

  @override
  String get docNewFolder => 'Neuer Ordner';

  @override
  String get docRenameFolder => 'Ordner umbenennen';

  @override
  String get docNotInFolder => 'In keinem Ordner';

  @override
  String get docMoveToFolder => 'In Ordner verschieben…';

  @override
  String get docPickFolder => 'In welchen Ordner?';

  @override
  String get docNoFolder => 'Kein Ordner';

  @override
  String docFolderTrashed(String title) {
    return '„$title“ mit seinen Dokumenten in den Papierkorb verschoben.';
  }

  @override
  String docFolderCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Dokumente',
      one: '1 Dokument',
      zero: 'Leer',
    );
    return '$_temp0';
  }

  @override
  String get docFolderEmpty => 'In diesem Ordner sind noch keine Dokumente.';

  @override
  String get mmUndo => 'Rückgängig';

  @override
  String get mmRedo => 'Wiederholen';

  @override
  String get mmAddChild => 'Unterknoten hinzufügen';

  @override
  String get mmAddSibling => 'Gleichrangigen Knoten hinzufügen';

  @override
  String get mmEdit => 'Text bearbeiten';

  @override
  String get mmDelete => 'Löschen';

  @override
  String get mmDeleteNodeOnly => 'Knoten löschen, Unterknoten behalten';

  @override
  String get mmDuplicate => 'Zweig duplizieren';

  @override
  String get mmPromote => 'Eine Ebene höher';

  @override
  String get mmDemote => 'Eine Ebene tiefer';

  @override
  String get mmMoveUp => 'Nach oben';

  @override
  String get mmMoveDown => 'Nach unten';

  @override
  String get mmCollapse => 'Einklappen';

  @override
  String get mmExpand => 'Ausklappen';

  @override
  String get mmExpandAll => 'Alle ausklappen';

  @override
  String get mmCollapseAll => 'Alle einklappen';

  @override
  String get mmFocusBranch => 'Auf Zweig fokussieren';

  @override
  String get mmShowWholeMap => 'Ganze Karte zeigen';

  @override
  String get mmFitToScreen => 'An Bildschirm anpassen';

  @override
  String get mmCenterRoot => 'Wurzel zentrieren';

  @override
  String get mmCenterSelected => 'Auswahl zentrieren';

  @override
  String get mmZoomIn => 'Vergrößern';

  @override
  String get mmZoomOut => 'Verkleinern';

  @override
  String get mmLink => 'Mit anderem Knoten verbinden';

  @override
  String get mmLinkHint => 'Tippe auf den Zielknoten';

  @override
  String get mmCancel => 'Abbrechen';

  @override
  String get mmDone => 'Fertig';

  @override
  String get mmSearch => 'Suchen';

  @override
  String get mmSearchHint => 'Text und Notizen durchsuchen';

  @override
  String get mmNoResults => 'Keine Ergebnisse';

  @override
  String get mmLayout => 'Anordnung';

  @override
  String get mmTheme => 'Design';

  @override
  String get mmExportTitle => 'Exportieren';

  @override
  String get mmImportTitle => 'Importieren';

  @override
  String get mmProperties => 'Eigenschaften';

  @override
  String get mmOutline => 'Gliederung';

  @override
  String get mmText => 'Text';

  @override
  String get mmNotes => 'Notizen';

  @override
  String get mmTags => 'Schlagwörter';

  @override
  String get mmAddTag => 'Schlagwort hinzufügen';

  @override
  String get mmReferences => 'Verknüpfte Einträge';

  @override
  String get mmAddReference => 'Eintrag verknüpfen';

  @override
  String get mmRelationships => 'Verbindungen zwischen Knoten';

  @override
  String get mmRelationshipLabel => 'Beschriftung';

  @override
  String get mmRemoveRelationship => 'Verbindung entfernen';

  @override
  String get mmReverseRelationship => 'Richtung umkehren';

  @override
  String get mmBackground => 'Füllung';

  @override
  String get mmTextColor => 'Textfarbe';

  @override
  String get mmShape => 'Form';

  @override
  String get mmBorder => 'Rahmen';

  @override
  String get mmIcon => 'Symbol';

  @override
  String get mmBold => 'Fett';

  @override
  String get mmItalic => 'Kursiv';

  @override
  String get mmAlignment => 'Ausrichtung';

  @override
  String get mmClear => 'Zurücksetzen';

  @override
  String get mmNoSelection =>
      'Wähle einen Knoten, um seine Eigenschaften zu sehen';

  @override
  String get mmMore => 'Mehr';

  @override
  String get mmHiddenNodes => 'ausgeblendet';

  @override
  String get mmMissingReference => 'Nicht verfügbar';

  @override
  String get mmMinimap => 'Übersichtskarte';

  @override
  String get mmLayoutLeftToRight => 'Von links nach rechts';

  @override
  String get mmLayoutRightToLeft => 'Von rechts nach links';

  @override
  String get mmLayoutTopToBottom => 'Von oben nach unten';

  @override
  String get mmLayoutBalanced => 'Beide Seiten';

  @override
  String get mmLayoutRadial => 'Strahlenförmig';

  @override
  String get mmShapeRounded => 'Abgerundet';

  @override
  String get mmShapeRectangle => 'Rechteck';

  @override
  String get mmShapeEllipse => 'Ellipse';

  @override
  String get mmShapePill => 'Pille';

  @override
  String get mmShapeUnderline => 'Unterstrichen';

  @override
  String get mmShapeNone => 'Ohne Form';

  @override
  String get mmBorderSolid => 'Durchgehend';

  @override
  String get mmBorderDashed => 'Gestrichelt';

  @override
  String get mmBorderDotted => 'Gepunktet';

  @override
  String get mmBorderNone => 'Keine';

  @override
  String get mmAlignStart => 'Anfang';

  @override
  String get mmAlignCenter => 'Mitte';

  @override
  String get mmAlignEnd => 'Ende';

  @override
  String get mmExportPng => 'Als Bild exportieren (PNG)';

  @override
  String get mmExportPdf => 'Als PDF exportieren';

  @override
  String get mmExportSvg => 'Als SVG exportieren';

  @override
  String get mmExportOpml => 'Als Gliederung exportieren (OPML)';

  @override
  String get mmExportMarkdown => 'Als Markdown exportieren';

  @override
  String get mmExportFailed => 'Die Mindmap konnte nicht exportiert werden.';

  @override
  String get fcCanvasLabel => 'Flussdiagramm-Zeichenfläche';

  @override
  String get fcUndo => 'Rückgängig';

  @override
  String get fcRedo => 'Wiederholen';

  @override
  String get fcDelete => 'Löschen';

  @override
  String get fcDuplicate => 'Duplizieren';

  @override
  String get fcCopy => 'Kopieren';

  @override
  String get fcCut => 'Ausschneiden';

  @override
  String get fcPaste => 'Einfügen';

  @override
  String get fcSelectAll => 'Alles auswählen';

  @override
  String get fcGroup => 'Gruppieren';

  @override
  String get fcUngroup => 'Gruppierung aufheben';

  @override
  String get fcEditText => 'Text bearbeiten';

  @override
  String get fcZoomIn => 'Vergrößern';

  @override
  String get fcZoomOut => 'Verkleinern';

  @override
  String get fcFitToScreen => 'An Bildschirm anpassen';

  @override
  String get fcActualSize => 'Originalgröße';

  @override
  String get fcCenterOnSelection => 'Auswahl zentrieren';

  @override
  String get fcSnapToGrid => 'Am Raster ausrichten';

  @override
  String get fcShowGrid => 'Raster anzeigen';

  @override
  String get fcPanTool => 'Verschieben';

  @override
  String get fcSelectTool => 'Auswählen';

  @override
  String get fcAddStep => 'Schritt hier hinzufügen';

  @override
  String get fcPalette => 'Formen';

  @override
  String get fcProperties => 'Eigenschaften';

  @override
  String get fcText => 'Text';

  @override
  String get fcNote => 'Notiz';

  @override
  String get fcType => 'Typ';

  @override
  String get fcShape => 'Form';

  @override
  String get fcFillColor => 'Füllfarbe';

  @override
  String get fcLabel => 'Beschriftung';

  @override
  String get fcCondition => 'Bedingung';

  @override
  String get fcRoute => 'Verbindung';

  @override
  String get fcDirection => 'Pfeile';

  @override
  String get fcLineStyle => 'Linie';

  @override
  String get fcTitle => 'Titel';

  @override
  String get fcNothingSelected => 'Nichts ausgewählt';

  @override
  String get fcManySelected => 'Mehrere Elemente ausgewählt';

  @override
  String get fcDefaultColor => 'Standard';

  @override
  String get fcTextColor => 'Textfarbe';

  @override
  String get fcLineColor => 'Linienfarbe';

  @override
  String get fcBold => 'Fett';

  @override
  String get fcItalic => 'Kursiv';

  @override
  String get fcFontSize => 'Textgröße';

  @override
  String get fcTags => 'Schlagwörter (durch Kommas getrennt)';

  @override
  String get fcIcon => 'Symbol';

  @override
  String get fcLineWidth => 'Linienstärke';

  @override
  String get fcResetRoute => 'Verlauf zurücksetzen';

  @override
  String get fcWaypoints => 'Knickpunkte';

  @override
  String get fcLanes => 'Swimlanes';

  @override
  String get fcAddLane => 'Bahn hinzufügen';

  @override
  String get fcLaneSize => 'Bahnbreite';

  @override
  String get fcMoveEarlier => 'Nach oben';

  @override
  String get fcMoveLater => 'Nach unten';

  @override
  String get fcDeleteLane => 'Bahn löschen';

  @override
  String get fcLaneOrientation => 'Bahnrichtung';

  @override
  String get fcLaneRows => 'Zeilen';

  @override
  String get fcLaneColumns => 'Spalten';

  @override
  String get fcProfile => 'Prüfungen';

  @override
  String get fcProfileBasic => 'Einfach';

  @override
  String get fcProfileProcess => 'Prozess';

  @override
  String get fcProfileStrict => 'Streng';

  @override
  String get fcOpenSubprocess => 'Teilprozess öffnen';

  @override
  String get fcCreateSubprocess => 'Teilprozess erstellen';

  @override
  String get fcAutoLayout => 'Automatisch anordnen';

  @override
  String get fcLayoutTb => 'Von oben nach unten';

  @override
  String get fcLayoutBt => 'Von unten nach oben';

  @override
  String get fcLayoutLr => 'Von links nach rechts';

  @override
  String get fcLayoutRl => 'Von rechts nach links';

  @override
  String get fcApply => 'Anwenden';

  @override
  String get fcCancel => 'Abbrechen';

  @override
  String get fcSearch => 'Suchen';

  @override
  String get fcAllTypes => 'Alle Typen';

  @override
  String get fcNoMatches => 'Keine Treffer';

  @override
  String get fcPrevious => 'Zurück';

  @override
  String get fcNext => 'Weiter';

  @override
  String get fcSelectUpstream => 'Eingehenden Pfad auswählen';

  @override
  String get fcSelectDownstream => 'Ausgehenden Pfad auswählen';

  @override
  String get fcSelectConnected => 'Verbundene auswählen';

  @override
  String get fcEditLabel => 'Beschriftung bearbeiten';

  @override
  String get fcDiagnostics => 'Diagrammprüfung';

  @override
  String get fcNoProblems => 'Keine Probleme gefunden.';

  @override
  String get fcMiniMap => 'Übersichtskarte';

  @override
  String get fcTypeStart => 'Start';

  @override
  String get fcTypeEnd => 'Ende';

  @override
  String get fcTypeProcess => 'Prozess';

  @override
  String get fcTypeDecision => 'Entscheidung';

  @override
  String get fcTypeInput => 'Eingabe';

  @override
  String get fcTypeOutput => 'Ausgabe';

  @override
  String get fcTypeDocument => 'Dokument';

  @override
  String get fcTypeDatabase => 'Datenbank';

  @override
  String get fcTypeSubprocess => 'Teilprozess';

  @override
  String get fcTypeConnector => 'Verbinder';

  @override
  String get fcTypeManualOperation => 'Manueller Vorgang';

  @override
  String get fcTypeAnnotation => 'Anmerkung';

  @override
  String get fcExportPng => 'Als Bild exportieren (PNG)';

  @override
  String get fcExportJson => 'Als Flussdiagramm-Datei exportieren (JSON)';

  @override
  String get fcExportFailed =>
      'Das Flussdiagramm konnte nicht exportiert werden.';

  @override
  String get skToolPen => 'Stift';

  @override
  String get skToolEraser => 'Strichradierer';

  @override
  String get skToolSelect => 'Auswählen und transformieren';

  @override
  String get skToolPan => 'Verschieben';

  @override
  String get skToolShape => 'Form';

  @override
  String get skToolText => 'Text';

  @override
  String get skToolSticky => 'Haftnotiz';

  @override
  String get skToolFrame => 'Rahmen';

  @override
  String get skToolConnector => 'Verbinder';

  @override
  String get skShapeRectangle => 'Rechteck';

  @override
  String get skShapeRoundedRectangle => 'Abgerundetes Rechteck';

  @override
  String get skShapeEllipse => 'Ellipse';

  @override
  String get skShapeTriangle => 'Dreieck';

  @override
  String get skShapePolygon => 'Polygon';

  @override
  String get skShapeLine => 'Linie';

  @override
  String get skShapeArrow => 'Pfeil';

  @override
  String get skShapeFreeform => 'Freiform';

  @override
  String get skModeWhiteboard => 'Whiteboard-Modus (zu Skizze wechseln)';

  @override
  String get skModeSketch => 'Skizzenmodus (zu Whiteboard wechseln)';

  @override
  String skShapeTool(String kind) {
    return 'Form: $kind';
  }

  @override
  String get skInsertImage => 'Bild einfügen';

  @override
  String get skFrames => 'Rahmen';

  @override
  String get skFrameSelection => 'Auswahl einrahmen';

  @override
  String get skAddToFrame => 'Zum ausgewählten Rahmen hinzufügen';

  @override
  String get skRemoveFromFrame => 'Aus Rahmen entfernen';

  @override
  String get skDeleteFrameWithContents => 'Rahmen mit Inhalt löschen';

  @override
  String get skFillNone => 'Keine Füllung';

  @override
  String get skFillLight => 'Helle Füllung';

  @override
  String get skFillSolid => 'Volle Füllung';

  @override
  String skFillTooltip(String fill) {
    return 'Formfüllung: $fill';
  }

  @override
  String skPolygonSidesTooltip(int sides) {
    return 'Polygonseiten: $sides';
  }

  @override
  String skPolygonSidesOption(int sides) {
    return '$sides Seiten';
  }

  @override
  String get skRoutingStraight => 'Gerade';

  @override
  String get skRoutingOrthogonal => 'Rechtwinklig';

  @override
  String skRoutingTooltip(String name) {
    return 'Linienführung: $name';
  }

  @override
  String get skHeadNone => 'Keine';

  @override
  String get skHeadArrow => 'Pfeil';

  @override
  String get skHeadTriangle => 'Dreieck';

  @override
  String skHeadStartTooltip(String head) {
    return 'Anfang: $head';
  }

  @override
  String skHeadEndTooltip(String head) {
    return 'Ende: $head';
  }

  @override
  String get skDashSolid => 'Durchgezogen';

  @override
  String get skDashDashed => 'Gestrichelt';

  @override
  String get skDashDotted => 'Gepunktet';

  @override
  String skDashTooltip(String dash) {
    return 'Linie: $dash';
  }

  @override
  String get skRemoveWaypoints => 'Wegpunkte entfernen';

  @override
  String skFontSizeTooltip(String size) {
    return 'Schriftgröße: $size';
  }

  @override
  String get skBold => 'Fett';

  @override
  String get skAlignStart => 'Anfang';

  @override
  String get skAlignCenter => 'Zentriert';

  @override
  String get skAlignEnd => 'Ende';

  @override
  String skAlignTooltip(String align) {
    return 'Ausrichtung: $align';
  }

  @override
  String get skStickyColor => 'Haftnotizfarbe';

  @override
  String get skBrushPen => 'Stift';

  @override
  String get skBrushPencil => 'Bleistift';

  @override
  String get skBrushBasic => 'Einfach';

  @override
  String get skBrushHighlighter => 'Textmarker';

  @override
  String skBrushTooltip(String type) {
    return 'Pinsel: $type';
  }

  @override
  String skColorSwatch(String hex) {
    return 'Farbe #$hex';
  }

  @override
  String skColorSwatchSelected(String hex) {
    return 'Farbe #$hex, ausgewählt';
  }

  @override
  String skBrushWidth(String width) {
    return 'Breite $width';
  }

  @override
  String skBrushOpacity(int percent) {
    return 'Deckkraft $percent %';
  }

  @override
  String get skUndo => 'Rückgängig';

  @override
  String get skRedo => 'Wiederholen';

  @override
  String get skDeleteSelection => 'Auswahl löschen';

  @override
  String get skDuplicate => 'Duplizieren';

  @override
  String get skArrange => 'Anordnen';

  @override
  String get skZToFront => 'In den Vordergrund';

  @override
  String get skZForward => 'Eine Ebene nach vorn';

  @override
  String get skZBackward => 'Eine Ebene nach hinten';

  @override
  String get skZToBack => 'In den Hintergrund';

  @override
  String get skAlignAndDistribute => 'Ausrichten und verteilen';

  @override
  String get skAlignLeft => 'Linksbündig';

  @override
  String get skAlignCenterX => 'Horizontal zentrieren';

  @override
  String get skAlignRight => 'Rechtsbündig';

  @override
  String get skAlignTop => 'Oben ausrichten';

  @override
  String get skAlignMiddle => 'Vertikal zentrieren';

  @override
  String get skAlignBottom => 'Unten ausrichten';

  @override
  String get skDistributeH => 'Horizontal verteilen';

  @override
  String get skDistributeV => 'Vertikal verteilen';

  @override
  String get skFitToContent => 'An Inhalt anpassen';

  @override
  String get skZoom100 => 'Auf 100 % zoomen';

  @override
  String get skLayers => 'Ebenen';

  @override
  String get skAddLayer => 'Ebene hinzufügen';

  @override
  String skLayerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Elemente',
      one: '1 Element',
      zero: 'Keine Elemente',
    );
    return '$_temp0';
  }

  @override
  String get skHideLayer => 'Ausblenden';

  @override
  String get skShowLayer => 'Einblenden';

  @override
  String get skLockLayer => 'Sperren';

  @override
  String get skUnlockLayer => 'Entsperren';

  @override
  String get skUntitled => 'Unbenannte Skizze';

  @override
  String skLayerName(int number) {
    return 'Ebene $number';
  }

  @override
  String skFrameTitle(int number) {
    return 'Rahmen $number';
  }

  @override
  String get skLossyTitle => 'Einige Bilder können nicht angezeigt werden';

  @override
  String skLossyMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Bilder fehlen',
      one: '1 Bild fehlt',
    );
    return '$_temp0';
  }

  @override
  String skLossyDamaged(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Bilder sind beschädigt',
      one: '1 Bild ist beschädigt',
    );
    return '$_temp0';
  }

  @override
  String skLossyBoth(String first, String second) {
    return '$first und $second';
  }

  @override
  String skLossyMessage(String parts) {
    return '$parts. Sie werden unverändert gespeichert (Verweise und beschädigte Daten bleiben erhalten), es geht also nichts verloren, sie zeigen aber weiterhin Platzhalter.';
  }

  @override
  String get skLossyConfirm => 'Trotzdem speichern';

  @override
  String get skActiveLayerMissing => 'Die aktive Ebene gibt es nicht mehr.';

  @override
  String skLayerLocked(String layer) {
    return 'Ebene „$layer“ ist gesperrt. Entsperren Sie sie oder wählen Sie eine andere Ebene zum Zeichnen.';
  }

  @override
  String skLayerHidden(String layer) {
    return 'Ebene „$layer“ ist ausgeblendet. Blenden Sie sie ein oder wählen Sie eine andere Ebene zum Zeichnen.';
  }

  @override
  String get skSelectOneFrame =>
      'Wählen Sie einen Rahmen zusammen mit den Elementen aus, die hinzugefügt werden sollen.';

  @override
  String get skElementLocked => 'Dieses Element ist gesperrt.';

  @override
  String get skImageMissing =>
      'Ein Bild fehlt. Sein Platzhalter bleibt erhalten; nichts wurde entfernt.';

  @override
  String get skImageDamaged =>
      'Ein Bild ist beschädigt. Sein Platzhalter bleibt erhalten; nichts wurde entfernt.';

  @override
  String skConnectorEnds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count Verbinderenden sind an Objekte gebunden, die fehlen oder keine Verbinder aufnehmen können; sie werden an der zuletzt bekannten Position gezeichnet und bleiben erhalten.',
      one:
          '1 Verbinderende ist an ein Objekt gebunden, das fehlt oder keine Verbinder aufnehmen kann; es wird an der zuletzt bekannten Position gezeichnet und bleibt erhalten.',
    );
    return '$_temp0';
  }

  @override
  String skConnectorValues(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count Verbinderstil-Werte werden von dieser Version nicht unterstützt; der Standard wird angezeigt, das Original bleibt beim Speichern erhalten.',
      one:
          '1 Verbinderstil-Wert wird von dieser Version nicht unterstützt; der Standard wird angezeigt, das Original bleibt beim Speichern erhalten.',
    );
    return '$_temp0';
  }

  @override
  String get skRejNotFound => 'Dieses Element gibt es nicht mehr.';

  @override
  String get skRejAlreadyExists =>
      'Ein Element mit dieser Kennung gibt es bereits.';

  @override
  String get skRejInsideGroup =>
      'Dieses Element ist in einer Gruppe. Heben Sie zuerst die Gruppierung auf.';

  @override
  String get skRejNotTopLevel =>
      'Das funktioniert nur bei Elementen, die nicht in einer Gruppe sind.';

  @override
  String get skRejConnectorsTopLevel =>
      'Verbinder können nicht in eine Gruppe gelegt werden.';

  @override
  String get skRejCannotAttach =>
      'Verbinder lassen sich nur an Formen, Text, Haftnotizen und Bilder anheften.';

  @override
  String get skRejInvalidAnchor =>
      'Dieser Punkt kann nicht zum Anheften eines Verbinders verwendet werden.';

  @override
  String get skRejNoGeometry =>
      'Dieses Element hat keine Kontur, mit der gearbeitet werden kann.';

  @override
  String get skRejNotALine =>
      'Das funktioniert nur bei geraden Linien und Pfeilen.';

  @override
  String get skRejEndpointsCoincide =>
      'Die beiden Enden dürfen nicht am selben Punkt liegen.';

  @override
  String get skRejNotFinite =>
      'Diese Position liegt außerhalb der Zeichenfläche.';

  @override
  String get skRejWouldFlip => 'Die Form kann nicht kleiner als nichts werden.';

  @override
  String get skRejRotatedNonUniform =>
      'Gedrehte Elemente lassen sich nur proportional skalieren.';

  @override
  String get skRejFrameNotRotatable => 'Rahmen lassen sich nicht drehen.';

  @override
  String get skRejNotAFrame => 'Wählen Sie dafür einen Rahmen.';

  @override
  String get skRejFrameInFrame =>
      'Ein Rahmen kann nicht in einen anderen Rahmen gelegt werden.';

  @override
  String get skRejAlreadyInFrame => 'Dieses Element ist bereits im Rahmen.';

  @override
  String get skRejNotInFrame => 'Dieses Element ist in keinem Rahmen.';

  @override
  String get skRejFrameNeedsSize =>
      'Ziehen Sie, um dem Rahmen eine Größe zu geben.';

  @override
  String get skRejNothingSelected => 'Wählen Sie zuerst etwas aus.';

  @override
  String get skRejNoExtent => 'Die Auswahl hat keine Größe.';

  @override
  String get skRejGroupNeedsTwo =>
      'Wählen Sie mindestens zwei Elemente zum Gruppieren aus.';

  @override
  String get skRejDifferentLayers =>
      'Die ausgewählten Elemente liegen auf verschiedenen Ebenen.';

  @override
  String get skRejNotAGroup => 'Das ist keine Gruppe.';

  @override
  String get skRejNothingToDuplicate => 'Es gibt nichts zu duplizieren.';

  @override
  String get skRejAlignNeedsTwo =>
      'Wählen Sie mindestens zwei Elemente zum Ausrichten aus.';

  @override
  String get skRejDistributeNeedsThree =>
      'Wählen Sie mindestens drei Elemente zum Verteilen aus.';

  @override
  String get skRejLastLayer => 'Die letzte Ebene kann nicht entfernt werden.';

  @override
  String get skRejInvalid => 'Diese Änderung konnte nicht vorgenommen werden.';

  @override
  String skImportTooLarge(String size, String limit) {
    return 'Das Bild ist $size MB groß; das Limit liegt bei $limit MB.';
  }

  @override
  String get skImportType =>
      'Diese Datei ist kein PNG-, JPEG-, WebP- oder GIF-Bild.';

  @override
  String get skImportHeader =>
      'Das Bild konnte nicht gelesen werden; die Datei ist möglicherweise beschädigt.';

  @override
  String skImportPixels(String width, String height, String limit) {
    return 'Das Bild ist $width x $height Pixel groß; das Limit liegt bei $limit Pixeln pro Seite.';
  }

  @override
  String get skPlaceholderMissing => 'Bild fehlt';

  @override
  String get skPlaceholderDamaged => 'Bild beschädigt';

  @override
  String get skPlaceholderUnreadable => 'Bild nicht lesbar';

  @override
  String skImageNotExported(String id) {
    return 'Ein Bild konnte nicht gezeichnet werden ($id); stattdessen wurde ein Platzhalter gezeichnet.';
  }

  @override
  String get skCanvasLabel => 'Skizzenfläche';

  @override
  String get skTextEditorLabel => 'Text';

  @override
  String get skThisDeviceOnly => 'Nur auf diesem Gerät';

  @override
  String get skNeedsUpdate =>
      'Diese Skizze wurde von einer neueren Version von LifeFlow gespeichert. Aktualisieren Sie LifeFlow, um sie zu öffnen; sie bleibt unverändert erhalten.';

  @override
  String get skFileMissing =>
      'Die Datei dieser Skizze ist nicht auf diesem Gerät oder kann nicht gelesen werden.';

  @override
  String get skReasonAutosave => 'Automatisch gespeichert';

  @override
  String get skNotSavedBanner => 'Nicht gespeichert: Einige Bilder fehlen.';

  @override
  String get skExportPng => 'Als PNG exportieren';

  @override
  String get skExportSkch => 'Als Sketch-Datei exportieren';

  @override
  String get skExportSizeTitle => 'Größe wählen';

  @override
  String skExportSize(String scale, int width, int height) {
    return '$scale× · $width × $height px';
  }

  @override
  String skExportTooBig(int limit, int side) {
    return 'Zu groß: mehr als $side px je Seite oder $limit MB Pixel';
  }

  @override
  String get skExportEmpty => 'Nichts zu exportieren: Die Skizze ist leer.';

  @override
  String get skExportFailed => 'Der Export war nicht möglich.';

  @override
  String get skExportBigTitle => 'Eine große Datei';

  @override
  String skExportBigBody(int mb) {
    return 'Diese Datei wird etwa $mb MB groß. Sie wird im Speicher erstellt und kann dauern. Fortfahren?';
  }

  @override
  String get skExportContinue => 'Exportieren';

  @override
  String skExportFileTooBig(int limit, int mb) {
    return 'Zu groß zum Exportieren: etwa $mb MB; höchstens $limit MB.';
  }

  @override
  String get dataPreparingExport => 'Export wird vorbereitet …';

  @override
  String get dataReadingFile => 'Datei wird gelesen …';

  @override
  String get dataRestoring => 'Wird wiederhergestellt …';

  @override
  String get dataExportBigTitle => 'Ein großer Export';

  @override
  String dataExportBigBody(int mb) {
    return 'Dieser Export wird etwa $mb MB groß. Er wird zuerst auf diesem Gerät geschrieben und dann dorthin kopiert, wo du ihn speicherst. Fortfahren?';
  }

  @override
  String dataExportOverLimit(int limit, int mb) {
    return 'Dieser Export wird etwa $mb MB groß, mehr als die $limit MB, die eine Wiederherstellung annimmt. Du kannst ihn speichern, aber diese Version kann ihn nicht wiederherstellen. Fortfahren?';
  }

  @override
  String get syReviewSketch =>
      'Beide Geräte haben diese Zeichnung geändert. Die neuere wird gezeigt; die andere bleibt im Verlauf der Skizze als Konfliktkopie.';

  @override
  String get syFilesNoRoomTitle => 'Kein Platz auf dem Server für Zeichnungen';

  @override
  String get syFilesNoRoomBody =>
      'Der Speicher des Servers ist voll. Skizzen bleiben auf diesem Gerät und warten; alles andere wird synchronisiert. Endgültig gelöschte Skizzen verlassen den Server 30 Tage später, oder ein größerer Tarif gibt mehr Platz.';

  @override
  String get syFilesUnreachableTitle => 'Zeichnungen warten auf das Senden';

  @override
  String get syFilesUnreachableBody =>
      'Der Dateispeicher des Servers war nicht erreichbar. Skizzen bleiben auf diesem Gerät und gehen bei der nächsten Synchronisierung; alles andere wurde synchronisiert.';

  @override
  String get syFilesFailedTitle =>
      'Der Server hat keine Zeichnungen angenommen';

  @override
  String get syFilesFailedBody =>
      'Er ist vielleicht noch nicht für Dateien eingerichtet. Skizzen bleiben auf diesem Gerät und warten; alles andere wird synchronisiert.';

  @override
  String syFilesRoom(String used) {
    return 'Zeichnungen auf dem Server: $used';
  }

  @override
  String get syFilesRoomHint =>
      'Ein kostenloser Tarif fasst insgesamt 1 GB an Dateien.';

  @override
  String get syFilesRoomNearlyFull =>
      'Fast voll: Ein kostenloser Tarif fasst insgesamt 1 GB an Dateien. Löschen Sie Skizzen, die Sie nicht mehr brauchen, um Platz zu schaffen.';

  @override
  String get navGoals => 'Ziele';

  @override
  String get navSettings => 'Einstellungen';

  @override
  String get navProfiles => 'Profile';

  @override
  String get habitsAdd => 'Habit hinzufügen';

  @override
  String get habitsNew => 'Neues Habit';

  @override
  String get habitsLoadError => 'Habits konnten nicht geladen werden.';

  @override
  String get habitsLoading => 'Habits werden geladen';

  @override
  String get habitsEmpty =>
      'Noch keine Habits. Mit + eines hinzufügen oder das Menü einer Aufgabe öffnen und „Habit und Ziel…“ wählen.';

  @override
  String get habitsNoRepeat => 'Keine Wiederholung';

  @override
  String habitsAddMeasurement(Object title) {
    return 'Messwert für $title hinzufügen';
  }

  @override
  String get resultsTitle => 'Gemessene Aufgaben, die Sie selbst abhaken';

  @override
  String get resultsHint =>
      'Was für jeden Zeitraum gespeichert wird. Zeiträume, die nach einer Änderung enden, folgen ihr; bereits Gespeichertes bleibt.';

  @override
  String get resultsTarget => 'Nach dem Ziel bewerten';

  @override
  String get resultsTargetHint => 'Erreicht, nicht erreicht oder keine Daten.';

  @override
  String get resultsTick => 'Das Abhaken zählen';

  @override
  String get resultsTickHint => 'Erledigt, wenn abgehakt, sonst verpasst.';

  @override
  String get resultsCouldNotLoad =>
      'Diese Einstellung konnte nicht geladen werden.';

  @override
  String get calNewAllDayEvent => 'Neuer ganztägiger Termin';

  @override
  String get apDragHandles => 'Ziehgriffe';

  @override
  String get apDragHandlesHint =>
      'In der Übersicht. Ohne sie eine Zeile gedrückt halten, um sie zu verschieben.';

  @override
  String get apAuto => 'Automatisch';

  @override
  String get apAlways => 'Immer';

  @override
  String get apNever => 'Nie';

  @override
  String get apFont => 'Schriftart';

  @override
  String get apFontSystem => 'System';

  @override
  String get apTextSize => 'Textgröße';

  @override
  String apTextSizeValue(int percent) {
    return '$percent %';
  }

  @override
  String get apTextSizeHint => 'Zusätzlich zur Textgröße des Geräts.';

  @override
  String get tpTitle => 'Aufgabe';

  @override
  String get tpGone => 'Diese Aufgabe existiert nicht mehr.';

  @override
  String get tpFocus => 'Fokus';

  @override
  String get tpTrash => 'In den Papierkorb';

  @override
  String get tpRename => 'Umbenennen';

  @override
  String tpUnder(Object title) {
    return 'Unteraufgabe von $title';
  }

  @override
  String get tpList => 'Liste';

  @override
  String get tpColour => 'Farbe';

  @override
  String get tpNotes => 'Notizen';

  @override
  String get tpNotesHint => 'Notizen hinzufügen';

  @override
  String get tpSaveNotes => 'Notizen speichern';

  @override
  String get tpPlan => 'Planung';

  @override
  String get tpSchedule => 'Zeitplan und Erinnerungen';

  @override
  String get tpNotScheduled => 'Nicht geplant';

  @override
  String get tpNotTracked => 'Nicht verfolgt';

  @override
  String get tpSubtasks => 'Unteraufgaben';

  @override
  String get sySync => 'Synchronisierung';

  @override
  String get sySyncOff => 'Aus · die Daten bleiben auf diesem Gerät';

  @override
  String get syUpToDate => 'Synchronisiert';

  @override
  String syUpToDateAt(Object time) {
    return 'Synchronisiert $time';
  }

  @override
  String get syNotSyncedYet => 'Noch nicht synchronisiert';

  @override
  String get sySyncing => 'Synchronisierung läuft…';

  @override
  String syWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Änderungen zu senden',
      one: '1 Änderung zu senden',
    );
    return '$_temp0';
  }

  @override
  String get syOffline => 'Server nicht erreichbar · neuer Versuch folgt';

  @override
  String get sySignedOut => 'Abgemeldet · zum Synchronisieren anmelden';

  @override
  String get syUpdateNeeded =>
      'LifeFlow aktualisieren, um weiter zu synchronisieren';

  @override
  String get syKeyChanged =>
      'Auf einem anderen Gerät neu eingerichtet · Synchronisierung aus- und wieder einschalten';

  @override
  String get syWorkspaceGone => 'Die synchronisierte Kopie wurde gelöscht';

  @override
  String get syNotYours =>
      'Dieses Konto kann dieses Profil nicht synchronisieren';

  @override
  String get syFailed =>
      'Synchronisierung fehlgeschlagen · neuer Versuch folgt';

  @override
  String syReviewsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Änderungen zu prüfen',
      one: '1 Änderung zu prüfen',
    );
    return '$_temp0';
  }

  @override
  String syStatusAndReviews(Object status, Object reviews) {
    return '$status · $reviews';
  }

  @override
  String get sySyncThisProfile => 'Dieses Profil synchronisieren';

  @override
  String get sySyncThisProfileHint =>
      'Hält dieses Profil auf allen Geräten mit diesem Konto gleich. Ende-zu-Ende-verschlüsselt: Der Server kann die Daten nicht lesen.';

  @override
  String get syNotAvailable =>
      'Die Synchronisierung ist in dieser Version von LifeFlow nicht verfügbar.';

  @override
  String get sySignInFirst =>
      'Bei einem Konto anmelden, um dieses Profil zu synchronisieren.';

  @override
  String get syLockedProfile =>
      'Abgemeldet. Erneut anmelden, um dieses Profil zu synchronisieren.';

  @override
  String get syOpenProfiles => 'Profile öffnen';

  @override
  String get sySyncNow => 'Jetzt synchronisieren';

  @override
  String get syWhenToSync => 'Wann synchronisieren';

  @override
  String get syAutomatic => 'Automatisch';

  @override
  String get syAutomaticHint =>
      'Beim Öffnen der App, einige Sekunden nach einer Änderung und alle paar Minuten, solange sie geöffnet ist';

  @override
  String get syOnlySyncNow => 'Nur bei Tipp auf „Jetzt synchronisieren“';

  @override
  String get syOnlySyncNowHint =>
      'Es wird nichts gesendet oder empfangen, bis darauf getippt wird';

  @override
  String get syUndoJoin => 'Beitritt rückgängig machen';

  @override
  String get syUndoJoinHint =>
      'Setzt dieses Gerät auf den Stand vor dem Beitritt zurück. Bereits Gesendetes bleibt auf den anderen Geräten.';

  @override
  String get syUndoJoinTitle => 'Beitritt rückgängig machen?';

  @override
  String get syUndoJoinBody =>
      'Dieses Gerät kehrt zu seinen Daten von vor dem Beitritt zurück, und die Synchronisierung wird ausgeschaltet. Bereits Gesendetes bleibt auf den anderen Geräten.';

  @override
  String get syUndo => 'Rückgängig';

  @override
  String get syUndone =>
      'Dieses Gerät ist wieder auf dem Stand vor dem Beitritt.';

  @override
  String get syTurnOffTitle => 'Synchronisierung ausschalten?';

  @override
  String get syTurnOffBody =>
      'Dieses Gerät synchronisiert dieses Profil nicht mehr. Die Daten bleiben hier, und die anderen Geräte behalten ihre Kopien.';

  @override
  String get syTurnOff => 'Ausschalten';

  @override
  String get syTurnedOff =>
      'Synchronisierung ist aus. Die Daten bleiben auf diesem Gerät.';

  @override
  String get syDeleteServer => 'Meine Daten vom Server löschen';

  @override
  String get syDeleteServerHint =>
      'Entfernt die synchronisierte Kopie. Die Daten auf diesem Gerät bleiben.';

  @override
  String get syDeleteServerTitle => 'Daten vom Server löschen?';

  @override
  String get syDeleteServerBody =>
      'Die verschlüsselte Kopie auf dem Server wird gelöscht, und die Synchronisierung wird ausgeschaltet. Dieses Gerät behält seine Daten. Die anderen Geräte behalten ihre, können aber nicht mehr synchronisieren.';

  @override
  String get syDelete => 'Löschen';

  @override
  String get syDeleted => 'Die Daten wurden vom Server gelöscht.';

  @override
  String get syUpdateTitle => 'LifeFlow aktualisieren';

  @override
  String get syUpdateBody =>
      'Ein anderes Gerät verwendet ein neueres LifeFlow. Dieses Gerät sendet weiterhin seine Änderungen, kann die neueren aber erst nach einem Update übernehmen.';

  @override
  String get syKeyChangedTitle => 'Synchronisierung wurde neu eingerichtet';

  @override
  String get syKeyChangedBody =>
      'Ein anderes Gerät hat die Synchronisierung mit einem neuen Schlüssel neu eingerichtet. Die Synchronisierung hier ausschalten und dann mit dem neuen Wiederherstellungsschlüssel oder der neuen Passphrase einschalten.';

  @override
  String get syWorkspaceGoneTitle => 'Die synchronisierte Kopie wurde gelöscht';

  @override
  String get syWorkspaceGoneBody =>
      'Die synchronisierte Kopie dieses Profils wurde vom Server gelöscht. Die Synchronisierung hier ausschalten. Beim erneuten Einschalten beginnt eine neue synchronisierte Kopie.';

  @override
  String get syReviewsTitle => 'Zu prüfende Änderungen';

  @override
  String get syNoReviews => 'Nichts zu prüfen.';

  @override
  String get syReviewChanged =>
      'Auf zwei Geräten geändert. Die neuere Änderung wurde behalten.';

  @override
  String get syReviewDeleted =>
      'Auf einem Gerät gelöscht und auf einem anderen bearbeitet. Der Eintrag liegt mit den Änderungen im Papierkorb: Zum Zurückholen aus dem Papierkorb wiederherstellen.';

  @override
  String get syReviewUnreadable =>
      'Eine Änderung, die diese Version von LifeFlow nicht lesen kann.';

  @override
  String get syKeptValue => 'Behalten';

  @override
  String get syOtherValue => 'Die andere Änderung';

  @override
  String get syEmptyValue => '(leer)';

  @override
  String get syKeepThis => 'Diese behalten';

  @override
  String get syTakeOther => 'Andere übernehmen';

  @override
  String get syDismiss => 'OK';

  @override
  String syRecordKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'task': 'Aufgabe',
        'event': 'Termin',
        'taskList': 'Liste',
        'calendar': 'Kalender',
        'schedule': 'Zeitplan',
        'reminder': 'Erinnerung',
        'exception': 'Änderung an einem Einzeltermin',
        'goal': 'Ziel',
        'milestone': 'Meilenstein',
        'goalLink': 'Zielverknüpfung',
        'focusSession': 'Fokussitzung',
        'periodResult': 'Habit-Ergebnis',
        'workspaceSettings': 'Einstellungen',
        'document': 'Dokument',
        'documentRevision': 'Dokumentversion',
        'documentLink': 'Dokumentlink',
        'aiSession': 'Assistent-Sitzung',
        'aiMessage': 'Assistent-Nachricht',
        'aiProposal': 'Assistent-Vorschlag',
        'sketch': 'Skizze',
        'other': 'Eintrag',
      },
    );
    return '$_temp0';
  }

  @override
  String syRecordOf(Object kind, Object title) {
    return '$kind: $title';
  }

  @override
  String get syTurnOnTitle => 'Synchronisierung einschalten';

  @override
  String get syChecking => 'Konto wird geprüft…';

  @override
  String get syTryAgain => 'Erneut versuchen';

  @override
  String get syProtectTitle => 'Wie sollen die Daten geschützt werden?';

  @override
  String get syProtectBody =>
      'Die Daten werden auf diesem Gerät verschlüsselt, bevor sie gesendet werden. Um sie auf einem anderen Gerät zu öffnen, ist eine dieser Möglichkeiten nötig. Geht sie verloren, kann die synchronisierte Kopie nicht mehr geöffnet werden, auch nicht von uns.';

  @override
  String get syUseRecoveryKey => 'Wiederherstellungsschlüssel (empfohlen)';

  @override
  String get syUseRecoveryKeyHint =>
      '24 Wörter, automatisch erzeugt. Aufschreiben oder speichern.';

  @override
  String get syUsePassphrase => 'Passphrase';

  @override
  String get syUsePassphraseHint =>
      'Ein langer selbst gewählter Satz mit mindestens 12 Zeichen.';

  @override
  String get syYourRecoveryKey => 'Ihr Wiederherstellungsschlüssel';

  @override
  String get syRecoveryKeyBody =>
      'Diese 24 Wörter der Reihe nach aufschreiben oder in einer Datei speichern und sicher aufbewahren. Sie werden benötigt, um ein weiteres Gerät zu synchronisieren.';

  @override
  String get syRecoveryKeyQr => 'QR-Code des Wiederherstellungsschlüssels';

  @override
  String get sySaveToFile => 'In Datei speichern';

  @override
  String get sySaved => 'Gespeichert.';

  @override
  String get syRecoveryKeyFileHeader =>
      'LifeFlow-Wiederherstellungsschlüssel. Sicher aufbewahren: Wer ihn und das Konto besitzt, kann die synchronisierten Daten lesen.';

  @override
  String get syNext => 'Weiter';

  @override
  String get syBack => 'Zurück';

  @override
  String get syConfirmKeyTitle => 'Wiederherstellungsschlüssel bestätigen';

  @override
  String syConfirmKeyBody(int first, int second) {
    return 'Wort $first und $second des Wiederherstellungsschlüssels eingeben.';
  }

  @override
  String syWordN(int n) {
    return 'Wort $n';
  }

  @override
  String get syTurnOn => 'Synchronisierung einschalten';

  @override
  String get syChoosePassphrase => 'Passphrase wählen';

  @override
  String get syPassphrase => 'Passphrase';

  @override
  String get syRepeatPassphrase => 'Passphrase wiederholen';

  @override
  String get syPassphraseHint =>
      'Mindestens 12 Zeichen. Einige unzusammenhängende Wörter sind leicht zu merken und schwer zu erraten.';

  @override
  String get syPassphrasesDiffer =>
      'Die beiden Passphrasen stimmen nicht überein.';

  @override
  String get syJoinTitle => 'Synchronisierten Daten beitreten';

  @override
  String get syJoinBody =>
      'Dieses Konto synchronisiert bereits von einem anderen Gerät. Die Daten entsperren:';

  @override
  String get syRecoveryKey => 'Wiederherstellungsschlüssel';

  @override
  String get syRecoveryKeyHint => 'Die 24 Wörter, durch Leerzeichen getrennt';

  @override
  String get syJoinWhat => 'Und die Daten, die schon auf diesem Gerät sind?';

  @override
  String get syJoinMerge =>
      'Zu den synchronisierten Daten hinzufügen (empfohlen)';

  @override
  String get syJoinMergeHint =>
      'Beides bleibt erhalten: die Daten dieses Geräts und die des Kontos.';

  @override
  String get syJoinReplace => 'Nur die synchronisierten Daten verwenden';

  @override
  String get syJoinReplaceHint =>
      'Die Daten dieses Geräts werden zuerst in einer Datei gesichert und dann ersetzt. Das lässt sich rückgängig machen.';

  @override
  String get syJoin => 'Beitreten';

  @override
  String get syTurnedOn => 'Synchronisierung ist an.';

  @override
  String get syJoined => 'Dieses Gerät synchronisiert jetzt mit dem Konto.';

  @override
  String get syExportSaved =>
      'Die früheren Daten dieses Geräts wurden in einer Datei gespeichert.';

  @override
  String get syExportNotSaved =>
      'Die früheren Daten dieses Geräts wurden nicht in einer Datei gespeichert. Der Beitritt lässt sich weiterhin rückgängig machen.';

  @override
  String syProblem(String problem) {
    String _temp0 = intl.Intl.selectLogic(
      problem,
      {
        'offline':
            'Server nicht erreichbar. Verbindung prüfen und erneut versuchen.',
        'signedOut': 'Sie sind abgemeldet. Unter „Profile“ erneut anmelden.',
        'notYours': 'Dieses Konto kann dieses Profil nicht synchronisieren.',
        'recoveryKeyNotConfirmed':
            'Die Wörter stimmen nicht überein. Wörter an diesen Positionen prüfen.',
        'recoveryKeyInvalid':
            'Das ist kein gültiger Wiederherstellungsschlüssel.',
        'wrongRecoveryKey':
            'Dieser Wiederherstellungsschlüssel öffnet die Daten dieses Kontos nicht.',
        'wrongPassphrase':
            'Diese Passphrase öffnet die Daten dieses Kontos nicht.',
        'passphraseTooShort': 'Mindestens 12 Zeichen verwenden.',
        'passphraseTooCommon':
            'Diese Passphrase ist zu gebräuchlich. Eine andere wählen.',
        'alreadyOn': 'Die Synchronisierung ist bereits an.',
        'notOn': 'Die Synchronisierung ist aus.',
        'nothingToUndo': 'Es gibt nichts rückgängig zu machen.',
        'reviewGone':
            'Das wurde bereits abgeschlossen, oder der Eintrag existiert nicht mehr.',
        'other': 'Etwas ist schiefgelaufen. Erneut versuchen.',
      },
    );
    return '$_temp0';
  }

  @override
  String get spSpaces => 'Spaces';

  @override
  String get spPersonal => 'Persönlich';

  @override
  String get spNewSpace => 'Neuer Space…';

  @override
  String get spJoinSpace => 'Mit Code beitreten…';

  @override
  String spChooseSpace(String name) {
    return 'Spaces: $name';
  }

  @override
  String get spUnnamed => 'Ein gemeinsamer Space';

  @override
  String spRole(String role) {
    String _temp0 = intl.Intl.selectLogic(
      role,
      {
        'owner': 'Eigentümer',
        'editor': 'Bearbeiter',
        'viewer': 'Betrachter',
        'other': 'Mitglied',
      },
    );
    return '$_temp0';
  }

  @override
  String spPeople(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Personen',
      one: '1 Person',
    );
    return '$_temp0';
  }

  @override
  String get spViewOnly => 'Nur Ansicht';

  @override
  String get spLeftCopy =>
      'Eine schreibgeschützte Kopie: Sie sind nicht mehr in diesem Space';

  @override
  String get spLeftExport =>
      'Sie sind nicht mehr in diesem Space. Eine Kopie exportieren und ihn dann entfernen.';

  @override
  String spBarLabel(String name, String details) {
    return '$name, $details. Space-Details';
  }

  @override
  String get spSpaceName => 'Name des Spaces';

  @override
  String get spCreate => 'Erstellen';

  @override
  String get spCreated =>
      'Der Space ist bereit. In den Details jemanden einladen.';

  @override
  String get spJoinTitle => 'Einem Space beitreten';

  @override
  String get spJoinHint => 'Der erhaltene Code oder Link lifeflow://join/';

  @override
  String get spJoinNameHint => 'Woran die anderen im Space Sie erkennen';

  @override
  String get spJoinNameNeeded =>
      'Namen eingeben: Die anderen im Space erkennen Sie daran.';

  @override
  String get spLook => 'Ansehen';

  @override
  String spInvitedAs(String role) {
    return 'Sie sind eingeladen als $role.';
  }

  @override
  String get spJoinApproveNote =>
      'Der Eigentümer lässt Sie nach Ihrer Anfrage hinein. Bis dahin sehen Sie nichts vom Space.';

  @override
  String get spJoinAtOnceNote => 'Sie sind direkt nach dem Beitritt drin.';

  @override
  String get spRulesTitle => 'Regeln des Spaces';

  @override
  String spLeaveRuleText(String rule) {
    String _temp0 = intl.Intl.selectLogic(
      rule,
      {
        'disappear':
            'Wer den Space verlässt oder entfernt wird, dem verschwindet er von den Geräten.',
        'disappearWithExport':
            'Wer den Space verlässt oder entfernt wird, kann zuvor eine Kopie exportieren; danach verschwindet er von den Geräten.',
        'keepReadOnly':
            'Wer den Space verlässt oder entfernt wird, behält eine schreibgeschützte Kopie des bisherigen Inhalts.',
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
        'ownerOnly': 'Nur der Eigentümer kann den Space exportieren.',
        'everyMember': 'Jedes Mitglied kann den Space exportieren.',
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
        'approve': 'Der Eigentümer genehmigt, wer beitritt.',
        'joinAtOnce': 'Personen treten sofort mit einem Code bei.',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String get spCannotEnforce =>
      'LifeFlow hält diese Regeln ein, aber jede Person im Space kann während der Mitgliedschaft alles lesen sowie Screenshots machen oder es von Hand kopieren.';

  @override
  String get spJoin => 'Beitreten';

  @override
  String get spAskedToJoin =>
      'Beitritt angefragt. Der Eigentümer lässt Sie hinein.';

  @override
  String get spJoined => 'Sie sind im Space.';

  @override
  String spProblem(String problem) {
    String _temp0 = intl.Intl.selectLogic(
      problem,
      {
        'notSignedIn': 'Zuerst bei einem Konto anmelden (Profile).',
        'syncOff':
            'Zuerst die Synchronisierung einschalten (Einstellungen → Synchronisierung): Sie enthält die Schlüssel der Spaces.',
        'offline':
            'Server nicht erreichbar. Verbindung prüfen und erneut versuchen.',
        'notAllowed': 'Ihre Rolle in diesem Space erlaubt das nicht.',
        'noSuchInvitation':
            'Dieser Code ist ungültig: Er wurde verwendet, widerrufen oder ist abgelaufen.',
        'alreadyMember': 'Sie sind bereits in diesem Space.',
        'spaceFull': 'Dieser Space hat bereits 10 Mitglieder.',
        'tooManySpaces': 'Sie sind bereits in 10 Spaces.',
        'ownerMustHandOver':
            'Vor dem Verlassen jemand anderen zum Eigentümer machen.',
        'changedSinceShown':
            'Seit der Anzeige hat sich etwas geändert. Erneut ansehen.',
        'cannotMove': 'Das lässt sich nicht verschieben.',
        'exportNotAllowed':
            'Die Exportregel des Spaces erlaubt Ihnen den Export nicht.',
        'other': 'Etwas ist schiefgelaufen. Erneut versuchen.',
      },
    );
    return '$_temp0';
  }

  @override
  String get spDetails => 'Space-Details';

  @override
  String get spRename => 'Space umbenennen';

  @override
  String get spYourName => 'Ihr Name in diesem Space';

  @override
  String get spYourNameHint => 'Wird den anderen Mitgliedern angezeigt';

  @override
  String get spMembers => 'Mitglieder';

  @override
  String get spWaiting => 'Beitrittsanfragen';

  @override
  String get spApprove => 'Hineinlassen';

  @override
  String get spTurnDown => 'Ablehnen';

  @override
  String get spRemove => 'Aus dem Space entfernen';

  @override
  String spRemoveConfirm(String name) {
    return '$name entfernen? Die Person kann den Space nicht mehr öffnen; was auf ihren Geräten bleibt, bestimmt die Austrittsregel des Spaces.';
  }

  @override
  String spMakeRole(String role) {
    return 'Zu $role machen';
  }

  @override
  String get spHandOver => 'Zum Eigentümer machen';

  @override
  String spHandOverConfirm(String name) {
    return '$name zum Eigentümer machen? Sie werden Bearbeiter.';
  }

  @override
  String spYou(String name) {
    return '$name (Sie)';
  }

  @override
  String get spSomeone => 'Ein Mitglied';

  @override
  String spMemberActions(String name) {
    return 'Aktionen für $name';
  }

  @override
  String get spInvite => 'Jemanden einladen';

  @override
  String get spInviteRole => 'Als';

  @override
  String get spInviteKind => 'Wie die Person beitritt';

  @override
  String get spInviteApprove => 'Ich genehmige den Beitritt';

  @override
  String get spInviteAtOnce => 'Sofort beitreten';

  @override
  String get spInviteAtOnceWarning =>
      'Wer diesen Code vor der Verwendung erhält, kann beitreten. Nur an die vorgesehene Person senden.';

  @override
  String get spInviteMake => 'Einladung erstellen';

  @override
  String get spInviteReady =>
      'Dies über einen beliebigen Messenger an die Person senden';

  @override
  String get spInviteCode => 'Code';

  @override
  String get spInviteLink => 'Link';

  @override
  String get spCopy => 'Kopieren';

  @override
  String get spCopied => 'Kopiert.';

  @override
  String get spInviteQr => 'QR-Code der Einladung';

  @override
  String get spInviteOnce => 'Für eine Person, 7 Tage gültig.';

  @override
  String get spOpenInvitations => 'Offene Einladungen';

  @override
  String spInvitationLine(String role, String kind, String date) {
    return '$role · $kind · bis $date';
  }

  @override
  String get spCancelInvitation => 'Einladung widerrufen';

  @override
  String get spRules => 'Regeln';

  @override
  String get spRuleLeave => 'Wenn jemand austritt';

  @override
  String spRuleLeaveOption(String rule) {
    String _temp0 = intl.Intl.selectLogic(
      rule,
      {
        'disappear': 'Der Space verschwindet',
        'disappearWithExport': 'Zuvor Export möglich',
        'keepReadOnly': 'Schreibgeschützte Kopie bleibt',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String get spRuleExport => 'Wer exportieren darf';

  @override
  String spRuleExportOption(String rule) {
    String _temp0 = intl.Intl.selectLogic(
      rule,
      {
        'ownerOnly': 'Nur der Eigentümer',
        'everyMember': 'Jedes Mitglied',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String get spRuleInvite => 'Einladungen standardmäßig';

  @override
  String spRulesChanged(String name) {
    return 'Der Eigentümer hat die Regeln von $name geändert.';
  }

  @override
  String get spGotIt => 'Verstanden';

  @override
  String get spExport => 'Kopie exportieren';

  @override
  String get spExported => 'Gespeichert.';

  @override
  String get spLeave => 'Space verlassen';

  @override
  String spLeaveConfirm(String name) {
    return '$name verlassen?';
  }

  @override
  String get spDelete => 'Space für alle löschen';

  @override
  String spDeleteConfirm(String name) {
    return '$name für alle löschen? Niemand kann ihn dann noch öffnen.';
  }

  @override
  String get spForget => 'Diese Kopie entfernen';

  @override
  String get spMoveTo => 'In einen Space verschieben…';

  @override
  String get spMoveOut => 'Nach Persönlich verschieben…';

  @override
  String get spPickSpace => 'In welchen Space verschieben?';

  @override
  String spMoveTitle(String name) {
    return 'Nach $name verschieben?';
  }

  @override
  String spMoveBody(String name) {
    return 'Alle in $name sehen:';
  }

  @override
  String get spMoveOutBody =>
      'Es verlässt den Space: Für die anderen ist es wie gelöscht. Verschoben wird:';

  @override
  String get spMoveNotes => 'Die Notizen';

  @override
  String get spMoveDates => 'Die Termine und Wiederholungen';

  @override
  String spMoveMore(int n) {
    return 'und $n weitere';
  }

  @override
  String get spMoveStays => 'Erinnerungen und Verfolgung bleiben bei Ihnen.';

  @override
  String get spMove => 'Verschieben';

  @override
  String get spMoved => 'Verschoben.';

  @override
  String spCannotMove(String reason) {
    return 'Das lässt sich nicht verschieben: $reason';
  }

  @override
  String get spAssignedTo => 'Zugewiesen an';

  @override
  String get spNobody => 'Niemand';

  @override
  String get spAssignedToMe => 'Mir zugewiesen';

  @override
  String spChangedBy(String name, String time) {
    return 'Geändert von $name, $time';
  }

  @override
  String get spSpaceDetails => 'Details';

  @override
  String get spNoSpaces => 'Spaces sind in dieser Version nicht verfügbar.';

  @override
  String get spSyncNow => 'Jetzt synchronisieren';

  @override
  String get navDocuments => 'Dokumente';

  @override
  String get docNew => 'Neues Dokument';

  @override
  String get docNewSub => 'Neues Unterdokument';

  @override
  String get docTitleLabel => 'Titel';

  @override
  String get docUntitled => 'Ohne Titel';

  @override
  String get docSearchHint => 'Dokumente und Aufgaben durchsuchen';

  @override
  String get docEmpty =>
      'Noch keine Dokumente. Mit + eines hinzufügen und darin [[ eingeben, um ein anderes zu verknüpfen.';

  @override
  String get docTrash => 'Papierkorb';

  @override
  String get docTrashEmpty => 'Der Papierkorb ist leer.';

  @override
  String get docLoading => 'Dokumente werden geladen';

  @override
  String get docCouldNotLoad => 'Dokumente konnten nicht geladen werden.';

  @override
  String docNoResults(String query) {
    return 'Nichts gefunden für „$query“.';
  }

  @override
  String get docResultsDocuments => 'Dokumente';

  @override
  String get docResultsTasks => 'Aufgaben';

  @override
  String get docMoveUnder => 'Verschieben unter…';

  @override
  String get docPickParent => 'Verschieben unter';

  @override
  String get docTopLevel => 'Ganz oben';

  @override
  String get docHistory => 'Verlauf';

  @override
  String get docLinkItem => 'Mit Aufgabe oder Ziel verknüpfen…';

  @override
  String get docSaved => 'Gespeichert';

  @override
  String get docSaving => 'Wird gespeichert…';

  @override
  String get docUnsaved => 'Noch nicht gespeichert';

  @override
  String get docViewOnly => 'Nur Ansicht';

  @override
  String get docTitleEdit => 'Titel bearbeiten';

  @override
  String get docTitleDone => 'Titel fertig';

  @override
  String get docStopReading => 'Vorlesen beenden';

  @override
  String get docLinksMenu => 'Backlinks und verknüpfte Einträge';

  @override
  String get docInTrash =>
      'Dieses Dokument ist im Papierkorb. Zum Bearbeiten wiederherstellen.';

  @override
  String get docUnreadable =>
      'Dieses Dokument kann nicht angezeigt werden: Es wurde mit einer neueren Version von LifeFlow geschrieben oder ist beschädigt. Im Verlauf gibt es vielleicht eine Version, die sich öffnen lässt.';

  @override
  String get docGone => 'Dieses Dokument ist nicht mehr vorhanden.';

  @override
  String get docBacklinks => 'Backlinks';

  @override
  String get docNoBacklinks => 'Noch keine Dokumentlinks hierher.';

  @override
  String get docLinked => 'Verknüpft';

  @override
  String get docNoLinked =>
      'Nicht mit einer Aufgabe, einem Termin oder einem Ziel verknüpft.';

  @override
  String docLinksSummary(int backlinks, int linked) {
    String _temp0 = intl.Intl.pluralLogic(
      backlinks,
      locale: localeName,
      other: '$backlinks Backlinks',
      one: '1 Backlink',
      zero: 'Keine Backlinks',
    );
    String _temp1 = intl.Intl.pluralLogic(
      linked,
      locale: localeName,
      other: '$linked verknüpft',
      one: '1 verknüpft',
      zero: 'nichts verknüpft',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get docUnlink => 'Verknüpfung lösen';

  @override
  String docRevision(int version) {
    return 'Version $version';
  }

  @override
  String get docReasonSave => 'Gespeichert';

  @override
  String get docReasonConflict =>
      'Aus einer Änderung auf zwei Geräten behalten';

  @override
  String get docReasonRestore => 'Frühere Version wiederhergestellt';

  @override
  String docRevisionMeta(String reason, String when, String who) {
    return '$reason · $when · $who';
  }

  @override
  String get docByYou => 'Sie';

  @override
  String docOnDevice(String who, String device) {
    return '$who, auf $device';
  }

  @override
  String get docRestoreVersion => 'Diese Version wiederherstellen';

  @override
  String get docRestored => 'Als neue Version wiederhergestellt.';

  @override
  String get docVersionUnreadable =>
      'Diese Version kann nicht angezeigt werden.';

  @override
  String get docLinkPickerTitle => 'Mit einem Dokument verknüpfen';

  @override
  String get docLinkPickerHint => 'Dokument suchen';

  @override
  String docCreateNamed(String title) {
    return '„$title“ erstellen';
  }

  @override
  String docLinkInTrash(String title) {
    return '„$title“ ist im Papierkorb. Zum Öffnen wiederherstellen.';
  }

  @override
  String get docLinkMissing =>
      'Dieser Link verweist auf ein Dokument, das nicht vorhanden ist.';

  @override
  String docLinkCopied(String url) {
    return 'Adresse kopiert: $url';
  }

  @override
  String get docAttach => 'Datei anhängen';

  @override
  String docFileTooLarge(String size) {
    return 'Diese Datei ist größer als $size.';
  }

  @override
  String get docFileNotKept => 'Die Datei konnte nicht gespeichert werden.';

  @override
  String docFileElsewhere(String name, String size) {
    return 'Auf einem anderen Gerät · $name · $size';
  }

  @override
  String docFileUnreadable(String name) {
    return 'Nicht lesbar · $name';
  }

  @override
  String docFileHere(String name, String size) {
    return '$name · $size';
  }

  @override
  String get docFileSaveCopy => 'Kopie speichern';

  @override
  String docFileSaved(String name) {
    return 'Kopie von $name gespeichert.';
  }

  @override
  String docTrashed(String title) {
    return '„$title“ und die Unterdokumente sind im Papierkorb.';
  }

  @override
  String get docItemDocuments => 'Dokumente';

  @override
  String get docPickItemTitle => 'Mit Aufgabe oder Ziel verknüpfen';

  @override
  String get docPickItemHint => 'Aufgabe suchen';

  @override
  String get docGoalsHeader => 'Ziele';

  @override
  String docItemType(String type) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'task': 'Aufgabe',
        'event': 'Termin',
        'goal': 'Ziel',
        'other': 'Eintrag',
      },
    );
    return '$_temp0';
  }

  @override
  String get docItemMissing => 'Nicht mehr vorhanden';

  @override
  String get docItemTrashed => 'Im Papierkorb';

  @override
  String get docItemDone => 'Erledigt';

  @override
  String get docItemCancelled => 'Abgebrochen';

  @override
  String get docPlaceholder =>
      'Hier schreiben. Mit [[ ein Dokument verknüpfen.';

  @override
  String get docToolParagraph => 'Text';

  @override
  String get docToolHeading1 => 'Überschrift 1';

  @override
  String get docToolHeading2 => 'Überschrift 2';

  @override
  String get docToolHeading3 => 'Überschrift 3';

  @override
  String get docToolBullet => 'Aufzählung';

  @override
  String get docToolNumbered => 'Nummerierte Liste';

  @override
  String get docToolTodo => 'To-do';

  @override
  String get docToolQuote => 'Zitat';

  @override
  String get docToolCode => 'Codeblock';

  @override
  String get docToolBold => 'Fett';

  @override
  String get docToolItalic => 'Kursiv';

  @override
  String get docToolUnderline => 'Unterstrichen';

  @override
  String get docToolStrike => 'Durchgestrichen';

  @override
  String get docToolInlineCode => 'Code';

  @override
  String get docToolLink => 'Mit Dokument verknüpfen';

  @override
  String get docToolIndent => 'Einrücken';

  @override
  String get docToolOutdent => 'Ausrücken';

  @override
  String get docToolUndo => 'Rückgängig';

  @override
  String get docToolRedo => 'Wiederholen';

  @override
  String get docChangedElsewhere =>
      'Dieses Dokument wurde während des Schreibens auch auf einem anderen Gerät geändert. Beide Versionen sind im Verlauf.';

  @override
  String get docOpenAgain => 'Erneut öffnen';

  @override
  String pdfOpen(String name) {
    return '$name öffnen';
  }

  @override
  String get pdfFind => 'Im PDF suchen';

  @override
  String get pdfFindHint => 'Suchen';

  @override
  String pdfMatchOf(int index, int count) {
    return '$index von $count';
  }

  @override
  String get pdfNoMatches => 'Keine Treffer';

  @override
  String pdfMatchCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Treffer',
      one: '1 Treffer',
    );
    return '$_temp0';
  }

  @override
  String get pdfFinding => 'Suche läuft…';

  @override
  String get pdfPreviousMatch => 'Vorheriger Treffer';

  @override
  String get pdfNextMatch => 'Nächster Treffer';

  @override
  String get pdfCloseFind => 'Suche schließen';

  @override
  String get pdfZoomIn => 'Vergrößern';

  @override
  String get pdfZoomOut => 'Verkleinern';

  @override
  String get pdfPreviousPage => 'Vorherige Seite';

  @override
  String get pdfNextPage => 'Nächste Seite';

  @override
  String pdfPageOf(int page, int count) {
    return 'Seite $page von $count';
  }

  @override
  String get pdfCopy => 'Markierten Text kopieren';

  @override
  String get pdfCopied => 'Markierter Text kopiert.';

  @override
  String get pdfCopyNotAllowed =>
      'Dieses PDF erlaubt das Kopieren seines Textes nicht.';

  @override
  String get pdfPasswordTitle => 'Passwort';

  @override
  String pdfPasswordPrompt(String name) {
    return '„$name“ ist passwortgeschützt.';
  }

  @override
  String get pdfPasswordWrong => 'Das Passwort ist falsch. Erneut versuchen.';

  @override
  String get pdfPasswordOpen => 'Öffnen';

  @override
  String get pdfNeedsPassword =>
      'Dieses PDF lässt sich nur mit seinem Passwort öffnen.';

  @override
  String get pdfCannotOpen =>
      'Dieses PDF kann nicht geöffnet werden. Es ist möglicherweise beschädigt.';

  @override
  String get pdfTryAgain => 'Erneut versuchen';

  @override
  String get docResultsFiles => 'In PDF-Dateien';

  @override
  String docFileHitTitle(String name, int page) {
    return '$name, Seite $page';
  }

  @override
  String docFileHitIn(String title) {
    return 'In „$title“';
  }

  @override
  String get docReadAloud => 'Vorlesen';

  @override
  String get ttsPlay => 'Lesen';

  @override
  String get ttsPause => 'Pause';

  @override
  String get ttsClose => 'Lesen beenden';

  @override
  String get ttsPrevious => 'Vorheriger Satz';

  @override
  String get ttsNext => 'Nächster Satz';

  @override
  String ttsSentenceOf(int n, int count) {
    return 'Satz $n von $count';
  }

  @override
  String get ttsSpeed => 'Tempo';

  @override
  String ttsSpeedValue(String speed) {
    return '$speed×';
  }

  @override
  String get ttsVoice => 'Stimme';

  @override
  String ttsVoiceItem(String name, String locale) {
    return '$name ($locale)';
  }

  @override
  String ttsLanguage(String language) {
    String _temp0 = intl.Intl.selectLogic(
      language,
      {
        'vi': 'Vietnamesisch',
        'en': 'Englisch',
        'other': 'diese Sprache',
      },
    );
    return '$_temp0';
  }

  @override
  String ttsNoVoiceFor(String language) {
    return 'Dieses Gerät hat keine Stimme für $language. Eine andere Stimme kann gewählt werden.';
  }

  @override
  String get ttsAddVoiceWindows =>
      'Zum Hinzufügen: Windows-Einstellungen → Zeit und Sprache → Sprache → Stimmen hinzufügen.';

  @override
  String get ttsAddVoiceAndroid =>
      'Zum Hinzufügen: Android-Einstellungen → Text-in-Sprache-Ausgabe, dann die Stimmdaten der Sprach-Engine installieren (zum Beispiel Sprachdienste von Google).';

  @override
  String get ttsNoVoices => 'Dieses Gerät hat keine Stimmen zum Vorlesen.';

  @override
  String get ttsNothingToRead =>
      'In diesem Dokument gibt es keinen Text zum Lesen.';

  @override
  String get ttsCouldNotRead =>
      'Die Stimme wurde angehalten: Sie konnte diesen Satz nicht lesen.';

  @override
  String get ttsLoading => 'Stimmen werden gesucht…';

  @override
  String get aiAssistant => 'Assistent';

  @override
  String get aiPlanMyDay => 'Meinen Tag planen';

  @override
  String get aiFixConflicts => 'Konflikte lösen';

  @override
  String get aiPlanThisDay => 'Diesen Tag mit dem Assistenten planen';

  @override
  String get aiAskAssistant => 'Den Assistenten fragen';

  @override
  String aiDayLabel(String date) {
    return 'Tag: $date';
  }

  @override
  String get aiChangeDay => 'Tag ändern';

  @override
  String get aiYourNote => 'Noch etwas hinzuzufügen? (optional)';

  @override
  String get aiWorking => 'Der Assistent arbeitet…';

  @override
  String get aiStop => 'Stopp';

  @override
  String get aiApprove => 'Genehmigen';

  @override
  String get aiApproveAll => 'Alle genehmigen';

  @override
  String get aiDismiss => 'Verwerfen';

  @override
  String get aiRegenerate => 'Neu erzeugen';

  @override
  String get aiStatusProposed => 'Vorgeschlagen';

  @override
  String get aiStatusApplied => 'Angewendet';

  @override
  String get aiStatusStale => 'Veraltet: Seitdem hat sich etwas geändert';

  @override
  String get aiStatusFailed => 'Konnte nicht angewendet werden';

  @override
  String get aiStatusDismissed => 'Verworfen';

  @override
  String get aiNothingChangesUntil =>
      'Nichts ändert sich, bevor es genehmigt wird.';

  @override
  String get aiNothingToPlan =>
      'An diesem Tag gibt es keine offene Aufgabe ohne Uhrzeit, die geplant werden kann.';

  @override
  String get aiNoConflicts => 'Keine Konflikte an diesem Tag.';

  @override
  String get aiNothingPlaced => 'Der Assistent hat nichts eingeplant.';

  @override
  String get aiDeclinedNoEngine =>
      'Zuerst ein Modell einrichten: Einstellungen → Assistent.';

  @override
  String get aiDeclinedPrivacy =>
      'Kein erlaubtes Modell darf diese Daten erhalten, daher wurde nichts gesendet.';

  @override
  String get aiDeclinedSpace =>
      'Der Assistent arbeitet nur im persönlichen Space.';

  @override
  String get aiFailNotReady =>
      'Das Modell ist nicht bereit. Einstellungen → Assistent prüfen.';

  @override
  String get aiFailUnauthorized => 'Der Anbieter hat den Schlüssel abgelehnt.';

  @override
  String get aiFailRateLimited =>
      'Der Anbieter bittet um einen Moment Geduld. Später erneut versuchen.';

  @override
  String get aiFailNetwork => 'Keine Verbindung zum Anbieter.';

  @override
  String get aiFailCap =>
      'Damit würde das monatliche Token-Limit überschritten, daher wurde nichts gesendet.';

  @override
  String get aiFailRefused => 'Das Modell hat die Antwort verweigert.';

  @override
  String get aiFailMalformed =>
      'Die Antwort des Modells konnte nicht gelesen werden. Erneut versuchen.';

  @override
  String get aiFailStopped => 'Angehalten.';

  @override
  String aiFailOther(String reason) {
    return 'Etwas ist schiefgelaufen: $reason';
  }

  @override
  String aiUnplaced(String names) {
    return 'Kein Platz an diesem Tag für: $names';
  }

  @override
  String aiViaDevice(String model) {
    return 'Auf diesem Gerät · $model';
  }

  @override
  String aiViaCloud(String model) {
    return 'Cloud · $model';
  }

  @override
  String get aiConsentTitle => 'An das Cloud-Modell senden?';

  @override
  String get aiConsentBody =>
      'Diese Einträge sind privat. Sie werden nur mit Ihrer Zustimmung und nur für diese Anfrage an das Cloud-Modell gesendet.';

  @override
  String get aiConsentWaiting => 'Wartet auf Zustimmung';

  @override
  String get aiConsentLeftOut => 'Nie gesendet (nicht erlaubt)';

  @override
  String get aiConsentSend => 'Senden';

  @override
  String get aiConsentWithout => 'Ohne diese senden';

  @override
  String get aiClassPublic => 'Öffentlich';

  @override
  String get aiClassPersonal => 'Persönlich';

  @override
  String get aiClassConfidential => 'Privat';

  @override
  String get aiClassRestricted => 'Gesundheit oder geheim';

  @override
  String get aiHistory => 'Verlauf';

  @override
  String get aiNoHistory => 'Noch keine Unterhaltungen.';

  @override
  String get navArchive => 'Archiv';

  @override
  String get navTrash => 'Papierkorb';

  @override
  String get shelfArchive => 'Archivieren';

  @override
  String get shelfInside => 'Inhalt anzeigen';

  @override
  String get shelfUnarchive => 'Aus Archiv holen';

  @override
  String shelfArchived(String title) {
    return '„$title“ archiviert';
  }

  @override
  String shelfUnarchived(String title) {
    return '„$title“ ist zurück';
  }

  @override
  String get shelfArchiveEmpty =>
      'Nichts ist archiviert. Erledigtes archivieren: Es wird beiseitegelegt, nicht gelöscht.';

  @override
  String get shelfTrashEmpty => 'Der Papierkorb ist leer.';

  @override
  String get shelfAll => 'Alle';

  @override
  String get shelfTasks => 'Aufgaben';

  @override
  String get shelfLists => 'Listen';

  @override
  String get shelfEvents => 'Termine';

  @override
  String get shelfDocuments => 'Dokumente';

  @override
  String shelfContents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'und $count weitere',
      one: 'und 1 weiterer',
    );
    return '$_temp0';
  }

  @override
  String shelfIn(String place) {
    return 'in $place';
  }

  @override
  String shelfWhenArchived(String date) {
    return 'Archiviert $date';
  }

  @override
  String shelfWhenTrashed(String date) {
    return 'In den Papierkorb verschoben $date';
  }

  @override
  String get shelfMoveToTrash => 'In den Papierkorb';

  @override
  String get shelfRestore => 'Wiederherstellen';

  @override
  String shelfRestored(String title) {
    return '„$title“ wiederhergestellt';
  }

  @override
  String get shelfDeleteForever => 'Endgültig löschen';

  @override
  String get shelfDeleteTitle => 'Endgültig löschen?';

  @override
  String shelfDeleteBody(String title) {
    return '„$title“ und das Zugehörige werden endgültig gelöscht, auf diesem Gerät und auf den anderen. Das lässt sich nicht rückgängig machen.';
  }

  @override
  String get shelfDeletedForever => 'Endgültig gelöscht';

  @override
  String get shelfEmptyTrash => 'Papierkorb leeren';

  @override
  String shelfEmptyTrashBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einträge',
      one: '1 Eintrag',
    );
    return '$_temp0 im Papierkorb werden endgültig gelöscht, auf diesem Gerät und auf den anderen. Das lässt sich nicht rückgängig machen.';
  }

  @override
  String shelfTrashEmptied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einträge endgültig gelöscht',
      one: '1 Eintrag endgültig gelöscht',
    );
    return '$_temp0';
  }

  @override
  String get shelfKeepFor => 'Gelöschte Einträge behalten für';

  @override
  String get shelfKeepHelp => 'Danach werden sie endgültig gelöscht.';

  @override
  String shelfDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days Tage',
      one: '1 Tag',
    );
    return '$_temp0';
  }

  @override
  String get shelfNever => 'Bis ich den Papierkorb leere';

  @override
  String get shelfShowScheduled =>
      'Archivierte Einträge im Kalender und in der Timeline anzeigen';

  @override
  String get shelfShowScheduledHelp =>
      'Archivierte Aufgaben und Termine mit Zeitplan behalten dort ihren Platz. Aus: Sie sind ausgeblendet.';

  @override
  String get navAssistant => 'Assistent';

  @override
  String get aiChatHint =>
      'Zu Plänen und Dokumenten fragen oder eine Änderung erbitten';

  @override
  String get aiChatSend => 'Senden';

  @override
  String get aiNewChat => 'Neuer Chat';

  @override
  String get aiChatIntro =>
      'Fragen zu Aufgaben, Terminen und Dokumenten in allen Spaces. Der Assistent kann auch Änderungen an den Aufgaben des persönlichen Spaces vorschlagen. Nichts ändert sich, bevor es genehmigt wird.';

  @override
  String get aiNotAvailable =>
      'Der Assistent ist in dieser Version der App nicht verfügbar.';

  @override
  String get aiSettingsMenu => 'Assistent-Einstellungen';

  @override
  String get aiYou => 'Sie';

  @override
  String get aiDeleteSession => 'Unterhaltung löschen';

  @override
  String get aiSessionDeleted => 'Unterhaltung in den Papierkorb verschoben';

  @override
  String get aiAskTitle => 'Zu diesem Dokument fragen';

  @override
  String get aiAskHint => 'Ihre Frage';

  @override
  String get aiAsk => 'Fragen';

  @override
  String get aiSettingsHint =>
      'Modelle auf diesem Gerät, ein Cloud-Modell, die Zeiten eines Plans';

  @override
  String get aiLocalModels => 'Modelle auf diesem Gerät';

  @override
  String get aiRecommended => 'Empfohlen';

  @override
  String get aiSlowHere => 'Langsam auf diesem Gerät: nicht empfohlen';

  @override
  String aiModelFacts(String size, String license, String memory) {
    return '$size · $license · etwa $memory GB Arbeitsspeicher';
  }

  @override
  String get aiDownload => 'Herunterladen';

  @override
  String aiDownloading(int percent) {
    return 'Wird heruntergeladen… $percent %';
  }

  @override
  String get aiUse => 'Verwenden';

  @override
  String get aiInUse => 'In Verwendung';

  @override
  String get aiDelete => 'Löschen';

  @override
  String get aiOwnFile => 'Eigene Datei';

  @override
  String get aiUseModelFile => 'Modelldatei verwenden (GGUF)';

  @override
  String get aiModelFilePath => 'Pfad der GGUF-Datei';

  @override
  String get aiSlowWarningTitle =>
      'Lokale Modelle sind auf Smartphones langsam';

  @override
  String get aiSlowWarningBody =>
      'Auf einem Smartphone braucht selbst das kleinste Modell etwa 2 Minuten zum Laden und bis zu mehrere Minuten pro Antwort. Ein Cloud-Modell mit eigenem Schlüssel funktioniert hier besser. Trotzdem herunterladen?';

  @override
  String get aiDownloadAnyway => 'Trotzdem herunterladen';

  @override
  String aiDownloadBody(String size) {
    return 'Dies lädt $size herunter. Nach Möglichkeit WLAN verwenden.';
  }

  @override
  String get aiPreferred => 'Zuerst versuchen';

  @override
  String get aiEngineDevice => 'Das Modell auf diesem Gerät';

  @override
  String get aiEngineCloud => 'Das Cloud-Modell';

  @override
  String get aiCloud => 'Cloud-Modell';

  @override
  String get aiCloudOn => 'Cloud-Modell verwenden';

  @override
  String get aiCloudOnHint =>
      'Standardmäßig aus. Private Einträge werden nur mit Ihrer Zustimmung gesendet, Gesundheitsdaten nie.';

  @override
  String get aiProvider => 'Anbieter';

  @override
  String get aiAddress => 'Adresse (https://…)';

  @override
  String get aiKey => 'API-Schlüssel';

  @override
  String get aiKeySaved => 'Für diesen Anbieter ist ein Schlüssel gespeichert';

  @override
  String get aiNoKey => 'Für diesen Anbieter ist kein Schlüssel gespeichert';

  @override
  String get aiSaveKey => 'Schlüssel speichern';

  @override
  String get aiForgetKey => 'Schlüssel vergessen';

  @override
  String get aiModel => 'Modell';

  @override
  String get aiLoadModels => 'Modelle laden';

  @override
  String get aiCap => 'Monatliches Token-Limit (leer: keins)';

  @override
  String aiUsed(int count) {
    return '$count Tokens in diesem Monat verwendet';
  }

  @override
  String get aiHours => 'Zeiten eines Tagesplans';

  @override
  String get aiFrom => 'Von';

  @override
  String get aiTo => 'Bis';

  @override
  String get aiLanguage => 'Sprache der Pläne';

  @override
  String get aiLangVi => 'Tiếng Việt';

  @override
  String get aiLangEn => 'English';

  @override
  String get aiSaved => 'Gespeichert';

  @override
  String aiModelsFailed(String reason) {
    return 'Die Modelle konnten nicht geladen werden: $reason';
  }

  @override
  String aiDownloadFailed(String reason) {
    return 'Der Download ist fehlgeschlagen: $reason';
  }

  @override
  String get aiNotGguf => 'Das ist keine GGUF-Modelldatei.';

  @override
  String get extraOtherTimes => 'Weitere Zeiten';

  @override
  String get extraNone => 'Keine weiteren Zeiten';

  @override
  String get extraAdd => 'Weitere Zeit hinzufügen…';

  @override
  String extraAddTitle(String title) {
    return 'Weitere Zeit für $title';
  }

  @override
  String extraChangeTitle(String title) {
    return 'Diese Zeit von $title ändern';
  }

  @override
  String get extraChange => 'Diese Zeit ändern…';

  @override
  String get extraEditRepeat => 'Diese Wiederholung bearbeiten…';

  @override
  String get extraRemove => 'Diese Zeit entfernen';

  @override
  String get extraRemoveAll => 'Alle diese Zeiten entfernen';

  @override
  String extraRemoveTooltip(String what) {
    return '$what entfernen';
  }

  @override
  String get extraAnother => 'Weitere Zeit';

  @override
  String get extraMove => 'Diese Zeit verschieben…';

  @override
  String get extraUndoChange => 'Änderung an dieser Zeit rückgängig machen';

  @override
  String aiTerms(String provider) {
    return 'Wie $provider Ihre Daten verwendet (Nutzungsbedingungen)';
  }

  @override
  String get aiTermsCopied => 'Link kopiert: im Browser öffnen';

  @override
  String get calScheduleEvent => 'Termin hier planen…';

  @override
  String get calPickEvent => 'Welchen Termin planen?';

  @override
  String get calFilterTitle => 'Nach Titel filtern';

  @override
  String get calNoTasks => 'Es gibt noch keine Aufgaben.';

  @override
  String get calNoEvents =>
      'Es gibt keinen Termin zum Planen. Ein abgesagter Termin muss zuerst wieder aktiviert werden.';

  @override
  String get calNoMatch => 'Nichts passt.';

  @override
  String spSpaceNow(String name) {
    return 'Space: $name';
  }

  @override
  String get spCollapse => 'Spaces zuklappen';

  @override
  String get docToolColor => 'Textfarbe';

  @override
  String get docToolHighlight => 'Markierung';

  @override
  String get docColorNone => 'Keine Farbe';

  @override
  String get docHighlightNone => 'Keine Markierung';

  @override
  String get colRed => 'Rot';

  @override
  String get colOrange => 'Orange';

  @override
  String get colGreen => 'Grün';

  @override
  String get colBlue => 'Blau';

  @override
  String get colPurple => 'Violett';

  @override
  String get colGrey => 'Grau';

  @override
  String get colYellow => 'Gelb';

  @override
  String get colPink => 'Rosa';

  @override
  String get docKeepReading => 'Weiterlesen';

  @override
  String get docAdd => 'Hinzufügen';

  @override
  String get language => 'Sprache';

  @override
  String get languageSystem => 'Systemsprache';

  @override
  String get languageSystemHint =>
      'Verwendet die Sprache dieses Geräts, wenn LifeFlow sie anbietet, sonst Englisch.';

  @override
  String get languageChoose => 'Sprache wählen';

  @override
  String get languageNote =>
      'Einige Teile der App sind noch nicht übersetzt und bleiben auf Englisch.';

  @override
  String get docViewAs => 'Ansicht als';

  @override
  String get docViewList => 'Liste';

  @override
  String get docViewGrid => 'Raster';

  @override
  String docSubCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Unterdokumente',
      one: '1 Unterdokument',
    );
    return '$_temp0';
  }

  @override
  String get docGridUp => 'Eine Ebene nach oben';

  @override
  String get docGridFolderEmpty => 'Hier gibt es keine Unterdokumente.';

  @override
  String docCardLabel(String title, String date) {
    return '$title, $date';
  }

  @override
  String get docAddPdf => 'PDF hinzufügen';

  @override
  String get docAddPdfHint => 'Ein Dokument mit der Datei darin';

  @override
  String docNotPdf(String name) {
    return '$name ist keine PDF-Datei.';
  }

  @override
  String get docPdfNotAttached =>
      'Das Dokument wurde erstellt, aber das PDF konnte nicht eingefügt werden.';

  @override
  String get docOpenLinked => 'Öffnen';

  @override
  String get docPreviewEmpty => 'Dieses Dokument ist leer.';

  @override
  String get docPreviewMore => 'Das Dokument geht weiter.';

  @override
  String get docPreviewOpenHint =>
      'Öffnen, um alles zu lesen, oder hier weiterlesen.';

  @override
  String get spExpand => 'Spaces anzeigen';

  @override
  String get calDoneReopens =>
      'Erledigt · Beim Planen wird sie wieder geöffnet';

  @override
  String get calCancelledEvent => 'Abgesagt · zuerst wieder aktivieren';
}
