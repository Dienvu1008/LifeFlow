import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fi.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_nb.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_sv.dart';
import 'app_localizations_th.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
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
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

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
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fi'),
    Locale('fr'),
    Locale('ja'),
    Locale('ko'),
    Locale('nb'),
    Locale('pt'),
    Locale('ru'),
    Locale('sv'),
    Locale('th'),
    Locale('vi'),
    Locale('zh')
  ];

  /// No description provided for @profiles.
  ///
  /// In en, this message translates to:
  /// **'Profiles'**
  String get profiles;

  /// No description provided for @couldNotLoadProfiles.
  ///
  /// In en, this message translates to:
  /// **'Could not load profiles.'**
  String get couldNotLoadProfiles;

  /// No description provided for @profilesOnThisDevice.
  ///
  /// In en, this message translates to:
  /// **'Profiles on this device'**
  String get profilesOnThisDevice;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get active;

  /// No description provided for @signInToOpen.
  ///
  /// In en, this message translates to:
  /// **'Sign in to open'**
  String get signInToOpen;

  /// No description provided for @switchLabel.
  ///
  /// In en, this message translates to:
  /// **'Switch'**
  String get switchLabel;

  /// No description provided for @deleteValue.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{value}\"?'**
  String deleteValue(Object value);

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @deleteProfile.
  ///
  /// In en, this message translates to:
  /// **'Delete profile'**
  String get deleteProfile;

  /// No description provided for @loadingProfiles.
  ///
  /// In en, this message translates to:
  /// **'Loading profiles'**
  String get loadingProfiles;

  /// No description provided for @deleteValue2.
  ///
  /// In en, this message translates to:
  /// **'Delete {value}'**
  String deleteValue2(Object value);

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @system.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get system;

  /// No description provided for @light.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get light;

  /// No description provided for @dark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get dark;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @tasks.
  ///
  /// In en, this message translates to:
  /// **'Tasks'**
  String get tasks;

  /// No description provided for @movingATaskWithSubtasksTo.
  ///
  /// In en, this message translates to:
  /// **'Moving a task with subtasks to the trash'**
  String get movingATaskWithSubtasksTo;

  /// No description provided for @keptSubtasksMoveUpOneLevel.
  ///
  /// In en, this message translates to:
  /// **'Kept subtasks move up one level.'**
  String get keptSubtasksMoveUpOneLevel;

  /// No description provided for @thisSettingCouldNotBeLoaded.
  ///
  /// In en, this message translates to:
  /// **'This setting could not be loaded.'**
  String get thisSettingCouldNotBeLoaded;

  /// No description provided for @askEveryTime.
  ///
  /// In en, this message translates to:
  /// **'Ask every time'**
  String get askEveryTime;

  /// No description provided for @moveTheSubtasksToTheTrash.
  ///
  /// In en, this message translates to:
  /// **'Move the subtasks to the trash too'**
  String get moveTheSubtasksToTheTrash;

  /// No description provided for @keepTheSubtasks.
  ///
  /// In en, this message translates to:
  /// **'Keep the subtasks'**
  String get keepTheSubtasks;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @openSourceLicenses.
  ///
  /// In en, this message translates to:
  /// **'Open-source licenses'**
  String get openSourceLicenses;

  /// No description provided for @theLicensesOfTheSoftwareLifeflow.
  ///
  /// In en, this message translates to:
  /// **'The licenses of the software LifeFlow is built with.'**
  String get theLicensesOfTheSoftwareLifeflow;

  /// No description provided for @calendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get calendar;

  /// No description provided for @theseSettingsCouldNotBeLoaded.
  ///
  /// In en, this message translates to:
  /// **'These settings could not be loaded.'**
  String get theseSettingsCouldNotBeLoaded;

  /// No description provided for @weekStartsOn.
  ///
  /// In en, this message translates to:
  /// **'Week starts on'**
  String get weekStartsOn;

  /// No description provided for @monday.
  ///
  /// In en, this message translates to:
  /// **'Monday'**
  String get monday;

  /// No description provided for @sunday.
  ///
  /// In en, this message translates to:
  /// **'Sunday'**
  String get sunday;

  /// No description provided for @newMonthlyRepeatsInAMonth.
  ///
  /// In en, this message translates to:
  /// **'New monthly repeats in a month without that day'**
  String get newMonthlyRepeatsInAMonth;

  /// No description provided for @forExampleThe31stInApril.
  ///
  /// In en, this message translates to:
  /// **'For example the 31st in April. Existing repeats keep their choice.'**
  String get forExampleThe31stInApril;

  /// No description provided for @skipThatMonth.
  ///
  /// In en, this message translates to:
  /// **'Skip that month'**
  String get skipThatMonth;

  /// No description provided for @useTheLastDayOfThe.
  ///
  /// In en, this message translates to:
  /// **'Use the last day of the month'**
  String get useTheLastDayOfThe;

  /// No description provided for @mostItemsInOneView.
  ///
  /// In en, this message translates to:
  /// **'Most items in one view'**
  String get mostItemsInOneView;

  /// No description provided for @settingMaxOccurrences.
  ///
  /// In en, this message translates to:
  /// **'{maxOccurrences}'**
  String settingMaxOccurrences(Object maxOccurrences);

  /// No description provided for @longestRangeInDays.
  ///
  /// In en, this message translates to:
  /// **'Longest range in days'**
  String get longestRangeInDays;

  /// No description provided for @settingMaxWindowDays.
  ///
  /// In en, this message translates to:
  /// **'{maxWindowDays}'**
  String settingMaxWindowDays(Object maxWindowDays);

  /// No description provided for @reminders.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get reminders;

  /// No description provided for @theReminderStatusCouldNotBe.
  ///
  /// In en, this message translates to:
  /// **'The reminder status could not be read.'**
  String get theReminderStatusCouldNotBe;

  /// No description provided for @thisDeviceDoesNotShowReminders.
  ///
  /// In en, this message translates to:
  /// **'This device does not show reminders.'**
  String get thisDeviceDoesNotShowReminders;

  /// No description provided for @notificationsAreOffForLifeflow.
  ///
  /// In en, this message translates to:
  /// **'Notifications are off for LifeFlow'**
  String get notificationsAreOffForLifeflow;

  /// No description provided for @turnLifeflowOnInYourSystem.
  ///
  /// In en, this message translates to:
  /// **'Turn LifeFlow on in your system\'s notification settings to see reminders.'**
  String get turnLifeflowOnInYourSystem;

  /// No description provided for @remindersWillNotShowUntilYou.
  ///
  /// In en, this message translates to:
  /// **'Reminders will not show until you allow them.'**
  String get remindersWillNotShowUntilYou;

  /// No description provided for @allow.
  ///
  /// In en, this message translates to:
  /// **'Allow'**
  String get allow;

  /// No description provided for @remindersAreOn.
  ///
  /// In en, this message translates to:
  /// **'Reminders are on'**
  String get remindersAreOn;

  /// No description provided for @remindersMayArriveAFewMinutes.
  ///
  /// In en, this message translates to:
  /// **'Reminders may arrive a few minutes late'**
  String get remindersMayArriveAFewMinutes;

  /// No description provided for @allowExactRemindersToGetThem.
  ///
  /// In en, this message translates to:
  /// **'Allow exact reminders to get them at the minute.'**
  String get allowExactRemindersToGetThem;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @fromMinToMax.
  ///
  /// In en, this message translates to:
  /// **'From {min} to {max}'**
  String fromMinToMax(Object min, Object max);

  /// No description provided for @account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signIn;

  /// No description provided for @signInIsNotConfiguredIn.
  ///
  /// In en, this message translates to:
  /// **'Sign-in is not configured in this build.'**
  String get signInIsNotConfiguredIn;

  /// No description provided for @signOut2.
  ///
  /// In en, this message translates to:
  /// **'Sign out?'**
  String get signOut2;

  /// No description provided for @moveYourDataToThisAccount.
  ///
  /// In en, this message translates to:
  /// **'Move your data to this account?'**
  String get moveYourDataToThisAccount;

  /// No description provided for @newSpace.
  ///
  /// In en, this message translates to:
  /// **'New space'**
  String get newSpace;

  /// No description provided for @moveMyData.
  ///
  /// In en, this message translates to:
  /// **'Move my data'**
  String get moveMyData;

  /// No description provided for @orUseEmail.
  ///
  /// In en, this message translates to:
  /// **'or use email'**
  String get orUseEmail;

  /// No description provided for @signingIn.
  ///
  /// In en, this message translates to:
  /// **'Signing in'**
  String get signingIn;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @yourData.
  ///
  /// In en, this message translates to:
  /// **'Your data'**
  String get yourData;

  /// No description provided for @exportThisProfile.
  ///
  /// In en, this message translates to:
  /// **'Export this profile'**
  String get exportThisProfile;

  /// No description provided for @restoreFromAFile.
  ///
  /// In en, this message translates to:
  /// **'Restore from a file'**
  String get restoreFromAFile;

  /// No description provided for @undoLastRestore.
  ///
  /// In en, this message translates to:
  /// **'Undo last restore'**
  String get undoLastRestore;

  /// No description provided for @exportThisProfile2.
  ///
  /// In en, this message translates to:
  /// **'Export this profile?'**
  String get exportThisProfile2;

  /// No description provided for @exportLabel.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get exportLabel;

  /// No description provided for @thisFileDiffersFromThisProfile.
  ///
  /// In en, this message translates to:
  /// **'This file differs from this profile'**
  String get thisFileDiffersFromThisProfile;

  /// No description provided for @restoreOnlyInFile.
  ///
  /// In en, this message translates to:
  /// **'Only in the file: {onlyInFile}'**
  String restoreOnlyInFile(Object onlyInFile);

  /// No description provided for @restoreOnlyOnDevice.
  ///
  /// In en, this message translates to:
  /// **'Only on this device: {onlyOnDevice}'**
  String restoreOnlyOnDevice(Object onlyOnDevice);

  /// No description provided for @overwriteEverything.
  ///
  /// In en, this message translates to:
  /// **'Overwrite everything'**
  String get overwriteEverything;

  /// No description provided for @merge.
  ///
  /// In en, this message translates to:
  /// **'Merge'**
  String get merge;

  /// No description provided for @useTheNewerVersion.
  ///
  /// In en, this message translates to:
  /// **'Use the newer version'**
  String get useTheNewerVersion;

  /// No description provided for @addWhatIsOnlyInThe.
  ///
  /// In en, this message translates to:
  /// **'Add what is only in the file'**
  String get addWhatIsOnlyInThe;

  /// No description provided for @someSubtasksWouldNotFit.
  ///
  /// In en, this message translates to:
  /// **'Some subtasks would not fit'**
  String get someSubtasksWouldNotFit;

  /// No description provided for @keepThisDeviceSParents.
  ///
  /// In en, this message translates to:
  /// **'Keep this device\'s parents'**
  String get keepThisDeviceSParents;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @aFocusSessionIsRunning.
  ///
  /// In en, this message translates to:
  /// **'A focus session is running'**
  String get aFocusSessionIsRunning;

  /// No description provided for @endItFirstOnlyOneSession.
  ///
  /// In en, this message translates to:
  /// **'End it first: only one session can run at a time.'**
  String get endItFirstOnlyOneSession;

  /// No description provided for @openIt.
  ///
  /// In en, this message translates to:
  /// **'Open it'**
  String get openIt;

  /// No description provided for @endTheSession.
  ///
  /// In en, this message translates to:
  /// **'End the session?'**
  String get endTheSession;

  /// No description provided for @keepGoing.
  ///
  /// In en, this message translates to:
  /// **'Keep going'**
  String get keepGoing;

  /// No description provided for @pomodoro.
  ///
  /// In en, this message translates to:
  /// **'Pomodoro'**
  String get pomodoro;

  /// No description provided for @stopwatch.
  ///
  /// In en, this message translates to:
  /// **'Stopwatch'**
  String get stopwatch;

  /// No description provided for @countsUpUntilYouEndIt.
  ///
  /// In en, this message translates to:
  /// **'Counts up until you end it.'**
  String get countsUpUntilYouEndIt;

  /// No description provided for @start.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get start;

  /// No description provided for @focus.
  ///
  /// In en, this message translates to:
  /// **'Focus'**
  String get focus;

  /// No description provided for @timeIsUp.
  ///
  /// In en, this message translates to:
  /// **'Time is up'**
  String get timeIsUp;

  /// No description provided for @paused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get paused;

  /// No description provided for @focusedValue.
  ///
  /// In en, this message translates to:
  /// **'Focused {value}'**
  String focusedValue(Object value);

  /// No description provided for @end.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get end;

  /// No description provided for @cancelTheSession.
  ///
  /// In en, this message translates to:
  /// **'Cancel the session?'**
  String get cancelTheSession;

  /// No description provided for @nothingIsRecorded.
  ///
  /// In en, this message translates to:
  /// **'Nothing is recorded.'**
  String get nothingIsRecorded;

  /// No description provided for @keepIt.
  ///
  /// In en, this message translates to:
  /// **'Keep it'**
  String get keepIt;

  /// No description provided for @cancelIt.
  ///
  /// In en, this message translates to:
  /// **'Cancel it'**
  String get cancelIt;

  /// No description provided for @cancelSession.
  ///
  /// In en, this message translates to:
  /// **'Cancel session'**
  String get cancelSession;

  /// No description provided for @yourStopwatchIsStillRunning.
  ///
  /// In en, this message translates to:
  /// **'Your stopwatch is still running'**
  String get yourStopwatchIsStillRunning;

  /// No description provided for @endNow.
  ///
  /// In en, this message translates to:
  /// **'End now'**
  String get endNow;

  /// No description provided for @resume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get resume;

  /// No description provided for @yourPomodoroEndedWhileLifeflowWas.
  ///
  /// In en, this message translates to:
  /// **'Your pomodoro ended while LifeFlow was closed'**
  String get yourPomodoroEndedWhileLifeflowWas;

  /// No description provided for @discard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get discard;

  /// No description provided for @countUntilNow.
  ///
  /// In en, this message translates to:
  /// **'Count until now'**
  String get countUntilNow;

  /// No description provided for @countUntilItEnded.
  ///
  /// In en, this message translates to:
  /// **'Count until it ended'**
  String get countUntilItEnded;

  /// No description provided for @aFocusSessionCouldNotBe.
  ///
  /// In en, this message translates to:
  /// **'A focus session could not be recovered'**
  String get aFocusSessionCouldNotBe;

  /// No description provided for @minutes.
  ///
  /// In en, this message translates to:
  /// **'Minutes'**
  String get minutes;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @endFocus.
  ///
  /// In en, this message translates to:
  /// **'End focus'**
  String get endFocus;

  /// No description provided for @changeAClosedPeriod.
  ///
  /// In en, this message translates to:
  /// **'Change a closed period?'**
  String get changeAClosedPeriod;

  /// No description provided for @changeIt.
  ///
  /// In en, this message translates to:
  /// **'Change it'**
  String get changeIt;

  /// No description provided for @habitPageTitle.
  ///
  /// In en, this message translates to:
  /// **'Habit and target: {taskTitle}'**
  String habitPageTitle(Object taskTitle);

  /// No description provided for @couldNotLoadThisTask.
  ///
  /// In en, this message translates to:
  /// **'Could not load this task.'**
  String get couldNotLoadThisTask;

  /// No description provided for @thisTaskNoLongerExists.
  ///
  /// In en, this message translates to:
  /// **'This task no longer exists.'**
  String get thisTaskNoLongerExists;

  /// No description provided for @trackAsAHabit.
  ///
  /// In en, this message translates to:
  /// **'Track as a habit'**
  String get trackAsAHabit;

  /// No description provided for @eachPeriodIsSavedAsDone.
  ///
  /// In en, this message translates to:
  /// **'Each period is saved as done or missed (or achieved, with a target).'**
  String get eachPeriodIsSavedAsDone;

  /// No description provided for @habitsUsuallyRepeat.
  ///
  /// In en, this message translates to:
  /// **'Habits usually repeat'**
  String get habitsUsuallyRepeat;

  /// No description provided for @withoutARepeatThisHabitHas.
  ///
  /// In en, this message translates to:
  /// **'Without a repeat, this habit has one period.'**
  String get withoutARepeatThisHabitHas;

  /// No description provided for @everyDay.
  ///
  /// In en, this message translates to:
  /// **'Every day'**
  String get everyDay;

  /// No description provided for @addATargetToMeasureProgress.
  ///
  /// In en, this message translates to:
  /// **'Add a target to measure progress.'**
  String get addATargetToMeasureProgress;

  /// No description provided for @iTickIt.
  ///
  /// In en, this message translates to:
  /// **'I tick it'**
  String get iTickIt;

  /// No description provided for @fromMeasurements.
  ///
  /// In en, this message translates to:
  /// **'From measurements'**
  String get fromMeasurements;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @noRunningPeriod.
  ///
  /// In en, this message translates to:
  /// **'No running period'**
  String get noRunningPeriod;

  /// No description provided for @addAPastValue.
  ///
  /// In en, this message translates to:
  /// **'Add a past value'**
  String get addAPastValue;

  /// No description provided for @noEndedPeriodsYet.
  ///
  /// In en, this message translates to:
  /// **'No ended periods yet.'**
  String get noEndedPeriodsYet;

  /// No description provided for @noMeasurementsYet.
  ///
  /// In en, this message translates to:
  /// **'No measurements yet.'**
  String get noMeasurementsYet;

  /// No description provided for @correct.
  ///
  /// In en, this message translates to:
  /// **'Correct…'**
  String get correct;

  /// No description provided for @withdraw.
  ///
  /// In en, this message translates to:
  /// **'Withdraw'**
  String get withdraw;

  /// No description provided for @theDayItCountsFor.
  ///
  /// In en, this message translates to:
  /// **'The day it counts for'**
  String get theDayItCountsFor;

  /// No description provided for @target.
  ///
  /// In en, this message translates to:
  /// **'Target'**
  String get target;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get loading;

  /// No description provided for @removeTarget.
  ///
  /// In en, this message translates to:
  /// **'Remove target'**
  String get removeTarget;

  /// No description provided for @currentStreak.
  ///
  /// In en, this message translates to:
  /// **'Current streak'**
  String get currentStreak;

  /// No description provided for @last30Days.
  ///
  /// In en, this message translates to:
  /// **'Last 30 days'**
  String get last30Days;

  /// No description provided for @allTime.
  ///
  /// In en, this message translates to:
  /// **'All time'**
  String get allTime;

  /// No description provided for @labelValue.
  ///
  /// In en, this message translates to:
  /// **'{label}: {value}'**
  String labelValue(Object label, Object value);

  /// No description provided for @measurementActions.
  ///
  /// In en, this message translates to:
  /// **'Actions for the value {value} of {value2}'**
  String measurementActions(Object value, Object value2);

  /// No description provided for @correctTheValue.
  ///
  /// In en, this message translates to:
  /// **'Correct the value'**
  String get correctTheValue;

  /// No description provided for @value2.
  ///
  /// In en, this message translates to:
  /// **'Value'**
  String get value2;

  /// No description provided for @noteOptional.
  ///
  /// In en, this message translates to:
  /// **'Note (optional)'**
  String get noteOptional;

  /// No description provided for @typeLabel.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get typeLabel;

  /// No description provided for @unit.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get unit;

  /// No description provided for @eachPeriodCountsThe.
  ///
  /// In en, this message translates to:
  /// **'Each period counts the'**
  String get eachPeriodCountsThe;

  /// No description provided for @goals.
  ///
  /// In en, this message translates to:
  /// **'Goals'**
  String get goals;

  /// No description provided for @archived.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get archived;

  /// No description provided for @trash.
  ///
  /// In en, this message translates to:
  /// **'Trash'**
  String get trash;

  /// No description provided for @couldNotLoadTheGoals.
  ///
  /// In en, this message translates to:
  /// **'Could not load the goals.'**
  String get couldNotLoadTheGoals;

  /// No description provided for @restore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get restore;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit…'**
  String get edit;

  /// No description provided for @markAsDone.
  ///
  /// In en, this message translates to:
  /// **'Mark as done'**
  String get markAsDone;

  /// No description provided for @markAsActive.
  ///
  /// In en, this message translates to:
  /// **'Mark as active'**
  String get markAsActive;

  /// No description provided for @archive.
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get archive;

  /// No description provided for @unarchive.
  ///
  /// In en, this message translates to:
  /// **'Unarchive'**
  String get unarchive;

  /// No description provided for @moveToTrash.
  ///
  /// In en, this message translates to:
  /// **'Move to trash'**
  String get moveToTrash;

  /// No description provided for @thisGoalIsInTheTrash.
  ///
  /// In en, this message translates to:
  /// **'This goal is in the trash or no longer exists.'**
  String get thisGoalIsInTheTrash;

  /// No description provided for @archivedUnarchiveItToChangeIt.
  ///
  /// In en, this message translates to:
  /// **'Archived: unarchive it to change it.'**
  String get archivedUnarchiveItToChangeIt;

  /// No description provided for @withMilestonesProgressCountsTheMilestones.
  ///
  /// In en, this message translates to:
  /// **'With milestones, progress counts the milestones you have ticked.'**
  String get withMilestonesProgressCountsTheMilestones;

  /// No description provided for @noMilestonesWithoutThemProgressComes.
  ///
  /// In en, this message translates to:
  /// **'No milestones. Without them, progress comes from the linked tasks and habits.'**
  String get noMilestonesWithoutThemProgressComes;

  /// No description provided for @dueValue.
  ///
  /// In en, this message translates to:
  /// **'Due {value}'**
  String dueValue(Object value);

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @addMilestone.
  ///
  /// In en, this message translates to:
  /// **'Add milestone'**
  String get addMilestone;

  /// No description provided for @nothingLinkedYet.
  ///
  /// In en, this message translates to:
  /// **'Nothing linked yet.'**
  String get nothingLinkedYet;

  /// No description provided for @linkATaskOrHabit.
  ///
  /// In en, this message translates to:
  /// **'Link a task or habit'**
  String get linkATaskOrHabit;

  /// No description provided for @linkAnEvent.
  ///
  /// In en, this message translates to:
  /// **'Link an event'**
  String get linkAnEvent;

  /// No description provided for @goalsForTitle.
  ///
  /// In en, this message translates to:
  /// **'Goals for {title}'**
  String goalsForTitle(Object title);

  /// No description provided for @noGoalsYetAddOneIn.
  ///
  /// In en, this message translates to:
  /// **'No goals yet. Add one in the Goals tab.'**
  String get noGoalsYetAddOneIn;

  /// No description provided for @twoPartsDot.
  ///
  /// In en, this message translates to:
  /// **'{value} · {value2}'**
  String twoPartsDot(Object value, Object value2);

  /// No description provided for @goal.
  ///
  /// In en, this message translates to:
  /// **'Goal'**
  String get goal;

  /// No description provided for @project.
  ///
  /// In en, this message translates to:
  /// **'Project'**
  String get project;

  /// No description provided for @newGoalOrProject.
  ///
  /// In en, this message translates to:
  /// **'New goal or project'**
  String get newGoalOrProject;

  /// No description provided for @loadingGoals.
  ///
  /// In en, this message translates to:
  /// **'Loading goals'**
  String get loadingGoals;

  /// No description provided for @progressValue.
  ///
  /// In en, this message translates to:
  /// **'Progress: {value}'**
  String progressValue(Object value);

  /// No description provided for @actionsForTitle.
  ///
  /// In en, this message translates to:
  /// **'Actions for {title}'**
  String actionsForTitle(Object title);

  /// No description provided for @actionsForTheMilestoneTitle.
  ///
  /// In en, this message translates to:
  /// **'Actions for the milestone {title}'**
  String actionsForTheMilestoneTitle(Object title);

  /// No description provided for @clearLabel.
  ///
  /// In en, this message translates to:
  /// **'Clear {label}'**
  String clearLabel(Object label);

  /// No description provided for @title.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get title;

  /// No description provided for @descriptionOptional.
  ///
  /// In en, this message translates to:
  /// **'Description (optional)'**
  String get descriptionOptional;

  /// No description provided for @targetDate.
  ///
  /// In en, this message translates to:
  /// **'Target date'**
  String get targetDate;

  /// No description provided for @due.
  ///
  /// In en, this message translates to:
  /// **'Due'**
  String get due;

  /// No description provided for @goalTrashedKeepsItems.
  ///
  /// In en, this message translates to:
  /// **'\"{title}\" moved to the trash. Its tasks and events are kept.'**
  String goalTrashedKeepsItems(Object title);

  /// No description provided for @eventSavedRemindersFailed.
  ///
  /// In en, this message translates to:
  /// **'Event saved; its reminders were not: {value}'**
  String eventSavedRemindersFailed(Object value);

  /// No description provided for @eventMovedToTheTrash.
  ///
  /// In en, this message translates to:
  /// **'Event moved to the trash.'**
  String get eventMovedToTheTrash;

  /// No description provided for @allDayAllDayEventsNever.
  ///
  /// In en, this message translates to:
  /// **'All day. All-day events never count as overlapping.'**
  String get allDayAllDayEventsNever;

  /// No description provided for @noCalendar.
  ///
  /// In en, this message translates to:
  /// **'No calendar'**
  String get noCalendar;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @locationOptional.
  ///
  /// In en, this message translates to:
  /// **'Location (optional)'**
  String get locationOptional;

  /// No description provided for @schedulePageTitle.
  ///
  /// In en, this message translates to:
  /// **'Schedule: {taskTitle}'**
  String schedulePageTitle(Object taskTitle);

  /// No description provided for @removeSchedule.
  ///
  /// In en, this message translates to:
  /// **'Remove schedule'**
  String get removeSchedule;

  /// No description provided for @calendars.
  ///
  /// In en, this message translates to:
  /// **'Calendars'**
  String get calendars;

  /// No description provided for @couldNotLoadTheCalendars.
  ///
  /// In en, this message translates to:
  /// **'Could not load the calendars.'**
  String get couldNotLoadTheCalendars;

  /// No description provided for @noCalendarsYetEventsCanAlso.
  ///
  /// In en, this message translates to:
  /// **'No calendars yet. Events can also be without a calendar.'**
  String get noCalendarsYetEventsCanAlso;

  /// No description provided for @moveNameToTheTrash.
  ///
  /// In en, this message translates to:
  /// **'Move \"{name}\" to the trash?'**
  String moveNameToTheTrash(Object name);

  /// No description provided for @itsEventsStayWithoutACalendar.
  ///
  /// In en, this message translates to:
  /// **'Its events stay, without a calendar.'**
  String get itsEventsStayWithoutACalendar;

  /// No description provided for @newCalendar.
  ///
  /// In en, this message translates to:
  /// **'New calendar'**
  String get newCalendar;

  /// No description provided for @editName.
  ///
  /// In en, this message translates to:
  /// **'Edit {name}'**
  String editName(Object name);

  /// No description provided for @editCalendar.
  ///
  /// In en, this message translates to:
  /// **'Edit calendar'**
  String get editCalendar;

  /// No description provided for @moveNameToTheTrash2.
  ///
  /// In en, this message translates to:
  /// **'Move {name} to the trash'**
  String moveNameToTheTrash2(Object name);

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @timeZone.
  ///
  /// In en, this message translates to:
  /// **'Time zone'**
  String get timeZone;

  /// No description provided for @repeat.
  ///
  /// In en, this message translates to:
  /// **'Repeat'**
  String get repeat;

  /// No description provided for @every.
  ///
  /// In en, this message translates to:
  /// **'Every'**
  String get every;

  /// No description provided for @withNoDayChosenItRepeats.
  ///
  /// In en, this message translates to:
  /// **'With no day chosen it repeats on the start\'s weekday.'**
  String get withNoDayChosenItRepeats;

  /// No description provided for @lastDate.
  ///
  /// In en, this message translates to:
  /// **'Last date'**
  String get lastDate;

  /// No description provided for @thisDevice.
  ///
  /// In en, this message translates to:
  /// **'This device'**
  String get thisDevice;

  /// No description provided for @custom.
  ///
  /// In en, this message translates to:
  /// **'Custom…'**
  String get custom;

  /// No description provided for @atADateAndTime.
  ///
  /// In en, this message translates to:
  /// **'At a date and time…'**
  String get atADateAndTime;

  /// No description provided for @addReminder.
  ///
  /// In en, this message translates to:
  /// **'Add reminder'**
  String get addReminder;

  /// No description provided for @setADateToBeReminded.
  ///
  /// In en, this message translates to:
  /// **'Set a date to be reminded before it.'**
  String get setADateToBeReminded;

  /// No description provided for @remindBefore.
  ///
  /// In en, this message translates to:
  /// **'Remind before'**
  String get remindBefore;

  /// No description provided for @labelTime.
  ///
  /// In en, this message translates to:
  /// **'{label} time'**
  String labelTime(Object label);

  /// No description provided for @removeLabelTime.
  ///
  /// In en, this message translates to:
  /// **'Remove {label} time'**
  String removeLabelTime(Object label);

  /// No description provided for @removeLabel.
  ///
  /// In en, this message translates to:
  /// **'Remove {label}'**
  String removeLabel(Object label);

  /// No description provided for @number.
  ///
  /// In en, this message translates to:
  /// **'Number'**
  String get number;

  /// No description provided for @times.
  ///
  /// In en, this message translates to:
  /// **'Times'**
  String get times;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @remindAt.
  ///
  /// In en, this message translates to:
  /// **'Remind at'**
  String get remindAt;

  /// No description provided for @openNavigationMenu.
  ///
  /// In en, this message translates to:
  /// **'Open navigation menu'**
  String get openNavigationMenu;

  /// No description provided for @storageWarningMessage.
  ///
  /// In en, this message translates to:
  /// **'Storage warning. {message}'**
  String storageWarningMessage(Object message);

  /// No description provided for @restoreInBothDifferent.
  ///
  /// In en, this message translates to:
  /// **'In both, but different: {differing} (newer in the file: {newerInFile})'**
  String restoreInBothDifferent(Object differing, Object newerInFile);

  /// No description provided for @restoreOverwriteHint.
  ///
  /// In en, this message translates to:
  /// **'This profile becomes exactly the file. Items only on this device move to the trash.'**
  String get restoreOverwriteHint;

  /// No description provided for @restoreMergeHint.
  ///
  /// In en, this message translates to:
  /// **'Keep this device\'s data and take from the file what you choose below.'**
  String get restoreMergeHint;

  /// No description provided for @restoreNewerHint.
  ///
  /// In en, this message translates to:
  /// **'For items in both, keep the one changed most recently.'**
  String get restoreNewerHint;

  /// No description provided for @restoreUndoHint.
  ///
  /// In en, this message translates to:
  /// **'The current data is kept, so you can undo this restore afterwards.'**
  String get restoreUndoHint;

  /// No description provided for @focusEndQuestion.
  ///
  /// In en, this message translates to:
  /// **'Focused for {duration}. Saving it records the time you worked; it does not complete the task.'**
  String focusEndQuestion(Object duration);

  /// No description provided for @timeIsUpLower.
  ///
  /// In en, this message translates to:
  /// **'time is up'**
  String get timeIsUpLower;

  /// No description provided for @focusBarLabel.
  ///
  /// In en, this message translates to:
  /// **'Focus: {what}, {time}. Open'**
  String focusBarLabel(Object what, Object time);

  /// No description provided for @focusBarLabelPaused.
  ///
  /// In en, this message translates to:
  /// **'Focus: {what}, {time}, paused. Open'**
  String focusBarLabelPaused(Object what, Object time);

  /// No description provided for @focusBarText.
  ///
  /// In en, this message translates to:
  /// **'{time} · {what}'**
  String focusBarText(Object time, Object what);

  /// No description provided for @focusBarTextPaused.
  ///
  /// In en, this message translates to:
  /// **'{time} · {what} · paused'**
  String focusBarTextPaused(Object time, Object what);

  /// No description provided for @focusOverdueContent.
  ///
  /// In en, this message translates to:
  /// **'{title}: {minutes} minutes. How should it be saved?'**
  String focusOverdueContent(Object title, Object minutes);

  /// No description provided for @focusUnrecoverableContent.
  ///
  /// In en, this message translates to:
  /// **'It is kept as it was stored, and nothing was recorded for it ({reason}). You can start a new session.'**
  String focusUnrecoverableContent(Object reason);

  /// No description provided for @eventRepeatHint.
  ///
  /// In en, this message translates to:
  /// **'Changes here apply to every time this event repeats. To change one time only, use its actions in the calendar.'**
  String get eventRepeatHint;

  /// No description provided for @closedPeriodContent.
  ///
  /// In en, this message translates to:
  /// **'This period has ended and its result is saved. The change will be judged with the target it had, and the change is recorded.'**
  String get closedPeriodContent;

  /// No description provided for @goalUnlink.
  ///
  /// In en, this message translates to:
  /// **'Unlink {item}'**
  String goalUnlink(Object item);

  /// No description provided for @goalUnlinkItem.
  ///
  /// In en, this message translates to:
  /// **'item'**
  String get goalUnlinkItem;

  /// No description provided for @drawerProfileLabel.
  ///
  /// In en, this message translates to:
  /// **'Profile: {name}. Open profiles'**
  String drawerProfileLabel(Object name);

  /// No description provided for @drawerProfileLabelWithStatus.
  ///
  /// In en, this message translates to:
  /// **'Profile: {name}, {status}. Open profiles'**
  String drawerProfileLabelWithStatus(Object name, Object status);

  /// No description provided for @ovEmpty.
  ///
  /// In en, this message translates to:
  /// **'No tasks yet. Use the + button to add your first one.'**
  String get ovEmpty;

  /// No description provided for @ovLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading tasks'**
  String get ovLoading;

  /// No description provided for @ovLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load tasks.'**
  String get ovLoadError;

  /// No description provided for @ovNotInAList.
  ///
  /// In en, this message translates to:
  /// **'Not in a list'**
  String get ovNotInAList;

  /// No description provided for @ovAddMenu.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get ovAddMenu;

  /// No description provided for @ovCloseAddMenu.
  ///
  /// In en, this message translates to:
  /// **'Close the add menu'**
  String get ovCloseAddMenu;

  /// No description provided for @ovAddTask.
  ///
  /// In en, this message translates to:
  /// **'Add task'**
  String get ovAddTask;

  /// No description provided for @ovNewList.
  ///
  /// In en, this message translates to:
  /// **'New list'**
  String get ovNewList;

  /// No description provided for @ovNewEvent.
  ///
  /// In en, this message translates to:
  /// **'New event'**
  String get ovNewEvent;

  /// No description provided for @ovNewTask.
  ///
  /// In en, this message translates to:
  /// **'New task'**
  String get ovNewTask;

  /// No description provided for @ovNewSubtask.
  ///
  /// In en, this message translates to:
  /// **'New subtask'**
  String get ovNewSubtask;

  /// No description provided for @ovRenameTask.
  ///
  /// In en, this message translates to:
  /// **'Rename task'**
  String get ovRenameTask;

  /// No description provided for @ovRenameList.
  ///
  /// In en, this message translates to:
  /// **'Rename list'**
  String get ovRenameList;

  /// No description provided for @ovRename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get ovRename;

  /// No description provided for @ovFocus.
  ///
  /// In en, this message translates to:
  /// **'Focus…'**
  String get ovFocus;

  /// No description provided for @ovSchedule.
  ///
  /// In en, this message translates to:
  /// **'Schedule…'**
  String get ovSchedule;

  /// No description provided for @ovHabitAndTarget.
  ///
  /// In en, this message translates to:
  /// **'Habit and target…'**
  String get ovHabitAndTarget;

  /// No description provided for @ovGoals.
  ///
  /// In en, this message translates to:
  /// **'Goals…'**
  String get ovGoals;

  /// No description provided for @ovAddSubtask.
  ///
  /// In en, this message translates to:
  /// **'Add subtask'**
  String get ovAddSubtask;

  /// No description provided for @ovAddEvent.
  ///
  /// In en, this message translates to:
  /// **'Add event'**
  String get ovAddEvent;

  /// No description provided for @ovColour.
  ///
  /// In en, this message translates to:
  /// **'Colour…'**
  String get ovColour;

  /// No description provided for @ovMoveUp.
  ///
  /// In en, this message translates to:
  /// **'Move up'**
  String get ovMoveUp;

  /// No description provided for @ovMoveDown.
  ///
  /// In en, this message translates to:
  /// **'Move down'**
  String get ovMoveDown;

  /// No description provided for @ovIndent.
  ///
  /// In en, this message translates to:
  /// **'Make it a subtask of the task above'**
  String get ovIndent;

  /// No description provided for @ovOutdent.
  ///
  /// In en, this message translates to:
  /// **'Move it up a level'**
  String get ovOutdent;

  /// No description provided for @ovMoveToList.
  ///
  /// In en, this message translates to:
  /// **'Move to list…'**
  String get ovMoveToList;

  /// No description provided for @ovMoveToListTitle.
  ///
  /// In en, this message translates to:
  /// **'Move to list'**
  String get ovMoveToListTitle;

  /// No description provided for @ovNoList.
  ///
  /// In en, this message translates to:
  /// **'No list'**
  String get ovNoList;

  /// No description provided for @ovColourTitle.
  ///
  /// In en, this message translates to:
  /// **'Colour'**
  String get ovColourTitle;

  /// No description provided for @ovNoColour.
  ///
  /// In en, this message translates to:
  /// **'No colour'**
  String get ovNoColour;

  /// No description provided for @ovColorRed.
  ///
  /// In en, this message translates to:
  /// **'Red'**
  String get ovColorRed;

  /// No description provided for @ovColorOrange.
  ///
  /// In en, this message translates to:
  /// **'Orange'**
  String get ovColorOrange;

  /// No description provided for @ovColorAmber.
  ///
  /// In en, this message translates to:
  /// **'Amber'**
  String get ovColorAmber;

  /// No description provided for @ovColorOlive.
  ///
  /// In en, this message translates to:
  /// **'Olive'**
  String get ovColorOlive;

  /// No description provided for @ovColorGreen.
  ///
  /// In en, this message translates to:
  /// **'Green'**
  String get ovColorGreen;

  /// No description provided for @ovColorTeal.
  ///
  /// In en, this message translates to:
  /// **'Teal'**
  String get ovColorTeal;

  /// No description provided for @ovColorCyan.
  ///
  /// In en, this message translates to:
  /// **'Cyan'**
  String get ovColorCyan;

  /// No description provided for @ovColorBlue.
  ///
  /// In en, this message translates to:
  /// **'Blue'**
  String get ovColorBlue;

  /// No description provided for @ovColorIndigo.
  ///
  /// In en, this message translates to:
  /// **'Indigo'**
  String get ovColorIndigo;

  /// No description provided for @ovColorPurple.
  ///
  /// In en, this message translates to:
  /// **'Purple'**
  String get ovColorPurple;

  /// No description provided for @ovColorPink.
  ///
  /// In en, this message translates to:
  /// **'Pink'**
  String get ovColorPink;

  /// No description provided for @ovColorBrown.
  ///
  /// In en, this message translates to:
  /// **'Brown'**
  String get ovColorBrown;

  /// No description provided for @ovComplete.
  ///
  /// In en, this message translates to:
  /// **'Complete {title}'**
  String ovComplete(Object title);

  /// No description provided for @ovMarkNotDone.
  ///
  /// In en, this message translates to:
  /// **'Mark as not done: {title}'**
  String ovMarkNotDone(Object title);

  /// No description provided for @ovDoneFromMeasurements.
  ///
  /// In en, this message translates to:
  /// **'Done from measurements: {title}'**
  String ovDoneFromMeasurements(Object title);

  /// No description provided for @ovExpand.
  ///
  /// In en, this message translates to:
  /// **'Expand {title}'**
  String ovExpand(Object title);

  /// No description provided for @ovCollapse.
  ///
  /// In en, this message translates to:
  /// **'Collapse {title}'**
  String ovCollapse(Object title);

  /// No description provided for @ovDragHandle.
  ///
  /// In en, this message translates to:
  /// **'Drag {title} to move it'**
  String ovDragHandle(Object title);

  /// No description provided for @ovListTrashed.
  ///
  /// In en, this message translates to:
  /// **'\"{title}\" moved to the trash with its tasks and events.'**
  String ovListTrashed(Object title);

  /// No description provided for @ovColourSwatch.
  ///
  /// In en, this message translates to:
  /// **'{name}'**
  String ovColourSwatch(Object name);

  /// No description provided for @ovEventLabel.
  ///
  /// In en, this message translates to:
  /// **'Event: {title}'**
  String ovEventLabel(Object title);

  /// No description provided for @ovItemCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Empty} =1{1 item} other{{count} items}}'**
  String ovItemCount(int count);

  /// No description provided for @tlTimeline.
  ///
  /// In en, this message translates to:
  /// **'Timeline'**
  String get tlTimeline;

  /// No description provided for @tlGoToToday.
  ///
  /// In en, this message translates to:
  /// **'Go to today'**
  String get tlGoToToday;

  /// No description provided for @tlAllDay.
  ///
  /// In en, this message translates to:
  /// **'All day'**
  String get tlAllDay;

  /// No description provided for @tlNothingPlanned.
  ///
  /// In en, this message translates to:
  /// **'Nothing planned yet. Tasks and events you plan show up here.'**
  String get tlNothingPlanned;

  /// No description provided for @tlNothingThisDay.
  ///
  /// In en, this message translates to:
  /// **'Nothing planned.'**
  String get tlNothingThisDay;

  /// No description provided for @tlShowMonth.
  ///
  /// In en, this message translates to:
  /// **'Show the month calendar'**
  String get tlShowMonth;

  /// No description provided for @tlHideMonth.
  ///
  /// In en, this message translates to:
  /// **'Hide the month calendar'**
  String get tlHideMonth;

  /// No description provided for @tlTruncated.
  ///
  /// In en, this message translates to:
  /// **'Not everything is shown'**
  String get tlTruncated;

  /// No description provided for @tlTruncatedHint.
  ///
  /// In en, this message translates to:
  /// **'There are more items than the limit in Settings → Calendar.'**
  String get tlTruncatedHint;

  /// No description provided for @tlLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading the timeline'**
  String get tlLoading;

  /// No description provided for @tlOverdue.
  ///
  /// In en, this message translates to:
  /// **'Overdue ({count})'**
  String tlOverdue(int count);

  /// No description provided for @tlShowOverdue.
  ///
  /// In en, this message translates to:
  /// **'Show the overdue tasks'**
  String get tlShowOverdue;

  /// No description provided for @tlHideOverdue.
  ///
  /// In en, this message translates to:
  /// **'Hide the overdue tasks'**
  String get tlHideOverdue;

  /// No description provided for @tlDayHeader.
  ///
  /// In en, this message translates to:
  /// **'{relative} · {date}'**
  String tlDayHeader(Object relative, Object date);

  /// No description provided for @calDay.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get calDay;

  /// No description provided for @calWeek.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get calWeek;

  /// No description provided for @calMonth.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get calMonth;

  /// No description provided for @calYear.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get calYear;

  /// No description provided for @calGoToToday.
  ///
  /// In en, this message translates to:
  /// **'Go to today'**
  String get calGoToToday;

  /// No description provided for @calPrevious.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get calPrevious;

  /// No description provided for @calNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get calNext;

  /// No description provided for @calZoomIn.
  ///
  /// In en, this message translates to:
  /// **'Zoom in'**
  String get calZoomIn;

  /// No description provided for @calZoomOut.
  ///
  /// In en, this message translates to:
  /// **'Zoom out'**
  String get calZoomOut;

  /// No description provided for @calShowNight.
  ///
  /// In en, this message translates to:
  /// **'Show the night hours'**
  String get calShowNight;

  /// No description provided for @calHideNight.
  ///
  /// In en, this message translates to:
  /// **'Hide the night hours'**
  String get calHideNight;

  /// No description provided for @calNightFold.
  ///
  /// In en, this message translates to:
  /// **'{from}–{to} hidden. Show'**
  String calNightFold(Object from, Object to);

  /// No description provided for @calOpenTimeline.
  ///
  /// In en, this message translates to:
  /// **'Open the Timeline'**
  String get calOpenTimeline;

  /// No description provided for @calMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get calMore;

  /// No description provided for @moreOptions.
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get moreOptions;

  /// No description provided for @calManageCalendars.
  ///
  /// In en, this message translates to:
  /// **'Manage calendars'**
  String get calManageCalendars;

  /// No description provided for @calNewEvent.
  ///
  /// In en, this message translates to:
  /// **'New event'**
  String get calNewEvent;

  /// No description provided for @calNewTask.
  ///
  /// In en, this message translates to:
  /// **'New task'**
  String get calNewTask;

  /// No description provided for @calScheduleTask.
  ///
  /// In en, this message translates to:
  /// **'Schedule a task here…'**
  String get calScheduleTask;

  /// No description provided for @calSlotTitle.
  ///
  /// In en, this message translates to:
  /// **'{date} at {time}'**
  String calSlotTitle(Object date, Object time);

  /// No description provided for @calPickTask.
  ///
  /// In en, this message translates to:
  /// **'Schedule which task?'**
  String get calPickTask;

  /// No description provided for @calNoUnscheduled.
  ///
  /// In en, this message translates to:
  /// **'Every open task already has a schedule.'**
  String get calNoUnscheduled;

  /// No description provided for @calNow.
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get calNow;

  /// No description provided for @calLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading the calendar'**
  String get calLoading;

  /// No description provided for @calLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load the calendar.'**
  String get calLoadError;

  /// No description provided for @calDayItems.
  ///
  /// In en, this message translates to:
  /// **'{date}, {count, plural, =0{nothing planned} =1{1 item} other{{count} items}}'**
  String calDayItems(Object date, int count);

  /// No description provided for @calAllDayMore.
  ///
  /// In en, this message translates to:
  /// **'+{count}'**
  String calAllDayMore(int count);

  /// No description provided for @calNightHours.
  ///
  /// In en, this message translates to:
  /// **'Night hours'**
  String get calNightHours;

  /// No description provided for @calNightHoursHint.
  ///
  /// In en, this message translates to:
  /// **'Hidden in the day and week grids until you show them.'**
  String get calNightHoursHint;

  /// No description provided for @calNightFrom.
  ///
  /// In en, this message translates to:
  /// **'From {time}'**
  String calNightFrom(Object time);

  /// No description provided for @calNightTo.
  ///
  /// In en, this message translates to:
  /// **'To {time}'**
  String calNightTo(Object time);

  /// No description provided for @navOverview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get navOverview;

  /// No description provided for @navTimeline.
  ///
  /// In en, this message translates to:
  /// **'Timeline'**
  String get navTimeline;

  /// No description provided for @navCalendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get navCalendar;

  /// No description provided for @navHabits.
  ///
  /// In en, this message translates to:
  /// **'Habits'**
  String get navHabits;

  /// No description provided for @navFocus.
  ///
  /// In en, this message translates to:
  /// **'Focus'**
  String get navFocus;

  /// No description provided for @fsToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get fsToday;

  /// No description provided for @fsLast7.
  ///
  /// In en, this message translates to:
  /// **'Last 7 days'**
  String get fsLast7;

  /// No description provided for @fsAllTime.
  ///
  /// In en, this message translates to:
  /// **'All time'**
  String get fsAllTime;

  /// No description provided for @fsSessions.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No sessions} =1{1 session} other{{count} sessions}}'**
  String fsSessions(int count);

  /// No description provided for @fsLast14.
  ///
  /// In en, this message translates to:
  /// **'The last 14 days'**
  String get fsLast14;

  /// No description provided for @fsByTask.
  ///
  /// In en, this message translates to:
  /// **'By task'**
  String get fsByTask;

  /// No description provided for @fsNoTask.
  ///
  /// In en, this message translates to:
  /// **'Focus without a task'**
  String get fsNoTask;

  /// No description provided for @fsGoneTask.
  ///
  /// In en, this message translates to:
  /// **'A deleted task'**
  String get fsGoneTask;

  /// No description provided for @fsLastDay.
  ///
  /// In en, this message translates to:
  /// **'Last: {date}'**
  String fsLastDay(String date);

  /// No description provided for @fsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No focus session has been counted yet. Start one with the timer button and save it when it ends.'**
  String get fsEmpty;

  /// No description provided for @fsStart.
  ///
  /// In en, this message translates to:
  /// **'Start a focus session'**
  String get fsStart;

  /// No description provided for @fsHoursMinutes.
  ///
  /// In en, this message translates to:
  /// **'{hours} h {minutes} min'**
  String fsHoursMinutes(int hours, int minutes);

  /// No description provided for @fsMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String fsMinutes(int minutes);

  /// No description provided for @fsLessThanMinute.
  ///
  /// In en, this message translates to:
  /// **'Less than a minute'**
  String get fsLessThanMinute;

  /// No description provided for @fsDayBar.
  ///
  /// In en, this message translates to:
  /// **'{day}: {time}'**
  String fsDayBar(String day, String time);

  /// No description provided for @fsTaskSection.
  ///
  /// In en, this message translates to:
  /// **'Focus on this task'**
  String get fsTaskSection;

  /// No description provided for @fsTaskNone.
  ///
  /// In en, this message translates to:
  /// **'No focus has been counted on this task yet.'**
  String get fsTaskNone;

  /// No description provided for @fsTaskSummary.
  ///
  /// In en, this message translates to:
  /// **'{time} · {sessions}'**
  String fsTaskSummary(String time, String sessions);

  /// No description provided for @fsTaskAverage.
  ///
  /// In en, this message translates to:
  /// **'{time} a session on average'**
  String fsTaskAverage(String time);

  /// No description provided for @fsRecent.
  ///
  /// In en, this message translates to:
  /// **'Recent sessions'**
  String get fsRecent;

  /// No description provided for @continueWithProvider.
  ///
  /// In en, this message translates to:
  /// **'Continue with {provider}'**
  String continueWithProvider(String provider);

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create an account'**
  String get createAccount;

  /// No description provided for @createAccountButton.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get createAccountButton;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPassword;

  /// No description provided for @yourName.
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get yourName;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm the password'**
  String get confirmPassword;

  /// No description provided for @newPassword.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get newPassword;

  /// No description provided for @passwordHint.
  ///
  /// In en, this message translates to:
  /// **'At least {count} characters'**
  String passwordHint(int count);

  /// No description provided for @passwordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Use at least {count} characters.'**
  String passwordTooShort(int count);

  /// No description provided for @passwordsDiffer.
  ///
  /// In en, this message translates to:
  /// **'The two passwords are not the same.'**
  String get passwordsDiffer;

  /// No description provided for @enterValidEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address.'**
  String get enterValidEmail;

  /// No description provided for @emailCodeTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter the code'**
  String get emailCodeTitle;

  /// No description provided for @codeSentConfirm.
  ///
  /// In en, this message translates to:
  /// **'We sent a 6-digit code to {email} to confirm the new account. If this email already has an account, no code comes: sign in, or reset its password.'**
  String codeSentConfirm(String email);

  /// No description provided for @codeSentReset.
  ///
  /// In en, this message translates to:
  /// **'If {email} has an account, a 6-digit code to choose a new password is on its way.'**
  String codeSentReset(String email);

  /// No description provided for @checkSpam.
  ///
  /// In en, this message translates to:
  /// **'Not there? Look in the spam folder, or send a new code.'**
  String get checkSpam;

  /// No description provided for @emailCode.
  ///
  /// In en, this message translates to:
  /// **'6-digit code'**
  String get emailCode;

  /// No description provided for @enterSixDigits.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6 digits from the email.'**
  String get enterSixDigits;

  /// No description provided for @sendNewCode.
  ///
  /// In en, this message translates to:
  /// **'Send a new code'**
  String get sendNewCode;

  /// No description provided for @newCodeSent.
  ///
  /// In en, this message translates to:
  /// **'A new code is on its way.'**
  String get newCodeSent;

  /// No description provided for @confirmAndSignIn.
  ///
  /// In en, this message translates to:
  /// **'Confirm and sign in'**
  String get confirmAndSignIn;

  /// No description provided for @resetPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset your password'**
  String get resetPasswordTitle;

  /// No description provided for @resetPasswordIntro.
  ///
  /// In en, this message translates to:
  /// **'Enter your account\'s email. We will send you a code to choose a new password.'**
  String get resetPasswordIntro;

  /// No description provided for @sendCode.
  ///
  /// In en, this message translates to:
  /// **'Send code'**
  String get sendCode;

  /// No description provided for @savePasswordAndSignIn.
  ///
  /// In en, this message translates to:
  /// **'Save and sign in'**
  String get savePasswordAndSignIn;

  /// No description provided for @passwordChanged.
  ///
  /// In en, this message translates to:
  /// **'Password changed. You are signed in.'**
  String get passwordChanged;

  /// No description provided for @accountCreated.
  ///
  /// In en, this message translates to:
  /// **'Account created. You are signed in.'**
  String get accountCreated;

  /// No description provided for @authWrongCode.
  ///
  /// In en, this message translates to:
  /// **'The code is wrong or has expired. Send a new one.'**
  String get authWrongCode;

  /// No description provided for @authTooMany.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Try again in a few minutes.'**
  String get authTooMany;

  /// No description provided for @authWeakPassword.
  ///
  /// In en, this message translates to:
  /// **'This password is too weak. Use a longer one, with letters and digits.'**
  String get authWeakPassword;

  /// No description provided for @authAccountExists.
  ///
  /// In en, this message translates to:
  /// **'An account with this email already exists. Sign in, or reset its password.'**
  String get authAccountExists;

  /// No description provided for @authInvalidEmail.
  ///
  /// In en, this message translates to:
  /// **'This email address cannot be used.'**
  String get authInvalidEmail;

  /// No description provided for @apCompleteButton.
  ///
  /// In en, this message translates to:
  /// **'Complete box on items'**
  String get apCompleteButton;

  /// No description provided for @apCompleteButtonHint.
  ///
  /// In en, this message translates to:
  /// **'In the Overview, on the Timeline and in the Calendar. Off: mark an item completed from its options menu.'**
  String get apCompleteButtonHint;

  /// No description provided for @itMarkCompleted.
  ///
  /// In en, this message translates to:
  /// **'Mark as completed'**
  String get itMarkCompleted;

  /// No description provided for @itMarkNotCompleted.
  ///
  /// In en, this message translates to:
  /// **'Mark as not completed'**
  String get itMarkNotCompleted;

  /// No description provided for @tpColourFromRoot.
  ///
  /// In en, this message translates to:
  /// **'Same as {title}'**
  String tpColourFromRoot(String title);

  /// No description provided for @placeSection.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get placeSection;

  /// No description provided for @placeNameHint.
  ///
  /// In en, this message translates to:
  /// **'For example: Building A'**
  String get placeNameHint;

  /// No description provided for @placeDetail.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get placeDetail;

  /// No description provided for @placeDetailHint.
  ///
  /// In en, this message translates to:
  /// **'For example: gate B, floor 10, room 1016'**
  String get placeDetailHint;

  /// No description provided for @placePoint.
  ///
  /// In en, this message translates to:
  /// **'Map point'**
  String get placePoint;

  /// No description provided for @placePointHint.
  ///
  /// In en, this message translates to:
  /// **'Paste a map link, or type 21.0285, 105.8542'**
  String get placePointHint;

  /// No description provided for @placeFound.
  ///
  /// In en, this message translates to:
  /// **'On the map at {point}'**
  String placeFound(String point);

  /// No description provided for @placeNotFound.
  ///
  /// In en, this message translates to:
  /// **'No map point in this text. Paste a map link or two numbers.'**
  String get placeNotFound;

  /// No description provided for @placeReadShortLink.
  ///
  /// In en, this message translates to:
  /// **'Read this short link'**
  String get placeReadShortLink;

  /// No description provided for @placeShortLinkFailed.
  ///
  /// In en, this message translates to:
  /// **'This short link could not be read. Open it in the browser and copy the full address.'**
  String get placeShortLinkFailed;

  /// No description provided for @placeAdd.
  ///
  /// In en, this message translates to:
  /// **'Add a location'**
  String get placeAdd;

  /// No description provided for @placeEdit.
  ///
  /// In en, this message translates to:
  /// **'Change the location'**
  String get placeEdit;

  /// No description provided for @placeRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get placeRemove;

  /// No description provided for @placeOpenMap.
  ///
  /// In en, this message translates to:
  /// **'Open in map'**
  String get placeOpenMap;

  /// No description provided for @linksSection.
  ///
  /// In en, this message translates to:
  /// **'Links'**
  String get linksSection;

  /// No description provided for @linkAdd.
  ///
  /// In en, this message translates to:
  /// **'Add a link'**
  String get linkAdd;

  /// No description provided for @linkEdit.
  ///
  /// In en, this message translates to:
  /// **'Change the link'**
  String get linkEdit;

  /// No description provided for @linkRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove the link'**
  String get linkRemove;

  /// No description provided for @linkUrl.
  ///
  /// In en, this message translates to:
  /// **'Web address'**
  String get linkUrl;

  /// No description provided for @linkTitle.
  ///
  /// In en, this message translates to:
  /// **'Title (optional)'**
  String get linkTitle;

  /// No description provided for @linkInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a web address, such as https://example.com.'**
  String get linkInvalid;

  /// No description provided for @linkOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'This could not be opened.'**
  String get linkOpenFailed;

  /// No description provided for @docLinkOne.
  ///
  /// In en, this message translates to:
  /// **'Link a document'**
  String get docLinkOne;

  /// No description provided for @docUnlinkFrom.
  ///
  /// In en, this message translates to:
  /// **'Remove the link to {title}'**
  String docUnlinkFrom(String title);

  /// No description provided for @clSection.
  ///
  /// In en, this message translates to:
  /// **'Checklist'**
  String get clSection;

  /// No description provided for @clForDate.
  ///
  /// In en, this message translates to:
  /// **'Checklist for {date}'**
  String clForDate(String date);

  /// No description provided for @clForThisTime.
  ///
  /// In en, this message translates to:
  /// **'Checklist for this time'**
  String get clForThisTime;

  /// No description provided for @clAddHint.
  ///
  /// In en, this message translates to:
  /// **'Add an item'**
  String get clAddHint;

  /// No description provided for @clAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get clAdd;

  /// No description provided for @clEdit.
  ///
  /// In en, this message translates to:
  /// **'Change the item'**
  String get clEdit;

  /// No description provided for @clRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove {text}'**
  String clRemove(String text);

  /// No description provided for @clTick.
  ///
  /// In en, this message translates to:
  /// **'Tick {text}'**
  String clTick(String text);

  /// No description provided for @clUntick.
  ///
  /// In en, this message translates to:
  /// **'Untick {text}'**
  String clUntick(String text);

  /// No description provided for @clProgress.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total}'**
  String clProgress(int done, int total);

  /// No description provided for @clPerTimeHint.
  ///
  /// In en, this message translates to:
  /// **'Ticked for each time: open a time on the Timeline or in the Calendar. Changes here are for every time.'**
  String get clPerTimeHint;

  /// No description provided for @clOwnNote.
  ///
  /// In en, this message translates to:
  /// **'This time has a list of its own.'**
  String get clOwnNote;

  /// No description provided for @clFollowNote.
  ///
  /// In en, this message translates to:
  /// **'The task\'s list, ticked for this time. A change here is for this time only.'**
  String get clFollowNote;

  /// No description provided for @clEmptyOwn.
  ///
  /// In en, this message translates to:
  /// **'Nothing on the list for this time.'**
  String get clEmptyOwn;

  /// No description provided for @clCopyEarlier.
  ///
  /// In en, this message translates to:
  /// **'Copy the list of an earlier time…'**
  String get clCopyEarlier;

  /// No description provided for @clEarlierTitle.
  ///
  /// In en, this message translates to:
  /// **'Copy which list?'**
  String get clEarlierTitle;

  /// No description provided for @clNoEarlier.
  ///
  /// In en, this message translates to:
  /// **'No other time has a list of its own yet.'**
  String get clNoEarlier;

  /// No description provided for @clAnotherTime.
  ///
  /// In en, this message translates to:
  /// **'Another time'**
  String get clAnotherTime;

  /// No description provided for @clItemsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item} other{{count} items}}'**
  String clItemsCount(int count);

  /// No description provided for @clMenu.
  ///
  /// In en, this message translates to:
  /// **'Checklist actions'**
  String get clMenu;

  /// No description provided for @clTooMany.
  ///
  /// In en, this message translates to:
  /// **'A checklist has at most {max} items.'**
  String clTooMany(int max);

  /// No description provided for @filesSection.
  ///
  /// In en, this message translates to:
  /// **'Files'**
  String get filesSection;

  /// No description provided for @filesAdd.
  ///
  /// In en, this message translates to:
  /// **'Add a file or picture'**
  String get filesAdd;

  /// No description provided for @filesRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove the file'**
  String get filesRemove;

  /// No description provided for @filesAlready.
  ///
  /// In en, this message translates to:
  /// **'{name} is already here.'**
  String filesAlready(String name);

  /// No description provided for @filesElsewhere.
  ///
  /// In en, this message translates to:
  /// **'{size} · on another device'**
  String filesElsewhere(String size);

  /// No description provided for @filesElsewhereShort.
  ///
  /// In en, this message translates to:
  /// **'On another device'**
  String get filesElsewhereShort;

  /// No description provided for @filesUnreadableShort.
  ///
  /// In en, this message translates to:
  /// **'Cannot be read'**
  String get filesUnreadableShort;

  /// No description provided for @filesOnThisDevice.
  ///
  /// In en, this message translates to:
  /// **'Files stay on the device they were added on; other devices show their names.'**
  String get filesOnThisDevice;

  /// No description provided for @tvScope.
  ///
  /// In en, this message translates to:
  /// **'Changes apply to'**
  String get tvScope;

  /// No description provided for @tvEveryTime.
  ///
  /// In en, this message translates to:
  /// **'Every time'**
  String get tvEveryTime;

  /// No description provided for @tvThisRepeat.
  ///
  /// In en, this message translates to:
  /// **'This repeat'**
  String get tvThisRepeat;

  /// No description provided for @tvOnlyDate.
  ///
  /// In en, this message translates to:
  /// **'Only {date}'**
  String tvOnlyDate(String date);

  /// No description provided for @tvOnlyThisTime.
  ///
  /// In en, this message translates to:
  /// **'Only this time'**
  String get tvOnlyThisTime;

  /// No description provided for @tvFromTask.
  ///
  /// In en, this message translates to:
  /// **'As the task has it'**
  String get tvFromTask;

  /// No description provided for @tvFromRepeat.
  ///
  /// In en, this message translates to:
  /// **'As every time of this repeat has it'**
  String get tvFromRepeat;

  /// No description provided for @tvSetHere.
  ///
  /// In en, this message translates to:
  /// **'Changed here'**
  String get tvSetHere;

  /// No description provided for @tvClear.
  ///
  /// In en, this message translates to:
  /// **'Remove this change'**
  String get tvClear;

  /// No description provided for @tvChooseSubtasks.
  ///
  /// In en, this message translates to:
  /// **'Choose the subtasks…'**
  String get tvChooseSubtasks;

  /// No description provided for @tvSubtasksTitle.
  ///
  /// In en, this message translates to:
  /// **'Subtasks of these times'**
  String get tvSubtasksTitle;

  /// No description provided for @tvAllSubtasks.
  ///
  /// In en, this message translates to:
  /// **'All subtasks'**
  String get tvAllSubtasks;

  /// No description provided for @tvSomeSubtasks.
  ///
  /// In en, this message translates to:
  /// **'{shown} of {total} subtasks'**
  String tvSomeSubtasks(int shown, int total);

  /// No description provided for @clRepeatOwnNote.
  ///
  /// In en, this message translates to:
  /// **'Every time of this repeat starts from this list.'**
  String get clRepeatOwnNote;

  /// No description provided for @clRepeatFollowNote.
  ///
  /// In en, this message translates to:
  /// **'The task\'s list. A change here is for every time of this repeat.'**
  String get clRepeatFollowNote;

  /// No description provided for @clFollowRepeatNote.
  ///
  /// In en, this message translates to:
  /// **'This repeat\'s list, ticked for this time. A change here is for this time only.'**
  String get clFollowRepeatNote;

  /// No description provided for @lockTitle.
  ///
  /// In en, this message translates to:
  /// **'Lock the subtasks'**
  String get lockTitle;

  /// No description provided for @lockHint.
  ///
  /// In en, this message translates to:
  /// **'They keep their place in the Overview: no dragging or moving.'**
  String get lockHint;

  /// No description provided for @lockLock.
  ///
  /// In en, this message translates to:
  /// **'Lock the subtasks'**
  String get lockLock;

  /// No description provided for @lockUnlock.
  ///
  /// In en, this message translates to:
  /// **'Unlock the subtasks'**
  String get lockUnlock;

  /// No description provided for @subtreeCount.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} subtasks'**
  String subtreeCount(int done, int total);

  /// No description provided for @subtreeRemove.
  ///
  /// In en, this message translates to:
  /// **'Take {title} off this time'**
  String subtreeRemove(String title);

  /// No description provided for @timePageTitle.
  ///
  /// In en, this message translates to:
  /// **'This time'**
  String get timePageTitle;

  /// No description provided for @timeOpenDetails.
  ///
  /// In en, this message translates to:
  /// **'Details of this time'**
  String get timeOpenDetails;

  /// No description provided for @timeOpenWholeTask.
  ///
  /// In en, this message translates to:
  /// **'See the whole task'**
  String get timeOpenWholeTask;

  /// No description provided for @timeOpenWholeEvent.
  ///
  /// In en, this message translates to:
  /// **'See the whole event'**
  String get timeOpenWholeEvent;

  /// No description provided for @timeRenameThis.
  ///
  /// In en, this message translates to:
  /// **'Rename this time'**
  String get timeRenameThis;

  /// No description provided for @timeChangePlaceThis.
  ///
  /// In en, this message translates to:
  /// **'Change the place of this time'**
  String get timeChangePlaceThis;

  /// No description provided for @timeUndoThis.
  ///
  /// In en, this message translates to:
  /// **'Undo the changes to this time'**
  String get timeUndoThis;

  /// No description provided for @timeRenamedFrom.
  ///
  /// In en, this message translates to:
  /// **'For this time only; the event is called {title}'**
  String timeRenamedFrom(String title);

  /// No description provided for @timeOnce.
  ///
  /// In en, this message translates to:
  /// **'Once'**
  String get timeOnce;

  /// No description provided for @timeRepeats.
  ///
  /// In en, this message translates to:
  /// **'Repeats'**
  String get timeRepeats;

  /// No description provided for @timeExtra.
  ///
  /// In en, this message translates to:
  /// **'Another time'**
  String get timeExtra;

  /// No description provided for @timeMoved.
  ///
  /// In en, this message translates to:
  /// **'Moved'**
  String get timeMoved;

  /// No description provided for @timeCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get timeCancelled;

  /// No description provided for @evNotesFromEvent.
  ///
  /// In en, this message translates to:
  /// **'As the event has it'**
  String get evNotesFromEvent;

  /// No description provided for @apWorkspace.
  ///
  /// In en, this message translates to:
  /// **'Workspace on wide windows'**
  String get apWorkspace;

  /// No description provided for @apWorkspaceHint.
  ///
  /// In en, this message translates to:
  /// **'A sidebar and tabs: screens, tasks, times, events and documents open side by side as tabs. Off: one screen at a time.'**
  String get apWorkspaceHint;

  /// No description provided for @wsOpenToSide.
  ///
  /// In en, this message translates to:
  /// **'Open to the side'**
  String get wsOpenToSide;

  /// No description provided for @wsMoveLeft.
  ///
  /// In en, this message translates to:
  /// **'Move to the pane on the left'**
  String get wsMoveLeft;

  /// No description provided for @wsMoveRight.
  ///
  /// In en, this message translates to:
  /// **'Move to the pane on the right'**
  String get wsMoveRight;

  /// No description provided for @wsCloseOthers.
  ///
  /// In en, this message translates to:
  /// **'Close the other tabs'**
  String get wsCloseOthers;

  /// No description provided for @wsQuickOpenHint.
  ///
  /// In en, this message translates to:
  /// **'Go to a tab, screen, task, event, document or goal'**
  String get wsQuickOpenHint;

  /// No description provided for @wsQuickOpenNothing.
  ///
  /// In en, this message translates to:
  /// **'Nothing matches'**
  String get wsQuickOpenNothing;

  /// No description provided for @wsEventGone.
  ///
  /// In en, this message translates to:
  /// **'This event no longer exists.'**
  String get wsEventGone;

  /// No description provided for @stResults.
  ///
  /// In en, this message translates to:
  /// **'Measured tasks'**
  String get stResults;

  /// No description provided for @stSyncAssistant.
  ///
  /// In en, this message translates to:
  /// **'Sync and assistant'**
  String get stSyncAssistant;

  /// No description provided for @apCardStyle.
  ///
  /// In en, this message translates to:
  /// **'Cards'**
  String get apCardStyle;

  /// No description provided for @apCardStyleHint.
  ///
  /// In en, this message translates to:
  /// **'How tasks, events and lists show their colour in the Overview and on the Timeline.'**
  String get apCardStyleHint;

  /// No description provided for @apCardSideBar.
  ///
  /// In en, this message translates to:
  /// **'Side bar'**
  String get apCardSideBar;

  /// No description provided for @apCardFilled.
  ///
  /// In en, this message translates to:
  /// **'Filled'**
  String get apCardFilled;

  /// No description provided for @calColours.
  ///
  /// In en, this message translates to:
  /// **'Colours'**
  String get calColours;

  /// No description provided for @calColoursHint.
  ///
  /// In en, this message translates to:
  /// **'Saturday and Sunday in the calendars and on the Timeline, and the Timeline\'s day headers.'**
  String get calColoursHint;

  /// No description provided for @calSaturday.
  ///
  /// In en, this message translates to:
  /// **'Saturday'**
  String get calSaturday;

  /// No description provided for @calSunday.
  ///
  /// In en, this message translates to:
  /// **'Sunday'**
  String get calSunday;

  /// No description provided for @calDayHeaders.
  ///
  /// In en, this message translates to:
  /// **'Day headers on the Timeline'**
  String get calDayHeaders;

  /// No description provided for @calDayHeadersHint.
  ///
  /// In en, this message translates to:
  /// **'As the theme. Today, Saturday and Sunday keep their own.'**
  String get calDayHeadersHint;

  /// No description provided for @calColourNone.
  ///
  /// In en, this message translates to:
  /// **'None (as the theme)'**
  String get calColourNone;

  /// No description provided for @cpHex.
  ///
  /// In en, this message translates to:
  /// **'Hex code'**
  String get cpHex;

  /// No description provided for @cpSample.
  ///
  /// In en, this message translates to:
  /// **'Sat 12 · Sun 13'**
  String get cpSample;

  /// No description provided for @cpNone.
  ///
  /// In en, this message translates to:
  /// **'No colour'**
  String get cpNone;

  /// No description provided for @cpUse.
  ///
  /// In en, this message translates to:
  /// **'Use'**
  String get cpUse;

  /// No description provided for @cpShade.
  ///
  /// In en, this message translates to:
  /// **'Shade: saturation and brightness'**
  String get cpShade;

  /// No description provided for @cpHue.
  ///
  /// In en, this message translates to:
  /// **'Hue'**
  String get cpHue;

  /// No description provided for @docNewMindmap.
  ///
  /// In en, this message translates to:
  /// **'New mind map'**
  String get docNewMindmap;

  /// No description provided for @docNewFlowchart.
  ///
  /// In en, this message translates to:
  /// **'New flowchart'**
  String get docNewFlowchart;

  /// No description provided for @docNewSketch.
  ///
  /// In en, this message translates to:
  /// **'New sketch'**
  String get docNewSketch;

  /// No description provided for @docNewFlashcards.
  ///
  /// In en, this message translates to:
  /// **'New flashcards'**
  String get docNewFlashcards;

  /// No description provided for @docComingSoon.
  ///
  /// In en, this message translates to:
  /// **'{what}: coming in a later version.'**
  String docComingSoon(String what);

  /// No description provided for @tlShowGrid.
  ///
  /// In en, this message translates to:
  /// **'Show as a time grid'**
  String get tlShowGrid;

  /// No description provided for @tlShowList.
  ///
  /// In en, this message translates to:
  /// **'Show as a list'**
  String get tlShowList;

  /// No description provided for @tlSkipEmptyDays.
  ///
  /// In en, this message translates to:
  /// **'Skip days without items'**
  String get tlSkipEmptyDays;

  /// No description provided for @tlShowEveryDay.
  ///
  /// In en, this message translates to:
  /// **'Show every day'**
  String get tlShowEveryDay;

  /// No description provided for @stLinkPreview.
  ///
  /// In en, this message translates to:
  /// **'A linked document'**
  String get stLinkPreview;

  /// No description provided for @stLinkPreviewHint.
  ///
  /// In en, this message translates to:
  /// **'Tapping a link shows the start of the document; then open it or read on'**
  String get stLinkPreviewHint;

  /// No description provided for @stLinkPreviewSheet.
  ///
  /// In en, this message translates to:
  /// **'At the bottom'**
  String get stLinkPreviewSheet;

  /// No description provided for @stLinkPreviewPopup.
  ///
  /// In en, this message translates to:
  /// **'In a popup'**
  String get stLinkPreviewPopup;

  /// No description provided for @docToolToggle.
  ///
  /// In en, this message translates to:
  /// **'Collapsible (toggle)'**
  String get docToolToggle;

  /// No description provided for @docToggleOpen.
  ///
  /// In en, this message translates to:
  /// **'Show what is in it'**
  String get docToggleOpen;

  /// No description provided for @docToggleClose.
  ///
  /// In en, this message translates to:
  /// **'Hide what is in it'**
  String get docToggleClose;

  /// No description provided for @docFoldedLines.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 more line} other{{count} more lines}}'**
  String docFoldedLines(int count);

  /// No description provided for @addKindTask.
  ///
  /// In en, this message translates to:
  /// **'Task'**
  String get addKindTask;

  /// No description provided for @addKindEvent.
  ///
  /// In en, this message translates to:
  /// **'Event'**
  String get addKindEvent;

  /// No description provided for @addNewSubtask.
  ///
  /// In en, this message translates to:
  /// **'New subtask'**
  String get addNewSubtask;

  /// No description provided for @addWhen.
  ///
  /// In en, this message translates to:
  /// **'When'**
  String get addWhen;

  /// No description provided for @addStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get addStart;

  /// No description provided for @addEnd.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get addEnd;

  /// No description provided for @addDue.
  ///
  /// In en, this message translates to:
  /// **'Due'**
  String get addDue;

  /// No description provided for @addRepeat.
  ///
  /// In en, this message translates to:
  /// **'Repeat'**
  String get addRepeat;

  /// No description provided for @addFullPage.
  ///
  /// In en, this message translates to:
  /// **'Open the full page'**
  String get addFullPage;

  /// No description provided for @addTitleNeeded.
  ///
  /// In en, this message translates to:
  /// **'Enter a title.'**
  String get addTitleNeeded;

  /// No description provided for @addStartNeeded.
  ///
  /// In en, this message translates to:
  /// **'Choose when it starts.'**
  String get addStartNeeded;

  /// No description provided for @addSavedNotAll.
  ///
  /// In en, this message translates to:
  /// **'It was added, but not all of it: {why}'**
  String addSavedNotAll(String why);

  /// No description provided for @spanLabel.
  ///
  /// In en, this message translates to:
  /// **'{n}. {when}'**
  String spanLabel(int n, String when);

  /// No description provided for @whenOnGrid.
  ///
  /// In en, this message translates to:
  /// **'Choose on the time grid'**
  String get whenOnGrid;

  /// No description provided for @whenOnFields.
  ///
  /// In en, this message translates to:
  /// **'Choose with the fields'**
  String get whenOnFields;

  /// No description provided for @gridSpansHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a free time to add it. The first is its own time; the others are other times.'**
  String get gridSpansHint;

  /// No description provided for @gridZoneFirst.
  ///
  /// In en, this message translates to:
  /// **'The grid uses this device\'s clock: set the time zone to this device\'s first.'**
  String get gridZoneFirst;

  /// No description provided for @spanRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove {when}'**
  String spanRemove(String when);

  /// No description provided for @itemTimes.
  ///
  /// In en, this message translates to:
  /// **'Its times'**
  String get itemTimes;

  /// No description provided for @itemTimesGrid.
  ///
  /// In en, this message translates to:
  /// **'Grid'**
  String get itemTimesGrid;

  /// No description provided for @itemTimesList.
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get itemTimesList;

  /// No description provided for @itemTimesNone.
  ///
  /// In en, this message translates to:
  /// **'Nothing is planned for it yet.'**
  String get itemTimesNone;

  /// UX25: the grid's + on a chosen span: a document to read then.
  ///
  /// In en, this message translates to:
  /// **'Pin a document here'**
  String get calPinDocument;

  /// No description provided for @calPickDocument.
  ///
  /// In en, this message translates to:
  /// **'Pin which document?'**
  String get calPickDocument;

  /// No description provided for @calNoDocuments.
  ///
  /// In en, this message translates to:
  /// **'No documents yet.'**
  String get calNoDocuments;

  /// UX25: a pinned document's time.
  ///
  /// In en, this message translates to:
  /// **'To read, {time}'**
  String pinToRead(String time);

  /// No description provided for @pinRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove the pin'**
  String get pinRemove;

  /// No description provided for @pinOpen.
  ///
  /// In en, this message translates to:
  /// **'Open the document'**
  String get pinOpen;

  /// UX26: the drawer's last entry and a Settings row: the navigation's order and what it shows.
  ///
  /// In en, this message translates to:
  /// **'Arrange the menu'**
  String get navArrange;

  /// No description provided for @navArrangeSetting.
  ///
  /// In en, this message translates to:
  /// **'Its order and what it shows, on this device'**
  String get navArrangeSetting;

  /// No description provided for @navArrangeTitle.
  ///
  /// In en, this message translates to:
  /// **'Arrange the menu'**
  String get navArrangeTitle;

  /// No description provided for @navArrangeHint.
  ///
  /// In en, this message translates to:
  /// **'Drag by the handle to change the order; untick to hide. Only on this device.'**
  String get navArrangeHint;

  /// No description provided for @navArrangeDrag.
  ///
  /// In en, this message translates to:
  /// **'Drag {name}'**
  String navArrangeDrag(String name);

  /// No description provided for @navArrangeAlways.
  ///
  /// In en, this message translates to:
  /// **'Always shown'**
  String get navArrangeAlways;

  /// No description provided for @navArrangeReset.
  ///
  /// In en, this message translates to:
  /// **'As at first'**
  String get navArrangeReset;

  /// No description provided for @navArrangeDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get navArrangeDone;

  /// UX28: a folder of documents (one level, as a list of tasks).
  ///
  /// In en, this message translates to:
  /// **'New folder'**
  String get docNewFolder;

  /// No description provided for @docRenameFolder.
  ///
  /// In en, this message translates to:
  /// **'Rename folder'**
  String get docRenameFolder;

  /// No description provided for @docNotInFolder.
  ///
  /// In en, this message translates to:
  /// **'Not in a folder'**
  String get docNotInFolder;

  /// No description provided for @docMoveToFolder.
  ///
  /// In en, this message translates to:
  /// **'Move to folder…'**
  String get docMoveToFolder;

  /// No description provided for @docPickFolder.
  ///
  /// In en, this message translates to:
  /// **'Move to which folder?'**
  String get docPickFolder;

  /// No description provided for @docNoFolder.
  ///
  /// In en, this message translates to:
  /// **'No folder'**
  String get docNoFolder;

  /// No description provided for @docFolderTrashed.
  ///
  /// In en, this message translates to:
  /// **'\"{title}\" moved to the trash with its documents.'**
  String docFolderTrashed(String title);

  /// No description provided for @docFolderCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Empty} =1{1 document} other{{count} documents}}'**
  String docFolderCount(int count);

  /// No description provided for @docFolderEmpty.
  ///
  /// In en, this message translates to:
  /// **'There are no documents in this folder yet.'**
  String get docFolderEmpty;

  /// UX29: the mind map editor (the Mindmap packages); its words.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get mmUndo;

  /// No description provided for @mmRedo.
  ///
  /// In en, this message translates to:
  /// **'Redo'**
  String get mmRedo;

  /// No description provided for @mmAddChild.
  ///
  /// In en, this message translates to:
  /// **'Add child'**
  String get mmAddChild;

  /// No description provided for @mmAddSibling.
  ///
  /// In en, this message translates to:
  /// **'Add sibling'**
  String get mmAddSibling;

  /// No description provided for @mmEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit text'**
  String get mmEdit;

  /// No description provided for @mmDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get mmDelete;

  /// No description provided for @mmDeleteNodeOnly.
  ///
  /// In en, this message translates to:
  /// **'Delete node, keep children'**
  String get mmDeleteNodeOnly;

  /// No description provided for @mmDuplicate.
  ///
  /// In en, this message translates to:
  /// **'Duplicate branch'**
  String get mmDuplicate;

  /// No description provided for @mmPromote.
  ///
  /// In en, this message translates to:
  /// **'Move up a level'**
  String get mmPromote;

  /// No description provided for @mmDemote.
  ///
  /// In en, this message translates to:
  /// **'Move down a level'**
  String get mmDemote;

  /// No description provided for @mmMoveUp.
  ///
  /// In en, this message translates to:
  /// **'Move up'**
  String get mmMoveUp;

  /// No description provided for @mmMoveDown.
  ///
  /// In en, this message translates to:
  /// **'Move down'**
  String get mmMoveDown;

  /// No description provided for @mmCollapse.
  ///
  /// In en, this message translates to:
  /// **'Collapse'**
  String get mmCollapse;

  /// No description provided for @mmExpand.
  ///
  /// In en, this message translates to:
  /// **'Expand'**
  String get mmExpand;

  /// No description provided for @mmExpandAll.
  ///
  /// In en, this message translates to:
  /// **'Expand all'**
  String get mmExpandAll;

  /// No description provided for @mmCollapseAll.
  ///
  /// In en, this message translates to:
  /// **'Collapse all'**
  String get mmCollapseAll;

  /// No description provided for @mmFocusBranch.
  ///
  /// In en, this message translates to:
  /// **'Focus on branch'**
  String get mmFocusBranch;

  /// No description provided for @mmShowWholeMap.
  ///
  /// In en, this message translates to:
  /// **'Show whole map'**
  String get mmShowWholeMap;

  /// No description provided for @mmFitToScreen.
  ///
  /// In en, this message translates to:
  /// **'Fit to screen'**
  String get mmFitToScreen;

  /// No description provided for @mmCenterRoot.
  ///
  /// In en, this message translates to:
  /// **'Center root'**
  String get mmCenterRoot;

  /// No description provided for @mmCenterSelected.
  ///
  /// In en, this message translates to:
  /// **'Center selected'**
  String get mmCenterSelected;

  /// No description provided for @mmZoomIn.
  ///
  /// In en, this message translates to:
  /// **'Zoom in'**
  String get mmZoomIn;

  /// No description provided for @mmZoomOut.
  ///
  /// In en, this message translates to:
  /// **'Zoom out'**
  String get mmZoomOut;

  /// No description provided for @mmLink.
  ///
  /// In en, this message translates to:
  /// **'Link to another node'**
  String get mmLink;

  /// No description provided for @mmLinkHint.
  ///
  /// In en, this message translates to:
  /// **'Tap the node to link to'**
  String get mmLinkHint;

  /// No description provided for @mmCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get mmCancel;

  /// No description provided for @mmDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get mmDone;

  /// No description provided for @mmSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get mmSearch;

  /// No description provided for @mmSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search text and notes'**
  String get mmSearchHint;

  /// No description provided for @mmNoResults.
  ///
  /// In en, this message translates to:
  /// **'No results'**
  String get mmNoResults;

  /// No description provided for @mmLayout.
  ///
  /// In en, this message translates to:
  /// **'Layout'**
  String get mmLayout;

  /// No description provided for @mmTheme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get mmTheme;

  /// No description provided for @mmExportTitle.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get mmExportTitle;

  /// No description provided for @mmImportTitle.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get mmImportTitle;

  /// No description provided for @mmProperties.
  ///
  /// In en, this message translates to:
  /// **'Properties'**
  String get mmProperties;

  /// No description provided for @mmOutline.
  ///
  /// In en, this message translates to:
  /// **'Outline'**
  String get mmOutline;

  /// No description provided for @mmText.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get mmText;

  /// No description provided for @mmNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get mmNotes;

  /// No description provided for @mmTags.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get mmTags;

  /// No description provided for @mmAddTag.
  ///
  /// In en, this message translates to:
  /// **'Add tag'**
  String get mmAddTag;

  /// No description provided for @mmReferences.
  ///
  /// In en, this message translates to:
  /// **'Links to items'**
  String get mmReferences;

  /// No description provided for @mmAddReference.
  ///
  /// In en, this message translates to:
  /// **'Link an item'**
  String get mmAddReference;

  /// No description provided for @mmRelationships.
  ///
  /// In en, this message translates to:
  /// **'Links between nodes'**
  String get mmRelationships;

  /// No description provided for @mmRelationshipLabel.
  ///
  /// In en, this message translates to:
  /// **'Label'**
  String get mmRelationshipLabel;

  /// No description provided for @mmRemoveRelationship.
  ///
  /// In en, this message translates to:
  /// **'Remove link'**
  String get mmRemoveRelationship;

  /// No description provided for @mmReverseRelationship.
  ///
  /// In en, this message translates to:
  /// **'Reverse direction'**
  String get mmReverseRelationship;

  /// No description provided for @mmBackground.
  ///
  /// In en, this message translates to:
  /// **'Fill'**
  String get mmBackground;

  /// No description provided for @mmTextColor.
  ///
  /// In en, this message translates to:
  /// **'Text colour'**
  String get mmTextColor;

  /// No description provided for @mmShape.
  ///
  /// In en, this message translates to:
  /// **'Shape'**
  String get mmShape;

  /// No description provided for @mmBorder.
  ///
  /// In en, this message translates to:
  /// **'Border'**
  String get mmBorder;

  /// No description provided for @mmIcon.
  ///
  /// In en, this message translates to:
  /// **'Icon'**
  String get mmIcon;

  /// No description provided for @mmBold.
  ///
  /// In en, this message translates to:
  /// **'Bold'**
  String get mmBold;

  /// No description provided for @mmItalic.
  ///
  /// In en, this message translates to:
  /// **'Italic'**
  String get mmItalic;

  /// No description provided for @mmAlignment.
  ///
  /// In en, this message translates to:
  /// **'Alignment'**
  String get mmAlignment;

  /// No description provided for @mmClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get mmClear;

  /// No description provided for @mmNoSelection.
  ///
  /// In en, this message translates to:
  /// **'Select a node to see its properties'**
  String get mmNoSelection;

  /// No description provided for @mmMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get mmMore;

  /// No description provided for @mmHiddenNodes.
  ///
  /// In en, this message translates to:
  /// **'hidden'**
  String get mmHiddenNodes;

  /// No description provided for @mmMissingReference.
  ///
  /// In en, this message translates to:
  /// **'Not available'**
  String get mmMissingReference;

  /// No description provided for @mmMinimap.
  ///
  /// In en, this message translates to:
  /// **'Mini-map'**
  String get mmMinimap;

  /// No description provided for @mmLayoutLeftToRight.
  ///
  /// In en, this message translates to:
  /// **'Left to right'**
  String get mmLayoutLeftToRight;

  /// No description provided for @mmLayoutRightToLeft.
  ///
  /// In en, this message translates to:
  /// **'Right to left'**
  String get mmLayoutRightToLeft;

  /// No description provided for @mmLayoutTopToBottom.
  ///
  /// In en, this message translates to:
  /// **'Top to bottom'**
  String get mmLayoutTopToBottom;

  /// No description provided for @mmLayoutBalanced.
  ///
  /// In en, this message translates to:
  /// **'Both sides'**
  String get mmLayoutBalanced;

  /// No description provided for @mmLayoutRadial.
  ///
  /// In en, this message translates to:
  /// **'Radial'**
  String get mmLayoutRadial;

  /// No description provided for @mmShapeRounded.
  ///
  /// In en, this message translates to:
  /// **'Rounded'**
  String get mmShapeRounded;

  /// No description provided for @mmShapeRectangle.
  ///
  /// In en, this message translates to:
  /// **'Rectangle'**
  String get mmShapeRectangle;

  /// No description provided for @mmShapeEllipse.
  ///
  /// In en, this message translates to:
  /// **'Ellipse'**
  String get mmShapeEllipse;

  /// No description provided for @mmShapePill.
  ///
  /// In en, this message translates to:
  /// **'Pill'**
  String get mmShapePill;

  /// No description provided for @mmShapeUnderline.
  ///
  /// In en, this message translates to:
  /// **'Underline'**
  String get mmShapeUnderline;

  /// No description provided for @mmShapeNone.
  ///
  /// In en, this message translates to:
  /// **'No shape'**
  String get mmShapeNone;

  /// No description provided for @mmBorderSolid.
  ///
  /// In en, this message translates to:
  /// **'Solid'**
  String get mmBorderSolid;

  /// No description provided for @mmBorderDashed.
  ///
  /// In en, this message translates to:
  /// **'Dashed'**
  String get mmBorderDashed;

  /// No description provided for @mmBorderDotted.
  ///
  /// In en, this message translates to:
  /// **'Dotted'**
  String get mmBorderDotted;

  /// No description provided for @mmBorderNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get mmBorderNone;

  /// No description provided for @mmAlignStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get mmAlignStart;

  /// No description provided for @mmAlignCenter.
  ///
  /// In en, this message translates to:
  /// **'Center'**
  String get mmAlignCenter;

  /// No description provided for @mmAlignEnd.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get mmAlignEnd;

  /// No description provided for @mmExportPng.
  ///
  /// In en, this message translates to:
  /// **'Export as an image (PNG)'**
  String get mmExportPng;

  /// No description provided for @mmExportPdf.
  ///
  /// In en, this message translates to:
  /// **'Export as PDF'**
  String get mmExportPdf;

  /// No description provided for @mmExportSvg.
  ///
  /// In en, this message translates to:
  /// **'Export as SVG'**
  String get mmExportSvg;

  /// No description provided for @mmExportOpml.
  ///
  /// In en, this message translates to:
  /// **'Export as an outline (OPML)'**
  String get mmExportOpml;

  /// No description provided for @mmExportMarkdown.
  ///
  /// In en, this message translates to:
  /// **'Export as Markdown'**
  String get mmExportMarkdown;

  /// No description provided for @mmExportFailed.
  ///
  /// In en, this message translates to:
  /// **'The mind map could not be exported.'**
  String get mmExportFailed;

  /// UX30: the flowchart editor (the Flowchart packages); its words.
  ///
  /// In en, this message translates to:
  /// **'Flowchart canvas'**
  String get fcCanvasLabel;

  /// No description provided for @fcUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get fcUndo;

  /// No description provided for @fcRedo.
  ///
  /// In en, this message translates to:
  /// **'Redo'**
  String get fcRedo;

  /// No description provided for @fcDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get fcDelete;

  /// No description provided for @fcDuplicate.
  ///
  /// In en, this message translates to:
  /// **'Duplicate'**
  String get fcDuplicate;

  /// No description provided for @fcCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get fcCopy;

  /// No description provided for @fcCut.
  ///
  /// In en, this message translates to:
  /// **'Cut'**
  String get fcCut;

  /// No description provided for @fcPaste.
  ///
  /// In en, this message translates to:
  /// **'Paste'**
  String get fcPaste;

  /// No description provided for @fcSelectAll.
  ///
  /// In en, this message translates to:
  /// **'Select all'**
  String get fcSelectAll;

  /// No description provided for @fcGroup.
  ///
  /// In en, this message translates to:
  /// **'Group'**
  String get fcGroup;

  /// No description provided for @fcUngroup.
  ///
  /// In en, this message translates to:
  /// **'Ungroup'**
  String get fcUngroup;

  /// No description provided for @fcEditText.
  ///
  /// In en, this message translates to:
  /// **'Edit text'**
  String get fcEditText;

  /// No description provided for @fcZoomIn.
  ///
  /// In en, this message translates to:
  /// **'Zoom in'**
  String get fcZoomIn;

  /// No description provided for @fcZoomOut.
  ///
  /// In en, this message translates to:
  /// **'Zoom out'**
  String get fcZoomOut;

  /// No description provided for @fcFitToScreen.
  ///
  /// In en, this message translates to:
  /// **'Fit to screen'**
  String get fcFitToScreen;

  /// No description provided for @fcActualSize.
  ///
  /// In en, this message translates to:
  /// **'Actual size'**
  String get fcActualSize;

  /// No description provided for @fcCenterOnSelection.
  ///
  /// In en, this message translates to:
  /// **'Center on selection'**
  String get fcCenterOnSelection;

  /// No description provided for @fcSnapToGrid.
  ///
  /// In en, this message translates to:
  /// **'Snap to grid'**
  String get fcSnapToGrid;

  /// No description provided for @fcShowGrid.
  ///
  /// In en, this message translates to:
  /// **'Show grid'**
  String get fcShowGrid;

  /// No description provided for @fcPanTool.
  ///
  /// In en, this message translates to:
  /// **'Pan tool'**
  String get fcPanTool;

  /// No description provided for @fcSelectTool.
  ///
  /// In en, this message translates to:
  /// **'Select tool'**
  String get fcSelectTool;

  /// No description provided for @fcAddStep.
  ///
  /// In en, this message translates to:
  /// **'Add step here'**
  String get fcAddStep;

  /// No description provided for @fcPalette.
  ///
  /// In en, this message translates to:
  /// **'Shapes'**
  String get fcPalette;

  /// No description provided for @fcProperties.
  ///
  /// In en, this message translates to:
  /// **'Properties'**
  String get fcProperties;

  /// No description provided for @fcText.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get fcText;

  /// No description provided for @fcNote.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get fcNote;

  /// No description provided for @fcType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get fcType;

  /// No description provided for @fcShape.
  ///
  /// In en, this message translates to:
  /// **'Shape'**
  String get fcShape;

  /// No description provided for @fcFillColor.
  ///
  /// In en, this message translates to:
  /// **'Fill color'**
  String get fcFillColor;

  /// No description provided for @fcLabel.
  ///
  /// In en, this message translates to:
  /// **'Label'**
  String get fcLabel;

  /// No description provided for @fcCondition.
  ///
  /// In en, this message translates to:
  /// **'Condition'**
  String get fcCondition;

  /// No description provided for @fcRoute.
  ///
  /// In en, this message translates to:
  /// **'Connector'**
  String get fcRoute;

  /// No description provided for @fcDirection.
  ///
  /// In en, this message translates to:
  /// **'Arrows'**
  String get fcDirection;

  /// No description provided for @fcLineStyle.
  ///
  /// In en, this message translates to:
  /// **'Line'**
  String get fcLineStyle;

  /// No description provided for @fcTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get fcTitle;

  /// No description provided for @fcNothingSelected.
  ///
  /// In en, this message translates to:
  /// **'Nothing selected'**
  String get fcNothingSelected;

  /// No description provided for @fcManySelected.
  ///
  /// In en, this message translates to:
  /// **'Several items selected'**
  String get fcManySelected;

  /// No description provided for @fcDefaultColor.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get fcDefaultColor;

  /// No description provided for @fcTextColor.
  ///
  /// In en, this message translates to:
  /// **'Text color'**
  String get fcTextColor;

  /// No description provided for @fcLineColor.
  ///
  /// In en, this message translates to:
  /// **'Line color'**
  String get fcLineColor;

  /// No description provided for @fcBold.
  ///
  /// In en, this message translates to:
  /// **'Bold'**
  String get fcBold;

  /// No description provided for @fcItalic.
  ///
  /// In en, this message translates to:
  /// **'Italic'**
  String get fcItalic;

  /// No description provided for @fcFontSize.
  ///
  /// In en, this message translates to:
  /// **'Text size'**
  String get fcFontSize;

  /// No description provided for @fcTags.
  ///
  /// In en, this message translates to:
  /// **'Tags (comma separated)'**
  String get fcTags;

  /// No description provided for @fcIcon.
  ///
  /// In en, this message translates to:
  /// **'Icon'**
  String get fcIcon;

  /// No description provided for @fcLineWidth.
  ///
  /// In en, this message translates to:
  /// **'Line width'**
  String get fcLineWidth;

  /// No description provided for @fcResetRoute.
  ///
  /// In en, this message translates to:
  /// **'Reset route'**
  String get fcResetRoute;

  /// No description provided for @fcWaypoints.
  ///
  /// In en, this message translates to:
  /// **'Bend points'**
  String get fcWaypoints;

  /// No description provided for @fcLanes.
  ///
  /// In en, this message translates to:
  /// **'Swimlanes'**
  String get fcLanes;

  /// No description provided for @fcAddLane.
  ///
  /// In en, this message translates to:
  /// **'Add lane'**
  String get fcAddLane;

  /// No description provided for @fcLaneSize.
  ///
  /// In en, this message translates to:
  /// **'Lane width'**
  String get fcLaneSize;

  /// No description provided for @fcMoveEarlier.
  ///
  /// In en, this message translates to:
  /// **'Move up'**
  String get fcMoveEarlier;

  /// No description provided for @fcMoveLater.
  ///
  /// In en, this message translates to:
  /// **'Move down'**
  String get fcMoveLater;

  /// No description provided for @fcDeleteLane.
  ///
  /// In en, this message translates to:
  /// **'Delete lane'**
  String get fcDeleteLane;

  /// No description provided for @fcLaneOrientation.
  ///
  /// In en, this message translates to:
  /// **'Lane direction'**
  String get fcLaneOrientation;

  /// No description provided for @fcLaneRows.
  ///
  /// In en, this message translates to:
  /// **'Rows'**
  String get fcLaneRows;

  /// No description provided for @fcLaneColumns.
  ///
  /// In en, this message translates to:
  /// **'Columns'**
  String get fcLaneColumns;

  /// No description provided for @fcProfile.
  ///
  /// In en, this message translates to:
  /// **'Checks'**
  String get fcProfile;

  /// No description provided for @fcProfileBasic.
  ///
  /// In en, this message translates to:
  /// **'Basic'**
  String get fcProfileBasic;

  /// No description provided for @fcProfileProcess.
  ///
  /// In en, this message translates to:
  /// **'Process'**
  String get fcProfileProcess;

  /// No description provided for @fcProfileStrict.
  ///
  /// In en, this message translates to:
  /// **'Strict'**
  String get fcProfileStrict;

  /// No description provided for @fcOpenSubprocess.
  ///
  /// In en, this message translates to:
  /// **'Open subprocess'**
  String get fcOpenSubprocess;

  /// No description provided for @fcCreateSubprocess.
  ///
  /// In en, this message translates to:
  /// **'Create subprocess'**
  String get fcCreateSubprocess;

  /// No description provided for @fcAutoLayout.
  ///
  /// In en, this message translates to:
  /// **'Auto layout'**
  String get fcAutoLayout;

  /// No description provided for @fcLayoutTb.
  ///
  /// In en, this message translates to:
  /// **'Top to bottom'**
  String get fcLayoutTb;

  /// No description provided for @fcLayoutBt.
  ///
  /// In en, this message translates to:
  /// **'Bottom to top'**
  String get fcLayoutBt;

  /// No description provided for @fcLayoutLr.
  ///
  /// In en, this message translates to:
  /// **'Left to right'**
  String get fcLayoutLr;

  /// No description provided for @fcLayoutRl.
  ///
  /// In en, this message translates to:
  /// **'Right to left'**
  String get fcLayoutRl;

  /// No description provided for @fcApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get fcApply;

  /// No description provided for @fcCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get fcCancel;

  /// No description provided for @fcSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get fcSearch;

  /// No description provided for @fcAllTypes.
  ///
  /// In en, this message translates to:
  /// **'All types'**
  String get fcAllTypes;

  /// No description provided for @fcNoMatches.
  ///
  /// In en, this message translates to:
  /// **'No matches'**
  String get fcNoMatches;

  /// No description provided for @fcPrevious.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get fcPrevious;

  /// No description provided for @fcNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get fcNext;

  /// No description provided for @fcSelectUpstream.
  ///
  /// In en, this message translates to:
  /// **'Select incoming path'**
  String get fcSelectUpstream;

  /// No description provided for @fcSelectDownstream.
  ///
  /// In en, this message translates to:
  /// **'Select outgoing path'**
  String get fcSelectDownstream;

  /// No description provided for @fcSelectConnected.
  ///
  /// In en, this message translates to:
  /// **'Select connected'**
  String get fcSelectConnected;

  /// No description provided for @fcEditLabel.
  ///
  /// In en, this message translates to:
  /// **'Edit label'**
  String get fcEditLabel;

  /// No description provided for @fcDiagnostics.
  ///
  /// In en, this message translates to:
  /// **'Diagram check'**
  String get fcDiagnostics;

  /// No description provided for @fcNoProblems.
  ///
  /// In en, this message translates to:
  /// **'No problems found.'**
  String get fcNoProblems;

  /// No description provided for @fcMiniMap.
  ///
  /// In en, this message translates to:
  /// **'Overview map'**
  String get fcMiniMap;

  /// No description provided for @fcTypeStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get fcTypeStart;

  /// No description provided for @fcTypeEnd.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get fcTypeEnd;

  /// No description provided for @fcTypeProcess.
  ///
  /// In en, this message translates to:
  /// **'Process'**
  String get fcTypeProcess;

  /// No description provided for @fcTypeDecision.
  ///
  /// In en, this message translates to:
  /// **'Decision'**
  String get fcTypeDecision;

  /// No description provided for @fcTypeInput.
  ///
  /// In en, this message translates to:
  /// **'Input'**
  String get fcTypeInput;

  /// No description provided for @fcTypeOutput.
  ///
  /// In en, this message translates to:
  /// **'Output'**
  String get fcTypeOutput;

  /// No description provided for @fcTypeDocument.
  ///
  /// In en, this message translates to:
  /// **'Document'**
  String get fcTypeDocument;

  /// No description provided for @fcTypeDatabase.
  ///
  /// In en, this message translates to:
  /// **'Database'**
  String get fcTypeDatabase;

  /// No description provided for @fcTypeSubprocess.
  ///
  /// In en, this message translates to:
  /// **'Subprocess'**
  String get fcTypeSubprocess;

  /// No description provided for @fcTypeConnector.
  ///
  /// In en, this message translates to:
  /// **'Connector'**
  String get fcTypeConnector;

  /// No description provided for @fcTypeManualOperation.
  ///
  /// In en, this message translates to:
  /// **'Manual operation'**
  String get fcTypeManualOperation;

  /// No description provided for @fcTypeAnnotation.
  ///
  /// In en, this message translates to:
  /// **'Annotation'**
  String get fcTypeAnnotation;

  /// No description provided for @fcExportPng.
  ///
  /// In en, this message translates to:
  /// **'Export as an image (PNG)'**
  String get fcExportPng;

  /// No description provided for @fcExportJson.
  ///
  /// In en, this message translates to:
  /// **'Export as a flowchart file (JSON)'**
  String get fcExportJson;

  /// No description provided for @fcExportFailed.
  ///
  /// In en, this message translates to:
  /// **'The flowchart could not be exported.'**
  String get fcExportFailed;

  /// S5-2: the sketch editor (the Sketch packages); its words.
  ///
  /// In en, this message translates to:
  /// **'Pen'**
  String get skToolPen;

  /// No description provided for @skToolEraser.
  ///
  /// In en, this message translates to:
  /// **'Stroke eraser'**
  String get skToolEraser;

  /// No description provided for @skToolSelect.
  ///
  /// In en, this message translates to:
  /// **'Select and transform'**
  String get skToolSelect;

  /// No description provided for @skToolPan.
  ///
  /// In en, this message translates to:
  /// **'Pan'**
  String get skToolPan;

  /// No description provided for @skToolShape.
  ///
  /// In en, this message translates to:
  /// **'Shape'**
  String get skToolShape;

  /// No description provided for @skToolText.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get skToolText;

  /// No description provided for @skToolSticky.
  ///
  /// In en, this message translates to:
  /// **'Sticky note'**
  String get skToolSticky;

  /// No description provided for @skToolFrame.
  ///
  /// In en, this message translates to:
  /// **'Frame'**
  String get skToolFrame;

  /// No description provided for @skToolConnector.
  ///
  /// In en, this message translates to:
  /// **'Connector'**
  String get skToolConnector;

  /// No description provided for @skShapeRectangle.
  ///
  /// In en, this message translates to:
  /// **'Rectangle'**
  String get skShapeRectangle;

  /// No description provided for @skShapeRoundedRectangle.
  ///
  /// In en, this message translates to:
  /// **'Rounded rectangle'**
  String get skShapeRoundedRectangle;

  /// No description provided for @skShapeEllipse.
  ///
  /// In en, this message translates to:
  /// **'Ellipse'**
  String get skShapeEllipse;

  /// No description provided for @skShapeTriangle.
  ///
  /// In en, this message translates to:
  /// **'Triangle'**
  String get skShapeTriangle;

  /// No description provided for @skShapePolygon.
  ///
  /// In en, this message translates to:
  /// **'Polygon'**
  String get skShapePolygon;

  /// No description provided for @skShapeLine.
  ///
  /// In en, this message translates to:
  /// **'Line'**
  String get skShapeLine;

  /// No description provided for @skShapeArrow.
  ///
  /// In en, this message translates to:
  /// **'Arrow'**
  String get skShapeArrow;

  /// No description provided for @skShapeFreeform.
  ///
  /// In en, this message translates to:
  /// **'Freeform'**
  String get skShapeFreeform;

  /// No description provided for @skModeWhiteboard.
  ///
  /// In en, this message translates to:
  /// **'Whiteboard mode (switch to Sketch)'**
  String get skModeWhiteboard;

  /// No description provided for @skModeSketch.
  ///
  /// In en, this message translates to:
  /// **'Sketch mode (switch to Whiteboard)'**
  String get skModeSketch;

  /// No description provided for @skShapeTool.
  ///
  /// In en, this message translates to:
  /// **'Shape: {kind}'**
  String skShapeTool(String kind);

  /// No description provided for @skInsertImage.
  ///
  /// In en, this message translates to:
  /// **'Insert image'**
  String get skInsertImage;

  /// No description provided for @skFrames.
  ///
  /// In en, this message translates to:
  /// **'Frames'**
  String get skFrames;

  /// No description provided for @skFrameSelection.
  ///
  /// In en, this message translates to:
  /// **'Frame selection'**
  String get skFrameSelection;

  /// No description provided for @skAddToFrame.
  ///
  /// In en, this message translates to:
  /// **'Add to the selected frame'**
  String get skAddToFrame;

  /// No description provided for @skRemoveFromFrame.
  ///
  /// In en, this message translates to:
  /// **'Remove from frame'**
  String get skRemoveFromFrame;

  /// No description provided for @skDeleteFrameWithContents.
  ///
  /// In en, this message translates to:
  /// **'Delete frame with contents'**
  String get skDeleteFrameWithContents;

  /// No description provided for @skFillNone.
  ///
  /// In en, this message translates to:
  /// **'No fill'**
  String get skFillNone;

  /// No description provided for @skFillLight.
  ///
  /// In en, this message translates to:
  /// **'Light fill'**
  String get skFillLight;

  /// No description provided for @skFillSolid.
  ///
  /// In en, this message translates to:
  /// **'Solid fill'**
  String get skFillSolid;

  /// No description provided for @skFillTooltip.
  ///
  /// In en, this message translates to:
  /// **'Shape fill: {fill}'**
  String skFillTooltip(String fill);

  /// No description provided for @skPolygonSidesTooltip.
  ///
  /// In en, this message translates to:
  /// **'Polygon sides: {sides}'**
  String skPolygonSidesTooltip(int sides);

  /// No description provided for @skPolygonSidesOption.
  ///
  /// In en, this message translates to:
  /// **'{sides} sides'**
  String skPolygonSidesOption(int sides);

  /// No description provided for @skRoutingStraight.
  ///
  /// In en, this message translates to:
  /// **'Straight'**
  String get skRoutingStraight;

  /// No description provided for @skRoutingOrthogonal.
  ///
  /// In en, this message translates to:
  /// **'Orthogonal'**
  String get skRoutingOrthogonal;

  /// No description provided for @skRoutingTooltip.
  ///
  /// In en, this message translates to:
  /// **'Routing: {name}'**
  String skRoutingTooltip(String name);

  /// No description provided for @skHeadNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get skHeadNone;

  /// No description provided for @skHeadArrow.
  ///
  /// In en, this message translates to:
  /// **'Arrow'**
  String get skHeadArrow;

  /// No description provided for @skHeadTriangle.
  ///
  /// In en, this message translates to:
  /// **'Triangle'**
  String get skHeadTriangle;

  /// No description provided for @skHeadStartTooltip.
  ///
  /// In en, this message translates to:
  /// **'Start: {head}'**
  String skHeadStartTooltip(String head);

  /// No description provided for @skHeadEndTooltip.
  ///
  /// In en, this message translates to:
  /// **'End: {head}'**
  String skHeadEndTooltip(String head);

  /// No description provided for @skDashSolid.
  ///
  /// In en, this message translates to:
  /// **'Solid'**
  String get skDashSolid;

  /// No description provided for @skDashDashed.
  ///
  /// In en, this message translates to:
  /// **'Dashed'**
  String get skDashDashed;

  /// No description provided for @skDashDotted.
  ///
  /// In en, this message translates to:
  /// **'Dotted'**
  String get skDashDotted;

  /// No description provided for @skDashTooltip.
  ///
  /// In en, this message translates to:
  /// **'Line: {dash}'**
  String skDashTooltip(String dash);

  /// No description provided for @skRemoveWaypoints.
  ///
  /// In en, this message translates to:
  /// **'Remove waypoints'**
  String get skRemoveWaypoints;

  /// No description provided for @skFontSizeTooltip.
  ///
  /// In en, this message translates to:
  /// **'Font size: {size}'**
  String skFontSizeTooltip(String size);

  /// No description provided for @skBold.
  ///
  /// In en, this message translates to:
  /// **'Bold'**
  String get skBold;

  /// No description provided for @skAlignStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get skAlignStart;

  /// No description provided for @skAlignCenter.
  ///
  /// In en, this message translates to:
  /// **'Center'**
  String get skAlignCenter;

  /// No description provided for @skAlignEnd.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get skAlignEnd;

  /// No description provided for @skAlignTooltip.
  ///
  /// In en, this message translates to:
  /// **'Alignment: {align}'**
  String skAlignTooltip(String align);

  /// No description provided for @skStickyColor.
  ///
  /// In en, this message translates to:
  /// **'Sticky note color'**
  String get skStickyColor;

  /// No description provided for @skBrushPen.
  ///
  /// In en, this message translates to:
  /// **'Pen'**
  String get skBrushPen;

  /// No description provided for @skBrushPencil.
  ///
  /// In en, this message translates to:
  /// **'Pencil'**
  String get skBrushPencil;

  /// No description provided for @skBrushBasic.
  ///
  /// In en, this message translates to:
  /// **'Basic'**
  String get skBrushBasic;

  /// No description provided for @skBrushHighlighter.
  ///
  /// In en, this message translates to:
  /// **'Highlighter'**
  String get skBrushHighlighter;

  /// No description provided for @skBrushTooltip.
  ///
  /// In en, this message translates to:
  /// **'Brush: {type}'**
  String skBrushTooltip(String type);

  /// No description provided for @skColorSwatch.
  ///
  /// In en, this message translates to:
  /// **'Color #{hex}'**
  String skColorSwatch(String hex);

  /// No description provided for @skColorSwatchSelected.
  ///
  /// In en, this message translates to:
  /// **'Color #{hex}, selected'**
  String skColorSwatchSelected(String hex);

  /// No description provided for @skBrushWidth.
  ///
  /// In en, this message translates to:
  /// **'Width {width}'**
  String skBrushWidth(String width);

  /// No description provided for @skBrushOpacity.
  ///
  /// In en, this message translates to:
  /// **'Opacity {percent} %'**
  String skBrushOpacity(int percent);

  /// No description provided for @skUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get skUndo;

  /// No description provided for @skRedo.
  ///
  /// In en, this message translates to:
  /// **'Redo'**
  String get skRedo;

  /// No description provided for @skDeleteSelection.
  ///
  /// In en, this message translates to:
  /// **'Delete selection'**
  String get skDeleteSelection;

  /// No description provided for @skDuplicate.
  ///
  /// In en, this message translates to:
  /// **'Duplicate'**
  String get skDuplicate;

  /// No description provided for @skArrange.
  ///
  /// In en, this message translates to:
  /// **'Arrange'**
  String get skArrange;

  /// No description provided for @skZToFront.
  ///
  /// In en, this message translates to:
  /// **'Bring to front'**
  String get skZToFront;

  /// No description provided for @skZForward.
  ///
  /// In en, this message translates to:
  /// **'Bring forward'**
  String get skZForward;

  /// No description provided for @skZBackward.
  ///
  /// In en, this message translates to:
  /// **'Send backward'**
  String get skZBackward;

  /// No description provided for @skZToBack.
  ///
  /// In en, this message translates to:
  /// **'Send to back'**
  String get skZToBack;

  /// No description provided for @skAlignAndDistribute.
  ///
  /// In en, this message translates to:
  /// **'Align and distribute'**
  String get skAlignAndDistribute;

  /// No description provided for @skAlignLeft.
  ///
  /// In en, this message translates to:
  /// **'Align left'**
  String get skAlignLeft;

  /// No description provided for @skAlignCenterX.
  ///
  /// In en, this message translates to:
  /// **'Align centers horizontally'**
  String get skAlignCenterX;

  /// No description provided for @skAlignRight.
  ///
  /// In en, this message translates to:
  /// **'Align right'**
  String get skAlignRight;

  /// No description provided for @skAlignTop.
  ///
  /// In en, this message translates to:
  /// **'Align top'**
  String get skAlignTop;

  /// No description provided for @skAlignMiddle.
  ///
  /// In en, this message translates to:
  /// **'Align middles vertically'**
  String get skAlignMiddle;

  /// No description provided for @skAlignBottom.
  ///
  /// In en, this message translates to:
  /// **'Align bottom'**
  String get skAlignBottom;

  /// No description provided for @skDistributeH.
  ///
  /// In en, this message translates to:
  /// **'Distribute horizontally'**
  String get skDistributeH;

  /// No description provided for @skDistributeV.
  ///
  /// In en, this message translates to:
  /// **'Distribute vertically'**
  String get skDistributeV;

  /// No description provided for @skFitToContent.
  ///
  /// In en, this message translates to:
  /// **'Fit to content'**
  String get skFitToContent;

  /// No description provided for @skZoom100.
  ///
  /// In en, this message translates to:
  /// **'Zoom to 100 %'**
  String get skZoom100;

  /// No description provided for @skLayers.
  ///
  /// In en, this message translates to:
  /// **'Layers'**
  String get skLayers;

  /// No description provided for @skAddLayer.
  ///
  /// In en, this message translates to:
  /// **'Add layer'**
  String get skAddLayer;

  /// No description provided for @skLayerCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No elements} =1{1 element} other{{count} elements}}'**
  String skLayerCount(int count);

  /// No description provided for @skHideLayer.
  ///
  /// In en, this message translates to:
  /// **'Hide'**
  String get skHideLayer;

  /// No description provided for @skShowLayer.
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get skShowLayer;

  /// No description provided for @skLockLayer.
  ///
  /// In en, this message translates to:
  /// **'Lock'**
  String get skLockLayer;

  /// No description provided for @skUnlockLayer.
  ///
  /// In en, this message translates to:
  /// **'Unlock'**
  String get skUnlockLayer;

  /// No description provided for @skUntitled.
  ///
  /// In en, this message translates to:
  /// **'Untitled sketch'**
  String get skUntitled;

  /// No description provided for @skLayerName.
  ///
  /// In en, this message translates to:
  /// **'Layer {number}'**
  String skLayerName(int number);

  /// No description provided for @skFrameTitle.
  ///
  /// In en, this message translates to:
  /// **'Frame {number}'**
  String skFrameTitle(int number);

  /// No description provided for @skLossyTitle.
  ///
  /// In en, this message translates to:
  /// **'Some images cannot be shown'**
  String get skLossyTitle;

  /// No description provided for @skLossyMissing.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 image is missing} other{{count} images are missing}}'**
  String skLossyMissing(int count);

  /// No description provided for @skLossyDamaged.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 image is damaged} other{{count} images are damaged}}'**
  String skLossyDamaged(int count);

  /// No description provided for @skLossyBoth.
  ///
  /// In en, this message translates to:
  /// **'{first} and {second}'**
  String skLossyBoth(String first, String second);

  /// No description provided for @skLossyMessage.
  ///
  /// In en, this message translates to:
  /// **'{parts}. They are saved as they are (references and damaged bytes are kept unchanged), so nothing is lost, but they will still show placeholders.'**
  String skLossyMessage(String parts);

  /// No description provided for @skLossyConfirm.
  ///
  /// In en, this message translates to:
  /// **'Save anyway'**
  String get skLossyConfirm;

  /// No description provided for @skActiveLayerMissing.
  ///
  /// In en, this message translates to:
  /// **'The active layer no longer exists.'**
  String get skActiveLayerMissing;

  /// No description provided for @skLayerLocked.
  ///
  /// In en, this message translates to:
  /// **'Layer \"{layer}\" is locked. Unlock it or choose another layer to draw.'**
  String skLayerLocked(String layer);

  /// No description provided for @skLayerHidden.
  ///
  /// In en, this message translates to:
  /// **'Layer \"{layer}\" is hidden. Show it or choose another layer to draw.'**
  String skLayerHidden(String layer);

  /// No description provided for @skSelectOneFrame.
  ///
  /// In en, this message translates to:
  /// **'Select one frame together with the elements to add to it.'**
  String get skSelectOneFrame;

  /// No description provided for @skElementLocked.
  ///
  /// In en, this message translates to:
  /// **'This element is locked.'**
  String get skElementLocked;

  /// No description provided for @skImageMissing.
  ///
  /// In en, this message translates to:
  /// **'An image is missing. Its placeholder is kept; nothing was removed.'**
  String get skImageMissing;

  /// No description provided for @skImageDamaged.
  ///
  /// In en, this message translates to:
  /// **'An image is damaged. Its placeholder is kept; nothing was removed.'**
  String get skImageDamaged;

  /// No description provided for @skConnectorEnds.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 connector end is attached to an object that is missing or cannot take connectors; it is drawn at its last known position and kept.} other{{count} connector ends are attached to objects that are missing or cannot take connectors; they are drawn at their last known position and kept.}}'**
  String skConnectorEnds(int count);

  /// No description provided for @skConnectorValues.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 connector style value is not supported by this version; the default is shown and the original is kept when saving.} other{{count} connector style values are not supported by this version; the default is shown and the original is kept when saving.}}'**
  String skConnectorValues(int count);

  /// No description provided for @skRejNotFound.
  ///
  /// In en, this message translates to:
  /// **'This item no longer exists.'**
  String get skRejNotFound;

  /// No description provided for @skRejAlreadyExists.
  ///
  /// In en, this message translates to:
  /// **'An item with this identity already exists.'**
  String get skRejAlreadyExists;

  /// No description provided for @skRejInsideGroup.
  ///
  /// In en, this message translates to:
  /// **'This element is inside a group. Ungroup it first.'**
  String get skRejInsideGroup;

  /// No description provided for @skRejNotTopLevel.
  ///
  /// In en, this message translates to:
  /// **'This works only on elements that are not inside a group.'**
  String get skRejNotTopLevel;

  /// No description provided for @skRejConnectorsTopLevel.
  ///
  /// In en, this message translates to:
  /// **'Connectors cannot be put inside a group.'**
  String get skRejConnectorsTopLevel;

  /// No description provided for @skRejCannotAttach.
  ///
  /// In en, this message translates to:
  /// **'Connectors can attach to shapes, text, sticky notes and images only.'**
  String get skRejCannotAttach;

  /// No description provided for @skRejInvalidAnchor.
  ///
  /// In en, this message translates to:
  /// **'This point cannot be used to attach a connector.'**
  String get skRejInvalidAnchor;

  /// No description provided for @skRejNoGeometry.
  ///
  /// In en, this message translates to:
  /// **'This element has no outline to work with.'**
  String get skRejNoGeometry;

  /// No description provided for @skRejNotALine.
  ///
  /// In en, this message translates to:
  /// **'This works only on straight lines and arrows.'**
  String get skRejNotALine;

  /// No description provided for @skRejEndpointsCoincide.
  ///
  /// In en, this message translates to:
  /// **'The two ends cannot be at the same point.'**
  String get skRejEndpointsCoincide;

  /// No description provided for @skRejNotFinite.
  ///
  /// In en, this message translates to:
  /// **'This position is outside the canvas.'**
  String get skRejNotFinite;

  /// No description provided for @skRejWouldFlip.
  ///
  /// In en, this message translates to:
  /// **'The shape cannot be made smaller than nothing.'**
  String get skRejWouldFlip;

  /// No description provided for @skRejRotatedNonUniform.
  ///
  /// In en, this message translates to:
  /// **'Rotated elements can only be resized proportionally.'**
  String get skRejRotatedNonUniform;

  /// No description provided for @skRejFrameNotRotatable.
  ///
  /// In en, this message translates to:
  /// **'Frames cannot be rotated.'**
  String get skRejFrameNotRotatable;

  /// No description provided for @skRejNotAFrame.
  ///
  /// In en, this message translates to:
  /// **'Choose a frame for this.'**
  String get skRejNotAFrame;

  /// No description provided for @skRejFrameInFrame.
  ///
  /// In en, this message translates to:
  /// **'A frame cannot be put inside another frame.'**
  String get skRejFrameInFrame;

  /// No description provided for @skRejAlreadyInFrame.
  ///
  /// In en, this message translates to:
  /// **'This element is already in the frame.'**
  String get skRejAlreadyInFrame;

  /// No description provided for @skRejNotInFrame.
  ///
  /// In en, this message translates to:
  /// **'This element is not in a frame.'**
  String get skRejNotInFrame;

  /// No description provided for @skRejFrameNeedsSize.
  ///
  /// In en, this message translates to:
  /// **'Drag to give the frame a size.'**
  String get skRejFrameNeedsSize;

  /// No description provided for @skRejNothingSelected.
  ///
  /// In en, this message translates to:
  /// **'Select something first.'**
  String get skRejNothingSelected;

  /// No description provided for @skRejNoExtent.
  ///
  /// In en, this message translates to:
  /// **'The selection has no size.'**
  String get skRejNoExtent;

  /// No description provided for @skRejGroupNeedsTwo.
  ///
  /// In en, this message translates to:
  /// **'Select at least two elements to group.'**
  String get skRejGroupNeedsTwo;

  /// No description provided for @skRejDifferentLayers.
  ///
  /// In en, this message translates to:
  /// **'The selected elements are on different layers.'**
  String get skRejDifferentLayers;

  /// No description provided for @skRejNotAGroup.
  ///
  /// In en, this message translates to:
  /// **'This is not a group.'**
  String get skRejNotAGroup;

  /// No description provided for @skRejNothingToDuplicate.
  ///
  /// In en, this message translates to:
  /// **'There is nothing to duplicate.'**
  String get skRejNothingToDuplicate;

  /// No description provided for @skRejAlignNeedsTwo.
  ///
  /// In en, this message translates to:
  /// **'Select at least two elements to align.'**
  String get skRejAlignNeedsTwo;

  /// No description provided for @skRejDistributeNeedsThree.
  ///
  /// In en, this message translates to:
  /// **'Select at least three elements to distribute.'**
  String get skRejDistributeNeedsThree;

  /// No description provided for @skRejLastLayer.
  ///
  /// In en, this message translates to:
  /// **'The last layer cannot be removed.'**
  String get skRejLastLayer;

  /// No description provided for @skRejInvalid.
  ///
  /// In en, this message translates to:
  /// **'This change could not be made.'**
  String get skRejInvalid;

  /// No description provided for @skImportTooLarge.
  ///
  /// In en, this message translates to:
  /// **'The image is {size} MB; the limit is {limit} MB.'**
  String skImportTooLarge(String size, String limit);

  /// No description provided for @skImportType.
  ///
  /// In en, this message translates to:
  /// **'This file is not a PNG, JPEG, WebP or GIF image.'**
  String get skImportType;

  /// No description provided for @skImportHeader.
  ///
  /// In en, this message translates to:
  /// **'The image could not be read; the file may be damaged.'**
  String get skImportHeader;

  /// No description provided for @skImportPixels.
  ///
  /// In en, this message translates to:
  /// **'The image is {width} x {height} pixels; the limit is {limit} pixels per side.'**
  String skImportPixels(String width, String height, String limit);

  /// No description provided for @skPlaceholderMissing.
  ///
  /// In en, this message translates to:
  /// **'Image missing'**
  String get skPlaceholderMissing;

  /// No description provided for @skPlaceholderDamaged.
  ///
  /// In en, this message translates to:
  /// **'Image damaged'**
  String get skPlaceholderDamaged;

  /// No description provided for @skPlaceholderUnreadable.
  ///
  /// In en, this message translates to:
  /// **'Image unreadable'**
  String get skPlaceholderUnreadable;

  /// No description provided for @skImageNotExported.
  ///
  /// In en, this message translates to:
  /// **'An image could not be drawn ({id}); a placeholder was drawn instead.'**
  String skImageNotExported(String id);

  /// No description provided for @skCanvasLabel.
  ///
  /// In en, this message translates to:
  /// **'Sketch canvas'**
  String get skCanvasLabel;

  /// No description provided for @skTextEditorLabel.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get skTextEditorLabel;

  /// S5-2: the sketch editor (the Sketch packages); its words.
  ///
  /// In en, this message translates to:
  /// **'This device only'**
  String get skThisDeviceOnly;

  /// No description provided for @skNeedsUpdate.
  ///
  /// In en, this message translates to:
  /// **'This sketch was saved by a newer version of LifeFlow. Update LifeFlow to open it; it is kept as it is.'**
  String get skNeedsUpdate;

  /// No description provided for @skFileMissing.
  ///
  /// In en, this message translates to:
  /// **'The file of this sketch is not on this device or cannot be read.'**
  String get skFileMissing;

  /// S5-2: the sketch editor (the Sketch packages); its words.
  ///
  /// In en, this message translates to:
  /// **'Saved automatically'**
  String get skReasonAutosave;

  /// No description provided for @skNotSavedBanner.
  ///
  /// In en, this message translates to:
  /// **'Not saved: some images are missing.'**
  String get skNotSavedBanner;

  /// No description provided for @skExportPng.
  ///
  /// In en, this message translates to:
  /// **'Export as PNG'**
  String get skExportPng;

  /// No description provided for @skExportSkch.
  ///
  /// In en, this message translates to:
  /// **'Export as Sketch file'**
  String get skExportSkch;

  /// No description provided for @skExportSizeTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a size'**
  String get skExportSizeTitle;

  /// No description provided for @skExportSize.
  ///
  /// In en, this message translates to:
  /// **'{scale}× · {width} × {height} px'**
  String skExportSize(String scale, int width, int height);

  /// No description provided for @skExportTooBig.
  ///
  /// In en, this message translates to:
  /// **'Too large: more than {side} px a side or {limit} MB of pixels'**
  String skExportTooBig(int limit, int side);

  /// No description provided for @skExportEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing to export: the sketch is empty.'**
  String get skExportEmpty;

  /// No description provided for @skExportFailed.
  ///
  /// In en, this message translates to:
  /// **'The export could not be made.'**
  String get skExportFailed;

  /// No description provided for @skExportBigTitle.
  ///
  /// In en, this message translates to:
  /// **'A large file'**
  String get skExportBigTitle;

  /// No description provided for @skExportBigBody.
  ///
  /// In en, this message translates to:
  /// **'This file will be about {mb} MB. It is made in memory and may take a while. Continue?'**
  String skExportBigBody(int mb);

  /// No description provided for @skExportContinue.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get skExportContinue;

  /// No description provided for @skExportFileTooBig.
  ///
  /// In en, this message translates to:
  /// **'Too large to export: about {mb} MB; the most is {limit} MB.'**
  String skExportFileTooBig(int limit, int mb);

  /// No description provided for @dataPreparingExport.
  ///
  /// In en, this message translates to:
  /// **'Preparing the export…'**
  String get dataPreparingExport;

  /// No description provided for @dataReadingFile.
  ///
  /// In en, this message translates to:
  /// **'Reading the file…'**
  String get dataReadingFile;

  /// No description provided for @dataRestoring.
  ///
  /// In en, this message translates to:
  /// **'Restoring…'**
  String get dataRestoring;

  /// No description provided for @dataExportBigTitle.
  ///
  /// In en, this message translates to:
  /// **'A large export'**
  String get dataExportBigTitle;

  /// No description provided for @dataExportBigBody.
  ///
  /// In en, this message translates to:
  /// **'This export will be about {mb} MB. It is written on this device first, then copied where you choose. Continue?'**
  String dataExportBigBody(int mb);

  /// No description provided for @dataExportOverLimit.
  ///
  /// In en, this message translates to:
  /// **'This export will be about {mb} MB, more than the {limit} MB a restore takes. You can save it, but this version cannot restore it. Continue?'**
  String dataExportOverLimit(int limit, int mb);

  /// No description provided for @syReviewSketch.
  ///
  /// In en, this message translates to:
  /// **'Both devices changed this drawing. The newer one is shown; the other is kept in the sketch\'s History as a conflict copy.'**
  String get syReviewSketch;

  /// No description provided for @syFilesNoRoomTitle.
  ///
  /// In en, this message translates to:
  /// **'No room on the server for drawings'**
  String get syFilesNoRoomTitle;

  /// No description provided for @syFilesNoRoomBody.
  ///
  /// In en, this message translates to:
  /// **'The server\'s storage is full. Sketches stay on this device and wait; everything else syncs. Sketches deleted for good leave the server 30 days later, or a larger plan gives more room.'**
  String get syFilesNoRoomBody;

  /// No description provided for @syFilesUnreachableTitle.
  ///
  /// In en, this message translates to:
  /// **'Drawings wait to be sent'**
  String get syFilesUnreachableTitle;

  /// No description provided for @syFilesUnreachableBody.
  ///
  /// In en, this message translates to:
  /// **'The server\'s file storage could not be reached. Sketches stay on this device and go at the next sync; everything else synced.'**
  String get syFilesUnreachableBody;

  /// No description provided for @syFilesFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'The server did not take drawings'**
  String get syFilesFailedTitle;

  /// No description provided for @syFilesFailedBody.
  ///
  /// In en, this message translates to:
  /// **'It may not be set up for files yet. Sketches stay on this device and wait; everything else syncs.'**
  String get syFilesFailedBody;

  /// No description provided for @syFilesRoom.
  ///
  /// In en, this message translates to:
  /// **'Drawings on the server: {used}'**
  String syFilesRoom(String used);

  /// No description provided for @syFilesRoomHint.
  ///
  /// In en, this message translates to:
  /// **'A free plan holds 1 GB of files in all.'**
  String get syFilesRoomHint;

  /// No description provided for @syFilesRoomNearlyFull.
  ///
  /// In en, this message translates to:
  /// **'Nearly full: a free plan holds 1 GB of files in all. Delete sketches you no longer need to make room.'**
  String get syFilesRoomNearlyFull;

  /// No description provided for @navGoals.
  ///
  /// In en, this message translates to:
  /// **'Goals'**
  String get navGoals;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @navProfiles.
  ///
  /// In en, this message translates to:
  /// **'Profiles'**
  String get navProfiles;

  /// No description provided for @habitsAdd.
  ///
  /// In en, this message translates to:
  /// **'Add habit'**
  String get habitsAdd;

  /// No description provided for @habitsNew.
  ///
  /// In en, this message translates to:
  /// **'New habit'**
  String get habitsNew;

  /// No description provided for @habitsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load the habits.'**
  String get habitsLoadError;

  /// No description provided for @habitsLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading habits'**
  String get habitsLoading;

  /// No description provided for @habitsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No habits yet. Add one with +, or open a task\'s menu and choose \"Habit and target…\".'**
  String get habitsEmpty;

  /// No description provided for @habitsNoRepeat.
  ///
  /// In en, this message translates to:
  /// **'No repeat'**
  String get habitsNoRepeat;

  /// No description provided for @habitsAddMeasurement.
  ///
  /// In en, this message translates to:
  /// **'Add a measurement for {title}'**
  String habitsAddMeasurement(Object title);

  /// No description provided for @resultsTitle.
  ///
  /// In en, this message translates to:
  /// **'Measured tasks you tick yourself'**
  String get resultsTitle;

  /// No description provided for @resultsHint.
  ///
  /// In en, this message translates to:
  /// **'What is kept for each period. Periods that end after a change follow it; what is kept already stays.'**
  String get resultsHint;

  /// No description provided for @resultsTarget.
  ///
  /// In en, this message translates to:
  /// **'Judge by the target'**
  String get resultsTarget;

  /// No description provided for @resultsTargetHint.
  ///
  /// In en, this message translates to:
  /// **'Achieved, not achieved, or no data.'**
  String get resultsTargetHint;

  /// No description provided for @resultsTick.
  ///
  /// In en, this message translates to:
  /// **'Count the tick'**
  String get resultsTick;

  /// No description provided for @resultsTickHint.
  ///
  /// In en, this message translates to:
  /// **'Done when ticked, otherwise missed.'**
  String get resultsTickHint;

  /// No description provided for @resultsCouldNotLoad.
  ///
  /// In en, this message translates to:
  /// **'This setting could not be loaded.'**
  String get resultsCouldNotLoad;

  /// No description provided for @calNewAllDayEvent.
  ///
  /// In en, this message translates to:
  /// **'New all-day event'**
  String get calNewAllDayEvent;

  /// No description provided for @apDragHandles.
  ///
  /// In en, this message translates to:
  /// **'Drag handles'**
  String get apDragHandles;

  /// No description provided for @apDragHandlesHint.
  ///
  /// In en, this message translates to:
  /// **'In the Overview. Without them, press and hold a row to move it.'**
  String get apDragHandlesHint;

  /// No description provided for @apAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get apAuto;

  /// No description provided for @apAlways.
  ///
  /// In en, this message translates to:
  /// **'Always'**
  String get apAlways;

  /// No description provided for @apNever.
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get apNever;

  /// No description provided for @apFont.
  ///
  /// In en, this message translates to:
  /// **'Font'**
  String get apFont;

  /// No description provided for @apFontSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get apFontSystem;

  /// No description provided for @apTextSize.
  ///
  /// In en, this message translates to:
  /// **'Text size'**
  String get apTextSize;

  /// No description provided for @apTextSizeValue.
  ///
  /// In en, this message translates to:
  /// **'{percent}%'**
  String apTextSizeValue(int percent);

  /// No description provided for @apTextSizeHint.
  ///
  /// In en, this message translates to:
  /// **'On top of the text size of your device.'**
  String get apTextSizeHint;

  /// No description provided for @tpTitle.
  ///
  /// In en, this message translates to:
  /// **'Task'**
  String get tpTitle;

  /// No description provided for @tpGone.
  ///
  /// In en, this message translates to:
  /// **'This task no longer exists.'**
  String get tpGone;

  /// No description provided for @tpFocus.
  ///
  /// In en, this message translates to:
  /// **'Focus'**
  String get tpFocus;

  /// No description provided for @tpTrash.
  ///
  /// In en, this message translates to:
  /// **'Move to trash'**
  String get tpTrash;

  /// No description provided for @tpRename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get tpRename;

  /// No description provided for @tpUnder.
  ///
  /// In en, this message translates to:
  /// **'Subtask of {title}'**
  String tpUnder(Object title);

  /// No description provided for @tpList.
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get tpList;

  /// No description provided for @tpColour.
  ///
  /// In en, this message translates to:
  /// **'Colour'**
  String get tpColour;

  /// No description provided for @tpNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get tpNotes;

  /// No description provided for @tpNotesHint.
  ///
  /// In en, this message translates to:
  /// **'Add notes'**
  String get tpNotesHint;

  /// No description provided for @tpSaveNotes.
  ///
  /// In en, this message translates to:
  /// **'Save notes'**
  String get tpSaveNotes;

  /// No description provided for @tpPlan.
  ///
  /// In en, this message translates to:
  /// **'Plan'**
  String get tpPlan;

  /// No description provided for @tpSchedule.
  ///
  /// In en, this message translates to:
  /// **'Schedule and reminders'**
  String get tpSchedule;

  /// No description provided for @tpNotScheduled.
  ///
  /// In en, this message translates to:
  /// **'Not scheduled'**
  String get tpNotScheduled;

  /// No description provided for @tpNotTracked.
  ///
  /// In en, this message translates to:
  /// **'Not tracked'**
  String get tpNotTracked;

  /// No description provided for @tpSubtasks.
  ///
  /// In en, this message translates to:
  /// **'Subtasks'**
  String get tpSubtasks;

  /// No description provided for @sySync.
  ///
  /// In en, this message translates to:
  /// **'Sync'**
  String get sySync;

  /// No description provided for @sySyncOff.
  ///
  /// In en, this message translates to:
  /// **'Off · your data stays on this device'**
  String get sySyncOff;

  /// No description provided for @syUpToDate.
  ///
  /// In en, this message translates to:
  /// **'Synced'**
  String get syUpToDate;

  /// No description provided for @syUpToDateAt.
  ///
  /// In en, this message translates to:
  /// **'Synced {time}'**
  String syUpToDateAt(Object time);

  /// No description provided for @syNotSyncedYet.
  ///
  /// In en, this message translates to:
  /// **'Not synced yet'**
  String get syNotSyncedYet;

  /// No description provided for @sySyncing.
  ///
  /// In en, this message translates to:
  /// **'Syncing…'**
  String get sySyncing;

  /// No description provided for @syWaiting.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 change to send} other{{count} changes to send}}'**
  String syWaiting(int count);

  /// No description provided for @syOffline.
  ///
  /// In en, this message translates to:
  /// **'Can\'t reach the server · will try again'**
  String get syOffline;

  /// No description provided for @sySignedOut.
  ///
  /// In en, this message translates to:
  /// **'Signed out · sign in to sync'**
  String get sySignedOut;

  /// No description provided for @syUpdateNeeded.
  ///
  /// In en, this message translates to:
  /// **'Update LifeFlow to keep syncing'**
  String get syUpdateNeeded;

  /// No description provided for @syKeyChanged.
  ///
  /// In en, this message translates to:
  /// **'Set up again on another device · turn sync off and on'**
  String get syKeyChanged;

  /// No description provided for @syWorkspaceGone.
  ///
  /// In en, this message translates to:
  /// **'The synced copy was deleted'**
  String get syWorkspaceGone;

  /// No description provided for @syNotYours.
  ///
  /// In en, this message translates to:
  /// **'This account can\'t sync this profile'**
  String get syNotYours;

  /// No description provided for @syFailed.
  ///
  /// In en, this message translates to:
  /// **'Sync failed · will try again'**
  String get syFailed;

  /// No description provided for @syReviewsWaiting.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 change to review} other{{count} changes to review}}'**
  String syReviewsWaiting(int count);

  /// No description provided for @syStatusAndReviews.
  ///
  /// In en, this message translates to:
  /// **'{status} · {reviews}'**
  String syStatusAndReviews(Object status, Object reviews);

  /// No description provided for @sySyncThisProfile.
  ///
  /// In en, this message translates to:
  /// **'Sync this profile'**
  String get sySyncThisProfile;

  /// No description provided for @sySyncThisProfileHint.
  ///
  /// In en, this message translates to:
  /// **'Keeps this profile the same on your devices signed in to this account. End-to-end encrypted: the server can\'t read your data.'**
  String get sySyncThisProfileHint;

  /// No description provided for @syNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'Sync is not available in this build of LifeFlow.'**
  String get syNotAvailable;

  /// No description provided for @sySignInFirst.
  ///
  /// In en, this message translates to:
  /// **'Sign in to an account to sync this profile.'**
  String get sySignInFirst;

  /// No description provided for @syLockedProfile.
  ///
  /// In en, this message translates to:
  /// **'Signed out. Sign in again to sync this profile.'**
  String get syLockedProfile;

  /// No description provided for @syOpenProfiles.
  ///
  /// In en, this message translates to:
  /// **'Open Profiles'**
  String get syOpenProfiles;

  /// No description provided for @sySyncNow.
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get sySyncNow;

  /// No description provided for @syWhenToSync.
  ///
  /// In en, this message translates to:
  /// **'When to sync'**
  String get syWhenToSync;

  /// No description provided for @syAutomatic.
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get syAutomatic;

  /// No description provided for @syAutomaticHint.
  ///
  /// In en, this message translates to:
  /// **'When the app opens, a few seconds after a change and every few minutes while it is open'**
  String get syAutomaticHint;

  /// No description provided for @syOnlySyncNow.
  ///
  /// In en, this message translates to:
  /// **'Only when I tap “Sync now”'**
  String get syOnlySyncNow;

  /// No description provided for @syOnlySyncNowHint.
  ///
  /// In en, this message translates to:
  /// **'Nothing is sent or received until you tap it'**
  String get syOnlySyncNowHint;

  /// No description provided for @syUndoJoin.
  ///
  /// In en, this message translates to:
  /// **'Undo joining'**
  String get syUndoJoin;

  /// No description provided for @syUndoJoinHint.
  ///
  /// In en, this message translates to:
  /// **'Puts this device back as it was before it joined. What it already sent stays on your other devices.'**
  String get syUndoJoinHint;

  /// No description provided for @syUndoJoinTitle.
  ///
  /// In en, this message translates to:
  /// **'Undo joining?'**
  String get syUndoJoinTitle;

  /// No description provided for @syUndoJoinBody.
  ///
  /// In en, this message translates to:
  /// **'This device goes back to its data from before it joined, and sync turns off. What it already sent stays on your other devices.'**
  String get syUndoJoinBody;

  /// No description provided for @syUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get syUndo;

  /// No description provided for @syUndone.
  ///
  /// In en, this message translates to:
  /// **'This device is back as it was before it joined.'**
  String get syUndone;

  /// No description provided for @syTurnOffTitle.
  ///
  /// In en, this message translates to:
  /// **'Turn sync off?'**
  String get syTurnOffTitle;

  /// No description provided for @syTurnOffBody.
  ///
  /// In en, this message translates to:
  /// **'This device stops syncing this profile. Its data stays here, and your other devices keep their copies.'**
  String get syTurnOffBody;

  /// No description provided for @syTurnOff.
  ///
  /// In en, this message translates to:
  /// **'Turn off'**
  String get syTurnOff;

  /// No description provided for @syTurnedOff.
  ///
  /// In en, this message translates to:
  /// **'Sync is off. Your data stays on this device.'**
  String get syTurnedOff;

  /// No description provided for @syDeleteServer.
  ///
  /// In en, this message translates to:
  /// **'Delete my data from the server'**
  String get syDeleteServer;

  /// No description provided for @syDeleteServerHint.
  ///
  /// In en, this message translates to:
  /// **'Removes the synced copy. The data on this device stays.'**
  String get syDeleteServerHint;

  /// No description provided for @syDeleteServerTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete your data from the server?'**
  String get syDeleteServerTitle;

  /// No description provided for @syDeleteServerBody.
  ///
  /// In en, this message translates to:
  /// **'The encrypted copy on the server is deleted and sync turns off. This device keeps its data. Your other devices keep theirs but can no longer sync.'**
  String get syDeleteServerBody;

  /// No description provided for @syDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get syDelete;

  /// No description provided for @syDeleted.
  ///
  /// In en, this message translates to:
  /// **'Your data was deleted from the server.'**
  String get syDeleted;

  /// No description provided for @syUpdateTitle.
  ///
  /// In en, this message translates to:
  /// **'Update LifeFlow'**
  String get syUpdateTitle;

  /// No description provided for @syUpdateBody.
  ///
  /// In en, this message translates to:
  /// **'Another device uses a newer LifeFlow. This device still sends its changes, but it can\'t take in the newer ones until you update.'**
  String get syUpdateBody;

  /// No description provided for @syKeyChangedTitle.
  ///
  /// In en, this message translates to:
  /// **'Sync was set up again'**
  String get syKeyChangedTitle;

  /// No description provided for @syKeyChangedBody.
  ///
  /// In en, this message translates to:
  /// **'Another device set up sync again with a new key. Turn sync off here, then turn it on with the new recovery key or passphrase.'**
  String get syKeyChangedBody;

  /// No description provided for @syWorkspaceGoneTitle.
  ///
  /// In en, this message translates to:
  /// **'The synced copy was deleted'**
  String get syWorkspaceGoneTitle;

  /// No description provided for @syWorkspaceGoneBody.
  ///
  /// In en, this message translates to:
  /// **'The synced copy of this profile was deleted from the server. Turn sync off here. Turning it on again starts a new synced copy.'**
  String get syWorkspaceGoneBody;

  /// No description provided for @syReviewsTitle.
  ///
  /// In en, this message translates to:
  /// **'Changes to review'**
  String get syReviewsTitle;

  /// No description provided for @syNoReviews.
  ///
  /// In en, this message translates to:
  /// **'Nothing to review.'**
  String get syNoReviews;

  /// No description provided for @syReviewChanged.
  ///
  /// In en, this message translates to:
  /// **'Changed on two devices. The newer change was kept.'**
  String get syReviewChanged;

  /// No description provided for @syReviewDeleted.
  ///
  /// In en, this message translates to:
  /// **'Deleted on one device and edited on another. It is in the trash with the edits: restore it from the trash to bring it back.'**
  String get syReviewDeleted;

  /// No description provided for @syReviewUnreadable.
  ///
  /// In en, this message translates to:
  /// **'A change this version of LifeFlow can\'t read.'**
  String get syReviewUnreadable;

  /// No description provided for @syKeptValue.
  ///
  /// In en, this message translates to:
  /// **'Kept'**
  String get syKeptValue;

  /// No description provided for @syOtherValue.
  ///
  /// In en, this message translates to:
  /// **'The other change'**
  String get syOtherValue;

  /// No description provided for @syEmptyValue.
  ///
  /// In en, this message translates to:
  /// **'(empty)'**
  String get syEmptyValue;

  /// No description provided for @syKeepThis.
  ///
  /// In en, this message translates to:
  /// **'Keep this'**
  String get syKeepThis;

  /// No description provided for @syTakeOther.
  ///
  /// In en, this message translates to:
  /// **'Take the other'**
  String get syTakeOther;

  /// No description provided for @syDismiss.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get syDismiss;

  /// No description provided for @syRecordKind.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, task{Task} event{Event} taskList{List} calendar{Calendar} schedule{Schedule} reminder{Reminder} exception{Change to one occurrence} goal{Goal} milestone{Milestone} goalLink{Goal link} focusSession{Focus session} periodResult{Habit result} workspaceSettings{Settings} document{Document} documentRevision{Document version} documentLink{Document link} aiSession{Assistant session} aiMessage{Assistant message} aiProposal{Assistant proposal} sketch{Sketch} other{Item}}'**
  String syRecordKind(String kind);

  /// No description provided for @syRecordOf.
  ///
  /// In en, this message translates to:
  /// **'{kind}: {title}'**
  String syRecordOf(Object kind, Object title);

  /// No description provided for @syTurnOnTitle.
  ///
  /// In en, this message translates to:
  /// **'Turn on sync'**
  String get syTurnOnTitle;

  /// No description provided for @syChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking your account…'**
  String get syChecking;

  /// No description provided for @syTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get syTryAgain;

  /// No description provided for @syProtectTitle.
  ///
  /// In en, this message translates to:
  /// **'How do you want to protect your data?'**
  String get syProtectTitle;

  /// No description provided for @syProtectBody.
  ///
  /// In en, this message translates to:
  /// **'Your data is encrypted on this device before it is sent. To open it on another device you need one of these. If you lose it, the synced copy can\'t be opened, not even by us.'**
  String get syProtectBody;

  /// No description provided for @syUseRecoveryKey.
  ///
  /// In en, this message translates to:
  /// **'Recovery key (recommended)'**
  String get syUseRecoveryKey;

  /// No description provided for @syUseRecoveryKeyHint.
  ///
  /// In en, this message translates to:
  /// **'24 words, made for you. Write them down or save them.'**
  String get syUseRecoveryKeyHint;

  /// No description provided for @syUsePassphrase.
  ///
  /// In en, this message translates to:
  /// **'Passphrase'**
  String get syUsePassphrase;

  /// No description provided for @syUsePassphraseHint.
  ///
  /// In en, this message translates to:
  /// **'A long phrase you choose, at least 12 characters.'**
  String get syUsePassphraseHint;

  /// No description provided for @syYourRecoveryKey.
  ///
  /// In en, this message translates to:
  /// **'Your recovery key'**
  String get syYourRecoveryKey;

  /// No description provided for @syRecoveryKeyBody.
  ///
  /// In en, this message translates to:
  /// **'Write these 24 words down in order, or save them to a file, and keep them somewhere safe. You need them to sync another device.'**
  String get syRecoveryKeyBody;

  /// No description provided for @syRecoveryKeyQr.
  ///
  /// In en, this message translates to:
  /// **'QR code of your recovery key'**
  String get syRecoveryKeyQr;

  /// No description provided for @sySaveToFile.
  ///
  /// In en, this message translates to:
  /// **'Save to a file'**
  String get sySaveToFile;

  /// No description provided for @sySaved.
  ///
  /// In en, this message translates to:
  /// **'Saved.'**
  String get sySaved;

  /// No description provided for @syRecoveryKeyFileHeader.
  ///
  /// In en, this message translates to:
  /// **'LifeFlow recovery key. Keep it safe; anyone with it and your account can read your synced data.'**
  String get syRecoveryKeyFileHeader;

  /// No description provided for @syNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get syNext;

  /// No description provided for @syBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get syBack;

  /// No description provided for @syConfirmKeyTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm your recovery key'**
  String get syConfirmKeyTitle;

  /// No description provided for @syConfirmKeyBody.
  ///
  /// In en, this message translates to:
  /// **'Type words {first} and {second} of your recovery key.'**
  String syConfirmKeyBody(int first, int second);

  /// No description provided for @syWordN.
  ///
  /// In en, this message translates to:
  /// **'Word {n}'**
  String syWordN(int n);

  /// No description provided for @syTurnOn.
  ///
  /// In en, this message translates to:
  /// **'Turn on sync'**
  String get syTurnOn;

  /// No description provided for @syChoosePassphrase.
  ///
  /// In en, this message translates to:
  /// **'Choose a passphrase'**
  String get syChoosePassphrase;

  /// No description provided for @syPassphrase.
  ///
  /// In en, this message translates to:
  /// **'Passphrase'**
  String get syPassphrase;

  /// No description provided for @syRepeatPassphrase.
  ///
  /// In en, this message translates to:
  /// **'Repeat the passphrase'**
  String get syRepeatPassphrase;

  /// No description provided for @syPassphraseHint.
  ///
  /// In en, this message translates to:
  /// **'At least 12 characters. A few unrelated words are easy to remember and hard to guess.'**
  String get syPassphraseHint;

  /// No description provided for @syPassphrasesDiffer.
  ///
  /// In en, this message translates to:
  /// **'The two passphrases are not the same.'**
  String get syPassphrasesDiffer;

  /// No description provided for @syJoinTitle.
  ///
  /// In en, this message translates to:
  /// **'Join your synced data'**
  String get syJoinTitle;

  /// No description provided for @syJoinBody.
  ///
  /// In en, this message translates to:
  /// **'This account already syncs from another device. Unlock its data:'**
  String get syJoinBody;

  /// No description provided for @syRecoveryKey.
  ///
  /// In en, this message translates to:
  /// **'Recovery key'**
  String get syRecoveryKey;

  /// No description provided for @syRecoveryKeyHint.
  ///
  /// In en, this message translates to:
  /// **'The 24 words, separated by spaces'**
  String get syRecoveryKeyHint;

  /// No description provided for @syJoinWhat.
  ///
  /// In en, this message translates to:
  /// **'And the data already on this device?'**
  String get syJoinWhat;

  /// No description provided for @syJoinMerge.
  ///
  /// In en, this message translates to:
  /// **'Add it to the synced data (recommended)'**
  String get syJoinMerge;

  /// No description provided for @syJoinMergeHint.
  ///
  /// In en, this message translates to:
  /// **'Both are kept: this device\'s data and the account\'s.'**
  String get syJoinMergeHint;

  /// No description provided for @syJoinReplace.
  ///
  /// In en, this message translates to:
  /// **'Use only the synced data'**
  String get syJoinReplace;

  /// No description provided for @syJoinReplaceHint.
  ///
  /// In en, this message translates to:
  /// **'This device\'s data is saved to a file first, then replaced. You can undo this.'**
  String get syJoinReplaceHint;

  /// No description provided for @syJoin.
  ///
  /// In en, this message translates to:
  /// **'Join'**
  String get syJoin;

  /// No description provided for @syTurnedOn.
  ///
  /// In en, this message translates to:
  /// **'Sync is on.'**
  String get syTurnedOn;

  /// No description provided for @syJoined.
  ///
  /// In en, this message translates to:
  /// **'This device now syncs with your account.'**
  String get syJoined;

  /// No description provided for @syExportSaved.
  ///
  /// In en, this message translates to:
  /// **'This device\'s earlier data was saved to a file.'**
  String get syExportSaved;

  /// No description provided for @syExportNotSaved.
  ///
  /// In en, this message translates to:
  /// **'This device\'s earlier data was not saved to a file. You can still undo joining.'**
  String get syExportNotSaved;

  /// No description provided for @syProblem.
  ///
  /// In en, this message translates to:
  /// **'{problem, select, offline{Can\'t reach the server. Check your connection and try again.} signedOut{You are signed out. Sign in again in Profiles.} notYours{This account can\'t sync this profile.} recoveryKeyNotConfirmed{Those words don\'t match. Check the words at those positions.} recoveryKeyInvalid{That isn\'t a valid recovery key.} wrongRecoveryKey{That recovery key doesn\'t open this account\'s data.} wrongPassphrase{That passphrase doesn\'t open this account\'s data.} passphraseTooShort{Use at least 12 characters.} passphraseTooCommon{That passphrase is too common. Choose another.} alreadyOn{Sync is already on.} notOn{Sync is off.} nothingToUndo{There is nothing to undo.} reviewGone{This was already closed, or its item is gone.} other{Something went wrong. Try again.}}'**
  String syProblem(String problem);

  /// No description provided for @spSpaces.
  ///
  /// In en, this message translates to:
  /// **'Spaces'**
  String get spSpaces;

  /// No description provided for @spPersonal.
  ///
  /// In en, this message translates to:
  /// **'Personal'**
  String get spPersonal;

  /// No description provided for @spNewSpace.
  ///
  /// In en, this message translates to:
  /// **'New space…'**
  String get spNewSpace;

  /// No description provided for @spJoinSpace.
  ///
  /// In en, this message translates to:
  /// **'Join with a code…'**
  String get spJoinSpace;

  /// No description provided for @spChooseSpace.
  ///
  /// In en, this message translates to:
  /// **'Spaces: {name}'**
  String spChooseSpace(String name);

  /// No description provided for @spUnnamed.
  ///
  /// In en, this message translates to:
  /// **'A shared space'**
  String get spUnnamed;

  /// No description provided for @spRole.
  ///
  /// In en, this message translates to:
  /// **'{role, select, owner{Owner} editor{Editor} viewer{Viewer} other{Member}}'**
  String spRole(String role);

  /// No description provided for @spPeople.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 person} other{{n} people}}'**
  String spPeople(int n);

  /// No description provided for @spViewOnly.
  ///
  /// In en, this message translates to:
  /// **'View only'**
  String get spViewOnly;

  /// No description provided for @spLeftCopy.
  ///
  /// In en, this message translates to:
  /// **'A read-only copy: you are no longer in this space'**
  String get spLeftCopy;

  /// No description provided for @spLeftExport.
  ///
  /// In en, this message translates to:
  /// **'You are no longer in this space. Export a copy, then remove it.'**
  String get spLeftExport;

  /// No description provided for @spBarLabel.
  ///
  /// In en, this message translates to:
  /// **'{name}, {details}. Space details'**
  String spBarLabel(String name, String details);

  /// No description provided for @spSpaceName.
  ///
  /// In en, this message translates to:
  /// **'Name of the space'**
  String get spSpaceName;

  /// No description provided for @spCreate.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get spCreate;

  /// No description provided for @spCreated.
  ///
  /// In en, this message translates to:
  /// **'The space is ready. Invite someone from its details.'**
  String get spCreated;

  /// No description provided for @spJoinTitle.
  ///
  /// In en, this message translates to:
  /// **'Join a space'**
  String get spJoinTitle;

  /// No description provided for @spJoinHint.
  ///
  /// In en, this message translates to:
  /// **'The code or the lifeflow://join/ link you were given'**
  String get spJoinHint;

  /// No description provided for @spJoinNameHint.
  ///
  /// In en, this message translates to:
  /// **'How the others in the space will know you'**
  String get spJoinNameHint;

  /// No description provided for @spJoinNameNeeded.
  ///
  /// In en, this message translates to:
  /// **'Type your name: the others in the space will know you by it.'**
  String get spJoinNameNeeded;

  /// No description provided for @spLook.
  ///
  /// In en, this message translates to:
  /// **'Look'**
  String get spLook;

  /// No description provided for @spInvitedAs.
  ///
  /// In en, this message translates to:
  /// **'You are invited as {role}.'**
  String spInvitedAs(String role);

  /// No description provided for @spJoinApproveNote.
  ///
  /// In en, this message translates to:
  /// **'The owner lets you in after you ask. Until then you see nothing of the space.'**
  String get spJoinApproveNote;

  /// No description provided for @spJoinAtOnceNote.
  ///
  /// In en, this message translates to:
  /// **'You are in as soon as you join.'**
  String get spJoinAtOnceNote;

  /// No description provided for @spRulesTitle.
  ///
  /// In en, this message translates to:
  /// **'The space\'s rules'**
  String get spRulesTitle;

  /// No description provided for @spLeaveRuleText.
  ///
  /// In en, this message translates to:
  /// **'{rule, select, disappear{If you leave or are removed, the space disappears from your devices.} disappearWithExport{If you leave or are removed, you may export a copy first; then it disappears from your devices.} keepReadOnly{If you leave or are removed, you keep a read-only copy of what was there.} other{}}'**
  String spLeaveRuleText(String rule);

  /// No description provided for @spExportRuleText.
  ///
  /// In en, this message translates to:
  /// **'{rule, select, ownerOnly{Only the owner can export the space.} everyMember{Every member can export the space.} other{}}'**
  String spExportRuleText(String rule);

  /// No description provided for @spInviteRuleText.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, approve{The owner approves who joins.} joinAtOnce{People join at once with a code.} other{}}'**
  String spInviteRuleText(String kind);

  /// No description provided for @spCannotEnforce.
  ///
  /// In en, this message translates to:
  /// **'LifeFlow keeps these rules, but anyone in the space can read everything while they are in it, and can take screenshots or copy it by hand.'**
  String get spCannotEnforce;

  /// No description provided for @spJoin.
  ///
  /// In en, this message translates to:
  /// **'Join'**
  String get spJoin;

  /// No description provided for @spAskedToJoin.
  ///
  /// In en, this message translates to:
  /// **'You asked to join. The owner lets you in.'**
  String get spAskedToJoin;

  /// No description provided for @spJoined.
  ///
  /// In en, this message translates to:
  /// **'You are in the space.'**
  String get spJoined;

  /// No description provided for @spProblem.
  ///
  /// In en, this message translates to:
  /// **'{problem, select, notSignedIn{Sign in to an account first (Profiles).} syncOff{Turn sync on first (Settings → Sync): it carries the keys of your spaces.} offline{Can\'t reach the server. Check your connection and try again.} notAllowed{Your role in this space does not allow that.} noSuchInvitation{That code is not valid: it was used, cancelled or has expired.} alreadyMember{You are already in this space.} spaceFull{This space already has 10 members.} tooManySpaces{You are already in 10 spaces.} ownerMustHandOver{Make someone else the owner before you leave.} changedSinceShown{Something changed since you looked. Look again.} cannotMove{This cannot move.} exportNotAllowed{The space\'s export rule does not allow you to export it.} other{Something went wrong. Try again.}}'**
  String spProblem(String problem);

  /// No description provided for @spDetails.
  ///
  /// In en, this message translates to:
  /// **'Space details'**
  String get spDetails;

  /// No description provided for @spRename.
  ///
  /// In en, this message translates to:
  /// **'Rename the space'**
  String get spRename;

  /// No description provided for @spYourName.
  ///
  /// In en, this message translates to:
  /// **'Your name in this space'**
  String get spYourName;

  /// No description provided for @spYourNameHint.
  ///
  /// In en, this message translates to:
  /// **'Shown to the other members'**
  String get spYourNameHint;

  /// No description provided for @spMembers.
  ///
  /// In en, this message translates to:
  /// **'Members'**
  String get spMembers;

  /// No description provided for @spWaiting.
  ///
  /// In en, this message translates to:
  /// **'Asks to join'**
  String get spWaiting;

  /// No description provided for @spApprove.
  ///
  /// In en, this message translates to:
  /// **'Let in'**
  String get spApprove;

  /// No description provided for @spTurnDown.
  ///
  /// In en, this message translates to:
  /// **'Turn down'**
  String get spTurnDown;

  /// No description provided for @spRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove from the space'**
  String get spRemove;

  /// No description provided for @spRemoveConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove {name}? They can no longer open the space; what stays on their devices is the space\'s leaving rule.'**
  String spRemoveConfirm(String name);

  /// No description provided for @spMakeRole.
  ///
  /// In en, this message translates to:
  /// **'Make {role}'**
  String spMakeRole(String role);

  /// No description provided for @spHandOver.
  ///
  /// In en, this message translates to:
  /// **'Make the owner'**
  String get spHandOver;

  /// No description provided for @spHandOverConfirm.
  ///
  /// In en, this message translates to:
  /// **'Make {name} the owner? You become an editor.'**
  String spHandOverConfirm(String name);

  /// No description provided for @spYou.
  ///
  /// In en, this message translates to:
  /// **'{name} (you)'**
  String spYou(String name);

  /// No description provided for @spSomeone.
  ///
  /// In en, this message translates to:
  /// **'A member'**
  String get spSomeone;

  /// No description provided for @spMemberActions.
  ///
  /// In en, this message translates to:
  /// **'Actions for {name}'**
  String spMemberActions(String name);

  /// No description provided for @spInvite.
  ///
  /// In en, this message translates to:
  /// **'Invite someone'**
  String get spInvite;

  /// No description provided for @spInviteRole.
  ///
  /// In en, this message translates to:
  /// **'As'**
  String get spInviteRole;

  /// No description provided for @spInviteKind.
  ///
  /// In en, this message translates to:
  /// **'How they get in'**
  String get spInviteKind;

  /// No description provided for @spInviteApprove.
  ///
  /// In en, this message translates to:
  /// **'I approve who joins'**
  String get spInviteApprove;

  /// No description provided for @spInviteAtOnce.
  ///
  /// In en, this message translates to:
  /// **'Join at once'**
  String get spInviteAtOnce;

  /// No description provided for @spInviteAtOnceWarning.
  ///
  /// In en, this message translates to:
  /// **'Anyone who gets this code before it is used can join. Send it only to the person.'**
  String get spInviteAtOnceWarning;

  /// No description provided for @spInviteMake.
  ///
  /// In en, this message translates to:
  /// **'Make the invitation'**
  String get spInviteMake;

  /// No description provided for @spInviteReady.
  ///
  /// In en, this message translates to:
  /// **'Send this to the person, by any messenger'**
  String get spInviteReady;

  /// No description provided for @spInviteCode.
  ///
  /// In en, this message translates to:
  /// **'Code'**
  String get spInviteCode;

  /// No description provided for @spInviteLink.
  ///
  /// In en, this message translates to:
  /// **'Link'**
  String get spInviteLink;

  /// No description provided for @spCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get spCopy;

  /// No description provided for @spCopied.
  ///
  /// In en, this message translates to:
  /// **'Copied.'**
  String get spCopied;

  /// No description provided for @spInviteQr.
  ///
  /// In en, this message translates to:
  /// **'QR code of the invitation'**
  String get spInviteQr;

  /// No description provided for @spInviteOnce.
  ///
  /// In en, this message translates to:
  /// **'For one person, valid for 7 days.'**
  String get spInviteOnce;

  /// No description provided for @spOpenInvitations.
  ///
  /// In en, this message translates to:
  /// **'Open invitations'**
  String get spOpenInvitations;

  /// No description provided for @spInvitationLine.
  ///
  /// In en, this message translates to:
  /// **'{role} · {kind} · until {date}'**
  String spInvitationLine(String role, String kind, String date);

  /// No description provided for @spCancelInvitation.
  ///
  /// In en, this message translates to:
  /// **'Cancel the invitation'**
  String get spCancelInvitation;

  /// No description provided for @spRules.
  ///
  /// In en, this message translates to:
  /// **'Rules'**
  String get spRules;

  /// No description provided for @spRuleLeave.
  ///
  /// In en, this message translates to:
  /// **'When someone leaves'**
  String get spRuleLeave;

  /// No description provided for @spRuleLeaveOption.
  ///
  /// In en, this message translates to:
  /// **'{rule, select, disappear{The space disappears} disappearWithExport{They may export first} keepReadOnly{They keep a read-only copy} other{}}'**
  String spRuleLeaveOption(String rule);

  /// No description provided for @spRuleExport.
  ///
  /// In en, this message translates to:
  /// **'Who can export'**
  String get spRuleExport;

  /// No description provided for @spRuleExportOption.
  ///
  /// In en, this message translates to:
  /// **'{rule, select, ownerOnly{Only the owner} everyMember{Every member} other{}}'**
  String spRuleExportOption(String rule);

  /// No description provided for @spRuleInvite.
  ///
  /// In en, this message translates to:
  /// **'Invitations by default'**
  String get spRuleInvite;

  /// No description provided for @spRulesChanged.
  ///
  /// In en, this message translates to:
  /// **'The owner changed the rules of {name}.'**
  String spRulesChanged(String name);

  /// No description provided for @spGotIt.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get spGotIt;

  /// No description provided for @spExport.
  ///
  /// In en, this message translates to:
  /// **'Export a copy'**
  String get spExport;

  /// No description provided for @spExported.
  ///
  /// In en, this message translates to:
  /// **'Saved.'**
  String get spExported;

  /// No description provided for @spLeave.
  ///
  /// In en, this message translates to:
  /// **'Leave the space'**
  String get spLeave;

  /// No description provided for @spLeaveConfirm.
  ///
  /// In en, this message translates to:
  /// **'Leave {name}?'**
  String spLeaveConfirm(String name);

  /// No description provided for @spDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete the space for everyone'**
  String get spDelete;

  /// No description provided for @spDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete {name} for everyone? Nobody can open it any more.'**
  String spDeleteConfirm(String name);

  /// No description provided for @spForget.
  ///
  /// In en, this message translates to:
  /// **'Remove this copy'**
  String get spForget;

  /// No description provided for @spMoveTo.
  ///
  /// In en, this message translates to:
  /// **'Move to a space…'**
  String get spMoveTo;

  /// No description provided for @spMoveOut.
  ///
  /// In en, this message translates to:
  /// **'Move to Personal…'**
  String get spMoveOut;

  /// No description provided for @spPickSpace.
  ///
  /// In en, this message translates to:
  /// **'Move to which space?'**
  String get spPickSpace;

  /// No description provided for @spMoveTitle.
  ///
  /// In en, this message translates to:
  /// **'Move to {name}?'**
  String spMoveTitle(String name);

  /// No description provided for @spMoveBody.
  ///
  /// In en, this message translates to:
  /// **'Everyone in {name} will see:'**
  String spMoveBody(String name);

  /// No description provided for @spMoveOutBody.
  ///
  /// In en, this message translates to:
  /// **'It leaves the space: for the others it is like a delete. It moves:'**
  String get spMoveOutBody;

  /// No description provided for @spMoveNotes.
  ///
  /// In en, this message translates to:
  /// **'Its notes'**
  String get spMoveNotes;

  /// No description provided for @spMoveDates.
  ///
  /// In en, this message translates to:
  /// **'Its dates and repeats'**
  String get spMoveDates;

  /// No description provided for @spMoveMore.
  ///
  /// In en, this message translates to:
  /// **'and {n} more'**
  String spMoveMore(int n);

  /// No description provided for @spMoveStays.
  ///
  /// In en, this message translates to:
  /// **'Reminders and tracking stay with you.'**
  String get spMoveStays;

  /// No description provided for @spMove.
  ///
  /// In en, this message translates to:
  /// **'Move'**
  String get spMove;

  /// No description provided for @spMoved.
  ///
  /// In en, this message translates to:
  /// **'Moved.'**
  String get spMoved;

  /// No description provided for @spCannotMove.
  ///
  /// In en, this message translates to:
  /// **'This cannot move: {reason}'**
  String spCannotMove(String reason);

  /// No description provided for @spAssignedTo.
  ///
  /// In en, this message translates to:
  /// **'Assigned to'**
  String get spAssignedTo;

  /// No description provided for @spNobody.
  ///
  /// In en, this message translates to:
  /// **'Nobody'**
  String get spNobody;

  /// No description provided for @spAssignedToMe.
  ///
  /// In en, this message translates to:
  /// **'Assigned to me'**
  String get spAssignedToMe;

  /// No description provided for @spChangedBy.
  ///
  /// In en, this message translates to:
  /// **'Changed by {name}, {time}'**
  String spChangedBy(String name, String time);

  /// No description provided for @spSpaceDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get spSpaceDetails;

  /// No description provided for @spNoSpaces.
  ///
  /// In en, this message translates to:
  /// **'Spaces are not available in this build.'**
  String get spNoSpaces;

  /// No description provided for @spSyncNow.
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get spSyncNow;

  /// No description provided for @navDocuments.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get navDocuments;

  /// No description provided for @docNew.
  ///
  /// In en, this message translates to:
  /// **'New document'**
  String get docNew;

  /// No description provided for @docNewSub.
  ///
  /// In en, this message translates to:
  /// **'New subdocument'**
  String get docNewSub;

  /// No description provided for @docTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get docTitleLabel;

  /// No description provided for @docUntitled.
  ///
  /// In en, this message translates to:
  /// **'Untitled'**
  String get docUntitled;

  /// No description provided for @docSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search documents and tasks'**
  String get docSearchHint;

  /// No description provided for @docEmpty.
  ///
  /// In en, this message translates to:
  /// **'No documents yet. Add one with +, then type [[ in it to link another.'**
  String get docEmpty;

  /// No description provided for @docTrash.
  ///
  /// In en, this message translates to:
  /// **'Trash'**
  String get docTrash;

  /// No description provided for @docTrashEmpty.
  ///
  /// In en, this message translates to:
  /// **'The trash is empty.'**
  String get docTrashEmpty;

  /// No description provided for @docLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading documents'**
  String get docLoading;

  /// No description provided for @docCouldNotLoad.
  ///
  /// In en, this message translates to:
  /// **'Could not load the documents.'**
  String get docCouldNotLoad;

  /// No description provided for @docNoResults.
  ///
  /// In en, this message translates to:
  /// **'Nothing found for “{query}”.'**
  String docNoResults(String query);

  /// No description provided for @docResultsDocuments.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get docResultsDocuments;

  /// No description provided for @docResultsTasks.
  ///
  /// In en, this message translates to:
  /// **'Tasks'**
  String get docResultsTasks;

  /// No description provided for @docMoveUnder.
  ///
  /// In en, this message translates to:
  /// **'Move under…'**
  String get docMoveUnder;

  /// No description provided for @docPickParent.
  ///
  /// In en, this message translates to:
  /// **'Move under'**
  String get docPickParent;

  /// No description provided for @docTopLevel.
  ///
  /// In en, this message translates to:
  /// **'At the top'**
  String get docTopLevel;

  /// No description provided for @docHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get docHistory;

  /// No description provided for @docLinkItem.
  ///
  /// In en, this message translates to:
  /// **'Link to a task or goal…'**
  String get docLinkItem;

  /// No description provided for @docSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get docSaved;

  /// No description provided for @docSaving.
  ///
  /// In en, this message translates to:
  /// **'Saving…'**
  String get docSaving;

  /// No description provided for @docUnsaved.
  ///
  /// In en, this message translates to:
  /// **'Not saved yet'**
  String get docUnsaved;

  /// No description provided for @docViewOnly.
  ///
  /// In en, this message translates to:
  /// **'View only'**
  String get docViewOnly;

  /// No description provided for @docTitleEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit the title'**
  String get docTitleEdit;

  /// No description provided for @docTitleDone.
  ///
  /// In en, this message translates to:
  /// **'Done with the title'**
  String get docTitleDone;

  /// No description provided for @docStopReading.
  ///
  /// In en, this message translates to:
  /// **'Stop reading aloud'**
  String get docStopReading;

  /// No description provided for @docLinksMenu.
  ///
  /// In en, this message translates to:
  /// **'Backlinks and linked items'**
  String get docLinksMenu;

  /// No description provided for @docInTrash.
  ///
  /// In en, this message translates to:
  /// **'This document is in the trash. Restore it to change it.'**
  String get docInTrash;

  /// No description provided for @docUnreadable.
  ///
  /// In en, this message translates to:
  /// **'This document cannot be shown: it was written by a newer version of LifeFlow, or it is damaged. Its history may hold a version that opens.'**
  String get docUnreadable;

  /// No description provided for @docGone.
  ///
  /// In en, this message translates to:
  /// **'This document is not here any more.'**
  String get docGone;

  /// No description provided for @docBacklinks.
  ///
  /// In en, this message translates to:
  /// **'Backlinks'**
  String get docBacklinks;

  /// No description provided for @docNoBacklinks.
  ///
  /// In en, this message translates to:
  /// **'No document links here yet.'**
  String get docNoBacklinks;

  /// No description provided for @docLinked.
  ///
  /// In en, this message translates to:
  /// **'Linked'**
  String get docLinked;

  /// No description provided for @docNoLinked.
  ///
  /// In en, this message translates to:
  /// **'Not linked to a task, an event or a goal.'**
  String get docNoLinked;

  /// No description provided for @docLinksSummary.
  ///
  /// In en, this message translates to:
  /// **'{backlinks, plural, =0{No backlinks} =1{1 backlink} other{{backlinks} backlinks}} · {linked, plural, =0{nothing linked} =1{1 linked} other{{linked} linked}}'**
  String docLinksSummary(int backlinks, int linked);

  /// No description provided for @docUnlink.
  ///
  /// In en, this message translates to:
  /// **'Unlink'**
  String get docUnlink;

  /// No description provided for @docRevision.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String docRevision(int version);

  /// No description provided for @docReasonSave.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get docReasonSave;

  /// No description provided for @docReasonConflict.
  ///
  /// In en, this message translates to:
  /// **'Kept from a change on two devices'**
  String get docReasonConflict;

  /// No description provided for @docReasonRestore.
  ///
  /// In en, this message translates to:
  /// **'An earlier version restored'**
  String get docReasonRestore;

  /// No description provided for @docRevisionMeta.
  ///
  /// In en, this message translates to:
  /// **'{reason} · {when} · {who}'**
  String docRevisionMeta(String reason, String when, String who);

  /// No description provided for @docByYou.
  ///
  /// In en, this message translates to:
  /// **'you'**
  String get docByYou;

  /// No description provided for @docOnDevice.
  ///
  /// In en, this message translates to:
  /// **'{who}, on {device}'**
  String docOnDevice(String who, String device);

  /// No description provided for @docRestoreVersion.
  ///
  /// In en, this message translates to:
  /// **'Restore this version'**
  String get docRestoreVersion;

  /// No description provided for @docRestored.
  ///
  /// In en, this message translates to:
  /// **'Restored as a new version.'**
  String get docRestored;

  /// No description provided for @docVersionUnreadable.
  ///
  /// In en, this message translates to:
  /// **'This version cannot be shown.'**
  String get docVersionUnreadable;

  /// No description provided for @docLinkPickerTitle.
  ///
  /// In en, this message translates to:
  /// **'Link to a document'**
  String get docLinkPickerTitle;

  /// No description provided for @docLinkPickerHint.
  ///
  /// In en, this message translates to:
  /// **'Find a document'**
  String get docLinkPickerHint;

  /// No description provided for @docCreateNamed.
  ///
  /// In en, this message translates to:
  /// **'Create “{title}”'**
  String docCreateNamed(String title);

  /// No description provided for @docLinkInTrash.
  ///
  /// In en, this message translates to:
  /// **'“{title}” is in the trash. Restore it to open it.'**
  String docLinkInTrash(String title);

  /// No description provided for @docLinkMissing.
  ///
  /// In en, this message translates to:
  /// **'This link points to a document that is not here.'**
  String get docLinkMissing;

  /// No description provided for @docLinkCopied.
  ///
  /// In en, this message translates to:
  /// **'Copied the address {url}'**
  String docLinkCopied(String url);

  /// No description provided for @docAttach.
  ///
  /// In en, this message translates to:
  /// **'Attach a file'**
  String get docAttach;

  /// No description provided for @docFileTooLarge.
  ///
  /// In en, this message translates to:
  /// **'This file is larger than {size}.'**
  String docFileTooLarge(String size);

  /// No description provided for @docFileNotKept.
  ///
  /// In en, this message translates to:
  /// **'The file could not be kept.'**
  String get docFileNotKept;

  /// No description provided for @docFileElsewhere.
  ///
  /// In en, this message translates to:
  /// **'On another device · {name} · {size}'**
  String docFileElsewhere(String name, String size);

  /// No description provided for @docFileUnreadable.
  ///
  /// In en, this message translates to:
  /// **'Cannot be read · {name}'**
  String docFileUnreadable(String name);

  /// No description provided for @docFileHere.
  ///
  /// In en, this message translates to:
  /// **'{name} · {size}'**
  String docFileHere(String name, String size);

  /// No description provided for @docFileSaveCopy.
  ///
  /// In en, this message translates to:
  /// **'Save a copy'**
  String get docFileSaveCopy;

  /// No description provided for @docFileSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved a copy of {name}.'**
  String docFileSaved(String name);

  /// No description provided for @docTrashed.
  ///
  /// In en, this message translates to:
  /// **'“{title}” and its subdocuments are in the trash.'**
  String docTrashed(String title);

  /// No description provided for @docItemDocuments.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get docItemDocuments;

  /// No description provided for @docPickItemTitle.
  ///
  /// In en, this message translates to:
  /// **'Link to a task or goal'**
  String get docPickItemTitle;

  /// No description provided for @docPickItemHint.
  ///
  /// In en, this message translates to:
  /// **'Find a task'**
  String get docPickItemHint;

  /// No description provided for @docGoalsHeader.
  ///
  /// In en, this message translates to:
  /// **'Goals'**
  String get docGoalsHeader;

  /// No description provided for @docItemType.
  ///
  /// In en, this message translates to:
  /// **'{type, select, task{Task} event{Event} goal{Goal} other{Item}}'**
  String docItemType(String type);

  /// No description provided for @docItemMissing.
  ///
  /// In en, this message translates to:
  /// **'Not here any more'**
  String get docItemMissing;

  /// No description provided for @docItemTrashed.
  ///
  /// In en, this message translates to:
  /// **'In the trash'**
  String get docItemTrashed;

  /// No description provided for @docItemDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get docItemDone;

  /// No description provided for @docItemCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get docItemCancelled;

  /// No description provided for @docPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Write here. Type [[ to link a document.'**
  String get docPlaceholder;

  /// No description provided for @docToolParagraph.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get docToolParagraph;

  /// No description provided for @docToolHeading1.
  ///
  /// In en, this message translates to:
  /// **'Heading 1'**
  String get docToolHeading1;

  /// No description provided for @docToolHeading2.
  ///
  /// In en, this message translates to:
  /// **'Heading 2'**
  String get docToolHeading2;

  /// No description provided for @docToolHeading3.
  ///
  /// In en, this message translates to:
  /// **'Heading 3'**
  String get docToolHeading3;

  /// No description provided for @docToolBullet.
  ///
  /// In en, this message translates to:
  /// **'Bulleted list'**
  String get docToolBullet;

  /// No description provided for @docToolNumbered.
  ///
  /// In en, this message translates to:
  /// **'Numbered list'**
  String get docToolNumbered;

  /// No description provided for @docToolTodo.
  ///
  /// In en, this message translates to:
  /// **'To-do'**
  String get docToolTodo;

  /// No description provided for @docToolQuote.
  ///
  /// In en, this message translates to:
  /// **'Quote'**
  String get docToolQuote;

  /// No description provided for @docToolCode.
  ///
  /// In en, this message translates to:
  /// **'Code block'**
  String get docToolCode;

  /// No description provided for @docToolBold.
  ///
  /// In en, this message translates to:
  /// **'Bold'**
  String get docToolBold;

  /// No description provided for @docToolItalic.
  ///
  /// In en, this message translates to:
  /// **'Italic'**
  String get docToolItalic;

  /// No description provided for @docToolUnderline.
  ///
  /// In en, this message translates to:
  /// **'Underline'**
  String get docToolUnderline;

  /// No description provided for @docToolStrike.
  ///
  /// In en, this message translates to:
  /// **'Strikethrough'**
  String get docToolStrike;

  /// No description provided for @docToolInlineCode.
  ///
  /// In en, this message translates to:
  /// **'Code'**
  String get docToolInlineCode;

  /// No description provided for @docToolLink.
  ///
  /// In en, this message translates to:
  /// **'Link to a document'**
  String get docToolLink;

  /// No description provided for @docToolIndent.
  ///
  /// In en, this message translates to:
  /// **'Indent'**
  String get docToolIndent;

  /// No description provided for @docToolOutdent.
  ///
  /// In en, this message translates to:
  /// **'Outdent'**
  String get docToolOutdent;

  /// No description provided for @docToolUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get docToolUndo;

  /// No description provided for @docToolRedo.
  ///
  /// In en, this message translates to:
  /// **'Redo'**
  String get docToolRedo;

  /// No description provided for @docChangedElsewhere.
  ///
  /// In en, this message translates to:
  /// **'This document also changed on another device while you were writing. Both versions are in its history.'**
  String get docChangedElsewhere;

  /// No description provided for @docOpenAgain.
  ///
  /// In en, this message translates to:
  /// **'Open again'**
  String get docOpenAgain;

  /// No description provided for @pdfOpen.
  ///
  /// In en, this message translates to:
  /// **'Open {name}'**
  String pdfOpen(String name);

  /// No description provided for @pdfFind.
  ///
  /// In en, this message translates to:
  /// **'Find in the PDF'**
  String get pdfFind;

  /// No description provided for @pdfFindHint.
  ///
  /// In en, this message translates to:
  /// **'Find'**
  String get pdfFindHint;

  /// No description provided for @pdfMatchOf.
  ///
  /// In en, this message translates to:
  /// **'{index} of {count}'**
  String pdfMatchOf(int index, int count);

  /// No description provided for @pdfNoMatches.
  ///
  /// In en, this message translates to:
  /// **'No matches'**
  String get pdfNoMatches;

  /// No description provided for @pdfMatchCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 match} other{{count} matches}}'**
  String pdfMatchCount(int count);

  /// No description provided for @pdfFinding.
  ///
  /// In en, this message translates to:
  /// **'Finding…'**
  String get pdfFinding;

  /// No description provided for @pdfPreviousMatch.
  ///
  /// In en, this message translates to:
  /// **'Previous match'**
  String get pdfPreviousMatch;

  /// No description provided for @pdfNextMatch.
  ///
  /// In en, this message translates to:
  /// **'Next match'**
  String get pdfNextMatch;

  /// No description provided for @pdfCloseFind.
  ///
  /// In en, this message translates to:
  /// **'Close find'**
  String get pdfCloseFind;

  /// No description provided for @pdfZoomIn.
  ///
  /// In en, this message translates to:
  /// **'Zoom in'**
  String get pdfZoomIn;

  /// No description provided for @pdfZoomOut.
  ///
  /// In en, this message translates to:
  /// **'Zoom out'**
  String get pdfZoomOut;

  /// No description provided for @pdfPreviousPage.
  ///
  /// In en, this message translates to:
  /// **'Previous page'**
  String get pdfPreviousPage;

  /// No description provided for @pdfNextPage.
  ///
  /// In en, this message translates to:
  /// **'Next page'**
  String get pdfNextPage;

  /// No description provided for @pdfPageOf.
  ///
  /// In en, this message translates to:
  /// **'Page {page} of {count}'**
  String pdfPageOf(int page, int count);

  /// No description provided for @pdfCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy the selected text'**
  String get pdfCopy;

  /// No description provided for @pdfCopied.
  ///
  /// In en, this message translates to:
  /// **'Copied the selected text.'**
  String get pdfCopied;

  /// No description provided for @pdfCopyNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'This PDF does not allow copying its text.'**
  String get pdfCopyNotAllowed;

  /// No description provided for @pdfPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get pdfPasswordTitle;

  /// No description provided for @pdfPasswordPrompt.
  ///
  /// In en, this message translates to:
  /// **'“{name}” is protected by a password.'**
  String pdfPasswordPrompt(String name);

  /// No description provided for @pdfPasswordWrong.
  ///
  /// In en, this message translates to:
  /// **'That password is not right. Try again.'**
  String get pdfPasswordWrong;

  /// No description provided for @pdfPasswordOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get pdfPasswordOpen;

  /// No description provided for @pdfNeedsPassword.
  ///
  /// In en, this message translates to:
  /// **'This PDF opens only with its password.'**
  String get pdfNeedsPassword;

  /// No description provided for @pdfCannotOpen.
  ///
  /// In en, this message translates to:
  /// **'This PDF cannot be opened. It may be damaged.'**
  String get pdfCannotOpen;

  /// No description provided for @pdfTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get pdfTryAgain;

  /// No description provided for @docResultsFiles.
  ///
  /// In en, this message translates to:
  /// **'In PDF files'**
  String get docResultsFiles;

  /// No description provided for @docFileHitTitle.
  ///
  /// In en, this message translates to:
  /// **'{name}, page {page}'**
  String docFileHitTitle(String name, int page);

  /// No description provided for @docFileHitIn.
  ///
  /// In en, this message translates to:
  /// **'In “{title}”'**
  String docFileHitIn(String title);

  /// No description provided for @docReadAloud.
  ///
  /// In en, this message translates to:
  /// **'Read aloud'**
  String get docReadAloud;

  /// No description provided for @ttsPlay.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get ttsPlay;

  /// No description provided for @ttsPause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get ttsPause;

  /// No description provided for @ttsClose.
  ///
  /// In en, this message translates to:
  /// **'Stop reading'**
  String get ttsClose;

  /// No description provided for @ttsPrevious.
  ///
  /// In en, this message translates to:
  /// **'Previous sentence'**
  String get ttsPrevious;

  /// No description provided for @ttsNext.
  ///
  /// In en, this message translates to:
  /// **'Next sentence'**
  String get ttsNext;

  /// No description provided for @ttsSentenceOf.
  ///
  /// In en, this message translates to:
  /// **'Sentence {n} of {count}'**
  String ttsSentenceOf(int n, int count);

  /// No description provided for @ttsSpeed.
  ///
  /// In en, this message translates to:
  /// **'Speed'**
  String get ttsSpeed;

  /// No description provided for @ttsSpeedValue.
  ///
  /// In en, this message translates to:
  /// **'{speed}×'**
  String ttsSpeedValue(String speed);

  /// No description provided for @ttsVoice.
  ///
  /// In en, this message translates to:
  /// **'Voice'**
  String get ttsVoice;

  /// No description provided for @ttsVoiceItem.
  ///
  /// In en, this message translates to:
  /// **'{name} ({locale})'**
  String ttsVoiceItem(String name, String locale);

  /// No description provided for @ttsLanguage.
  ///
  /// In en, this message translates to:
  /// **'{language, select, vi{Vietnamese} en{English} other{this language}}'**
  String ttsLanguage(String language);

  /// No description provided for @ttsNoVoiceFor.
  ///
  /// In en, this message translates to:
  /// **'This device has no {language} voice. You can pick another voice.'**
  String ttsNoVoiceFor(String language);

  /// No description provided for @ttsAddVoiceWindows.
  ///
  /// In en, this message translates to:
  /// **'To add one: Windows Settings → Time & language → Speech → Add voices.'**
  String get ttsAddVoiceWindows;

  /// No description provided for @ttsAddVoiceAndroid.
  ///
  /// In en, this message translates to:
  /// **'To add one: Android Settings → Text-to-speech output, then install the voice data of the speech engine (for example Speech Services by Google).'**
  String get ttsAddVoiceAndroid;

  /// No description provided for @ttsNoVoices.
  ///
  /// In en, this message translates to:
  /// **'This device has no voices for reading aloud.'**
  String get ttsNoVoices;

  /// No description provided for @ttsNothingToRead.
  ///
  /// In en, this message translates to:
  /// **'There is no text to read in this document.'**
  String get ttsNothingToRead;

  /// No description provided for @ttsCouldNotRead.
  ///
  /// In en, this message translates to:
  /// **'The voice stopped: it could not read this sentence.'**
  String get ttsCouldNotRead;

  /// No description provided for @ttsLoading.
  ///
  /// In en, this message translates to:
  /// **'Finding the voices…'**
  String get ttsLoading;

  /// No description provided for @aiAssistant.
  ///
  /// In en, this message translates to:
  /// **'Assistant'**
  String get aiAssistant;

  /// No description provided for @aiPlanMyDay.
  ///
  /// In en, this message translates to:
  /// **'Plan my day'**
  String get aiPlanMyDay;

  /// No description provided for @aiFixConflicts.
  ///
  /// In en, this message translates to:
  /// **'Fix conflicts'**
  String get aiFixConflicts;

  /// No description provided for @aiPlanThisDay.
  ///
  /// In en, this message translates to:
  /// **'Plan this day with the assistant'**
  String get aiPlanThisDay;

  /// No description provided for @aiAskAssistant.
  ///
  /// In en, this message translates to:
  /// **'Ask the assistant'**
  String get aiAskAssistant;

  /// No description provided for @aiDayLabel.
  ///
  /// In en, this message translates to:
  /// **'Day: {date}'**
  String aiDayLabel(String date);

  /// No description provided for @aiChangeDay.
  ///
  /// In en, this message translates to:
  /// **'Change the day'**
  String get aiChangeDay;

  /// No description provided for @aiYourNote.
  ///
  /// In en, this message translates to:
  /// **'Anything to add? (optional)'**
  String get aiYourNote;

  /// No description provided for @aiWorking.
  ///
  /// In en, this message translates to:
  /// **'The assistant is working…'**
  String get aiWorking;

  /// No description provided for @aiStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get aiStop;

  /// No description provided for @aiApprove.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get aiApprove;

  /// No description provided for @aiApproveAll.
  ///
  /// In en, this message translates to:
  /// **'Approve all'**
  String get aiApproveAll;

  /// No description provided for @aiDismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get aiDismiss;

  /// No description provided for @aiRegenerate.
  ///
  /// In en, this message translates to:
  /// **'Regenerate'**
  String get aiRegenerate;

  /// No description provided for @aiStatusProposed.
  ///
  /// In en, this message translates to:
  /// **'Proposed'**
  String get aiStatusProposed;

  /// No description provided for @aiStatusApplied.
  ///
  /// In en, this message translates to:
  /// **'Applied'**
  String get aiStatusApplied;

  /// No description provided for @aiStatusStale.
  ///
  /// In en, this message translates to:
  /// **'Out of date: something changed since'**
  String get aiStatusStale;

  /// No description provided for @aiStatusFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not be applied'**
  String get aiStatusFailed;

  /// No description provided for @aiStatusDismissed.
  ///
  /// In en, this message translates to:
  /// **'Dismissed'**
  String get aiStatusDismissed;

  /// No description provided for @aiNothingChangesUntil.
  ///
  /// In en, this message translates to:
  /// **'Nothing changes until you approve it.'**
  String get aiNothingChangesUntil;

  /// No description provided for @aiNothingToPlan.
  ///
  /// In en, this message translates to:
  /// **'There is no open task without a time to plan that day.'**
  String get aiNothingToPlan;

  /// No description provided for @aiNoConflicts.
  ///
  /// In en, this message translates to:
  /// **'No conflicts that day.'**
  String get aiNoConflicts;

  /// No description provided for @aiNothingPlaced.
  ///
  /// In en, this message translates to:
  /// **'The assistant placed nothing.'**
  String get aiNothingPlaced;

  /// No description provided for @aiDeclinedNoEngine.
  ///
  /// In en, this message translates to:
  /// **'Set up a model first: Settings → Assistant.'**
  String get aiDeclinedNoEngine;

  /// No description provided for @aiDeclinedPrivacy.
  ///
  /// In en, this message translates to:
  /// **'No model you allowed may receive this data, so nothing was sent.'**
  String get aiDeclinedPrivacy;

  /// No description provided for @aiDeclinedSpace.
  ///
  /// In en, this message translates to:
  /// **'The assistant works in your personal space only.'**
  String get aiDeclinedSpace;

  /// No description provided for @aiFailNotReady.
  ///
  /// In en, this message translates to:
  /// **'The model is not ready. Check Settings → Assistant.'**
  String get aiFailNotReady;

  /// No description provided for @aiFailUnauthorized.
  ///
  /// In en, this message translates to:
  /// **'The provider refused the key.'**
  String get aiFailUnauthorized;

  /// No description provided for @aiFailRateLimited.
  ///
  /// In en, this message translates to:
  /// **'The provider asks to wait a moment. Try again later.'**
  String get aiFailRateLimited;

  /// No description provided for @aiFailNetwork.
  ///
  /// In en, this message translates to:
  /// **'No connection to the provider.'**
  String get aiFailNetwork;

  /// No description provided for @aiFailCap.
  ///
  /// In en, this message translates to:
  /// **'This would go over your monthly token limit, so it was not sent.'**
  String get aiFailCap;

  /// No description provided for @aiFailRefused.
  ///
  /// In en, this message translates to:
  /// **'The model declined to answer.'**
  String get aiFailRefused;

  /// No description provided for @aiFailMalformed.
  ///
  /// In en, this message translates to:
  /// **'The model\'s answer could not be read. Try again.'**
  String get aiFailMalformed;

  /// No description provided for @aiFailStopped.
  ///
  /// In en, this message translates to:
  /// **'Stopped.'**
  String get aiFailStopped;

  /// No description provided for @aiFailOther.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong: {reason}'**
  String aiFailOther(String reason);

  /// No description provided for @aiUnplaced.
  ///
  /// In en, this message translates to:
  /// **'No room that day for: {names}'**
  String aiUnplaced(String names);

  /// No description provided for @aiViaDevice.
  ///
  /// In en, this message translates to:
  /// **'On this device · {model}'**
  String aiViaDevice(String model);

  /// No description provided for @aiViaCloud.
  ///
  /// In en, this message translates to:
  /// **'Cloud · {model}'**
  String aiViaCloud(String model);

  /// No description provided for @aiConsentTitle.
  ///
  /// In en, this message translates to:
  /// **'Send to the cloud model?'**
  String get aiConsentTitle;

  /// No description provided for @aiConsentBody.
  ///
  /// In en, this message translates to:
  /// **'These items are private. They are sent to the cloud model only if you agree, for this request only.'**
  String get aiConsentBody;

  /// No description provided for @aiConsentWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting for your consent'**
  String get aiConsentWaiting;

  /// No description provided for @aiConsentLeftOut.
  ///
  /// In en, this message translates to:
  /// **'Never sent (not allowed)'**
  String get aiConsentLeftOut;

  /// No description provided for @aiConsentSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get aiConsentSend;

  /// No description provided for @aiConsentWithout.
  ///
  /// In en, this message translates to:
  /// **'Send without these'**
  String get aiConsentWithout;

  /// No description provided for @aiClassPublic.
  ///
  /// In en, this message translates to:
  /// **'Public'**
  String get aiClassPublic;

  /// No description provided for @aiClassPersonal.
  ///
  /// In en, this message translates to:
  /// **'Personal'**
  String get aiClassPersonal;

  /// No description provided for @aiClassConfidential.
  ///
  /// In en, this message translates to:
  /// **'Private'**
  String get aiClassConfidential;

  /// No description provided for @aiClassRestricted.
  ///
  /// In en, this message translates to:
  /// **'Health or secret'**
  String get aiClassRestricted;

  /// No description provided for @aiHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get aiHistory;

  /// No description provided for @aiNoHistory.
  ///
  /// In en, this message translates to:
  /// **'No conversations yet.'**
  String get aiNoHistory;

  /// No description provided for @navArchive.
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get navArchive;

  /// No description provided for @navTrash.
  ///
  /// In en, this message translates to:
  /// **'Trash'**
  String get navTrash;

  /// No description provided for @shelfArchive.
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get shelfArchive;

  /// No description provided for @shelfInside.
  ///
  /// In en, this message translates to:
  /// **'What is inside'**
  String get shelfInside;

  /// No description provided for @shelfUnarchive.
  ///
  /// In en, this message translates to:
  /// **'Unarchive'**
  String get shelfUnarchive;

  /// No description provided for @shelfArchived.
  ///
  /// In en, this message translates to:
  /// **'“{title}” archived'**
  String shelfArchived(String title);

  /// No description provided for @shelfUnarchived.
  ///
  /// In en, this message translates to:
  /// **'“{title}” is back'**
  String shelfUnarchived(String title);

  /// No description provided for @shelfArchiveEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing is archived. Archive what you are done with: it is put away, not deleted.'**
  String get shelfArchiveEmpty;

  /// No description provided for @shelfTrashEmpty.
  ///
  /// In en, this message translates to:
  /// **'The trash is empty.'**
  String get shelfTrashEmpty;

  /// No description provided for @shelfAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get shelfAll;

  /// No description provided for @shelfTasks.
  ///
  /// In en, this message translates to:
  /// **'Tasks'**
  String get shelfTasks;

  /// No description provided for @shelfLists.
  ///
  /// In en, this message translates to:
  /// **'Lists'**
  String get shelfLists;

  /// No description provided for @shelfEvents.
  ///
  /// In en, this message translates to:
  /// **'Events'**
  String get shelfEvents;

  /// No description provided for @shelfDocuments.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get shelfDocuments;

  /// No description provided for @shelfContents.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{and 1 more} other{and {count} more}}'**
  String shelfContents(int count);

  /// No description provided for @shelfIn.
  ///
  /// In en, this message translates to:
  /// **'in {place}'**
  String shelfIn(String place);

  /// No description provided for @shelfWhenArchived.
  ///
  /// In en, this message translates to:
  /// **'Archived {date}'**
  String shelfWhenArchived(String date);

  /// No description provided for @shelfWhenTrashed.
  ///
  /// In en, this message translates to:
  /// **'Trashed {date}'**
  String shelfWhenTrashed(String date);

  /// No description provided for @shelfMoveToTrash.
  ///
  /// In en, this message translates to:
  /// **'Move to trash'**
  String get shelfMoveToTrash;

  /// No description provided for @shelfRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get shelfRestore;

  /// No description provided for @shelfRestored.
  ///
  /// In en, this message translates to:
  /// **'“{title}” restored'**
  String shelfRestored(String title);

  /// No description provided for @shelfDeleteForever.
  ///
  /// In en, this message translates to:
  /// **'Delete forever'**
  String get shelfDeleteForever;

  /// No description provided for @shelfDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete for good?'**
  String get shelfDeleteTitle;

  /// No description provided for @shelfDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'“{title}” and what went with it will be deleted for good, on this device and on your others. This cannot be undone.'**
  String shelfDeleteBody(String title);

  /// No description provided for @shelfDeletedForever.
  ///
  /// In en, this message translates to:
  /// **'Deleted for good'**
  String get shelfDeletedForever;

  /// No description provided for @shelfEmptyTrash.
  ///
  /// In en, this message translates to:
  /// **'Empty trash'**
  String get shelfEmptyTrash;

  /// No description provided for @shelfEmptyTrashBody.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item} other{{count} items}} in the trash will be deleted for good, on this device and on your others. This cannot be undone.'**
  String shelfEmptyTrashBody(int count);

  /// No description provided for @shelfTrashEmptied.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item deleted for good} other{{count} items deleted for good}}'**
  String shelfTrashEmptied(int count);

  /// No description provided for @shelfKeepFor.
  ///
  /// In en, this message translates to:
  /// **'Keep trashed items for'**
  String get shelfKeepFor;

  /// No description provided for @shelfKeepHelp.
  ///
  /// In en, this message translates to:
  /// **'After that they are deleted for good.'**
  String get shelfKeepHelp;

  /// No description provided for @shelfDays.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{1 day} other{{days} days}}'**
  String shelfDays(int days);

  /// No description provided for @shelfNever.
  ///
  /// In en, this message translates to:
  /// **'Until I empty the trash'**
  String get shelfNever;

  /// No description provided for @shelfShowScheduled.
  ///
  /// In en, this message translates to:
  /// **'Show archived items on the Calendar and Timeline'**
  String get shelfShowScheduled;

  /// No description provided for @shelfShowScheduledHelp.
  ///
  /// In en, this message translates to:
  /// **'Archived tasks and events that are scheduled keep their place there. Off: they are hidden.'**
  String get shelfShowScheduledHelp;

  /// No description provided for @navAssistant.
  ///
  /// In en, this message translates to:
  /// **'Assistant'**
  String get navAssistant;

  /// No description provided for @aiChatHint.
  ///
  /// In en, this message translates to:
  /// **'Ask about your plans and documents, or ask for a change'**
  String get aiChatHint;

  /// No description provided for @aiChatSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get aiChatSend;

  /// No description provided for @aiNewChat.
  ///
  /// In en, this message translates to:
  /// **'New chat'**
  String get aiNewChat;

  /// No description provided for @aiChatIntro.
  ///
  /// In en, this message translates to:
  /// **'Ask about your tasks, events and documents in all your spaces. The assistant can also propose changes to the tasks of your personal space. Nothing changes until you approve it.'**
  String get aiChatIntro;

  /// No description provided for @aiNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'The assistant is not available in this version of the app.'**
  String get aiNotAvailable;

  /// No description provided for @aiSettingsMenu.
  ///
  /// In en, this message translates to:
  /// **'Assistant settings'**
  String get aiSettingsMenu;

  /// No description provided for @aiYou.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get aiYou;

  /// No description provided for @aiDeleteSession.
  ///
  /// In en, this message translates to:
  /// **'Delete the conversation'**
  String get aiDeleteSession;

  /// No description provided for @aiSessionDeleted.
  ///
  /// In en, this message translates to:
  /// **'Conversation moved to the trash'**
  String get aiSessionDeleted;

  /// No description provided for @aiAskTitle.
  ///
  /// In en, this message translates to:
  /// **'Ask about this document'**
  String get aiAskTitle;

  /// No description provided for @aiAskHint.
  ///
  /// In en, this message translates to:
  /// **'Your question'**
  String get aiAskHint;

  /// No description provided for @aiAsk.
  ///
  /// In en, this message translates to:
  /// **'Ask'**
  String get aiAsk;

  /// No description provided for @aiSettingsHint.
  ///
  /// In en, this message translates to:
  /// **'Models on this device, a cloud model, the hours of a plan'**
  String get aiSettingsHint;

  /// No description provided for @aiLocalModels.
  ///
  /// In en, this message translates to:
  /// **'Models on this device'**
  String get aiLocalModels;

  /// No description provided for @aiRecommended.
  ///
  /// In en, this message translates to:
  /// **'Recommended'**
  String get aiRecommended;

  /// No description provided for @aiSlowHere.
  ///
  /// In en, this message translates to:
  /// **'Slow on this device: not recommended'**
  String get aiSlowHere;

  /// No description provided for @aiModelFacts.
  ///
  /// In en, this message translates to:
  /// **'{size} · {license} · about {memory} GB of memory'**
  String aiModelFacts(String size, String license, String memory);

  /// No description provided for @aiDownload.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get aiDownload;

  /// No description provided for @aiDownloading.
  ///
  /// In en, this message translates to:
  /// **'Downloading… {percent}%'**
  String aiDownloading(int percent);

  /// No description provided for @aiUse.
  ///
  /// In en, this message translates to:
  /// **'Use'**
  String get aiUse;

  /// No description provided for @aiInUse.
  ///
  /// In en, this message translates to:
  /// **'In use'**
  String get aiInUse;

  /// No description provided for @aiDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get aiDelete;

  /// No description provided for @aiOwnFile.
  ///
  /// In en, this message translates to:
  /// **'Your own file'**
  String get aiOwnFile;

  /// No description provided for @aiUseModelFile.
  ///
  /// In en, this message translates to:
  /// **'Use a model file (GGUF)'**
  String get aiUseModelFile;

  /// No description provided for @aiModelFilePath.
  ///
  /// In en, this message translates to:
  /// **'Path of the GGUF file'**
  String get aiModelFilePath;

  /// No description provided for @aiSlowWarningTitle.
  ///
  /// In en, this message translates to:
  /// **'Local models are slow on phones'**
  String get aiSlowWarningTitle;

  /// No description provided for @aiSlowWarningBody.
  ///
  /// In en, this message translates to:
  /// **'On a phone, even the smallest model takes about 2 minutes to load and up to several minutes per answer. A cloud model with your own key works better here. Download anyway?'**
  String get aiSlowWarningBody;

  /// No description provided for @aiDownloadAnyway.
  ///
  /// In en, this message translates to:
  /// **'Download anyway'**
  String get aiDownloadAnyway;

  /// No description provided for @aiDownloadBody.
  ///
  /// In en, this message translates to:
  /// **'This downloads {size}. Use Wi-Fi if you can.'**
  String aiDownloadBody(String size);

  /// No description provided for @aiPreferred.
  ///
  /// In en, this message translates to:
  /// **'Try first'**
  String get aiPreferred;

  /// No description provided for @aiEngineDevice.
  ///
  /// In en, this message translates to:
  /// **'The model on this device'**
  String get aiEngineDevice;

  /// No description provided for @aiEngineCloud.
  ///
  /// In en, this message translates to:
  /// **'The cloud model'**
  String get aiEngineCloud;

  /// No description provided for @aiCloud.
  ///
  /// In en, this message translates to:
  /// **'Cloud model'**
  String get aiCloud;

  /// No description provided for @aiCloudOn.
  ///
  /// In en, this message translates to:
  /// **'Use a cloud model'**
  String get aiCloudOn;

  /// No description provided for @aiCloudOnHint.
  ///
  /// In en, this message translates to:
  /// **'Off by default. Private items are sent only with your consent; health data never.'**
  String get aiCloudOnHint;

  /// No description provided for @aiProvider.
  ///
  /// In en, this message translates to:
  /// **'Provider'**
  String get aiProvider;

  /// No description provided for @aiAddress.
  ///
  /// In en, this message translates to:
  /// **'Address (https://…)'**
  String get aiAddress;

  /// No description provided for @aiKey.
  ///
  /// In en, this message translates to:
  /// **'API key'**
  String get aiKey;

  /// No description provided for @aiKeySaved.
  ///
  /// In en, this message translates to:
  /// **'A key is saved for this provider'**
  String get aiKeySaved;

  /// No description provided for @aiNoKey.
  ///
  /// In en, this message translates to:
  /// **'No key saved for this provider'**
  String get aiNoKey;

  /// No description provided for @aiSaveKey.
  ///
  /// In en, this message translates to:
  /// **'Save the key'**
  String get aiSaveKey;

  /// No description provided for @aiForgetKey.
  ///
  /// In en, this message translates to:
  /// **'Forget the key'**
  String get aiForgetKey;

  /// No description provided for @aiModel.
  ///
  /// In en, this message translates to:
  /// **'Model'**
  String get aiModel;

  /// No description provided for @aiLoadModels.
  ///
  /// In en, this message translates to:
  /// **'Load the models'**
  String get aiLoadModels;

  /// No description provided for @aiCap.
  ///
  /// In en, this message translates to:
  /// **'Monthly token limit (empty: none)'**
  String get aiCap;

  /// No description provided for @aiUsed.
  ///
  /// In en, this message translates to:
  /// **'{count} tokens used this month'**
  String aiUsed(int count);

  /// No description provided for @aiHours.
  ///
  /// In en, this message translates to:
  /// **'Hours of a day plan'**
  String get aiHours;

  /// No description provided for @aiFrom.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get aiFrom;

  /// No description provided for @aiTo.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get aiTo;

  /// No description provided for @aiLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language of plans'**
  String get aiLanguage;

  /// No description provided for @aiLangVi.
  ///
  /// In en, this message translates to:
  /// **'Tiếng Việt'**
  String get aiLangVi;

  /// No description provided for @aiLangEn.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get aiLangEn;

  /// No description provided for @aiSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get aiSaved;

  /// No description provided for @aiModelsFailed.
  ///
  /// In en, this message translates to:
  /// **'The models could not be loaded: {reason}'**
  String aiModelsFailed(String reason);

  /// No description provided for @aiDownloadFailed.
  ///
  /// In en, this message translates to:
  /// **'The download failed: {reason}'**
  String aiDownloadFailed(String reason);

  /// No description provided for @aiNotGguf.
  ///
  /// In en, this message translates to:
  /// **'This is not a GGUF model file.'**
  String get aiNotGguf;

  /// P06c: the section listing the times of a task or an event outside its own repeat
  ///
  /// In en, this message translates to:
  /// **'Other times'**
  String get extraOtherTimes;

  /// No description provided for @extraNone.
  ///
  /// In en, this message translates to:
  /// **'No other times'**
  String get extraNone;

  /// No description provided for @extraAdd.
  ///
  /// In en, this message translates to:
  /// **'Add another time…'**
  String get extraAdd;

  /// No description provided for @extraAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Another time for {title}'**
  String extraAddTitle(String title);

  /// No description provided for @extraChangeTitle.
  ///
  /// In en, this message translates to:
  /// **'Change this time of {title}'**
  String extraChangeTitle(String title);

  /// No description provided for @extraChange.
  ///
  /// In en, this message translates to:
  /// **'Change this time…'**
  String get extraChange;

  /// No description provided for @extraEditRepeat.
  ///
  /// In en, this message translates to:
  /// **'Edit this repeat…'**
  String get extraEditRepeat;

  /// No description provided for @extraRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove this time'**
  String get extraRemove;

  /// No description provided for @extraRemoveAll.
  ///
  /// In en, this message translates to:
  /// **'Remove all of these times'**
  String get extraRemoveAll;

  /// No description provided for @extraRemoveTooltip.
  ///
  /// In en, this message translates to:
  /// **'Remove {what}'**
  String extraRemoveTooltip(String what);

  /// No description provided for @extraAnother.
  ///
  /// In en, this message translates to:
  /// **'Another time'**
  String get extraAnother;

  /// No description provided for @extraMove.
  ///
  /// In en, this message translates to:
  /// **'Move this time…'**
  String get extraMove;

  /// No description provided for @extraUndoChange.
  ///
  /// In en, this message translates to:
  /// **'Undo the change to this time'**
  String get extraUndoChange;

  /// No description provided for @aiTerms.
  ///
  /// In en, this message translates to:
  /// **'How {provider} uses your data (its terms)'**
  String aiTerms(String provider);

  /// No description provided for @aiTermsCopied.
  ///
  /// In en, this message translates to:
  /// **'Link copied: open it in your browser'**
  String get aiTermsCopied;

  /// No description provided for @calScheduleEvent.
  ///
  /// In en, this message translates to:
  /// **'Schedule an event here…'**
  String get calScheduleEvent;

  /// No description provided for @calPickEvent.
  ///
  /// In en, this message translates to:
  /// **'Schedule which event?'**
  String get calPickEvent;

  /// No description provided for @calFilterTitle.
  ///
  /// In en, this message translates to:
  /// **'Filter by title'**
  String get calFilterTitle;

  /// No description provided for @calNoTasks.
  ///
  /// In en, this message translates to:
  /// **'There are no tasks yet.'**
  String get calNoTasks;

  /// No description provided for @calNoEvents.
  ///
  /// In en, this message translates to:
  /// **'There is no event to schedule. A cancelled event must be un-cancelled first.'**
  String get calNoEvents;

  /// No description provided for @calNoMatch.
  ///
  /// In en, this message translates to:
  /// **'Nothing matches.'**
  String get calNoMatch;

  /// No description provided for @spSpaceNow.
  ///
  /// In en, this message translates to:
  /// **'Space: {name}'**
  String spSpaceNow(String name);

  /// No description provided for @spCollapse.
  ///
  /// In en, this message translates to:
  /// **'Collapse the spaces'**
  String get spCollapse;

  /// No description provided for @docToolColor.
  ///
  /// In en, this message translates to:
  /// **'Text colour'**
  String get docToolColor;

  /// No description provided for @docToolHighlight.
  ///
  /// In en, this message translates to:
  /// **'Highlight'**
  String get docToolHighlight;

  /// No description provided for @docColorNone.
  ///
  /// In en, this message translates to:
  /// **'No colour'**
  String get docColorNone;

  /// No description provided for @docHighlightNone.
  ///
  /// In en, this message translates to:
  /// **'No highlight'**
  String get docHighlightNone;

  /// No description provided for @colRed.
  ///
  /// In en, this message translates to:
  /// **'Red'**
  String get colRed;

  /// No description provided for @colOrange.
  ///
  /// In en, this message translates to:
  /// **'Orange'**
  String get colOrange;

  /// No description provided for @colGreen.
  ///
  /// In en, this message translates to:
  /// **'Green'**
  String get colGreen;

  /// No description provided for @colBlue.
  ///
  /// In en, this message translates to:
  /// **'Blue'**
  String get colBlue;

  /// No description provided for @colPurple.
  ///
  /// In en, this message translates to:
  /// **'Purple'**
  String get colPurple;

  /// No description provided for @colGrey.
  ///
  /// In en, this message translates to:
  /// **'Grey'**
  String get colGrey;

  /// No description provided for @colYellow.
  ///
  /// In en, this message translates to:
  /// **'Yellow'**
  String get colYellow;

  /// No description provided for @colPink.
  ///
  /// In en, this message translates to:
  /// **'Pink'**
  String get colPink;

  /// No description provided for @docKeepReading.
  ///
  /// In en, this message translates to:
  /// **'Keep reading'**
  String get docKeepReading;

  /// No description provided for @docAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get docAdd;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @languageSystem.
  ///
  /// In en, this message translates to:
  /// **'System language'**
  String get languageSystem;

  /// No description provided for @languageSystemHint.
  ///
  /// In en, this message translates to:
  /// **'Uses the language of this device when LifeFlow has it, and English when it does not.'**
  String get languageSystemHint;

  /// No description provided for @languageChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose a language'**
  String get languageChoose;

  /// No description provided for @languageNote.
  ///
  /// In en, this message translates to:
  /// **'Some parts of the app are not translated yet and stay in English.'**
  String get languageNote;

  /// No description provided for @docViewAs.
  ///
  /// In en, this message translates to:
  /// **'View as'**
  String get docViewAs;

  /// No description provided for @docViewList.
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get docViewList;

  /// No description provided for @docViewGrid.
  ///
  /// In en, this message translates to:
  /// **'Grid'**
  String get docViewGrid;

  /// No description provided for @docSubCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 subdocument} other{{count} subdocuments}}'**
  String docSubCount(int count);

  /// No description provided for @docGridUp.
  ///
  /// In en, this message translates to:
  /// **'Up one level'**
  String get docGridUp;

  /// No description provided for @docGridFolderEmpty.
  ///
  /// In en, this message translates to:
  /// **'There are no subdocuments here.'**
  String get docGridFolderEmpty;

  /// No description provided for @docCardLabel.
  ///
  /// In en, this message translates to:
  /// **'{title}, {date}'**
  String docCardLabel(String title, String date);

  /// No description provided for @docAddPdf.
  ///
  /// In en, this message translates to:
  /// **'Add a PDF'**
  String get docAddPdf;

  /// No description provided for @docAddPdfHint.
  ///
  /// In en, this message translates to:
  /// **'A document with the file in it'**
  String get docAddPdfHint;

  /// No description provided for @docNotPdf.
  ///
  /// In en, this message translates to:
  /// **'{name} is not a PDF file.'**
  String docNotPdf(String name);

  /// No description provided for @docPdfNotAttached.
  ///
  /// In en, this message translates to:
  /// **'The document was made, but the PDF could not be put in it.'**
  String get docPdfNotAttached;

  /// No description provided for @docOpenLinked.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get docOpenLinked;

  /// No description provided for @docPreviewEmpty.
  ///
  /// In en, this message translates to:
  /// **'This document is empty.'**
  String get docPreviewEmpty;

  /// No description provided for @docPreviewMore.
  ///
  /// In en, this message translates to:
  /// **'The document goes on.'**
  String get docPreviewMore;

  /// No description provided for @docPreviewOpenHint.
  ///
  /// In en, this message translates to:
  /// **'Open it to read all of it, or keep reading here.'**
  String get docPreviewOpenHint;

  /// No description provided for @spExpand.
  ///
  /// In en, this message translates to:
  /// **'Show the spaces'**
  String get spExpand;

  /// No description provided for @calDoneReopens.
  ///
  /// In en, this message translates to:
  /// **'Done · scheduling it opens it again'**
  String get calDoneReopens;

  /// No description provided for @calCancelledEvent.
  ///
  /// In en, this message translates to:
  /// **'Cancelled · un-cancel it first'**
  String get calCancelledEvent;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
        'de',
        'en',
        'es',
        'fi',
        'fr',
        'ja',
        'ko',
        'nb',
        'pt',
        'ru',
        'sv',
        'th',
        'vi',
        'zh'
      ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fi':
      return AppLocalizationsFi();
    case 'fr':
      return AppLocalizationsFr();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'nb':
      return AppLocalizationsNb();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'sv':
      return AppLocalizationsSv();
    case 'th':
      return AppLocalizationsTh();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
