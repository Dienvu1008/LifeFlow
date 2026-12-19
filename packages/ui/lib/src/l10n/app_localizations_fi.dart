// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Finnish (`fi`).
class AppLocalizationsFi extends AppLocalizations {
  AppLocalizationsFi([String locale = 'fi']) : super(locale);

  @override
  String get profiles => 'Profiilit';

  @override
  String get couldNotLoadProfiles => 'Profiileja ei voitu ladata.';

  @override
  String get profilesOnThisDevice => 'Tämän laitteen profiilit';

  @override
  String get active => 'Aktiivinen';

  @override
  String get signInToOpen => 'Kirjaudu sisään avataksesi';

  @override
  String get switchLabel => 'Vaihda';

  @override
  String deleteValue(Object value) {
    return 'Poistetaanko \"$value\"?';
  }

  @override
  String get cancel => 'Peruuta';

  @override
  String get deleteProfile => 'Poista profiili';

  @override
  String get loadingProfiles => 'Ladataan profiileja';

  @override
  String deleteValue2(Object value) {
    return 'Poista $value';
  }

  @override
  String get appearance => 'Ulkoasu';

  @override
  String get system => 'Järjestelmä';

  @override
  String get light => 'Vaalea';

  @override
  String get dark => 'Tumma';

  @override
  String get settings => 'Asetukset';

  @override
  String get tasks => 'Tehtävät';

  @override
  String get movingATaskWithSubtasksTo =>
      'Alatehtäviä sisältävän tehtävän siirto roskakoriin';

  @override
  String get keptSubtasksMoveUpOneLevel =>
      'Säilytetyt alatehtävät siirtyvät yhden tason ylemmäs.';

  @override
  String get thisSettingCouldNotBeLoaded => 'Asetusta ei voitu ladata.';

  @override
  String get askEveryTime => 'Kysy joka kerta';

  @override
  String get moveTheSubtasksToTheTrash => 'Siirrä alatehtävät myös roskakoriin';

  @override
  String get keepTheSubtasks => 'Säilytä alatehtävät';

  @override
  String get about => 'Tietoja';

  @override
  String get openSourceLicenses => 'Avoimen lähdekoodin lisenssit';

  @override
  String get theLicensesOfTheSoftwareLifeflow =>
      'LifeFlow\'n pohjana olevien ohjelmistojen lisenssit.';

  @override
  String get calendar => 'Kalenteri';

  @override
  String get theseSettingsCouldNotBeLoaded => 'Asetuksia ei voitu ladata.';

  @override
  String get weekStartsOn => 'Viikon ensimmäinen päivä';

  @override
  String get monday => 'Maanantai';

  @override
  String get sunday => 'Sunnuntai';

  @override
  String get newMonthlyRepeatsInAMonth =>
      'Uudet kuukausittaiset toistot kuukautena, jossa ei ole kyseistä päivää';

  @override
  String get forExampleThe31stInApril =>
      'Esimerkiksi 31. päivä huhtikuussa. Olemassa olevat toistot säilyttävät valintansa.';

  @override
  String get skipThatMonth => 'Ohita kyseinen kuukausi';

  @override
  String get useTheLastDayOfThe => 'Käytä kuukauden viimeistä päivää';

  @override
  String get mostItemsInOneView => 'Kohteita enintään yhdessä näkymässä';

  @override
  String settingMaxOccurrences(Object maxOccurrences) {
    return '$maxOccurrences';
  }

  @override
  String get longestRangeInDays => 'Pisin jakso päivinä';

  @override
  String settingMaxWindowDays(Object maxWindowDays) {
    return '$maxWindowDays';
  }

  @override
  String get reminders => 'Muistutukset';

  @override
  String get theReminderStatusCouldNotBe =>
      'Muistutusten tilaa ei voitu lukea.';

  @override
  String get thisDeviceDoesNotShowReminders =>
      'Tämä laite ei näytä muistutuksia.';

  @override
  String get notificationsAreOffForLifeflow =>
      'LifeFlow\'n ilmoitukset ovat pois päältä';

  @override
  String get turnLifeflowOnInYourSystem =>
      'Ota LifeFlow käyttöön järjestelmän ilmoitusasetuksissa, jotta muistutukset näkyvät.';

  @override
  String get remindersWillNotShowUntilYou =>
      'Muistutuksia ei näytetä, ennen kuin ne sallitaan.';

  @override
  String get allow => 'Salli';

  @override
  String get remindersAreOn => 'Muistutukset ovat päällä';

  @override
  String get remindersMayArriveAFewMinutes =>
      'Muistutukset voivat tulla muutaman minuutin myöhässä';

  @override
  String get allowExactRemindersToGetThem =>
      'Salli tarkat muistutukset, jotta ne tulevat täsmälleen oikeaan aikaan.';

  @override
  String get save => 'Tallenna';

  @override
  String fromMinToMax(Object min, Object max) {
    return '$min–$max';
  }

  @override
  String get account => 'Tili';

  @override
  String get signOut => 'Kirjaudu ulos';

  @override
  String get signIn => 'Kirjaudu sisään';

  @override
  String get signInIsNotConfiguredIn =>
      'Sisäänkirjautumista ei ole määritetty tässä versiossa.';

  @override
  String get signOut2 => 'Kirjaudutaanko ulos?';

  @override
  String get moveYourDataToThisAccount => 'Siirretäänkö tiedot tälle tilille?';

  @override
  String get newSpace => 'Uusi tila';

  @override
  String get moveMyData => 'Siirrä tiedot';

  @override
  String get orUseEmail => 'tai käytä sähköpostia';

  @override
  String get signingIn => 'Kirjaudutaan sisään';

  @override
  String get email => 'Sähköposti';

  @override
  String get password => 'Salasana';

  @override
  String get yourData => 'Tiedot';

  @override
  String get exportThisProfile => 'Vie tämä profiili';

  @override
  String get restoreFromAFile => 'Palauta tiedostosta';

  @override
  String get undoLastRestore => 'Kumoa viimeisin palautus';

  @override
  String get exportThisProfile2 => 'Viedäänkö tämä profiili?';

  @override
  String get exportLabel => 'Vie';

  @override
  String get thisFileDiffersFromThisProfile =>
      'Tämä tiedosto eroaa tästä profiilista';

  @override
  String restoreOnlyInFile(Object onlyInFile) {
    return 'Vain tiedostossa: $onlyInFile';
  }

  @override
  String restoreOnlyOnDevice(Object onlyOnDevice) {
    return 'Vain tällä laitteella: $onlyOnDevice';
  }

  @override
  String get overwriteEverything => 'Korvaa kaikki';

  @override
  String get merge => 'Yhdistä';

  @override
  String get useTheNewerVersion => 'Käytä uudempaa versiota';

  @override
  String get addWhatIsOnlyInThe => 'Lisää vain tiedostossa olevat';

  @override
  String get someSubtasksWouldNotFit => 'Osa alatehtävistä ei sopisi';

  @override
  String get keepThisDeviceSParents => 'Säilytä tämän laitteen yläkohteet';

  @override
  String get ok => 'OK';

  @override
  String get aFocusSessionIsRunning => 'Fokusjakso on käynnissä';

  @override
  String get endItFirstOnlyOneSession =>
      'Lopeta se ensin: vain yksi jakso voi olla käynnissä kerrallaan.';

  @override
  String get openIt => 'Avaa se';

  @override
  String get endTheSession => 'Lopetetaanko jakso?';

  @override
  String get keepGoing => 'Jatka';

  @override
  String get pomodoro => 'Pomodoro';

  @override
  String get stopwatch => 'Ajanotto';

  @override
  String get countsUpUntilYouEndIt => 'Laskee ylöspäin, kunnes se lopetetaan.';

  @override
  String get start => 'Aloita';

  @override
  String get focus => 'Fokus';

  @override
  String get timeIsUp => 'Aika on loppu';

  @override
  String get paused => 'Tauolla';

  @override
  String focusedValue(Object value) {
    return 'Fokusoitu $value';
  }

  @override
  String get end => 'Lopeta';

  @override
  String get cancelTheSession => 'Perutaanko jakso?';

  @override
  String get nothingIsRecorded => 'Mitään ei tallenneta.';

  @override
  String get keepIt => 'Säilytä';

  @override
  String get cancelIt => 'Peruuta jakso';

  @override
  String get cancelSession => 'Peruuta jakso';

  @override
  String get yourStopwatchIsStillRunning => 'Ajanotto on yhä käynnissä';

  @override
  String get endNow => 'Lopeta nyt';

  @override
  String get resume => 'Jatka';

  @override
  String get yourPomodoroEndedWhileLifeflowWas =>
      'Pomodoro päättyi, kun LifeFlow oli suljettuna';

  @override
  String get discard => 'Hylkää';

  @override
  String get countUntilNow => 'Laske tähän asti';

  @override
  String get countUntilItEnded => 'Laske päättymiseen asti';

  @override
  String get aFocusSessionCouldNotBe => 'Fokusjaksoa ei voitu palauttaa';

  @override
  String get minutes => 'Minuutit';

  @override
  String get close => 'Sulje';

  @override
  String get endFocus => 'Lopeta fokus';

  @override
  String get changeAClosedPeriod => 'Muutetaanko suljettua jaksoa?';

  @override
  String get changeIt => 'Muuta';

  @override
  String habitPageTitle(Object taskTitle) {
    return 'Tapa ja tavoite: $taskTitle';
  }

  @override
  String get couldNotLoadThisTask => 'Tehtävää ei voitu ladata.';

  @override
  String get thisTaskNoLongerExists => 'Tätä tehtävää ei enää ole.';

  @override
  String get trackAsAHabit => 'Seuraa tapana';

  @override
  String get eachPeriodIsSavedAsDone =>
      'Jokainen jakso tallennetaan tehdyksi tai väliin jääneeksi (tai saavutetuksi, jos tavoite on asetettu).';

  @override
  String get habitsUsuallyRepeat => 'Tavat yleensä toistuvat';

  @override
  String get withoutARepeatThisHabitHas =>
      'Ilman toistoa tällä tavalla on yksi jakso.';

  @override
  String get everyDay => 'Joka päivä';

  @override
  String get addATargetToMeasureProgress =>
      'Aseta tavoitearvo edistymisen mittaamiseksi.';

  @override
  String get iTickIt => 'Merkitsen itse';

  @override
  String get fromMeasurements => 'Mittauksista';

  @override
  String get add => 'Lisää';

  @override
  String get noRunningPeriod => 'Ei käynnissä olevaa jaksoa';

  @override
  String get addAPastValue => 'Lisää aiempi arvo';

  @override
  String get noEndedPeriodsYet => 'Ei vielä päättyneitä jaksoja.';

  @override
  String get noMeasurementsYet => 'Ei vielä mittauksia.';

  @override
  String get correct => 'Korjaa…';

  @override
  String get withdraw => 'Peruuta kirjaus';

  @override
  String get theDayItCountsFor => 'Päivä, jolle se lasketaan';

  @override
  String get target => 'Tavoitearvo';

  @override
  String get loading => 'Ladataan';

  @override
  String get removeTarget => 'Poista tavoitearvo';

  @override
  String get currentStreak => 'Nykyinen putki';

  @override
  String get last30Days => 'Viimeiset 30 päivää';

  @override
  String get allTime => 'Koko ajalta';

  @override
  String labelValue(Object label, Object value) {
    return '$label: $value';
  }

  @override
  String measurementActions(Object value, Object value2) {
    return 'Toiminnot arvolle $value / $value2';
  }

  @override
  String get correctTheValue => 'Korjaa arvo';

  @override
  String get value2 => 'Arvo';

  @override
  String get noteOptional => 'Muistiinpano (valinnainen)';

  @override
  String get typeLabel => 'Tyyppi';

  @override
  String get unit => 'Yksikkö';

  @override
  String get eachPeriodCountsThe => 'Jokaisesta jaksosta lasketaan';

  @override
  String get goals => 'Tavoitteet';

  @override
  String get archived => 'Arkistoidut';

  @override
  String get trash => 'Roskakori';

  @override
  String get couldNotLoadTheGoals => 'Tavoitteita ei voitu ladata.';

  @override
  String get restore => 'Palauta';

  @override
  String get edit => 'Muokkaa…';

  @override
  String get markAsDone => 'Merkitse tehdyksi';

  @override
  String get markAsActive => 'Merkitse aktiiviseksi';

  @override
  String get archive => 'Arkistoi';

  @override
  String get unarchive => 'Palauta arkistosta';

  @override
  String get moveToTrash => 'Siirrä roskakoriin';

  @override
  String get thisGoalIsInTheTrash =>
      'Tämä tavoite on roskakorissa tai sitä ei enää ole.';

  @override
  String get archivedUnarchiveItToChangeIt =>
      'Arkistoitu: palauta arkistosta muokataksesi.';

  @override
  String get withMilestonesProgressCountsTheMilestones =>
      'Välitavoitteiden kanssa edistyminen lasketaan merkityistä välitavoitteista.';

  @override
  String get noMilestonesWithoutThemProgressComes =>
      'Ei välitavoitteita. Ilman niitä edistyminen lasketaan linkitetyistä tehtävistä ja tavoista.';

  @override
  String dueValue(Object value) {
    return 'Määräpäivä $value';
  }

  @override
  String get remove => 'Poista';

  @override
  String get addMilestone => 'Lisää välitavoite';

  @override
  String get nothingLinkedYet => 'Ei vielä linkityksiä.';

  @override
  String get linkATaskOrHabit => 'Linkitä tehtävä tai tapa';

  @override
  String get linkAnEvent => 'Linkitä tapahtuma';

  @override
  String goalsForTitle(Object title) {
    return 'Tavoitteet: $title';
  }

  @override
  String get noGoalsYetAddOneIn =>
      'Ei vielä tavoitteita. Lisää tavoite Tavoitteet-välilehdellä.';

  @override
  String twoPartsDot(Object value, Object value2) {
    return '$value · $value2';
  }

  @override
  String get goal => 'Tavoite';

  @override
  String get project => 'Projekti';

  @override
  String get newGoalOrProject => 'Uusi tavoite tai projekti';

  @override
  String get loadingGoals => 'Ladataan tavoitteita';

  @override
  String progressValue(Object value) {
    return 'Edistyminen: $value';
  }

  @override
  String actionsForTitle(Object title) {
    return 'Toiminnot: $title';
  }

  @override
  String actionsForTheMilestoneTitle(Object title) {
    return 'Välitavoitteen toiminnot: $title';
  }

  @override
  String clearLabel(Object label) {
    return 'Tyhjennä: $label';
  }

  @override
  String get title => 'Otsikko';

  @override
  String get descriptionOptional => 'Kuvaus (valinnainen)';

  @override
  String get targetDate => 'Tavoitepäivä';

  @override
  String get due => 'Määräpäivä';

  @override
  String goalTrashedKeepsItems(Object title) {
    return '\"$title\" siirrettiin roskakoriin. Sen tehtävät ja tapahtumat säilytetään.';
  }

  @override
  String eventSavedRemindersFailed(Object value) {
    return 'Tapahtuma tallennettiin, mutta sen muistutuksia ei: $value';
  }

  @override
  String get eventMovedToTheTrash => 'Tapahtuma siirrettiin roskakoriin.';

  @override
  String get allDayAllDayEventsNever =>
      'Koko päivä. Koko päivän tapahtumia ei koskaan lasketa päällekkäisiksi.';

  @override
  String get noCalendar => 'Ei kalenteria';

  @override
  String get undo => 'Kumoa';

  @override
  String get locationOptional => 'Sijainti (valinnainen)';

  @override
  String schedulePageTitle(Object taskTitle) {
    return 'Aikataulu: $taskTitle';
  }

  @override
  String get removeSchedule => 'Poista aikataulu';

  @override
  String get calendars => 'Kalenterit';

  @override
  String get couldNotLoadTheCalendars => 'Kalentereita ei voitu ladata.';

  @override
  String get noCalendarsYetEventsCanAlso =>
      'Ei vielä kalentereita. Tapahtumat voivat olla myös ilman kalenteria.';

  @override
  String moveNameToTheTrash(Object name) {
    return 'Siirretäänkö \"$name\" roskakoriin?';
  }

  @override
  String get itsEventsStayWithoutACalendar =>
      'Sen tapahtumat säilyvät ilman kalenteria.';

  @override
  String get newCalendar => 'Uusi kalenteri';

  @override
  String editName(Object name) {
    return 'Muokkaa: $name';
  }

  @override
  String get editCalendar => 'Muokkaa kalenteria';

  @override
  String moveNameToTheTrash2(Object name) {
    return 'Siirrä roskakoriin: $name';
  }

  @override
  String get name => 'Nimi';

  @override
  String get timeZone => 'Aikavyöhyke';

  @override
  String get repeat => 'Toisto';

