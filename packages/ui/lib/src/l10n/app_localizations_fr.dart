// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get profiles => 'Profils';

  @override
  String get couldNotLoadProfiles => 'Impossible de charger les profils.';

  @override
  String get profilesOnThisDevice => 'Profils sur cet appareil';

  @override
  String get active => 'Actif';

  @override
  String get signInToOpen => 'Se connecter pour ouvrir';

  @override
  String get switchLabel => 'Changer';

  @override
  String deleteValue(Object value) {
    return 'Supprimer « $value » ?';
  }

  @override
  String get cancel => 'Annuler';

  @override
  String get deleteProfile => 'Supprimer le profil';

  @override
  String get loadingProfiles => 'Chargement des profils';

  @override
  String deleteValue2(Object value) {
    return 'Supprimer $value';
  }

  @override
  String get appearance => 'Apparence';

  @override
  String get system => 'Système';

  @override
  String get light => 'Clair';

  @override
  String get dark => 'Sombre';

  @override
  String get settings => 'Paramètres';

  @override
  String get tasks => 'Tâches';

  @override
  String get movingATaskWithSubtasksTo =>
      'Déplacement d’une tâche avec sous-tâches vers la corbeille';

  @override
  String get keptSubtasksMoveUpOneLevel =>
      'Les sous-tâches conservées remontent d’un niveau.';

  @override
  String get thisSettingCouldNotBeLoaded =>
      'Impossible de charger ce paramètre.';

  @override
  String get askEveryTime => 'Demander à chaque fois';

  @override
  String get moveTheSubtasksToTheTrash =>
      'Déplacer aussi les sous-tâches vers la corbeille';

  @override
  String get keepTheSubtasks => 'Conserver les sous-tâches';

  @override
  String get about => 'À propos';

  @override
  String get openSourceLicenses => 'Licences open source';

  @override
  String get theLicensesOfTheSoftwareLifeflow =>
      'Les licences des logiciels utilisés pour créer LifeFlow.';

  @override
  String get calendar => 'Calendrier';

  @override
  String get theseSettingsCouldNotBeLoaded =>
      'Impossible de charger ces paramètres.';

  @override
  String get weekStartsOn => 'La semaine commence le';

  @override
  String get monday => 'Lundi';

  @override
  String get sunday => 'Dimanche';

  @override
  String get newMonthlyRepeatsInAMonth =>
      'Nouvelles répétitions mensuelles dans un mois sans ce jour';

  @override
  String get forExampleThe31stInApril =>
      'Par exemple, le 31 avril. Les répétitions existantes gardent leur choix.';

  @override
  String get skipThatMonth => 'Ignorer ce mois';

  @override
  String get useTheLastDayOfThe => 'Utiliser le dernier jour du mois';

  @override
  String get mostItemsInOneView => 'Nombre maximal d’éléments dans une vue';

  @override
  String settingMaxOccurrences(Object maxOccurrences) {
    return '$maxOccurrences';
  }

  @override
  String get longestRangeInDays => 'Plage maximale en jours';

  @override
  String settingMaxWindowDays(Object maxWindowDays) {
    return '$maxWindowDays';
  }

  @override
  String get reminders => 'Rappels';

  @override
  String get theReminderStatusCouldNotBe =>
      'Impossible de lire l’état des rappels.';

  @override
  String get thisDeviceDoesNotShowReminders =>
      'Cet appareil n’affiche pas les rappels.';

  @override
  String get notificationsAreOffForLifeflow =>
      'Les notifications sont désactivées pour LifeFlow';

  @override
  String get turnLifeflowOnInYourSystem =>
      'Activez LifeFlow dans les paramètres de notification du système pour voir les rappels.';

  @override
  String get remindersWillNotShowUntilYou =>
      'Les rappels ne s’afficheront qu’après autorisation.';

  @override
  String get allow => 'Autoriser';

  @override
  String get remindersAreOn => 'Les rappels sont activés';

  @override
  String get remindersMayArriveAFewMinutes =>
      'Les rappels peuvent arriver avec quelques minutes de retard';

  @override
  String get allowExactRemindersToGetThem =>
      'Autorisez les rappels exacts pour les recevoir à la minute près.';

  @override
  String get save => 'Enregistrer';

  @override
  String fromMinToMax(Object min, Object max) {
    return 'De $min à $max';
  }

  @override
  String get account => 'Compte';

  @override
  String get signOut => 'Se déconnecter';

  @override
  String get signIn => 'Se connecter';

  @override
  String get signInIsNotConfiguredIn =>
      'La connexion n’est pas configurée dans cette version.';

  @override
  String get signOut2 => 'Se déconnecter ?';

  @override
  String get moveYourDataToThisAccount =>
      'Transférer vos données vers ce compte ?';

  @override
  String get newSpace => 'Nouvel espace';

  @override
  String get moveMyData => 'Transférer mes données';

  @override
  String get orUseEmail => 'ou utiliser l’e-mail';

  @override
  String get signingIn => 'Connexion en cours';

  @override
  String get email => 'E-mail';

  @override
  String get password => 'Mot de passe';

  @override
  String get yourData => 'Vos données';

  @override
  String get exportThisProfile => 'Exporter ce profil';

  @override
  String get restoreFromAFile => 'Restaurer depuis un fichier';

  @override
  String get undoLastRestore => 'Annuler la dernière restauration';

  @override
  String get exportThisProfile2 => 'Exporter ce profil ?';

  @override
  String get exportLabel => 'Exporter';

  @override
  String get thisFileDiffersFromThisProfile =>
      'Ce fichier diffère de ce profil';

  @override
  String restoreOnlyInFile(Object onlyInFile) {
    return 'Uniquement dans le fichier : $onlyInFile';
  }

  @override
  String restoreOnlyOnDevice(Object onlyOnDevice) {
    return 'Uniquement sur cet appareil : $onlyOnDevice';
  }

  @override
  String get overwriteEverything => 'Tout écraser';

  @override
  String get merge => 'Fusionner';

  @override
  String get useTheNewerVersion => 'Utiliser la version la plus récente';

  @override
  String get addWhatIsOnlyInThe => 'Ajouter ce qui n’est que dans le fichier';

  @override
  String get someSubtasksWouldNotFit =>
      'Certaines sous-tâches ne pourraient pas être placées';

  @override
  String get keepThisDeviceSParents => 'Conserver les parents de cet appareil';

  @override
  String get ok => 'OK';

  @override
  String get aFocusSessionIsRunning => 'Une session Focus est en cours';

  @override
  String get endItFirstOnlyOneSession =>
      'Terminez-la d’abord : une seule session peut être active à la fois.';

  @override
  String get openIt => 'L’ouvrir';

  @override
  String get endTheSession => 'Terminer la session ?';

  @override
  String get keepGoing => 'Continuer';

  @override
  String get pomodoro => 'Pomodoro';

  @override
  String get stopwatch => 'Chronomètre';

  @override
  String get countsUpUntilYouEndIt => 'Compte jusqu’à ce que vous l’arrêtiez.';

  @override
  String get start => 'Démarrer';

  @override
  String get focus => 'Focus';

  @override
  String get timeIsUp => 'Temps écoulé';

  @override
  String get paused => 'En pause';

  @override
  String focusedValue(Object value) {
    return 'Focus : $value';
  }

  @override
  String get end => 'Terminer';

  @override
  String get cancelTheSession => 'Annuler la session ?';

  @override
  String get nothingIsRecorded => 'Rien n’est enregistré.';

  @override
  String get keepIt => 'La garder';

  @override
  String get cancelIt => 'L’annuler';

  @override
  String get cancelSession => 'Annuler la session';

  @override
  String get yourStopwatchIsStillRunning => 'Votre chronomètre tourne encore';

  @override
  String get endNow => 'Terminer maintenant';

  @override
  String get resume => 'Reprendre';

  @override
  String get yourPomodoroEndedWhileLifeflowWas =>
      'Votre Pomodoro s’est terminé pendant que LifeFlow était fermé';

  @override
  String get discard => 'Abandonner';

  @override
  String get countUntilNow => 'Compter jusqu’à maintenant';

  @override
  String get countUntilItEnded => 'Compter jusqu’à la fin';

  @override
  String get aFocusSessionCouldNotBe =>
      'Impossible de récupérer une session Focus';

  @override
  String get minutes => 'Minutes';

  @override
  String get close => 'Fermer';

  @override
  String get endFocus => 'Terminer le Focus';

  @override
  String get changeAClosedPeriod => 'Modifier une période clôturée ?';

  @override
  String get changeIt => 'La modifier';

  @override
  String habitPageTitle(Object taskTitle) {
    return 'Habitude et objectif : $taskTitle';
  }

  @override
  String get couldNotLoadThisTask => 'Impossible de charger cette tâche.';

  @override
  String get thisTaskNoLongerExists => 'Cette tâche n’existe plus.';

  @override
  String get trackAsAHabit => 'Suivre comme habitude';

  @override
  String get eachPeriodIsSavedAsDone =>
      'Chaque période est enregistrée comme faite ou manquée (ou atteinte, avec un objectif).';

  @override
  String get habitsUsuallyRepeat => 'Les habitudes se répètent généralement';

  @override
  String get withoutARepeatThisHabitHas =>
      'Sans répétition, cette habitude n’a qu’une période.';

  @override
  String get everyDay => 'Tous les jours';

  @override
  String get addATargetToMeasureProgress =>
      'Ajoutez un objectif pour mesurer la progression.';

  @override
  String get iTickIt => 'Je la coche';

  @override
  String get fromMeasurements => 'À partir des mesures';

  @override
  String get add => 'Ajouter';

  @override
  String get noRunningPeriod => 'Aucune période en cours';

  @override
  String get addAPastValue => 'Ajouter une valeur passée';

  @override
  String get noEndedPeriodsYet => 'Aucune période terminée.';

  @override
  String get noMeasurementsYet => 'Aucune mesure.';

  @override
  String get correct => 'Corriger…';

  @override
  String get withdraw => 'Retirer';

  @override
  String get theDayItCountsFor => 'Le jour concerné';

  @override
  String get target => 'Objectif';

  @override
  String get loading => 'Chargement';

  @override
  String get removeTarget => 'Supprimer l’objectif';

  @override
  String get currentStreak => 'Série en cours';

  @override
  String get last30Days => '30 derniers jours';

  @override
  String get allTime => 'Depuis le début';

  @override
  String labelValue(Object label, Object value) {
    return '$label : $value';
  }

  @override
  String measurementActions(Object value, Object value2) {
    return 'Actions pour la valeur $value de $value2';
  }

  @override
  String get correctTheValue => 'Corriger la valeur';

  @override
  String get value2 => 'Valeur';

  @override
  String get noteOptional => 'Note (facultatif)';

  @override
  String get typeLabel => 'Type';

  @override
  String get unit => 'Unité';

  @override
  String get eachPeriodCountsThe => 'Chaque période compte le';

  @override
  String get goals => 'Objectifs';

  @override
  String get archived => 'Archivés';

  @override
  String get trash => 'Corbeille';

  @override
  String get couldNotLoadTheGoals => 'Impossible de charger les objectifs.';

  @override
  String get restore => 'Restaurer';

  @override
  String get edit => 'Modifier…';

  @override
  String get markAsDone => 'Marquer comme terminé';

  @override
  String get markAsActive => 'Marquer comme actif';

  @override
  String get archive => 'Archiver';

  @override
  String get unarchive => 'Désarchiver';

  @override
  String get moveToTrash => 'Mettre à la corbeille';

  @override
  String get thisGoalIsInTheTrash =>
      'Cet objectif est à la corbeille ou n’existe plus.';

  @override
  String get archivedUnarchiveItToChangeIt =>
      'Archivé : désarchivez-le pour le modifier.';

  @override
  String get withMilestonesProgressCountsTheMilestones =>
      'Avec des jalons, la progression compte les jalons cochés.';

  @override
  String get noMilestonesWithoutThemProgressComes =>
      'Aucun jalon. Sans jalons, la progression vient des tâches et habitudes liées.';

  @override
  String dueValue(Object value) {
    return 'Échéance : $value';
  }

  @override
  String get remove => 'Retirer';

  @override
  String get addMilestone => 'Ajouter un jalon';

  @override
  String get nothingLinkedYet => 'Rien de lié pour l’instant.';

  @override
  String get linkATaskOrHabit => 'Lier une tâche ou une habitude';

  @override
  String get linkAnEvent => 'Lier un événement';

  @override
  String goalsForTitle(Object title) {
    return 'Objectifs pour $title';
  }

  @override
  String get noGoalsYetAddOneIn =>
      'Aucun objectif. Ajoutez-en un dans l’onglet Objectifs.';

  @override
  String twoPartsDot(Object value, Object value2) {
    return '$value · $value2';
  }

  @override
  String get goal => 'Objectif';

  @override
  String get project => 'Projet';

  @override
  String get newGoalOrProject => 'Nouvel objectif ou projet';

  @override
  String get loadingGoals => 'Chargement des objectifs';

  @override
  String progressValue(Object value) {
    return 'Progression : $value';
  }

  @override
  String actionsForTitle(Object title) {
    return 'Actions pour $title';
  }

  @override
  String actionsForTheMilestoneTitle(Object title) {
    return 'Actions pour le jalon $title';
  }

  @override
  String clearLabel(Object label) {
    return 'Effacer $label';
  }

  @override
  String get title => 'Titre';

  @override
  String get descriptionOptional => 'Description (facultatif)';

  @override
  String get targetDate => 'Date cible';

  @override
  String get due => 'Échéance';

  @override
  String goalTrashedKeepsItems(Object title) {
    return '« $title » a été mis à la corbeille. Ses tâches et événements sont conservés.';
  }

  @override
  String eventSavedRemindersFailed(Object value) {
    return 'Événement enregistré, mais pas ses rappels : $value';
  }

  @override
  String get eventMovedToTheTrash => 'Événement mis à la corbeille.';

  @override
  String get allDayAllDayEventsNever =>
      'Toute la journée. Les événements de toute la journée ne sont jamais considérés comme se chevauchant.';

  @override
  String get noCalendar => 'Aucun calendrier';

  @override
  String get undo => 'Annuler';

  @override
  String get locationOptional => 'Lieu (facultatif)';

  @override
  String schedulePageTitle(Object taskTitle) {
    return 'Planification : $taskTitle';
  }

  @override
  String get removeSchedule => 'Supprimer la planification';

  @override
  String get calendars => 'Calendriers';

  @override
  String get couldNotLoadTheCalendars =>
      'Impossible de charger les calendriers.';

  @override
  String get noCalendarsYetEventsCanAlso =>
      'Aucun calendrier. Les événements peuvent aussi exister sans calendrier.';

  @override
  String moveNameToTheTrash(Object name) {
    return 'Mettre « $name » à la corbeille ?';
  }

  @override
  String get itsEventsStayWithoutACalendar =>
      'Ses événements sont conservés, sans calendrier.';

  @override
  String get newCalendar => 'Nouveau calendrier';

  @override
  String editName(Object name) {
    return 'Modifier $name';
  }

  @override
  String get editCalendar => 'Modifier le calendrier';

  @override
  String moveNameToTheTrash2(Object name) {
    return 'Mettre $name à la corbeille';
  }

  @override
  String get name => 'Nom';

  @override
  String get timeZone => 'Fuseau horaire';

  @override
  String get repeat => 'Répéter';

  @override
  String get every => 'Tous les';

  @override
  String get withNoDayChosenItRepeats =>
      'Sans jour choisi, la répétition a lieu le jour de la semaine du début.';

  @override
  String get lastDate => 'Dernière date';

  @override
  String get thisDevice => 'Cet appareil';

  @override
  String get custom => 'Personnalisé…';

  @override
  String get atADateAndTime => 'À une date et une heure…';

  @override
  String get addReminder => 'Ajouter un rappel';

  @override
  String get setADateToBeReminded =>
      'Définissez une date pour être rappelé avant.';

  @override
  String get remindBefore => 'Rappeler avant';

  @override
  String labelTime(Object label) {
    return 'Heure : $label';
  }

  @override
  String removeLabelTime(Object label) {
    return 'Supprimer l’heure : $label';
  }

  @override
  String removeLabel(Object label) {
    return 'Supprimer $label';
  }

  @override
  String get number => 'Nombre';

  @override
  String get times => 'Fois';

  @override
  String get search => 'Rechercher';

  @override
  String get remindAt => 'Rappeler à';

  @override
  String get openNavigationMenu => 'Ouvrir le menu de navigation';

  @override
  String storageWarningMessage(Object message) {
    return 'Alerte de stockage. $message';
  }

  @override
  String restoreInBothDifferent(Object differing, Object newerInFile) {
    return 'Dans les deux, mais différents : $differing (plus récents dans le fichier : $newerInFile)';
  }

  @override
  String get restoreOverwriteHint =>
      'Ce profil devient exactement le fichier. Les éléments présents uniquement sur cet appareil sont mis à la corbeille.';

  @override
  String get restoreMergeHint =>
      'Conservez les données de cet appareil et prenez dans le fichier ce que vous choisissez ci-dessous.';

  @override
  String get restoreNewerHint =>
      'Pour les éléments présents dans les deux, conserver celui modifié le plus récemment.';

  @override
  String get restoreUndoHint =>
      'Les données actuelles sont conservées, vous pourrez donc annuler cette restauration ensuite.';

  @override
  String focusEndQuestion(Object duration) {
    return 'Focus pendant $duration. L’enregistrer note le temps travaillé, mais ne termine pas la tâche.';
  }

  @override
  String get timeIsUpLower => 'temps écoulé';

  @override
  String focusBarLabel(Object what, Object time) {
    return 'Focus : $what, $time. Ouvrir';
  }

  @override
  String focusBarLabelPaused(Object what, Object time) {
    return 'Focus : $what, $time, en pause. Ouvrir';
  }

  @override
  String focusBarText(Object time, Object what) {
    return '$time · $what';
  }

  @override
  String focusBarTextPaused(Object time, Object what) {
    return '$time · $what · en pause';
  }

  @override
  String focusOverdueContent(Object title, Object minutes) {
    return '$title : $minutes minutes. Comment l’enregistrer ?';
  }

  @override
  String focusUnrecoverableContent(Object reason) {
    return 'Elle est conservée telle qu’elle était stockée, et rien n’a été enregistré pour elle ($reason). Vous pouvez démarrer une nouvelle session.';
  }

  @override
  String get eventRepeatHint =>
      'Les modifications ici s’appliquent à chaque répétition de cet événement. Pour modifier une seule occurrence, utilisez ses actions dans le calendrier.';

  @override
  String get closedPeriodContent =>
      'Cette période est terminée et son résultat est enregistré. La modification sera jugée avec l’objectif qu’elle avait, et elle sera consignée.';

  @override
  String goalUnlink(Object item) {
    return 'Délier $item';
  }

  @override
  String get goalUnlinkItem => 'élément';

  @override
  String drawerProfileLabel(Object name) {
    return 'Profil : $name. Ouvrir les profils';
  }

  @override
  String drawerProfileLabelWithStatus(Object name, Object status) {
    return 'Profil : $name, $status. Ouvrir les profils';
  }

  @override
  String get ovEmpty =>
      'Aucune tâche. Utilisez le bouton + pour ajouter la première.';

  @override
  String get ovLoading => 'Chargement des tâches';

  @override
  String get ovLoadError => 'Impossible de charger les tâches.';

  @override
  String get ovNotInAList => 'Hors liste';

  @override
  String get ovAddMenu => 'Ajouter';

  @override
  String get ovCloseAddMenu => 'Fermer le menu d’ajout';

  @override
  String get ovAddTask => 'Ajouter une tâche';

  @override
  String get ovNewList => 'Nouvelle liste';

  @override
  String get ovNewEvent => 'Nouvel événement';

  @override
  String get ovNewTask => 'Nouvelle tâche';

  @override
  String get ovNewSubtask => 'Nouvelle sous-tâche';

  @override
  String get ovRenameTask => 'Renommer la tâche';

  @override
  String get ovRenameList => 'Renommer la liste';

  @override
  String get ovRename => 'Renommer';

  @override
  String get ovFocus => 'Focus…';

  @override
  String get ovSchedule => 'Planification…';

  @override
  String get ovHabitAndTarget => 'Habitude et objectif…';

  @override
  String get ovGoals => 'Objectifs…';

  @override
  String get ovAddSubtask => 'Ajouter une sous-tâche';

  @override
  String get ovAddEvent => 'Ajouter un événement';

  @override
  String get ovColour => 'Couleur…';

  @override
  String get ovMoveUp => 'Monter';

  @override
  String get ovMoveDown => 'Descendre';

  @override
  String get ovIndent => 'En faire une sous-tâche de la tâche au-dessus';

  @override
  String get ovOutdent => 'Remonter d’un niveau';

  @override
  String get ovMoveToList => 'Déplacer vers la liste…';

  @override
  String get ovMoveToListTitle => 'Déplacer vers la liste';

  @override
  String get ovNoList => 'Aucune liste';

  @override
  String get ovColourTitle => 'Couleur';

  @override
  String get ovNoColour => 'Aucune couleur';

  @override
  String get ovColorRed => 'Rouge';

  @override
  String get ovColorOrange => 'Orange';

  @override
  String get ovColorAmber => 'Ambre';

  @override
  String get ovColorOlive => 'Olive';

  @override
  String get ovColorGreen => 'Vert';

  @override
  String get ovColorTeal => 'Sarcelle';

  @override
  String get ovColorCyan => 'Cyan';

  @override
  String get ovColorBlue => 'Bleu';

  @override
  String get ovColorIndigo => 'Indigo';

  @override
  String get ovColorPurple => 'Violet';

  @override
  String get ovColorPink => 'Rose';

  @override
  String get ovColorBrown => 'Marron';

  @override
  String ovComplete(Object title) {
    return 'Terminer $title';
  }

  @override
  String ovMarkNotDone(Object title) {
    return 'Marquer comme non terminé : $title';
  }

  @override
  String ovDoneFromMeasurements(Object title) {
    return 'Terminé d’après les mesures : $title';
  }

  @override
  String ovExpand(Object title) {
    return 'Développer $title';
  }

  @override
  String ovCollapse(Object title) {
    return 'Réduire $title';
  }

  @override
  String ovDragHandle(Object title) {
    return 'Faire glisser $title pour le déplacer';
  }

  @override
  String ovListTrashed(Object title) {
    return '« $title » a été mis à la corbeille avec ses tâches et événements.';
  }

  @override
  String ovColourSwatch(Object name) {
    return '$name';
  }

  @override
  String ovEventLabel(Object title) {
    return 'Événement : $title';
  }

  @override
  String ovItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments',
      one: '1 élément',
      zero: 'Vide',
    );
    return '$_temp0';
  }

  @override
  String get tlTimeline => 'Chronologie';

  @override
  String get tlGoToToday => 'Aller à aujourd’hui';

  @override
  String get tlAllDay => 'Toute la journée';

  @override
  String get tlNothingPlanned =>
      'Rien de prévu. Les tâches et événements que vous planifiez apparaissent ici.';

  @override
  String get tlNothingThisDay => 'Rien de prévu.';

  @override
  String get tlShowMonth => 'Afficher le calendrier du mois';

  @override
  String get tlHideMonth => 'Masquer le calendrier du mois';

  @override
  String get tlTruncated => 'Tout n’est pas affiché';

  @override
  String get tlTruncatedHint =>
      'Il y a plus d’éléments que la limite définie dans Paramètres → Calendrier.';

  @override
  String get tlLoading => 'Chargement de la chronologie';

  @override
  String tlOverdue(int count) {
    return 'En retard ($count)';
  }

  @override
  String get tlShowOverdue => 'Afficher les tâches en retard';

  @override
  String get tlHideOverdue => 'Masquer les tâches en retard';

  @override
  String tlDayHeader(Object relative, Object date) {
    return '$relative · $date';
  }

  @override
  String get calDay => 'Jour';

  @override
  String get calWeek => 'Semaine';

  @override
  String get calMonth => 'Mois';

  @override
  String get calYear => 'Année';

  @override
  String get calGoToToday => 'Aller à aujourd’hui';

  @override
  String get calPrevious => 'Précédent';

  @override
  String get calNext => 'Suivant';

  @override
  String get calZoomIn => 'Zoom avant';

  @override
  String get calZoomOut => 'Zoom arrière';

  @override
  String get calShowNight => 'Afficher les heures de nuit';

  @override
  String get calHideNight => 'Masquer les heures de nuit';

  @override
  String calNightFold(Object from, Object to) {
    return '$from–$to masqué. Afficher';
  }

  @override
  String get calOpenTimeline => 'Ouvrir la chronologie';

  @override
  String get calMore => 'Plus';

  @override
  String get moreOptions => 'Plus d’options';

  @override
  String get calManageCalendars => 'Gérer les calendriers';

  @override
  String get calNewEvent => 'Nouvel événement';

  @override
  String get calNewTask => 'Nouvelle tâche';

  @override
  String get calScheduleTask => 'Planifier une tâche ici…';

  @override
  String calSlotTitle(Object date, Object time) {
    return '$date à $time';
  }

  @override
  String get calPickTask => 'Quelle tâche planifier ?';

  @override
  String get calNoUnscheduled =>
      'Toutes les tâches ouvertes sont déjà planifiées.';

  @override
  String get calNow => 'Maintenant';

  @override
  String get calLoading => 'Chargement du calendrier';

  @override
  String get calLoadError => 'Impossible de charger le calendrier.';

  @override
  String calDayItems(Object date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments',
      one: '1 élément',
      zero: 'rien de prévu',
    );
    return '$date, $_temp0';
  }

  @override
  String calAllDayMore(int count) {
    return '+$count';
  }

  @override
  String get calNightHours => 'Heures de nuit';

  @override
  String get calNightHoursHint =>
      'Masquées dans les grilles jour et semaine tant que vous ne les affichez pas.';

  @override
  String calNightFrom(Object time) {
    return 'De $time';
  }

  @override
  String calNightTo(Object time) {
    return 'À $time';
  }

  @override
  String get navOverview => 'Vue d’ensemble';

  @override
  String get navTimeline => 'Chronologie';

  @override
  String get navCalendar => 'Calendrier';

  @override
  String get navHabits => 'Habitudes';

  @override
  String get navFocus => 'Focus';

  @override
  String get fsToday => 'Aujourd\'hui';

  @override
  String get fsLast7 => '7 derniers jours';

  @override
  String get fsAllTime => 'Depuis le début';

  @override
  String fsSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count séances',
      one: '1 séance',
      zero: 'Aucune séance',
    );
    return '$_temp0';
  }

  @override
  String get fsLast14 => 'Les 14 derniers jours';

  @override
  String get fsByTask => 'Par tâche';

  @override
  String get fsNoTask => 'Focus sans tâche';

  @override
  String get fsGoneTask => 'Une tâche supprimée';

  @override
  String fsLastDay(String date) {
    return 'Dernière : $date';
  }

  @override
  String get fsEmpty =>
      'Aucune séance de focus n\'a encore été comptée. Lancez-en une avec le bouton minuteur et enregistrez-la à la fin.';

  @override
  String get fsStart => 'Lancer une séance de focus';

  @override
  String fsHoursMinutes(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String fsMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get fsLessThanMinute => 'Moins d\'une minute';

  @override
  String fsDayBar(String day, String time) {
    return '$day : $time';
  }

  @override
  String get fsTaskSection => 'Focus sur cette tâche';

  @override
  String get fsTaskNone =>
      'Aucun focus n\'a encore été compté sur cette tâche.';

  @override
  String fsTaskSummary(String time, String sessions) {
    return '$time · $sessions';
  }

  @override
  String fsTaskAverage(String time) {
    return '$time par séance en moyenne';
  }

  @override
  String get fsRecent => 'Séances récentes';

  @override
  String continueWithProvider(String provider) {
    return 'Continuer avec $provider';
  }

  @override
  String get createAccount => 'Créer un compte';

  @override
  String get createAccountButton => 'Créer le compte';

  @override
  String get forgotPassword => 'Mot de passe oublié ?';

  @override
  String get yourName => 'Votre nom';

  @override
  String get confirmPassword => 'Confirmez le mot de passe';

  @override
  String get newPassword => 'Nouveau mot de passe';

  @override
  String passwordHint(int count) {
    return 'Au moins $count caractères';
  }

  @override
  String passwordTooShort(int count) {
    return 'Utilisez au moins $count caractères.';
  }

  @override
  String get passwordsDiffer =>
      'Les deux mots de passe ne sont pas identiques.';

  @override
  String get enterValidEmail => 'Saisissez une adresse e-mail valide.';

  @override
  String get emailCodeTitle => 'Saisissez le code';

  @override
  String codeSentConfirm(String email) {
    return 'Nous avons envoyé un code à 6 chiffres à $email pour confirmer le nouveau compte. Si cette adresse a déjà un compte, aucun code n\'arrive : connectez-vous, ou réinitialisez son mot de passe.';
  }

  @override
  String codeSentReset(String email) {
    return 'Si $email a un compte, un code à 6 chiffres pour choisir un nouveau mot de passe est en route.';
  }

  @override
  String get checkSpam =>
      'Pas reçu ? Regardez dans les indésirables, ou envoyez un nouveau code.';

  @override
  String get emailCode => 'Code à 6 chiffres';

  @override
  String get enterSixDigits => 'Saisissez les 6 chiffres de l\'e-mail.';

  @override
  String get sendNewCode => 'Envoyer un nouveau code';

  @override
  String get newCodeSent => 'Un nouveau code est en route.';

  @override
  String get confirmAndSignIn => 'Confirmer et se connecter';

  @override
  String get resetPasswordTitle => 'Réinitialiser le mot de passe';

  @override
  String get resetPasswordIntro =>
      'Saisissez l\'e-mail de votre compte. Nous vous enverrons un code pour choisir un nouveau mot de passe.';

  @override
  String get sendCode => 'Envoyer le code';

  @override
  String get savePasswordAndSignIn => 'Enregistrer et se connecter';

  @override
  String get passwordChanged => 'Mot de passe modifié. Vous êtes connecté.';

  @override
  String get accountCreated => 'Compte créé. Vous êtes connecté.';

  @override
  String get authWrongCode =>
      'Le code est incorrect ou a expiré. Envoyez-en un nouveau.';

  @override
  String get authTooMany =>
      'Trop de tentatives. Réessayez dans quelques minutes.';

  @override
  String get authWeakPassword =>
      'Ce mot de passe est trop faible. Utilisez-en un plus long, avec des lettres et des chiffres.';

  @override
  String get authAccountExists =>
      'Un compte existe déjà avec cet e-mail. Connectez-vous, ou réinitialisez son mot de passe.';

  @override
  String get authInvalidEmail =>
      'Cette adresse e-mail ne peut pas être utilisée.';

  @override
  String get apCompleteButton => 'Case « terminé » sur les éléments';

  @override
  String get apCompleteButtonHint =>
      'Dans la vue d\'ensemble, la chronologie et le calendrier. Désactivée : marquez un élément terminé depuis son menu d\'options.';

  @override
  String get itMarkCompleted => 'Marquer comme terminé';

  @override
  String get itMarkNotCompleted => 'Marquer comme non terminé';

  @override
  String tpColourFromRoot(String title) {
    return 'Comme $title';
  }

  @override
  String get placeSection => 'Lieu';

  @override
  String get placeNameHint => 'Par exemple : Bâtiment A';

  @override
  String get placeDetail => 'Précisions';

  @override
  String get placeDetailHint => 'Par exemple : porte B, 10e étage, salle 1016';

  @override
  String get placePoint => 'Point sur la carte';

  @override
  String get placePointHint =>
      'Collez un lien de carte, ou tapez 21.0285, 105.8542';

  @override
  String placeFound(String point) {
    return 'Sur la carte à $point';
  }

  @override
  String get placeNotFound =>
      'Aucun point de carte dans ce texte. Collez un lien de carte ou deux nombres.';

  @override
  String get placeReadShortLink => 'Lire ce lien court';

  @override
  String get placeShortLinkFailed =>
      'Ce lien court n\'a pas pu être lu. Ouvrez-le dans le navigateur et copiez l\'adresse complète.';

  @override
  String get placeAdd => 'Ajouter un lieu';

  @override
  String get placeEdit => 'Modifier le lieu';

  @override
  String get placeRemove => 'Retirer';

  @override
  String get placeOpenMap => 'Ouvrir dans la carte';

  @override
  String get linksSection => 'Liens';

  @override
  String get linkAdd => 'Ajouter un lien';

  @override
  String get linkEdit => 'Modifier le lien';

  @override
  String get linkRemove => 'Retirer le lien';

  @override
  String get linkUrl => 'Adresse web';

  @override
  String get linkTitle => 'Titre (facultatif)';

  @override
  String get linkInvalid =>
      'Saisissez une adresse web, comme https://example.com.';

  @override
  String get linkOpenFailed => 'Impossible de l\'ouvrir.';

  @override
  String get docLinkOne => 'Lier un document';

  @override
  String docUnlinkFrom(String title) {
    return 'Retirer le lien vers $title';
  }

  @override
  String get clSection => 'Liste de contrôle';

  @override
  String clForDate(String date) {
    return 'Liste pour $date';
  }

  @override
  String get clForThisTime => 'Liste pour cette fois';

  @override
  String get clAddHint => 'Ajouter un élément';

  @override
  String get clAdd => 'Ajouter';

  @override
  String get clEdit => 'Modifier l’élément';

  @override
  String clRemove(String text) {
    return 'Retirer $text';
  }

  @override
  String clTick(String text) {
    return 'Cocher $text';
  }

  @override
  String clUntick(String text) {
    return 'Décocher $text';
  }

  @override
  String clProgress(int done, int total) {
    return '$done sur $total';
  }

  @override
  String get clPerTimeHint =>
      'Cochée à chaque fois : ouvrez une fois dans la Chronologie ou le Calendrier. Les changements ici valent pour toutes les fois.';

  @override
  String get clOwnNote => 'Cette fois a sa propre liste.';

  @override
  String get clFollowNote =>
      'La liste de la tâche, cochée pour cette fois. Un changement ici vaut pour cette fois seulement.';

  @override
  String get clEmptyOwn => 'Rien sur la liste pour cette fois.';

  @override
  String get clCopyEarlier => 'Copier la liste d’une fois précédente…';

  @override
  String get clEarlierTitle => 'Copier quelle liste ?';

  @override
  String get clNoEarlier => 'Aucune autre fois n’a encore sa propre liste.';

  @override
  String get clAnotherTime => 'Autre fois';

  @override
  String clItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments',
      one: '1 élément',
    );
    return '$_temp0';
  }

  @override
  String get clMenu => 'Actions de la liste';

  @override
  String clTooMany(int max) {
    return 'Une liste compte au plus $max éléments.';
  }

  @override
  String get filesSection => 'Fichiers';

  @override
  String get filesAdd => 'Ajouter un fichier ou une image';

  @override
  String get filesRemove => 'Retirer le fichier';

  @override
  String filesAlready(String name) {
    return '$name est déjà là.';
  }

  @override
  String filesElsewhere(String size) {
    return '$size · sur un autre appareil';
  }

  @override
  String get filesElsewhereShort => 'Sur un autre appareil';

  @override
  String get filesUnreadableShort => 'Illisible';

  @override
  String get filesOnThisDevice =>
      'Les fichiers restent sur l’appareil où ils ont été ajoutés ; les autres appareils affichent leur nom.';

  @override
  String get tvScope => 'Les changements s’appliquent à';

  @override
  String get tvEveryTime => 'Toutes les fois';

  @override
  String get tvThisRepeat => 'Cette répétition';

  @override
  String tvOnlyDate(String date) {
    return 'Seulement $date';
  }

  @override
  String get tvOnlyThisTime => 'Seulement cette fois';

  @override
  String get tvFromTask => 'Comme pour la tâche';

  @override
  String get tvFromRepeat => 'Comme pour toutes les fois de cette répétition';

  @override
  String get tvSetHere => 'Modifié ici';

  @override
  String get tvClear => 'Retirer ce changement';

  @override
  String get tvChooseSubtasks => 'Choisir les sous-tâches…';

  @override
  String get tvSubtasksTitle => 'Sous-tâches de ces fois';

  @override
  String get tvAllSubtasks => 'Toutes les sous-tâches';

  @override
  String tvSomeSubtasks(int shown, int total) {
    return '$shown sur $total sous-tâches';
  }

  @override
  String get clRepeatOwnNote =>
      'Chaque fois de cette répétition part de cette liste.';

  @override
  String get clRepeatFollowNote =>
      'La liste de la tâche. Un changement ici vaut pour toutes les fois de cette répétition.';

  @override
  String get clFollowRepeatNote =>
      'La liste de cette répétition, cochée pour cette fois. Un changement ici vaut pour cette fois seulement.';

  @override
  String get lockTitle => 'Verrouiller les sous-tâches';

  @override
  String get lockHint =>
      'Elles gardent leur place dans la Vue d’ensemble : ni glisser ni déplacer.';

  @override
  String get lockLock => 'Verrouiller les sous-tâches';

  @override
  String get lockUnlock => 'Déverrouiller les sous-tâches';

  @override
  String subtreeCount(int done, int total) {
    return '$done sur $total sous-tâches';
  }

  @override
  String subtreeRemove(String title) {
    return 'Retirer $title de cette fois';
  }

  @override
  String get timePageTitle => 'Cette fois';

  @override
  String get timeOpenDetails => 'Détails de cette fois';

  @override
  String get timeOpenWholeTask => 'Voir toute la tâche';

  @override
  String get timeOpenWholeEvent => 'Voir tout l’événement';

  @override
  String get timeRenameThis => 'Renommer cette fois';

  @override
  String get timeChangePlaceThis => 'Changer le lieu de cette fois';

  @override
  String get timeUndoThis => 'Annuler les changements de cette fois';

  @override
  String timeRenamedFrom(String title) {
    return 'Pour cette fois seulement ; l’événement s’appelle $title';
  }

  @override
  String get timeOnce => 'Une fois';

  @override
  String get timeRepeats => 'Se répète';

  @override
  String get timeExtra => 'Autre fois';

  @override
  String get timeMoved => 'Déplacé';

  @override
  String get timeCancelled => 'Annulé';

  @override
  String get evNotesFromEvent => 'Comme pour l’événement';

  @override
  String get apWorkspace => 'Espace de travail sur les fenêtres larges';

  @override
  String get apWorkspaceHint =>
      'Barre latérale et onglets : écrans, tâches, fois, événements et documents s’ouvrent en onglets. Désactivé : un écran à la fois.';

  @override
  String get wsOpenToSide => 'Ouvrir à côté';

  @override
  String get wsMoveLeft => 'Déplacer vers le volet de gauche';

  @override
  String get wsMoveRight => 'Déplacer vers le volet de droite';

  @override
  String get wsCloseOthers => 'Fermer les autres onglets';

  @override
  String get wsQuickOpenHint =>
      'Aller à un onglet, un écran, une tâche, un événement, un document ou un objectif';

  @override
  String get wsQuickOpenNothing => 'Aucun résultat';

  @override
  String get wsEventGone => 'Cet événement n’existe plus.';

  @override
  String get stResults => 'Tâches mesurées';

  @override
  String get stSyncAssistant => 'Synchronisation et assistant';

  @override
  String get apCardStyle => 'Cartes';

  @override
  String get apCardStyleHint =>
      'Comment les tâches, les événements et les listes montrent leur couleur dans la vue d’ensemble et la chronologie.';

  @override
  String get apCardSideBar => 'Barre latérale';

  @override
  String get apCardFilled => 'Rempli';

  @override
  String get calColours => 'Couleurs';

  @override
  String get calColoursHint =>
      'Samedi et dimanche dans les calendriers et la chronologie, et les en-têtes de jour de la chronologie.';

  @override
  String get calSaturday => 'Samedi';

  @override
  String get calSunday => 'Dimanche';

  @override
  String get calDayHeaders => 'En-têtes de jour de la chronologie';

  @override
  String get calDayHeadersHint =>
      'Comme le thème. Aujourd’hui, samedi et dimanche gardent la leur.';

  @override
  String get calColourNone => 'Aucune (comme le thème)';

  @override
  String get cpHex => 'Code hex';

  @override
  String get cpSample => 'sam. 12 · dim. 13';

  @override
  String get cpNone => 'Aucune couleur';

  @override
  String get cpUse => 'Utiliser';

  @override
  String get cpShade => 'Nuance : saturation et luminosité';

  @override
  String get cpHue => 'Teinte';

  @override
  String get docNewMindmap => 'Nouvelle carte mentale';

  @override
  String get docNewFlowchart => 'Nouvel organigramme';

  @override
  String get docNewSketch => 'Nouveau croquis';

  @override
  String get docNewFlashcards => 'Nouvelles fiches';

  @override
  String docComingSoon(String what) {
    return '$what : dans une version ultérieure.';
  }

  @override
  String get tlShowGrid => 'Afficher en grille horaire';

  @override
  String get tlShowList => 'Afficher en liste';

  @override
  String get tlSkipEmptyDays => 'Masquer les jours sans éléments';

  @override
  String get tlShowEveryDay => 'Afficher tous les jours';

  @override
  String get stLinkPreview => 'Un document lié';

  @override
  String get stLinkPreviewHint =>
      'Toucher un lien montre le début du document ; ensuite l’ouvrir ou continuer à lire';

  @override
  String get stLinkPreviewSheet => 'En bas';

  @override
  String get stLinkPreviewPopup => 'Dans une fenêtre';

  @override
  String get docToolToggle => 'Repliable (bascule)';

  @override
  String get docToggleOpen => 'Afficher le contenu';

  @override
  String get docToggleClose => 'Masquer le contenu';

  @override
  String docFoldedLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lignes de plus',
      one: '1 ligne de plus',
    );
    return '$_temp0';
  }

  @override
  String get addKindTask => 'Tâche';

  @override
  String get addKindEvent => 'Événement';

  @override
  String get addNewSubtask => 'Nouvelle sous-tâche';

  @override
  String get addWhen => 'Quand';

  @override
  String get addStart => 'Début';

  @override
  String get addEnd => 'Fin';

  @override
  String get addDue => 'Échéance';

  @override
  String get addRepeat => 'Répétition';

  @override
  String get addFullPage => 'Ouvrir la page complète';

  @override
  String get addTitleNeeded => 'Saisissez un titre.';

  @override
  String get addStartNeeded => 'Choisissez quand cela commence.';

  @override
  String addSavedNotAll(String why) {
    return 'Ajouté, mais pas entièrement : $why';
  }

  @override
  String spanLabel(int n, String when) {
    return '$n. $when';
  }

  @override
  String get whenOnGrid => 'Choisir sur la grille horaire';

  @override
  String get whenOnFields => 'Choisir avec les champs';

  @override
  String get gridSpansHint =>
      'Touchez un créneau libre pour l’ajouter. Le premier est son heure ; les autres sont d’autres moments.';

  @override
  String get gridZoneFirst =>
      'La grille suit l’heure de cet appareil : mettez d’abord le fuseau de cet appareil.';

  @override
  String spanRemove(String when) {
    return 'Retirer $when';
  }

  @override
  String get itemTimes => 'Ses moments';

  @override
  String get itemTimesGrid => 'Grille';

  @override
  String get itemTimesList => 'Liste';

  @override
  String get itemTimesNone => 'Rien n’est encore prévu.';

  @override
  String get calPinDocument => 'Épingler un document ici';

  @override
  String get calPickDocument => 'Quel document épingler ?';

  @override
  String get calNoDocuments => 'Aucun document pour l’instant.';

  @override
  String pinToRead(String time) {
    return 'À lire, $time';
  }

  @override
  String get pinRemove => 'Retirer l’épingle';

  @override
  String get pinOpen => 'Ouvrir le document';

  @override
  String get navArrange => 'Organiser le menu';

  @override
  String get navArrangeSetting =>
      'Son ordre et ce qu’il affiche, sur cet appareil';

  @override
  String get navArrangeTitle => 'Organiser le menu';

  @override
  String get navArrangeHint =>
      'Faites glisser la poignée pour changer l’ordre ; décochez pour masquer. Sur cet appareil seulement.';

  @override
  String navArrangeDrag(String name) {
    return 'Déplacer $name';
  }

  @override
  String get navArrangeAlways => 'Toujours affiché';

  @override
  String get navArrangeReset => 'Comme au début';

  @override
  String get navArrangeDone => 'Terminé';

  @override
  String get docNewFolder => 'Nouveau dossier';

  @override
  String get docRenameFolder => 'Renommer le dossier';

  @override
  String get docNotInFolder => 'Dans aucun dossier';

  @override
  String get docMoveToFolder => 'Déplacer dans un dossier…';

  @override
  String get docPickFolder => 'Dans quel dossier ?';

  @override
  String get docNoFolder => 'Aucun dossier';

  @override
  String docFolderTrashed(String title) {
    return '« $title » a été mis à la corbeille avec ses documents.';
  }

  @override
  String docFolderCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count documents',
      one: '1 document',
      zero: 'Vide',
    );
    return '$_temp0';
  }

  @override
  String get docFolderEmpty => 'Ce dossier ne contient encore aucun document.';

  @override
  String get mmUndo => 'Annuler';

  @override
  String get mmRedo => 'Rétablir';

  @override
  String get mmAddChild => 'Ajouter un enfant';

  @override
  String get mmAddSibling => 'Ajouter un frère';

  @override
  String get mmEdit => 'Modifier le texte';

  @override
  String get mmDelete => 'Supprimer';

  @override
  String get mmDeleteNodeOnly => 'Supprimer le nœud, garder les enfants';

  @override
  String get mmDuplicate => 'Dupliquer la branche';

  @override
  String get mmPromote => 'Monter d’un niveau';

  @override
  String get mmDemote => 'Descendre d’un niveau';

  @override
  String get mmMoveUp => 'Monter';

  @override
  String get mmMoveDown => 'Descendre';

  @override
  String get mmCollapse => 'Replier';

  @override
  String get mmExpand => 'Déplier';

  @override
  String get mmExpandAll => 'Tout déplier';

  @override
  String get mmCollapseAll => 'Tout replier';

  @override
  String get mmFocusBranch => 'Se concentrer sur la branche';

  @override
  String get mmShowWholeMap => 'Afficher toute la carte';

  @override
  String get mmFitToScreen => 'Ajuster à l’écran';

  @override
  String get mmCenterRoot => 'Centrer la racine';

  @override
  String get mmCenterSelected => 'Centrer la sélection';

  @override
  String get mmZoomIn => 'Zoom avant';

  @override
  String get mmZoomOut => 'Zoom arrière';

  @override
  String get mmLink => 'Relier à un autre nœud';

  @override
  String get mmLinkHint => 'Touchez le nœud à relier';

  @override
  String get mmCancel => 'Annuler';

  @override
  String get mmDone => 'Terminé';

  @override
  String get mmSearch => 'Rechercher';

  @override
  String get mmSearchHint => 'Rechercher dans le texte et les notes';

  @override
  String get mmNoResults => 'Aucun résultat';

  @override
  String get mmLayout => 'Disposition';

  @override
  String get mmTheme => 'Thème';

  @override
  String get mmExportTitle => 'Exporter';

  @override
  String get mmImportTitle => 'Importer';

  @override
  String get mmProperties => 'Propriétés';

  @override
  String get mmOutline => 'Plan';

  @override
  String get mmText => 'Texte';

  @override
  String get mmNotes => 'Notes';

  @override
  String get mmTags => 'Étiquettes';

  @override
  String get mmAddTag => 'Ajouter une étiquette';

  @override
  String get mmReferences => 'Liens vers des éléments';

  @override
  String get mmAddReference => 'Lier un élément';

  @override
  String get mmRelationships => 'Liens entre nœuds';

  @override
  String get mmRelationshipLabel => 'Libellé';

  @override
  String get mmRemoveRelationship => 'Supprimer le lien';

  @override
  String get mmReverseRelationship => 'Inverser le sens';

  @override
  String get mmBackground => 'Remplissage';

  @override
  String get mmTextColor => 'Couleur du texte';

  @override
  String get mmShape => 'Forme';

  @override
  String get mmBorder => 'Bordure';

  @override
  String get mmIcon => 'Icône';

  @override
  String get mmBold => 'Gras';

  @override
  String get mmItalic => 'Italique';

  @override
  String get mmAlignment => 'Alignement';

  @override
  String get mmClear => 'Effacer';

  @override
  String get mmNoSelection => 'Sélectionnez un nœud pour voir ses propriétés';

  @override
  String get mmMore => 'Plus';

  @override
  String get mmHiddenNodes => 'masqués';

  @override
  String get mmMissingReference => 'Indisponible';

  @override
  String get mmMinimap => 'Mini-carte';

  @override
  String get mmLayoutLeftToRight => 'De gauche à droite';

  @override
  String get mmLayoutRightToLeft => 'De droite à gauche';

  @override
  String get mmLayoutTopToBottom => 'De haut en bas';

  @override
  String get mmLayoutBalanced => 'Des deux côtés';

  @override
  String get mmLayoutRadial => 'Radial';

  @override
  String get mmShapeRounded => 'Arrondi';

  @override
  String get mmShapeRectangle => 'Rectangle';

  @override
  String get mmShapeEllipse => 'Ellipse';

  @override
  String get mmShapePill => 'Pilule';

  @override
  String get mmShapeUnderline => 'Souligné';

  @override
  String get mmShapeNone => 'Sans forme';

  @override
  String get mmBorderSolid => 'Plein';

  @override
  String get mmBorderDashed => 'Tirets';

  @override
  String get mmBorderDotted => 'Pointillé';

  @override
  String get mmBorderNone => 'Aucune';

  @override
  String get mmAlignStart => 'Début';

  @override
  String get mmAlignCenter => 'Centre';

  @override
  String get mmAlignEnd => 'Fin';

  @override
  String get mmExportPng => 'Exporter en image (PNG)';

  @override
  String get mmExportPdf => 'Exporter en PDF';

  @override
  String get mmExportSvg => 'Exporter en SVG';

  @override
  String get mmExportOpml => 'Exporter en plan (OPML)';

  @override
  String get mmExportMarkdown => 'Exporter en Markdown';

  @override
  String get mmExportFailed => 'La carte mentale n’a pas pu être exportée.';

  @override
  String get fcCanvasLabel => 'Zone de dessin de l\'organigramme';

  @override
  String get fcUndo => 'Annuler';

  @override
  String get fcRedo => 'Rétablir';

  @override
  String get fcDelete => 'Supprimer';

  @override
  String get fcDuplicate => 'Dupliquer';

  @override
  String get fcCopy => 'Copier';

  @override
  String get fcCut => 'Couper';

  @override
  String get fcPaste => 'Coller';

  @override
  String get fcSelectAll => 'Tout sélectionner';

  @override
  String get fcGroup => 'Grouper';

  @override
  String get fcUngroup => 'Dissocier';

  @override
  String get fcEditText => 'Modifier le texte';

  @override
  String get fcZoomIn => 'Zoom avant';

  @override
  String get fcZoomOut => 'Zoom arrière';

  @override
  String get fcFitToScreen => 'Ajuster à l\'écran';

  @override
  String get fcActualSize => 'Taille réelle';

  @override
  String get fcCenterOnSelection => 'Centrer sur la sélection';

  @override
  String get fcSnapToGrid => 'Aligner sur la grille';

  @override
  String get fcShowGrid => 'Afficher la grille';

  @override
  String get fcPanTool => 'Outil de déplacement';

  @override
  String get fcSelectTool => 'Outil de sélection';

  @override
  String get fcAddStep => 'Ajouter une étape ici';

  @override
  String get fcPalette => 'Formes';

  @override
  String get fcProperties => 'Propriétés';

  @override
  String get fcText => 'Texte';

  @override
  String get fcNote => 'Note';

  @override
  String get fcType => 'Type';

  @override
  String get fcShape => 'Forme';

  @override
  String get fcFillColor => 'Couleur de remplissage';

  @override
  String get fcLabel => 'Libellé';

  @override
  String get fcCondition => 'Condition';

  @override
  String get fcRoute => 'Connecteur';

  @override
  String get fcDirection => 'Flèches';

  @override
  String get fcLineStyle => 'Trait';

  @override
  String get fcTitle => 'Titre';

  @override
  String get fcNothingSelected => 'Rien n\'est sélectionné';

  @override
  String get fcManySelected => 'Plusieurs éléments sélectionnés';

  @override
  String get fcDefaultColor => 'Par défaut';

  @override
  String get fcTextColor => 'Couleur du texte';

  @override
  String get fcLineColor => 'Couleur du trait';

  @override
  String get fcBold => 'Gras';

  @override
  String get fcItalic => 'Italique';

  @override
  String get fcFontSize => 'Taille du texte';

  @override
  String get fcTags => 'Étiquettes (séparées par des virgules)';

  @override
  String get fcIcon => 'Icône';

  @override
  String get fcLineWidth => 'Épaisseur du trait';

  @override
  String get fcResetRoute => 'Réinitialiser le tracé';

  @override
  String get fcWaypoints => 'Points de pliage';

  @override
  String get fcLanes => 'Couloirs';

  @override
  String get fcAddLane => 'Ajouter un couloir';

  @override
  String get fcLaneSize => 'Largeur du couloir';

  @override
  String get fcMoveEarlier => 'Monter';

  @override
  String get fcMoveLater => 'Descendre';

  @override
  String get fcDeleteLane => 'Supprimer le couloir';

  @override
  String get fcLaneOrientation => 'Sens des couloirs';

  @override
  String get fcLaneRows => 'Lignes';

  @override
  String get fcLaneColumns => 'Colonnes';

  @override
  String get fcProfile => 'Vérifications';

  @override
  String get fcProfileBasic => 'De base';

  @override
  String get fcProfileProcess => 'Processus';

  @override
  String get fcProfileStrict => 'Strict';

  @override
  String get fcOpenSubprocess => 'Ouvrir le sous-processus';

  @override
  String get fcCreateSubprocess => 'Créer un sous-processus';

  @override
  String get fcAutoLayout => 'Disposition automatique';

  @override
  String get fcLayoutTb => 'De haut en bas';

  @override
  String get fcLayoutBt => 'De bas en haut';

  @override
  String get fcLayoutLr => 'De gauche à droite';

  @override
  String get fcLayoutRl => 'De droite à gauche';

  @override
  String get fcApply => 'Appliquer';

  @override
  String get fcCancel => 'Annuler';

  @override
  String get fcSearch => 'Rechercher';

  @override
  String get fcAllTypes => 'Tous les types';

  @override
  String get fcNoMatches => 'Aucun résultat';

  @override
  String get fcPrevious => 'Précédent';

  @override
  String get fcNext => 'Suivant';

  @override
  String get fcSelectUpstream => 'Sélectionner le chemin entrant';

  @override
  String get fcSelectDownstream => 'Sélectionner le chemin sortant';

  @override
  String get fcSelectConnected => 'Sélectionner les éléments liés';

  @override
  String get fcEditLabel => 'Modifier le libellé';

  @override
  String get fcDiagnostics => 'Vérification du diagramme';

  @override
  String get fcNoProblems => 'Aucun problème trouvé.';

  @override
  String get fcMiniMap => 'Vue d\'ensemble';

  @override
  String get fcTypeStart => 'Début';

  @override
  String get fcTypeEnd => 'Fin';

  @override
  String get fcTypeProcess => 'Processus';

  @override
  String get fcTypeDecision => 'Décision';

  @override
  String get fcTypeInput => 'Entrée';

  @override
  String get fcTypeOutput => 'Sortie';

  @override
  String get fcTypeDocument => 'Document';

  @override
  String get fcTypeDatabase => 'Base de données';

  @override
  String get fcTypeSubprocess => 'Sous-processus';

  @override
  String get fcTypeConnector => 'Connecteur';

  @override
  String get fcTypeManualOperation => 'Opération manuelle';

  @override
  String get fcTypeAnnotation => 'Annotation';

  @override
  String get fcExportPng => 'Exporter en image (PNG)';

  @override
  String get fcExportJson => 'Exporter en fichier d\'organigramme (JSON)';

  @override
  String get fcExportFailed => 'L\'organigramme n\'a pas pu être exporté.';

  @override
  String get skToolPen => 'Stylo';

  @override
  String get skToolEraser => 'Gomme de traits';

  @override
  String get skToolSelect => 'Sélectionner et transformer';

  @override
  String get skToolPan => 'Déplacer la vue';

  @override
  String get skToolShape => 'Forme';

  @override
  String get skToolText => 'Texte';

  @override
  String get skToolSticky => 'Note adhésive';

  @override
  String get skToolFrame => 'Cadre';

  @override
  String get skToolConnector => 'Connecteur';

  @override
  String get skShapeRectangle => 'Rectangle';

  @override
  String get skShapeRoundedRectangle => 'Rectangle arrondi';

  @override
  String get skShapeEllipse => 'Ellipse';

  @override
  String get skShapeTriangle => 'Triangle';

  @override
  String get skShapePolygon => 'Polygone';

  @override
  String get skShapeLine => 'Ligne';

  @override
  String get skShapeArrow => 'Flèche';

  @override
  String get skShapeFreeform => 'Forme libre';

  @override
  String get skModeWhiteboard => 'Mode tableau blanc (passer à Croquis)';

  @override
  String get skModeSketch => 'Mode croquis (passer à Tableau blanc)';

  @override
  String skShapeTool(String kind) {
    return 'Forme : $kind';
  }

  @override
  String get skInsertImage => 'Insérer une image';

  @override
  String get skFrames => 'Cadres';

  @override
  String get skFrameSelection => 'Encadrer la sélection';

  @override
  String get skAddToFrame => 'Ajouter au cadre sélectionné';

  @override
  String get skRemoveFromFrame => 'Retirer du cadre';

  @override
  String get skDeleteFrameWithContents => 'Supprimer le cadre et son contenu';

  @override
  String get skFillNone => 'Sans remplissage';

  @override
  String get skFillLight => 'Remplissage clair';

  @override
  String get skFillSolid => 'Remplissage plein';

  @override
  String skFillTooltip(String fill) {
    return 'Remplissage de la forme : $fill';
  }

  @override
  String skPolygonSidesTooltip(int sides) {
    return 'Côtés du polygone : $sides';
  }

  @override
  String skPolygonSidesOption(int sides) {
    return '$sides côtés';
  }

  @override
  String get skRoutingStraight => 'Droit';

  @override
  String get skRoutingOrthogonal => 'Orthogonal';

  @override
  String skRoutingTooltip(String name) {
    return 'Tracé : $name';
  }

  @override
  String get skHeadNone => 'Aucune';

  @override
  String get skHeadArrow => 'Flèche';

  @override
  String get skHeadTriangle => 'Triangle';

  @override
  String skHeadStartTooltip(String head) {
    return 'Début : $head';
  }

  @override
  String skHeadEndTooltip(String head) {
    return 'Fin : $head';
  }

  @override
  String get skDashSolid => 'Continu';

  @override
  String get skDashDashed => 'Tirets';

  @override
  String get skDashDotted => 'Pointillé';

  @override
  String skDashTooltip(String dash) {
    return 'Trait : $dash';
  }

  @override
  String get skRemoveWaypoints => 'Supprimer les points de passage';

  @override
  String skFontSizeTooltip(String size) {
    return 'Taille de police : $size';
  }

  @override
  String get skBold => 'Gras';

  @override
  String get skAlignStart => 'Début';

  @override
  String get skAlignCenter => 'Centre';

  @override
  String get skAlignEnd => 'Fin';

  @override
  String skAlignTooltip(String align) {
    return 'Alignement : $align';
  }

  @override
  String get skStickyColor => 'Couleur de la note adhésive';

  @override
  String get skBrushPen => 'Stylo';

  @override
  String get skBrushPencil => 'Crayon';

  @override
  String get skBrushBasic => 'Basique';

  @override
  String get skBrushHighlighter => 'Surligneur';

  @override
  String skBrushTooltip(String type) {
    return 'Pinceau : $type';
  }

  @override
  String skColorSwatch(String hex) {
    return 'Couleur #$hex';
  }

  @override
  String skColorSwatchSelected(String hex) {
    return 'Couleur #$hex, sélectionnée';
  }

  @override
  String skBrushWidth(String width) {
    return 'Épaisseur $width';
  }

  @override
  String skBrushOpacity(int percent) {
    return 'Opacité $percent %';
  }

  @override
  String get skUndo => 'Annuler';

  @override
  String get skRedo => 'Rétablir';

  @override
  String get skDeleteSelection => 'Supprimer la sélection';

  @override
  String get skDuplicate => 'Dupliquer';

  @override
  String get skArrange => 'Organiser';

  @override
  String get skZToFront => 'Premier plan';

  @override
  String get skZForward => 'Avancer';

  @override
  String get skZBackward => 'Reculer';

  @override
  String get skZToBack => 'Arrière-plan';

  @override
  String get skAlignAndDistribute => 'Aligner et répartir';

  @override
  String get skAlignLeft => 'Aligner à gauche';

  @override
  String get skAlignCenterX => 'Centrer horizontalement';

  @override
  String get skAlignRight => 'Aligner à droite';

  @override
  String get skAlignTop => 'Aligner en haut';

  @override
  String get skAlignMiddle => 'Centrer verticalement';

  @override
  String get skAlignBottom => 'Aligner en bas';

  @override
  String get skDistributeH => 'Répartir horizontalement';

  @override
  String get skDistributeV => 'Répartir verticalement';

  @override
  String get skFitToContent => 'Ajuster au contenu';

  @override
  String get skZoom100 => 'Zoom à 100 %';

  @override
  String get skLayers => 'Calques';

  @override
  String get skAddLayer => 'Ajouter un calque';

  @override
  String skLayerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments',
      one: '1 élément',
      zero: 'Aucun élément',
    );
    return '$_temp0';
  }

  @override
  String get skHideLayer => 'Masquer';

  @override
  String get skShowLayer => 'Afficher';

  @override
  String get skLockLayer => 'Verrouiller';

  @override
  String get skUnlockLayer => 'Déverrouiller';

  @override
  String get skUntitled => 'Croquis sans titre';

  @override
  String skLayerName(int number) {
    return 'Calque $number';
  }

  @override
  String skFrameTitle(int number) {
    return 'Cadre $number';
  }

  @override
  String get skLossyTitle => 'Certaines images ne peuvent pas être affichées';

  @override
  String skLossyMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count images sont manquantes',
      one: '1 image est manquante',
    );
    return '$_temp0';
  }

  @override
  String skLossyDamaged(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count images sont endommagées',
      one: '1 image est endommagée',
    );
    return '$_temp0';
  }

  @override
  String skLossyBoth(String first, String second) {
    return '$first et $second';
  }

  @override
  String skLossyMessage(String parts) {
    return '$parts. Elles sont enregistrées telles quelles (les références et les données endommagées restent inchangées) : rien n\'est perdu, mais des espaces réservés s\'afficheront encore.';
  }

  @override
  String get skLossyConfirm => 'Enregistrer quand même';

  @override
  String get skActiveLayerMissing => 'Le calque actif n\'existe plus.';

  @override
  String skLayerLocked(String layer) {
    return 'Le calque « $layer » est verrouillé. Déverrouillez-le ou choisissez un autre calque pour dessiner.';
  }

  @override
  String skLayerHidden(String layer) {
    return 'Le calque « $layer » est masqué. Affichez-le ou choisissez un autre calque pour dessiner.';
  }

  @override
  String get skSelectOneFrame =>
      'Sélectionnez un cadre avec les éléments à y ajouter.';

  @override
  String get skElementLocked => 'Cet élément est verrouillé.';

  @override
  String get skImageMissing =>
      'Une image est manquante. Son espace réservé est conservé ; rien n\'a été supprimé.';

  @override
  String get skImageDamaged =>
      'Une image est endommagée. Son espace réservé est conservé ; rien n\'a été supprimé.';

  @override
  String skConnectorEnds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count extrémités de connecteur sont attachées à des objets manquants ou qui n\'acceptent pas de connecteurs ; elles sont dessinées à leur dernière position connue et conservées.',
      one:
          '1 extrémité de connecteur est attachée à un objet manquant ou qui n\'accepte pas de connecteurs ; elle est dessinée à sa dernière position connue et conservée.',
    );
    return '$_temp0';
  }

  @override
  String skConnectorValues(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count valeurs de style de connecteur ne sont pas prises en charge par cette version ; la valeur par défaut s\'affiche et l\'original est conservé à l\'enregistrement.',
      one:
          '1 valeur de style de connecteur n\'est pas prise en charge par cette version ; la valeur par défaut s\'affiche et l\'original est conservé à l\'enregistrement.',
    );
    return '$_temp0';
  }

  @override
  String get skRejNotFound => 'Cet élément n\'existe plus.';

  @override
  String get skRejAlreadyExists =>
      'Un élément avec cet identifiant existe déjà.';

  @override
  String get skRejInsideGroup =>
      'Cet élément est dans un groupe. Dissociez-le d\'abord.';

  @override
  String get skRejNotTopLevel =>
      'Cela ne fonctionne que sur les éléments qui ne sont pas dans un groupe.';

  @override
  String get skRejConnectorsTopLevel =>
      'Les connecteurs ne peuvent pas être placés dans un groupe.';

  @override
  String get skRejCannotAttach =>
      'Les connecteurs ne peuvent s\'attacher qu\'à des formes, du texte, des notes adhésives et des images.';

  @override
  String get skRejInvalidAnchor =>
      'Ce point ne peut pas servir à attacher un connecteur.';

  @override
  String get skRejNoGeometry => 'Cet élément n\'a pas de contour exploitable.';

  @override
  String get skRejNotALine =>
      'Cela ne fonctionne que sur les lignes droites et les flèches.';

  @override
  String get skRejEndpointsCoincide =>
      'Les deux extrémités ne peuvent pas être au même point.';

  @override
  String get skRejNotFinite =>
      'Cette position est en dehors de la zone de dessin.';

  @override
  String get skRejWouldFlip =>
      'La forme ne peut pas devenir plus petite que rien.';

  @override
  String get skRejRotatedNonUniform =>
      'Les éléments pivotés ne peuvent être redimensionnés que proportionnellement.';

  @override
  String get skRejFrameNotRotatable =>
      'Les cadres ne peuvent pas être pivotés.';

  @override
  String get skRejNotAFrame => 'Choisissez un cadre pour cela.';

  @override
  String get skRejFrameInFrame =>
      'Un cadre ne peut pas être placé dans un autre cadre.';

  @override
  String get skRejAlreadyInFrame => 'Cet élément est déjà dans le cadre.';

  @override
  String get skRejNotInFrame => 'Cet élément n\'est dans aucun cadre.';

  @override
  String get skRejFrameNeedsSize =>
      'Faites glisser pour donner une taille au cadre.';

  @override
  String get skRejNothingSelected => 'Sélectionnez d\'abord quelque chose.';

  @override
  String get skRejNoExtent => 'La sélection n\'a pas de taille.';

  @override
  String get skRejGroupNeedsTwo =>
      'Sélectionnez au moins deux éléments à grouper.';

  @override
  String get skRejDifferentLayers =>
      'Les éléments sélectionnés sont sur des calques différents.';

  @override
  String get skRejNotAGroup => 'Ce n\'est pas un groupe.';

  @override
  String get skRejNothingToDuplicate => 'Il n\'y a rien à dupliquer.';

  @override
  String get skRejAlignNeedsTwo =>
      'Sélectionnez au moins deux éléments à aligner.';

  @override
  String get skRejDistributeNeedsThree =>
      'Sélectionnez au moins trois éléments à répartir.';

  @override
  String get skRejLastLayer => 'Le dernier calque ne peut pas être supprimé.';

  @override
  String get skRejInvalid => 'Ce changement n\'a pas pu être effectué.';

  @override
  String skImportTooLarge(String size, String limit) {
    return 'L\'image fait $size Mo ; la limite est de $limit Mo.';
  }

  @override
  String get skImportType =>
      'Ce fichier n\'est pas une image PNG, JPEG, WebP ou GIF.';

  @override
  String get skImportHeader =>
      'L\'image n\'a pas pu être lue ; le fichier est peut-être endommagé.';

  @override
  String skImportPixels(String width, String height, String limit) {
    return 'L\'image fait $width x $height pixels ; la limite est de $limit pixels par côté.';
  }

  @override
  String get skPlaceholderMissing => 'Image manquante';

  @override
  String get skPlaceholderDamaged => 'Image endommagée';

  @override
  String get skPlaceholderUnreadable => 'Image illisible';

  @override
  String skImageNotExported(String id) {
    return 'Une image n\'a pas pu être dessinée ($id) ; un espace réservé a été dessiné à la place.';
  }

  @override
  String get skCanvasLabel => 'Zone de dessin du croquis';

  @override
  String get skTextEditorLabel => 'Texte';

  @override
  String get skThisDeviceOnly => 'Uniquement sur cet appareil';

  @override
  String get skNeedsUpdate =>
      'Ce croquis a été enregistré par une version plus récente de LifeFlow. Mettez LifeFlow à jour pour l\'ouvrir ; il est conservé tel quel.';

  @override
  String get skFileMissing =>
      'Le fichier de ce croquis n\'est pas sur cet appareil ou ne peut pas être lu.';

  @override
  String get skReasonAutosave => 'Enregistré automatiquement';

  @override
  String get skNotSavedBanner => 'Non enregistré : des images manquent.';

  @override
  String get skExportPng => 'Exporter en PNG';

  @override
  String get skExportSkch => 'Exporter en fichier Sketch';

  @override
  String get skExportSizeTitle => 'Choisir une taille';

  @override
  String skExportSize(String scale, int width, int height) {
    return '$scale× · $width × $height px';
  }

  @override
  String skExportTooBig(int limit, int side) {
    return 'Trop grand : plus de $side px par côté ou $limit Mo de pixels';
  }

  @override
  String get skExportEmpty => 'Rien à exporter : le croquis est vide.';

  @override
  String get skExportFailed => 'L\'export n\'a pas pu être fait.';

  @override
  String get skExportBigTitle => 'Un gros fichier';

  @override
  String skExportBigBody(int mb) {
    return 'Ce fichier fera environ $mb Mo. Il est créé en mémoire et peut prendre du temps. Continuer ?';
  }

  @override
  String get skExportContinue => 'Exporter';

  @override
  String skExportFileTooBig(int limit, int mb) {
    return 'Trop gros pour l\'export : environ $mb Mo ; le maximum est $limit Mo.';
  }

  @override
  String get dataPreparingExport => 'Préparation de l\'export…';

  @override
  String get dataReadingFile => 'Lecture du fichier…';

  @override
  String get dataRestoring => 'Restauration…';

  @override
  String get dataExportBigTitle => 'Un export volumineux';

  @override
  String dataExportBigBody(int mb) {
    return 'Cet export fera environ $mb Mo. Il est d\'abord écrit sur cet appareil, puis copié là où vous le choisissez. Continuer ?';
  }

  @override
  String dataExportOverLimit(int limit, int mb) {
    return 'Cet export fera environ $mb Mo, plus que les $limit Mo qu\'accepte une restauration. Vous pouvez l\'enregistrer, mais cette version ne pourra pas le restaurer. Continuer ?';
  }

  @override
  String get syReviewSketch =>
      'Les deux appareils ont modifié ce dessin. Le plus récent est affiché ; l\'autre est gardé dans l\'historique du croquis comme copie en conflit.';

  @override
  String get syFilesNoRoomTitle =>
      'Plus de place sur le serveur pour les dessins';

  @override
  String get syFilesNoRoomBody =>
      'Le stockage du serveur est plein. Les croquis restent sur cet appareil et attendent ; tout le reste se synchronise. Les croquis supprimés définitivement quittent le serveur 30 jours plus tard, ou une offre plus grande donne plus de place.';

  @override
  String get syFilesUnreachableTitle => 'Des dessins attendent d\'être envoyés';

  @override
  String get syFilesUnreachableBody =>
      'Le stockage de fichiers du serveur n\'a pas pu être joint. Les croquis restent sur cet appareil et partiront à la prochaine synchronisation ; tout le reste a été synchronisé.';

  @override
  String get syFilesFailedTitle => 'Le serveur n\'a pas accepté les dessins';

  @override
  String get syFilesFailedBody =>
      'Il n\'est peut-être pas encore configuré pour les fichiers. Les croquis restent sur cet appareil et attendent ; tout le reste se synchronise.';

  @override
  String syFilesRoom(String used) {
    return 'Dessins sur le serveur : $used';
  }

  @override
  String get syFilesRoomHint =>
      'Une offre gratuite contient 1 Go de fichiers au total.';

  @override
  String get syFilesRoomNearlyFull =>
      'Presque plein : une offre gratuite contient 1 Go de fichiers au total. Supprimez les croquis dont vous n\'avez plus besoin pour faire de la place.';

  @override
  String get navGoals => 'Objectifs';

  @override
  String get navSettings => 'Paramètres';

  @override
  String get navProfiles => 'Profils';

  @override
  String get habitsAdd => 'Ajouter une habitude';

  @override
  String get habitsNew => 'Nouvelle habitude';

  @override
  String get habitsLoadError => 'Impossible de charger les habitudes.';

  @override
  String get habitsLoading => 'Chargement des habitudes';

  @override
  String get habitsEmpty =>
      'Aucune habitude. Ajoutez-en une avec +, ou ouvrez le menu d’une tâche et choisissez « Habitude et objectif… ».';

  @override
  String get habitsNoRepeat => 'Sans répétition';

  @override
  String habitsAddMeasurement(Object title) {
    return 'Ajouter une mesure pour $title';
  }

  @override
  String get resultsTitle => 'Tâches mesurées que vous cochez vous-même';

  @override
  String get resultsHint =>
      'Ce qui est conservé pour chaque période. Les périodes qui se terminent après une modification la suivent ; ce qui est déjà conservé reste inchangé.';

  @override
  String get resultsTarget => 'Juger selon l’objectif';

  @override
  String get resultsTargetHint => 'Atteint, non atteint ou aucune donnée.';

  @override
  String get resultsTick => 'Compter la coche';

  @override
  String get resultsTickHint => 'Fait si cochée, sinon manquée.';

  @override
  String get resultsCouldNotLoad => 'Impossible de charger ce paramètre.';

  @override
  String get calNewAllDayEvent => 'Nouvel événement sur toute la journée';

  @override
  String get apDragHandles => 'Poignées de déplacement';

  @override
  String get apDragHandlesHint =>
      'Dans la vue d’ensemble. Sans elles, appuyez longuement sur une ligne pour la déplacer.';

  @override
  String get apAuto => 'Auto';

  @override
  String get apAlways => 'Toujours';

  @override
  String get apNever => 'Jamais';

  @override
  String get apFont => 'Police';

  @override
  String get apFontSystem => 'Système';

  @override
  String get apTextSize => 'Taille du texte';

  @override
  String apTextSizeValue(int percent) {
    return '$percent %';
  }

  @override
  String get apTextSizeHint =>
      'S’ajoute à la taille de texte de votre appareil.';

  @override
  String get tpTitle => 'Tâche';

  @override
  String get tpGone => 'Cette tâche n’existe plus.';

  @override
  String get tpFocus => 'Focus';

  @override
  String get tpTrash => 'Mettre à la corbeille';

  @override
  String get tpRename => 'Renommer';

  @override
  String tpUnder(Object title) {
    return 'Sous-tâche de $title';
  }

  @override
  String get tpList => 'Liste';

  @override
  String get tpColour => 'Couleur';

  @override
  String get tpNotes => 'Notes';

  @override
  String get tpNotesHint => 'Ajouter des notes';

  @override
  String get tpSaveNotes => 'Enregistrer les notes';

  @override
  String get tpPlan => 'Planifier';

  @override
  String get tpSchedule => 'Planification et rappels';

  @override
  String get tpNotScheduled => 'Non planifiée';

  @override
  String get tpNotTracked => 'Non suivie';

  @override
  String get tpSubtasks => 'Sous-tâches';

  @override
  String get sySync => 'Synchronisation';

  @override
  String get sySyncOff => 'Désactivée · vos données restent sur cet appareil';

  @override
  String get syUpToDate => 'Synchronisé';

  @override
  String syUpToDateAt(Object time) {
    return 'Synchronisé $time';
  }

  @override
  String get syNotSyncedYet => 'Pas encore synchronisé';

  @override
  String get sySyncing => 'Synchronisation…';

  @override
  String syWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count modifications à envoyer',
      one: '1 modification à envoyer',
    );
    return '$_temp0';
  }

  @override
  String get syOffline => 'Serveur inaccessible · nouvelle tentative à venir';

  @override
  String get sySignedOut => 'Déconnecté · connectez-vous pour synchroniser';

  @override
  String get syUpdateNeeded =>
      'Mettez à jour LifeFlow pour continuer à synchroniser';

  @override
  String get syKeyChanged =>
      'Reconfiguré sur un autre appareil · désactivez puis réactivez la synchronisation';

  @override
  String get syWorkspaceGone => 'La copie synchronisée a été supprimée';

  @override
  String get syNotYours => 'Ce compte ne peut pas synchroniser ce profil';

  @override
  String get syFailed =>
      'Échec de la synchronisation · nouvelle tentative à venir';

  @override
  String syReviewsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count modifications à examiner',
      one: '1 modification à examiner',
    );
    return '$_temp0';
  }

  @override
  String syStatusAndReviews(Object status, Object reviews) {
    return '$status · $reviews';
  }

  @override
  String get sySyncThisProfile => 'Synchroniser ce profil';

  @override
  String get sySyncThisProfileHint =>
      'Garde ce profil identique sur vos appareils connectés à ce compte. Chiffrement de bout en bout : le serveur ne peut pas lire vos données.';

  @override
  String get syNotAvailable =>
      'La synchronisation n’est pas disponible dans cette version de LifeFlow.';

  @override
  String get sySignInFirst =>
      'Connectez-vous à un compte pour synchroniser ce profil.';

  @override
  String get syLockedProfile =>
      'Déconnecté. Reconnectez-vous pour synchroniser ce profil.';

  @override
  String get syOpenProfiles => 'Ouvrir les profils';

  @override
  String get sySyncNow => 'Synchroniser maintenant';

  @override
  String get syWhenToSync => 'Quand synchroniser';

  @override
  String get syAutomatic => 'Automatique';

  @override
  String get syAutomaticHint =>
      'À l’ouverture de l’application, quelques secondes après une modification, puis toutes les quelques minutes tant qu’elle est ouverte';

  @override
  String get syOnlySyncNow =>
      'Seulement quand j’appuie sur « Synchroniser maintenant »';

  @override
  String get syOnlySyncNowHint =>
      'Rien n’est envoyé ni reçu tant que vous n’appuyez pas dessus';

  @override
  String get syUndoJoin => 'Annuler la jonction';

  @override
  String get syUndoJoinHint =>
      'Remet cet appareil dans l’état d’avant sa jonction. Ce qu’il a déjà envoyé reste sur vos autres appareils.';

  @override
  String get syUndoJoinTitle => 'Annuler la jonction ?';

  @override
  String get syUndoJoinBody =>
      'Cet appareil retrouve ses données d’avant la jonction et la synchronisation se désactive. Ce qu’il a déjà envoyé reste sur vos autres appareils.';

  @override
  String get syUndo => 'Annuler';

  @override
  String get syUndone =>
      'Cet appareil est revenu à l’état d’avant sa jonction.';

  @override
  String get syTurnOffTitle => 'Désactiver la synchronisation ?';

  @override
  String get syTurnOffBody =>
      'Cet appareil cesse de synchroniser ce profil. Ses données restent ici et vos autres appareils gardent leurs copies.';

  @override
  String get syTurnOff => 'Désactiver';

  @override
  String get syTurnedOff =>
      'La synchronisation est désactivée. Vos données restent sur cet appareil.';

  @override
  String get syDeleteServer => 'Supprimer mes données du serveur';

  @override
  String get syDeleteServerHint =>
      'Supprime la copie synchronisée. Les données de cet appareil restent.';

  @override
  String get syDeleteServerTitle => 'Supprimer vos données du serveur ?';

  @override
  String get syDeleteServerBody =>
      'La copie chiffrée sur le serveur est supprimée et la synchronisation se désactive. Cet appareil garde ses données. Vos autres appareils gardent les leurs, mais ne peuvent plus synchroniser.';

  @override
  String get syDelete => 'Supprimer';

  @override
  String get syDeleted => 'Vos données ont été supprimées du serveur.';

  @override
  String get syUpdateTitle => 'Mettre à jour LifeFlow';

  @override
  String get syUpdateBody =>
      'Un autre appareil utilise une version plus récente de LifeFlow. Cet appareil envoie toujours ses modifications, mais ne peut pas intégrer les plus récentes tant que vous ne mettez pas à jour.';

  @override
  String get syKeyChangedTitle => 'La synchronisation a été reconfigurée';

  @override
  String get syKeyChangedBody =>
      'Un autre appareil a reconfiguré la synchronisation avec une nouvelle clé. Désactivez la synchronisation ici, puis réactivez-la avec la nouvelle clé de récupération ou phrase secrète.';

  @override
  String get syWorkspaceGoneTitle => 'La copie synchronisée a été supprimée';

  @override
  String get syWorkspaceGoneBody =>
      'La copie synchronisée de ce profil a été supprimée du serveur. Désactivez la synchronisation ici. La réactiver crée une nouvelle copie synchronisée.';

  @override
  String get syReviewsTitle => 'Modifications à examiner';

  @override
  String get syNoReviews => 'Rien à examiner.';

  @override
  String get syReviewChanged =>
      'Modifié sur deux appareils. La modification la plus récente a été conservée.';

  @override
  String get syReviewDeleted =>
      'Supprimé sur un appareil et modifié sur un autre. Il est à la corbeille avec les modifications : restaurez-le depuis la corbeille pour le récupérer.';

  @override
  String get syReviewUnreadable =>
      'Une modification que cette version de LifeFlow ne peut pas lire.';

  @override
  String get syKeptValue => 'Conservée';

  @override
  String get syOtherValue => 'L’autre modification';

  @override
  String get syEmptyValue => '(vide)';

  @override
  String get syKeepThis => 'Garder celle-ci';

  @override
  String get syTakeOther => 'Prendre l’autre';

  @override
  String get syDismiss => 'OK';

  @override
  String syRecordKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'task': 'Tâche',
        'event': 'Événement',
        'taskList': 'Liste',
        'calendar': 'Calendrier',
        'schedule': 'Planification',
        'reminder': 'Rappel',
        'exception': 'Modification d’une occurrence',
        'goal': 'Objectif',
        'milestone': 'Jalon',
        'goalLink': 'Lien d’objectif',
        'focusSession': 'Session Focus',
        'periodResult': 'Résultat d’habitude',
        'workspaceSettings': 'Paramètres',
        'document': 'Document',
        'documentRevision': 'Version du document',
        'documentLink': 'Lien de document',
        'aiSession': 'Session de l’assistant',
        'aiMessage': 'Message de l’assistant',
        'aiProposal': 'Proposition de l’assistant',
        'sketch': 'Croquis',
        'other': 'Élément',
      },
    );
    return '$_temp0';
  }

  @override
  String syRecordOf(Object kind, Object title) {
    return '$kind : $title';
  }

  @override
  String get syTurnOnTitle => 'Activer la synchronisation';

  @override
  String get syChecking => 'Vérification de votre compte…';

  @override
  String get syTryAgain => 'Réessayer';

  @override
  String get syProtectTitle => 'Comment protéger vos données ?';

  @override
  String get syProtectBody =>
      'Vos données sont chiffrées sur cet appareil avant l’envoi. Pour les ouvrir sur un autre appareil, vous avez besoin de l’un de ces éléments. Si vous le perdez, la copie synchronisée ne peut plus être ouverte, même par nous.';

  @override
  String get syUseRecoveryKey => 'Clé de récupération (recommandé)';

  @override
  String get syUseRecoveryKeyHint =>
      '24 mots, générés pour vous. Notez-les ou enregistrez-les.';

  @override
  String get syUsePassphrase => 'Phrase secrète';

  @override
  String get syUsePassphraseHint =>
      'Une longue phrase de votre choix, d’au moins 12 caractères.';

  @override
  String get syYourRecoveryKey => 'Votre clé de récupération';

  @override
  String get syRecoveryKeyBody =>
      'Notez ces 24 mots dans l’ordre, ou enregistrez-les dans un fichier, et conservez-les en lieu sûr. Ils sont nécessaires pour synchroniser un autre appareil.';

  @override
  String get syRecoveryKeyQr => 'QR code de votre clé de récupération';

  @override
  String get sySaveToFile => 'Enregistrer dans un fichier';

  @override
  String get sySaved => 'Enregistré.';

  @override
  String get syRecoveryKeyFileHeader =>
      'Clé de récupération LifeFlow. Gardez-la en sécurité : toute personne qui la possède, avec votre compte, peut lire vos données synchronisées.';

  @override
  String get syNext => 'Suivant';

  @override
  String get syBack => 'Retour';

  @override
  String get syConfirmKeyTitle => 'Confirmez votre clé de récupération';

  @override
  String syConfirmKeyBody(int first, int second) {
    return 'Saisissez les mots $first et $second de votre clé de récupération.';
  }

  @override
  String syWordN(int n) {
    return 'Mot $n';
  }

  @override
  String get syTurnOn => 'Activer la synchronisation';

  @override
  String get syChoosePassphrase => 'Choisir une phrase secrète';

  @override
  String get syPassphrase => 'Phrase secrète';

  @override
  String get syRepeatPassphrase => 'Répéter la phrase secrète';

  @override
  String get syPassphraseHint =>
      '12 caractères minimum. Quelques mots sans lien entre eux sont faciles à retenir et difficiles à deviner.';

  @override
  String get syPassphrasesDiffer =>
      'Les deux phrases secrètes ne sont pas identiques.';

  @override
  String get syJoinTitle => 'Rejoindre vos données synchronisées';

  @override
  String get syJoinBody =>
      'Ce compte se synchronise déjà depuis un autre appareil. Déverrouillez ses données :';

  @override
  String get syRecoveryKey => 'Clé de récupération';

  @override
  String get syRecoveryKeyHint => 'Les 24 mots, séparés par des espaces';

  @override
  String get syJoinWhat => 'Et les données déjà présentes sur cet appareil ?';

  @override
  String get syJoinMerge =>
      'Les ajouter aux données synchronisées (recommandé)';

  @override
  String get syJoinMergeHint =>
      'Les deux sont conservées : les données de cet appareil et celles du compte.';

  @override
  String get syJoinReplace => 'Utiliser uniquement les données synchronisées';

  @override
  String get syJoinReplaceHint =>
      'Les données de cet appareil sont d’abord enregistrées dans un fichier, puis remplacées. Vous pouvez annuler.';

  @override
  String get syJoin => 'Rejoindre';

  @override
  String get syTurnedOn => 'La synchronisation est activée.';

  @override
  String get syJoined =>
      'Cet appareil se synchronise maintenant avec votre compte.';

  @override
  String get syExportSaved =>
      'Les données précédentes de cet appareil ont été enregistrées dans un fichier.';

  @override
  String get syExportNotSaved =>
      'Les données précédentes de cet appareil n’ont pas été enregistrées dans un fichier. Vous pouvez toujours annuler la jonction.';

  @override
  String syProblem(String problem) {
    String _temp0 = intl.Intl.selectLogic(
      problem,
      {
        'offline':
            'Serveur inaccessible. Vérifiez votre connexion et réessayez.',
        'signedOut': 'Vous êtes déconnecté. Reconnectez-vous dans Profils.',
        'notYours': 'Ce compte ne peut pas synchroniser ce profil.',
        'recoveryKeyNotConfirmed':
            'Ces mots ne correspondent pas. Vérifiez les mots à ces positions.',
        'recoveryKeyInvalid': 'Cette clé de récupération n’est pas valide.',
        'wrongRecoveryKey':
            'Cette clé de récupération n’ouvre pas les données de ce compte.',
        'wrongPassphrase':
            'Cette phrase secrète n’ouvre pas les données de ce compte.',
        'passphraseTooShort': 'Utilisez au moins 12 caractères.',
        'passphraseTooCommon':
            'Cette phrase secrète est trop courante. Choisissez-en une autre.',
        'alreadyOn': 'La synchronisation est déjà activée.',
        'notOn': 'La synchronisation est désactivée.',
        'nothingToUndo': 'Il n’y a rien à annuler.',
        'reviewGone': 'Ceci a déjà été clos, ou son élément a disparu.',
        'other': 'Une erreur s’est produite. Réessayez.',
      },
    );
    return '$_temp0';
  }

  @override
  String get spSpaces => 'Espaces';

  @override
  String get spPersonal => 'Personnel';

  @override
  String get spNewSpace => 'Nouvel espace…';

  @override
  String get spJoinSpace => 'Rejoindre avec un code…';

  @override
  String spChooseSpace(String name) {
    return 'Espaces : $name';
  }

  @override
  String get spUnnamed => 'Un espace partagé';

  @override
  String spRole(String role) {
    String _temp0 = intl.Intl.selectLogic(
      role,
      {
        'owner': 'Propriétaire',
        'editor': 'Éditeur',
        'viewer': 'Lecteur',
        'other': 'Membre',
      },
    );
    return '$_temp0';
  }

  @override
  String spPeople(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n personnes',
      one: '1 personne',
    );
    return '$_temp0';
  }

  @override
  String get spViewOnly => 'Lecture seule';

  @override
  String get spLeftCopy =>
      'Copie en lecture seule : vous ne faites plus partie de cet espace';

  @override
  String get spLeftExport =>
      'Vous ne faites plus partie de cet espace. Exportez une copie, puis supprimez-la.';

  @override
  String spBarLabel(String name, String details) {
    return '$name, $details. Détails de l’espace';
  }

  @override
  String get spSpaceName => 'Nom de l’espace';

  @override
  String get spCreate => 'Créer';

  @override
  String get spCreated =>
      'L’espace est prêt. Invitez quelqu’un depuis ses détails.';

  @override
  String get spJoinTitle => 'Rejoindre un espace';

  @override
  String get spJoinHint =>
      'Le code ou le lien lifeflow://join/ qui vous a été donné';

  @override
  String get spJoinNameHint =>
      'Comment les autres membres de l’espace vous reconnaîtront';

  @override
  String get spJoinNameNeeded =>
      'Saisissez votre nom : les autres membres de l’espace vous reconnaîtront grâce à lui.';

  @override
  String get spLook => 'Aperçu';

  @override
  String spInvitedAs(String role) {
    return 'Vous êtes invité en tant que $role.';
  }

  @override
  String get spJoinApproveNote =>
      'Le propriétaire vous accepte après votre demande. D’ici là, vous ne voyez rien de l’espace.';

  @override
  String get spJoinAtOnceNote =>
      'Vous entrez dans l’espace dès que vous le rejoignez.';

  @override
  String get spRulesTitle => 'Règles de l’espace';

  @override
  String spLeaveRuleText(String rule) {
    String _temp0 = intl.Intl.selectLogic(
      rule,
      {
        'disappear':
            'Si vous partez ou êtes retiré, l’espace disparaît de vos appareils.',
        'disappearWithExport':
            'Si vous partez ou êtes retiré, vous pouvez d’abord exporter une copie ; ensuite l’espace disparaît de vos appareils.',
        'keepReadOnly':
            'Si vous partez ou êtes retiré, vous gardez une copie en lecture seule de son contenu.',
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
        'ownerOnly': 'Seul le propriétaire peut exporter l’espace.',
        'everyMember': 'Chaque membre peut exporter l’espace.',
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
        'approve': 'Le propriétaire approuve les personnes qui rejoignent.',
        'joinAtOnce': 'Les personnes rejoignent immédiatement avec un code.',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String get spCannotEnforce =>
      'LifeFlow applique ces règles, mais toute personne présente dans l’espace peut tout lire tant qu’elle y est, et peut faire des captures d’écran ou tout copier à la main.';

  @override
  String get spJoin => 'Rejoindre';

  @override
  String get spAskedToJoin =>
      'Vous avez demandé à rejoindre l’espace. Le propriétaire doit vous accepter.';

  @override
  String get spJoined => 'Vous êtes dans l’espace.';

  @override
  String spProblem(String problem) {
    String _temp0 = intl.Intl.selectLogic(
      problem,
      {
        'notSignedIn': 'Connectez-vous d’abord à un compte (Profils).',
        'syncOff':
            'Activez d’abord la synchronisation (Paramètres → Synchronisation) : elle transporte les clés de vos espaces.',
        'offline':
            'Serveur inaccessible. Vérifiez votre connexion et réessayez.',
        'notAllowed': 'Votre rôle dans cet espace ne le permet pas.',
        'noSuchInvitation':
            'Ce code n’est pas valide : il a été utilisé, annulé ou a expiré.',
        'alreadyMember': 'Vous êtes déjà dans cet espace.',
        'spaceFull': 'Cet espace compte déjà 10 membres.',
        'tooManySpaces': 'Vous êtes déjà dans 10 espaces.',
        'ownerMustHandOver': 'Nommez un autre propriétaire avant de partir.',
        'changedSinceShown':
            'Quelque chose a changé depuis votre dernière consultation. Regardez à nouveau.',
        'cannotMove': 'Ceci ne peut pas être déplacé.',
        'exportNotAllowed':
            'La règle d’export de l’espace ne vous permet pas de l’exporter.',
        'other': 'Une erreur s’est produite. Réessayez.',
      },
    );
    return '$_temp0';
  }

  @override
  String get spDetails => 'Détails de l’espace';

  @override
  String get spRename => 'Renommer l’espace';

  @override
  String get spYourName => 'Votre nom dans cet espace';

  @override
  String get spYourNameHint => 'Affiché aux autres membres';

  @override
  String get spMembers => 'Membres';

  @override
  String get spWaiting => 'Demande à rejoindre';

  @override
  String get spApprove => 'Accepter';

  @override
  String get spTurnDown => 'Refuser';

  @override
  String get spRemove => 'Retirer de l’espace';

  @override
  String spRemoveConfirm(String name) {
    return 'Retirer $name ? Cette personne ne pourra plus ouvrir l’espace ; ce qui reste sur ses appareils dépend de la règle de départ de l’espace.';
  }

  @override
  String spMakeRole(String role) {
    return 'Définir comme $role';
  }

  @override
  String get spHandOver => 'Nommer propriétaire';

  @override
  String spHandOverConfirm(String name) {
    return 'Nommer $name propriétaire ? Vous deviendrez éditeur.';
  }

  @override
  String spYou(String name) {
    return '$name (vous)';
  }

  @override
  String get spSomeone => 'Un membre';

  @override
  String spMemberActions(String name) {
    return 'Actions pour $name';
  }

  @override
  String get spInvite => 'Inviter quelqu’un';

  @override
  String get spInviteRole => 'En tant que';

  @override
  String get spInviteKind => 'Comment la personne entre';

  @override
  String get spInviteApprove => 'J’approuve les personnes qui rejoignent';

  @override
  String get spInviteAtOnce => 'Rejoindre immédiatement';

  @override
  String get spInviteAtOnceWarning =>
      'Toute personne qui obtient ce code avant son utilisation peut rejoindre l’espace. Ne l’envoyez qu’à la personne concernée.';

  @override
  String get spInviteMake => 'Créer l’invitation';

  @override
  String get spInviteReady =>
      'Envoyez ceci à la personne, par n’importe quelle messagerie';

  @override
  String get spInviteCode => 'Code';

  @override
  String get spInviteLink => 'Lien';

  @override
  String get spCopy => 'Copier';

  @override
  String get spCopied => 'Copié.';

  @override
  String get spInviteQr => 'QR code de l’invitation';

  @override
  String get spInviteOnce => 'Pour une seule personne, valable 7 jours.';

  @override
  String get spOpenInvitations => 'Invitations en cours';

  @override
  String spInvitationLine(String role, String kind, String date) {
    return '$role · $kind · jusqu’au $date';
  }

  @override
  String get spCancelInvitation => 'Annuler l’invitation';

  @override
  String get spRules => 'Règles';

  @override
  String get spRuleLeave => 'Quand quelqu’un part';

  @override
  String spRuleLeaveOption(String rule) {
    String _temp0 = intl.Intl.selectLogic(
      rule,
      {
        'disappear': 'L’espace disparaît',
        'disappearWithExport': 'Export possible avant',
        'keepReadOnly': 'Copie en lecture seule conservée',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String get spRuleExport => 'Qui peut exporter';

  @override
  String spRuleExportOption(String rule) {
    String _temp0 = intl.Intl.selectLogic(
      rule,
      {
        'ownerOnly': 'Seulement le propriétaire',
        'everyMember': 'Chaque membre',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String get spRuleInvite => 'Invitations par défaut';

  @override
  String spRulesChanged(String name) {
    return 'Le propriétaire a modifié les règles de $name.';
  }

  @override
  String get spGotIt => 'Compris';

  @override
  String get spExport => 'Exporter une copie';

  @override
  String get spExported => 'Enregistré.';

  @override
  String get spLeave => 'Quitter l’espace';

  @override
  String spLeaveConfirm(String name) {
    return 'Quitter $name ?';
  }

  @override
  String get spDelete => 'Supprimer l’espace pour tout le monde';

  @override
  String spDeleteConfirm(String name) {
    return 'Supprimer $name pour tout le monde ? Plus personne ne pourra l’ouvrir.';
  }

  @override
  String get spForget => 'Supprimer cette copie';

  @override
  String get spMoveTo => 'Déplacer vers un espace…';

  @override
  String get spMoveOut => 'Déplacer vers Personnel…';

  @override
  String get spPickSpace => 'Déplacer vers quel espace ?';

  @override
  String spMoveTitle(String name) {
    return 'Déplacer vers $name ?';
  }

  @override
  String spMoveBody(String name) {
    return 'Tous les membres de $name verront :';
  }

  @override
  String get spMoveOutBody =>
      'Cela quitte l’espace : pour les autres, c’est comme une suppression. Sont déplacés :';

  @override
  String get spMoveNotes => 'Ses notes';

  @override
  String get spMoveDates => 'Ses dates et répétitions';

  @override
  String spMoveMore(int n) {
    return 'et $n de plus';
  }

  @override
  String get spMoveStays => 'Les rappels et le suivi restent avec vous.';

  @override
  String get spMove => 'Déplacer';

  @override
  String get spMoved => 'Déplacé.';

  @override
  String spCannotMove(String reason) {
    return 'Ceci ne peut pas être déplacé : $reason';
  }

  @override
  String get spAssignedTo => 'Assigné à';

  @override
  String get spNobody => 'Personne';

  @override
  String get spAssignedToMe => 'Assigné à moi';

  @override
  String spChangedBy(String name, String time) {
    return 'Modifié par $name, $time';
  }

  @override
  String get spSpaceDetails => 'Détails';

  @override
  String get spNoSpaces =>
      'Les espaces ne sont pas disponibles dans cette version.';

  @override
  String get spSyncNow => 'Synchroniser maintenant';

  @override
  String get navDocuments => 'Documents';

  @override
  String get docNew => 'Nouveau document';

  @override
  String get docNewSub => 'Nouveau sous-document';

  @override
  String get docTitleLabel => 'Titre';

  @override
  String get docUntitled => 'Sans titre';

  @override
  String get docSearchHint => 'Rechercher dans les documents et les tâches';

  @override
  String get docEmpty =>
      'Aucun document. Ajoutez-en un avec +, puis tapez [[ dedans pour en lier un autre.';

  @override
  String get docTrash => 'Corbeille';

  @override
  String get docTrashEmpty => 'La corbeille est vide.';

  @override
  String get docLoading => 'Chargement des documents';

  @override
  String get docCouldNotLoad => 'Impossible de charger les documents.';

  @override
  String docNoResults(String query) {
    return 'Aucun résultat pour « $query ».';
  }

  @override
  String get docResultsDocuments => 'Documents';

  @override
  String get docResultsTasks => 'Tâches';

  @override
  String get docMoveUnder => 'Placer sous…';

  @override
  String get docPickParent => 'Placer sous';

  @override
  String get docTopLevel => 'Au premier niveau';

  @override
  String get docHistory => 'Historique';

  @override
  String get docLinkItem => 'Lier à une tâche ou un objectif…';

  @override
  String get docSaved => 'Enregistré';

  @override
  String get docSaving => 'Enregistrement…';

  @override
  String get docUnsaved => 'Pas encore enregistré';

  @override
  String get docViewOnly => 'Lecture seule';

  @override
  String get docTitleEdit => 'Modifier le titre';

  @override
  String get docTitleDone => 'Terminer la modification du titre';

  @override
  String get docStopReading => 'Arrêter la lecture à voix haute';

  @override
  String get docLinksMenu => 'Rétroliens et éléments liés';

  @override
  String get docInTrash =>
      'Ce document est à la corbeille. Restaurez-le pour le modifier.';

  @override
  String get docUnreadable =>
      'Ce document ne peut pas être affiché : il a été écrit par une version plus récente de LifeFlow, ou il est endommagé. Son historique contient peut-être une version qui s’ouvre.';

  @override
  String get docGone => 'Ce document n’est plus là.';

  @override
  String get docBacklinks => 'Rétroliens';

  @override
  String get docNoBacklinks => 'Aucun lien de document ici.';

  @override
  String get docLinked => 'Liés';

  @override
  String get docNoLinked => 'Non lié à une tâche, un événement ou un objectif.';

  @override
  String docLinksSummary(int backlinks, int linked) {
    String _temp0 = intl.Intl.pluralLogic(
      backlinks,
      locale: localeName,
      other: '$backlinks rétroliens',
      one: '1 rétrolien',
      zero: 'Aucun rétrolien',
    );
    String _temp1 = intl.Intl.pluralLogic(
      linked,
      locale: localeName,
      other: '$linked liés',
      one: '1 lié',
      zero: 'aucun lié',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get docUnlink => 'Délier';

  @override
  String docRevision(int version) {
    return 'Version $version';
  }

  @override
  String get docReasonSave => 'Enregistrée';

  @override
  String get docReasonConflict =>
      'Conservée après une modification sur deux appareils';

  @override
  String get docReasonRestore => 'Version antérieure restaurée';

  @override
  String docRevisionMeta(String reason, String when, String who) {
    return '$reason · $when · $who';
  }

  @override
  String get docByYou => 'vous';

  @override
  String docOnDevice(String who, String device) {
    return '$who, sur $device';
  }

  @override
  String get docRestoreVersion => 'Restaurer cette version';

  @override
  String get docRestored => 'Restaurée en tant que nouvelle version.';

  @override
  String get docVersionUnreadable => 'Cette version ne peut pas être affichée.';

  @override
  String get docLinkPickerTitle => 'Lier à un document';

  @override
  String get docLinkPickerHint => 'Rechercher un document';

  @override
  String docCreateNamed(String title) {
    return 'Créer « $title »';
  }

  @override
  String docLinkInTrash(String title) {
    return '« $title » est à la corbeille. Restaurez-le pour l’ouvrir.';
  }

  @override
  String get docLinkMissing =>
      'Ce lien pointe vers un document qui n’existe pas ici.';

  @override
  String docLinkCopied(String url) {
    return 'Adresse copiée : $url';
  }

  @override
  String get docAttach => 'Joindre un fichier';

  @override
  String docFileTooLarge(String size) {
    return 'Ce fichier dépasse $size.';
  }

  @override
  String get docFileNotKept => 'Le fichier n’a pas pu être conservé.';

  @override
  String docFileElsewhere(String name, String size) {
    return 'Sur un autre appareil · $name · $size';
  }

  @override
  String docFileUnreadable(String name) {
    return 'Illisible · $name';
  }

  @override
  String docFileHere(String name, String size) {
    return '$name · $size';
  }

  @override
  String get docFileSaveCopy => 'Enregistrer une copie';

  @override
  String docFileSaved(String name) {
    return 'Copie de $name enregistrée.';
  }

  @override
  String docTrashed(String title) {
    return '« $title » et ses sous-documents sont à la corbeille.';
  }

  @override
  String get docItemDocuments => 'Documents';

  @override
  String get docPickItemTitle => 'Lier à une tâche ou un objectif';

  @override
  String get docPickItemHint => 'Rechercher une tâche';

  @override
  String get docGoalsHeader => 'Objectifs';

  @override
  String docItemType(String type) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'task': 'Tâche',
        'event': 'Événement',
        'goal': 'Objectif',
        'other': 'Élément',
      },
    );
    return '$_temp0';
  }

  @override
  String get docItemMissing => 'N’existe plus';

  @override
  String get docItemTrashed => 'À la corbeille';

  @override
  String get docItemDone => 'Terminé';

  @override
  String get docItemCancelled => 'Annulé';

  @override
  String get docPlaceholder => 'Écrivez ici. Tapez [[ pour lier un document.';

  @override
  String get docToolParagraph => 'Texte';

  @override
  String get docToolHeading1 => 'Titre 1';

  @override
  String get docToolHeading2 => 'Titre 2';

  @override
  String get docToolHeading3 => 'Titre 3';

  @override
  String get docToolBullet => 'Liste à puces';

  @override
  String get docToolNumbered => 'Liste numérotée';

  @override
  String get docToolTodo => 'À faire';

  @override
  String get docToolQuote => 'Citation';

  @override
  String get docToolCode => 'Bloc de code';

  @override
  String get docToolBold => 'Gras';

  @override
  String get docToolItalic => 'Italique';

  @override
  String get docToolUnderline => 'Souligné';

  @override
  String get docToolStrike => 'Barré';

  @override
  String get docToolInlineCode => 'Code';

  @override
  String get docToolLink => 'Lien vers un document';

  @override
  String get docToolIndent => 'Augmenter le retrait';

  @override
  String get docToolOutdent => 'Diminuer le retrait';

  @override
  String get docToolUndo => 'Annuler';

  @override
  String get docToolRedo => 'Rétablir';

  @override
  String get docChangedElsewhere =>
      'Ce document a aussi été modifié sur un autre appareil pendant que vous écriviez. Les deux versions sont dans son historique.';

  @override
  String get docOpenAgain => 'Rouvrir';

  @override
  String pdfOpen(String name) {
    return 'Ouvrir $name';
  }

  @override
  String get pdfFind => 'Rechercher dans le PDF';

  @override
  String get pdfFindHint => 'Rechercher';

  @override
  String pdfMatchOf(int index, int count) {
    return '$index sur $count';
  }

  @override
  String get pdfNoMatches => 'Aucune correspondance';

  @override
  String pdfMatchCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count correspondances',
      one: '1 correspondance',
    );
    return '$_temp0';
  }

  @override
  String get pdfFinding => 'Recherche…';

  @override
  String get pdfPreviousMatch => 'Correspondance précédente';

  @override
  String get pdfNextMatch => 'Correspondance suivante';

  @override
  String get pdfCloseFind => 'Fermer la recherche';

  @override
  String get pdfZoomIn => 'Zoom avant';

  @override
  String get pdfZoomOut => 'Zoom arrière';

  @override
  String get pdfPreviousPage => 'Page précédente';

  @override
  String get pdfNextPage => 'Page suivante';

  @override
  String pdfPageOf(int page, int count) {
    return 'Page $page sur $count';
  }

  @override
  String get pdfCopy => 'Copier le texte sélectionné';

  @override
  String get pdfCopied => 'Texte sélectionné copié.';

  @override
  String get pdfCopyNotAllowed =>
      'Ce PDF n’autorise pas la copie de son texte.';

  @override
  String get pdfPasswordTitle => 'Mot de passe';

  @override
  String pdfPasswordPrompt(String name) {
    return '« $name » est protégé par un mot de passe.';
  }

  @override
  String get pdfPasswordWrong => 'Mot de passe incorrect. Réessayez.';

  @override
  String get pdfPasswordOpen => 'Ouvrir';

  @override
  String get pdfNeedsPassword => 'Ce PDF ne s’ouvre qu’avec son mot de passe.';

  @override
  String get pdfCannotOpen =>
      'Impossible d’ouvrir ce PDF. Il est peut-être endommagé.';

  @override
  String get pdfTryAgain => 'Réessayer';

  @override
  String get docResultsFiles => 'Dans les fichiers PDF';

  @override
  String docFileHitTitle(String name, int page) {
    return '$name, page $page';
  }

  @override
  String docFileHitIn(String title) {
    return 'Dans « $title »';
  }

  @override
  String get docReadAloud => 'Lire à voix haute';

  @override
  String get ttsPlay => 'Lire';

  @override
  String get ttsPause => 'Pause';

  @override
  String get ttsClose => 'Arrêter la lecture';

  @override
  String get ttsPrevious => 'Phrase précédente';

  @override
  String get ttsNext => 'Phrase suivante';

  @override
  String ttsSentenceOf(int n, int count) {
    return 'Phrase $n sur $count';
  }

  @override
  String get ttsSpeed => 'Vitesse';

  @override
  String ttsSpeedValue(String speed) {
    return '$speed×';
  }

  @override
  String get ttsVoice => 'Voix';

  @override
  String ttsVoiceItem(String name, String locale) {
    return '$name ($locale)';
  }

  @override
  String ttsLanguage(String language) {
    String _temp0 = intl.Intl.selectLogic(
      language,
      {
        'vi': 'le vietnamien',
        'en': 'l’anglais',
        'other': 'cette langue',
      },
    );
    return '$_temp0';
  }

  @override
  String ttsNoVoiceFor(String language) {
    return 'Cet appareil n’a pas de voix pour $language. Vous pouvez choisir une autre voix.';
  }

  @override
  String get ttsAddVoiceWindows =>
      'Pour en ajouter : Paramètres Windows → Heure et langue → Voix → Ajouter des voix.';

  @override
  String get ttsAddVoiceAndroid =>
      'Pour en ajouter : Paramètres Android → Sortie de synthèse vocale, puis installez les données vocales du moteur de synthèse (par exemple Services vocaux Google).';

  @override
  String get ttsNoVoices =>
      'Cet appareil n’a aucune voix pour la lecture à voix haute.';

  @override
  String get ttsNothingToRead => 'Ce document ne contient aucun texte à lire.';

  @override
  String get ttsCouldNotRead =>
      'La voix s’est arrêtée : elle n’a pas pu lire cette phrase.';

  @override
  String get ttsLoading => 'Recherche des voix…';

  @override
  String get aiAssistant => 'Assistant';

  @override
  String get aiPlanMyDay => 'Planifier ma journée';

  @override
  String get aiFixConflicts => 'Résoudre les conflits';

  @override
  String get aiPlanThisDay => 'Planifier cette journée avec l’assistant';

  @override
  String get aiAskAssistant => 'Demander à l’assistant';

  @override
  String aiDayLabel(String date) {
    return 'Jour : $date';
  }

  @override
  String get aiChangeDay => 'Changer de jour';

  @override
  String get aiYourNote => 'Un ajout ? (facultatif)';

  @override
  String get aiWorking => 'L’assistant travaille…';

  @override
  String get aiStop => 'Arrêter';

  @override
  String get aiApprove => 'Approuver';

  @override
  String get aiApproveAll => 'Tout approuver';

  @override
  String get aiDismiss => 'Ignorer';

  @override
  String get aiRegenerate => 'Régénérer';

  @override
  String get aiStatusProposed => 'Proposé';

  @override
  String get aiStatusApplied => 'Appliqué';

  @override
  String get aiStatusStale => 'Obsolète : des modifications ont eu lieu depuis';

  @override
  String get aiStatusFailed => 'Impossible à appliquer';

  @override
  String get aiStatusDismissed => 'Ignoré';

  @override
  String get aiNothingChangesUntil =>
      'Rien ne change tant que vous n’approuvez pas.';

  @override
  String get aiNothingToPlan =>
      'Aucune tâche ouverte sans horaire à planifier ce jour-là.';

  @override
  String get aiNoConflicts => 'Aucun conflit ce jour-là.';

  @override
  String get aiNothingPlaced => 'L’assistant n’a rien placé.';

  @override
  String get aiDeclinedNoEngine =>
      'Configurez d’abord un modèle : Paramètres → Assistant.';

  @override
  String get aiDeclinedPrivacy =>
      'Aucun modèle autorisé par vous ne peut recevoir ces données, donc rien n’a été envoyé.';

  @override
  String get aiDeclinedSpace =>
      'L’assistant ne travaille que dans votre espace personnel.';

  @override
  String get aiFailNotReady =>
      'Le modèle n’est pas prêt. Vérifiez Paramètres → Assistant.';

  @override
  String get aiFailUnauthorized => 'Le fournisseur a refusé la clé.';

  @override
  String get aiFailRateLimited =>
      'Le fournisseur demande d’attendre un moment. Réessayez plus tard.';

  @override
  String get aiFailNetwork => 'Aucune connexion au fournisseur.';

  @override
  String get aiFailCap =>
      'Cela dépasserait votre limite mensuelle de jetons, donc rien n’a été envoyé.';

  @override
  String get aiFailRefused => 'Le modèle a refusé de répondre.';

  @override
  String get aiFailMalformed =>
      'La réponse du modèle n’a pas pu être lue. Réessayez.';

  @override
  String get aiFailStopped => 'Arrêté.';

  @override
  String aiFailOther(String reason) {
    return 'Une erreur s’est produite : $reason';
  }

  @override
  String aiUnplaced(String names) {
    return 'Pas de place ce jour-là pour : $names';
  }

  @override
  String aiViaDevice(String model) {
    return 'Sur cet appareil · $model';
  }

  @override
  String aiViaCloud(String model) {
    return 'Cloud · $model';
  }

  @override
  String get aiConsentTitle => 'Envoyer au modèle cloud ?';

  @override
  String get aiConsentBody =>
      'Ces éléments sont privés. Ils ne sont envoyés au modèle cloud que si vous êtes d’accord, pour cette demande uniquement.';

  @override
  String get aiConsentWaiting => 'En attente de votre accord';

  @override
  String get aiConsentLeftOut => 'Jamais envoyé (non autorisé)';

  @override
  String get aiConsentSend => 'Envoyer';

  @override
  String get aiConsentWithout => 'Envoyer sans ceux-ci';

  @override
  String get aiClassPublic => 'Public';

  @override
  String get aiClassPersonal => 'Personnel';

  @override
  String get aiClassConfidential => 'Privé';

  @override
  String get aiClassRestricted => 'Santé ou secret';

  @override
  String get aiHistory => 'Historique';

  @override
  String get aiNoHistory => 'Aucune conversation.';

  @override
  String get navArchive => 'Archives';

  @override
  String get navTrash => 'Corbeille';

  @override
  String get shelfArchive => 'Archiver';

  @override
  String get shelfInside => 'Voir le contenu';

  @override
  String get shelfUnarchive => 'Désarchiver';

  @override
  String shelfArchived(String title) {
    return '« $title » archivé';
  }

  @override
  String shelfUnarchived(String title) {
    return '« $title » est de retour';
  }

  @override
  String get shelfArchiveEmpty =>
      'Rien n’est archivé. Archivez ce qui est terminé : c’est rangé, pas supprimé.';

  @override
  String get shelfTrashEmpty => 'La corbeille est vide.';

  @override
  String get shelfAll => 'Tout';

  @override
  String get shelfTasks => 'Tâches';

  @override
  String get shelfLists => 'Listes';

  @override
  String get shelfEvents => 'Événements';

  @override
  String get shelfDocuments => 'Documents';

  @override
  String shelfContents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'et $count autres',
      one: 'et 1 autre',
    );
    return '$_temp0';
  }

  @override
  String shelfIn(String place) {
    return 'dans $place';
  }

  @override
  String shelfWhenArchived(String date) {
    return 'Archivé $date';
  }

  @override
  String shelfWhenTrashed(String date) {
    return 'Mis à la corbeille $date';
  }

  @override
  String get shelfMoveToTrash => 'Mettre à la corbeille';

  @override
  String get shelfRestore => 'Restaurer';

  @override
  String shelfRestored(String title) {
    return '« $title » restauré';
  }

  @override
  String get shelfDeleteForever => 'Supprimer définitivement';

  @override
  String get shelfDeleteTitle => 'Supprimer définitivement ?';

  @override
  String shelfDeleteBody(String title) {
    return '« $title » et ce qui y était associé seront supprimés définitivement, sur cet appareil et sur vos autres appareils. Cette action est irréversible.';
  }

  @override
  String get shelfDeletedForever => 'Supprimé définitivement';

  @override
  String get shelfEmptyTrash => 'Vider la corbeille';

  @override
  String shelfEmptyTrashBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments',
      one: '1 élément',
    );
    return '$_temp0 à la corbeille seront supprimés définitivement, sur cet appareil et sur vos autres appareils. Cette action est irréversible.';
  }

  @override
  String shelfTrashEmptied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments supprimés définitivement',
      one: '1 élément supprimé définitivement',
    );
    return '$_temp0';
  }

  @override
  String get shelfKeepFor => 'Conserver les éléments à la corbeille pendant';

  @override
  String get shelfKeepHelp =>
      'Passé ce délai, ils sont supprimés définitivement.';

  @override
  String shelfDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours',
      one: '1 jour',
    );
    return '$_temp0';
  }

  @override
  String get shelfNever => 'Jusqu’à ce que je vide la corbeille';

  @override
  String get shelfShowScheduled =>
      'Afficher les éléments archivés dans le calendrier et la chronologie';

  @override
  String get shelfShowScheduledHelp =>
      'Les tâches et événements archivés qui sont planifiés y gardent leur place. Désactivé : ils sont masqués.';

  @override
  String get navAssistant => 'Assistant';

  @override
  String get aiChatHint =>
      'Posez une question sur vos plans et documents, ou demandez une modification';

  @override
  String get aiChatSend => 'Envoyer';

  @override
  String get aiNewChat => 'Nouvelle discussion';

  @override
  String get aiChatIntro =>
      'Posez des questions sur vos tâches, événements et documents de tous vos espaces. L’assistant peut aussi proposer des modifications aux tâches de votre espace personnel. Rien ne change tant que vous n’approuvez pas.';

  @override
  String get aiNotAvailable =>
      'L’assistant n’est pas disponible dans cette version de l’application.';

  @override
  String get aiSettingsMenu => 'Paramètres de l’assistant';

  @override
  String get aiYou => 'Vous';

  @override
  String get aiDeleteSession => 'Supprimer la conversation';

  @override
  String get aiSessionDeleted => 'Conversation mise à la corbeille';

  @override
  String get aiAskTitle => 'Poser une question sur ce document';

  @override
  String get aiAskHint => 'Votre question';

  @override
  String get aiAsk => 'Demander';

  @override
  String get aiSettingsHint =>
      'Modèles sur cet appareil, modèle cloud, horaires d’un planning';

  @override
  String get aiLocalModels => 'Modèles sur cet appareil';

  @override
  String get aiRecommended => 'Recommandé';

  @override
  String get aiSlowHere => 'Lent sur cet appareil : déconseillé';

  @override
  String aiModelFacts(String size, String license, String memory) {
    return '$size · $license · environ $memory Go de mémoire';
  }

  @override
  String get aiDownload => 'Télécharger';

  @override
  String aiDownloading(int percent) {
    return 'Téléchargement… $percent %';
  }

  @override
  String get aiUse => 'Utiliser';

  @override
  String get aiInUse => 'Utilisé';

  @override
  String get aiDelete => 'Supprimer';

  @override
  String get aiOwnFile => 'Votre propre fichier';

  @override
  String get aiUseModelFile => 'Utiliser un fichier de modèle (GGUF)';

  @override
  String get aiModelFilePath => 'Chemin du fichier GGUF';

  @override
  String get aiSlowWarningTitle =>
      'Les modèles locaux sont lents sur téléphone';

  @override
  String get aiSlowWarningBody =>
      'Sur un téléphone, même le plus petit modèle met environ 2 minutes à se charger et jusqu’à plusieurs minutes par réponse. Un modèle cloud avec votre propre clé fonctionne mieux ici. Télécharger quand même ?';

  @override
  String get aiDownloadAnyway => 'Télécharger quand même';

  @override
  String aiDownloadBody(String size) {
    return 'Ce téléchargement fait $size. Utilisez le Wi-Fi si possible.';
  }

  @override
  String get aiPreferred => 'Essayer en premier';

  @override
  String get aiEngineDevice => 'Le modèle sur cet appareil';

  @override
  String get aiEngineCloud => 'Le modèle cloud';

  @override
  String get aiCloud => 'Modèle cloud';

  @override
  String get aiCloudOn => 'Utiliser un modèle cloud';

  @override
  String get aiCloudOnHint =>
      'Désactivé par défaut. Les éléments privés ne sont envoyés qu’avec votre accord ; les données de santé, jamais.';

  @override
  String get aiProvider => 'Fournisseur';

  @override
  String get aiAddress => 'Adresse (https://…)';

  @override
  String get aiKey => 'Clé API';

  @override
  String get aiKeySaved => 'Une clé est enregistrée pour ce fournisseur';

  @override
  String get aiNoKey => 'Aucune clé enregistrée pour ce fournisseur';

  @override
  String get aiSaveKey => 'Enregistrer la clé';

  @override
  String get aiForgetKey => 'Oublier la clé';

  @override
  String get aiModel => 'Modèle';

  @override
  String get aiLoadModels => 'Charger les modèles';

  @override
  String get aiCap => 'Limite mensuelle de jetons (vide : aucune)';

  @override
  String aiUsed(int count) {
    return '$count jetons utilisés ce mois-ci';
  }

  @override
  String get aiHours => 'Horaires d’un planning de journée';

  @override
  String get aiFrom => 'De';

  @override
  String get aiTo => 'À';

  @override
  String get aiLanguage => 'Langue des plannings';

  @override
  String get aiLangVi => 'Tiếng Việt';

  @override
  String get aiLangEn => 'English';

  @override
  String get aiSaved => 'Enregistré';

  @override
  String aiModelsFailed(String reason) {
    return 'Impossible de charger les modèles : $reason';
  }

  @override
  String aiDownloadFailed(String reason) {
    return 'Échec du téléchargement : $reason';
  }

  @override
  String get aiNotGguf => 'Ce n’est pas un fichier de modèle GGUF.';

  @override
  String get extraOtherTimes => 'Autres horaires';

  @override
  String get extraNone => 'Aucun autre horaire';

  @override
  String get extraAdd => 'Ajouter un autre horaire…';

  @override
  String extraAddTitle(String title) {
    return 'Autre horaire pour $title';
  }

  @override
  String extraChangeTitle(String title) {
    return 'Modifier cet horaire de $title';
  }

  @override
  String get extraChange => 'Modifier cet horaire…';

  @override
  String get extraEditRepeat => 'Modifier cette répétition…';

  @override
  String get extraRemove => 'Supprimer cet horaire';

  @override
  String get extraRemoveAll => 'Supprimer tous ces horaires';

  @override
  String extraRemoveTooltip(String what) {
    return 'Supprimer $what';
  }

  @override
  String get extraAnother => 'Autre horaire';

  @override
  String get extraMove => 'Déplacer cet horaire…';

  @override
  String get extraUndoChange => 'Annuler la modification de cet horaire';

  @override
  String aiTerms(String provider) {
    return 'Comment $provider utilise vos données (ses conditions)';
  }

  @override
  String get aiTermsCopied => 'Lien copié : ouvrez-le dans votre navigateur';

  @override
  String get calScheduleEvent => 'Planifier un événement ici…';

  @override
  String get calPickEvent => 'Quel événement planifier ?';

  @override
  String get calFilterTitle => 'Filtrer par titre';

  @override
  String get calNoTasks => 'Aucune tâche pour l’instant.';

  @override
  String get calNoEvents =>
      'Aucun événement à planifier. Un événement annulé doit d’abord être rétabli.';

  @override
  String get calNoMatch => 'Aucun résultat.';

  @override
  String spSpaceNow(String name) {
    return 'Espace : $name';
  }

  @override
  String get spCollapse => 'Masquer les espaces';

  @override
  String get docToolColor => 'Couleur du texte';

  @override
  String get docToolHighlight => 'Surlignage';

  @override
  String get docColorNone => 'Aucune couleur';

  @override
  String get docHighlightNone => 'Aucun surlignage';

  @override
  String get colRed => 'Rouge';

  @override
  String get colOrange => 'Orange';

  @override
  String get colGreen => 'Vert';

  @override
  String get colBlue => 'Bleu';

  @override
  String get colPurple => 'Violet';

  @override
  String get colGrey => 'Gris';

  @override
  String get colYellow => 'Jaune';

  @override
  String get colPink => 'Rose';

  @override
  String get docKeepReading => 'Continuer la lecture';

  @override
  String get docAdd => 'Ajouter';

  @override
  String get language => 'Langue';

  @override
  String get languageSystem => 'Langue du système';

  @override
  String get languageSystemHint =>
      'Utilise la langue de cet appareil si LifeFlow la propose, sinon l’anglais.';

  @override
  String get languageChoose => 'Choisir une langue';

  @override
  String get languageNote =>
      'Certaines parties de l’application ne sont pas encore traduites et restent en anglais.';

  @override
  String get docViewAs => 'Afficher en';

  @override
  String get docViewList => 'Liste';

  @override
  String get docViewGrid => 'Grille';

  @override
  String docSubCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sous-documents',
      one: '1 sous-document',
    );
    return '$_temp0';
  }

  @override
  String get docGridUp => 'Niveau supérieur';

  @override
  String get docGridFolderEmpty => 'Il n’y a aucun sous-document ici.';

  @override
  String docCardLabel(String title, String date) {
    return '$title, $date';
  }

  @override
  String get docAddPdf => 'Ajouter un PDF';

  @override
  String get docAddPdfHint => 'Un document contenant le fichier';

  @override
  String docNotPdf(String name) {
    return '$name n’est pas un fichier PDF.';
  }

  @override
  String get docPdfNotAttached =>
      'Le document a été créé, mais le PDF n’a pas pu y être ajouté.';

  @override
  String get docOpenLinked => 'Ouvrir';

  @override
  String get docPreviewEmpty => 'Ce document est vide.';

  @override
  String get docPreviewMore => 'Le document se poursuit.';

  @override
  String get docPreviewOpenHint =>
      'Ouvrez-le pour tout lire, ou continuez la lecture ici.';

  @override
  String get spExpand => 'Afficher les espaces';

  @override
  String get calDoneReopens => 'Terminé · le planifier le rouvre';

  @override
  String get calCancelledEvent => 'Annulé · rétablissez-le d’abord';
}
