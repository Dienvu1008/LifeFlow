// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get profiles => 'Profiles';

  @override
  String get couldNotLoadProfiles => 'Could not load profiles.';

  @override
  String get profilesOnThisDevice => 'Profiles on this device';

  @override
  String get active => 'Active';

  @override
  String get signInToOpen => 'Sign in to open';

  @override
  String get switchLabel => 'Switch';

  @override
  String deleteValue(Object value) {
    return 'Delete \"$value\"?';
  }

  @override
  String get cancel => 'Cancel';

  @override
  String get deleteProfile => 'Delete profile';

  @override
  String get loadingProfiles => 'Loading profiles';

  @override
  String deleteValue2(Object value) {
    return 'Delete $value';
  }

  @override
  String get appearance => 'Appearance';

  @override
  String get system => 'System';

  @override
  String get light => 'Light';

  @override
  String get dark => 'Dark';

  @override
  String get settings => 'Settings';

  @override
  String get tasks => 'Tasks';

  @override
  String get movingATaskWithSubtasksTo =>
      'Moving a task with subtasks to the trash';

  @override
  String get keptSubtasksMoveUpOneLevel => 'Kept subtasks move up one level.';

  @override
  String get thisSettingCouldNotBeLoaded => 'This setting could not be loaded.';

  @override
  String get askEveryTime => 'Ask every time';

  @override
  String get moveTheSubtasksToTheTrash => 'Move the subtasks to the trash too';

  @override
  String get keepTheSubtasks => 'Keep the subtasks';

  @override
  String get about => 'About';

  @override
  String get openSourceLicenses => 'Open-source licenses';

  @override
  String get theLicensesOfTheSoftwareLifeflow =>
      'The licenses of the software LifeFlow is built with.';

  @override
  String get calendar => 'Calendar';

  @override
  String get theseSettingsCouldNotBeLoaded =>
      'These settings could not be loaded.';

  @override
  String get weekStartsOn => 'Week starts on';

  @override
  String get monday => 'Monday';

  @override
  String get sunday => 'Sunday';

  @override
  String get newMonthlyRepeatsInAMonth =>
      'New monthly repeats in a month without that day';

  @override
  String get forExampleThe31stInApril =>
      'For example the 31st in April. Existing repeats keep their choice.';

  @override
  String get skipThatMonth => 'Skip that month';

  @override
  String get useTheLastDayOfThe => 'Use the last day of the month';

  @override
  String get mostItemsInOneView => 'Most items in one view';

  @override
  String settingMaxOccurrences(Object maxOccurrences) {
    return '$maxOccurrences';
  }

  @override
  String get longestRangeInDays => 'Longest range in days';

  @override
  String settingMaxWindowDays(Object maxWindowDays) {
    return '$maxWindowDays';
  }

  @override
  String get reminders => 'Reminders';

  @override
  String get theReminderStatusCouldNotBe =>
      'The reminder status could not be read.';

  @override
  String get thisDeviceDoesNotShowReminders =>
      'This device does not show reminders.';

  @override
  String get notificationsAreOffForLifeflow =>
      'Notifications are off for LifeFlow';

  @override
  String get turnLifeflowOnInYourSystem =>
      'Turn LifeFlow on in your system\'s notification settings to see reminders.';

  @override
  String get remindersWillNotShowUntilYou =>
      'Reminders will not show until you allow them.';

  @override
  String get allow => 'Allow';

  @override
  String get remindersAreOn => 'Reminders are on';

  @override
  String get remindersMayArriveAFewMinutes =>
      'Reminders may arrive a few minutes late';

  @override
  String get allowExactRemindersToGetThem =>
      'Allow exact reminders to get them at the minute.';

  @override
  String get save => 'Save';

  @override
  String fromMinToMax(Object min, Object max) {
    return 'From $min to $max';
  }

  @override
  String get account => 'Account';

  @override
  String get signOut => 'Sign out';

  @override
  String get signIn => 'Sign in';

  @override
  String get signInIsNotConfiguredIn =>
      'Sign-in is not configured in this build.';

  @override
  String get signOut2 => 'Sign out?';

  @override
  String get moveYourDataToThisAccount => 'Move your data to this account?';

  @override
  String get newSpace => 'New space';

  @override
  String get moveMyData => 'Move my data';

  @override
  String get orUseEmail => 'or use email';

  @override
  String get signingIn => 'Signing in';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get yourData => 'Your data';

  @override
  String get exportThisProfile => 'Export this profile';

  @override
  String get restoreFromAFile => 'Restore from a file';

  @override
  String get undoLastRestore => 'Undo last restore';

  @override
  String get exportThisProfile2 => 'Export this profile?';

  @override
  String get exportLabel => 'Export';

  @override
  String get thisFileDiffersFromThisProfile =>
      'This file differs from this profile';

  @override
  String restoreOnlyInFile(Object onlyInFile) {
    return 'Only in the file: $onlyInFile';
  }

  @override
  String restoreOnlyOnDevice(Object onlyOnDevice) {
    return 'Only on this device: $onlyOnDevice';
  }

  @override
  String get overwriteEverything => 'Overwrite everything';

  @override
  String get merge => 'Merge';

  @override
  String get useTheNewerVersion => 'Use the newer version';

  @override
  String get addWhatIsOnlyInThe => 'Add what is only in the file';

  @override
  String get someSubtasksWouldNotFit => 'Some subtasks would not fit';

  @override
  String get keepThisDeviceSParents => 'Keep this device\'s parents';

  @override
  String get ok => 'OK';

  @override
  String get aFocusSessionIsRunning => 'A focus session is running';

  @override
  String get endItFirstOnlyOneSession =>
      'End it first: only one session can run at a time.';

  @override
  String get openIt => 'Open it';

  @override
  String get endTheSession => 'End the session?';

  @override
  String get keepGoing => 'Keep going';

  @override
  String get pomodoro => 'Pomodoro';

  @override
  String get stopwatch => 'Stopwatch';

  @override
  String get countsUpUntilYouEndIt => 'Counts up until you end it.';

  @override
  String get start => 'Start';

  @override
  String get focus => 'Focus';

  @override
  String get timeIsUp => 'Time is up';

  @override
  String get paused => 'Paused';

  @override
  String focusedValue(Object value) {
    return 'Focused $value';
  }

  @override
  String get end => 'End';

  @override
  String get cancelTheSession => 'Cancel the session?';

  @override
  String get nothingIsRecorded => 'Nothing is recorded.';

  @override
  String get keepIt => 'Keep it';

  @override
  String get cancelIt => 'Cancel it';

  @override
  String get cancelSession => 'Cancel session';

  @override
  String get yourStopwatchIsStillRunning => 'Your stopwatch is still running';

  @override
  String get endNow => 'End now';

  @override
  String get resume => 'Resume';

  @override
  String get yourPomodoroEndedWhileLifeflowWas =>
      'Your pomodoro ended while LifeFlow was closed';

  @override
  String get discard => 'Discard';

  @override
  String get countUntilNow => 'Count until now';

  @override
  String get countUntilItEnded => 'Count until it ended';

  @override
  String get aFocusSessionCouldNotBe =>
      'A focus session could not be recovered';

  @override
  String get minutes => 'Minutes';

  @override
  String get close => 'Close';

  @override
  String get endFocus => 'End focus';

  @override
  String get changeAClosedPeriod => 'Change a closed period?';

  @override
  String get changeIt => 'Change it';

  @override
  String habitPageTitle(Object taskTitle) {
    return 'Habit and target: $taskTitle';
  }

  @override
  String get couldNotLoadThisTask => 'Could not load this task.';

  @override
  String get thisTaskNoLongerExists => 'This task no longer exists.';

  @override
  String get trackAsAHabit => 'Track as a habit';

  @override
  String get eachPeriodIsSavedAsDone =>
      'Each period is saved as done or missed (or achieved, with a target).';

  @override
  String get habitsUsuallyRepeat => 'Habits usually repeat';

  @override
  String get withoutARepeatThisHabitHas =>
      'Without a repeat, this habit has one period.';

  @override
  String get everyDay => 'Every day';

  @override
  String get addATargetToMeasureProgress => 'Add a target to measure progress.';

  @override
  String get iTickIt => 'I tick it';

  @override
  String get fromMeasurements => 'From measurements';

  @override
  String get add => 'Add';

  @override
  String get noRunningPeriod => 'No running period';

  @override
  String get addAPastValue => 'Add a past value';

  @override
  String get noEndedPeriodsYet => 'No ended periods yet.';

  @override
  String get noMeasurementsYet => 'No measurements yet.';

  @override
  String get correct => 'Correct…';

  @override
  String get withdraw => 'Withdraw';

  @override
  String get theDayItCountsFor => 'The day it counts for';

  @override
  String get target => 'Target';

  @override
  String get loading => 'Loading';

  @override
  String get removeTarget => 'Remove target';

  @override
  String get currentStreak => 'Current streak';

  @override
  String get last30Days => 'Last 30 days';

  @override
  String get allTime => 'All time';

  @override
  String labelValue(Object label, Object value) {
    return '$label: $value';
  }

  @override
  String measurementActions(Object value, Object value2) {
    return 'Actions for the value $value of $value2';
  }

  @override
  String get correctTheValue => 'Correct the value';

  @override
  String get value2 => 'Value';

  @override
  String get noteOptional => 'Note (optional)';

  @override
  String get typeLabel => 'Type';

  @override
  String get unit => 'Unit';

  @override
  String get eachPeriodCountsThe => 'Each period counts the';

  @override
  String get goals => 'Goals';

  @override
  String get archived => 'Archived';

  @override
  String get trash => 'Trash';

  @override
  String get couldNotLoadTheGoals => 'Could not load the goals.';

  @override
  String get restore => 'Restore';

  @override
  String get edit => 'Edit…';

  @override
  String get markAsDone => 'Mark as done';

  @override
  String get markAsActive => 'Mark as active';

  @override
  String get archive => 'Archive';

  @override
  String get unarchive => 'Unarchive';

  @override
  String get moveToTrash => 'Move to trash';

  @override
  String get thisGoalIsInTheTrash =>
      'This goal is in the trash or no longer exists.';

  @override
  String get archivedUnarchiveItToChangeIt =>
      'Archived: unarchive it to change it.';

  @override
  String get withMilestonesProgressCountsTheMilestones =>
      'With milestones, progress counts the milestones you have ticked.';

  @override
  String get noMilestonesWithoutThemProgressComes =>
      'No milestones. Without them, progress comes from the linked tasks and habits.';

  @override
  String dueValue(Object value) {
    return 'Due $value';
  }

  @override
  String get remove => 'Remove';

  @override
  String get addMilestone => 'Add milestone';

  @override
  String get nothingLinkedYet => 'Nothing linked yet.';

  @override
  String get linkATaskOrHabit => 'Link a task or habit';

  @override
  String get linkAnEvent => 'Link an event';

  @override
  String goalsForTitle(Object title) {
    return 'Goals for $title';
  }

  @override
  String get noGoalsYetAddOneIn => 'No goals yet. Add one in the Goals tab.';

  @override
  String twoPartsDot(Object value, Object value2) {
    return '$value · $value2';
  }

  @override
  String get goal => 'Goal';

  @override
  String get project => 'Project';

  @override
  String get newGoalOrProject => 'New goal or project';

  @override
  String get loadingGoals => 'Loading goals';

  @override
  String progressValue(Object value) {
    return 'Progress: $value';
  }

  @override
  String actionsForTitle(Object title) {
    return 'Actions for $title';
  }

  @override
  String actionsForTheMilestoneTitle(Object title) {
    return 'Actions for the milestone $title';
  }

  @override
  String clearLabel(Object label) {
    return 'Clear $label';
  }

  @override
  String get title => 'Title';

  @override
  String get descriptionOptional => 'Description (optional)';

  @override
  String get targetDate => 'Target date';

  @override
  String get due => 'Due';

  @override
  String goalTrashedKeepsItems(Object title) {
    return '\"$title\" moved to the trash. Its tasks and events are kept.';
  }

  @override
  String eventSavedRemindersFailed(Object value) {
    return 'Event saved; its reminders were not: $value';
  }

  @override
  String get eventMovedToTheTrash => 'Event moved to the trash.';

  @override
  String get allDayAllDayEventsNever =>
      'All day. All-day events never count as overlapping.';

  @override
  String get noCalendar => 'No calendar';

  @override
  String get undo => 'Undo';

  @override
  String get locationOptional => 'Location (optional)';

  @override
  String schedulePageTitle(Object taskTitle) {
    return 'Schedule: $taskTitle';
  }

  @override
  String get removeSchedule => 'Remove schedule';

  @override
  String get calendars => 'Calendars';

  @override
  String get couldNotLoadTheCalendars => 'Could not load the calendars.';

  @override
  String get noCalendarsYetEventsCanAlso =>
      'No calendars yet. Events can also be without a calendar.';

  @override
  String moveNameToTheTrash(Object name) {
    return 'Move \"$name\" to the trash?';
  }

  @override
  String get itsEventsStayWithoutACalendar =>
      'Its events stay, without a calendar.';

  @override
  String get newCalendar => 'New calendar';

  @override
  String editName(Object name) {
    return 'Edit $name';
  }

  @override
  String get editCalendar => 'Edit calendar';

  @override
  String moveNameToTheTrash2(Object name) {
    return 'Move $name to the trash';
  }

  @override
  String get name => 'Name';

  @override
  String get timeZone => 'Time zone';

  @override
  String get repeat => 'Repeat';

  @override
  String get every => 'Every';

  @override
  String get withNoDayChosenItRepeats =>
      'With no day chosen it repeats on the start\'s weekday.';

  @override
  String get lastDate => 'Last date';

  @override
  String get thisDevice => 'This device';

  @override
  String get custom => 'Custom…';

  @override
  String get atADateAndTime => 'At a date and time…';

  @override
  String get addReminder => 'Add reminder';

  @override
  String get setADateToBeReminded => 'Set a date to be reminded before it.';

  @override
  String get remindBefore => 'Remind before';

  @override
  String labelTime(Object label) {
    return '$label time';
  }

  @override
  String removeLabelTime(Object label) {
    return 'Remove $label time';
  }

  @override
  String removeLabel(Object label) {
    return 'Remove $label';
  }

  @override
  String get number => 'Number';

  @override
  String get times => 'Times';

  @override
  String get search => 'Search';

  @override
  String get remindAt => 'Remind at';

  @override
  String get openNavigationMenu => 'Open navigation menu';

  @override
  String storageWarningMessage(Object message) {
    return 'Storage warning. $message';
  }

  @override
  String restoreInBothDifferent(Object differing, Object newerInFile) {
    return 'In both, but different: $differing (newer in the file: $newerInFile)';
  }

  @override
  String get restoreOverwriteHint =>
      'This profile becomes exactly the file. Items only on this device move to the trash.';

  @override
  String get restoreMergeHint =>
      'Keep this device\'s data and take from the file what you choose below.';

  @override
  String get restoreNewerHint =>
      'For items in both, keep the one changed most recently.';

  @override
  String get restoreUndoHint =>
      'The current data is kept, so you can undo this restore afterwards.';

  @override
  String focusEndQuestion(Object duration) {
    return 'Focused for $duration. Saving it records the time you worked; it does not complete the task.';
  }

  @override
  String get timeIsUpLower => 'time is up';

  @override
  String focusBarLabel(Object what, Object time) {
    return 'Focus: $what, $time. Open';
  }

  @override
  String focusBarLabelPaused(Object what, Object time) {
    return 'Focus: $what, $time, paused. Open';
  }

  @override
  String focusBarText(Object time, Object what) {
    return '$time · $what';
  }

  @override
  String focusBarTextPaused(Object time, Object what) {
    return '$time · $what · paused';
  }

  @override
  String focusOverdueContent(Object title, Object minutes) {
    return '$title: $minutes minutes. How should it be saved?';
  }

  @override
  String focusUnrecoverableContent(Object reason) {
    return 'It is kept as it was stored, and nothing was recorded for it ($reason). You can start a new session.';
  }

  @override
  String get eventRepeatHint =>
      'Changes here apply to every time this event repeats. To change one time only, use its actions in the calendar.';

  @override
  String get closedPeriodContent =>
      'This period has ended and its result is saved. The change will be judged with the target it had, and the change is recorded.';

  @override
  String goalUnlink(Object item) {
    return 'Unlink $item';
  }

  @override
  String get goalUnlinkItem => 'item';

  @override
  String drawerProfileLabel(Object name) {
    return 'Profile: $name. Open profiles';
  }

  @override
  String drawerProfileLabelWithStatus(Object name, Object status) {
    return 'Profile: $name, $status. Open profiles';
  }

  @override
  String get ovEmpty => 'No tasks yet. Use the + button to add your first one.';

  @override
  String get ovLoading => 'Loading tasks';

  @override
  String get ovLoadError => 'Could not load tasks.';

  @override
  String get ovNotInAList => 'Not in a list';

  @override
  String get ovAddMenu => 'Add';

  @override
  String get ovCloseAddMenu => 'Close the add menu';

  @override
  String get ovAddTask => 'Add task';

  @override
  String get ovNewList => 'New list';

  @override
  String get ovNewEvent => 'New event';

  @override
  String get ovNewTask => 'New task';

  @override
  String get ovNewSubtask => 'New subtask';

  @override
  String get ovRenameTask => 'Rename task';

  @override
  String get ovRenameList => 'Rename list';

  @override
  String get ovRename => 'Rename';

  @override
  String get ovFocus => 'Focus…';

  @override
  String get ovSchedule => 'Schedule…';

  @override
  String get ovHabitAndTarget => 'Habit and target…';

  @override
  String get ovGoals => 'Goals…';

  @override
  String get ovAddSubtask => 'Add subtask';

  @override
  String get ovAddEvent => 'Add event';

  @override
  String get ovColour => 'Colour…';

  @override
  String get ovMoveUp => 'Move up';

  @override
  String get ovMoveDown => 'Move down';

  @override
  String get ovIndent => 'Make it a subtask of the task above';

  @override
  String get ovOutdent => 'Move it up a level';

  @override
  String get ovMoveToList => 'Move to list…';

  @override
  String get ovMoveToListTitle => 'Move to list';

  @override
  String get ovNoList => 'No list';

  @override
  String get ovColourTitle => 'Colour';

  @override
  String get ovNoColour => 'No colour';

  @override
  String get ovColorRed => 'Red';

  @override
  String get ovColorOrange => 'Orange';

  @override
  String get ovColorAmber => 'Amber';

  @override
  String get ovColorOlive => 'Olive';

  @override
  String get ovColorGreen => 'Green';

  @override
  String get ovColorTeal => 'Teal';

  @override
  String get ovColorCyan => 'Cyan';

  @override
  String get ovColorBlue => 'Blue';

  @override
  String get ovColorIndigo => 'Indigo';

  @override
  String get ovColorPurple => 'Purple';

  @override
  String get ovColorPink => 'Pink';

  @override
  String get ovColorBrown => 'Brown';

  @override
  String ovComplete(Object title) {
    return 'Complete $title';
  }

  @override
  String ovMarkNotDone(Object title) {
    return 'Mark as not done: $title';
  }

  @override
  String ovDoneFromMeasurements(Object title) {
    return 'Done from measurements: $title';
  }

  @override
  String ovExpand(Object title) {
    return 'Expand $title';
  }

  @override
  String ovCollapse(Object title) {
    return 'Collapse $title';
  }

  @override
  String ovDragHandle(Object title) {
    return 'Drag $title to move it';
  }

  @override
  String ovListTrashed(Object title) {
    return '\"$title\" moved to the trash with its tasks and events.';
  }

  @override
  String ovColourSwatch(Object name) {
    return '$name';
  }

  @override
  String ovEventLabel(Object title) {
    return 'Event: $title';
  }

  @override
  String ovItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
      zero: 'Empty',
    );
    return '$_temp0';
  }

  @override
  String get tlTimeline => 'Timeline';

  @override
  String get tlGoToToday => 'Go to today';

  @override
  String get tlAllDay => 'All day';

  @override
  String get tlNothingPlanned =>
      'Nothing planned yet. Tasks and events you plan show up here.';

  @override
  String get tlNothingThisDay => 'Nothing planned.';

  @override
  String get tlShowMonth => 'Show the month calendar';

  @override
  String get tlHideMonth => 'Hide the month calendar';

  @override
  String get tlTruncated => 'Not everything is shown';

  @override
  String get tlTruncatedHint =>
      'There are more items than the limit in Settings → Calendar.';

  @override
  String get tlLoading => 'Loading the timeline';

  @override
  String tlOverdue(int count) {
    return 'Overdue ($count)';
  }

  @override
  String get tlShowOverdue => 'Show the overdue tasks';

  @override
  String get tlHideOverdue => 'Hide the overdue tasks';

  @override
  String tlDayHeader(Object relative, Object date) {
    return '$relative · $date';
  }

  @override
  String get calDay => 'Day';

  @override
  String get calWeek => 'Week';

  @override
  String get calMonth => 'Month';

  @override
  String get calYear => 'Year';

  @override
  String get calGoToToday => 'Go to today';

  @override
  String get calPrevious => 'Previous';

  @override
  String get calNext => 'Next';

  @override
  String get calZoomIn => 'Zoom in';

  @override
  String get calZoomOut => 'Zoom out';

  @override
  String get calShowNight => 'Show the night hours';

  @override
  String get calHideNight => 'Hide the night hours';

  @override
  String calNightFold(Object from, Object to) {
    return '$from–$to hidden. Show';
  }

  @override
  String get calOpenTimeline => 'Open the Timeline';

  @override
  String get calMore => 'More';

  @override
  String get moreOptions => 'More options';

  @override
  String get calManageCalendars => 'Manage calendars';

  @override
  String get calNewEvent => 'New event';

  @override
  String get calNewTask => 'New task';

  @override
  String get calScheduleTask => 'Schedule a task here…';

  @override
  String calSlotTitle(Object date, Object time) {
    return '$date at $time';
  }

  @override
  String get calPickTask => 'Schedule which task?';

  @override
  String get calNoUnscheduled => 'Every open task already has a schedule.';

  @override
  String get calNow => 'Now';

  @override
  String get calLoading => 'Loading the calendar';

  @override
  String get calLoadError => 'Could not load the calendar.';

  @override
  String calDayItems(Object date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
      zero: 'nothing planned',
    );
    return '$date, $_temp0';
  }

  @override
  String calAllDayMore(int count) {
    return '+$count';
  }

  @override
  String get calNightHours => 'Night hours';

  @override
  String get calNightHoursHint =>
      'Hidden in the day and week grids until you show them.';

  @override
  String calNightFrom(Object time) {
    return 'From $time';
  }

  @override
  String calNightTo(Object time) {
    return 'To $time';
  }

  @override
  String get navOverview => 'Overview';

  @override
  String get navTimeline => 'Timeline';

  @override
  String get navCalendar => 'Calendar';

  @override
  String get navHabits => 'Habits';

  @override
  String get navFocus => 'Focus';

  @override
  String get fsToday => 'Today';

  @override
  String get fsLast7 => 'Last 7 days';

  @override
  String get fsAllTime => 'All time';

  @override
  String fsSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sessions',
      one: '1 session',
      zero: 'No sessions',
    );
    return '$_temp0';
  }

  @override
  String get fsLast14 => 'The last 14 days';

  @override
  String get fsByTask => 'By task';

  @override
  String get fsNoTask => 'Focus without a task';

  @override
  String get fsGoneTask => 'A deleted task';

  @override
  String fsLastDay(String date) {
    return 'Last: $date';
  }

  @override
  String get fsEmpty =>
      'No focus session has been counted yet. Start one with the timer button and save it when it ends.';

  @override
  String get fsStart => 'Start a focus session';

  @override
  String fsHoursMinutes(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String fsMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get fsLessThanMinute => 'Less than a minute';

  @override
  String fsDayBar(String day, String time) {
    return '$day: $time';
  }

  @override
  String get fsTaskSection => 'Focus on this task';

  @override
  String get fsTaskNone => 'No focus has been counted on this task yet.';

  @override
  String fsTaskSummary(String time, String sessions) {
    return '$time · $sessions';
  }

  @override
  String fsTaskAverage(String time) {
    return '$time a session on average';
  }

  @override
  String get fsRecent => 'Recent sessions';

  @override
  String continueWithProvider(String provider) {
    return 'Continue with $provider';
  }

  @override
  String get createAccount => 'Create an account';

  @override
  String get createAccountButton => 'Create account';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get yourName => 'Your name';

  @override
  String get confirmPassword => 'Confirm the password';

  @override
  String get newPassword => 'New password';

  @override
  String passwordHint(int count) {
    return 'At least $count characters';
  }

  @override
  String passwordTooShort(int count) {
    return 'Use at least $count characters.';
  }

  @override
  String get passwordsDiffer => 'The two passwords are not the same.';

  @override
  String get enterValidEmail => 'Enter a valid email address.';

  @override
  String get emailCodeTitle => 'Enter the code';

  @override
  String codeSentConfirm(String email) {
    return 'We sent a 6-digit code to $email to confirm the new account. If this email already has an account, no code comes: sign in, or reset its password.';
  }

  @override
  String codeSentReset(String email) {
    return 'If $email has an account, a 6-digit code to choose a new password is on its way.';
  }

  @override
  String get checkSpam =>
      'Not there? Look in the spam folder, or send a new code.';

  @override
  String get emailCode => '6-digit code';

  @override
  String get enterSixDigits => 'Enter the 6 digits from the email.';

  @override
  String get sendNewCode => 'Send a new code';

  @override
  String get newCodeSent => 'A new code is on its way.';

  @override
  String get confirmAndSignIn => 'Confirm and sign in';

  @override
  String get resetPasswordTitle => 'Reset your password';

  @override
  String get resetPasswordIntro =>
      'Enter your account\'s email. We will send you a code to choose a new password.';

  @override
  String get sendCode => 'Send code';

  @override
  String get savePasswordAndSignIn => 'Save and sign in';

  @override
  String get passwordChanged => 'Password changed. You are signed in.';

  @override
  String get accountCreated => 'Account created. You are signed in.';

  @override
  String get authWrongCode =>
      'The code is wrong or has expired. Send a new one.';

  @override
  String get authTooMany => 'Too many attempts. Try again in a few minutes.';

  @override
  String get authWeakPassword =>
      'This password is too weak. Use a longer one, with letters and digits.';

  @override
  String get authAccountExists =>
      'An account with this email already exists. Sign in, or reset its password.';

  @override
  String get authInvalidEmail => 'This email address cannot be used.';

  @override
  String get apCompleteButton => 'Complete box on items';

  @override
  String get apCompleteButtonHint =>
      'In the Overview, on the Timeline and in the Calendar. Off: mark an item completed from its options menu.';

  @override
  String get itMarkCompleted => 'Mark as completed';

  @override
  String get itMarkNotCompleted => 'Mark as not completed';

  @override
  String tpColourFromRoot(String title) {
    return 'Same as $title';
  }

  @override
  String get placeSection => 'Location';

  @override
  String get placeNameHint => 'For example: Building A';

  @override
  String get placeDetail => 'Details';

  @override
  String get placeDetailHint => 'For example: gate B, floor 10, room 1016';

  @override
  String get placePoint => 'Map point';

  @override
  String get placePointHint => 'Paste a map link, or type 21.0285, 105.8542';

  @override
  String placeFound(String point) {
    return 'On the map at $point';
  }

  @override
  String get placeNotFound =>
      'No map point in this text. Paste a map link or two numbers.';

  @override
  String get placeReadShortLink => 'Read this short link';

  @override
  String get placeShortLinkFailed =>
      'This short link could not be read. Open it in the browser and copy the full address.';

  @override
  String get placeAdd => 'Add a location';

  @override
  String get placeEdit => 'Change the location';

  @override
  String get placeRemove => 'Remove';

  @override
  String get placeOpenMap => 'Open in map';

  @override
  String get linksSection => 'Links';

  @override
  String get linkAdd => 'Add a link';

  @override
  String get linkEdit => 'Change the link';

  @override
  String get linkRemove => 'Remove the link';

  @override
  String get linkUrl => 'Web address';

  @override
  String get linkTitle => 'Title (optional)';

  @override
  String get linkInvalid => 'Enter a web address, such as https://example.com.';

  @override
  String get linkOpenFailed => 'This could not be opened.';

  @override
  String get docLinkOne => 'Link a document';

  @override
  String docUnlinkFrom(String title) {
    return 'Remove the link to $title';
  }

  @override
  String get clSection => 'Checklist';

  @override
  String clForDate(String date) {
    return 'Checklist for $date';
  }

  @override
  String get clForThisTime => 'Checklist for this time';

  @override
  String get clAddHint => 'Add an item';

  @override
  String get clAdd => 'Add';

  @override
  String get clEdit => 'Change the item';

  @override
  String clRemove(String text) {
    return 'Remove $text';
  }

  @override
  String clTick(String text) {
    return 'Tick $text';
  }

  @override
  String clUntick(String text) {
    return 'Untick $text';
  }

  @override
  String clProgress(int done, int total) {
    return '$done of $total';
  }

  @override
  String get clPerTimeHint =>
      'Ticked for each time: open a time on the Timeline or in the Calendar. Changes here are for every time.';

  @override
  String get clOwnNote => 'This time has a list of its own.';

  @override
  String get clFollowNote =>
      'The task\'s list, ticked for this time. A change here is for this time only.';

  @override
  String get clEmptyOwn => 'Nothing on the list for this time.';

  @override
  String get clCopyEarlier => 'Copy the list of an earlier time…';

  @override
  String get clEarlierTitle => 'Copy which list?';

  @override
  String get clNoEarlier => 'No other time has a list of its own yet.';

  @override
  String get clAnotherTime => 'Another time';

  @override
  String clItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String get clMenu => 'Checklist actions';

  @override
  String clTooMany(int max) {
    return 'A checklist has at most $max items.';
  }

  @override
  String get filesSection => 'Files';

  @override
  String get filesAdd => 'Add a file or picture';

  @override
  String get filesRemove => 'Remove the file';

  @override
  String filesAlready(String name) {
    return '$name is already here.';
  }

  @override
  String filesElsewhere(String size) {
    return '$size · on another device';
  }

  @override
  String get filesElsewhereShort => 'On another device';

  @override
  String get filesUnreadableShort => 'Cannot be read';

  @override
  String get filesOnThisDevice =>
      'Files stay on the device they were added on; other devices show their names.';

  @override
  String get tvScope => 'Changes apply to';

  @override
  String get tvEveryTime => 'Every time';

  @override
  String get tvThisRepeat => 'This repeat';

  @override
  String tvOnlyDate(String date) {
    return 'Only $date';
  }

  @override
  String get tvOnlyThisTime => 'Only this time';

  @override
  String get tvFromTask => 'As the task has it';

  @override
  String get tvFromRepeat => 'As every time of this repeat has it';

  @override
  String get tvSetHere => 'Changed here';

  @override
  String get tvClear => 'Remove this change';

  @override
  String get tvChooseSubtasks => 'Choose the subtasks…';

  @override
  String get tvSubtasksTitle => 'Subtasks of these times';

  @override
  String get tvAllSubtasks => 'All subtasks';

  @override
  String tvSomeSubtasks(int shown, int total) {
    return '$shown of $total subtasks';
  }

  @override
  String get clRepeatOwnNote =>
      'Every time of this repeat starts from this list.';

  @override
  String get clRepeatFollowNote =>
      'The task\'s list. A change here is for every time of this repeat.';

  @override
  String get clFollowRepeatNote =>
      'This repeat\'s list, ticked for this time. A change here is for this time only.';

  @override
  String get lockTitle => 'Lock the subtasks';

  @override
  String get lockHint =>
      'They keep their place in the Overview: no dragging or moving.';

  @override
  String get lockLock => 'Lock the subtasks';

  @override
  String get lockUnlock => 'Unlock the subtasks';

  @override
  String subtreeCount(int done, int total) {
    return '$done of $total subtasks';
  }

  @override
  String subtreeRemove(String title) {
    return 'Take $title off this time';
  }

  @override
  String get timePageTitle => 'This time';

  @override
  String get timeOpenDetails => 'Details of this time';

  @override
  String get timeOpenWholeTask => 'See the whole task';

  @override
  String get timeOpenWholeEvent => 'See the whole event';

  @override
  String get timeRenameThis => 'Rename this time';

  @override
  String get timeChangePlaceThis => 'Change the place of this time';

  @override
  String get timeUndoThis => 'Undo the changes to this time';

  @override
  String timeRenamedFrom(String title) {
    return 'For this time only; the event is called $title';
  }

  @override
  String get timeOnce => 'Once';

  @override
  String get timeRepeats => 'Repeats';

  @override
  String get timeExtra => 'Another time';

  @override
  String get timeMoved => 'Moved';

  @override
  String get timeCancelled => 'Cancelled';

  @override
  String get evNotesFromEvent => 'As the event has it';

  @override
  String get apWorkspace => 'Workspace on wide windows';

  @override
  String get apWorkspaceHint =>
      'A sidebar and tabs: screens, tasks, times, events and documents open side by side as tabs. Off: one screen at a time.';

  @override
  String get wsOpenToSide => 'Open to the side';

  @override
  String get wsMoveLeft => 'Move to the pane on the left';

  @override
  String get wsMoveRight => 'Move to the pane on the right';

  @override
  String get wsCloseOthers => 'Close the other tabs';

  @override
  String get wsQuickOpenHint =>
      'Go to a tab, screen, task, event, document or goal';

  @override
  String get wsQuickOpenNothing => 'Nothing matches';

  @override
  String get wsEventGone => 'This event no longer exists.';

  @override
  String get stResults => 'Measured tasks';

  @override
  String get stSyncAssistant => 'Sync and assistant';

  @override
  String get apCardStyle => 'Cards';

  @override
  String get apCardStyleHint =>
      'How tasks, events and lists show their colour in the Overview and on the Timeline.';

  @override
  String get apCardSideBar => 'Side bar';

  @override
  String get apCardFilled => 'Filled';

  @override
  String get calColours => 'Colours';

  @override
  String get calColoursHint =>
      'Saturday and Sunday in the calendars and on the Timeline, and the Timeline\'s day headers.';

  @override
  String get calSaturday => 'Saturday';

  @override
  String get calSunday => 'Sunday';

  @override
  String get calDayHeaders => 'Day headers on the Timeline';

  @override
  String get calDayHeadersHint =>
      'As the theme. Today, Saturday and Sunday keep their own.';

  @override
  String get calColourNone => 'None (as the theme)';

  @override
  String get cpHex => 'Hex code';

  @override
  String get cpSample => 'Sat 12 · Sun 13';

  @override
  String get cpNone => 'No colour';

  @override
  String get cpUse => 'Use';

  @override
  String get cpShade => 'Shade: saturation and brightness';

  @override
  String get cpHue => 'Hue';

  @override
  String get docNewMindmap => 'New mind map';

  @override
  String get docNewFlowchart => 'New flowchart';

  @override
  String get docNewSketch => 'New sketch';

  @override
  String get docNewFlashcards => 'New flashcards';

  @override
  String docComingSoon(String what) {
    return '$what: coming in a later version.';
  }

  @override
  String get tlShowGrid => 'Show as a time grid';

  @override
  String get tlShowList => 'Show as a list';

  @override
  String get tlSkipEmptyDays => 'Skip days without items';

  @override
  String get tlShowEveryDay => 'Show every day';

  @override
  String get stLinkPreview => 'A linked document';

  @override
  String get stLinkPreviewHint =>
      'Tapping a link shows the start of the document; then open it or read on';

  @override
  String get stLinkPreviewSheet => 'At the bottom';

  @override
  String get stLinkPreviewPopup => 'In a popup';

  @override
  String get docToolToggle => 'Collapsible (toggle)';

  @override
  String get docToggleOpen => 'Show what is in it';

  @override
  String get docToggleClose => 'Hide what is in it';

  @override
  String docFoldedLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count more lines',
      one: '1 more line',
    );
    return '$_temp0';
  }

  @override
  String get addKindTask => 'Task';

  @override
  String get addKindEvent => 'Event';

  @override
  String get addNewSubtask => 'New subtask';

  @override
  String get addWhen => 'When';

  @override
  String get addStart => 'Start';

  @override
  String get addEnd => 'End';

  @override
  String get addDue => 'Due';

  @override
  String get addRepeat => 'Repeat';

  @override
  String get addFullPage => 'Open the full page';

  @override
  String get addTitleNeeded => 'Enter a title.';

  @override
  String get addStartNeeded => 'Choose when it starts.';

  @override
  String addSavedNotAll(String why) {
    return 'It was added, but not all of it: $why';
  }

  @override
  String spanLabel(int n, String when) {
    return '$n. $when';
  }

  @override
  String get whenOnGrid => 'Choose on the time grid';

  @override
  String get whenOnFields => 'Choose with the fields';

  @override
  String get gridSpansHint =>
      'Tap a free time to add it. The first is its own time; the others are other times.';

  @override
  String get gridZoneFirst =>
      'The grid uses this device\'s clock: set the time zone to this device\'s first.';

  @override
  String spanRemove(String when) {
    return 'Remove $when';
  }

  @override
  String get itemTimes => 'Its times';

  @override
  String get itemTimesGrid => 'Grid';

  @override
  String get itemTimesList => 'List';

  @override
  String get itemTimesNone => 'Nothing is planned for it yet.';

  @override
  String get calPinDocument => 'Pin a document here';

  @override
  String get calPickDocument => 'Pin which document?';

  @override
  String get calNoDocuments => 'No documents yet.';

  @override
  String pinToRead(String time) {
    return 'To read, $time';
  }

  @override
  String get pinRemove => 'Remove the pin';

  @override
  String get pinOpen => 'Open the document';

  @override
  String get navArrange => 'Arrange the menu';

  @override
  String get navArrangeSetting => 'Its order and what it shows, on this device';

  @override
  String get navArrangeTitle => 'Arrange the menu';

  @override
  String get navArrangeHint =>
      'Drag by the handle to change the order; untick to hide. Only on this device.';

  @override
  String navArrangeDrag(String name) {
    return 'Drag $name';
  }

  @override
  String get navArrangeAlways => 'Always shown';

  @override
  String get navArrangeReset => 'As at first';

  @override
  String get navArrangeDone => 'Done';

  @override
  String get docNewFolder => 'New folder';

  @override
  String get docRenameFolder => 'Rename folder';

  @override
  String get docNotInFolder => 'Not in a folder';

  @override
  String get docMoveToFolder => 'Move to folder…';

  @override
  String get docPickFolder => 'Move to which folder?';

  @override
  String get docNoFolder => 'No folder';

  @override
  String docFolderTrashed(String title) {
    return '\"$title\" moved to the trash with its documents.';
  }

  @override
  String docFolderCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count documents',
      one: '1 document',
      zero: 'Empty',
    );
    return '$_temp0';
  }

  @override
  String get docFolderEmpty => 'There are no documents in this folder yet.';

  @override
  String get mmUndo => 'Undo';

  @override
  String get mmRedo => 'Redo';

  @override
  String get mmAddChild => 'Add child';

  @override
  String get mmAddSibling => 'Add sibling';

  @override
  String get mmEdit => 'Edit text';

  @override
  String get mmDelete => 'Delete';

  @override
  String get mmDeleteNodeOnly => 'Delete node, keep children';

  @override
  String get mmDuplicate => 'Duplicate branch';

  @override
  String get mmPromote => 'Move up a level';

  @override
  String get mmDemote => 'Move down a level';

  @override
  String get mmMoveUp => 'Move up';

  @override
  String get mmMoveDown => 'Move down';

  @override
  String get mmCollapse => 'Collapse';

  @override
  String get mmExpand => 'Expand';

  @override
  String get mmExpandAll => 'Expand all';

  @override
  String get mmCollapseAll => 'Collapse all';

  @override
  String get mmFocusBranch => 'Focus on branch';

  @override
  String get mmShowWholeMap => 'Show whole map';

  @override
  String get mmFitToScreen => 'Fit to screen';

  @override
  String get mmCenterRoot => 'Center root';

  @override
  String get mmCenterSelected => 'Center selected';

  @override
  String get mmZoomIn => 'Zoom in';

  @override
  String get mmZoomOut => 'Zoom out';

  @override
  String get mmLink => 'Link to another node';

  @override
  String get mmLinkHint => 'Tap the node to link to';

  @override
  String get mmCancel => 'Cancel';

  @override
  String get mmDone => 'Done';

  @override
  String get mmSearch => 'Search';

  @override
  String get mmSearchHint => 'Search text and notes';

  @override
  String get mmNoResults => 'No results';

  @override
  String get mmLayout => 'Layout';

  @override
  String get mmTheme => 'Theme';

  @override
  String get mmExportTitle => 'Export';

  @override
  String get mmImportTitle => 'Import';

  @override
  String get mmProperties => 'Properties';

  @override
  String get mmOutline => 'Outline';

  @override
  String get mmText => 'Text';

  @override
  String get mmNotes => 'Notes';

  @override
  String get mmTags => 'Tags';

  @override
  String get mmAddTag => 'Add tag';

  @override
  String get mmReferences => 'Links to items';

  @override
  String get mmAddReference => 'Link an item';

  @override
  String get mmRelationships => 'Links between nodes';

  @override
  String get mmRelationshipLabel => 'Label';

  @override
  String get mmRemoveRelationship => 'Remove link';

  @override
  String get mmReverseRelationship => 'Reverse direction';

  @override
  String get mmBackground => 'Fill';

  @override
  String get mmTextColor => 'Text colour';

  @override
  String get mmShape => 'Shape';

  @override
  String get mmBorder => 'Border';

  @override
  String get mmIcon => 'Icon';

  @override
  String get mmBold => 'Bold';

  @override
  String get mmItalic => 'Italic';

  @override
  String get mmAlignment => 'Alignment';

  @override
  String get mmClear => 'Clear';

  @override
  String get mmNoSelection => 'Select a node to see its properties';

  @override
  String get mmMore => 'More';

  @override
  String get mmHiddenNodes => 'hidden';

  @override
  String get mmMissingReference => 'Not available';

  @override
  String get mmMinimap => 'Mini-map';

  @override
  String get mmLayoutLeftToRight => 'Left to right';

  @override
  String get mmLayoutRightToLeft => 'Right to left';

  @override
  String get mmLayoutTopToBottom => 'Top to bottom';

  @override
  String get mmLayoutBalanced => 'Both sides';

  @override
  String get mmLayoutRadial => 'Radial';

  @override
  String get mmShapeRounded => 'Rounded';

  @override
  String get mmShapeRectangle => 'Rectangle';

  @override
  String get mmShapeEllipse => 'Ellipse';

  @override
  String get mmShapePill => 'Pill';

  @override
  String get mmShapeUnderline => 'Underline';

  @override
  String get mmShapeNone => 'No shape';

  @override
  String get mmBorderSolid => 'Solid';

  @override
  String get mmBorderDashed => 'Dashed';

  @override
  String get mmBorderDotted => 'Dotted';

  @override
  String get mmBorderNone => 'None';

  @override
  String get mmAlignStart => 'Start';

  @override
  String get mmAlignCenter => 'Center';

  @override
  String get mmAlignEnd => 'End';

  @override
  String get mmExportPng => 'Export as an image (PNG)';

  @override
  String get mmExportPdf => 'Export as PDF';

  @override
  String get mmExportSvg => 'Export as SVG';

  @override
  String get mmExportOpml => 'Export as an outline (OPML)';

  @override
  String get mmExportMarkdown => 'Export as Markdown';

  @override
  String get mmExportFailed => 'The mind map could not be exported.';

  @override
  String get fcCanvasLabel => 'Flowchart canvas';

  @override
  String get fcUndo => 'Undo';

  @override
  String get fcRedo => 'Redo';

  @override
  String get fcDelete => 'Delete';

  @override
  String get fcDuplicate => 'Duplicate';

  @override
  String get fcCopy => 'Copy';

  @override
  String get fcCut => 'Cut';

  @override
  String get fcPaste => 'Paste';

  @override
  String get fcSelectAll => 'Select all';

  @override
  String get fcGroup => 'Group';

  @override
  String get fcUngroup => 'Ungroup';

  @override
  String get fcEditText => 'Edit text';

  @override
  String get fcZoomIn => 'Zoom in';

  @override
  String get fcZoomOut => 'Zoom out';

  @override
  String get fcFitToScreen => 'Fit to screen';

  @override
  String get fcActualSize => 'Actual size';

  @override
  String get fcCenterOnSelection => 'Center on selection';

  @override
  String get fcSnapToGrid => 'Snap to grid';

  @override
  String get fcShowGrid => 'Show grid';

  @override
  String get fcPanTool => 'Pan tool';

  @override
  String get fcSelectTool => 'Select tool';

  @override
  String get fcAddStep => 'Add step here';

  @override
  String get fcPalette => 'Shapes';

  @override
  String get fcProperties => 'Properties';

  @override
  String get fcText => 'Text';

  @override
  String get fcNote => 'Note';

  @override
  String get fcType => 'Type';

  @override
  String get fcShape => 'Shape';

  @override
  String get fcFillColor => 'Fill color';

  @override
  String get fcLabel => 'Label';

  @override
  String get fcCondition => 'Condition';

  @override
  String get fcRoute => 'Connector';

  @override
  String get fcDirection => 'Arrows';

  @override
  String get fcLineStyle => 'Line';

  @override
  String get fcTitle => 'Title';

  @override
  String get fcNothingSelected => 'Nothing selected';

  @override
  String get fcManySelected => 'Several items selected';

  @override
  String get fcDefaultColor => 'Default';

  @override
  String get fcTextColor => 'Text color';

  @override
  String get fcLineColor => 'Line color';

  @override
  String get fcBold => 'Bold';

  @override
  String get fcItalic => 'Italic';

  @override
  String get fcFontSize => 'Text size';

  @override
  String get fcTags => 'Tags (comma separated)';

  @override
  String get fcIcon => 'Icon';

  @override
  String get fcLineWidth => 'Line width';

  @override
  String get fcResetRoute => 'Reset route';

  @override
  String get fcWaypoints => 'Bend points';

  @override
  String get fcLanes => 'Swimlanes';

  @override
  String get fcAddLane => 'Add lane';

  @override
  String get fcLaneSize => 'Lane width';

  @override
  String get fcMoveEarlier => 'Move up';

  @override
  String get fcMoveLater => 'Move down';

  @override
  String get fcDeleteLane => 'Delete lane';

  @override
  String get fcLaneOrientation => 'Lane direction';

  @override
  String get fcLaneRows => 'Rows';

  @override
  String get fcLaneColumns => 'Columns';

  @override
  String get fcProfile => 'Checks';

  @override
  String get fcProfileBasic => 'Basic';

  @override
  String get fcProfileProcess => 'Process';

  @override
  String get fcProfileStrict => 'Strict';

  @override
  String get fcOpenSubprocess => 'Open subprocess';

  @override
  String get fcCreateSubprocess => 'Create subprocess';

  @override
  String get fcAutoLayout => 'Auto layout';

  @override
  String get fcLayoutTb => 'Top to bottom';

  @override
  String get fcLayoutBt => 'Bottom to top';

  @override
  String get fcLayoutLr => 'Left to right';

  @override
  String get fcLayoutRl => 'Right to left';

  @override
  String get fcApply => 'Apply';

  @override
  String get fcCancel => 'Cancel';

  @override
  String get fcSearch => 'Search';

  @override
  String get fcAllTypes => 'All types';

  @override
  String get fcNoMatches => 'No matches';

  @override
  String get fcPrevious => 'Previous';

  @override
  String get fcNext => 'Next';

  @override
  String get fcSelectUpstream => 'Select incoming path';

  @override
  String get fcSelectDownstream => 'Select outgoing path';

  @override
  String get fcSelectConnected => 'Select connected';

  @override
  String get fcEditLabel => 'Edit label';

  @override
  String get fcDiagnostics => 'Diagram check';

  @override
  String get fcNoProblems => 'No problems found.';

  @override
  String get fcMiniMap => 'Overview map';

  @override
  String get fcTypeStart => 'Start';

  @override
  String get fcTypeEnd => 'End';

  @override
  String get fcTypeProcess => 'Process';

  @override
  String get fcTypeDecision => 'Decision';

  @override
  String get fcTypeInput => 'Input';

  @override
  String get fcTypeOutput => 'Output';

  @override
  String get fcTypeDocument => 'Document';

  @override
  String get fcTypeDatabase => 'Database';

  @override
  String get fcTypeSubprocess => 'Subprocess';

  @override
  String get fcTypeConnector => 'Connector';

  @override
  String get fcTypeManualOperation => 'Manual operation';

  @override
  String get fcTypeAnnotation => 'Annotation';

  @override
  String get fcExportPng => 'Export as an image (PNG)';

  @override
  String get fcExportJson => 'Export as a flowchart file (JSON)';

  @override
  String get fcExportFailed => 'The flowchart could not be exported.';

  @override
  String get skToolPen => 'Pen';

  @override
  String get skToolEraser => 'Stroke eraser';

  @override
  String get skToolSelect => 'Select and transform';

  @override
  String get skToolPan => 'Pan';

  @override
  String get skToolShape => 'Shape';

  @override
  String get skToolText => 'Text';

  @override
  String get skToolSticky => 'Sticky note';

  @override
  String get skToolFrame => 'Frame';

  @override
  String get skToolConnector => 'Connector';

  @override
  String get skShapeRectangle => 'Rectangle';

  @override
  String get skShapeRoundedRectangle => 'Rounded rectangle';

  @override
  String get skShapeEllipse => 'Ellipse';

  @override
  String get skShapeTriangle => 'Triangle';

  @override
  String get skShapePolygon => 'Polygon';

  @override
  String get skShapeLine => 'Line';

  @override
  String get skShapeArrow => 'Arrow';

  @override
  String get skShapeFreeform => 'Freeform';

  @override
  String get skModeWhiteboard => 'Whiteboard mode (switch to Sketch)';

  @override
  String get skModeSketch => 'Sketch mode (switch to Whiteboard)';

  @override
  String skShapeTool(String kind) {
    return 'Shape: $kind';
  }

  @override
  String get skInsertImage => 'Insert image';

  @override
  String get skFrames => 'Frames';

  @override
  String get skFrameSelection => 'Frame selection';

  @override
  String get skAddToFrame => 'Add to the selected frame';

  @override
  String get skRemoveFromFrame => 'Remove from frame';

  @override
  String get skDeleteFrameWithContents => 'Delete frame with contents';

  @override
  String get skFillNone => 'No fill';

  @override
  String get skFillLight => 'Light fill';

  @override
  String get skFillSolid => 'Solid fill';

  @override
  String skFillTooltip(String fill) {
    return 'Shape fill: $fill';
  }

  @override
  String skPolygonSidesTooltip(int sides) {
    return 'Polygon sides: $sides';
  }

  @override
  String skPolygonSidesOption(int sides) {
    return '$sides sides';
  }

  @override
  String get skRoutingStraight => 'Straight';

  @override
  String get skRoutingOrthogonal => 'Orthogonal';

  @override
  String skRoutingTooltip(String name) {
    return 'Routing: $name';
  }

  @override
  String get skHeadNone => 'None';

  @override
  String get skHeadArrow => 'Arrow';

  @override
  String get skHeadTriangle => 'Triangle';

  @override
  String skHeadStartTooltip(String head) {
    return 'Start: $head';
  }

  @override
  String skHeadEndTooltip(String head) {
    return 'End: $head';
  }

  @override
  String get skDashSolid => 'Solid';

  @override
  String get skDashDashed => 'Dashed';

  @override
  String get skDashDotted => 'Dotted';

  @override
  String skDashTooltip(String dash) {
    return 'Line: $dash';
  }

  @override
  String get skRemoveWaypoints => 'Remove waypoints';

  @override
  String skFontSizeTooltip(String size) {
    return 'Font size: $size';
  }

  @override
  String get skBold => 'Bold';

  @override
  String get skAlignStart => 'Start';

  @override
  String get skAlignCenter => 'Center';

  @override
  String get skAlignEnd => 'End';

  @override
  String skAlignTooltip(String align) {
    return 'Alignment: $align';
  }

  @override
  String get skStickyColor => 'Sticky note color';

  @override
  String get skBrushPen => 'Pen';

  @override
  String get skBrushPencil => 'Pencil';

  @override
  String get skBrushBasic => 'Basic';

  @override
  String get skBrushHighlighter => 'Highlighter';

  @override
  String skBrushTooltip(String type) {
    return 'Brush: $type';
  }

  @override
  String skColorSwatch(String hex) {
    return 'Color #$hex';
  }

  @override
  String skColorSwatchSelected(String hex) {
    return 'Color #$hex, selected';
  }

  @override
  String skBrushWidth(String width) {
    return 'Width $width';
  }

  @override
  String skBrushOpacity(int percent) {
    return 'Opacity $percent %';
  }

  @override
  String get skUndo => 'Undo';

  @override
  String get skRedo => 'Redo';

  @override
  String get skDeleteSelection => 'Delete selection';

  @override
  String get skDuplicate => 'Duplicate';

  @override
  String get skArrange => 'Arrange';

  @override
  String get skZToFront => 'Bring to front';

  @override
  String get skZForward => 'Bring forward';

  @override
  String get skZBackward => 'Send backward';

  @override
  String get skZToBack => 'Send to back';

  @override
  String get skAlignAndDistribute => 'Align and distribute';

  @override
  String get skAlignLeft => 'Align left';

  @override
  String get skAlignCenterX => 'Align centers horizontally';

  @override
  String get skAlignRight => 'Align right';

  @override
  String get skAlignTop => 'Align top';

  @override
  String get skAlignMiddle => 'Align middles vertically';

  @override
  String get skAlignBottom => 'Align bottom';

  @override
  String get skDistributeH => 'Distribute horizontally';

  @override
  String get skDistributeV => 'Distribute vertically';

  @override
  String get skFitToContent => 'Fit to content';

  @override
  String get skZoom100 => 'Zoom to 100 %';

  @override
  String get skLayers => 'Layers';

  @override
  String get skAddLayer => 'Add layer';

  @override
  String skLayerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elements',
      one: '1 element',
      zero: 'No elements',
    );
    return '$_temp0';
  }

  @override
  String get skHideLayer => 'Hide';

  @override
  String get skShowLayer => 'Show';

  @override
  String get skLockLayer => 'Lock';

  @override
  String get skUnlockLayer => 'Unlock';

  @override
  String get skUntitled => 'Untitled sketch';

  @override
  String skLayerName(int number) {
    return 'Layer $number';
  }

  @override
  String skFrameTitle(int number) {
    return 'Frame $number';
  }

  @override
  String get skLossyTitle => 'Some images cannot be shown';

  @override
  String skLossyMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count images are missing',
      one: '1 image is missing',
    );
    return '$_temp0';
  }

  @override
  String skLossyDamaged(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count images are damaged',
      one: '1 image is damaged',
    );
    return '$_temp0';
  }

  @override
  String skLossyBoth(String first, String second) {
    return '$first and $second';
  }

  @override
  String skLossyMessage(String parts) {
    return '$parts. They are saved as they are (references and damaged bytes are kept unchanged), so nothing is lost, but they will still show placeholders.';
  }

  @override
  String get skLossyConfirm => 'Save anyway';

  @override
  String get skActiveLayerMissing => 'The active layer no longer exists.';

  @override
  String skLayerLocked(String layer) {
    return 'Layer \"$layer\" is locked. Unlock it or choose another layer to draw.';
  }

  @override
  String skLayerHidden(String layer) {
    return 'Layer \"$layer\" is hidden. Show it or choose another layer to draw.';
  }

  @override
  String get skSelectOneFrame =>
      'Select one frame together with the elements to add to it.';

  @override
  String get skElementLocked => 'This element is locked.';

  @override
  String get skImageMissing =>
      'An image is missing. Its placeholder is kept; nothing was removed.';

  @override
  String get skImageDamaged =>
      'An image is damaged. Its placeholder is kept; nothing was removed.';

  @override
  String skConnectorEnds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count connector ends are attached to objects that are missing or cannot take connectors; they are drawn at their last known position and kept.',
      one:
          '1 connector end is attached to an object that is missing or cannot take connectors; it is drawn at its last known position and kept.',
    );
    return '$_temp0';
  }

  @override
  String skConnectorValues(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count connector style values are not supported by this version; the default is shown and the original is kept when saving.',
      one:
          '1 connector style value is not supported by this version; the default is shown and the original is kept when saving.',
    );
    return '$_temp0';
  }

  @override
  String get skRejNotFound => 'This item no longer exists.';

  @override
  String get skRejAlreadyExists => 'An item with this identity already exists.';

  @override
  String get skRejInsideGroup =>
      'This element is inside a group. Ungroup it first.';

  @override
  String get skRejNotTopLevel =>
      'This works only on elements that are not inside a group.';

  @override
  String get skRejConnectorsTopLevel =>
      'Connectors cannot be put inside a group.';

  @override
  String get skRejCannotAttach =>
      'Connectors can attach to shapes, text, sticky notes and images only.';

  @override
  String get skRejInvalidAnchor =>
      'This point cannot be used to attach a connector.';

  @override
  String get skRejNoGeometry => 'This element has no outline to work with.';

  @override
  String get skRejNotALine => 'This works only on straight lines and arrows.';

  @override
  String get skRejEndpointsCoincide =>
      'The two ends cannot be at the same point.';

  @override
  String get skRejNotFinite => 'This position is outside the canvas.';

  @override
  String get skRejWouldFlip => 'The shape cannot be made smaller than nothing.';

  @override
  String get skRejRotatedNonUniform =>
      'Rotated elements can only be resized proportionally.';

  @override
  String get skRejFrameNotRotatable => 'Frames cannot be rotated.';

  @override
  String get skRejNotAFrame => 'Choose a frame for this.';

  @override
  String get skRejFrameInFrame => 'A frame cannot be put inside another frame.';

  @override
  String get skRejAlreadyInFrame => 'This element is already in the frame.';

  @override
  String get skRejNotInFrame => 'This element is not in a frame.';

  @override
  String get skRejFrameNeedsSize => 'Drag to give the frame a size.';

  @override
  String get skRejNothingSelected => 'Select something first.';

  @override
  String get skRejNoExtent => 'The selection has no size.';

  @override
  String get skRejGroupNeedsTwo => 'Select at least two elements to group.';

  @override
  String get skRejDifferentLayers =>
      'The selected elements are on different layers.';

  @override
  String get skRejNotAGroup => 'This is not a group.';

  @override
  String get skRejNothingToDuplicate => 'There is nothing to duplicate.';

  @override
  String get skRejAlignNeedsTwo => 'Select at least two elements to align.';

  @override
  String get skRejDistributeNeedsThree =>
      'Select at least three elements to distribute.';

  @override
  String get skRejLastLayer => 'The last layer cannot be removed.';

  @override
  String get skRejInvalid => 'This change could not be made.';

  @override
  String skImportTooLarge(String size, String limit) {
    return 'The image is $size MB; the limit is $limit MB.';
  }

  @override
  String get skImportType => 'This file is not a PNG, JPEG, WebP or GIF image.';

  @override
  String get skImportHeader =>
      'The image could not be read; the file may be damaged.';

  @override
  String skImportPixels(String width, String height, String limit) {
    return 'The image is $width x $height pixels; the limit is $limit pixels per side.';
  }

  @override
  String get skPlaceholderMissing => 'Image missing';

  @override
  String get skPlaceholderDamaged => 'Image damaged';

  @override
  String get skPlaceholderUnreadable => 'Image unreadable';

  @override
  String skImageNotExported(String id) {
    return 'An image could not be drawn ($id); a placeholder was drawn instead.';
  }

  @override
  String get skCanvasLabel => 'Sketch canvas';

  @override
  String get skTextEditorLabel => 'Text';

  @override
  String get skThisDeviceOnly => 'This device only';

  @override
  String get skNeedsUpdate =>
      'This sketch was saved by a newer version of LifeFlow. Update LifeFlow to open it; it is kept as it is.';

  @override
  String get skFileMissing =>
      'The file of this sketch is not on this device or cannot be read.';

  @override
  String get skReasonAutosave => 'Saved automatically';

  @override
  String get skNotSavedBanner => 'Not saved: some images are missing.';

  @override
  String get skExportPng => 'Export as PNG';

  @override
  String get skExportSkch => 'Export as Sketch file';

  @override
  String get skExportSizeTitle => 'Choose a size';

  @override
  String skExportSize(String scale, int width, int height) {
    return '$scale× · $width × $height px';
  }

  @override
  String skExportTooBig(int limit, int side) {
    return 'Too large: more than $side px a side or $limit MB of pixels';
  }

  @override
  String get skExportEmpty => 'Nothing to export: the sketch is empty.';

  @override
  String get skExportFailed => 'The export could not be made.';

  @override
  String get skExportBigTitle => 'A large file';

  @override
  String skExportBigBody(int mb) {
    return 'This file will be about $mb MB. It is made in memory and may take a while. Continue?';
  }

  @override
  String get skExportContinue => 'Export';

  @override
  String skExportFileTooBig(int limit, int mb) {
    return 'Too large to export: about $mb MB; the most is $limit MB.';
  }

  @override
  String get dataPreparingExport => 'Preparing the export…';

  @override
  String get dataReadingFile => 'Reading the file…';

  @override
  String get dataRestoring => 'Restoring…';

  @override
  String get dataExportBigTitle => 'A large export';

  @override
  String dataExportBigBody(int mb) {
    return 'This export will be about $mb MB. It is written on this device first, then copied where you choose. Continue?';
  }

  @override
  String dataExportOverLimit(int limit, int mb) {
    return 'This export will be about $mb MB, more than the $limit MB a restore takes. You can save it, but this version cannot restore it. Continue?';
  }

  @override
  String get syReviewSketch =>
      'Both devices changed this drawing. The newer one is shown; the other is kept in the sketch\'s History as a conflict copy.';

  @override
  String get syFilesNoRoomTitle => 'No room on the server for drawings';

  @override
  String get syFilesNoRoomBody =>
      'The server\'s storage is full. Sketches stay on this device and wait; everything else syncs. Sketches deleted for good leave the server 30 days later, or a larger plan gives more room.';

  @override
  String get syFilesUnreachableTitle => 'Drawings wait to be sent';

  @override
  String get syFilesUnreachableBody =>
      'The server\'s file storage could not be reached. Sketches stay on this device and go at the next sync; everything else synced.';

  @override
  String get syFilesFailedTitle => 'The server did not take drawings';

  @override
  String get syFilesFailedBody =>
      'It may not be set up for files yet. Sketches stay on this device and wait; everything else syncs.';

  @override
  String syFilesRoom(String used) {
    return 'Drawings on the server: $used';
  }

  @override
  String get syFilesRoomHint => 'A free plan holds 1 GB of files in all.';

  @override
  String get syFilesRoomNearlyFull =>
      'Nearly full: a free plan holds 1 GB of files in all. Delete sketches you no longer need to make room.';

  @override
  String get navGoals => 'Goals';

  @override
  String get navSettings => 'Settings';

  @override
  String get navProfiles => 'Profiles';

  @override
  String get habitsAdd => 'Add habit';

  @override
  String get habitsNew => 'New habit';

  @override
  String get habitsLoadError => 'Could not load the habits.';

  @override
  String get habitsLoading => 'Loading habits';

  @override
  String get habitsEmpty =>
      'No habits yet. Add one with +, or open a task\'s menu and choose \"Habit and target…\".';

  @override
  String get habitsNoRepeat => 'No repeat';

  @override
  String habitsAddMeasurement(Object title) {
    return 'Add a measurement for $title';
  }

  @override
  String get resultsTitle => 'Measured tasks you tick yourself';

  @override
  String get resultsHint =>
      'What is kept for each period. Periods that end after a change follow it; what is kept already stays.';

  @override
  String get resultsTarget => 'Judge by the target';

  @override
  String get resultsTargetHint => 'Achieved, not achieved, or no data.';

  @override
  String get resultsTick => 'Count the tick';

  @override
  String get resultsTickHint => 'Done when ticked, otherwise missed.';

  @override
  String get resultsCouldNotLoad => 'This setting could not be loaded.';

  @override
  String get calNewAllDayEvent => 'New all-day event';

  @override
  String get apDragHandles => 'Drag handles';

  @override
  String get apDragHandlesHint =>
      'In the Overview. Without them, press and hold a row to move it.';

  @override
  String get apAuto => 'Auto';

  @override
  String get apAlways => 'Always';

  @override
  String get apNever => 'Never';

  @override
  String get apFont => 'Font';

  @override
  String get apFontSystem => 'System';

  @override
  String get apTextSize => 'Text size';

  @override
  String apTextSizeValue(int percent) {
    return '$percent%';
  }

  @override
  String get apTextSizeHint => 'On top of the text size of your device.';

  @override
  String get tpTitle => 'Task';

  @override
  String get tpGone => 'This task no longer exists.';

  @override
  String get tpFocus => 'Focus';

  @override
  String get tpTrash => 'Move to trash';

  @override
  String get tpRename => 'Rename';

  @override
  String tpUnder(Object title) {
    return 'Subtask of $title';
  }

  @override
  String get tpList => 'List';

  @override
  String get tpColour => 'Colour';

  @override
  String get tpNotes => 'Notes';

  @override
  String get tpNotesHint => 'Add notes';

  @override
  String get tpSaveNotes => 'Save notes';

  @override
  String get tpPlan => 'Plan';

  @override
  String get tpSchedule => 'Schedule and reminders';

  @override
  String get tpNotScheduled => 'Not scheduled';

  @override
  String get tpNotTracked => 'Not tracked';

  @override
  String get tpSubtasks => 'Subtasks';

  @override
  String get sySync => 'Sync';

  @override
  String get sySyncOff => 'Off · your data stays on this device';

  @override
  String get syUpToDate => 'Synced';

  @override
  String syUpToDateAt(Object time) {
    return 'Synced $time';
  }

  @override
  String get syNotSyncedYet => 'Not synced yet';

  @override
  String get sySyncing => 'Syncing…';

  @override
  String syWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count changes to send',
      one: '1 change to send',
    );
    return '$_temp0';
  }

  @override
  String get syOffline => 'Can\'t reach the server · will try again';

  @override
  String get sySignedOut => 'Signed out · sign in to sync';

  @override
  String get syUpdateNeeded => 'Update LifeFlow to keep syncing';

  @override
  String get syKeyChanged =>
      'Set up again on another device · turn sync off and on';

  @override
  String get syWorkspaceGone => 'The synced copy was deleted';

  @override
  String get syNotYours => 'This account can\'t sync this profile';

  @override
  String get syFailed => 'Sync failed · will try again';

  @override
  String syReviewsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count changes to review',
      one: '1 change to review',
    );
    return '$_temp0';
  }

  @override
  String syStatusAndReviews(Object status, Object reviews) {
    return '$status · $reviews';
  }

  @override
  String get sySyncThisProfile => 'Sync this profile';

  @override
  String get sySyncThisProfileHint =>
      'Keeps this profile the same on your devices signed in to this account. End-to-end encrypted: the server can\'t read your data.';

  @override
  String get syNotAvailable =>
      'Sync is not available in this build of LifeFlow.';

  @override
  String get sySignInFirst => 'Sign in to an account to sync this profile.';

  @override
  String get syLockedProfile =>
      'Signed out. Sign in again to sync this profile.';

  @override
  String get syOpenProfiles => 'Open Profiles';

  @override
  String get sySyncNow => 'Sync now';

  @override
  String get syWhenToSync => 'When to sync';

  @override
  String get syAutomatic => 'Automatic';

  @override
  String get syAutomaticHint =>
      'When the app opens, a few seconds after a change and every few minutes while it is open';

  @override
  String get syOnlySyncNow => 'Only when I tap “Sync now”';

  @override
  String get syOnlySyncNowHint =>
      'Nothing is sent or received until you tap it';

  @override
  String get syUndoJoin => 'Undo joining';

  @override
  String get syUndoJoinHint =>
      'Puts this device back as it was before it joined. What it already sent stays on your other devices.';

  @override
  String get syUndoJoinTitle => 'Undo joining?';

  @override
  String get syUndoJoinBody =>
      'This device goes back to its data from before it joined, and sync turns off. What it already sent stays on your other devices.';

  @override
  String get syUndo => 'Undo';

  @override
  String get syUndone => 'This device is back as it was before it joined.';

  @override
  String get syTurnOffTitle => 'Turn sync off?';

  @override
  String get syTurnOffBody =>
      'This device stops syncing this profile. Its data stays here, and your other devices keep their copies.';

  @override
  String get syTurnOff => 'Turn off';

  @override
  String get syTurnedOff => 'Sync is off. Your data stays on this device.';

  @override
  String get syDeleteServer => 'Delete my data from the server';

  @override
  String get syDeleteServerHint =>
      'Removes the synced copy. The data on this device stays.';

  @override
  String get syDeleteServerTitle => 'Delete your data from the server?';

  @override
  String get syDeleteServerBody =>
      'The encrypted copy on the server is deleted and sync turns off. This device keeps its data. Your other devices keep theirs but can no longer sync.';

  @override
  String get syDelete => 'Delete';

  @override
  String get syDeleted => 'Your data was deleted from the server.';

  @override
  String get syUpdateTitle => 'Update LifeFlow';

  @override
  String get syUpdateBody =>
      'Another device uses a newer LifeFlow. This device still sends its changes, but it can\'t take in the newer ones until you update.';

  @override
  String get syKeyChangedTitle => 'Sync was set up again';

  @override
  String get syKeyChangedBody =>
      'Another device set up sync again with a new key. Turn sync off here, then turn it on with the new recovery key or passphrase.';

  @override
  String get syWorkspaceGoneTitle => 'The synced copy was deleted';

  @override
  String get syWorkspaceGoneBody =>
      'The synced copy of this profile was deleted from the server. Turn sync off here. Turning it on again starts a new synced copy.';

  @override
  String get syReviewsTitle => 'Changes to review';

  @override
  String get syNoReviews => 'Nothing to review.';

  @override
  String get syReviewChanged =>
      'Changed on two devices. The newer change was kept.';

  @override
  String get syReviewDeleted =>
      'Deleted on one device and edited on another. It is in the trash with the edits: restore it from the trash to bring it back.';

  @override
  String get syReviewUnreadable =>
      'A change this version of LifeFlow can\'t read.';

  @override
  String get syKeptValue => 'Kept';

  @override
  String get syOtherValue => 'The other change';

  @override
  String get syEmptyValue => '(empty)';

  @override
  String get syKeepThis => 'Keep this';

  @override
  String get syTakeOther => 'Take the other';

  @override
  String get syDismiss => 'OK';

  @override
  String syRecordKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'task': 'Task',
        'event': 'Event',
        'taskList': 'List',
        'calendar': 'Calendar',
        'schedule': 'Schedule',
        'reminder': 'Reminder',
        'exception': 'Change to one occurrence',
        'goal': 'Goal',
        'milestone': 'Milestone',
        'goalLink': 'Goal link',
        'focusSession': 'Focus session',
        'periodResult': 'Habit result',
        'workspaceSettings': 'Settings',
        'document': 'Document',
        'documentRevision': 'Document version',
        'documentLink': 'Document link',
        'aiSession': 'Assistant session',
        'aiMessage': 'Assistant message',
        'aiProposal': 'Assistant proposal',
        'sketch': 'Sketch',
        'other': 'Item',
      },
    );
    return '$_temp0';
  }

  @override
  String syRecordOf(Object kind, Object title) {
    return '$kind: $title';
  }

  @override
  String get syTurnOnTitle => 'Turn on sync';

  @override
  String get syChecking => 'Checking your account…';

  @override
  String get syTryAgain => 'Try again';

  @override
  String get syProtectTitle => 'How do you want to protect your data?';

  @override
  String get syProtectBody =>
      'Your data is encrypted on this device before it is sent. To open it on another device you need one of these. If you lose it, the synced copy can\'t be opened, not even by us.';

  @override
  String get syUseRecoveryKey => 'Recovery key (recommended)';

  @override
  String get syUseRecoveryKeyHint =>
      '24 words, made for you. Write them down or save them.';

  @override
  String get syUsePassphrase => 'Passphrase';

  @override
  String get syUsePassphraseHint =>
      'A long phrase you choose, at least 12 characters.';

  @override
  String get syYourRecoveryKey => 'Your recovery key';

  @override
  String get syRecoveryKeyBody =>
      'Write these 24 words down in order, or save them to a file, and keep them somewhere safe. You need them to sync another device.';

  @override
  String get syRecoveryKeyQr => 'QR code of your recovery key';

  @override
  String get sySaveToFile => 'Save to a file';

  @override
  String get sySaved => 'Saved.';

  @override
  String get syRecoveryKeyFileHeader =>
      'LifeFlow recovery key. Keep it safe; anyone with it and your account can read your synced data.';

  @override
  String get syNext => 'Next';

  @override
  String get syBack => 'Back';

  @override
  String get syConfirmKeyTitle => 'Confirm your recovery key';

  @override
  String syConfirmKeyBody(int first, int second) {
    return 'Type words $first and $second of your recovery key.';
  }

  @override
  String syWordN(int n) {
    return 'Word $n';
  }

  @override
  String get syTurnOn => 'Turn on sync';

  @override
  String get syChoosePassphrase => 'Choose a passphrase';

  @override
  String get syPassphrase => 'Passphrase';

  @override
  String get syRepeatPassphrase => 'Repeat the passphrase';

  @override
  String get syPassphraseHint =>
      'At least 12 characters. A few unrelated words are easy to remember and hard to guess.';

  @override
  String get syPassphrasesDiffer => 'The two passphrases are not the same.';

  @override
  String get syJoinTitle => 'Join your synced data';

  @override
  String get syJoinBody =>
      'This account already syncs from another device. Unlock its data:';

  @override
  String get syRecoveryKey => 'Recovery key';

  @override
  String get syRecoveryKeyHint => 'The 24 words, separated by spaces';

  @override
  String get syJoinWhat => 'And the data already on this device?';

  @override
  String get syJoinMerge => 'Add it to the synced data (recommended)';

  @override
  String get syJoinMergeHint =>
      'Both are kept: this device\'s data and the account\'s.';

  @override
  String get syJoinReplace => 'Use only the synced data';

  @override
  String get syJoinReplaceHint =>
      'This device\'s data is saved to a file first, then replaced. You can undo this.';

  @override
  String get syJoin => 'Join';

  @override
  String get syTurnedOn => 'Sync is on.';

  @override
  String get syJoined => 'This device now syncs with your account.';

  @override
  String get syExportSaved =>
      'This device\'s earlier data was saved to a file.';

  @override
  String get syExportNotSaved =>
      'This device\'s earlier data was not saved to a file. You can still undo joining.';

  @override
  String syProblem(String problem) {
    String _temp0 = intl.Intl.selectLogic(
      problem,
      {
        'offline':
            'Can\'t reach the server. Check your connection and try again.',
        'signedOut': 'You are signed out. Sign in again in Profiles.',
        'notYours': 'This account can\'t sync this profile.',
        'recoveryKeyNotConfirmed':
            'Those words don\'t match. Check the words at those positions.',
        'recoveryKeyInvalid': 'That isn\'t a valid recovery key.',
        'wrongRecoveryKey':
            'That recovery key doesn\'t open this account\'s data.',
        'wrongPassphrase':
            'That passphrase doesn\'t open this account\'s data.',
        'passphraseTooShort': 'Use at least 12 characters.',
        'passphraseTooCommon': 'That passphrase is too common. Choose another.',
        'alreadyOn': 'Sync is already on.',
        'notOn': 'Sync is off.',
        'nothingToUndo': 'There is nothing to undo.',
        'reviewGone': 'This was already closed, or its item is gone.',
        'other': 'Something went wrong. Try again.',
      },
    );
    return '$_temp0';
  }

  @override
  String get spSpaces => 'Spaces';

  @override
  String get spPersonal => 'Personal';

  @override
  String get spNewSpace => 'New space…';

  @override
  String get spJoinSpace => 'Join with a code…';

  @override
  String spChooseSpace(String name) {
    return 'Spaces: $name';
  }

  @override
  String get spUnnamed => 'A shared space';

  @override
  String spRole(String role) {
    String _temp0 = intl.Intl.selectLogic(
      role,
      {
        'owner': 'Owner',
        'editor': 'Editor',
        'viewer': 'Viewer',
        'other': 'Member',
      },
    );
    return '$_temp0';
  }

  @override
  String spPeople(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n people',
      one: '1 person',
    );
    return '$_temp0';
  }

  @override
  String get spViewOnly => 'View only';

  @override
  String get spLeftCopy => 'A read-only copy: you are no longer in this space';

  @override
  String get spLeftExport =>
      'You are no longer in this space. Export a copy, then remove it.';

  @override
  String spBarLabel(String name, String details) {
    return '$name, $details. Space details';
  }

  @override
  String get spSpaceName => 'Name of the space';

  @override
  String get spCreate => 'Create';

  @override
  String get spCreated =>
      'The space is ready. Invite someone from its details.';

  @override
  String get spJoinTitle => 'Join a space';

  @override
  String get spJoinHint =>
      'The code or the lifeflow://join/ link you were given';

  @override
  String get spJoinNameHint => 'How the others in the space will know you';

  @override
  String get spJoinNameNeeded =>
      'Type your name: the others in the space will know you by it.';

  @override
  String get spLook => 'Look';

  @override
  String spInvitedAs(String role) {
    return 'You are invited as $role.';
  }

  @override
  String get spJoinApproveNote =>
      'The owner lets you in after you ask. Until then you see nothing of the space.';

  @override
  String get spJoinAtOnceNote => 'You are in as soon as you join.';

  @override
  String get spRulesTitle => 'The space\'s rules';

  @override
  String spLeaveRuleText(String rule) {
    String _temp0 = intl.Intl.selectLogic(
      rule,
      {
        'disappear':
            'If you leave or are removed, the space disappears from your devices.',
        'disappearWithExport':
            'If you leave or are removed, you may export a copy first; then it disappears from your devices.',
        'keepReadOnly':
            'If you leave or are removed, you keep a read-only copy of what was there.',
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
        'ownerOnly': 'Only the owner can export the space.',
        'everyMember': 'Every member can export the space.',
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
        'approve': 'The owner approves who joins.',
        'joinAtOnce': 'People join at once with a code.',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String get spCannotEnforce =>
      'LifeFlow keeps these rules, but anyone in the space can read everything while they are in it, and can take screenshots or copy it by hand.';

  @override
  String get spJoin => 'Join';

  @override
  String get spAskedToJoin => 'You asked to join. The owner lets you in.';

  @override
  String get spJoined => 'You are in the space.';

  @override
  String spProblem(String problem) {
    String _temp0 = intl.Intl.selectLogic(
      problem,
      {
        'notSignedIn': 'Sign in to an account first (Profiles).',
        'syncOff':
            'Turn sync on first (Settings → Sync): it carries the keys of your spaces.',
        'offline':
            'Can\'t reach the server. Check your connection and try again.',
        'notAllowed': 'Your role in this space does not allow that.',
        'noSuchInvitation':
            'That code is not valid: it was used, cancelled or has expired.',
        'alreadyMember': 'You are already in this space.',
        'spaceFull': 'This space already has 10 members.',
        'tooManySpaces': 'You are already in 10 spaces.',
        'ownerMustHandOver': 'Make someone else the owner before you leave.',
        'changedSinceShown': 'Something changed since you looked. Look again.',
        'cannotMove': 'This cannot move.',
        'exportNotAllowed':
            'The space\'s export rule does not allow you to export it.',
        'other': 'Something went wrong. Try again.',
      },
    );
    return '$_temp0';
  }

  @override
  String get spDetails => 'Space details';

  @override
  String get spRename => 'Rename the space';

  @override
  String get spYourName => 'Your name in this space';

  @override
  String get spYourNameHint => 'Shown to the other members';

  @override
  String get spMembers => 'Members';

  @override
  String get spWaiting => 'Asks to join';

  @override
  String get spApprove => 'Let in';

  @override
  String get spTurnDown => 'Turn down';

  @override
  String get spRemove => 'Remove from the space';

  @override
  String spRemoveConfirm(String name) {
    return 'Remove $name? They can no longer open the space; what stays on their devices is the space\'s leaving rule.';
  }

  @override
  String spMakeRole(String role) {
    return 'Make $role';
  }

  @override
  String get spHandOver => 'Make the owner';

  @override
  String spHandOverConfirm(String name) {
    return 'Make $name the owner? You become an editor.';
  }

  @override
  String spYou(String name) {
    return '$name (you)';
  }

  @override
  String get spSomeone => 'A member';

  @override
  String spMemberActions(String name) {
    return 'Actions for $name';
  }

  @override
  String get spInvite => 'Invite someone';

  @override
  String get spInviteRole => 'As';

  @override
  String get spInviteKind => 'How they get in';

  @override
  String get spInviteApprove => 'I approve who joins';

  @override
  String get spInviteAtOnce => 'Join at once';

  @override
  String get spInviteAtOnceWarning =>
      'Anyone who gets this code before it is used can join. Send it only to the person.';

  @override
  String get spInviteMake => 'Make the invitation';

  @override
  String get spInviteReady => 'Send this to the person, by any messenger';

  @override
  String get spInviteCode => 'Code';

  @override
  String get spInviteLink => 'Link';

  @override
  String get spCopy => 'Copy';

  @override
  String get spCopied => 'Copied.';

  @override
  String get spInviteQr => 'QR code of the invitation';

  @override
  String get spInviteOnce => 'For one person, valid for 7 days.';

  @override
  String get spOpenInvitations => 'Open invitations';

  @override
  String spInvitationLine(String role, String kind, String date) {
    return '$role · $kind · until $date';
  }

  @override
  String get spCancelInvitation => 'Cancel the invitation';

  @override
  String get spRules => 'Rules';

  @override
  String get spRuleLeave => 'When someone leaves';

  @override
  String spRuleLeaveOption(String rule) {
    String _temp0 = intl.Intl.selectLogic(
      rule,
      {
        'disappear': 'The space disappears',
        'disappearWithExport': 'They may export first',
        'keepReadOnly': 'They keep a read-only copy',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String get spRuleExport => 'Who can export';

  @override
  String spRuleExportOption(String rule) {
    String _temp0 = intl.Intl.selectLogic(
      rule,
      {
        'ownerOnly': 'Only the owner',
        'everyMember': 'Every member',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String get spRuleInvite => 'Invitations by default';

  @override
  String spRulesChanged(String name) {
    return 'The owner changed the rules of $name.';
  }

  @override
  String get spGotIt => 'Got it';

  @override
  String get spExport => 'Export a copy';

  @override
  String get spExported => 'Saved.';

  @override
  String get spLeave => 'Leave the space';

  @override
  String spLeaveConfirm(String name) {
    return 'Leave $name?';
  }

  @override
  String get spDelete => 'Delete the space for everyone';

  @override
  String spDeleteConfirm(String name) {
    return 'Delete $name for everyone? Nobody can open it any more.';
  }

  @override
  String get spForget => 'Remove this copy';

  @override
  String get spMoveTo => 'Move to a space…';

  @override
  String get spMoveOut => 'Move to Personal…';

  @override
  String get spPickSpace => 'Move to which space?';

  @override
  String spMoveTitle(String name) {
    return 'Move to $name?';
  }

  @override
  String spMoveBody(String name) {
    return 'Everyone in $name will see:';
  }

  @override
  String get spMoveOutBody =>
      'It leaves the space: for the others it is like a delete. It moves:';

  @override
  String get spMoveNotes => 'Its notes';

  @override
  String get spMoveDates => 'Its dates and repeats';

  @override
  String spMoveMore(int n) {
    return 'and $n more';
  }

  @override
  String get spMoveStays => 'Reminders and tracking stay with you.';

  @override
  String get spMove => 'Move';

  @override
  String get spMoved => 'Moved.';

  @override
  String spCannotMove(String reason) {
    return 'This cannot move: $reason';
  }

  @override
  String get spAssignedTo => 'Assigned to';

  @override
  String get spNobody => 'Nobody';

  @override
  String get spAssignedToMe => 'Assigned to me';

  @override
  String spChangedBy(String name, String time) {
    return 'Changed by $name, $time';
  }

  @override
  String get spSpaceDetails => 'Details';

  @override
  String get spNoSpaces => 'Spaces are not available in this build.';

  @override
  String get spSyncNow => 'Sync now';

  @override
  String get navDocuments => 'Documents';

  @override
  String get docNew => 'New document';

  @override
  String get docNewSub => 'New subdocument';

  @override
  String get docTitleLabel => 'Title';

  @override
  String get docUntitled => 'Untitled';

  @override
  String get docSearchHint => 'Search documents and tasks';

  @override
  String get docEmpty =>
      'No documents yet. Add one with +, then type [[ in it to link another.';

  @override
  String get docTrash => 'Trash';

  @override
  String get docTrashEmpty => 'The trash is empty.';

  @override
  String get docLoading => 'Loading documents';

  @override
  String get docCouldNotLoad => 'Could not load the documents.';

  @override
  String docNoResults(String query) {
    return 'Nothing found for “$query”.';
  }

  @override
  String get docResultsDocuments => 'Documents';

  @override
  String get docResultsTasks => 'Tasks';

  @override
  String get docMoveUnder => 'Move under…';

  @override
  String get docPickParent => 'Move under';

  @override
  String get docTopLevel => 'At the top';

  @override
  String get docHistory => 'History';

  @override
  String get docLinkItem => 'Link to a task or goal…';

  @override
  String get docSaved => 'Saved';

  @override
  String get docSaving => 'Saving…';

  @override
  String get docUnsaved => 'Not saved yet';

  @override
  String get docViewOnly => 'View only';

  @override
  String get docTitleEdit => 'Edit the title';

  @override
  String get docTitleDone => 'Done with the title';

  @override
  String get docStopReading => 'Stop reading aloud';

  @override
  String get docLinksMenu => 'Backlinks and linked items';

  @override
  String get docInTrash =>
      'This document is in the trash. Restore it to change it.';

  @override
  String get docUnreadable =>
      'This document cannot be shown: it was written by a newer version of LifeFlow, or it is damaged. Its history may hold a version that opens.';

  @override
  String get docGone => 'This document is not here any more.';

  @override
  String get docBacklinks => 'Backlinks';

  @override
  String get docNoBacklinks => 'No document links here yet.';

  @override
  String get docLinked => 'Linked';

  @override
  String get docNoLinked => 'Not linked to a task, an event or a goal.';

  @override
  String docLinksSummary(int backlinks, int linked) {
    String _temp0 = intl.Intl.pluralLogic(
      backlinks,
      locale: localeName,
      other: '$backlinks backlinks',
      one: '1 backlink',
      zero: 'No backlinks',
    );
    String _temp1 = intl.Intl.pluralLogic(
      linked,
      locale: localeName,
      other: '$linked linked',
      one: '1 linked',
      zero: 'nothing linked',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get docUnlink => 'Unlink';

  @override
  String docRevision(int version) {
    return 'Version $version';
  }

  @override
  String get docReasonSave => 'Saved';

  @override
  String get docReasonConflict => 'Kept from a change on two devices';

  @override
  String get docReasonRestore => 'An earlier version restored';

  @override
  String docRevisionMeta(String reason, String when, String who) {
    return '$reason · $when · $who';
  }

  @override
  String get docByYou => 'you';

  @override
  String docOnDevice(String who, String device) {
    return '$who, on $device';
  }

  @override
  String get docRestoreVersion => 'Restore this version';

  @override
  String get docRestored => 'Restored as a new version.';

  @override
  String get docVersionUnreadable => 'This version cannot be shown.';

  @override
  String get docLinkPickerTitle => 'Link to a document';

  @override
  String get docLinkPickerHint => 'Find a document';

  @override
  String docCreateNamed(String title) {
    return 'Create “$title”';
  }

  @override
  String docLinkInTrash(String title) {
    return '“$title” is in the trash. Restore it to open it.';
  }

  @override
  String get docLinkMissing =>
      'This link points to a document that is not here.';

  @override
  String docLinkCopied(String url) {
    return 'Copied the address $url';
  }

  @override
  String get docAttach => 'Attach a file';

  @override
  String docFileTooLarge(String size) {
    return 'This file is larger than $size.';
  }

  @override
  String get docFileNotKept => 'The file could not be kept.';

  @override
  String docFileElsewhere(String name, String size) {
    return 'On another device · $name · $size';
  }

  @override
  String docFileUnreadable(String name) {
    return 'Cannot be read · $name';
  }

  @override
  String docFileHere(String name, String size) {
    return '$name · $size';
  }

  @override
  String get docFileSaveCopy => 'Save a copy';

  @override
  String docFileSaved(String name) {
    return 'Saved a copy of $name.';
  }

  @override
  String docTrashed(String title) {
    return '“$title” and its subdocuments are in the trash.';
  }

  @override
  String get docItemDocuments => 'Documents';

  @override
  String get docPickItemTitle => 'Link to a task or goal';

  @override
  String get docPickItemHint => 'Find a task';

  @override
  String get docGoalsHeader => 'Goals';

  @override
  String docItemType(String type) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'task': 'Task',
        'event': 'Event',
        'goal': 'Goal',
        'other': 'Item',
      },
    );
    return '$_temp0';
  }

  @override
  String get docItemMissing => 'Not here any more';

  @override
  String get docItemTrashed => 'In the trash';

  @override
  String get docItemDone => 'Done';

  @override
  String get docItemCancelled => 'Cancelled';

  @override
  String get docPlaceholder => 'Write here. Type [[ to link a document.';

  @override
  String get docToolParagraph => 'Text';

  @override
  String get docToolHeading1 => 'Heading 1';

  @override
  String get docToolHeading2 => 'Heading 2';

  @override
  String get docToolHeading3 => 'Heading 3';

  @override
  String get docToolBullet => 'Bulleted list';

  @override
  String get docToolNumbered => 'Numbered list';

  @override
  String get docToolTodo => 'To-do';

  @override
  String get docToolQuote => 'Quote';

  @override
  String get docToolCode => 'Code block';

  @override
  String get docToolBold => 'Bold';

  @override
  String get docToolItalic => 'Italic';

  @override
  String get docToolUnderline => 'Underline';

  @override
  String get docToolStrike => 'Strikethrough';

  @override
  String get docToolInlineCode => 'Code';

  @override
  String get docToolLink => 'Link to a document';

  @override
  String get docToolIndent => 'Indent';

  @override
  String get docToolOutdent => 'Outdent';

  @override
  String get docToolUndo => 'Undo';

  @override
  String get docToolRedo => 'Redo';

  @override
  String get docChangedElsewhere =>
      'This document also changed on another device while you were writing. Both versions are in its history.';

  @override
  String get docOpenAgain => 'Open again';

  @override
  String pdfOpen(String name) {
    return 'Open $name';
  }

  @override
  String get pdfFind => 'Find in the PDF';

  @override
  String get pdfFindHint => 'Find';

  @override
  String pdfMatchOf(int index, int count) {
    return '$index of $count';
  }

  @override
  String get pdfNoMatches => 'No matches';

  @override
  String pdfMatchCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count matches',
      one: '1 match',
    );
    return '$_temp0';
  }

  @override
  String get pdfFinding => 'Finding…';

  @override
  String get pdfPreviousMatch => 'Previous match';

  @override
  String get pdfNextMatch => 'Next match';

  @override
  String get pdfCloseFind => 'Close find';

  @override
  String get pdfZoomIn => 'Zoom in';

  @override
  String get pdfZoomOut => 'Zoom out';

  @override
  String get pdfPreviousPage => 'Previous page';

  @override
  String get pdfNextPage => 'Next page';

  @override
  String pdfPageOf(int page, int count) {
    return 'Page $page of $count';
  }

  @override
  String get pdfCopy => 'Copy the selected text';

  @override
  String get pdfCopied => 'Copied the selected text.';

  @override
  String get pdfCopyNotAllowed => 'This PDF does not allow copying its text.';

  @override
  String get pdfPasswordTitle => 'Password';

  @override
  String pdfPasswordPrompt(String name) {
    return '“$name” is protected by a password.';
  }

  @override
  String get pdfPasswordWrong => 'That password is not right. Try again.';

  @override
  String get pdfPasswordOpen => 'Open';

  @override
  String get pdfNeedsPassword => 'This PDF opens only with its password.';

  @override
  String get pdfCannotOpen => 'This PDF cannot be opened. It may be damaged.';

  @override
  String get pdfTryAgain => 'Try again';

  @override
  String get docResultsFiles => 'In PDF files';

  @override
  String docFileHitTitle(String name, int page) {
    return '$name, page $page';
  }

  @override
  String docFileHitIn(String title) {
    return 'In “$title”';
  }

  @override
  String get docReadAloud => 'Read aloud';

  @override
  String get ttsPlay => 'Read';

  @override
  String get ttsPause => 'Pause';

  @override
  String get ttsClose => 'Stop reading';

  @override
  String get ttsPrevious => 'Previous sentence';

  @override
  String get ttsNext => 'Next sentence';

  @override
  String ttsSentenceOf(int n, int count) {
    return 'Sentence $n of $count';
  }

  @override
  String get ttsSpeed => 'Speed';

  @override
  String ttsSpeedValue(String speed) {
    return '$speed×';
  }

  @override
  String get ttsVoice => 'Voice';

  @override
  String ttsVoiceItem(String name, String locale) {
    return '$name ($locale)';
  }

  @override
  String ttsLanguage(String language) {
    String _temp0 = intl.Intl.selectLogic(
      language,
      {
        'vi': 'Vietnamese',
        'en': 'English',
        'other': 'this language',
      },
    );
    return '$_temp0';
  }

  @override
  String ttsNoVoiceFor(String language) {
    return 'This device has no $language voice. You can pick another voice.';
  }

  @override
  String get ttsAddVoiceWindows =>
      'To add one: Windows Settings → Time & language → Speech → Add voices.';

  @override
  String get ttsAddVoiceAndroid =>
      'To add one: Android Settings → Text-to-speech output, then install the voice data of the speech engine (for example Speech Services by Google).';

  @override
  String get ttsNoVoices => 'This device has no voices for reading aloud.';

  @override
  String get ttsNothingToRead => 'There is no text to read in this document.';

  @override
  String get ttsCouldNotRead =>
      'The voice stopped: it could not read this sentence.';

  @override
  String get ttsLoading => 'Finding the voices…';

  @override
  String get aiAssistant => 'Assistant';

  @override
  String get aiPlanMyDay => 'Plan my day';

  @override
  String get aiFixConflicts => 'Fix conflicts';

  @override
  String get aiPlanThisDay => 'Plan this day with the assistant';

  @override
  String get aiAskAssistant => 'Ask the assistant';

  @override
  String aiDayLabel(String date) {
    return 'Day: $date';
  }

  @override
  String get aiChangeDay => 'Change the day';

  @override
  String get aiYourNote => 'Anything to add? (optional)';

  @override
  String get aiWorking => 'The assistant is working…';

  @override
  String get aiStop => 'Stop';

  @override
  String get aiApprove => 'Approve';

  @override
  String get aiApproveAll => 'Approve all';

  @override
  String get aiDismiss => 'Dismiss';

  @override
  String get aiRegenerate => 'Regenerate';

  @override
  String get aiStatusProposed => 'Proposed';

  @override
  String get aiStatusApplied => 'Applied';

  @override
  String get aiStatusStale => 'Out of date: something changed since';

  @override
  String get aiStatusFailed => 'Could not be applied';

  @override
  String get aiStatusDismissed => 'Dismissed';

  @override
  String get aiNothingChangesUntil => 'Nothing changes until you approve it.';

  @override
  String get aiNothingToPlan =>
      'There is no open task without a time to plan that day.';

  @override
  String get aiNoConflicts => 'No conflicts that day.';

  @override
  String get aiNothingPlaced => 'The assistant placed nothing.';

  @override
  String get aiDeclinedNoEngine =>
      'Set up a model first: Settings → Assistant.';

  @override
  String get aiDeclinedPrivacy =>
      'No model you allowed may receive this data, so nothing was sent.';

  @override
  String get aiDeclinedSpace =>
      'The assistant works in your personal space only.';

  @override
  String get aiFailNotReady =>
      'The model is not ready. Check Settings → Assistant.';

  @override
  String get aiFailUnauthorized => 'The provider refused the key.';

  @override
  String get aiFailRateLimited =>
      'The provider asks to wait a moment. Try again later.';

  @override
  String get aiFailNetwork => 'No connection to the provider.';

  @override
  String get aiFailCap =>
      'This would go over your monthly token limit, so it was not sent.';

  @override
  String get aiFailRefused => 'The model declined to answer.';

  @override
  String get aiFailMalformed =>
      'The model\'s answer could not be read. Try again.';

  @override
  String get aiFailStopped => 'Stopped.';

  @override
  String aiFailOther(String reason) {
    return 'Something went wrong: $reason';
  }

  @override
  String aiUnplaced(String names) {
    return 'No room that day for: $names';
  }

  @override
  String aiViaDevice(String model) {
    return 'On this device · $model';
  }

  @override
  String aiViaCloud(String model) {
    return 'Cloud · $model';
  }

  @override
  String get aiConsentTitle => 'Send to the cloud model?';

  @override
  String get aiConsentBody =>
      'These items are private. They are sent to the cloud model only if you agree, for this request only.';

  @override
  String get aiConsentWaiting => 'Waiting for your consent';

  @override
  String get aiConsentLeftOut => 'Never sent (not allowed)';

  @override
  String get aiConsentSend => 'Send';

  @override
  String get aiConsentWithout => 'Send without these';

  @override
  String get aiClassPublic => 'Public';

  @override
  String get aiClassPersonal => 'Personal';

  @override
  String get aiClassConfidential => 'Private';

  @override
  String get aiClassRestricted => 'Health or secret';

  @override
  String get aiHistory => 'History';

  @override
  String get aiNoHistory => 'No conversations yet.';

  @override
  String get navArchive => 'Archive';

  @override
  String get navTrash => 'Trash';

  @override
  String get shelfArchive => 'Archive';

  @override
  String get shelfInside => 'What is inside';

  @override
  String get shelfUnarchive => 'Unarchive';

  @override
  String shelfArchived(String title) {
    return '“$title” archived';
  }

  @override
  String shelfUnarchived(String title) {
    return '“$title” is back';
  }

  @override
  String get shelfArchiveEmpty =>
      'Nothing is archived. Archive what you are done with: it is put away, not deleted.';

  @override
  String get shelfTrashEmpty => 'The trash is empty.';

  @override
  String get shelfAll => 'All';

  @override
  String get shelfTasks => 'Tasks';

  @override
  String get shelfLists => 'Lists';

  @override
  String get shelfEvents => 'Events';

  @override
  String get shelfDocuments => 'Documents';

  @override
  String shelfContents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'and $count more',
      one: 'and 1 more',
    );
    return '$_temp0';
  }

  @override
  String shelfIn(String place) {
    return 'in $place';
  }

  @override
  String shelfWhenArchived(String date) {
    return 'Archived $date';
  }

  @override
  String shelfWhenTrashed(String date) {
    return 'Trashed $date';
  }

  @override
  String get shelfMoveToTrash => 'Move to trash';

  @override
  String get shelfRestore => 'Restore';

  @override
  String shelfRestored(String title) {
    return '“$title” restored';
  }

  @override
  String get shelfDeleteForever => 'Delete forever';

  @override
  String get shelfDeleteTitle => 'Delete for good?';

  @override
  String shelfDeleteBody(String title) {
    return '“$title” and what went with it will be deleted for good, on this device and on your others. This cannot be undone.';
  }

  @override
  String get shelfDeletedForever => 'Deleted for good';

  @override
  String get shelfEmptyTrash => 'Empty trash';

  @override
  String shelfEmptyTrashBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0 in the trash will be deleted for good, on this device and on your others. This cannot be undone.';
  }

  @override
  String shelfTrashEmptied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items deleted for good',
      one: '1 item deleted for good',
    );
    return '$_temp0';
  }

  @override
  String get shelfKeepFor => 'Keep trashed items for';

  @override
  String get shelfKeepHelp => 'After that they are deleted for good.';

  @override
  String shelfDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String get shelfNever => 'Until I empty the trash';

  @override
  String get shelfShowScheduled =>
      'Show archived items on the Calendar and Timeline';

  @override
  String get shelfShowScheduledHelp =>
      'Archived tasks and events that are scheduled keep their place there. Off: they are hidden.';

  @override
  String get navAssistant => 'Assistant';

  @override
  String get aiChatHint =>
      'Ask about your plans and documents, or ask for a change';

  @override
  String get aiChatSend => 'Send';

  @override
  String get aiNewChat => 'New chat';

  @override
  String get aiChatIntro =>
      'Ask about your tasks, events and documents in all your spaces. The assistant can also propose changes to the tasks of your personal space. Nothing changes until you approve it.';

  @override
  String get aiNotAvailable =>
      'The assistant is not available in this version of the app.';

  @override
  String get aiSettingsMenu => 'Assistant settings';

  @override
  String get aiYou => 'You';

  @override
  String get aiDeleteSession => 'Delete the conversation';

  @override
  String get aiSessionDeleted => 'Conversation moved to the trash';

  @override
  String get aiAskTitle => 'Ask about this document';

  @override
  String get aiAskHint => 'Your question';

  @override
  String get aiAsk => 'Ask';

  @override
  String get aiSettingsHint =>
      'Models on this device, a cloud model, the hours of a plan';

  @override
  String get aiLocalModels => 'Models on this device';

  @override
  String get aiRecommended => 'Recommended';

  @override
  String get aiSlowHere => 'Slow on this device: not recommended';

  @override
  String aiModelFacts(String size, String license, String memory) {
    return '$size · $license · about $memory GB of memory';
  }

  @override
  String get aiDownload => 'Download';

  @override
  String aiDownloading(int percent) {
    return 'Downloading… $percent%';
  }

  @override
  String get aiUse => 'Use';

  @override
  String get aiInUse => 'In use';

  @override
  String get aiDelete => 'Delete';

  @override
  String get aiOwnFile => 'Your own file';

  @override
  String get aiUseModelFile => 'Use a model file (GGUF)';

  @override
  String get aiModelFilePath => 'Path of the GGUF file';

  @override
  String get aiSlowWarningTitle => 'Local models are slow on phones';

  @override
  String get aiSlowWarningBody =>
      'On a phone, even the smallest model takes about 2 minutes to load and up to several minutes per answer. A cloud model with your own key works better here. Download anyway?';

  @override
  String get aiDownloadAnyway => 'Download anyway';

  @override
  String aiDownloadBody(String size) {
    return 'This downloads $size. Use Wi-Fi if you can.';
  }

  @override
  String get aiPreferred => 'Try first';

  @override
  String get aiEngineDevice => 'The model on this device';

  @override
  String get aiEngineCloud => 'The cloud model';

  @override
  String get aiCloud => 'Cloud model';

  @override
  String get aiCloudOn => 'Use a cloud model';

  @override
  String get aiCloudOnHint =>
      'Off by default. Private items are sent only with your consent; health data never.';

  @override
  String get aiProvider => 'Provider';

  @override
  String get aiAddress => 'Address (https://…)';

  @override
  String get aiKey => 'API key';

  @override
  String get aiKeySaved => 'A key is saved for this provider';

  @override
  String get aiNoKey => 'No key saved for this provider';

  @override
  String get aiSaveKey => 'Save the key';

  @override
  String get aiForgetKey => 'Forget the key';

  @override
  String get aiModel => 'Model';

  @override
  String get aiLoadModels => 'Load the models';

  @override
  String get aiCap => 'Monthly token limit (empty: none)';

  @override
  String aiUsed(int count) {
    return '$count tokens used this month';
  }

  @override
  String get aiHours => 'Hours of a day plan';

  @override
  String get aiFrom => 'From';

  @override
  String get aiTo => 'To';

  @override
  String get aiLanguage => 'Language of plans';

  @override
  String get aiLangVi => 'Tiếng Việt';

  @override
  String get aiLangEn => 'English';

  @override
  String get aiSaved => 'Saved';

  @override
  String aiModelsFailed(String reason) {
    return 'The models could not be loaded: $reason';
  }

  @override
  String aiDownloadFailed(String reason) {
    return 'The download failed: $reason';
  }

  @override
  String get aiNotGguf => 'This is not a GGUF model file.';

  @override
  String get extraOtherTimes => 'Other times';

  @override
  String get extraNone => 'No other times';

  @override
  String get extraAdd => 'Add another time…';

  @override
  String extraAddTitle(String title) {
    return 'Another time for $title';
  }

  @override
  String extraChangeTitle(String title) {
    return 'Change this time of $title';
  }

  @override
  String get extraChange => 'Change this time…';

  @override
  String get extraEditRepeat => 'Edit this repeat…';

  @override
  String get extraRemove => 'Remove this time';

  @override
  String get extraRemoveAll => 'Remove all of these times';

  @override
  String extraRemoveTooltip(String what) {
    return 'Remove $what';
  }

  @override
  String get extraAnother => 'Another time';

  @override
  String get extraMove => 'Move this time…';

  @override
  String get extraUndoChange => 'Undo the change to this time';

  @override
  String aiTerms(String provider) {
    return 'How $provider uses your data (its terms)';
  }

  @override
  String get aiTermsCopied => 'Link copied: open it in your browser';

  @override
  String get calScheduleEvent => 'Schedule an event here…';

  @override
  String get calPickEvent => 'Schedule which event?';

  @override
  String get calFilterTitle => 'Filter by title';

  @override
  String get calNoTasks => 'There are no tasks yet.';

  @override
  String get calNoEvents =>
      'There is no event to schedule. A cancelled event must be un-cancelled first.';

  @override
  String get calNoMatch => 'Nothing matches.';

  @override
  String spSpaceNow(String name) {
    return 'Space: $name';
  }

  @override
  String get spCollapse => 'Collapse the spaces';

  @override
  String get docToolColor => 'Text colour';

  @override
  String get docToolHighlight => 'Highlight';

  @override
  String get docColorNone => 'No colour';

  @override
  String get docHighlightNone => 'No highlight';

  @override
  String get colRed => 'Red';

  @override
  String get colOrange => 'Orange';

  @override
  String get colGreen => 'Green';

  @override
  String get colBlue => 'Blue';

  @override
  String get colPurple => 'Purple';

  @override
  String get colGrey => 'Grey';

  @override
  String get colYellow => 'Yellow';

  @override
  String get colPink => 'Pink';

  @override
  String get docKeepReading => 'Keep reading';

  @override
  String get docAdd => 'Add';

  @override
  String get language => 'Language';

  @override
  String get languageSystem => 'System language';

  @override
  String get languageSystemHint =>
      'Uses the language of this device when LifeFlow has it, and English when it does not.';

  @override
  String get languageChoose => 'Choose a language';

  @override
  String get languageNote =>
      'Some parts of the app are not translated yet and stay in English.';

  @override
  String get docViewAs => 'View as';

  @override
  String get docViewList => 'List';

  @override
  String get docViewGrid => 'Grid';

  @override
  String docSubCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count subdocuments',
      one: '1 subdocument',
    );
    return '$_temp0';
  }

  @override
  String get docGridUp => 'Up one level';

  @override
  String get docGridFolderEmpty => 'There are no subdocuments here.';

  @override
  String docCardLabel(String title, String date) {
    return '$title, $date';
  }

  @override
  String get docAddPdf => 'Add a PDF';

  @override
  String get docAddPdfHint => 'A document with the file in it';

  @override
  String docNotPdf(String name) {
    return '$name is not a PDF file.';
  }

  @override
  String get docPdfNotAttached =>
      'The document was made, but the PDF could not be put in it.';

  @override
  String get docOpenLinked => 'Open';

  @override
  String get docPreviewEmpty => 'This document is empty.';

  @override
  String get docPreviewMore => 'The document goes on.';

  @override
  String get docPreviewOpenHint =>
      'Open it to read all of it, or keep reading here.';

  @override
  String get spExpand => 'Show the spaces';

  @override
  String get calDoneReopens => 'Done · scheduling it opens it again';

  @override
  String get calCancelledEvent => 'Cancelled · un-cancel it first';
}