  @override
  String get every => 'Joka';

  @override
  String get withNoDayChosenItRepeats =>
      'Jos päivää ei ole valittu, toisto tapahtuu alun viikonpäivänä.';

  @override
  String get lastDate => 'Viimeinen päivä';

  @override
  String get thisDevice => 'Tämä laite';

  @override
  String get custom => 'Mukautettu…';

  @override
  String get atADateAndTime => 'Tiettynä päivänä ja aikana…';

  @override
  String get addReminder => 'Lisää muistutus';

  @override
  String get setADateToBeReminded =>
      'Aseta päivämäärä, jotta muistutus voidaan ajoittaa sitä ennen.';

  @override
  String get remindBefore => 'Muistuta ennen';

  @override
  String labelTime(Object label) {
    return '$label: aika';
  }

  @override
  String removeLabelTime(Object label) {
    return 'Poista aika: $label';
  }

  @override
  String removeLabel(Object label) {
    return 'Poista: $label';
  }

  @override
  String get number => 'Määrä';

  @override
  String get times => 'Kertaa';

  @override
  String get search => 'Haku';

  @override
  String get remindAt => 'Muistuta';

  @override
  String get openNavigationMenu => 'Avaa navigointivalikko';

  @override
  String storageWarningMessage(Object message) {
    return 'Tallennustilan varoitus. $message';
  }

  @override
  String restoreInBothDifferent(Object differing, Object newerInFile) {
    return 'Molemmissa, mutta eroavat: $differing (uudempia tiedostossa: $newerInFile)';
  }

  @override
  String get restoreOverwriteHint =>
      'Tästä profiilista tulee täsmälleen tiedoston kaltainen. Vain tällä laitteella olevat kohteet siirretään roskakoriin.';

  @override
  String get restoreMergeHint =>
      'Säilytä tämän laitteen tiedot ja ota tiedostosta alla valitut.';

  @override
  String get restoreNewerHint =>
      'Kun kohde on molemmissa, säilytetään viimeksi muutettu.';

  @override
  String get restoreUndoHint =>
      'Nykyiset tiedot säilytetään, joten palautuksen voi kumota jälkeenpäin.';

  @override
  String focusEndQuestion(Object duration) {
    return 'Fokusoitu: $duration. Tallennus kirjaa työskentelyajan, mutta ei merkitse tehtävää tehdyksi.';
  }

  @override
  String get timeIsUpLower => 'aika on loppu';

  @override
  String focusBarLabel(Object what, Object time) {
    return 'Fokus: $what, $time. Avaa';
  }

  @override
  String focusBarLabelPaused(Object what, Object time) {
    return 'Fokus: $what, $time, tauolla. Avaa';
  }

  @override
  String focusBarText(Object time, Object what) {
    return '$time · $what';
  }

  @override
  String focusBarTextPaused(Object time, Object what) {
    return '$time · $what · tauolla';
  }

  @override
  String focusOverdueContent(Object title, Object minutes) {
    return '$title: $minutes minuuttia. Miten se tallennetaan?';
  }

  @override
  String focusUnrecoverableContent(Object reason) {
    return 'Se säilytetään tallennetussa tilassa, eikä siitä kirjattu mitään ($reason). Uuden jakson voi aloittaa.';
  }

  @override
  String get eventRepeatHint =>
      'Muutokset koskevat kaikkia tämän tapahtuman toistoja. Yksittäisen kerran voi muuttaa kalenterin toiminnoilla.';

  @override
  String get closedPeriodContent =>
      'Tämä jakso on päättynyt ja sen tulos on tallennettu. Muutos arvioidaan jakson silloisella tavoitearvolla, ja muutos kirjataan.';

  @override
  String goalUnlink(Object item) {
    return 'Poista linkitys: $item';
  }

  @override
  String get goalUnlinkItem => 'kohde';

  @override
  String drawerProfileLabel(Object name) {
    return 'Profiili: $name. Avaa profiilit';
  }

  @override
  String drawerProfileLabelWithStatus(Object name, Object status) {
    return 'Profiili: $name, $status. Avaa profiilit';
  }

  @override
  String get ovEmpty => 'Ei vielä tehtäviä. Lisää ensimmäinen + -painikkeella.';

  @override
  String get ovLoading => 'Ladataan tehtäviä';

  @override
  String get ovLoadError => 'Tehtäviä ei voitu ladata.';

  @override
  String get ovNotInAList => 'Ei listassa';

  @override
  String get ovAddMenu => 'Lisää';

  @override
  String get ovCloseAddMenu => 'Sulje lisäysvalikko';

  @override
  String get ovAddTask => 'Lisää tehtävä';

  @override
  String get ovNewList => 'Uusi lista';

  @override
  String get ovNewEvent => 'Uusi tapahtuma';

  @override
  String get ovNewTask => 'Uusi tehtävä';

  @override
  String get ovNewSubtask => 'Uusi alatehtävä';

  @override
  String get ovRenameTask => 'Nimeä tehtävä uudelleen';

  @override
  String get ovRenameList => 'Nimeä lista uudelleen';

  @override
  String get ovRename => 'Nimeä uudelleen';

  @override
  String get ovFocus => 'Fokus…';

  @override
  String get ovSchedule => 'Aikataulu…';

  @override
  String get ovHabitAndTarget => 'Tapa ja tavoitearvo…';

  @override
  String get ovGoals => 'Tavoitteet…';

  @override
  String get ovAddSubtask => 'Lisää alatehtävä';

  @override
  String get ovAddEvent => 'Lisää tapahtuma';

  @override
  String get ovColour => 'Väri…';

  @override
  String get ovMoveUp => 'Siirrä ylös';

  @override
  String get ovMoveDown => 'Siirrä alas';

  @override
  String get ovIndent => 'Tee yllä olevan tehtävän alatehtävä';

  @override
  String get ovOutdent => 'Siirrä yksi taso ylemmäs';

  @override
  String get ovMoveToList => 'Siirrä listaan…';

  @override
  String get ovMoveToListTitle => 'Siirrä listaan';

  @override
  String get ovNoList => 'Ei listaa';

  @override
  String get ovColourTitle => 'Väri';

  @override
  String get ovNoColour => 'Ei väriä';

  @override
  String get ovColorRed => 'Punainen';

  @override
  String get ovColorOrange => 'Oranssi';

  @override
  String get ovColorAmber => 'Meripihka';

  @override
  String get ovColorOlive => 'Oliivi';

  @override
  String get ovColorGreen => 'Vihreä';

  @override
  String get ovColorTeal => 'Sinivihreä';

  @override
  String get ovColorCyan => 'Syaani';

  @override
  String get ovColorBlue => 'Sininen';

  @override
  String get ovColorIndigo => 'Indigo';

  @override
  String get ovColorPurple => 'Violetti';

  @override
  String get ovColorPink => 'Pinkki';

  @override
  String get ovColorBrown => 'Ruskea';

  @override
  String ovComplete(Object title) {
    return 'Merkitse tehdyksi: $title';
  }

  @override
  String ovMarkNotDone(Object title) {
    return 'Merkitse tekemättömäksi: $title';
  }

  @override
  String ovDoneFromMeasurements(Object title) {
    return 'Tehty mittausten perusteella: $title';
  }

  @override
  String ovExpand(Object title) {
    return 'Laajenna: $title';
  }

  @override
  String ovCollapse(Object title) {
    return 'Tiivistä: $title';
  }

  @override
  String ovDragHandle(Object title) {
    return 'Siirrä vetämällä: $title';
  }

  @override
  String ovListTrashed(Object title) {
    return '\"$title\" siirrettiin roskakoriin tehtävineen ja tapahtumineen.';
  }

  @override
  String ovColourSwatch(Object name) {
    return '$name';
  }

  @override
  String ovEventLabel(Object title) {
    return 'Tapahtuma: $title';
  }

  @override
  String ovItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kohdetta',
      one: '1 kohde',
      zero: 'Tyhjä',
    );
    return '$_temp0';
  }

  @override
  String get tlTimeline => 'Aikajana';

  @override
  String get tlGoToToday => 'Siirry tähän päivään';

  @override
  String get tlAllDay => 'Koko päivä';

  @override
  String get tlNothingPlanned =>
      'Ei vielä suunniteltua. Suunnittelemasi tehtävät ja tapahtumat näkyvät tässä.';

  @override
  String get tlNothingThisDay => 'Ei suunniteltua.';

  @override
  String get tlShowMonth => 'Näytä kuukausikalenteri';

  @override
  String get tlHideMonth => 'Piilota kuukausikalenteri';

  @override
  String get tlTruncated => 'Kaikkea ei näytetä';

  @override
  String get tlTruncatedHint =>
      'Kohteita on enemmän kuin Asetukset → Kalenteri -rajassa.';

  @override
  String get tlLoading => 'Ladataan aikajanaa';

  @override
  String tlOverdue(int count) {
    return 'Myöhässä ($count)';
  }

  @override
  String get tlShowOverdue => 'Näytä myöhästyneet tehtävät';

  @override
  String get tlHideOverdue => 'Piilota myöhästyneet tehtävät';

  @override
  String tlDayHeader(Object relative, Object date) {
    return '$relative · $date';
  }

  @override
  String get calDay => 'Päivä';

  @override
  String get calWeek => 'Viikko';

  @override
  String get calMonth => 'Kuukausi';

  @override
  String get calYear => 'Vuosi';

  @override
  String get calGoToToday => 'Siirry tähän päivään';

  @override
  String get calPrevious => 'Edellinen';

  @override
  String get calNext => 'Seuraava';

  @override
  String get calZoomIn => 'Lähennä';

  @override
  String get calZoomOut => 'Loitonna';

  @override
  String get calShowNight => 'Näytä yötunnit';

  @override
  String get calHideNight => 'Piilota yötunnit';

  @override
  String calNightFold(Object from, Object to) {
    return '$from–$to piilotettu. Näytä';
  }

  @override
  String get calOpenTimeline => 'Avaa aikajana';

  @override
  String get calMore => 'Lisää';

  @override
  String get moreOptions => 'Lisää valintoja';

  @override
  String get calManageCalendars => 'Hallitse kalentereita';

  @override
  String get calNewEvent => 'Uusi tapahtuma';

  @override
  String get calNewTask => 'Uusi tehtävä';

  @override
  String get calScheduleTask => 'Aikatauluta tehtävä tähän…';

  @override
  String calSlotTitle(Object date, Object time) {
    return '$date klo $time';
  }

  @override
  String get calPickTask => 'Mikä tehtävä aikataulutetaan?';

  @override
  String get calNoUnscheduled =>
      'Kaikilla avoimilla tehtävillä on jo aikataulu.';

  @override
  String get calNow => 'Nyt';

  @override
  String get calLoading => 'Ladataan kalenteria';

  @override
  String get calLoadError => 'Kalenteria ei voitu ladata.';

  @override
  String calDayItems(Object date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kohdetta',
      one: '1 kohde',
      zero: 'ei suunniteltua',
    );
    return '$date, $_temp0';
  }

  @override
  String calAllDayMore(int count) {
    return '+$count';
  }

  @override
  String get calNightHours => 'Yötunnit';

  @override
  String get calNightHoursHint =>
      'Piilotettu päivä- ja viikkonäkymissä, kunnes ne näytetään.';

  @override
  String calNightFrom(Object time) {
    return 'Alkaen $time';
  }

  @override
  String calNightTo(Object time) {
    return 'Päättyen $time';
  }

  @override
  String get navOverview => 'Yleiskatsaus';

  @override
  String get navTimeline => 'Aikajana';

  @override
  String get navCalendar => 'Kalenteri';

  @override
  String get navHabits => 'Tavat';

  @override
  String get navFocus => 'Fokus';

  @override
  String get fsToday => 'Tänään';

  @override
  String get fsLast7 => 'Viimeiset 7 päivää';

  @override
  String get fsAllTime => 'Kaikkiaan';

  @override
  String fsSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count istuntoa',
      one: '1 istunto',
      zero: 'Ei istuntoja',
    );
    return '$_temp0';
  }

  @override
  String get fsLast14 => 'Viimeiset 14 päivää';

  @override
  String get fsByTask => 'Tehtävittäin';

  @override
  String get fsNoTask => 'Fokus ilman tehtävää';

  @override
  String get fsGoneTask => 'Poistettu tehtävä';

  @override
  String fsLastDay(String date) {
    return 'Viimeksi: $date';
  }

  @override
  String get fsEmpty =>
      'Yhtään fokusistuntoa ei ole vielä laskettu. Aloita ajastinpainikkeella ja tallenna se lopuksi.';

  @override
  String get fsStart => 'Aloita fokusistunto';

  @override
  String fsHoursMinutes(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String fsMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get fsLessThanMinute => 'Alle minuutti';

  @override
  String fsDayBar(String day, String time) {
    return '$day: $time';
  }

  @override
  String get fsTaskSection => 'Fokus tähän tehtävään';

  @override
  String get fsTaskNone => 'Tähän tehtävään ei ole vielä laskettu fokusta.';

  @override
  String fsTaskSummary(String time, String sessions) {
    return '$time · $sessions';
  }

  @override
  String fsTaskAverage(String time) {
    return 'keskimäärin $time istuntoa kohden';
  }

  @override
  String get fsRecent => 'Viimeisimmät istunnot';

  @override
  String continueWithProvider(String provider) {
    return 'Jatka palvelulla $provider';
  }

  @override
  String get createAccount => 'Luo tili';

  @override
  String get createAccountButton => 'Luo tili';

  @override
  String get forgotPassword => 'Unohtuiko salasana?';

  @override
  String get yourName => 'Nimesi';

  @override
  String get confirmPassword => 'Vahvista salasana';

  @override
  String get newPassword => 'Uusi salasana';

  @override
  String passwordHint(int count) {
    return 'Vähintään $count merkkiä';
  }

  @override
  String passwordTooShort(int count) {
    return 'Käytä vähintään $count merkkiä.';
  }

  @override
  String get passwordsDiffer => 'Salasanat eivät ole samat.';

  @override
  String get enterValidEmail => 'Anna kelvollinen sähköpostiosoite.';

  @override
  String get emailCodeTitle => 'Anna koodi';

  @override
  String codeSentConfirm(String email) {
    return 'Lähetimme 6-numeroisen koodin osoitteeseen $email uuden tilin vahvistamiseksi. Jos tällä sähköpostilla on jo tili, koodia ei tule: kirjaudu sisään tai nollaa salasana.';
  }

  @override
  String codeSentReset(String email) {
    return 'Jos osoitteella $email on tili, 6-numeroinen koodi uuden salasanan valintaan on tulossa.';
  }

  @override
  String get checkSpam =>
      'Eikö näy? Katso roskapostikansio tai lähetä uusi koodi.';

  @override
  String get emailCode => '6-numeroinen koodi';

  @override
  String get enterSixDigits => 'Anna sähköpostin 6 numeroa.';

  @override
  String get sendNewCode => 'Lähetä uusi koodi';

  @override
  String get newCodeSent => 'Uusi koodi on tulossa.';

  @override
  String get confirmAndSignIn => 'Vahvista ja kirjaudu';

  @override
  String get resetPasswordTitle => 'Nollaa salasana';

  @override
  String get resetPasswordIntro =>
      'Anna tilisi sähköpostiosoite. Lähetämme koodin, jolla voit valita uuden salasanan.';

  @override
  String get sendCode => 'Lähetä koodi';

  @override
  String get savePasswordAndSignIn => 'Tallenna ja kirjaudu';

  @override
  String get passwordChanged => 'Salasana vaihdettu. Olet kirjautunut sisään.';

  @override
  String get accountCreated => 'Tili luotu. Olet kirjautunut sisään.';

  @override
  String get authWrongCode => 'Koodi on väärä tai vanhentunut. Lähetä uusi.';

  @override
  String get authTooMany =>
      'Liian monta yritystä. Yritä uudelleen muutaman minuutin kuluttua.';

  @override
  String get authWeakPassword =>
      'Salasana on liian heikko. Käytä pidempää, jossa on kirjaimia ja numeroita.';

  @override
  String get authAccountExists =>
      'Tällä sähköpostilla on jo tili. Kirjaudu sisään tai nollaa salasana.';

  @override
  String get authInvalidEmail => 'Tätä sähköpostiosoitetta ei voi käyttää.';

  @override
  String get apCompleteButton => 'Valmis-ruutu kohteissa';

  @override
  String get apCompleteButtonHint =>
      'Yleiskatsauksessa, aikajanalla ja kalenterissa. Pois: merkitse valmiiksi kohteen asetusvalikosta.';

  @override
  String get itMarkCompleted => 'Merkitse valmiiksi';

  @override
  String get itMarkNotCompleted => 'Merkitse keskeneräiseksi';

  @override
  String tpColourFromRoot(String title) {
    return 'Sama kuin $title';
  }

  @override
  String get placeSection => 'Paikka';

  @override
  String get placeNameHint => 'Esimerkiksi: Rakennus A';

  @override
  String get placeDetail => 'Lisätiedot';

  @override
  String get placeDetailHint => 'Esimerkiksi: portti B, 10. kerros, huone 1016';

  @override
  String get placePoint => 'Karttapiste';

  @override
  String get placePointHint =>
      'Liitä karttalinkki tai kirjoita 21.0285, 105.8542';

  @override
  String placeFound(String point) {
    return 'Kartalla kohdassa $point';
  }

  @override
  String get placeNotFound =>
      'Tekstissä ei ole karttapistettä. Liitä karttalinkki tai kaksi lukua.';

  @override
  String get placeReadShortLink => 'Lue tämä lyhytlinkki';

  @override
  String get placeShortLinkFailed =>
      'Lyhytlinkkiä ei voitu lukea. Avaa se selaimessa ja kopioi koko osoite.';

  @override
  String get placeAdd => 'Lisää paikka';

  @override
  String get placeEdit => 'Muuta paikkaa';

  @override
  String get placeRemove => 'Poista';

  @override
  String get placeOpenMap => 'Avaa kartalla';

  @override
  String get linksSection => 'Linkit';

  @override
  String get linkAdd => 'Lisää linkki';

  @override
  String get linkEdit => 'Muuta linkkiä';

  @override
  String get linkRemove => 'Poista linkki';

  @override
  String get linkUrl => 'Verkko-osoite';

  @override
  String get linkTitle => 'Otsikko (valinnainen)';

  @override
  String get linkInvalid =>
      'Kirjoita verkko-osoite, esimerkiksi https://example.com.';

  @override
  String get linkOpenFailed => 'Tätä ei voitu avata.';

  @override
  String get docLinkOne => 'Linkitä asiakirja';

  @override
  String docUnlinkFrom(String title) {
    return 'Poista linkki kohteeseen $title';
  }

  @override
  String get clSection => 'Tarkistuslista';

  @override
  String clForDate(String date) {
    return 'Tarkistuslista: $date';
  }

  @override
  String get clForThisTime => 'Tämän kerran tarkistuslista';

  @override
  String get clAddHint => 'Lisää kohta';

  @override
  String get clAdd => 'Lisää';

  @override
  String get clEdit => 'Muuta kohtaa';

  @override
  String clRemove(String text) {
    return 'Poista $text';
  }

  @override
  String clTick(String text) {
    return 'Merkitse $text';
  }

  @override
  String clUntick(String text) {
    return 'Poista merkintä: $text';
  }

  @override
  String clProgress(int done, int total) {
    return '$done/$total';
  }

  @override
  String get clPerTimeHint =>
      'Merkitään kerta kerralta: avaa kerta aikajanalta tai kalenterista. Muutokset tässä koskevat jokaista kertaa.';

  @override
  String get clOwnNote => 'Tällä kerralla on oma lista.';

  @override
  String get clFollowNote =>
      'Tehtävän lista, merkitty tälle kerralle. Muutos tässä koskee vain tätä kertaa.';

  @override
  String get clEmptyOwn => 'Tälle kerralle ei ole listalla mitään.';

  @override
  String get clCopyEarlier => 'Kopioi aiemman kerran lista…';

  @override
  String get clEarlierTitle => 'Mikä lista kopioidaan?';

  @override
  String get clNoEarlier => 'Millään muulla kerralla ei vielä ole omaa listaa.';

  @override
  String get clAnotherTime => 'Muu kerta';

  @override
  String clItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kohtaa',
      one: '1 kohta',
    );
    return '$_temp0';
  }

  @override
  String get clMenu => 'Tarkistuslistan toiminnot';

  @override
  String clTooMany(int max) {
    return 'Tarkistuslistassa on enintään $max kohtaa.';
  }

  @override
  String get filesSection => 'Tiedostot';

  @override
  String get filesAdd => 'Lisää tiedosto tai kuva';

  @override
  String get filesRemove => 'Poista tiedosto';

  @override
  String filesAlready(String name) {
    return '$name on jo täällä.';
  }

  @override
  String filesElsewhere(String size) {
    return '$size · toisella laitteella';
  }

  @override
  String get filesElsewhereShort => 'Toisella laitteella';

  @override
  String get filesUnreadableShort => 'Ei voi lukea';

  @override
  String get filesOnThisDevice =>
      'Tiedostot pysyvät laitteella, jolla ne lisättiin; muut laitteet näyttävät niiden nimet.';

  @override
  String get tvScope => 'Muutokset koskevat';

  @override
  String get tvEveryTime => 'Jokaista kertaa';

  @override
  String get tvThisRepeat => 'Tätä toistoa';

  @override
  String tvOnlyDate(String date) {
    return 'Vain $date';
  }

  @override
  String get tvOnlyThisTime => 'Vain tätä kertaa';

  @override
  String get tvFromTask => 'Kuten tehtävässä';

  @override
  String get tvFromRepeat => 'Kuten tämän toiston joka kerralla';

  @override
  String get tvSetHere => 'Muutettu tässä';

  @override
  String get tvClear => 'Poista tämä muutos';

  @override
  String get tvChooseSubtasks => 'Valitse alitehtävät…';

  @override
  String get tvSubtasksTitle => 'Näiden kertojen alitehtävät';

  @override
  String get tvAllSubtasks => 'Kaikki alitehtävät';

  @override
  String tvSomeSubtasks(int shown, int total) {
    return '$shown/$total alitehtävää';
  }

  @override
  String get clRepeatOwnNote =>
      'Tämän toiston jokainen kerta alkaa tästä listasta.';

  @override
  String get clRepeatFollowNote =>
      'Tehtävän lista. Muutos tässä koskee tämän toiston jokaista kertaa.';

  @override
  String get clFollowRepeatNote =>
      'Tämän toiston lista, merkitty tälle kerralle. Muutos tässä koskee vain tätä kertaa.';

  @override
  String get lockTitle => 'Lukitse alitehtävät';

  @override
  String get lockHint =>
      'Ne pysyvät paikallaan yleiskatsauksessa: ei vetämistä eikä siirtämistä.';

  @override
  String get lockLock => 'Lukitse alitehtävät';

  @override
  String get lockUnlock => 'Avaa alitehtävien lukitus';

  @override
  String subtreeCount(int done, int total) {
    return '$done/$total alitehtävää';
  }

  @override
  String subtreeRemove(String title) {
    return 'Poista $title tältä kerralta';
  }

  @override
  String get timePageTitle => 'Tämä kerta';

  @override
  String get timeOpenDetails => 'Tämän kerran tiedot';

  @override
  String get timeOpenWholeTask => 'Näytä koko tehtävä';

  @override
  String get timeOpenWholeEvent => 'Näytä koko tapahtuma';

  @override
  String get timeRenameThis => 'Nimeä tämä kerta';

  @override
  String get timeChangePlaceThis => 'Vaihda tämän kerran paikka';

  @override
  String get timeUndoThis => 'Kumoa tämän kerran muutokset';

  @override
  String timeRenamedFrom(String title) {
    return 'Vain tällä kerralla; tapahtuman nimi on $title';
  }

  @override
  String get timeOnce => 'Kerran';

  @override
  String get timeRepeats => 'Toistuu';

  @override
  String get timeExtra => 'Muu kerta';

  @override
  String get timeMoved => 'Siirretty';

  @override
  String get timeCancelled => 'Peruttu';

  @override
  String get evNotesFromEvent => 'Kuten tapahtumassa';

  @override
  String get apWorkspace => 'Työtila leveissä ikkunoissa';

  @override
  String get apWorkspaceHint =>
      'Sivupalkki ja välilehdet: näkymät, tehtävät, kerrat, tapahtumat ja asiakirjat avautuvat välilehtinä. Pois: yksi näkymä kerrallaan.';

  @override
  String get wsOpenToSide => 'Avaa viereen';

  @override
  String get wsMoveLeft => 'Siirrä vasempaan ruutuun';

  @override
  String get wsMoveRight => 'Siirrä oikeaan ruutuun';

  @override
  String get wsCloseOthers => 'Sulje muut välilehdet';

  @override
  String get wsQuickOpenHint =>
      'Siirry välilehteen, näkymään, tehtävään, tapahtumaan, asiakirjaan tai tavoitteeseen';

  @override
  String get wsQuickOpenNothing => 'Ei osumia';

  @override
  String get wsEventGone => 'Tätä tapahtumaa ei ole enää.';

  @override
  String get stResults => 'Mitattavat tehtävät';

  @override
  String get stSyncAssistant => 'Synkronointi ja avustaja';

  @override
  String get apCardStyle => 'Kortit';

  @override
  String get apCardStyleHint =>
      'Miten tehtävät, tapahtumat ja listat näyttävät värinsä yleiskatsauksessa ja aikajanalla.';

  @override
  String get apCardSideBar => 'Sivupalkki';

  @override
  String get apCardFilled => 'Täytetty';

  @override
  String get calColours => 'Värit';

  @override
  String get calColoursHint =>
      'Lauantai ja sunnuntai kalentereissa ja aikajanalla sekä aikajanan päiväotsikot.';

  @override
  String get calSaturday => 'Lauantai';

  @override
  String get calSunday => 'Sunnuntai';

  @override
  String get calDayHeaders => 'Aikajanan päiväotsikot';

  @override
  String get calDayHeadersHint =>
      'Kuten teema. Tänään, lauantai ja sunnuntai pitävät omansa.';

  @override
  String get calColourNone => 'Ei mitään (kuten teema)';

  @override
  String get cpHex => 'Hex-koodi';

  @override
  String get cpSample => 'la 12 · su 13';

  @override
  String get cpNone => 'Ei väriä';

  @override
  String get cpUse => 'Käytä';

  @override
  String get cpShade => 'Sävy: kylläisyys ja kirkkaus';

  @override
  String get cpHue => 'Värisävy';

  @override
  String get docNewMindmap => 'Uusi miellekartta';

  @override
  String get docNewFlowchart => 'Uusi vuokaavio';

  @override
  String get docNewSketch => 'Uusi luonnos';

  @override
  String get docNewFlashcards => 'Uudet muistikortit';

  @override
  String docComingSoon(String what) {
    return '$what: tulossa myöhemmässä versiossa.';
  }

  @override
  String get tlShowGrid => 'Näytä aikaruudukkona';

  @override
  String get tlShowList => 'Näytä luettelona';

  @override
  String get tlSkipEmptyDays => 'Ohita päivät ilman kohteita';

  @override
  String get tlShowEveryDay => 'Näytä kaikki päivät';

  @override
  String get stLinkPreview => 'Linkitetty asiakirja';

  @override
  String get stLinkPreviewHint =>
      'Linkin napautus näyttää asiakirjan alun; avaa se tai jatka lukemista';

  @override
  String get stLinkPreviewSheet => 'Alhaalla';

  @override
  String get stLinkPreviewPopup => 'Ponnahdusikkunassa';

  @override
  String get docToolToggle => 'Taitettava (kytkin)';

  @override
  String get docToggleOpen => 'Näytä sisältö';

  @override
  String get docToggleClose => 'Piilota sisältö';

  @override
  String docFoldedLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count riviä lisää',
      one: '1 rivi lisää',
    );
    return '$_temp0';
  }

  @override
  String get addKindTask => 'Tehtävä';

  @override
  String get addKindEvent => 'Tapahtuma';

  @override
  String get addNewSubtask => 'Uusi alitehtävä';

  @override
  String get addWhen => 'Milloin';

  @override
  String get addStart => 'Alku';

  @override
  String get addEnd => 'Loppu';

  @override
  String get addDue => 'Määräaika';

  @override
  String get addRepeat => 'Toista';

  @override
  String get addFullPage => 'Avaa koko sivu';

  @override
  String get addTitleNeeded => 'Kirjoita otsikko.';

  @override
  String get addStartNeeded => 'Valitse, milloin se alkaa.';

  @override
  String addSavedNotAll(String why) {
    return 'Lisätty, mutta ei kaikkea: $why';
  }

  @override
  String spanLabel(int n, String when) {
    return '$n. $when';
  }

  @override
  String get whenOnGrid => 'Valitse aikaruudukosta';

  @override
  String get whenOnFields => 'Valitse kentillä';

  @override
  String get gridSpansHint =>
      'Napauta vapaata aikaa lisätäksesi sen. Ensimmäinen on sen oma aika; muut ovat muita aikoja.';

  @override
  String get gridZoneFirst =>
      'Ruudukko käyttää tämän laitteen kelloa: aseta ensin aikavyöhykkeeksi laitteen.';

  @override
  String spanRemove(String when) {
    return 'Poista $when';
  }

  @override
  String get itemTimes => 'Sen ajat';

  @override
  String get itemTimesGrid => 'Ruudukko';

  @override
  String get itemTimesList => 'Luettelo';

  @override
  String get itemTimesNone => 'Mitään ei ole vielä suunniteltu.';

  @override
  String get calPinDocument => 'Kiinnitä asiakirja tähän';

  @override
  String get calPickDocument => 'Mikä asiakirja kiinnitetään?';

  @override
  String get calNoDocuments => 'Ei vielä asiakirjoja.';

  @override
  String pinToRead(String time) {
    return 'Luettavaksi, $time';
  }

  @override
  String get pinRemove => 'Poista kiinnitys';

  @override
  String get pinOpen => 'Avaa asiakirja';

  @override
  String get navArrange => 'Järjestä valikko';

  @override
  String get navArrangeSetting =>
      'Järjestys ja näkyvät kohdat tällä laitteella';

  @override
  String get navArrangeTitle => 'Järjestä valikko';

  @override
  String get navArrangeHint =>
      'Vedä kahvasta muuttaaksesi järjestystä; poista valinta piilottaaksesi. Vain tällä laitteella.';

  @override
  String navArrangeDrag(String name) {
    return 'Vedä $name';
  }

  @override
  String get navArrangeAlways => 'Näkyy aina';

  @override
  String get navArrangeReset => 'Kuten alussa';

  @override
  String get navArrangeDone => 'Valmis';

  @override
  String get docNewFolder => 'Uusi kansio';

  @override
  String get docRenameFolder => 'Nimeä kansio uudelleen';

  @override
  String get docNotInFolder => 'Ei kansiossa';

  @override
  String get docMoveToFolder => 'Siirrä kansioon…';

  @override
  String get docPickFolder => 'Mihin kansioon?';

  @override
  String get docNoFolder => 'Ei kansiota';

  @override
  String docFolderTrashed(String title) {
    return '”$title” siirrettiin roskakoriin asiakirjoineen.';
  }

  @override
  String docFolderCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count asiakirjaa',
      one: '1 asiakirja',
      zero: 'Tyhjä',
    );
    return '$_temp0';
  }

  @override
  String get docFolderEmpty => 'Tässä kansiossa ei ole vielä asiakirjoja.';

  @override
  String get mmUndo => 'Kumoa';

  @override
  String get mmRedo => 'Tee uudelleen';

  @override
  String get mmAddChild => 'Lisää alakohta';

  @override
  String get mmAddSibling => 'Lisää samalle tasolle';

  @override
  String get mmEdit => 'Muokkaa tekstiä';

  @override
  String get mmDelete => 'Poista';

  @override
  String get mmDeleteNodeOnly => 'Poista kohta, säilytä alakohdat';

  @override
  String get mmDuplicate => 'Monista haara';

  @override
  String get mmPromote => 'Siirrä tasoa ylemmäs';

  @override
  String get mmDemote => 'Siirrä tasoa alemmas';

  @override
  String get mmMoveUp => 'Siirrä ylös';

  @override
  String get mmMoveDown => 'Siirrä alas';

  @override
  String get mmCollapse => 'Kutista';

  @override
  String get mmExpand => 'Laajenna';

  @override
  String get mmExpandAll => 'Laajenna kaikki';

  @override
  String get mmCollapseAll => 'Kutista kaikki';

  @override
  String get mmFocusBranch => 'Keskity haaraan';

  @override
  String get mmShowWholeMap => 'Näytä koko kartta';

  @override
  String get mmFitToScreen => 'Sovita näytölle';

  @override
  String get mmCenterRoot => 'Keskitä juuri';

  @override
  String get mmCenterSelected => 'Keskitä valittu';

  @override
  String get mmZoomIn => 'Lähennä';

  @override
  String get mmZoomOut => 'Loitonna';

  @override
  String get mmLink => 'Linkitä toiseen kohtaan';

  @override
  String get mmLinkHint => 'Napauta kohtaa, johon linkität';

  @override
  String get mmCancel => 'Peruuta';

  @override
  String get mmDone => 'Valmis';

  @override
  String get mmSearch => 'Hae';

  @override
  String get mmSearchHint => 'Hae tekstistä ja muistiinpanoista';

  @override
  String get mmNoResults => 'Ei tuloksia';

  @override
  String get mmLayout => 'Asettelu';

  @override
  String get mmTheme => 'Teema';

  @override
  String get mmExportTitle => 'Vie';

  @override
  String get mmImportTitle => 'Tuo';

  @override
  String get mmProperties => 'Ominaisuudet';

  @override
  String get mmOutline => 'Jäsennys';

  @override
  String get mmText => 'Teksti';

  @override
  String get mmNotes => 'Muistiinpanot';

  @override
  String get mmTags => 'Tunnisteet';

  @override
  String get mmAddTag => 'Lisää tunniste';

  @override
  String get mmReferences => 'Linkit kohteisiin';

  @override
  String get mmAddReference => 'Linkitä kohde';

  @override
  String get mmRelationships => 'Linkit kohtien välillä';

  @override
  String get mmRelationshipLabel => 'Nimiö';

  @override
  String get mmRemoveRelationship => 'Poista linkki';

  @override
  String get mmReverseRelationship => 'Käännä suunta';

  @override
  String get mmBackground => 'Täyttö';

  @override
  String get mmTextColor => 'Tekstin väri';

  @override
  String get mmShape => 'Muoto';

  @override
  String get mmBorder => 'Reunus';

  @override
  String get mmIcon => 'Kuvake';

  @override
  String get mmBold => 'Lihavoitu';

  @override
  String get mmItalic => 'Kursiivi';

  @override
  String get mmAlignment => 'Tasaus';

  @override
  String get mmClear => 'Tyhjennä';

  @override
  String get mmNoSelection => 'Valitse kohta nähdäksesi sen ominaisuudet';

  @override
  String get mmMore => 'Lisää';

  @override
  String get mmHiddenNodes => 'piilossa';

  @override
  String get mmMissingReference => 'Ei saatavilla';

  @override
  String get mmMinimap => 'Pienoiskartta';

  @override
  String get mmLayoutLeftToRight => 'Vasemmalta oikealle';

  @override
  String get mmLayoutRightToLeft => 'Oikealta vasemmalle';

  @override
  String get mmLayoutTopToBottom => 'Ylhäältä alas';

  @override
  String get mmLayoutBalanced => 'Molemmat puolet';

  @override
  String get mmLayoutRadial => 'Säteittäinen';

  @override
  String get mmShapeRounded => 'Pyöristetty';

  @override
  String get mmShapeRectangle => 'Suorakulmio';

  @override
  String get mmShapeEllipse => 'Ellipsi';

  @override
  String get mmShapePill => 'Kapseli';

  @override
  String get mmShapeUnderline => 'Alleviivaus';

  @override
  String get mmShapeNone => 'Ei muotoa';

  @override
  String get mmBorderSolid => 'Yhtenäinen';

  @override
  String get mmBorderDashed => 'Katkoviiva';

  @override
  String get mmBorderDotted => 'Pisteviiva';

  @override
  String get mmBorderNone => 'Ei mitään';

  @override
  String get mmAlignStart => 'Alku';

  @override
  String get mmAlignCenter => 'Keskelle';

  @override
  String get mmAlignEnd => 'Loppu';

  @override
  String get mmExportPng => 'Vie kuvana (PNG)';

  @override
  String get mmExportPdf => 'Vie PDF-tiedostona';

  @override
  String get mmExportSvg => 'Vie SVG-tiedostona';

  @override
  String get mmExportOpml => 'Vie jäsennyksenä (OPML)';

  @override
  String get mmExportMarkdown => 'Vie Markdown-muodossa';

  @override
  String get mmExportFailed => 'Miellekarttaa ei voitu viedä.';

  @override
  String get fcCanvasLabel => 'Vuokaavion piirtoalue';

  @override
  String get fcUndo => 'Kumoa';

  @override
  String get fcRedo => 'Tee uudelleen';

  @override
  String get fcDelete => 'Poista';

  @override
  String get fcDuplicate => 'Monista';

  @override
  String get fcCopy => 'Kopioi';

  @override
  String get fcCut => 'Leikkaa';

  @override
  String get fcPaste => 'Liitä';

  @override
  String get fcSelectAll => 'Valitse kaikki';

  @override
  String get fcGroup => 'Ryhmitä';

  @override
  String get fcUngroup => 'Pura ryhmitys';

  @override
  String get fcEditText => 'Muokkaa tekstiä';

  @override
  String get fcZoomIn => 'Lähennä';

  @override
  String get fcZoomOut => 'Loitonna';

  @override
  String get fcFitToScreen => 'Sovita näyttöön';

  @override
  String get fcActualSize => 'Todellinen koko';

  @override
  String get fcCenterOnSelection => 'Keskitä valintaan';

  @override
  String get fcSnapToGrid => 'Kohdista ruudukkoon';

  @override
  String get fcShowGrid => 'Näytä ruudukko';

  @override
  String get fcPanTool => 'Siirtotyökalu';

  @override
  String get fcSelectTool => 'Valintatyökalu';

  @override
  String get fcAddStep => 'Lisää vaihe tähän';

  @override
  String get fcPalette => 'Muodot';

  @override
  String get fcProperties => 'Ominaisuudet';

  @override
  String get fcText => 'Teksti';

  @override
  String get fcNote => 'Muistiinpano';

  @override
  String get fcType => 'Tyyppi';

  @override
  String get fcShape => 'Muoto';

  @override
  String get fcFillColor => 'Täyttöväri';

  @override
  String get fcLabel => 'Nimiö';

  @override
  String get fcCondition => 'Ehto';

  @override
  String get fcRoute => 'Yhdysviiva';

  @override
  String get fcDirection => 'Nuolet';

  @override
  String get fcLineStyle => 'Viiva';

  @override
  String get fcTitle => 'Otsikko';

  @override
  String get fcNothingSelected => 'Mitään ei ole valittu';

  @override
  String get fcManySelected => 'Useita kohteita valittu';

  @override
  String get fcDefaultColor => 'Oletus';

  @override
  String get fcTextColor => 'Tekstin väri';

  @override
  String get fcLineColor => 'Viivan väri';

  @override
  String get fcBold => 'Lihavoitu';

  @override
  String get fcItalic => 'Kursiivi';

  @override
  String get fcFontSize => 'Tekstin koko';

  @override
  String get fcTags => 'Tunnisteet (pilkuin eroteltuina)';

  @override
  String get fcIcon => 'Kuvake';

  @override
  String get fcLineWidth => 'Viivan paksuus';

  @override
  String get fcResetRoute => 'Palauta reitti';

  @override
  String get fcWaypoints => 'Taitekohdat';

  @override
  String get fcLanes => 'Uimaradat';

  @override
  String get fcAddLane => 'Lisää rata';

  @override
  String get fcLaneSize => 'Radan leveys';

  @override
  String get fcMoveEarlier => 'Siirrä ylös';

  @override
  String get fcMoveLater => 'Siirrä alas';

  @override
  String get fcDeleteLane => 'Poista rata';

  @override
  String get fcLaneOrientation => 'Ratojen suunta';

  @override
  String get fcLaneRows => 'Rivit';

  @override
  String get fcLaneColumns => 'Sarakkeet';

  @override
  String get fcProfile => 'Tarkistukset';

  @override
  String get fcProfileBasic => 'Perus';

  @override
  String get fcProfileProcess => 'Prosessi';

  @override
  String get fcProfileStrict => 'Tiukka';

  @override
  String get fcOpenSubprocess => 'Avaa aliprosessi';

  @override
  String get fcCreateSubprocess => 'Luo aliprosessi';

  @override
  String get fcAutoLayout => 'Automaattinen asettelu';

  @override
  String get fcLayoutTb => 'Ylhäältä alas';

  @override
  String get fcLayoutBt => 'Alhaalta ylös';

  @override
  String get fcLayoutLr => 'Vasemmalta oikealle';

  @override
  String get fcLayoutRl => 'Oikealta vasemmalle';

  @override
  String get fcApply => 'Käytä';

  @override
  String get fcCancel => 'Peruuta';

  @override
  String get fcSearch => 'Hae';

  @override
  String get fcAllTypes => 'Kaikki tyypit';

  @override
  String get fcNoMatches => 'Ei osumia';

  @override
  String get fcPrevious => 'Edellinen';

  @override
  String get fcNext => 'Seuraava';

  @override
  String get fcSelectUpstream => 'Valitse saapuva polku';

  @override
  String get fcSelectDownstream => 'Valitse lähtevä polku';

  @override
  String get fcSelectConnected => 'Valitse yhdistetyt';

  @override
  String get fcEditLabel => 'Muokkaa nimiötä';

  @override
  String get fcDiagnostics => 'Kaavion tarkistus';

  @override
  String get fcNoProblems => 'Ongelmia ei löytynyt.';

  @override
  String get fcMiniMap => 'Yleiskartta';

  @override
  String get fcTypeStart => 'Alku';

  @override
  String get fcTypeEnd => 'Loppu';

  @override
  String get fcTypeProcess => 'Prosessi';

  @override
  String get fcTypeDecision => 'Päätös';

  @override
  String get fcTypeInput => 'Syöte';

  @override
  String get fcTypeOutput => 'Tuloste';

  @override
  String get fcTypeDocument => 'Asiakirja';

  @override
  String get fcTypeDatabase => 'Tietokanta';

  @override
  String get fcTypeSubprocess => 'Aliprosessi';

  @override
  String get fcTypeConnector => 'Liitin';

  @override
  String get fcTypeManualOperation => 'Manuaalinen työvaihe';

  @override
  String get fcTypeAnnotation => 'Huomautus';

  @override
  String get fcExportPng => 'Vie kuvana (PNG)';

  @override
  String get fcExportJson => 'Vie vuokaaviotiedostona (JSON)';

  @override
  String get fcExportFailed => 'Vuokaaviota ei voitu viedä.';

  @override
  String get skToolPen => 'Kynä';

  @override
  String get skToolEraser => 'Vedon pyyhekumi';

  @override
  String get skToolSelect => 'Valitse ja muunna';

  @override
  String get skToolPan => 'Panoroi';

  @override
  String get skToolShape => 'Muoto';

  @override
  String get skToolText => 'Teksti';

  @override
  String get skToolSticky => 'Tarralappu';

  @override
  String get skToolFrame => 'Kehys';

  @override
  String get skToolConnector => 'Liitin';

  @override
  String get skShapeRectangle => 'Suorakulmio';

  @override
  String get skShapeRoundedRectangle => 'Pyöristetty suorakulmio';

  @override
  String get skShapeEllipse => 'Ellipsi';

  @override
  String get skShapeTriangle => 'Kolmio';

  @override
  String get skShapePolygon => 'Monikulmio';

  @override
  String get skShapeLine => 'Viiva';

  @override
  String get skShapeArrow => 'Nuoli';

  @override
  String get skShapeFreeform => 'Vapaamuotoinen';

  @override
  String get skModeWhiteboard => 'Taulutila (vaihda piirrokseen)';

  @override
  String get skModeSketch => 'Piirrostila (vaihda taulutilaan)';

  @override
  String skShapeTool(String kind) {
    return 'Muoto: $kind';
  }

  @override
  String get skInsertImage => 'Lisää kuva';

  @override
  String get skFrames => 'Kehykset';

  @override
  String get skFrameSelection => 'Kehystä valinta';

  @override
  String get skAddToFrame => 'Lisää valittuun kehykseen';

  @override
  String get skRemoveFromFrame => 'Poista kehyksestä';

  @override
  String get skDeleteFrameWithContents => 'Poista kehys sisältöineen';

  @override
  String get skFillNone => 'Ei täyttöä';

  @override
  String get skFillLight => 'Vaalea täyttö';

  @override
  String get skFillSolid => 'Umpitäyttö';

  @override
  String skFillTooltip(String fill) {
    return 'Muodon täyttö: $fill';
  }

  @override
  String skPolygonSidesTooltip(int sides) {
    return 'Monikulmion sivut: $sides';
  }

  @override
  String skPolygonSidesOption(int sides) {
    return '$sides sivua';
  }

  @override
  String get skRoutingStraight => 'Suora';

  @override
  String get skRoutingOrthogonal => 'Suorakulmainen';

  @override
  String skRoutingTooltip(String name) {
    return 'Reititys: $name';
  }

  @override
  String get skHeadNone => 'Ei mitään';

  @override
  String get skHeadArrow => 'Nuoli';

  @override
  String get skHeadTriangle => 'Kolmio';

  @override
  String skHeadStartTooltip(String head) {
    return 'Alku: $head';
  }

  @override
  String skHeadEndTooltip(String head) {
    return 'Loppu: $head';
  }

  @override
  String get skDashSolid => 'Yhtenäinen';

  @override
  String get skDashDashed => 'Katkoviiva';

  @override
  String get skDashDotted => 'Pisteviiva';

  @override
  String skDashTooltip(String dash) {
    return 'Viiva: $dash';
  }

  @override
  String get skRemoveWaypoints => 'Poista välipisteet';

  @override
  String skFontSizeTooltip(String size) {
    return 'Fonttikoko: $size';
  }

  @override
  String get skBold => 'Lihavoitu';

  @override
  String get skAlignStart => 'Alku';

  @override
  String get skAlignCenter => 'Keskitetty';

  @override
  String get skAlignEnd => 'Loppu';

  @override
  String skAlignTooltip(String align) {
    return 'Tasaus: $align';
  }

  @override
  String get skStickyColor => 'Tarralapun väri';

  @override
  String get skBrushPen => 'Kynä';

  @override
  String get skBrushPencil => 'Lyijykynä';

  @override
  String get skBrushBasic => 'Perus';

  @override
  String get skBrushHighlighter => 'Korostuskynä';

  @override
  String skBrushTooltip(String type) {
    return 'Sivellin: $type';
  }

  @override
  String skColorSwatch(String hex) {
    return 'Väri #$hex';
  }

  @override
  String skColorSwatchSelected(String hex) {
    return 'Väri #$hex, valittu';
  }

  @override
  String skBrushWidth(String width) {
    return 'Leveys $width';
  }

  @override
  String skBrushOpacity(int percent) {
    return 'Peittävyys $percent %';
  }

  @override
  String get skUndo => 'Kumoa';

  @override
  String get skRedo => 'Tee uudelleen';

  @override
  String get skDeleteSelection => 'Poista valinta';

  @override
  String get skDuplicate => 'Monista';

  @override
  String get skArrange => 'Järjestä';

  @override
  String get skZToFront => 'Tuo eteen';

  @override
  String get skZForward => 'Tuo eteenpäin';

  @override
  String get skZBackward => 'Vie taaksepäin';

  @override
  String get skZToBack => 'Vie taakse';

  @override
  String get skAlignAndDistribute => 'Tasaa ja jaa';

  @override
  String get skAlignLeft => 'Tasaa vasemmalle';

  @override
  String get skAlignCenterX => 'Keskitä vaakasuunnassa';

  @override
  String get skAlignRight => 'Tasaa oikealle';

  @override
  String get skAlignTop => 'Tasaa ylös';

  @override
  String get skAlignMiddle => 'Keskitä pystysuunnassa';

  @override
  String get skAlignBottom => 'Tasaa alas';

  @override
  String get skDistributeH => 'Jaa vaakasuunnassa';

  @override
  String get skDistributeV => 'Jaa pystysuunnassa';

  @override
  String get skFitToContent => 'Sovita sisältöön';

  @override
  String get skZoom100 => 'Zoomaa 100 %:iin';

  @override
  String get skLayers => 'Tasot';

  @override
  String get skAddLayer => 'Lisää taso';

  @override
  String skLayerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementtiä',
      one: '1 elementti',
      zero: 'Ei elementtejä',
    );
    return '$_temp0';
  }

  @override
  String get skHideLayer => 'Piilota';

  @override
  String get skShowLayer => 'Näytä';

  @override
  String get skLockLayer => 'Lukitse';

  @override
  String get skUnlockLayer => 'Avaa lukitus';

  @override
  String get skUntitled => 'Nimetön piirros';

  @override
  String skLayerName(int number) {
    return 'Taso $number';
  }

  @override
  String skFrameTitle(int number) {
    return 'Kehys $number';
  }

  @override
  String get skLossyTitle => 'Joitakin kuvia ei voi näyttää';

  @override
  String skLossyMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kuvaa puuttuu',
      one: '1 kuva puuttuu',
    );
    return '$_temp0';
  }

  @override
  String skLossyDamaged(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kuvaa on vaurioitunut',
      one: '1 kuva on vaurioitunut',
    );
    return '$_temp0';
  }

  @override
  String skLossyBoth(String first, String second) {
    return '$first ja $second';
  }

  @override
  String skLossyMessage(String parts) {
    return '$parts. Ne tallennetaan sellaisinaan (viitteet ja vaurioituneet tiedot säilyvät muuttumattomina), joten mitään ei menetetä, mutta niiden tilalla näkyy edelleen paikkamerkki.';
  }

  @override
  String get skLossyConfirm => 'Tallenna silti';

  @override
  String get skActiveLayerMissing => 'Aktiivista tasoa ei enää ole.';

  @override
  String skLayerLocked(String layer) {
    return 'Taso \"$layer\" on lukittu. Avaa lukitus tai valitse toinen taso piirtämistä varten.';
  }

  @override
  String skLayerHidden(String layer) {
    return 'Taso \"$layer\" on piilotettu. Näytä se tai valitse toinen taso piirtämistä varten.';
  }

  @override
  String get skSelectOneFrame =>
      'Valitse yksi kehys sekä elementit, jotka lisätään siihen.';

  @override
  String get skElementLocked => 'Tämä elementti on lukittu.';

  @override
  String get skImageMissing =>
      'Kuva puuttuu. Sen paikkamerkki säilytetään; mitään ei poistettu.';

  @override
  String get skImageDamaged =>
      'Kuva on vaurioitunut. Sen paikkamerkki säilytetään; mitään ei poistettu.';

  @override
  String skConnectorEnds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count liittimen päätä on kiinnitetty kohteisiin, joita ei ole tai jotka eivät voi ottaa liittimiä; ne piirretään viimeiseen tunnettuun paikkaansa ja säilytetään.',
      one:
          '1 liittimen pää on kiinnitetty kohteeseen, jota ei ole tai joka ei voi ottaa liittimiä; se piirretään viimeiseen tunnettuun paikkaansa ja säilytetään.',
    );
    return '$_temp0';
  }

  @override
  String skConnectorValues(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count liittimen tyyliarvoa tämä versio ei tue; oletus näytetään ja alkuperäiset säilyvät tallennettaessa.',
      one:
          '1 liittimen tyyliarvoa tämä versio ei tue; oletus näytetään ja alkuperäinen säilyy tallennettaessa.',
    );
    return '$_temp0';
  }

  @override
  String get skRejNotFound => 'Tätä kohdetta ei enää ole.';

  @override
  String get skRejAlreadyExists => 'Tällä tunnisteella on jo kohde.';

  @override
  String get skRejInsideGroup =>
      'Tämä elementti on ryhmän sisällä. Pura ryhmitys ensin.';

  @override
  String get skRejNotTopLevel =>
      'Tämä toimii vain elementeille, jotka eivät ole ryhmän sisällä.';

  @override
  String get skRejConnectorsTopLevel =>
      'Liittimiä ei voi laittaa ryhmän sisään.';

  @override
  String get skRejCannotAttach =>
      'Liittimet voi kiinnittää vain muotoihin, tekstiin, tarralappuihin ja kuviin.';

  @override
  String get skRejInvalidAnchor =>
      'Tätä pistettä ei voi käyttää liittimen kiinnittämiseen.';

  @override
  String get skRejNoGeometry =>
      'Tällä elementillä ei ole ääriviivaa, jonka kanssa voisi työskennellä.';

  @override
  String get skRejNotALine =>
      'Tämä toimii vain suorille viivoille ja nuolille.';

  @override
  String get skRejEndpointsCoincide =>
      'Kaksi päätä eivät voi olla samassa pisteessä.';

  @override
  String get skRejNotFinite => 'Tämä sijainti on piirtoalueen ulkopuolella.';

  @override
  String get skRejWouldFlip => 'Muotoa ei voi pienentää nollaa pienemmäksi.';

  @override
  String get skRejRotatedNonUniform =>
      'Käännettyjä elementtejä voi muuttaa vain suhteessa.';

  @override
  String get skRejFrameNotRotatable => 'Kehyksiä ei voi kiertää.';

  @override
  String get skRejNotAFrame => 'Valitse tähän kehys.';

  @override
  String get skRejFrameInFrame =>
      'Kehystä ei voi laittaa toisen kehyksen sisään.';

  @override
  String get skRejAlreadyInFrame => 'Tämä elementti on jo kehyksessä.';

  @override
  String get skRejNotInFrame => 'Tämä elementti ei ole kehyksessä.';

  @override
  String get skRejFrameNeedsSize => 'Vedä antaaksesi kehykselle koon.';

  @override
  String get skRejNothingSelected => 'Valitse ensin jotain.';

  @override
  String get skRejNoExtent => 'Valinnalla ei ole kokoa.';

  @override
  String get skRejGroupNeedsTwo =>
      'Valitse vähintään kaksi elementtiä ryhmitettäväksi.';

  @override
  String get skRejDifferentLayers => 'Valitut elementit ovat eri tasoilla.';

  @override
  String get skRejNotAGroup => 'Tämä ei ole ryhmä.';

  @override
  String get skRejNothingToDuplicate => 'Ei ole mitään monistettavaa.';

  @override
  String get skRejAlignNeedsTwo =>
      'Valitse vähintään kaksi elementtiä tasattavaksi.';

  @override
  String get skRejDistributeNeedsThree =>
      'Valitse vähintään kolme elementtiä jaettavaksi.';

  @override
  String get skRejLastLayer => 'Viimeistä tasoa ei voi poistaa.';

  @override
  String get skRejInvalid => 'Tätä muutosta ei voitu tehdä.';

  @override
  String skImportTooLarge(String size, String limit) {
    return 'Kuva on $size Mt; raja on $limit Mt.';
  }

  @override
  String get skImportType =>
      'Tämä tiedosto ei ole PNG-, JPEG-, WebP- tai GIF-kuva.';

  @override
  String get skImportHeader =>
      'Kuvaa ei voitu lukea; tiedosto voi olla vaurioitunut.';

  @override
  String skImportPixels(String width, String height, String limit) {
    return 'Kuva on $width x $height pikseliä; raja on $limit pikseliä per sivu.';
  }

  @override
  String get skPlaceholderMissing => 'Kuva puuttuu';

  @override
  String get skPlaceholderDamaged => 'Kuva vaurioitunut';

  @override
  String get skPlaceholderUnreadable => 'Kuvaa ei voi lukea';

  @override
  String skImageNotExported(String id) {
    return 'Kuvaa ei voitu piirtää ($id); tilalle piirrettiin paikkamerkki.';
  }

  @override
  String get skCanvasLabel => 'Piirtoalue';

  @override
  String get skTextEditorLabel => 'Teksti';

  @override
  String get skThisDeviceOnly => 'Vain tällä laitteella';

  @override
  String get skNeedsUpdate =>
      'Tämän piirroksen on tallentanut LifeFlow\'n uudempi versio. Päivitä LifeFlow avataksesi sen; se säilyy sellaisenaan.';

  @override
  String get skFileMissing =>
      'Tämän piirroksen tiedosto ei ole tällä laitteella tai sitä ei voi lukea.';

  @override
  String get skReasonAutosave => 'Tallennettu automaattisesti';

  @override
  String get skNotSavedBanner => 'Ei tallennettu: joitakin kuvia puuttuu.';

  @override
  String get skExportPng => 'Vie PNG-tiedostona';

  @override
  String get skExportSkch => 'Vie Sketch-tiedostona';

  @override
  String get skExportSizeTitle => 'Valitse koko';

  @override
  String skExportSize(String scale, int width, int height) {
    return '$scale× · $width × $height px';
  }

  @override
  String skExportTooBig(int limit, int side) {
    return 'Liian suuri: yli $side px sivulla tai $limit Mt pikseleitä';
  }

  @override
  String get skExportEmpty => 'Ei viedä mitään: luonnos on tyhjä.';

  @override
  String get skExportFailed => 'Vienti ei onnistunut.';

  @override
  String get skExportBigTitle => 'Suuri tiedosto';

  @override
  String skExportBigBody(int mb) {
    return 'Tiedoston koko on noin $mb Mt. Se luodaan muistissa ja voi kestää hetken. Jatketaanko?';
  }

  @override
  String get skExportContinue => 'Vie';

  @override
  String skExportFileTooBig(int limit, int mb) {
    return 'Liian suuri vietäväksi: noin $mb Mt; enintään $limit Mt.';
  }

  @override
  String get dataPreparingExport => 'Valmistellaan vientiä…';

  @override
  String get dataReadingFile => 'Luetaan tiedostoa…';

  @override
  String get dataRestoring => 'Palautetaan…';

  @override
  String get dataExportBigTitle => 'Suuri vienti';

  @override
  String dataExportBigBody(int mb) {
    return 'Tämän viennin koko on noin $mb Mt. Se kirjoitetaan ensin tälle laitteelle ja kopioidaan sitten valitsemaasi paikkaan. Jatketaanko?';
  }

  @override
  String dataExportOverLimit(int limit, int mb) {
    return 'Tämän viennin koko on noin $mb Mt, enemmän kuin palautuksen $limit Mt. Voit tallentaa sen, mutta tämä versio ei voi palauttaa sitä. Jatketaanko?';
  }

  @override
  String get syReviewSketch =>
      'Molemmat laitteet muuttivat tätä piirrosta. Uudempi näytetään; toinen säilyy luonnoksen historiassa ristiriitakopiona.';

  @override
  String get syFilesNoRoomTitle => 'Palvelimella ei ole tilaa piirroksille';

  @override
  String get syFilesNoRoomBody =>
      'Palvelimen tallennustila on täynnä. Luonnokset jäävät tälle laitteelle odottamaan; kaikki muu synkronoidaan. Pysyvästi poistetut luonnokset poistuvat palvelimelta 30 päivän kuluttua, tai suurempi paketti antaa lisää tilaa.';

  @override
  String get syFilesUnreachableTitle => 'Piirrokset odottavat lähettämistä';

  @override
  String get syFilesUnreachableBody =>
      'Palvelimen tiedostotallennukseen ei saatu yhteyttä. Luonnokset jäävät tälle laitteelle ja lähtevät seuraavassa synkronoinnissa; kaikki muu synkronoitiin.';

  @override
  String get syFilesFailedTitle => 'Palvelin ei ottanut piirroksia vastaan';

  @override
  String get syFilesFailedBody =>
      'Sitä ei ehkä ole vielä määritetty tiedostoille. Luonnokset jäävät tälle laitteelle odottamaan; kaikki muu synkronoidaan.';

  @override
  String syFilesRoom(String used) {
    return 'Piirrokset palvelimella: $used';
  }

  @override
  String get syFilesRoomHint =>
      'Ilmainen paketti sisältää yhteensä 1 Gt tiedostoja.';

  @override
  String get syFilesRoomNearlyFull =>
      'Melkein täynnä: ilmainen paketti sisältää yhteensä 1 Gt tiedostoja. Poista luonnokset, joita et enää tarvitse, niin tilaa vapautuu.';

  @override
  String get navGoals => 'Tavoitteet';

  @override
  String get navSettings => 'Asetukset';

  @override
  String get navProfiles => 'Profiilit';

  @override
  String get habitsAdd => 'Lisää tapa';

  @override
  String get habitsNew => 'Uusi tapa';

  @override
  String get habitsLoadError => 'Tapoja ei voitu ladata.';

  @override
  String get habitsLoading => 'Ladataan tapoja';

  @override
  String get habitsEmpty =>
      'Ei vielä tapoja. Lisää tapa +-painikkeella tai avaa tehtävän valikko ja valitse \"Tapa ja tavoitearvo…\".';

  @override
  String get habitsNoRepeat => 'Ei toistoa';

  @override
  String habitsAddMeasurement(Object title) {
    return 'Lisää mittaus: $title';
  }

  @override
  String get resultsTitle => 'Mitatut tehtävät, jotka merkitään itse';

  @override
  String get resultsHint =>
      'Mitä kustakin jaksosta säilytetään. Muutoksen jälkeen päättyvät jaksot noudattavat sitä, ja jo säilytetty pysyy ennallaan.';

  @override
  String get resultsTarget => 'Arvioi tavoitearvolla';

  @override
  String get resultsTargetHint => 'Saavutettu, ei saavutettu tai ei tietoja.';

  @override
  String get resultsTick => 'Laske merkintä';

  @override
  String get resultsTickHint => 'Tehty, kun merkitty, muuten väliin jäänyt.';

  @override
  String get resultsCouldNotLoad => 'Asetusta ei voitu ladata.';

  @override
  String get calNewAllDayEvent => 'Uusi koko päivän tapahtuma';

  @override
  String get apDragHandles => 'Vetokahvat';

  @override
  String get apDragHandlesHint =>
      'Yleiskatsauksessa. Ilman niitä rivin voi siirtää painamalla sitä pitkään.';

  @override
  String get apAuto => 'Automaattinen';

  @override
  String get apAlways => 'Aina';

  @override
  String get apNever => 'Ei koskaan';

  @override
  String get apFont => 'Fontti';

  @override
  String get apFontSystem => 'Järjestelmä';

  @override
  String get apTextSize => 'Tekstin koko';

  @override
  String apTextSizeValue(int percent) {
    return '$percent %';
  }

  @override
  String get apTextSizeHint => 'Laitteen tekstikoon lisäksi.';

  @override
  String get tpTitle => 'Tehtävä';

  @override
  String get tpGone => 'Tätä tehtävää ei enää ole.';

  @override
  String get tpFocus => 'Fokus';

  @override
  String get tpTrash => 'Siirrä roskakoriin';

  @override
  String get tpRename => 'Nimeä uudelleen';

  @override
  String tpUnder(Object title) {
    return 'Alatehtävä, ylempi tehtävä: $title';
  }

  @override
  String get tpList => 'Lista';

  @override
  String get tpColour => 'Väri';

  @override
  String get tpNotes => 'Muistiinpanot';

  @override
  String get tpNotesHint => 'Lisää muistiinpanoja';

  @override
  String get tpSaveNotes => 'Tallenna muistiinpanot';

  @override
  String get tpPlan => 'Suunnittelu';

  @override
  String get tpSchedule => 'Aikataulu ja muistutukset';

  @override
  String get tpNotScheduled => 'Ei aikataulutettu';

  @override
  String get tpNotTracked => 'Ei seurannassa';

  @override
  String get tpSubtasks => 'Alatehtävät';

  @override
  String get sySync => 'Synkronointi';

  @override
  String get sySyncOff => 'Pois päältä · tiedot pysyvät tällä laitteella';

  @override
  String get syUpToDate => 'Synkronoitu';

  @override
  String syUpToDateAt(Object time) {
    return 'Synkronoitu $time';
  }

  @override
  String get syNotSyncedYet => 'Ei vielä synkronoitu';

  @override
  String get sySyncing => 'Synkronoidaan…';

  @override
  String syWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count muutosta lähetettävänä',
      one: '1 muutos lähetettävänä',
    );
    return '$_temp0';
  }

  @override
  String get syOffline => 'Palvelimeen ei saada yhteyttä · yritetään uudelleen';

  @override
  String get sySignedOut =>
      'Kirjauduttu ulos · kirjaudu sisään synkronoidaksesi';

  @override
  String get syUpdateNeeded => 'Päivitä LifeFlow synkronoinnin jatkamiseksi';

  @override
  String get syKeyChanged =>
      'Määritetty uudelleen toisella laitteella · kytke synkronointi pois ja päälle';

  @override
  String get syWorkspaceGone => 'Synkronoitu kopio poistettiin';

  @override
  String get syNotYours => 'Tämä tili ei voi synkronoida tätä profiilia';

  @override
  String get syFailed => 'Synkronointi epäonnistui · yritetään uudelleen';

  @override
  String syReviewsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count muutosta tarkistettavana',
      one: '1 muutos tarkistettavana',
    );
    return '$_temp0';
  }

  @override
  String syStatusAndReviews(Object status, Object reviews) {
    return '$status · $reviews';
  }

  @override
  String get sySyncThisProfile => 'Synkronoi tämä profiili';

  @override
  String get sySyncThisProfileHint =>
      'Pitää profiilin samana kaikilla laitteilla, jotka on kirjattu tähän tiliin. Päästä päähän salattu: palvelin ei voi lukea tietoja.';

  @override
  String get syNotAvailable =>
      'Synkronointi ei ole käytettävissä tässä LifeFlow-versiossa.';

  @override
  String get sySignInFirst =>
      'Kirjaudu tilille synkronoidaksesi tämän profiilin.';

  @override
  String get syLockedProfile =>
      'Kirjauduttu ulos. Kirjaudu uudelleen sisään synkronoidaksesi tämän profiilin.';

  @override
  String get syOpenProfiles => 'Avaa profiilit';

  @override
  String get sySyncNow => 'Synkronoi nyt';

  @override
  String get syWhenToSync => 'Synkronoinnin ajankohta';

  @override
  String get syAutomatic => 'Automaattinen';

  @override
  String get syAutomaticHint =>
      'Kun sovellus avataan, muutamaa sekuntia muutoksen jälkeen ja muutaman minuutin välein sovelluksen ollessa auki';

  @override
  String get syOnlySyncNow => 'Vain napautettaessa “Synkronoi nyt”';

  @override
  String get syOnlySyncNowHint =>
      'Mitään ei lähetetä tai vastaanoteta ennen napautusta';

  @override
  String get syUndoJoin => 'Kumoa liittyminen';

  @override
  String get syUndoJoinHint =>
      'Palauttaa tämän laitteen tilaan ennen liittymistä. Jo lähetetty säilyy muilla laitteilla.';

  @override
  String get syUndoJoinTitle => 'Kumotaanko liittyminen?';

  @override
  String get syUndoJoinBody =>
      'Tämä laite palaa tietoihin ennen liittymistä ja synkronointi kytkeytyy pois. Jo lähetetty säilyy muilla laitteilla.';

  @override
  String get syUndo => 'Kumoa';

  @override
  String get syUndone => 'Tämä laite on palautettu tilaan ennen liittymistä.';

  @override
  String get syTurnOffTitle => 'Kytketäänkö synkronointi pois?';

  @override
  String get syTurnOffBody =>
      'Tämä laite lopettaa tämän profiilin synkronoinnin. Tiedot säilyvät täällä, ja muut laitteet säilyttävät omat kopionsa.';

  @override
  String get syTurnOff => 'Kytke pois';

  @override
  String get syTurnedOff =>
      'Synkronointi on pois päältä. Tiedot pysyvät tällä laitteella.';

  @override
  String get syDeleteServer => 'Poista tietoni palvelimelta';

  @override
  String get syDeleteServerHint =>
      'Poistaa synkronoidun kopion. Tämän laitteen tiedot säilyvät.';

  @override
  String get syDeleteServerTitle => 'Poistetaanko tiedot palvelimelta?';

  @override
  String get syDeleteServerBody =>
      'Palvelimella oleva salattu kopio poistetaan ja synkronointi kytkeytyy pois. Tämä laite säilyttää tietonsa. Muut laitteet säilyttävät omansa, mutta eivät voi enää synkronoida.';

  @override
  String get syDelete => 'Poista';

  @override
  String get syDeleted => 'Tiedot poistettiin palvelimelta.';

  @override
  String get syUpdateTitle => 'Päivitä LifeFlow';

  @override
  String get syUpdateBody =>
      'Toinen laite käyttää uudempaa LifeFlow\'ta. Tämä laite lähettää yhä muutoksensa, mutta ei voi vastaanottaa uudempia ennen päivitystä.';

  @override
  String get syKeyChangedTitle => 'Synkronointi määritettiin uudelleen';

  @override
  String get syKeyChangedBody =>
      'Toinen laite määritti synkronoinnin uudelleen uudella avaimella. Kytke synkronointi tässä pois ja sitten päälle uudella palautusavaimella tai salalauseella.';

  @override
  String get syWorkspaceGoneTitle => 'Synkronoitu kopio poistettiin';

  @override
  String get syWorkspaceGoneBody =>
      'Tämän profiilin synkronoitu kopio poistettiin palvelimelta. Kytke synkronointi tässä pois. Uudelleen päälle kytkeminen aloittaa uuden synkronoidun kopion.';

  @override
  String get syReviewsTitle => 'Tarkistettavat muutokset';

  @override
  String get syNoReviews => 'Ei tarkistettavaa.';

  @override
  String get syReviewChanged =>
      'Muutettu kahdella laitteella. Uudempi muutos säilytettiin.';

  @override
  String get syReviewDeleted =>
      'Poistettu yhdellä laitteella ja muokattu toisella. Se on roskakorissa muokkauksineen: palauta se roskakorista.';

  @override
  String get syReviewUnreadable =>
      'Muutos, jota tämä LifeFlow-versio ei osaa lukea.';

  @override
  String get syKeptValue => 'Säilytetty';

  @override
  String get syOtherValue => 'Toinen muutos';

  @override
  String get syEmptyValue => '(tyhjä)';

  @override
  String get syKeepThis => 'Säilytä tämä';

  @override
  String get syTakeOther => 'Valitse toinen';

  @override
  String get syDismiss => 'OK';

  @override
  String syRecordKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'task': 'Tehtävä',
        'event': 'Tapahtuma',
        'taskList': 'Lista',
        'calendar': 'Kalenteri',
        'schedule': 'Aikataulu',
        'reminder': 'Muistutus',
        'exception': 'Yhden esiintymän muutos',
        'goal': 'Tavoite',
        'milestone': 'Välitavoite',
        'goalLink': 'Tavoitteen linkitys',
        'focusSession': 'Fokusjakso',
        'periodResult': 'Tavan tulos',
        'workspaceSettings': 'Asetukset',
        'document': 'Dokumentti',
        'documentRevision': 'Dokumentin versio',
        'documentLink': 'Dokumentin linkki',
        'aiSession': 'Avustajan istunto',
        'aiMessage': 'Avustajan viesti',
        'aiProposal': 'Avustajan ehdotus',
        'sketch': 'Luonnos',
        'other': 'Kohde',
      },
    );
    return '$_temp0';
  }

  @override
  String syRecordOf(Object kind, Object title) {
    return '$kind: $title';
  }

  @override
  String get syTurnOnTitle => 'Kytke synkronointi päälle';

  @override
  String get syChecking => 'Tarkistetaan tiliä…';

  @override
  String get syTryAgain => 'Yritä uudelleen';

  @override
  String get syProtectTitle => 'Miten tiedot suojataan?';

  @override
  String get syProtectBody =>
      'Tiedot salataan tällä laitteella ennen lähettämistä. Toisella laitteella avaamiseen tarvitaan jompikumpi näistä. Jos se katoaa, synkronoitua kopiota ei voi avata, eivät edes me.';

  @override
  String get syUseRecoveryKey => 'Palautusavain (suositus)';

  @override
  String get syUseRecoveryKeyHint =>
      '24 sanaa, luotu automaattisesti. Kirjoita ne ylös tai tallenna.';

  @override
  String get syUsePassphrase => 'Salalause';

  @override
  String get syUsePassphraseHint =>
      'Itse valittu pitkä lause, vähintään 12 merkkiä.';

  @override
  String get syYourRecoveryKey => 'Palautusavain';

  @override
  String get syRecoveryKeyBody =>
      'Kirjoita nämä 24 sanaa ylös järjestyksessä tai tallenna ne tiedostoon ja säilytä turvallisessa paikassa. Niitä tarvitaan toisen laitteen synkronointiin.';

  @override
  String get syRecoveryKeyQr => 'Palautusavaimen QR-koodi';

  @override
  String get sySaveToFile => 'Tallenna tiedostoon';

  @override
  String get sySaved => 'Tallennettu.';

  @override
  String get syRecoveryKeyFileHeader =>
      'LifeFlow-palautusavain. Säilytä turvallisesti: jokainen, jolla on se ja pääsy tiliin, voi lukea synkronoidut tiedot.';

  @override
  String get syNext => 'Seuraava';

  @override
  String get syBack => 'Takaisin';

  @override
  String get syConfirmKeyTitle => 'Vahvista palautusavain';

  @override
  String syConfirmKeyBody(int first, int second) {
    return 'Kirjoita palautusavaimen sanat $first ja $second.';
  }

  @override
  String syWordN(int n) {
    return 'Sana $n';
  }

  @override
  String get syTurnOn => 'Kytke synkronointi päälle';

  @override
  String get syChoosePassphrase => 'Valitse salalause';

  @override
  String get syPassphrase => 'Salalause';

  @override
  String get syRepeatPassphrase => 'Toista salalause';

  @override
  String get syPassphraseHint =>
      'Vähintään 12 merkkiä. Muutama toisiinsa liittymätön sana on helppo muistaa ja vaikea arvata.';

  @override
  String get syPassphrasesDiffer => 'Salalauseet eivät täsmää.';

  @override
  String get syJoinTitle => 'Liity synkronoituihin tietoihin';

  @override
  String get syJoinBody =>
      'Tämä tili synkronoi jo toiselta laitteelta. Avaa sen tiedot:';

  @override
  String get syRecoveryKey => 'Palautusavain';

  @override
  String get syRecoveryKeyHint => '24 sanaa välilyönnein erotettuina';

  @override
  String get syJoinWhat => 'Entä tällä laitteella jo olevat tiedot?';

  @override
  String get syJoinMerge => 'Lisää ne synkronoituihin tietoihin (suositus)';

  @override
  String get syJoinMergeHint =>
      'Molemmat säilytetään: tämän laitteen ja tilin tiedot.';

  @override
  String get syJoinReplace => 'Käytä vain synkronoituja tietoja';

  @override
  String get syJoinReplaceHint =>
      'Tämän laitteen tiedot tallennetaan ensin tiedostoon ja korvataan sitten. Tämän voi kumota.';

  @override
  String get syJoin => 'Liity';

  @override
  String get syTurnedOn => 'Synkronointi on päällä.';

  @override
  String get syJoined => 'Tämä laite synkronoi nyt tilisi kanssa.';

  @override
  String get syExportSaved =>
      'Tämän laitteen aiemmat tiedot tallennettiin tiedostoon.';

  @override
  String get syExportNotSaved =>
      'Tämän laitteen aiempia tietoja ei tallennettu tiedostoon. Liittymisen voi silti kumota.';

  @override
  String syProblem(String problem) {
    String _temp0 = intl.Intl.selectLogic(
      problem,
      {
        'offline':
            'Palvelimeen ei saada yhteyttä. Tarkista yhteys ja yritä uudelleen.',
        'signedOut':
            'Olet kirjautunut ulos. Kirjaudu uudelleen sisään Profiilit-kohdassa.',
        'notYours': 'Tämä tili ei voi synkronoida tätä profiilia.',
        'recoveryKeyNotConfirmed':
            'Sanat eivät täsmää. Tarkista sanat näissä kohdissa.',
        'recoveryKeyInvalid': 'Palautusavain ei kelpaa.',
        'wrongRecoveryKey': 'Tämä palautusavain ei avaa tilin tietoja.',
        'wrongPassphrase': 'Tämä salalause ei avaa tilin tietoja.',
        'passphraseTooShort': 'Käytä vähintään 12 merkkiä.',
        'passphraseTooCommon': 'Salalause on liian yleinen. Valitse toinen.',
        'alreadyOn': 'Synkronointi on jo päällä.',
        'notOn': 'Synkronointi on pois päältä.',
        'nothingToUndo': 'Ei mitään kumottavaa.',
        'reviewGone': 'Tämä on jo suljettu tai sen kohde on poistunut.',
        'other': 'Jokin meni pieleen. Yritä uudelleen.',
      },
    );
    return '$_temp0';
  }

  @override
  String get spSpaces => 'Tilat';

  @override
  String get spPersonal => 'Oma';

  @override
  String get spNewSpace => 'Uusi tila…';

  @override
  String get spJoinSpace => 'Liity koodilla…';

  @override
  String spChooseSpace(String name) {
    return 'Tilat: $name';
  }

  @override
  String get spUnnamed => 'Jaettu tila';

  @override
  String spRole(String role) {
    String _temp0 = intl.Intl.selectLogic(
      role,
      {
        'owner': 'Omistaja',
        'editor': 'Muokkaaja',
        'viewer': 'Katselija',
        'other': 'Jäsen',
      },
    );
    return '$_temp0';
  }

  @override
  String spPeople(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n henkilöä',
      one: '1 henkilö',
    );
    return '$_temp0';
  }

  @override
  String get spViewOnly => 'Vain katselu';

  @override
  String get spLeftCopy => 'Vain luku -kopio: et ole enää tässä tilassa';

  @override
  String get spLeftExport =>
      'Et ole enää tässä tilassa. Vie kopio ja poista se sitten.';

  @override
  String spBarLabel(String name, String details) {
    return '$name, $details. Tilan tiedot';
  }

  @override
  String get spSpaceName => 'Tilan nimi';

  @override
  String get spCreate => 'Luo';

  @override
  String get spCreated => 'Tila on valmis. Kutsu joku sen tiedoista.';

  @override
  String get spJoinTitle => 'Liity tilaan';

  @override
  String get spJoinHint => 'Saamasi koodi tai lifeflow://join/-linkki';

  @override
  String get spJoinNameHint => 'Nimi, jolla muut tilassa tunnistavat sinut';

  @override
  String get spJoinNameNeeded =>
      'Kirjoita nimesi: muut tilassa tunnistavat sinut siitä.';

  @override
  String get spLook => 'Tarkastele';

  @override
  String spInvitedAs(String role) {
    return 'Sinut on kutsuttu rooliin: $role.';
  }

  @override
  String get spJoinApproveNote =>
      'Omistaja päästää sisään pyynnön jälkeen. Siihen asti tilasta ei näy mitään.';

  @override
  String get spJoinAtOnceNote => 'Pääset sisään heti liityttyäsi.';

  @override
  String get spRulesTitle => 'Tilan säännöt';

  @override
  String spLeaveRuleText(String rule) {
    String _temp0 = intl.Intl.selectLogic(
      rule,
      {
        'disappear':
            'Jos poistut tai sinut poistetaan, tila katoaa laitteiltasi.',
        'disappearWithExport':
            'Jos poistut tai sinut poistetaan, voit viedä kopion ensin. Sen jälkeen tila katoaa laitteiltasi.',
        'keepReadOnly':
            'Jos poistut tai sinut poistetaan, säilytät vain luku -kopion sisällöstä.',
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
        'ownerOnly': 'Vain omistaja voi viedä tilan.',
        'everyMember': 'Jokainen jäsen voi viedä tilan.',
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
        'approve': 'Omistaja hyväksyy liittyjät.',
        'joinAtOnce': 'Ihmiset liittyvät heti koodilla.',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String get spCannotEnforce =>
      'LifeFlow noudattaa näitä sääntöjä, mutta kuka tahansa tilassa oleva voi lukea kaiken siellä ollessaan sekä ottaa kuvakaappauksia tai kopioida käsin.';

  @override
  String get spJoin => 'Liity';

  @override
  String get spAskedToJoin =>
      'Liittymispyyntö lähetetty. Omistaja päästää sisään.';

  @override
  String get spJoined => 'Olet tilassa.';

  @override
  String spProblem(String problem) {
    String _temp0 = intl.Intl.selectLogic(
      problem,
      {
        'notSignedIn': 'Kirjaudu ensin tilille (Profiilit).',
        'syncOff':
            'Kytke ensin synkronointi päälle (Asetukset → Synkronointi): se kuljettaa tilojesi avaimet.',
        'offline':
            'Palvelimeen ei saada yhteyttä. Tarkista yhteys ja yritä uudelleen.',
        'notAllowed': 'Roolisi tässä tilassa ei salli tätä.',
        'noSuchInvitation':
            'Koodi ei kelpaa: se on käytetty, peruttu tai vanhentunut.',
        'alreadyMember': 'Olet jo tässä tilassa.',
        'spaceFull': 'Tilassa on jo 10 jäsentä.',
        'tooManySpaces': 'Olet jo 10 tilassa.',
        'ownerMustHandOver': 'Tee joku toinen omistajaksi ennen poistumista.',
        'changedSinceShown':
            'Jokin muuttui katsomisen jälkeen. Katso uudelleen.',
        'cannotMove': 'Tätä ei voi siirtää.',
        'exportNotAllowed': 'Tilan vientisääntö ei salli sinun viedä sitä.',
        'other': 'Jokin meni pieleen. Yritä uudelleen.',
      },
    );
    return '$_temp0';
  }

  @override
  String get spDetails => 'Tilan tiedot';

  @override
  String get spRename => 'Nimeä tila uudelleen';

  @override
  String get spYourName => 'Nimesi tässä tilassa';

  @override
  String get spYourNameHint => 'Näytetään muille jäsenille';

  @override
  String get spMembers => 'Jäsenet';

  @override
  String get spWaiting => 'Pyytää liittymistä';

  @override
  String get spApprove => 'Päästä sisään';

  @override
  String get spTurnDown => 'Hylkää';

  @override
  String get spRemove => 'Poista tilasta';

  @override
  String spRemoveConfirm(String name) {
    return 'Poistetaanko $name? Hän ei voi enää avata tilaa. Laitteille jäävän sisällön määrää tilan poistumissääntö.';
  }

  @override
  String spMakeRole(String role) {
    return 'Aseta rooliksi: $role';
  }

  @override
  String get spHandOver => 'Tee omistajaksi';

  @override
  String spHandOverConfirm(String name) {
    return 'Tehdäänkö $name omistajaksi? Sinusta tulee muokkaaja.';
  }

  @override
  String spYou(String name) {
    return '$name (sinä)';
  }

  @override
  String get spSomeone => 'Jäsen';

  @override
  String spMemberActions(String name) {
    return 'Toiminnot: $name';
  }

  @override
  String get spInvite => 'Kutsu joku';

  @override
  String get spInviteRole => 'Rooli';

  @override
  String get spInviteKind => 'Miten liittyminen tapahtuu';

  @override
  String get spInviteApprove => 'Hyväksyn liittyjät';

  @override
  String get spInviteAtOnce => 'Liity heti';

  @override
  String get spInviteAtOnceWarning =>
      'Kuka tahansa, joka saa tämän koodin ennen sen käyttöä, voi liittyä. Lähetä se vain kyseiselle henkilölle.';

  @override
  String get spInviteMake => 'Luo kutsu';

  @override
  String get spInviteReady =>
      'Lähetä tämä henkilölle millä tahansa viestimellä';

  @override
  String get spInviteCode => 'Koodi';

  @override
  String get spInviteLink => 'Linkki';

  @override
  String get spCopy => 'Kopioi';

  @override
  String get spCopied => 'Kopioitu.';

  @override
  String get spInviteQr => 'Kutsun QR-koodi';

  @override
  String get spInviteOnce => 'Yhdelle henkilölle, voimassa 7 päivää.';

  @override
  String get spOpenInvitations => 'Avoimet kutsut';

  @override
  String spInvitationLine(String role, String kind, String date) {
    return '$role · $kind · $date asti';
  }

  @override
  String get spCancelInvitation => 'Peruuta kutsu';

  @override
  String get spRules => 'Säännöt';

  @override
  String get spRuleLeave => 'Kun joku poistuu';

  @override
  String spRuleLeaveOption(String rule) {
    String _temp0 = intl.Intl.selectLogic(
      rule,
      {
        'disappear': 'Tila katoaa',
        'disappearWithExport': 'Voi viedä ensin',
        'keepReadOnly': 'Säilyttää vain luku -kopion',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String get spRuleExport => 'Kuka voi viedä';

  @override
  String spRuleExportOption(String rule) {
    String _temp0 = intl.Intl.selectLogic(
      rule,
      {
        'ownerOnly': 'Vain omistaja',
        'everyMember': 'Jokainen jäsen',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String get spRuleInvite => 'Kutsut oletuksena';

  @override
  String spRulesChanged(String name) {
    return 'Omistaja muutti tilan $name sääntöjä.';
  }

  @override
  String get spGotIt => 'Selvä';

  @override
  String get spExport => 'Vie kopio';

  @override
  String get spExported => 'Tallennettu.';

  @override
  String get spLeave => 'Poistu tilasta';

  @override
  String spLeaveConfirm(String name) {
    return 'Poistutaanko tilasta $name?';
  }

  @override
  String get spDelete => 'Poista tila kaikilta';

  @override
  String spDeleteConfirm(String name) {
    return 'Poistetaanko $name kaikilta? Kukaan ei voi enää avata sitä.';
  }

  @override
  String get spForget => 'Poista tämä kopio';

  @override
  String get spMoveTo => 'Siirrä tilaan…';

  @override
  String get spMoveOut => 'Siirrä omaan tilaan…';

  @override
  String get spPickSpace => 'Mihin tilaan siirretään?';

  @override
  String spMoveTitle(String name) {
    return 'Siirretäänkö tilaan $name?';
  }

  @override
  String spMoveBody(String name) {
    return 'Kaikki tilassa $name näkevät:';
  }

  @override
  String get spMoveOutBody =>
      'Se poistuu tilasta: muille se on kuin poisto. Siirtyvät:';

  @override
  String get spMoveNotes => 'Sen muistiinpanot';

  @override
  String get spMoveDates => 'Sen päivämäärät ja toistot';

  @override
  String spMoveMore(int n) {
    return 'ja $n muuta';
  }

  @override
  String get spMoveStays => 'Muistutukset ja seuranta jäävät sinulle.';

  @override
  String get spMove => 'Siirrä';

  @override
  String get spMoved => 'Siirretty.';

  @override
  String spCannotMove(String reason) {
    return 'Tätä ei voi siirtää: $reason';
  }

  @override
  String get spAssignedTo => 'Vastuuhenkilö';

  @override
  String get spNobody => 'Ei kukaan';

  @override
  String get spAssignedToMe => 'Minulle osoitetut';

  @override
  String spChangedBy(String name, String time) {
    return 'Muuttanut $name, $time';
  }

  @override
  String get spSpaceDetails => 'Tiedot';

  @override
  String get spNoSpaces => 'Tilat eivät ole käytettävissä tässä versiossa.';

  @override
  String get spSyncNow => 'Synkronoi nyt';

  @override
  String get navDocuments => 'Dokumentit';

  @override
  String get docNew => 'Uusi dokumentti';

  @override
  String get docNewSub => 'Uusi alidokumentti';

  @override
  String get docTitleLabel => 'Otsikko';

  @override
  String get docUntitled => 'Nimetön';

  @override
  String get docSearchHint => 'Hae dokumentteja ja tehtäviä';

  @override
  String get docEmpty =>
      'Ei vielä dokumentteja. Lisää dokumentti +-painikkeella ja kirjoita siihen [[ linkittääksesi toisen.';

  @override
  String get docTrash => 'Roskakori';

  @override
  String get docTrashEmpty => 'Roskakori on tyhjä.';

  @override
  String get docLoading => 'Ladataan dokumentteja';

  @override
  String get docCouldNotLoad => 'Dokumentteja ei voitu ladata.';

  @override
  String docNoResults(String query) {
    return 'Haulla “$query” ei löytynyt mitään.';
  }

  @override
  String get docResultsDocuments => 'Dokumentit';

  @override
  String get docResultsTasks => 'Tehtävät';

  @override
  String get docMoveUnder => 'Siirrä alle…';

  @override
  String get docPickParent => 'Siirrä alle';

  @override
  String get docTopLevel => 'Ylimmällä tasolla';

  @override
  String get docHistory => 'Historia';

  @override
  String get docLinkItem => 'Linkitä tehtävään tai tavoitteeseen…';

  @override
  String get docSaved => 'Tallennettu';

  @override
  String get docSaving => 'Tallennetaan…';

  @override
  String get docUnsaved => 'Ei vielä tallennettu';

  @override
  String get docViewOnly => 'Vain katselu';

  @override
  String get docTitleEdit => 'Muokkaa otsikkoa';

  @override
  String get docTitleDone => 'Otsikko valmis';

  @override
  String get docStopReading => 'Lopeta ääneen lukeminen';

  @override
  String get docLinksMenu => 'Takaviitteet ja linkitetyt kohteet';

  @override
  String get docInTrash =>
      'Tämä dokumentti on roskakorissa. Palauta se muokataksesi.';

  @override
  String get docUnreadable =>
      'Tätä dokumenttia ei voi näyttää: se on kirjoitettu uudemmalla LifeFlow-versiolla tai se on vioittunut. Historiassa voi olla versio, joka aukeaa.';

  @override
  String get docGone => 'Tätä dokumenttia ei enää ole.';

  @override
  String get docBacklinks => 'Takaviitteet';

  @override
  String get docNoBacklinks => 'Ei vielä dokumenttilinkkejä tähän.';

  @override
  String get docLinked => 'Linkitetty';

  @override
  String get docNoLinked =>
      'Ei linkitetty tehtävään, tapahtumaan tai tavoitteeseen.';

  @override
  String docLinksSummary(int backlinks, int linked) {
    String _temp0 = intl.Intl.pluralLogic(
      backlinks,
      locale: localeName,
      other: '$backlinks takaviitettä',
      one: '1 takaviite',
      zero: 'Ei takaviitteitä',
    );
    String _temp1 = intl.Intl.pluralLogic(
      linked,
      locale: localeName,
      other: '$linked linkitettyä',
      one: '1 linkitetty',
      zero: 'ei linkityksiä',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get docUnlink => 'Poista linkitys';

  @override
  String docRevision(int version) {
    return 'Versio $version';
  }

  @override
  String get docReasonSave => 'Tallennettu';

  @override
  String get docReasonConflict =>
      'Säilytetty kahdella laitteella tehdystä muutoksesta';

  @override
  String get docReasonRestore => 'Aiempi versio palautettu';

  @override
  String docRevisionMeta(String reason, String when, String who) {
    return '$reason · $when · $who';
  }

  @override
  String get docByYou => 'sinä';

  @override
  String docOnDevice(String who, String device) {
    return '$who, laitteella $device';
  }

  @override
  String get docRestoreVersion => 'Palauta tämä versio';

  @override
  String get docRestored => 'Palautettu uutena versiona.';

  @override
  String get docVersionUnreadable => 'Tätä versiota ei voi näyttää.';

  @override
  String get docLinkPickerTitle => 'Linkitä dokumenttiin';

  @override
  String get docLinkPickerHint => 'Etsi dokumentti';

  @override
  String docCreateNamed(String title) {
    return 'Luo “$title”';
  }

  @override
  String docLinkInTrash(String title) {
    return '“$title” on roskakorissa. Palauta se avataksesi.';
  }

  @override
  String get docLinkMissing =>
      'Tämä linkki osoittaa dokumenttiin, jota ei ole.';

  @override
  String docLinkCopied(String url) {
    return 'Osoite kopioitu: $url';
  }

  @override
  String get docAttach => 'Liitä tiedosto';

  @override
  String docFileTooLarge(String size) {
    return 'Tiedosto on suurempi kuin $size.';
  }

  @override
  String get docFileNotKept => 'Tiedostoa ei voitu säilyttää.';

  @override
  String docFileElsewhere(String name, String size) {
    return 'Toisella laitteella · $name · $size';
  }

  @override
  String docFileUnreadable(String name) {
    return 'Ei voi lukea · $name';
  }

  @override
  String docFileHere(String name, String size) {
    return '$name · $size';
  }

  @override
  String get docFileSaveCopy => 'Tallenna kopio';

  @override
  String docFileSaved(String name) {
    return 'Kopio tallennettu: $name.';
  }

  @override
  String docTrashed(String title) {
    return '“$title” ja sen alidokumentit ovat roskakorissa.';
  }

  @override
  String get docItemDocuments => 'Dokumentit';

  @override
  String get docPickItemTitle => 'Linkitä tehtävään tai tavoitteeseen';

  @override
  String get docPickItemHint => 'Etsi tehtävä';

  @override
  String get docGoalsHeader => 'Tavoitteet';

  @override
  String docItemType(String type) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'task': 'Tehtävä',
        'event': 'Tapahtuma',
        'goal': 'Tavoite',
        'other': 'Kohde',
      },
    );
    return '$_temp0';
  }

  @override
  String get docItemMissing => 'Ei enää olemassa';

  @override
  String get docItemTrashed => 'Roskakorissa';

  @override
  String get docItemDone => 'Tehty';

  @override
  String get docItemCancelled => 'Peruttu';

  @override
  String get docPlaceholder =>
      'Kirjoita tähän. Kirjoita [[ linkittääksesi dokumentin.';

  @override
  String get docToolParagraph => 'Teksti';

  @override
  String get docToolHeading1 => 'Otsikko 1';

  @override
  String get docToolHeading2 => 'Otsikko 2';

  @override
  String get docToolHeading3 => 'Otsikko 3';

  @override
  String get docToolBullet => 'Luettelo';

  @override
  String get docToolNumbered => 'Numeroitu luettelo';

  @override
  String get docToolTodo => 'Tehtävälista';

  @override
  String get docToolQuote => 'Lainaus';

  @override
  String get docToolCode => 'Koodilohko';

  @override
  String get docToolBold => 'Lihavointi';

  @override
  String get docToolItalic => 'Kursivointi';

  @override
  String get docToolUnderline => 'Alleviivaus';

  @override
  String get docToolStrike => 'Yliviivaus';

  @override
  String get docToolInlineCode => 'Koodi';

  @override
  String get docToolLink => 'Linkitä dokumenttiin';

  @override
  String get docToolIndent => 'Sisennä';

  @override
  String get docToolOutdent => 'Pienennä sisennystä';

  @override
  String get docToolUndo => 'Kumoa';

  @override
  String get docToolRedo => 'Tee uudelleen';

  @override
  String get docChangedElsewhere =>
      'Tämä dokumentti muuttui myös toisella laitteella kirjoittamisen aikana. Molemmat versiot ovat sen historiassa.';

  @override
  String get docOpenAgain => 'Avaa uudelleen';

  @override
  String pdfOpen(String name) {
    return 'Avaa $name';
  }

  @override
  String get pdfFind => 'Hae PDF:stä';

  @override
  String get pdfFindHint => 'Hae';

  @override
  String pdfMatchOf(int index, int count) {
    return '$index / $count';
  }

  @override
  String get pdfNoMatches => 'Ei osumia';

  @override
  String pdfMatchCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count osumaa',
      one: '1 osuma',
    );
    return '$_temp0';
  }

  @override
  String get pdfFinding => 'Haetaan…';

  @override
  String get pdfPreviousMatch => 'Edellinen osuma';

  @override
  String get pdfNextMatch => 'Seuraava osuma';

  @override
  String get pdfCloseFind => 'Sulje haku';

  @override
  String get pdfZoomIn => 'Lähennä';

  @override
  String get pdfZoomOut => 'Loitonna';

  @override
  String get pdfPreviousPage => 'Edellinen sivu';

  @override
  String get pdfNextPage => 'Seuraava sivu';

  @override
  String pdfPageOf(int page, int count) {
    return 'Sivu $page / $count';
  }

  @override
  String get pdfCopy => 'Kopioi valittu teksti';

  @override
  String get pdfCopied => 'Valittu teksti kopioitu.';

  @override
  String get pdfCopyNotAllowed => 'Tämä PDF ei salli tekstin kopiointia.';

  @override
  String get pdfPasswordTitle => 'Salasana';

  @override
  String pdfPasswordPrompt(String name) {
    return '“$name” on suojattu salasanalla.';
  }

  @override
  String get pdfPasswordWrong => 'Salasana ei ole oikea. Yritä uudelleen.';

  @override
  String get pdfPasswordOpen => 'Avaa';

  @override
  String get pdfNeedsPassword => 'Tämä PDF aukeaa vain salasanalla.';

  @override
  String get pdfCannotOpen =>
      'Tätä PDF:ää ei voi avata. Se voi olla vioittunut.';

  @override
  String get pdfTryAgain => 'Yritä uudelleen';

  @override
  String get docResultsFiles => 'PDF-tiedostoissa';

  @override
  String docFileHitTitle(String name, int page) {
    return '$name, sivu $page';
  }

  @override
  String docFileHitIn(String title) {
    return 'Dokumentissa “$title”';
  }

  @override
  String get docReadAloud => 'Lue ääneen';

  @override
  String get ttsPlay => 'Lue';

  @override
  String get ttsPause => 'Tauko';

  @override
  String get ttsClose => 'Lopeta lukeminen';

  @override
  String get ttsPrevious => 'Edellinen lause';

  @override
  String get ttsNext => 'Seuraava lause';

  @override
  String ttsSentenceOf(int n, int count) {
    return 'Lause $n / $count';
  }

  @override
  String get ttsSpeed => 'Nopeus';

  @override
  String ttsSpeedValue(String speed) {
    return '$speed×';
  }

  @override
  String get ttsVoice => 'Ääni';

  @override
  String ttsVoiceItem(String name, String locale) {
    return '$name ($locale)';
  }

  @override
  String ttsLanguage(String language) {
    String _temp0 = intl.Intl.selectLogic(
      language,
      {
        'vi': 'vietnamin kielen',
        'en': 'englannin kielen',
        'other': 'tämän kielen',
      },
    );
    return '$_temp0';
  }

  @override
  String ttsNoVoiceFor(String language) {
    return 'Tällä laitteella ei ole $language ääntä. Toisen äänen voi valita.';
  }

  @override
  String get ttsAddVoiceWindows =>
      'Äänen voi lisätä: Windowsin asetukset → Aika ja kieli → Puhe → Lisää ääniä.';

  @override
  String get ttsAddVoiceAndroid =>
      'Äänen voi lisätä: Androidin asetukset → Tekstistä puheeksi -toisto, ja asenna puhemoottorin ääniaineisto (esimerkiksi Googlen puhepalvelut).';

  @override
  String get ttsNoVoices => 'Tällä laitteella ei ole ääniä ääneen lukemiseen.';

  @override
  String get ttsNothingToRead => 'Tässä dokumentissa ei ole luettavaa tekstiä.';

  @override
  String get ttsCouldNotRead => 'Ääni pysähtyi: tätä lausetta ei voitu lukea.';

  @override
  String get ttsLoading => 'Etsitään ääniä…';

  @override
  String get aiAssistant => 'Avustaja';

  @override
  String get aiPlanMyDay => 'Suunnittele päiväni';

  @override
  String get aiFixConflicts => 'Korjaa ristiriidat';

  @override
  String get aiPlanThisDay => 'Suunnittele tämä päivä avustajalla';

  @override
  String get aiAskAssistant => 'Kysy avustajalta';

  @override
  String aiDayLabel(String date) {
    return 'Päivä: $date';
  }

  @override
  String get aiChangeDay => 'Vaihda päivä';

  @override
  String get aiYourNote => 'Lisättävää? (valinnainen)';

  @override
  String get aiWorking => 'Avustaja työskentelee…';

  @override
  String get aiStop => 'Pysäytä';

  @override
  String get aiApprove => 'Hyväksy';

  @override
  String get aiApproveAll => 'Hyväksy kaikki';

  @override
  String get aiDismiss => 'Hylkää';

  @override
  String get aiRegenerate => 'Luo uudelleen';

  @override
  String get aiStatusProposed => 'Ehdotettu';

  @override
  String get aiStatusApplied => 'Toteutettu';

  @override
  String get aiStatusStale => 'Vanhentunut: jokin on muuttunut sen jälkeen';

  @override
  String get aiStatusFailed => 'Ei voitu toteuttaa';

  @override
  String get aiStatusDismissed => 'Hylätty';

  @override
  String get aiNothingChangesUntil => 'Mikään ei muutu ennen hyväksyntää.';

  @override
  String get aiNothingToPlan =>
      'Sille päivälle ei ole avointa tehtävää, jolla ei olisi aikaa.';

  @override
  String get aiNoConflicts => 'Ei ristiriitoja sinä päivänä.';

  @override
  String get aiNothingPlaced => 'Avustaja ei sijoittanut mitään.';

  @override
  String get aiDeclinedNoEngine => 'Määritä ensin malli: Asetukset → Avustaja.';

  @override
  String get aiDeclinedPrivacy =>
      'Mikään sallittu malli ei saa vastaanottaa näitä tietoja, joten mitään ei lähetetty.';

  @override
  String get aiDeclinedSpace => 'Avustaja toimii vain omassa tilassa.';

  @override
  String get aiFailNotReady =>
      'Malli ei ole valmis. Tarkista Asetukset → Avustaja.';

  @override
  String get aiFailUnauthorized => 'Palveluntarjoaja hylkäsi avaimen.';

  @override
  String get aiFailRateLimited =>
      'Palveluntarjoaja pyytää odottamaan hetken. Yritä myöhemmin uudelleen.';

  @override
  String get aiFailNetwork => 'Ei yhteyttä palveluntarjoajaan.';

  @override
  String get aiFailCap =>
      'Tämä ylittäisi kuukausittaisen tokeniraja, joten sitä ei lähetetty.';

  @override
  String get aiFailRefused => 'Malli kieltäytyi vastaamasta.';

  @override
  String get aiFailMalformed =>
      'Mallin vastausta ei voitu lukea. Yritä uudelleen.';

  @override
  String get aiFailStopped => 'Pysäytetty.';

  @override
  String aiFailOther(String reason) {
    return 'Jokin meni pieleen: $reason';
  }

  @override
  String aiUnplaced(String names) {
    return 'Sinä päivänä ei ole tilaa kohteille: $names';
  }

  @override
  String aiViaDevice(String model) {
    return 'Tällä laitteella · $model';
  }

  @override
  String aiViaCloud(String model) {
    return 'Pilvi · $model';
  }

  @override
  String get aiConsentTitle => 'Lähetetäänkö pilvimallille?';

  @override
  String get aiConsentBody =>
      'Nämä kohteet ovat yksityisiä. Ne lähetetään pilvimallille vain suostumuksella, vain tätä pyyntöä varten.';

  @override
  String get aiConsentWaiting => 'Odottaa suostumusta';

  @override
  String get aiConsentLeftOut => 'Ei koskaan lähetetä (ei sallittu)';

  @override
  String get aiConsentSend => 'Lähetä';

  @override
  String get aiConsentWithout => 'Lähetä ilman näitä';

  @override
  String get aiClassPublic => 'Julkinen';

  @override
  String get aiClassPersonal => 'Henkilökohtainen';

  @override
  String get aiClassConfidential => 'Yksityinen';

  @override
  String get aiClassRestricted => 'Terveys tai salainen';

  @override
  String get aiHistory => 'Historia';

  @override
  String get aiNoHistory => 'Ei vielä keskusteluja.';

  @override
  String get navArchive => 'Arkisto';

  @override
  String get navTrash => 'Roskakori';

  @override
  String get shelfArchive => 'Arkistoi';

  @override
  String get shelfInside => 'Näytä sisältö';

  @override
  String get shelfUnarchive => 'Palauta arkistosta';

  @override
  String shelfArchived(String title) {
    return '“$title” arkistoitu';
  }

  @override
  String shelfUnarchived(String title) {
    return '“$title” palautettu arkistosta';
  }

  @override
  String get shelfArchiveEmpty =>
      'Arkistossa ei ole mitään. Arkistoi valmiit: ne siirretään sivuun, ei poisteta.';

  @override
  String get shelfTrashEmpty => 'Roskakori on tyhjä.';

  @override
  String get shelfAll => 'Kaikki';

  @override
  String get shelfTasks => 'Tehtävät';

  @override
  String get shelfLists => 'Listat';

  @override
  String get shelfEvents => 'Tapahtumat';

  @override
  String get shelfDocuments => 'Dokumentit';

  @override
  String shelfContents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ja $count muuta',
      one: 'ja 1 muu',
    );
    return '$_temp0';
  }

  @override
  String shelfIn(String place) {
    return 'Sijainti: $place';
  }

  @override
  String shelfWhenArchived(String date) {
    return 'Arkistoitu $date';
  }

  @override
  String shelfWhenTrashed(String date) {
    return 'Roskakoriin $date';
  }

  @override
  String get shelfMoveToTrash => 'Siirrä roskakoriin';

  @override
  String get shelfRestore => 'Palauta';

  @override
  String shelfRestored(String title) {
    return '“$title” palautettu';
  }

  @override
  String get shelfDeleteForever => 'Poista pysyvästi';

  @override
  String get shelfDeleteTitle => 'Poistetaanko pysyvästi?';

  @override
  String shelfDeleteBody(String title) {
    return '“$title” ja siihen kuuluva poistetaan pysyvästi tältä ja muilta laitteilta. Tätä ei voi kumota.';
  }

  @override
  String get shelfDeletedForever => 'Poistettu pysyvästi';

  @override
  String get shelfEmptyTrash => 'Tyhjennä roskakori';

  @override
  String shelfEmptyTrashBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kohdetta',
      one: '1 kohde',
    );
    return 'Roskakorin sisältö ($_temp0) poistetaan pysyvästi tältä ja muilta laitteilta. Tätä ei voi kumota.';
  }

  @override
  String shelfTrashEmptied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kohdetta poistettu pysyvästi',
      one: '1 kohde poistettu pysyvästi',
    );
    return '$_temp0';
  }

  @override
  String get shelfKeepFor => 'Roskakorin kohteiden säilytysaika';

  @override
  String get shelfKeepHelp => 'Sen jälkeen ne poistetaan pysyvästi.';

  @override
  String shelfDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days päivää',
      one: '1 päivä',
    );
    return '$_temp0';
  }

  @override
  String get shelfNever => 'Kunnes tyhjennän roskakorin';

  @override
  String get shelfShowScheduled =>
      'Näytä arkistoidut kohteet kalenterissa ja aikajanalla';

  @override
  String get shelfShowScheduledHelp =>
      'Aikataulutetut arkistoidut tehtävät ja tapahtumat pysyvät paikoillaan. Pois päältä: ne piilotetaan.';

  @override
  String get navAssistant => 'Avustaja';

  @override
  String get aiChatHint =>
      'Kysy suunnitelmista ja dokumenteista tai pyydä muutosta';

  @override
  String get aiChatSend => 'Lähetä';

  @override
  String get aiNewChat => 'Uusi keskustelu';

  @override
  String get aiChatIntro =>
      'Kysy tehtävistä, tapahtumista ja dokumenteista kaikissa tiloissa. Avustaja voi myös ehdottaa muutoksia oman tilan tehtäviin. Mikään ei muutu ennen hyväksyntää.';

  @override
  String get aiNotAvailable =>
      'Avustaja ei ole käytettävissä tässä sovellusversiossa.';

  @override
  String get aiSettingsMenu => 'Avustajan asetukset';

  @override
  String get aiYou => 'Sinä';

  @override
  String get aiDeleteSession => 'Poista keskustelu';

  @override
  String get aiSessionDeleted => 'Keskustelu siirrettiin roskakoriin';

  @override
  String get aiAskTitle => 'Kysy tästä dokumentista';

  @override
  String get aiAskHint => 'Kysymys';

  @override
  String get aiAsk => 'Kysy';

  @override
  String get aiSettingsHint =>
      'Tämän laitteen mallit, pilvimalli, suunnitelman tunnit';

  @override
  String get aiLocalModels => 'Tämän laitteen mallit';

  @override
  String get aiRecommended => 'Suositeltu';

  @override
  String get aiSlowHere => 'Hidas tällä laitteella: ei suositella';

  @override
  String aiModelFacts(String size, String license, String memory) {
    return '$size · $license · muistia noin $memory Gt';
  }

  @override
  String get aiDownload => 'Lataa';

  @override
  String aiDownloading(int percent) {
    return 'Ladataan… $percent %';
  }

  @override
  String get aiUse => 'Käytä';

  @override
  String get aiInUse => 'Käytössä';

  @override
  String get aiDelete => 'Poista';

  @override
  String get aiOwnFile => 'Oma tiedosto';

  @override
  String get aiUseModelFile => 'Käytä mallitiedostoa (GGUF)';

  @override
  String get aiModelFilePath => 'GGUF-tiedoston polku';

  @override
  String get aiSlowWarningTitle =>
      'Paikalliset mallit ovat hitaita puhelimissa';

  @override
  String get aiSlowWarningBody =>
      'Puhelimessa pienimmänkin mallin lataus kestää noin 2 minuuttia ja vastaus jopa useita minuutteja. Pilvimalli omalla avaimella toimii täällä paremmin. Ladataanko silti?';

  @override
  String get aiDownloadAnyway => 'Lataa silti';

  @override
  String aiDownloadBody(String size) {
    return 'Tämä lataa $size. Käytä Wi-Fi-yhteyttä, jos mahdollista.';
  }

  @override
  String get aiPreferred => 'Kokeile ensin';

  @override
  String get aiEngineDevice => 'Tämän laitteen malli';

  @override
  String get aiEngineCloud => 'Pilvimalli';

  @override
  String get aiCloud => 'Pilvimalli';

  @override
  String get aiCloudOn => 'Käytä pilvimallia';

  @override
  String get aiCloudOnHint =>
      'Oletuksena pois päältä. Yksityiset kohteet lähetetään vain suostumuksella, terveystietoja ei koskaan.';

  @override
  String get aiProvider => 'Palveluntarjoaja';

  @override
  String get aiAddress => 'Osoite (https://…)';

  @override
  String get aiKey => 'API-avain';

  @override
  String get aiKeySaved => 'Tälle palveluntarjoajalle on tallennettu avain';

  @override
  String get aiNoKey => 'Tälle palveluntarjoajalle ei ole tallennettu avainta';

  @override
  String get aiSaveKey => 'Tallenna avain';

  @override
  String get aiForgetKey => 'Unohda avain';

  @override
  String get aiModel => 'Malli';

  @override
  String get aiLoadModels => 'Lataa mallit';

  @override
  String get aiCap => 'Kuukausittainen tokeniraja (tyhjä: ei rajaa)';

  @override
  String aiUsed(int count) {
    return '$count tokenia käytetty tässä kuussa';
  }

  @override
  String get aiHours => 'Päiväsuunnitelman tunnit';

  @override
  String get aiFrom => 'Alkaen';

  @override
  String get aiTo => 'Päättyen';

  @override
  String get aiLanguage => 'Suunnitelmien kieli';

  @override
  String get aiLangVi => 'Tiếng Việt';

  @override
  String get aiLangEn => 'English';

  @override
  String get aiSaved => 'Tallennettu';

  @override
  String aiModelsFailed(String reason) {
    return 'Malleja ei voitu ladata: $reason';
  }

  @override
  String aiDownloadFailed(String reason) {
    return 'Lataus epäonnistui: $reason';
  }

  @override
  String get aiNotGguf => 'Tämä ei ole GGUF-mallitiedosto.';

  @override
  String get extraOtherTimes => 'Muut ajat';

  @override
  String get extraNone => 'Ei muita aikoja';

  @override
  String get extraAdd => 'Lisää toinen aika…';

  @override
  String extraAddTitle(String title) {
    return 'Toinen aika: $title';
  }

  @override
  String extraChangeTitle(String title) {
    return 'Muuta tämä aika: $title';
  }

  @override
  String get extraChange => 'Muuta tätä aikaa…';

  @override
  String get extraEditRepeat => 'Muokkaa tätä toistoa…';

  @override
  String get extraRemove => 'Poista tämä aika';

  @override
  String get extraRemoveAll => 'Poista kaikki nämä ajat';

  @override
  String extraRemoveTooltip(String what) {
    return 'Poista: $what';
  }

  @override
  String get extraAnother => 'Toinen aika';

  @override
  String get extraMove => 'Siirrä tätä aikaa…';

  @override
  String get extraUndoChange => 'Kumoa tämän ajan muutos';

  @override
  String aiTerms(String provider) {
    return 'Miten $provider käyttää tietoja (ehdot)';
  }

  @override
  String get aiTermsCopied => 'Linkki kopioitu: avaa se selaimessa';

  @override
  String get calScheduleEvent => 'Aikatauluta tapahtuma tähän…';

  @override
  String get calPickEvent => 'Mikä tapahtuma aikataulutetaan?';

  @override
  String get calFilterTitle => 'Suodata otsikon mukaan';

  @override
  String get calNoTasks => 'Ei vielä tehtäviä.';

  @override
  String get calNoEvents =>
      'Ei aikataulutettavaa tapahtumaa. Peruttu tapahtuma on ensin palautettava.';

  @override
  String get calNoMatch => 'Ei vastaavia.';

  @override
  String spSpaceNow(String name) {
    return 'Tila: $name';
  }

  @override
  String get spCollapse => 'Tiivistä tilat';

  @override
  String get docToolColor => 'Tekstin väri';

  @override
  String get docToolHighlight => 'Korostus';

  @override
  String get docColorNone => 'Ei väriä';

  @override
  String get docHighlightNone => 'Ei korostusta';

  @override
  String get colRed => 'Punainen';

  @override
  String get colOrange => 'Oranssi';

  @override
  String get colGreen => 'Vihreä';

  @override
  String get colBlue => 'Sininen';

  @override
  String get colPurple => 'Violetti';

  @override
  String get colGrey => 'Harmaa';

  @override
  String get colYellow => 'Keltainen';

  @override
  String get colPink => 'Pinkki';

  @override
  String get docKeepReading => 'Jatka lukemista';

  @override
  String get docAdd => 'Lisää';

  @override
  String get language => 'Kieli';

  @override
  String get languageSystem => 'Järjestelmän kieli';

  @override
  String get languageSystemHint =>
      'Käyttää laitteen kieltä, jos LifeFlow tukee sitä, muuten englantia.';

  @override
  String get languageChoose => 'Valitse kieli';

  @override
  String get languageNote =>
      'Osaa sovelluksesta ei ole vielä käännetty, ja se pysyy englanniksi.';

  @override
  String get docViewAs => 'Näkymä';

  @override
  String get docViewList => 'Lista';

  @override
  String get docViewGrid => 'Ruudukko';

  @override
  String docSubCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count alidokumenttia',
      one: '1 alidokumentti',
    );
    return '$_temp0';
  }

  @override
  String get docGridUp => 'Yksi taso ylös';

  @override
  String get docGridFolderEmpty => 'Täällä ei ole alidokumentteja.';

  @override
  String docCardLabel(String title, String date) {
    return '$title, $date';
  }

  @override
  String get docAddPdf => 'Lisää PDF';

  @override
  String get docAddPdfHint => 'Dokumentti, jossa on tiedosto';

  @override
  String docNotPdf(String name) {
    return '$name ei ole PDF-tiedosto.';
  }

  @override
  String get docPdfNotAttached =>
      'Dokumentti luotiin, mutta PDF:ää ei voitu liittää siihen.';

  @override
  String get docOpenLinked => 'Avaa';

  @override
  String get docPreviewEmpty => 'Tämä dokumentti on tyhjä.';

  @override
  String get docPreviewMore => 'Dokumentti jatkuu.';

  @override
  String get docPreviewOpenHint =>
      'Avaa se lukeaksesi kaiken tai jatka lukemista tässä.';

  @override
  String get spExpand => 'Näytä tilat';

  @override
  String get calDoneReopens => 'Tehty · aikatauluttaminen avaa sen uudelleen';

  @override
  String get calCancelledEvent => 'Peruttu · palauta se ensin';
}
