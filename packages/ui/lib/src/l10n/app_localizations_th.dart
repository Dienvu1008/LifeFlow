// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get profiles => 'โปรไฟล์';

  @override
  String get couldNotLoadProfiles => 'โหลดโปรไฟล์ไม่ได้';

  @override
  String get profilesOnThisDevice => 'โปรไฟล์บนอุปกรณ์นี้';

  @override
  String get active => 'ใช้งานอยู่';

  @override
  String get signInToOpen => 'เข้าสู่ระบบเพื่อเปิด';

  @override
  String get switchLabel => 'สลับ';

  @override
  String deleteValue(Object value) {
    return 'ลบ \"$value\" ไหม';
  }

  @override
  String get cancel => 'ยกเลิก';

  @override
  String get deleteProfile => 'ลบโปรไฟล์';

  @override
  String get loadingProfiles => 'กำลังโหลดโปรไฟล์';

  @override
  String deleteValue2(Object value) {
    return 'ลบ $value';
  }

  @override
  String get appearance => 'การแสดงผล';

  @override
  String get system => 'ตามระบบ';

  @override
  String get light => 'สว่าง';

  @override
  String get dark => 'มืด';

  @override
  String get settings => 'การตั้งค่า';

  @override
  String get tasks => 'งาน';

  @override
  String get movingATaskWithSubtasksTo => 'การย้ายงานที่มีงานย่อยไปที่ถังขยะ';

  @override
  String get keptSubtasksMoveUpOneLevel =>
      'งานย่อยที่เก็บไว้จะย้ายขึ้นหนึ่งระดับ';

  @override
  String get thisSettingCouldNotBeLoaded => 'โหลดการตั้งค่านี้ไม่ได้';

  @override
  String get askEveryTime => 'ถามทุกครั้ง';

  @override
  String get moveTheSubtasksToTheTrash => 'ย้ายงานย่อยไปที่ถังขยะด้วย';

  @override
  String get keepTheSubtasks => 'เก็บงานย่อยไว้';

  @override
  String get about => 'เกี่ยวกับ';

  @override
  String get openSourceLicenses => 'ไลเซนส์โอเพนซอร์ส';

  @override
  String get theLicensesOfTheSoftwareLifeflow =>
      'ไลเซนส์ของซอฟต์แวร์ที่ใช้สร้าง LifeFlow';

  @override
  String get calendar => 'ปฏิทิน';

  @override
  String get theseSettingsCouldNotBeLoaded => 'โหลดการตั้งค่าเหล่านี้ไม่ได้';

  @override
  String get weekStartsOn => 'สัปดาห์เริ่มวัน';

  @override
  String get monday => 'วันจันทร์';

  @override
  String get sunday => 'วันอาทิตย์';

  @override
  String get newMonthlyRepeatsInAMonth =>
      'การทำซ้ำรายเดือนใหม่ในเดือนที่ไม่มีวันนั้น';

  @override
  String get forExampleThe31stInApril =>
      'เช่น วันที่ 31 ในเดือนเมษายน การทำซ้ำที่มีอยู่จะคงตัวเลือกเดิมไว้';

  @override
  String get skipThatMonth => 'ข้ามเดือนนั้น';

  @override
  String get useTheLastDayOfThe => 'ใช้วันสุดท้ายของเดือน';

  @override
  String get mostItemsInOneView => 'จำนวนรายการสูงสุดในหนึ่งมุมมอง';

  @override
  String settingMaxOccurrences(Object maxOccurrences) {
    return '$maxOccurrences';
  }

  @override
  String get longestRangeInDays => 'ช่วงที่ยาวที่สุด (วัน)';

  @override
  String settingMaxWindowDays(Object maxWindowDays) {
    return '$maxWindowDays';
  }

  @override
  String get reminders => 'การเตือน';

  @override
  String get theReminderStatusCouldNotBe => 'อ่านสถานะการเตือนไม่ได้';

  @override
  String get thisDeviceDoesNotShowReminders => 'อุปกรณ์นี้ไม่แสดงการเตือน';

  @override
  String get notificationsAreOffForLifeflow =>
      'การแจ้งเตือนของ LifeFlow ปิดอยู่';

  @override
  String get turnLifeflowOnInYourSystem =>
      'เปิด LifeFlow ในการตั้งค่าการแจ้งเตือนของระบบเพื่อดูการเตือน';

  @override
  String get remindersWillNotShowUntilYou =>
      'การเตือนจะไม่แสดงจนกว่าคุณจะอนุญาต';

  @override
  String get allow => 'อนุญาต';

  @override
  String get remindersAreOn => 'เปิดการเตือนอยู่';

  @override
  String get remindersMayArriveAFewMinutes => 'การเตือนอาจมาช้าไปสองสามนาที';

  @override
  String get allowExactRemindersToGetThem =>
      'อนุญาตการเตือนตรงเวลาเพื่อรับการเตือนตรงนาที';

  @override
  String get save => 'บันทึก';

  @override
  String fromMinToMax(Object min, Object max) {
    return 'ตั้งแต่ $min ถึง $max';
  }

  @override
  String get account => 'บัญชี';

  @override
  String get signOut => 'ออกจากระบบ';

  @override
  String get signIn => 'เข้าสู่ระบบ';

  @override
  String get signInIsNotConfiguredIn => 'รุ่นนี้ไม่ได้ตั้งค่าการเข้าสู่ระบบ';

  @override
  String get signOut2 => 'ออกจากระบบไหม';

  @override
  String get moveYourDataToThisAccount => 'ย้ายข้อมูลของคุณไปยังบัญชีนี้ไหม';

  @override
  String get newSpace => 'พื้นที่ใหม่';

  @override
  String get moveMyData => 'ย้ายข้อมูลของฉัน';

  @override
  String get orUseEmail => 'หรือใช้อีเมล';

  @override
  String get signingIn => 'กำลังเข้าสู่ระบบ';

  @override
  String get email => 'อีเมล';

  @override
  String get password => 'รหัสผ่าน';

  @override
  String get yourData => 'ข้อมูลของคุณ';

  @override
  String get exportThisProfile => 'ส่งออกโปรไฟล์นี้';

  @override
  String get restoreFromAFile => 'กู้คืนจากไฟล์';

  @override
  String get undoLastRestore => 'ยกเลิกการกู้คืนล่าสุด';

  @override
  String get exportThisProfile2 => 'ส่งออกโปรไฟล์นี้ไหม';

  @override
  String get exportLabel => 'ส่งออก';

  @override
  String get thisFileDiffersFromThisProfile => 'ไฟล์นี้ต่างจากโปรไฟล์นี้';

  @override
  String restoreOnlyInFile(Object onlyInFile) {
    return 'มีเฉพาะในไฟล์: $onlyInFile';
  }

  @override
  String restoreOnlyOnDevice(Object onlyOnDevice) {
    return 'มีเฉพาะบนอุปกรณ์นี้: $onlyOnDevice';
  }

  @override
  String get overwriteEverything => 'เขียนทับทั้งหมด';

  @override
  String get merge => 'รวม';

  @override
  String get useTheNewerVersion => 'ใช้เวอร์ชันที่ใหม่กว่า';

  @override
  String get addWhatIsOnlyInThe => 'เพิ่มสิ่งที่มีเฉพาะในไฟล์';

  @override
  String get someSubtasksWouldNotFit => 'งานย่อยบางส่วนจะใส่ไม่ได้';

  @override
  String get keepThisDeviceSParents => 'เก็บงานหลักของอุปกรณ์นี้ไว้';

  @override
  String get ok => 'ตกลง';

  @override
  String get aFocusSessionIsRunning => 'กำลังมีรอบโฟกัสอยู่';

  @override
  String get endItFirstOnlyOneSession =>
      'จบรอบนั้นก่อน เพราะทำได้ครั้งละหนึ่งรอบเท่านั้น';

  @override
  String get openIt => 'เปิด';

  @override
  String get endTheSession => 'จบรอบนี้ไหม';

  @override
  String get keepGoing => 'ทำต่อ';

  @override
  String get pomodoro => 'โพโมโดโร';

  @override
  String get stopwatch => 'นาฬิกาจับเวลา';

  @override
  String get countsUpUntilYouEndIt => 'นับขึ้นไปจนกว่าคุณจะจบ';

  @override
  String get start => 'เริ่ม';

  @override
  String get focus => 'โฟกัส';

  @override
  String get timeIsUp => 'หมดเวลา';

  @override
  String get paused => 'หยุดชั่วคราว';

  @override
  String focusedValue(Object value) {
    return 'โฟกัสแล้ว $value';
  }

  @override
  String get end => 'จบ';

  @override
  String get cancelTheSession => 'ยกเลิกรอบนี้ไหม';

  @override
  String get nothingIsRecorded => 'จะไม่มีการบันทึกอะไร';

  @override
  String get keepIt => 'เก็บไว้';

  @override
  String get cancelIt => 'ยกเลิก';

  @override
  String get cancelSession => 'ยกเลิกรอบ';

  @override
  String get yourStopwatchIsStillRunning => 'นาฬิกาจับเวลาของคุณยังทำงานอยู่';

  @override
  String get endNow => 'จบเลย';

  @override
  String get resume => 'ทำต่อ';

  @override
  String get yourPomodoroEndedWhileLifeflowWas =>
      'โพโมโดโรของคุณจบลงขณะที่ LifeFlow ปิดอยู่';

  @override
  String get discard => 'ทิ้ง';

  @override
  String get countUntilNow => 'นับถึงตอนนี้';

  @override
  String get countUntilItEnded => 'นับถึงตอนที่จบ';

  @override
  String get aFocusSessionCouldNotBe => 'กู้คืนรอบโฟกัสไม่ได้';

  @override
  String get minutes => 'นาที';

  @override
  String get close => 'ปิด';

  @override
  String get endFocus => 'จบโฟกัส';

  @override
  String get changeAClosedPeriod => 'เปลี่ยนช่วงที่ปิดแล้วไหม';

  @override
  String get changeIt => 'เปลี่ยน';

  @override
  String habitPageTitle(Object taskTitle) {
    return 'กิจวัตรและเป้าหมาย: $taskTitle';
  }

  @override
  String get couldNotLoadThisTask => 'โหลดงานนี้ไม่ได้';

  @override
  String get thisTaskNoLongerExists => 'ไม่มีงานนี้อีกแล้ว';

  @override
  String get trackAsAHabit => 'ติดตามเป็นกิจวัตร';

  @override
  String get eachPeriodIsSavedAsDone =>
      'แต่ละช่วงจะถูกบันทึกว่าทำแล้วหรือพลาด (หรือสำเร็จ หากมีเป้าหมาย)';

  @override
  String get habitsUsuallyRepeat => 'กิจวัตรมักทำซ้ำ';

  @override
  String get withoutARepeatThisHabitHas =>
      'หากไม่ทำซ้ำ กิจวัตรนี้จะมีหนึ่งช่วง';

  @override
  String get everyDay => 'ทุกวัน';

  @override
  String get addATargetToMeasureProgress => 'เพิ่มเป้าหมายเพื่อวัดความคืบหน้า';

  @override
  String get iTickIt => 'ฉันติ๊กเอง';

  @override
  String get fromMeasurements => 'จากค่าที่วัด';

  @override
  String get add => 'เพิ่ม';

  @override
  String get noRunningPeriod => 'ไม่มีช่วงที่กำลังดำเนินอยู่';

  @override
  String get addAPastValue => 'เพิ่มค่าย้อนหลัง';

  @override
  String get noEndedPeriodsYet => 'ยังไม่มีช่วงที่จบแล้ว';

  @override
  String get noMeasurementsYet => 'ยังไม่มีค่าที่วัด';

  @override
  String get correct => 'แก้ไขค่า…';

  @override
  String get withdraw => 'ถอนออก';

  @override
  String get theDayItCountsFor => 'วันที่นับให้';

  @override
  String get target => 'เป้าหมาย';

  @override
  String get loading => 'กำลังโหลด';

  @override
  String get removeTarget => 'ลบเป้าหมาย';

  @override
  String get currentStreak => 'ต่อเนื่องปัจจุบัน';

  @override
  String get last30Days => '30 วันที่ผ่านมา';

  @override
  String get allTime => 'ทั้งหมด';

  @override
  String labelValue(Object label, Object value) {
    return '$label: $value';
  }

  @override
  String measurementActions(Object value, Object value2) {
    return 'การดำเนินการสำหรับค่า $value ของ $value2';
  }

  @override
  String get correctTheValue => 'แก้ไขค่า';

  @override
  String get value2 => 'ค่า';

  @override
  String get noteOptional => 'บันทึก (ไม่บังคับ)';

  @override
  String get typeLabel => 'ประเภท';

  @override
  String get unit => 'หน่วย';

  @override
  String get eachPeriodCountsThe => 'แต่ละช่วงนับ';

  @override
  String get goals => 'เป้าหมาย';

  @override
  String get archived => 'เก็บถาวรแล้ว';

  @override
  String get trash => 'ถังขยะ';

  @override
  String get couldNotLoadTheGoals => 'โหลดเป้าหมายไม่ได้';

  @override
  String get restore => 'กู้คืน';

  @override
  String get edit => 'แก้ไข…';

  @override
  String get markAsDone => 'ทำเครื่องหมายว่าเสร็จ';

  @override
  String get markAsActive => 'ทำเครื่องหมายว่ากำลังทำ';

  @override
  String get archive => 'เก็บถาวร';

  @override
  String get unarchive => 'เลิกเก็บถาวร';

  @override
  String get moveToTrash => 'ย้ายไปถังขยะ';

  @override
  String get thisGoalIsInTheTrash =>
      'เป้าหมายนี้อยู่ในถังขยะหรือไม่มีอยู่อีกแล้ว';

  @override
  String get archivedUnarchiveItToChangeIt =>
      'เก็บถาวรแล้ว: เลิกเก็บถาวรก่อนจึงจะแก้ไขได้';

  @override
  String get withMilestonesProgressCountsTheMilestones =>
      'หากมีหมุดหมาย ความคืบหน้าจะนับจากหมุดหมายที่คุณติ๊กไว้';

  @override
  String get noMilestonesWithoutThemProgressComes =>
      'ไม่มีหมุดหมาย ความคืบหน้าจึงมาจากงานและกิจวัตรที่เชื่อมโยงไว้';

  @override
  String dueValue(Object value) {
    return 'ครบกำหนด $value';
  }

  @override
  String get remove => 'ลบ';

  @override
  String get addMilestone => 'เพิ่มหมุดหมาย';

  @override
  String get nothingLinkedYet => 'ยังไม่มีสิ่งที่เชื่อมโยง';

  @override
  String get linkATaskOrHabit => 'เชื่อมโยงงานหรือกิจวัตร';

  @override
  String get linkAnEvent => 'เชื่อมโยงกิจกรรม';

  @override
  String goalsForTitle(Object title) {
    return 'เป้าหมายของ $title';
  }

  @override
  String get noGoalsYetAddOneIn => 'ยังไม่มีเป้าหมาย เพิ่มได้ที่แท็บเป้าหมาย';

  @override
  String twoPartsDot(Object value, Object value2) {
    return '$value · $value2';
  }

  @override
  String get goal => 'เป้าหมาย';

  @override
  String get project => 'โปรเจกต์';

  @override
  String get newGoalOrProject => 'เป้าหมายหรือโปรเจกต์ใหม่';

  @override
  String get loadingGoals => 'กำลังโหลดเป้าหมาย';

  @override
  String progressValue(Object value) {
    return 'ความคืบหน้า: $value';
  }

  @override
  String actionsForTitle(Object title) {
    return 'การดำเนินการสำหรับ $title';
  }

  @override
  String actionsForTheMilestoneTitle(Object title) {
    return 'การดำเนินการสำหรับหมุดหมาย $title';
  }

  @override
  String clearLabel(Object label) {
    return 'ล้าง$label';
  }

  @override
  String get title => 'ชื่อเรื่อง';

  @override
  String get descriptionOptional => 'คำอธิบาย (ไม่บังคับ)';

  @override
  String get targetDate => 'วันที่เป้าหมาย';

  @override
  String get due => 'กำหนดส่ง';

  @override
  String goalTrashedKeepsItems(Object title) {
    return 'ย้าย \"$title\" ไปถังขยะแล้ว งานและกิจกรรมของเป้าหมายนี้ยังอยู่';
  }

  @override
  String eventSavedRemindersFailed(Object value) {
    return 'บันทึกกิจกรรมแล้ว แต่บันทึกการเตือนไม่สำเร็จ: $value';
  }

  @override
  String get eventMovedToTheTrash => 'ย้ายกิจกรรมไปถังขยะแล้ว';

  @override
  String get allDayAllDayEventsNever =>
      'ทั้งวัน กิจกรรมทั้งวันจะไม่นับว่าซ้อนทับกัน';

  @override
  String get noCalendar => 'ไม่มีปฏิทิน';

  @override
  String get undo => 'เลิกทำ';

  @override
  String get locationOptional => 'สถานที่ (ไม่บังคับ)';

  @override
  String schedulePageTitle(Object taskTitle) {
    return 'กำหนดการ: $taskTitle';
  }

  @override
  String get removeSchedule => 'ลบกำหนดการ';

  @override
  String get calendars => 'ปฏิทิน';

  @override
  String get couldNotLoadTheCalendars => 'โหลดปฏิทินไม่ได้';

  @override
  String get noCalendarsYetEventsCanAlso =>
      'ยังไม่มีปฏิทิน กิจกรรมอาจไม่อยู่ในปฏิทินก็ได้';

  @override
  String moveNameToTheTrash(Object name) {
    return 'ย้าย \"$name\" ไปถังขยะไหม';
  }

  @override
  String get itsEventsStayWithoutACalendar =>
      'กิจกรรมของปฏิทินนี้จะยังอยู่ โดยไม่มีปฏิทิน';

  @override
  String get newCalendar => 'ปฏิทินใหม่';

  @override
  String editName(Object name) {
    return 'แก้ไข $name';
  }

  @override
  String get editCalendar => 'แก้ไขปฏิทิน';

  @override
  String moveNameToTheTrash2(Object name) {
    return 'ย้าย $name ไปถังขยะ';
  }

  @override
  String get name => 'ชื่อ';

  @override
  String get timeZone => 'เขตเวลา';

  @override
  String get repeat => 'ทำซ้ำ';

  @override
  String get every => 'ทุก';

  @override
  String get withNoDayChosenItRepeats =>
      'หากไม่เลือกวัน จะทำซ้ำในวันของสัปดาห์เดียวกับวันเริ่ม';

  @override
  String get lastDate => 'วันที่สิ้นสุด';

  @override
  String get thisDevice => 'อุปกรณ์นี้';

  @override
  String get custom => 'กำหนดเอง…';

  @override
  String get atADateAndTime => 'ที่วันและเวลา…';

  @override
  String get addReminder => 'เพิ่มการเตือน';

  @override
  String get setADateToBeReminded => 'ตั้งวันที่เพื่อรับการเตือนก่อนถึงวันนั้น';

  @override
  String get remindBefore => 'เตือนก่อน';

  @override
  String labelTime(Object label) {
    return 'เวลา$label';
  }

  @override
  String removeLabelTime(Object label) {
    return 'ลบเวลา$label';
  }

  @override
  String removeLabel(Object label) {
    return 'ลบ$label';
  }

  @override
  String get number => 'จำนวน';

  @override
  String get times => 'ครั้ง';

  @override
  String get search => 'ค้นหา';

  @override
  String get remindAt => 'เตือนเมื่อ';

  @override
  String get openNavigationMenu => 'เปิดเมนูนำทาง';

  @override
  String storageWarningMessage(Object message) {
    return 'คำเตือนเรื่องพื้นที่เก็บข้อมูล $message';
  }

  @override
  String restoreInBothDifferent(Object differing, Object newerInFile) {
    return 'มีในทั้งสองแต่ต่างกัน: $differing (ไฟล์ใหม่กว่า: $newerInFile)';
  }

  @override
  String get restoreOverwriteHint =>
      'โปรไฟล์นี้จะเหมือนไฟล์ทุกอย่าง รายการที่มีเฉพาะบนอุปกรณ์นี้จะย้ายไปถังขยะ';

  @override
  String get restoreMergeHint =>
      'เก็บข้อมูลของอุปกรณ์นี้ไว้ และเลือกนำจากไฟล์ด้านล่างได้';

  @override
  String get restoreNewerHint =>
      'สำหรับรายการที่มีในทั้งสอง จะเก็บอันที่แก้ไขล่าสุด';

  @override
  String get restoreUndoHint =>
      'ข้อมูลปัจจุบันจะถูกเก็บไว้ จึงเลิกทำการกู้คืนนี้ได้ภายหลัง';

  @override
  String focusEndQuestion(Object duration) {
    return 'โฟกัสมา $duration การบันทึกจะเก็บเวลาที่คุณทำงาน แต่ไม่ได้ทำให้งานเสร็จ';
  }

  @override
  String get timeIsUpLower => 'หมดเวลา';

  @override
  String focusBarLabel(Object what, Object time) {
    return 'โฟกัส: $what, $time เปิด';
  }

  @override
  String focusBarLabelPaused(Object what, Object time) {
    return 'โฟกัส: $what, $time, หยุดชั่วคราว เปิด';
  }

  @override
  String focusBarText(Object time, Object what) {
    return '$time · $what';
  }

  @override
  String focusBarTextPaused(Object time, Object what) {
    return '$time · $what · หยุดชั่วคราว';
  }

  @override
  String focusOverdueContent(Object title, Object minutes) {
    return '$title: $minutes นาที ต้องการบันทึกอย่างไร';
  }

  @override
  String focusUnrecoverableContent(Object reason) {
    return 'เก็บไว้ตามที่บันทึกไว้เดิม และไม่ได้บันทึกอะไรเพิ่ม ($reason) คุณเริ่มรอบใหม่ได้';
  }

  @override
  String get eventRepeatHint =>
      'การเปลี่ยนแปลงที่นี่ใช้กับกิจกรรมนี้ทุกครั้งที่ทำซ้ำ หากต้องการเปลี่ยนเพียงครั้งเดียว ให้ใช้การดำเนินการของครั้งนั้นในปฏิทิน';

  @override
  String get closedPeriodContent =>
      'ช่วงนี้จบแล้วและบันทึกผลไว้แล้ว การเปลี่ยนแปลงจะถูกตัดสินด้วยเป้าหมายที่ใช้ในช่วงนั้น และจะมีการบันทึกการเปลี่ยนแปลง';

  @override
  String goalUnlink(Object item) {
    return 'เลิกเชื่อมโยง$item';
  }

  @override
  String get goalUnlinkItem => 'รายการ';

  @override
  String drawerProfileLabel(Object name) {
    return 'โปรไฟล์: $name เปิดโปรไฟล์';
  }

  @override
  String drawerProfileLabelWithStatus(Object name, Object status) {
    return 'โปรไฟล์: $name, $status เปิดโปรไฟล์';
  }

  @override
  String get ovEmpty => 'ยังไม่มีงาน กดปุ่ม + เพื่อเพิ่มงานแรกของคุณ';

  @override
  String get ovLoading => 'กำลังโหลดงาน';

  @override
  String get ovLoadError => 'โหลดงานไม่ได้';

  @override
  String get ovNotInAList => 'ไม่อยู่ในลิสต์';

  @override
  String get ovAddMenu => 'เพิ่ม';

  @override
  String get ovCloseAddMenu => 'ปิดเมนูเพิ่ม';

  @override
  String get ovAddTask => 'เพิ่มงาน';

  @override
  String get ovNewList => 'ลิสต์ใหม่';

  @override
  String get ovNewEvent => 'กิจกรรมใหม่';

  @override
  String get ovNewTask => 'งานใหม่';

  @override
  String get ovNewSubtask => 'งานย่อยใหม่';

  @override
  String get ovRenameTask => 'เปลี่ยนชื่องาน';

  @override
  String get ovRenameList => 'เปลี่ยนชื่อลิสต์';

  @override
  String get ovRename => 'เปลี่ยนชื่อ';

  @override
  String get ovFocus => 'โฟกัส…';

  @override
  String get ovSchedule => 'กำหนดการ…';

  @override
  String get ovHabitAndTarget => 'กิจวัตรและเป้าหมาย…';

  @override
  String get ovGoals => 'เป้าหมาย…';

  @override
  String get ovAddSubtask => 'เพิ่มงานย่อย';

  @override
  String get ovAddEvent => 'เพิ่มกิจกรรม';

  @override
  String get ovColour => 'สี…';

  @override
  String get ovMoveUp => 'เลื่อนขึ้น';

  @override
  String get ovMoveDown => 'เลื่อนลง';

  @override
  String get ovIndent => 'ทำให้เป็นงานย่อยของงานด้านบน';

  @override
  String get ovOutdent => 'ย้ายขึ้นหนึ่งระดับ';

  @override
  String get ovMoveToList => 'ย้ายไปลิสต์…';

  @override
  String get ovMoveToListTitle => 'ย้ายไปลิสต์';

  @override
  String get ovNoList => 'ไม่มีลิสต์';

  @override
  String get ovColourTitle => 'สี';

  @override
  String get ovNoColour => 'ไม่มีสี';

  @override
  String get ovColorRed => 'แดง';

  @override
  String get ovColorOrange => 'ส้ม';

  @override
  String get ovColorAmber => 'เหลืองอำพัน';

  @override
  String get ovColorOlive => 'เขียวมะกอก';

  @override
  String get ovColorGreen => 'เขียว';

  @override
  String get ovColorTeal => 'เขียวอมฟ้า';

  @override
  String get ovColorCyan => 'ฟ้าไซแอน';

  @override
  String get ovColorBlue => 'น้ำเงิน';

  @override
  String get ovColorIndigo => 'คราม';

  @override
  String get ovColorPurple => 'ม่วง';

  @override
  String get ovColorPink => 'ชมพู';

  @override
  String get ovColorBrown => 'น้ำตาล';

  @override
  String ovComplete(Object title) {
    return 'ทำ $title เสร็จ';
  }

  @override
  String ovMarkNotDone(Object title) {
    return 'ทำเครื่องหมายว่ายังไม่เสร็จ: $title';
  }

  @override
  String ovDoneFromMeasurements(Object title) {
    return 'เสร็จจากค่าที่วัด: $title';
  }

  @override
  String ovExpand(Object title) {
    return 'ขยาย $title';
  }

  @override
  String ovCollapse(Object title) {
    return 'ยุบ $title';
  }

  @override
  String ovDragHandle(Object title) {
    return 'ลาก $title เพื่อย้าย';
  }

  @override
  String ovListTrashed(Object title) {
    return 'ย้าย \"$title\" พร้อมงานและกิจกรรมไปถังขยะแล้ว';
  }

  @override
  String ovColourSwatch(Object name) {
    return '$name';
  }

  @override
  String ovEventLabel(Object title) {
    return 'กิจกรรม: $title';
  }

  @override
  String ovItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count รายการ',
      one: '1 รายการ',
      zero: 'ว่าง',
    );
    return '$_temp0';
  }

  @override
  String get tlTimeline => 'ไทม์ไลน์';

  @override
  String get tlGoToToday => 'ไปที่วันนี้';

  @override
  String get tlAllDay => 'ทั้งวัน';

  @override
  String get tlNothingPlanned =>
      'ยังไม่มีแผน งานและกิจกรรมที่คุณวางแผนไว้จะแสดงที่นี่';

  @override
  String get tlNothingThisDay => 'ไม่มีแผน';

  @override
  String get tlShowMonth => 'แสดงปฏิทินรายเดือน';

  @override
  String get tlHideMonth => 'ซ่อนปฏิทินรายเดือน';

  @override
  String get tlTruncated => 'แสดงไม่ครบทั้งหมด';

  @override
  String get tlTruncatedHint => 'มีรายการมากกว่าขีดจำกัดใน การตั้งค่า → ปฏิทิน';

  @override
  String get tlLoading => 'กำลังโหลดไทม์ไลน์';

  @override
  String tlOverdue(int count) {
    return 'เลยกำหนด ($count)';
  }

  @override
  String get tlShowOverdue => 'แสดงงานที่เลยกำหนด';

  @override
  String get tlHideOverdue => 'ซ่อนงานที่เลยกำหนด';

  @override
  String tlDayHeader(Object relative, Object date) {
    return '$relative · $date';
  }

  @override
  String get calDay => 'วัน';

  @override
  String get calWeek => 'สัปดาห์';

  @override
  String get calMonth => 'เดือน';

  @override
  String get calYear => 'ปี';

  @override
  String get calGoToToday => 'ไปที่วันนี้';

  @override
  String get calPrevious => 'ก่อนหน้า';

  @override
  String get calNext => 'ถัดไป';

  @override
  String get calZoomIn => 'ขยายเข้า';

  @override
  String get calZoomOut => 'ย่อออก';

  @override
  String get calShowNight => 'แสดงช่วงกลางคืน';

  @override
  String get calHideNight => 'ซ่อนช่วงกลางคืน';

  @override
  String calNightFold(Object from, Object to) {
    return 'ซ่อน $from–$to แสดง';
  }

  @override
  String get calOpenTimeline => 'เปิดไทม์ไลน์';

  @override
  String get calMore => 'เพิ่มเติม';

  @override
  String get moreOptions => 'ตัวเลือกเพิ่มเติม';

  @override
  String get calManageCalendars => 'จัดการปฏิทิน';

  @override
  String get calNewEvent => 'กิจกรรมใหม่';

  @override
  String get calNewTask => 'งานใหม่';

  @override
  String get calScheduleTask => 'กำหนดเวลางานที่นี่…';

  @override
  String calSlotTitle(Object date, Object time) {
    return '$date เวลา $time';
  }

  @override
  String get calPickTask => 'จะกำหนดเวลางานไหน';

  @override
  String get calNoUnscheduled => 'งานที่ยังไม่เสร็จทุกงานมีกำหนดการแล้ว';

  @override
  String get calNow => 'ตอนนี้';

  @override
  String get calLoading => 'กำลังโหลดปฏิทิน';

  @override
  String get calLoadError => 'โหลดปฏิทินไม่ได้';

  @override
  String calDayItems(Object date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count รายการ',
      one: '1 รายการ',
      zero: 'ไม่มีแผน',
    );
    return '$date, $_temp0';
  }

  @override
  String calAllDayMore(int count) {
    return '+$count';
  }

  @override
  String get calNightHours => 'ช่วงกลางคืน';

  @override
  String get calNightHoursHint => 'ซ่อนในตารางวันและสัปดาห์จนกว่าคุณจะแสดง';

  @override
  String calNightFrom(Object time) {
    return 'ตั้งแต่ $time';
  }

  @override
  String calNightTo(Object time) {
    return 'ถึง $time';
  }

  @override
  String get navOverview => 'ภาพรวม';

  @override
  String get navTimeline => 'ไทม์ไลน์';

  @override
  String get navCalendar => 'ปฏิทิน';

  @override
  String get navHabits => 'กิจวัตร';

  @override
  String get navFocus => 'โฟกัส';

  @override
  String get fsToday => 'วันนี้';

  @override
  String get fsLast7 => '7 วันที่ผ่านมา';

  @override
  String get fsAllTime => 'ทั้งหมด';

  @override
  String fsSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count เซสชัน',
      zero: 'ไม่มีเซสชัน',
    );
    return '$_temp0';
  }

  @override
  String get fsLast14 => '14 วันที่ผ่านมา';

  @override
  String get fsByTask => 'ตามงาน';

  @override
  String get fsNoTask => 'โฟกัสโดยไม่มีงาน';

  @override
  String get fsGoneTask => 'งานที่ถูกลบ';

  @override
  String fsLastDay(String date) {
    return 'ล่าสุด: $date';
  }

  @override
  String get fsEmpty =>
      'ยังไม่มีการนับเซสชันโฟกัส เริ่มด้วยปุ่มจับเวลาแล้วบันทึกเมื่อจบ';

  @override
  String get fsStart => 'เริ่มเซสชันโฟกัส';

  @override
  String fsHoursMinutes(int hours, int minutes) {
    return '$hours ชม. $minutes นาที';
  }

  @override
  String fsMinutes(int minutes) {
    return '$minutes นาที';
  }

  @override
  String get fsLessThanMinute => 'น้อยกว่าหนึ่งนาที';

  @override
  String fsDayBar(String day, String time) {
    return '$day: $time';
  }

  @override
  String get fsTaskSection => 'โฟกัสกับงานนี้';

  @override
  String get fsTaskNone => 'ยังไม่มีการนับโฟกัสสำหรับงานนี้';

  @override
  String fsTaskSummary(String time, String sessions) {
    return '$time · $sessions';
  }

  @override
  String fsTaskAverage(String time) {
    return 'เฉลี่ย $time ต่อเซสชัน';
  }

  @override
  String get fsRecent => 'เซสชันล่าสุด';

  @override
  String continueWithProvider(String provider) {
    return 'ดำเนินการต่อด้วย $provider';
  }

  @override
  String get createAccount => 'สร้างบัญชี';

  @override
  String get createAccountButton => 'สร้างบัญชี';

  @override
  String get forgotPassword => 'ลืมรหัสผ่าน?';

  @override
  String get yourName => 'ชื่อของคุณ';

  @override
  String get confirmPassword => 'ยืนยันรหัสผ่าน';

  @override
  String get newPassword => 'รหัสผ่านใหม่';

  @override
  String passwordHint(int count) {
    return 'อย่างน้อย $count ตัวอักษร';
  }

  @override
  String passwordTooShort(int count) {
    return 'ใช้อย่างน้อย $count ตัวอักษร';
  }

  @override
  String get passwordsDiffer => 'รหัสผ่านทั้งสองไม่ตรงกัน';

  @override
  String get enterValidEmail => 'ป้อนที่อยู่อีเมลที่ถูกต้อง';

  @override
  String get emailCodeTitle => 'ป้อนรหัส';

  @override
  String codeSentConfirm(String email) {
    return 'เราส่งรหัส 6 หลักไปที่ $email เพื่อยืนยันบัญชีใหม่ หากอีเมลนี้มีบัญชีอยู่แล้ว จะไม่มีรหัสส่งไป: ให้ลงชื่อเข้าใช้ หรือรีเซ็ตรหัสผ่าน';
  }

  @override
  String codeSentReset(String email) {
    return 'หาก $email มีบัญชี รหัส 6 หลักสำหรับตั้งรหัสผ่านใหม่กำลังส่งไป';
  }

  @override
  String get checkSpam => 'ไม่พบใช่ไหม ดูในโฟลเดอร์สแปม หรือส่งรหัสใหม่';

  @override
  String get emailCode => 'รหัส 6 หลัก';

  @override
  String get enterSixDigits => 'ป้อนตัวเลข 6 หลักจากอีเมล';

  @override
  String get sendNewCode => 'ส่งรหัสใหม่';

  @override
  String get newCodeSent => 'รหัสใหม่กำลังส่งไป';

  @override
  String get confirmAndSignIn => 'ยืนยันและลงชื่อเข้าใช้';

  @override
  String get resetPasswordTitle => 'รีเซ็ตรหัสผ่าน';

  @override
  String get resetPasswordIntro =>
      'ป้อนอีเมลของบัญชี เราจะส่งรหัสให้คุณตั้งรหัสผ่านใหม่';

  @override
  String get sendCode => 'ส่งรหัส';

  @override
  String get savePasswordAndSignIn => 'บันทึกและลงชื่อเข้าใช้';

  @override
  String get passwordChanged => 'เปลี่ยนรหัสผ่านแล้ว คุณลงชื่อเข้าใช้แล้ว';

  @override
  String get accountCreated => 'สร้างบัญชีแล้ว คุณลงชื่อเข้าใช้แล้ว';

  @override
  String get authWrongCode => 'รหัสไม่ถูกต้องหรือหมดอายุ ส่งรหัสใหม่';

  @override
  String get authTooMany => 'ลองหลายครั้งเกินไป ลองอีกครั้งในอีกไม่กี่นาที';

  @override
  String get authWeakPassword =>
      'รหัสผ่านนี้คาดเดาง่ายเกินไป ใช้รหัสที่ยาวขึ้น มีทั้งตัวอักษรและตัวเลข';

  @override
  String get authAccountExists =>
      'มีบัญชีที่ใช้อีเมลนี้อยู่แล้ว ลงชื่อเข้าใช้ หรือรีเซ็ตรหัสผ่าน';

  @override
  String get authInvalidEmail => 'ใช้ที่อยู่อีเมลนี้ไม่ได้';

  @override
  String get apCompleteButton => 'ช่องทำเครื่องหมายเสร็จบนรายการ';

  @override
  String get apCompleteButtonHint =>
      'ในภาพรวม บนไทม์ไลน์ และในปฏิทิน ปิด: ทำเครื่องหมายว่าเสร็จจากเมนูตัวเลือกของรายการ';

  @override
  String get itMarkCompleted => 'ทำเครื่องหมายว่าเสร็จแล้ว';

  @override
  String get itMarkNotCompleted => 'ทำเครื่องหมายว่ายังไม่เสร็จ';

  @override
  String tpColourFromRoot(String title) {
    return 'เหมือนกับ $title';
  }

  @override
  String get placeSection => 'สถานที่';

  @override
  String get placeNameHint => 'เช่น อาคาร A';

  @override
  String get placeDetail => 'รายละเอียด';

  @override
  String get placeDetailHint => 'เช่น ประตู B ชั้น 10 ห้อง 1016';

  @override
  String get placePoint => 'จุดบนแผนที่';

  @override
  String get placePointHint => 'วางลิงก์แผนที่ หรือพิมพ์ 21.0285, 105.8542';

  @override
  String placeFound(String point) {
    return 'บนแผนที่ที่ $point';
  }

  @override
  String get placeNotFound =>
      'ไม่พบจุดบนแผนที่ในข้อความนี้ วางลิงก์แผนที่หรือตัวเลขสองค่า';

  @override
  String get placeReadShortLink => 'อ่านลิงก์แบบสั้นนี้';

  @override
  String get placeShortLinkFailed =>
      'อ่านลิงก์แบบสั้นนี้ไม่ได้ เปิดในเบราว์เซอร์แล้วคัดลอกที่อยู่แบบเต็ม';

  @override
  String get placeAdd => 'เพิ่มสถานที่';

  @override
  String get placeEdit => 'เปลี่ยนสถานที่';

  @override
  String get placeRemove => 'ลบ';

  @override
  String get placeOpenMap => 'เปิดในแผนที่';

  @override
  String get linksSection => 'ลิงก์';

  @override
  String get linkAdd => 'เพิ่มลิงก์';

  @override
  String get linkEdit => 'เปลี่ยนลิงก์';

  @override
  String get linkRemove => 'ลบลิงก์';

  @override
  String get linkUrl => 'ที่อยู่เว็บ';

  @override
  String get linkTitle => 'ชื่อ (ไม่บังคับ)';

  @override
  String get linkInvalid => 'ป้อนที่อยู่เว็บ เช่น https://example.com';

  @override
  String get linkOpenFailed => 'เปิดไม่ได้';

  @override
  String get docLinkOne => 'เชื่อมโยงเอกสาร';

  @override
  String docUnlinkFrom(String title) {
    return 'เลิกเชื่อมโยง $title';
  }

  @override
  String get clSection => 'รายการตรวจสอบ';

  @override
  String clForDate(String date) {
    return 'รายการตรวจสอบสำหรับ $date';
  }

  @override
  String get clForThisTime => 'รายการตรวจสอบสำหรับครั้งนี้';

  @override
  String get clAddHint => 'เพิ่มรายการ';

  @override
  String get clAdd => 'เพิ่ม';

  @override
  String get clEdit => 'เปลี่ยนรายการ';

  @override
  String clRemove(String text) {
    return 'ลบ $text';
  }

  @override
  String clTick(String text) {
    return 'ทำเครื่องหมาย $text';
  }

  @override
  String clUntick(String text) {
    return 'ยกเลิกเครื่องหมาย $text';
  }

  @override
  String clProgress(int done, int total) {
    return '$done/$total';
  }

  @override
  String get clPerTimeHint =>
      'ทำเครื่องหมายแยกแต่ละครั้ง: เปิดครั้งนั้นในไทม์ไลน์หรือปฏิทิน การเปลี่ยนแปลงที่นี่ใช้กับทุกครั้ง';

  @override
  String get clOwnNote => 'ครั้งนี้มีรายการของตัวเอง';

  @override
  String get clFollowNote =>
      'รายการของงาน ทำเครื่องหมายสำหรับครั้งนี้ การเปลี่ยนแปลงที่นี่ใช้กับครั้งนี้เท่านั้น';

  @override
  String get clEmptyOwn => 'ครั้งนี้ไม่มีรายการ';

  @override
  String get clCopyEarlier => 'คัดลอกรายการของครั้งก่อน…';

  @override
  String get clEarlierTitle => 'คัดลอกรายการไหน';

  @override
  String get clNoEarlier => 'ยังไม่มีครั้งอื่นที่มีรายการของตัวเอง';

  @override
  String get clAnotherTime => 'อีกครั้ง';

  @override
  String clItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count รายการ',
    );
    return '$_temp0';
  }

  @override
  String get clMenu => 'การทำงานของรายการตรวจสอบ';

  @override
  String clTooMany(int max) {
    return 'รายการตรวจสอบมีได้ไม่เกิน $max รายการ';
  }

  @override
  String get filesSection => 'ไฟล์';

  @override
  String get filesAdd => 'เพิ่มไฟล์หรือรูปภาพ';

  @override
  String get filesRemove => 'นำไฟล์ออก';

  @override
  String filesAlready(String name) {
    return 'มี $name อยู่แล้ว';
  }

  @override
  String filesElsewhere(String size) {
    return '$size · อยู่ในอุปกรณ์อื่น';
  }

  @override
  String get filesElsewhereShort => 'อยู่ในอุปกรณ์อื่น';

  @override
  String get filesUnreadableShort => 'อ่านไม่ได้';

  @override
  String get filesOnThisDevice =>
      'ไฟล์อยู่ในอุปกรณ์ที่เพิ่มไฟล์นั้น อุปกรณ์อื่นจะเห็นเพียงชื่อ';

  @override
  String get tvScope => 'การเปลี่ยนแปลงใช้กับ';

  @override
  String get tvEveryTime => 'ทุกครั้ง';

  @override
  String get tvThisRepeat => 'การทำซ้ำนี้';

  @override
  String tvOnlyDate(String date) {
    return 'เฉพาะ $date';
  }

  @override
  String get tvOnlyThisTime => 'เฉพาะครั้งนี้';

  @override
  String get tvFromTask => 'ตามงาน';

  @override
  String get tvFromRepeat => 'ตามทุกครั้งของการทำซ้ำนี้';

  @override
  String get tvSetHere => 'เปลี่ยนที่นี่';

  @override
  String get tvClear => 'ยกเลิกการเปลี่ยนแปลงนี้';

  @override
  String get tvChooseSubtasks => 'เลือกงานย่อย…';

  @override
  String get tvSubtasksTitle => 'งานย่อยของครั้งเหล่านี้';

  @override
  String get tvAllSubtasks => 'งานย่อยทั้งหมด';

  @override
  String tvSomeSubtasks(int shown, int total) {
    return 'งานย่อย $shown/$total';
  }

  @override
  String get clRepeatOwnNote => 'ทุกครั้งของการทำซ้ำนี้เริ่มจากรายการนี้';

  @override
  String get clRepeatFollowNote =>
      'รายการของงาน การเปลี่ยนแปลงที่นี่ใช้กับทุกครั้งของการทำซ้ำนี้';

  @override
  String get clFollowRepeatNote =>
      'รายการของการทำซ้ำนี้ ทำเครื่องหมายสำหรับครั้งนี้ การเปลี่ยนแปลงที่นี่ใช้กับครั้งนี้เท่านั้น';

  @override
  String get lockTitle => 'ล็อกงานย่อย';

  @override
  String get lockHint => 'งานย่อยอยู่ที่เดิมในภาพรวม: ลากหรือย้ายไม่ได้';

  @override
  String get lockLock => 'ล็อกงานย่อย';

  @override
  String get lockUnlock => 'ปลดล็อกงานย่อย';

  @override
  String subtreeCount(int done, int total) {
    return 'งานย่อย $done/$total';
  }

  @override
  String subtreeRemove(String title) {
    return 'นำ $title ออกจากครั้งนี้';
  }

  @override
  String get timePageTitle => 'ครั้งนี้';

  @override
  String get timeOpenDetails => 'รายละเอียดครั้งนี้';

  @override
  String get timeOpenWholeTask => 'ดูงานทั้งหมด';

  @override
  String get timeOpenWholeEvent => 'ดูกิจกรรมทั้งหมด';

  @override
  String get timeRenameThis => 'เปลี่ยนชื่อครั้งนี้';

  @override
  String get timeChangePlaceThis => 'เปลี่ยนสถานที่ของครั้งนี้';

  @override
  String get timeUndoThis => 'ยกเลิกการเปลี่ยนแปลงของครั้งนี้';

  @override
  String timeRenamedFrom(String title) {
    return 'เฉพาะครั้งนี้ กิจกรรมชื่อ $title';
  }

  @override
  String get timeOnce => 'ครั้งเดียว';

  @override
  String get timeRepeats => 'ทำซ้ำ';

  @override
  String get timeExtra => 'อีกครั้ง';

  @override
  String get timeMoved => 'ย้ายแล้ว';

  @override
  String get timeCancelled => 'ยกเลิกแล้ว';

  @override
  String get evNotesFromEvent => 'ตามกิจกรรม';

  @override
  String get apWorkspace => 'พื้นที่ทำงานบนหน้าต่างกว้าง';

  @override
  String get apWorkspaceHint =>
      'แถบด้านข้างและแท็บ: หน้าจอ งาน ครั้ง กิจกรรม และเอกสารเปิดเป็นแท็บ ปิด: ทีละหน้าจอ';

  @override
  String get wsOpenToSide => 'เปิดด้านข้าง';

  @override
  String get wsMoveLeft => 'ย้ายไปบานหน้าต่างด้านซ้าย';

  @override
  String get wsMoveRight => 'ย้ายไปบานหน้าต่างด้านขวา';

  @override
  String get wsCloseOthers => 'ปิดแท็บอื่น';

  @override
  String get wsQuickOpenHint =>
      'ไปที่แท็บ หน้าจอ งาน กิจกรรม เอกสาร หรือเป้าหมาย';

  @override
  String get wsQuickOpenNothing => 'ไม่พบรายการที่ตรงกัน';

  @override
  String get wsEventGone => 'กิจกรรมนี้ไม่มีอยู่แล้ว';

  @override
  String get stResults => 'งานที่วัดผล';

  @override
  String get stSyncAssistant => 'การซิงค์และผู้ช่วย';

  @override
  String get apCardStyle => 'การ์ด';

  @override
  String get apCardStyleHint =>
      'วิธีที่งาน กิจกรรม และรายการแสดงสีในภาพรวมและไทม์ไลน์';

  @override
  String get apCardSideBar => 'แถบด้านข้าง';

  @override
  String get apCardFilled => 'เติมสี';

  @override
  String get calColours => 'สี';

  @override
  String get calColoursHint =>
      'วันเสาร์และวันอาทิตย์ในปฏิทินและไทม์ไลน์ และหัวข้อวันของไทม์ไลน์';

  @override
  String get calSaturday => 'วันเสาร์';

  @override
  String get calSunday => 'วันอาทิตย์';

  @override
  String get calDayHeaders => 'หัวข้อวันบนไทม์ไลน์';

  @override
  String get calDayHeadersHint =>
      'ตามธีม วันนี้ วันเสาร์ และวันอาทิตย์ใช้สีของตัวเอง';

  @override
  String get calColourNone => 'ไม่มี (ตามธีม)';

  @override
  String get cpHex => 'รหัสฐานสิบหก';

  @override
  String get cpSample => 'ส. 12 · อา. 13';

  @override
  String get cpNone => 'ไม่มีสี';

  @override
  String get cpUse => 'ใช้';

  @override
  String get cpShade => 'เฉด: ความอิ่มตัวและความสว่าง';

  @override
  String get cpHue => 'โทนสี';

  @override
  String get docNewMindmap => 'แผนผังความคิดใหม่';

  @override
  String get docNewFlowchart => 'ผังงานใหม่';

  @override
  String get docNewSketch => 'ภาพร่างใหม่';

  @override
  String get docNewFlashcards => 'บัตรคำใหม่';

  @override
  String docComingSoon(String what) {
    return '$what: จะมีในเวอร์ชันถัดไป';
  }

  @override
  String get tlShowGrid => 'แสดงเป็นตารางเวลา';

  @override
  String get tlShowList => 'แสดงเป็นรายการ';

  @override
  String get tlSkipEmptyDays => 'ข้ามวันที่ไม่มีรายการ';

  @override
  String get tlShowEveryDay => 'แสดงทุกวัน';

  @override
  String get stLinkPreview => 'เอกสารที่ลิงก์ไว้';

  @override
  String get stLinkPreviewHint =>
      'แตะลิงก์เพื่อดูตอนต้นของเอกสาร แล้วเปิดหรืออ่านต่อ';

  @override
  String get stLinkPreviewSheet => 'ด้านล่าง';

  @override
  String get stLinkPreviewPopup => 'ในหน้าต่างป๊อปอัป';

  @override
  String get docToolToggle => 'พับได้ (สลับ)';

  @override
  String get docToggleOpen => 'แสดงเนื้อหาข้างใน';

  @override
  String get docToggleClose => 'ซ่อนเนื้อหาข้างใน';

  @override
  String docFoldedLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'อีก $count บรรทัด',
    );
    return '$_temp0';
  }

  @override
  String get addKindTask => 'งาน';

  @override
  String get addKindEvent => 'กิจกรรม';

  @override
  String get addNewSubtask => 'งานย่อยใหม่';

  @override
  String get addWhen => 'เมื่อไร';

  @override
  String get addStart => 'เริ่ม';

  @override
  String get addEnd => 'สิ้นสุด';

  @override
  String get addDue => 'กำหนดส่ง';

  @override
  String get addRepeat => 'ทำซ้ำ';

  @override
  String get addFullPage => 'เปิดหน้าเต็ม';

  @override
  String get addTitleNeeded => 'ใส่ชื่อ';

  @override
  String get addStartNeeded => 'เลือกเวลาเริ่ม';

  @override
  String addSavedNotAll(String why) {
    return 'เพิ่มแล้ว แต่ยังบันทึกไม่ครบ: $why';
  }

  @override
  String spanLabel(int n, String when) {
    return '$n. $when';
  }

  @override
  String get whenOnGrid => 'เลือกบนตารางเวลา';

  @override
  String get whenOnFields => 'เลือกด้วยช่องกรอก';

  @override
  String get gridSpansHint =>
      'แตะเวลาว่างเพื่อเพิ่ม ช่วงแรกคือเวลาหลัก ช่วงอื่นคือเวลาอื่น';

  @override
  String get gridZoneFirst =>
      'ตารางใช้เวลาของเครื่องนี้ ให้ตั้งเขตเวลาเป็นของเครื่องนี้ก่อน';

  @override
  String spanRemove(String when) {
    return 'เอา $when ออก';
  }

  @override
  String get itemTimes => 'ช่วงเวลา';

  @override
  String get itemTimesGrid => 'ตาราง';

  @override
  String get itemTimesList => 'รายการ';

  @override
  String get itemTimesNone => 'ยังไม่มีเวลาที่วางแผนไว้';

  @override
  String get calPinDocument => 'ปักหมุดเอกสารที่นี่';

  @override
  String get calPickDocument => 'ปักหมุดเอกสารใด';

  @override
  String get calNoDocuments => 'ยังไม่มีเอกสาร';

  @override
  String pinToRead(String time) {
    return 'เวลาอ่าน $time';
  }

  @override
  String get pinRemove => 'เลิกปักหมุด';

  @override
  String get pinOpen => 'เปิดเอกสาร';

  @override
  String get navArrange => 'จัดเรียงเมนู';

  @override
  String get navArrangeSetting => 'ลำดับและรายการที่แสดงบนอุปกรณ์นี้';

  @override
  String get navArrangeTitle => 'จัดเรียงเมนู';

  @override
  String get navArrangeHint =>
      'ลากที่จับเพื่อเปลี่ยนลำดับ เอาเครื่องหมายออกเพื่อซ่อน เฉพาะอุปกรณ์นี้';

  @override
  String navArrangeDrag(String name) {
    return 'ลาก $name';
  }

  @override
  String get navArrangeAlways => 'แสดงเสมอ';

  @override
  String get navArrangeReset => 'เหมือนตอนแรก';

  @override
  String get navArrangeDone => 'เสร็จ';

  @override
  String get docNewFolder => 'โฟลเดอร์ใหม่';

  @override
  String get docRenameFolder => 'เปลี่ยนชื่อโฟลเดอร์';

  @override
  String get docNotInFolder => 'ไม่อยู่ในโฟลเดอร์';

  @override
  String get docMoveToFolder => 'ย้ายไปโฟลเดอร์…';

  @override
  String get docPickFolder => 'ย้ายไปโฟลเดอร์ใด';

  @override
  String get docNoFolder => 'ไม่มีโฟลเดอร์';

  @override
  String docFolderTrashed(String title) {
    return 'ย้าย \"$title\" พร้อมเอกสารไปที่ถังขยะแล้ว';
  }

  @override
  String docFolderCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เอกสาร $count รายการ',
      zero: 'ว่าง',
    );
    return '$_temp0';
  }

  @override
  String get docFolderEmpty => 'ยังไม่มีเอกสารในโฟลเดอร์นี้';

  @override
  String get mmUndo => 'เลิกทำ';

  @override
  String get mmRedo => 'ทำซ้ำ';

  @override
  String get mmAddChild => 'เพิ่มรายการย่อย';

  @override
  String get mmAddSibling => 'เพิ่มระดับเดียวกัน';

  @override
  String get mmEdit => 'แก้ไขข้อความ';

  @override
  String get mmDelete => 'ลบ';

  @override
  String get mmDeleteNodeOnly => 'ลบโหนด เก็บรายการย่อย';

  @override
  String get mmDuplicate => 'ทำซ้ำกิ่ง';

  @override
  String get mmPromote => 'เลื่อนขึ้นหนึ่งระดับ';

  @override
  String get mmDemote => 'เลื่อนลงหนึ่งระดับ';

  @override
  String get mmMoveUp => 'เลื่อนขึ้น';

  @override
  String get mmMoveDown => 'เลื่อนลง';

  @override
  String get mmCollapse => 'ยุบ';

  @override
  String get mmExpand => 'ขยาย';

  @override
  String get mmExpandAll => 'ขยายทั้งหมด';

  @override
  String get mmCollapseAll => 'ยุบทั้งหมด';

  @override
  String get mmFocusBranch => 'โฟกัสที่กิ่ง';

  @override
  String get mmShowWholeMap => 'แสดงแผนที่ทั้งหมด';

  @override
  String get mmFitToScreen => 'พอดีหน้าจอ';

  @override
  String get mmCenterRoot => 'จัดรากไว้กลาง';

  @override
  String get mmCenterSelected => 'จัดที่เลือกไว้กลาง';

  @override
  String get mmZoomIn => 'ซูมเข้า';

  @override
  String get mmZoomOut => 'ซูมออก';

  @override
  String get mmLink => 'ลิงก์ไปยังโหนดอื่น';

  @override
  String get mmLinkHint => 'แตะโหนดที่ต้องการลิงก์';

  @override
  String get mmCancel => 'ยกเลิก';

  @override
  String get mmDone => 'เสร็จ';

  @override
  String get mmSearch => 'ค้นหา';

  @override
  String get mmSearchHint => 'ค้นหาข้อความและบันทึก';

  @override
  String get mmNoResults => 'ไม่พบผลลัพธ์';

  @override
  String get mmLayout => 'เค้าโครง';

  @override
  String get mmTheme => 'ธีม';

  @override
  String get mmExportTitle => 'ส่งออก';

  @override
  String get mmImportTitle => 'นำเข้า';

  @override
  String get mmProperties => 'คุณสมบัติ';

  @override
  String get mmOutline => 'เค้าร่าง';

  @override
  String get mmText => 'ข้อความ';

  @override
  String get mmNotes => 'บันทึก';

  @override
  String get mmTags => 'แท็ก';

  @override
  String get mmAddTag => 'เพิ่มแท็ก';

  @override
  String get mmReferences => 'ลิงก์ไปยังรายการ';

  @override
  String get mmAddReference => 'ลิงก์รายการ';

  @override
  String get mmRelationships => 'ลิงก์ระหว่างโหนด';

  @override
  String get mmRelationshipLabel => 'ป้ายกำกับ';

  @override
  String get mmRemoveRelationship => 'ลบลิงก์';

  @override
  String get mmReverseRelationship => 'กลับทิศทาง';

  @override
  String get mmBackground => 'สีพื้น';

  @override
  String get mmTextColor => 'สีข้อความ';

  @override
  String get mmShape => 'รูปร่าง';

  @override
  String get mmBorder => 'เส้นขอบ';

  @override
  String get mmIcon => 'ไอคอน';

  @override
  String get mmBold => 'ตัวหนา';

  @override
  String get mmItalic => 'ตัวเอียง';

  @override
  String get mmAlignment => 'การจัดแนว';

  @override
  String get mmClear => 'ล้าง';

  @override
  String get mmNoSelection => 'เลือกโหนดเพื่อดูคุณสมบัติ';

  @override
  String get mmMore => 'เพิ่มเติม';

  @override
  String get mmHiddenNodes => 'ซ่อนอยู่';

  @override
  String get mmMissingReference => 'ไม่พร้อมใช้งาน';

  @override
  String get mmMinimap => 'แผนที่ย่อ';

  @override
  String get mmLayoutLeftToRight => 'ซ้ายไปขวา';

  @override
  String get mmLayoutRightToLeft => 'ขวาไปซ้าย';

  @override
  String get mmLayoutTopToBottom => 'บนลงล่าง';

  @override
  String get mmLayoutBalanced => 'ทั้งสองด้าน';

  @override
  String get mmLayoutRadial => 'แบบรัศมี';

  @override
  String get mmShapeRounded => 'มุมมน';

  @override
  String get mmShapeRectangle => 'สี่เหลี่ยม';

  @override
  String get mmShapeEllipse => 'วงรี';

  @override
  String get mmShapePill => 'แคปซูล';

  @override
  String get mmShapeUnderline => 'ขีดเส้นใต้';

  @override
  String get mmShapeNone => 'ไม่มีรูปร่าง';

  @override
  String get mmBorderSolid => 'เส้นทึบ';

  @override
  String get mmBorderDashed => 'เส้นประ';

  @override
  String get mmBorderDotted => 'เส้นจุด';

  @override
  String get mmBorderNone => 'ไม่มี';

  @override
  String get mmAlignStart => 'ต้น';

  @override
  String get mmAlignCenter => 'กลาง';

  @override
  String get mmAlignEnd => 'ท้าย';

  @override
  String get mmExportPng => 'ส่งออกเป็นรูปภาพ (PNG)';

  @override
  String get mmExportPdf => 'ส่งออกเป็น PDF';

  @override
  String get mmExportSvg => 'ส่งออกเป็น SVG';

  @override
  String get mmExportOpml => 'ส่งออกเป็นเค้าร่าง (OPML)';

  @override
  String get mmExportMarkdown => 'ส่งออกเป็น Markdown';

  @override
  String get mmExportFailed => 'ส่งออกแผนผังความคิดไม่ได้';

  @override
  String get fcCanvasLabel => 'พื้นที่ผังงาน';

  @override
  String get fcUndo => 'เลิกทำ';

  @override
  String get fcRedo => 'ทำซ้ำ';

  @override
  String get fcDelete => 'ลบ';

  @override
  String get fcDuplicate => 'ทำสำเนา';

  @override
  String get fcCopy => 'คัดลอก';

  @override
  String get fcCut => 'ตัด';

  @override
  String get fcPaste => 'วาง';

  @override
  String get fcSelectAll => 'เลือกทั้งหมด';

  @override
  String get fcGroup => 'จัดกลุ่ม';

  @override
  String get fcUngroup => 'ยกเลิกกลุ่ม';

  @override
  String get fcEditText => 'แก้ไขข้อความ';

  @override
  String get fcZoomIn => 'ซูมเข้า';

  @override
  String get fcZoomOut => 'ซูมออก';

  @override
  String get fcFitToScreen => 'พอดีกับหน้าจอ';

  @override
  String get fcActualSize => 'ขนาดจริง';

  @override
  String get fcCenterOnSelection => 'จัดส่วนที่เลือกไว้ตรงกลาง';

  @override
  String get fcSnapToGrid => 'จัดชิดเส้นตาราง';

  @override
  String get fcShowGrid => 'แสดงเส้นตาราง';

  @override
  String get fcPanTool => 'เครื่องมือเลื่อนมุมมอง';

  @override
  String get fcSelectTool => 'เครื่องมือเลือก';

  @override
  String get fcAddStep => 'เพิ่มขั้นตอนที่นี่';

  @override
  String get fcPalette => 'รูปร่าง';

  @override
  String get fcProperties => 'คุณสมบัติ';

  @override
  String get fcText => 'ข้อความ';

  @override
  String get fcNote => 'บันทึก';

  @override
  String get fcType => 'ประเภท';

  @override
  String get fcShape => 'รูปร่าง';

  @override
  String get fcFillColor => 'สีพื้น';

  @override
  String get fcLabel => 'ป้ายกำกับ';

  @override
  String get fcCondition => 'เงื่อนไข';

  @override
  String get fcRoute => 'เส้นเชื่อม';

  @override
  String get fcDirection => 'ลูกศร';

  @override
  String get fcLineStyle => 'เส้น';

  @override
  String get fcTitle => 'ชื่อ';

  @override
  String get fcNothingSelected => 'ยังไม่ได้เลือก';

  @override
  String get fcManySelected => 'เลือกหลายรายการ';

  @override
  String get fcDefaultColor => 'ค่าเริ่มต้น';

  @override
  String get fcTextColor => 'สีข้อความ';

  @override
  String get fcLineColor => 'สีเส้น';

  @override
  String get fcBold => 'ตัวหนา';

  @override
  String get fcItalic => 'ตัวเอียง';

  @override
  String get fcFontSize => 'ขนาดข้อความ';

  @override
  String get fcTags => 'แท็ก (คั่นด้วยจุลภาค)';

  @override
  String get fcIcon => 'ไอคอน';

  @override
  String get fcLineWidth => 'ความหนาเส้น';

  @override
  String get fcResetRoute => 'รีเซ็ตเส้นทาง';

  @override
  String get fcWaypoints => 'จุดหักเส้น';

  @override
  String get fcLanes => 'เลนงาน';

  @override
  String get fcAddLane => 'เพิ่มเลน';

  @override
  String get fcLaneSize => 'ความกว้างเลน';

  @override
  String get fcMoveEarlier => 'เลื่อนขึ้น';

  @override
  String get fcMoveLater => 'เลื่อนลง';

  @override
  String get fcDeleteLane => 'ลบเลน';

  @override
  String get fcLaneOrientation => 'ทิศทางเลน';

  @override
  String get fcLaneRows => 'แถว';

  @override
  String get fcLaneColumns => 'คอลัมน์';

  @override
  String get fcProfile => 'การตรวจ';

  @override
  String get fcProfileBasic => 'พื้นฐาน';

  @override
  String get fcProfileProcess => 'กระบวนการ';

  @override
  String get fcProfileStrict => 'เข้มงวด';

  @override
  String get fcOpenSubprocess => 'เปิดกระบวนการย่อย';

  @override
  String get fcCreateSubprocess => 'สร้างกระบวนการย่อย';

  @override
  String get fcAutoLayout => 'จัดวางอัตโนมัติ';

  @override
  String get fcLayoutTb => 'บนลงล่าง';

  @override
  String get fcLayoutBt => 'ล่างขึ้นบน';

  @override
  String get fcLayoutLr => 'ซ้ายไปขวา';

  @override
  String get fcLayoutRl => 'ขวาไปซ้าย';

  @override
  String get fcApply => 'นำไปใช้';

  @override
  String get fcCancel => 'ยกเลิก';

  @override
  String get fcSearch => 'ค้นหา';

  @override
  String get fcAllTypes => 'ทุกประเภท';

  @override
  String get fcNoMatches => 'ไม่พบรายการที่ตรงกัน';

  @override
  String get fcPrevious => 'ก่อนหน้า';

  @override
  String get fcNext => 'ถัดไป';

  @override
  String get fcSelectUpstream => 'เลือกเส้นทางขาเข้า';

  @override
  String get fcSelectDownstream => 'เลือกเส้นทางขาออก';

  @override
  String get fcSelectConnected => 'เลือกรายการที่เชื่อมต่อ';

  @override
  String get fcEditLabel => 'แก้ไขป้ายกำกับ';

  @override
  String get fcDiagnostics => 'ตรวจผังงาน';

  @override
  String get fcNoProblems => 'ไม่พบปัญหา';

  @override
  String get fcMiniMap => 'แผนที่ภาพรวม';

  @override
  String get fcTypeStart => 'เริ่มต้น';

  @override
  String get fcTypeEnd => 'สิ้นสุด';

  @override
  String get fcTypeProcess => 'กระบวนการ';

  @override
  String get fcTypeDecision => 'การตัดสินใจ';

  @override
  String get fcTypeInput => 'ข้อมูลเข้า';

  @override
  String get fcTypeOutput => 'ข้อมูลออก';

  @override
  String get fcTypeDocument => 'เอกสาร';

  @override
  String get fcTypeDatabase => 'ฐานข้อมูล';

  @override
  String get fcTypeSubprocess => 'กระบวนการย่อย';

  @override
  String get fcTypeConnector => 'จุดเชื่อม';

  @override
  String get fcTypeManualOperation => 'การทำงานด้วยมือ';

  @override
  String get fcTypeAnnotation => 'คำอธิบายประกอบ';

  @override
  String get fcExportPng => 'ส่งออกเป็นรูปภาพ (PNG)';

  @override
  String get fcExportJson => 'ส่งออกเป็นไฟล์ผังงาน (JSON)';

  @override
  String get fcExportFailed => 'ส่งออกผังงานไม่ได้';

  @override
  String get skToolPen => 'ปากกา';

  @override
  String get skToolEraser => 'ยางลบเส้น';

  @override
  String get skToolSelect => 'เลือกและแปลงรูป';

  @override
  String get skToolPan => 'เลื่อนมุมมอง';

  @override
  String get skToolShape => 'รูปร่าง';

  @override
  String get skToolText => 'ข้อความ';

  @override
  String get skToolSticky => 'โน้ตกระดาษ';

  @override
  String get skToolFrame => 'กรอบ';

  @override
  String get skToolConnector => 'ตัวเชื่อม';

  @override
  String get skShapeRectangle => 'สี่เหลี่ยมผืนผ้า';

  @override
  String get skShapeRoundedRectangle => 'สี่เหลี่ยมมุมมน';

  @override
  String get skShapeEllipse => 'วงรี';

  @override
  String get skShapeTriangle => 'สามเหลี่ยม';

  @override
  String get skShapePolygon => 'รูปหลายเหลี่ยม';

  @override
  String get skShapeLine => 'เส้นตรง';

  @override
  String get skShapeArrow => 'ลูกศร';

  @override
  String get skShapeFreeform => 'อิสระ';

  @override
  String get skModeWhiteboard => 'โหมดไวต์บอร์ด (สลับเป็นโหมดสเก็ตช์)';

  @override
  String get skModeSketch => 'โหมดสเก็ตช์ (สลับเป็นโหมดไวต์บอร์ด)';

  @override
  String skShapeTool(String kind) {
    return 'รูปร่าง: $kind';
  }

  @override
  String get skInsertImage => 'แทรกรูปภาพ';

  @override
  String get skFrames => 'กรอบ';

  @override
  String get skFrameSelection => 'ใส่กรอบส่วนที่เลือก';

  @override
  String get skAddToFrame => 'เพิ่มลงในกรอบที่เลือก';

  @override
  String get skRemoveFromFrame => 'เอาออกจากกรอบ';

  @override
  String get skDeleteFrameWithContents => 'ลบกรอบพร้อมเนื้อหา';

  @override
  String get skFillNone => 'ไม่มีสีพื้น';

  @override
  String get skFillLight => 'สีพื้นอ่อน';

  @override
  String get skFillSolid => 'สีพื้นทึบ';

  @override
  String skFillTooltip(String fill) {
    return 'สีพื้นรูปร่าง: $fill';
  }

  @override
  String skPolygonSidesTooltip(int sides) {
    return 'จำนวนด้านของรูปหลายเหลี่ยม: $sides';
  }

  @override
  String skPolygonSidesOption(int sides) {
    return '$sides ด้าน';
  }

  @override
  String get skRoutingStraight => 'ตรง';

  @override
  String get skRoutingOrthogonal => 'ตั้งฉาก';

  @override
  String skRoutingTooltip(String name) {
    return 'การเดินเส้น: $name';
  }

  @override
  String get skHeadNone => 'ไม่มี';

  @override
  String get skHeadArrow => 'ลูกศร';

  @override
  String get skHeadTriangle => 'สามเหลี่ยม';

  @override
  String skHeadStartTooltip(String head) {
    return 'ต้นเส้น: $head';
  }

  @override
  String skHeadEndTooltip(String head) {
    return 'ปลายเส้น: $head';
  }

  @override
  String get skDashSolid => 'เส้นทึบ';

  @override
  String get skDashDashed => 'เส้นประ';

  @override
  String get skDashDotted => 'เส้นจุด';

  @override
  String skDashTooltip(String dash) {
    return 'เส้น: $dash';
  }

  @override
  String get skRemoveWaypoints => 'ลบจุดผ่าน';

  @override
  String skFontSizeTooltip(String size) {
    return 'ขนาดอักษร: $size';
  }

  @override
  String get skBold => 'ตัวหนา';

  @override
  String get skAlignStart => 'ชิดต้น';

  @override
  String get skAlignCenter => 'กึ่งกลาง';

  @override
  String get skAlignEnd => 'ชิดท้าย';

  @override
  String skAlignTooltip(String align) {
    return 'การจัดแนว: $align';
  }

  @override
  String get skStickyColor => 'สีของโน้ตกระดาษ';

  @override
  String get skBrushPen => 'ปากกา';

  @override
  String get skBrushPencil => 'ดินสอ';

  @override
  String get skBrushBasic => 'พื้นฐาน';

  @override
  String get skBrushHighlighter => 'ปากกาไฮไลต์';

  @override
  String skBrushTooltip(String type) {
    return 'แปรง: $type';
  }

  @override
  String skColorSwatch(String hex) {
    return 'สี #$hex';
  }

  @override
  String skColorSwatchSelected(String hex) {
    return 'สี #$hex (เลือกอยู่)';
  }

  @override
  String skBrushWidth(String width) {
    return 'ความกว้าง $width';
  }

  @override
  String skBrushOpacity(int percent) {
    return 'ความทึบ $percent %';
  }

  @override
  String get skUndo => 'เลิกทำ';

  @override
  String get skRedo => 'ทำซ้ำ';

  @override
  String get skDeleteSelection => 'ลบส่วนที่เลือก';

  @override
  String get skDuplicate => 'ทำสำเนา';

  @override
  String get skArrange => 'จัดเรียง';

  @override
  String get skZToFront => 'นำมาไว้หน้าสุด';

  @override
  String get skZForward => 'นำมาข้างหน้า';

  @override
  String get skZBackward => 'ส่งไปข้างหลัง';

  @override
  String get skZToBack => 'ส่งไปหลังสุด';

  @override
  String get skAlignAndDistribute => 'จัดแนวและกระจาย';

  @override
  String get skAlignLeft => 'จัดชิดซ้าย';

  @override
  String get skAlignCenterX => 'จัดกึ่งกลางแนวนอน';

  @override
  String get skAlignRight => 'จัดชิดขวา';

  @override
  String get skAlignTop => 'จัดชิดบน';

  @override
  String get skAlignMiddle => 'จัดกึ่งกลางแนวตั้ง';

  @override
  String get skAlignBottom => 'จัดชิดล่าง';

  @override
  String get skDistributeH => 'กระจายแนวนอน';

  @override
  String get skDistributeV => 'กระจายแนวตั้ง';

  @override
  String get skFitToContent => 'พอดีกับเนื้อหา';

  @override
  String get skZoom100 => 'ซูมที่ 100 %';

  @override
  String get skLayers => 'เลเยอร์';

  @override
  String get skAddLayer => 'เพิ่มเลเยอร์';

  @override
  String skLayerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count องค์ประกอบ',
      zero: 'ไม่มีองค์ประกอบ',
    );
    return '$_temp0';
  }

  @override
  String get skHideLayer => 'ซ่อน';

  @override
  String get skShowLayer => 'แสดง';

  @override
  String get skLockLayer => 'ล็อก';

  @override
  String get skUnlockLayer => 'ปลดล็อก';

  @override
  String get skUntitled => 'สเก็ตช์ไม่มีชื่อ';

  @override
  String skLayerName(int number) {
    return 'เลเยอร์ $number';
  }

  @override
  String skFrameTitle(int number) {
    return 'กรอบ $number';
  }

  @override
  String get skLossyTitle => 'แสดงรูปภาพบางรูปไม่ได้';

  @override
  String skLossyMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ไม่พบรูปภาพ $count รูป',
    );
    return '$_temp0';
  }

  @override
  String skLossyDamaged(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'รูปภาพเสียหาย $count รูป',
    );
    return '$_temp0';
  }

  @override
  String skLossyBoth(String first, String second) {
    return '$first และ$second';
  }

  @override
  String skLossyMessage(String parts) {
    return '$parts ระบบจะบันทึกไว้ตามเดิม (การอ้างอิงและข้อมูลที่เสียหายจะไม่ถูกเปลี่ยน) จึงไม่มีอะไรสูญหาย แต่ยังคงแสดงเป็นกรอบแทนอยู่';
  }

  @override
  String get skLossyConfirm => 'บันทึกต่อไป';

  @override
  String get skActiveLayerMissing => 'ไม่มีเลเยอร์ที่ใช้งานอยู่แล้ว';

  @override
  String skLayerLocked(String layer) {
    return 'เลเยอร์ \"$layer\" ถูกล็อก ปลดล็อกหรือเลือกเลเยอร์อื่นเพื่อวาด';
  }

  @override
  String skLayerHidden(String layer) {
    return 'เลเยอร์ \"$layer\" ถูกซ่อนอยู่ แสดงเลเยอร์นี้หรือเลือกเลเยอร์อื่นเพื่อวาด';
  }

  @override
  String get skSelectOneFrame =>
      'เลือกกรอบหนึ่งกรอบพร้อมองค์ประกอบที่จะเพิ่มลงไป';

  @override
  String get skElementLocked => 'องค์ประกอบนี้ถูกล็อก';

  @override
  String get skImageMissing =>
      'ไม่พบรูปภาพหนึ่งรูป ระบบเก็บกรอบแทนไว้และไม่ได้ลบอะไร';

  @override
  String get skImageDamaged =>
      'รูปภาพหนึ่งรูปเสียหาย ระบบเก็บกรอบแทนไว้และไม่ได้ลบอะไร';

  @override
  String skConnectorEnds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'ปลายตัวเชื่อม $count จุดติดอยู่กับวัตถุที่ไม่มีอยู่หรือรับตัวเชื่อมไม่ได้ ระบบวาดไว้ที่ตำแหน่งสุดท้ายที่ทราบและเก็บไว้',
    );
    return '$_temp0';
  }

  @override
  String skConnectorValues(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'ค่ารูปแบบของตัวเชื่อม $count ค่าไม่รองรับในเวอร์ชันนี้ ระบบแสดงค่าเริ่มต้นและเก็บค่าเดิมไว้เมื่อบันทึก',
    );
    return '$_temp0';
  }

  @override
  String get skRejNotFound => 'ไม่มีรายการนี้แล้ว';

  @override
  String get skRejAlreadyExists => 'มีรายการที่ใช้รหัสนี้อยู่แล้ว';

  @override
  String get skRejInsideGroup =>
      'องค์ประกอบนี้อยู่ในกลุ่ม โปรดยกเลิกการจัดกลุ่มก่อน';

  @override
  String get skRejNotTopLevel =>
      'ใช้ได้เฉพาะองค์ประกอบที่ไม่ได้อยู่ในกลุ่มเท่านั้น';

  @override
  String get skRejConnectorsTopLevel => 'ใส่ตัวเชื่อมไว้ในกลุ่มไม่ได้';

  @override
  String get skRejCannotAttach =>
      'ตัวเชื่อมติดได้เฉพาะกับรูปร่าง ข้อความ โน้ตกระดาษ และรูปภาพ';

  @override
  String get skRejInvalidAnchor => 'ใช้จุดนี้ติดตัวเชื่อมไม่ได้';

  @override
  String get skRejNoGeometry => 'องค์ประกอบนี้ไม่มีเส้นขอบให้ใช้งาน';

  @override
  String get skRejNotALine => 'ใช้ได้เฉพาะเส้นตรงและลูกศรเท่านั้น';

  @override
  String get skRejEndpointsCoincide => 'ปลายทั้งสองข้างอยู่จุดเดียวกันไม่ได้';

  @override
  String get skRejNotFinite => 'ตำแหน่งนี้อยู่นอกพื้นที่วาด';

  @override
  String get skRejWouldFlip => 'ย่อรูปร่างให้เล็กกว่าศูนย์ไม่ได้';

  @override
  String get skRejRotatedNonUniform =>
      'องค์ประกอบที่หมุนแล้วปรับขนาดได้เฉพาะแบบคงสัดส่วน';

  @override
  String get skRejFrameNotRotatable => 'หมุนกรอบไม่ได้';

  @override
  String get skRejNotAFrame => 'โปรดเลือกกรอบสำหรับการทำงานนี้';

  @override
  String get skRejFrameInFrame => 'ใส่กรอบไว้ในกรอบอื่นไม่ได้';

  @override
  String get skRejAlreadyInFrame => 'องค์ประกอบนี้อยู่ในกรอบแล้ว';

  @override
  String get skRejNotInFrame => 'องค์ประกอบนี้ไม่ได้อยู่ในกรอบ';

  @override
  String get skRejFrameNeedsSize => 'ลากเพื่อกำหนดขนาดของกรอบ';

  @override
  String get skRejNothingSelected => 'โปรดเลือกบางอย่างก่อน';

  @override
  String get skRejNoExtent => 'ส่วนที่เลือกไม่มีขนาด';

  @override
  String get skRejGroupNeedsTwo => 'เลือกอย่างน้อยสององค์ประกอบเพื่อจัดกลุ่ม';

  @override
  String get skRejDifferentLayers => 'องค์ประกอบที่เลือกอยู่คนละเลเยอร์';

  @override
  String get skRejNotAGroup => 'นี่ไม่ใช่กลุ่ม';

  @override
  String get skRejNothingToDuplicate => 'ไม่มีอะไรให้ทำสำเนา';

  @override
  String get skRejAlignNeedsTwo => 'เลือกอย่างน้อยสององค์ประกอบเพื่อจัดแนว';

  @override
  String get skRejDistributeNeedsThree =>
      'เลือกอย่างน้อยสามองค์ประกอบเพื่อกระจาย';

  @override
  String get skRejLastLayer => 'ลบเลเยอร์สุดท้ายไม่ได้';

  @override
  String get skRejInvalid => 'ทำการเปลี่ยนแปลงนี้ไม่ได้';

  @override
  String skImportTooLarge(String size, String limit) {
    return 'รูปภาพมีขนาด $size MB เกินขีดจำกัด $limit MB';
  }

  @override
  String get skImportType => 'ไฟล์นี้ไม่ใช่รูปภาพ PNG, JPEG, WebP หรือ GIF';

  @override
  String get skImportHeader => 'อ่านรูปภาพไม่ได้ ไฟล์อาจเสียหาย';

  @override
  String skImportPixels(String width, String height, String limit) {
    return 'รูปภาพมีขนาด $width x $height พิกเซล เกินขีดจำกัด $limit พิกเซลต่อด้าน';
  }

  @override
  String get skPlaceholderMissing => 'ไม่พบรูปภาพ';

  @override
  String get skPlaceholderDamaged => 'รูปภาพเสียหาย';

  @override
  String get skPlaceholderUnreadable => 'อ่านรูปภาพไม่ได้';

  @override
  String skImageNotExported(String id) {
    return 'วาดรูปภาพไม่ได้ ($id) จึงวาดกรอบแทนให้';
  }

  @override
  String get skCanvasLabel => 'พื้นที่สเก็ตช์';

  @override
  String get skTextEditorLabel => 'ข้อความ';

  @override
  String get skThisDeviceOnly => 'เฉพาะอุปกรณ์เครื่องนี้';

  @override
  String get skNeedsUpdate =>
      'สเก็ตช์นี้ถูกบันทึกโดย LifeFlow เวอร์ชันใหม่กว่า โปรดอัปเดต LifeFlow เพื่อเปิด ระบบเก็บไว้ตามเดิม';

  @override
  String get skFileMissing =>
      'ไม่พบไฟล์ของสเก็ตช์นี้บนอุปกรณ์เครื่องนี้ หรืออ่านไม่ได้';

  @override
  String get skReasonAutosave => 'บันทึกอัตโนมัติ';

  @override
  String get skNotSavedBanner => 'ยังไม่ได้บันทึก: รูปภาพบางส่วนหายไป';

  @override
  String get skExportPng => 'ส่งออกเป็น PNG';

  @override
  String get skExportSkch => 'ส่งออกเป็นไฟล์ Sketch';

  @override
  String get skExportSizeTitle => 'เลือกขนาด';

  @override
  String skExportSize(String scale, int width, int height) {
    return '$scale× · $width × $height px';
  }

  @override
  String skExportTooBig(int limit, int side) {
    return 'ใหญ่เกินไป: เกิน $side px ต่อด้าน หรือพิกเซลเกิน $limit MB';
  }

  @override
  String get skExportEmpty => 'ไม่มีอะไรให้ส่งออก: ภาพร่างว่างเปล่า';

  @override
  String get skExportFailed => 'ไม่สามารถส่งออกได้';

  @override
  String get skExportBigTitle => 'ไฟล์ขนาดใหญ่';

  @override
  String skExportBigBody(int mb) {
    return 'ไฟล์นี้จะมีขนาดประมาณ $mb MB สร้างในหน่วยความจำและอาจใช้เวลาสักครู่ ดำเนินการต่อหรือไม่';
  }

  @override
  String get skExportContinue => 'ส่งออก';

  @override
  String skExportFileTooBig(int limit, int mb) {
    return 'ใหญ่เกินไปที่จะส่งออก: ประมาณ $mb MB; สูงสุด $limit MB';
  }

  @override
  String get dataPreparingExport => 'กำลังเตรียมการส่งออก…';

  @override
  String get dataReadingFile => 'กำลังอ่านไฟล์…';

  @override
  String get dataRestoring => 'กำลังกู้คืน…';

  @override
  String get dataExportBigTitle => 'การส่งออกขนาดใหญ่';

  @override
  String dataExportBigBody(int mb) {
    return 'การส่งออกนี้มีขนาดประมาณ $mb MB จะเขียนลงอุปกรณ์นี้ก่อน แล้วคัดลอกไปยังที่ที่คุณเลือก ดำเนินการต่อหรือไม่';
  }

  @override
  String dataExportOverLimit(int limit, int mb) {
    return 'การส่งออกนี้มีขนาดประมาณ $mb MB เกิน $limit MB ที่การกู้คืนรับได้ คุณบันทึกได้ แต่เวอร์ชันนี้กู้คืนไม่ได้ ดำเนินการต่อหรือไม่';
  }

  @override
  String get syReviewSketch =>
      'ทั้งสองอุปกรณ์แก้ไขภาพวาดนี้ แสดงฉบับที่ใหม่กว่า อีกฉบับเก็บไว้ในประวัติของภาพร่างเป็นสำเนาที่ขัดแย้ง';

  @override
  String get syFilesNoRoomTitle => 'เซิร์ฟเวอร์ไม่มีที่ว่างสำหรับภาพวาด';

  @override
  String get syFilesNoRoomBody =>
      'พื้นที่จัดเก็บของเซิร์ฟเวอร์เต็มแล้ว ภาพร่างจะอยู่ในอุปกรณ์นี้และรอไว้ ส่วนอื่นทั้งหมดยังซิงค์ ภาพร่างที่ลบถาวรจะออกจากเซิร์ฟเวอร์หลัง 30 วัน หรือแผนที่ใหญ่กว่าจะให้พื้นที่มากขึ้น';

  @override
  String get syFilesUnreachableTitle => 'ภาพวาดรอการส่ง';

  @override
  String get syFilesUnreachableBody =>
      'เชื่อมต่อที่เก็บไฟล์ของเซิร์ฟเวอร์ไม่ได้ ภาพร่างจะอยู่ในอุปกรณ์นี้และส่งในการซิงค์ครั้งถัดไป ส่วนอื่นทั้งหมดซิงค์แล้ว';

  @override
  String get syFilesFailedTitle => 'เซิร์ฟเวอร์ไม่รับภาพวาด';

  @override
  String get syFilesFailedBody =>
      'เซิร์ฟเวอร์อาจยังไม่ได้ตั้งค่าสำหรับไฟล์ ภาพร่างจะอยู่ในอุปกรณ์นี้และรอไว้ ส่วนอื่นทั้งหมดยังซิงค์';

  @override
  String syFilesRoom(String used) {
    return 'ภาพวาดบนเซิร์ฟเวอร์: $used';
  }

  @override
  String get syFilesRoomHint => 'แผนฟรีเก็บไฟล์ได้รวม 1 GB';

  @override
  String get syFilesRoomNearlyFull =>
      'ใกล้เต็มแล้ว: แผนฟรีเก็บไฟล์ได้รวม 1 GB ลบภาพร่างที่ไม่ต้องการแล้วเพื่อเพิ่มที่ว่าง';

  @override
  String get navGoals => 'เป้าหมาย';

  @override
  String get navSettings => 'การตั้งค่า';

  @override
  String get navProfiles => 'โปรไฟล์';

  @override
  String get habitsAdd => 'เพิ่มกิจวัตร';

  @override
  String get habitsNew => 'กิจวัตรใหม่';

  @override
  String get habitsLoadError => 'โหลดกิจวัตรไม่ได้';

  @override
  String get habitsLoading => 'กำลังโหลดกิจวัตร';

  @override
  String get habitsEmpty =>
      'ยังไม่มีกิจวัตร เพิ่มด้วย + หรือเปิดเมนูของงานแล้วเลือก \"กิจวัตรและเป้าหมาย…\"';

  @override
  String get habitsNoRepeat => 'ไม่ทำซ้ำ';

  @override
  String habitsAddMeasurement(Object title) {
    return 'เพิ่มค่าที่วัดสำหรับ $title';
  }

  @override
  String get resultsTitle => 'งานที่วัดค่าและติ๊กเอง';

  @override
  String get resultsHint =>
      'สิ่งที่เก็บไว้ในแต่ละช่วง ช่วงที่จบหลังการเปลี่ยนแปลงจะเป็นไปตามนั้น ส่วนที่เก็บไว้แล้วจะคงเดิม';

  @override
  String get resultsTarget => 'ตัดสินตามเป้าหมาย';

  @override
  String get resultsTargetHint => 'สำเร็จ ไม่สำเร็จ หรือไม่มีข้อมูล';

  @override
  String get resultsTick => 'นับการติ๊ก';

  @override
  String get resultsTickHint => 'ติ๊กแล้วถือว่าทำแล้ว ไม่เช่นนั้นถือว่าพลาด';

  @override
  String get resultsCouldNotLoad => 'โหลดการตั้งค่านี้ไม่ได้';

  @override
  String get calNewAllDayEvent => 'กิจกรรมทั้งวันใหม่';

  @override
  String get apDragHandles => 'ที่จับลาก';

  @override
  String get apDragHandlesHint =>
      'ในภาพรวม หากไม่แสดง ให้กดค้างที่แถวเพื่อย้าย';

  @override
  String get apAuto => 'อัตโนมัติ';

  @override
  String get apAlways => 'เสมอ';

  @override
  String get apNever => 'ไม่เลย';

  @override
  String get apFont => 'ฟอนต์';

  @override
  String get apFontSystem => 'ตามระบบ';

  @override
  String get apTextSize => 'ขนาดตัวอักษร';

  @override
  String apTextSizeValue(int percent) {
    return '$percent%';
  }

  @override
  String get apTextSizeHint => 'เพิ่มจากขนาดตัวอักษรของอุปกรณ์คุณ';

  @override
  String get tpTitle => 'งาน';

  @override
  String get tpGone => 'ไม่มีงานนี้อีกแล้ว';

  @override
  String get tpFocus => 'โฟกัส';

  @override
  String get tpTrash => 'ย้ายไปถังขยะ';

  @override
  String get tpRename => 'เปลี่ยนชื่อ';

  @override
  String tpUnder(Object title) {
    return 'งานย่อยของ $title';
  }

  @override
  String get tpList => 'ลิสต์';

  @override
  String get tpColour => 'สี';

  @override
  String get tpNotes => 'บันทึก';

  @override
  String get tpNotesHint => 'เพิ่มบันทึก';

  @override
  String get tpSaveNotes => 'บันทึกโน้ต';

  @override
  String get tpPlan => 'แผน';

  @override
  String get tpSchedule => 'กำหนดการและการเตือน';

  @override
  String get tpNotScheduled => 'ยังไม่กำหนดเวลา';

  @override
  String get tpNotTracked => 'ไม่ได้ติดตาม';

  @override
  String get tpSubtasks => 'งานย่อย';

  @override
  String get sySync => 'ซิงค์';

  @override
  String get sySyncOff => 'ปิด · ข้อมูลของคุณอยู่บนอุปกรณ์นี้เท่านั้น';

  @override
  String get syUpToDate => 'ซิงค์แล้ว';

  @override
  String syUpToDateAt(Object time) {
    return 'ซิงค์เมื่อ $time';
  }

  @override
  String get syNotSyncedYet => 'ยังไม่ได้ซิงค์';

  @override
  String get sySyncing => 'กำลังซิงค์…';

  @override
  String syWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count การเปลี่ยนแปลงที่รอส่ง',
    );
    return '$_temp0';
  }

  @override
  String get syOffline => 'เชื่อมต่อเซิร์ฟเวอร์ไม่ได้ · จะลองใหม่';

  @override
  String get sySignedOut => 'ออกจากระบบแล้ว · เข้าสู่ระบบเพื่อซิงค์';

  @override
  String get syUpdateNeeded => 'อัปเดต LifeFlow เพื่อซิงค์ต่อ';

  @override
  String get syKeyChanged =>
      'มีการตั้งค่าใหม่บนอุปกรณ์อื่น · ปิดแล้วเปิดซิงค์ใหม่';

  @override
  String get syWorkspaceGone => 'สำเนาที่ซิงค์ถูกลบแล้ว';

  @override
  String get syNotYours => 'บัญชีนี้ซิงค์โปรไฟล์นี้ไม่ได้';

  @override
  String get syFailed => 'ซิงค์ไม่สำเร็จ · จะลองใหม่';

  @override
  String syReviewsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count การเปลี่ยนแปลงที่ต้องตรวจสอบ',
    );
    return '$_temp0';
  }

  @override
  String syStatusAndReviews(Object status, Object reviews) {
    return '$status · $reviews';
  }

  @override
  String get sySyncThisProfile => 'ซิงค์โปรไฟล์นี้';

  @override
  String get sySyncThisProfileHint =>
      'ทำให้โปรไฟล์นี้เหมือนกันบนอุปกรณ์ของคุณที่เข้าสู่ระบบด้วยบัญชีนี้ เข้ารหัสแบบต้นทางถึงปลายทาง เซิร์ฟเวอร์อ่านข้อมูลของคุณไม่ได้';

  @override
  String get syNotAvailable => 'LifeFlow รุ่นนี้ไม่มีการซิงค์';

  @override
  String get sySignInFirst => 'เข้าสู่ระบบบัญชีเพื่อซิงค์โปรไฟล์นี้';

  @override
  String get syLockedProfile =>
      'ออกจากระบบแล้ว เข้าสู่ระบบอีกครั้งเพื่อซิงค์โปรไฟล์นี้';

  @override
  String get syOpenProfiles => 'เปิดโปรไฟล์';

  @override
  String get sySyncNow => 'ซิงค์ตอนนี้';

  @override
  String get syWhenToSync => 'เวลาซิงค์';

  @override
  String get syAutomatic => 'อัตโนมัติ';

  @override
  String get syAutomaticHint =>
      'เมื่อเปิดแอป หลังมีการเปลี่ยนแปลงไม่กี่วินาที และทุกไม่กี่นาทีขณะเปิดแอป';

  @override
  String get syOnlySyncNow => 'เฉพาะเมื่อฉันแตะ “ซิงค์ตอนนี้”';

  @override
  String get syOnlySyncNowHint => 'จะไม่ส่งหรือรับข้อมูลจนกว่าคุณจะแตะ';

  @override
  String get syUndoJoin => 'เลิกเข้าร่วม';

  @override
  String get syUndoJoinHint =>
      'คืนอุปกรณ์นี้เป็นเหมือนก่อนเข้าร่วม สิ่งที่ส่งไปแล้วจะยังอยู่บนอุปกรณ์อื่นของคุณ';

  @override
  String get syUndoJoinTitle => 'เลิกเข้าร่วมไหม';

  @override
  String get syUndoJoinBody =>
      'อุปกรณ์นี้จะกลับไปใช้ข้อมูลก่อนเข้าร่วม และปิดการซิงค์ สิ่งที่ส่งไปแล้วจะยังอยู่บนอุปกรณ์อื่นของคุณ';

  @override
  String get syUndo => 'เลิกทำ';

  @override
  String get syUndone => 'อุปกรณ์นี้กลับเป็นเหมือนก่อนเข้าร่วมแล้ว';

  @override
  String get syTurnOffTitle => 'ปิดการซิงค์ไหม';

  @override
  String get syTurnOffBody =>
      'อุปกรณ์นี้จะหยุดซิงค์โปรไฟล์นี้ ข้อมูลยังอยู่ที่นี่ และอุปกรณ์อื่นของคุณยังเก็บสำเนาไว้';

  @override
  String get syTurnOff => 'ปิด';

  @override
  String get syTurnedOff => 'ปิดการซิงค์แล้ว ข้อมูลของคุณอยู่บนอุปกรณ์นี้';

  @override
  String get syDeleteServer => 'ลบข้อมูลของฉันออกจากเซิร์ฟเวอร์';

  @override
  String get syDeleteServerHint => 'ลบสำเนาที่ซิงค์ ข้อมูลบนอุปกรณ์นี้ยังอยู่';

  @override
  String get syDeleteServerTitle => 'ลบข้อมูลของคุณออกจากเซิร์ฟเวอร์ไหม';

  @override
  String get syDeleteServerBody =>
      'สำเนาที่เข้ารหัสบนเซิร์ฟเวอร์จะถูกลบและปิดการซิงค์ อุปกรณ์นี้ยังเก็บข้อมูลไว้ อุปกรณ์อื่นของคุณก็ยังเก็บข้อมูลไว้ แต่ซิงค์ไม่ได้อีก';

  @override
  String get syDelete => 'ลบ';

  @override
  String get syDeleted => 'ลบข้อมูลของคุณออกจากเซิร์ฟเวอร์แล้ว';

  @override
  String get syUpdateTitle => 'อัปเดต LifeFlow';

  @override
  String get syUpdateBody =>
      'อุปกรณ์อื่นใช้ LifeFlow ที่ใหม่กว่า อุปกรณ์นี้ยังส่งการเปลี่ยนแปลงได้ แต่จะรับการเปลี่ยนแปลงที่ใหม่กว่าไม่ได้จนกว่าคุณจะอัปเดต';

  @override
  String get syKeyChangedTitle => 'มีการตั้งค่าซิงค์ใหม่';

  @override
  String get syKeyChangedBody =>
      'อุปกรณ์อื่นตั้งค่าซิงค์ใหม่ด้วยกุญแจใหม่ ให้ปิดการซิงค์ที่นี่ แล้วเปิดใหม่ด้วยกุญแจกู้คืนหรือวลีรหัสผ่านใหม่';

  @override
  String get syWorkspaceGoneTitle => 'สำเนาที่ซิงค์ถูกลบแล้ว';

  @override
  String get syWorkspaceGoneBody =>
      'สำเนาที่ซิงค์ของโปรไฟล์นี้ถูกลบออกจากเซิร์ฟเวอร์ ให้ปิดการซิงค์ที่นี่ การเปิดใหม่จะเริ่มสำเนาที่ซิงค์ชุดใหม่';

  @override
  String get syReviewsTitle => 'การเปลี่ยนแปลงที่ต้องตรวจสอบ';

  @override
  String get syNoReviews => 'ไม่มีสิ่งที่ต้องตรวจสอบ';

  @override
  String get syReviewChanged =>
      'เปลี่ยนแปลงบนสองอุปกรณ์ เก็บการเปลี่ยนแปลงที่ใหม่กว่าไว้';

  @override
  String get syReviewDeleted =>
      'ลบบนอุปกรณ์หนึ่งและแก้ไขบนอีกอุปกรณ์ อยู่ในถังขยะพร้อมการแก้ไข กู้คืนจากถังขยะเพื่อนำกลับมา';

  @override
  String get syReviewUnreadable =>
      'การเปลี่ยนแปลงที่ LifeFlow รุ่นนี้อ่านไม่ได้';

  @override
  String get syKeptValue => 'ที่เก็บไว้';

  @override
  String get syOtherValue => 'การเปลี่ยนแปลงอีกอัน';

  @override
  String get syEmptyValue => '(ว่าง)';

  @override
  String get syKeepThis => 'เก็บอันนี้';

  @override
  String get syTakeOther => 'ใช้อีกอัน';

  @override
  String get syDismiss => 'ตกลง';

  @override
  String syRecordKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'task': 'งาน',
        'event': 'กิจกรรม',
        'taskList': 'ลิสต์',
        'calendar': 'ปฏิทิน',
        'schedule': 'กำหนดการ',
        'reminder': 'การเตือน',
        'exception': 'การเปลี่ยนแปลงครั้งเดียว',
        'goal': 'เป้าหมาย',
        'milestone': 'หมุดหมาย',
        'goalLink': 'ลิงก์เป้าหมาย',
        'focusSession': 'รอบโฟกัส',
        'periodResult': 'ผลกิจวัตร',
        'workspaceSettings': 'การตั้งค่า',
        'document': 'เอกสาร',
        'documentRevision': 'เวอร์ชันเอกสาร',
        'documentLink': 'ลิงก์เอกสาร',
        'aiSession': 'เซสชันผู้ช่วย',
        'aiMessage': 'ข้อความผู้ช่วย',
        'aiProposal': 'ข้อเสนอของผู้ช่วย',
        'sketch': 'ภาพร่าง',
        'other': 'รายการ',
      },
    );
    return '$_temp0';
  }

  @override
  String syRecordOf(Object kind, Object title) {
    return '$kind: $title';
  }

  @override
  String get syTurnOnTitle => 'เปิดการซิงค์';

  @override
  String get syChecking => 'กำลังตรวจสอบบัญชีของคุณ…';

  @override
  String get syTryAgain => 'ลองอีกครั้ง';

  @override
  String get syProtectTitle => 'คุณต้องการปกป้องข้อมูลอย่างไร';

  @override
  String get syProtectBody =>
      'ข้อมูลของคุณจะถูกเข้ารหัสบนอุปกรณ์นี้ก่อนส่ง หากต้องการเปิดบนอุปกรณ์อื่น คุณต้องมีอย่างใดอย่างหนึ่งต่อไปนี้ หากทำหาย จะเปิดสำเนาที่ซิงค์ไม่ได้ แม้แต่เราก็เปิดไม่ได้';

  @override
  String get syUseRecoveryKey => 'กุญแจกู้คืน (แนะนำ)';

  @override
  String get syUseRecoveryKeyHint => '24 คำ สร้างให้คุณ จดไว้หรือบันทึกเก็บไว้';

  @override
  String get syUsePassphrase => 'วลีรหัสผ่าน';

  @override
  String get syUsePassphraseHint =>
      'วลียาวที่คุณเลือกเอง อย่างน้อย 12 ตัวอักษร';

  @override
  String get syYourRecoveryKey => 'กุญแจกู้คืนของคุณ';

  @override
  String get syRecoveryKeyBody =>
      'จด 24 คำนี้ตามลำดับ หรือบันทึกลงไฟล์ แล้วเก็บไว้ในที่ปลอดภัย คุณต้องใช้เมื่อซิงค์อุปกรณ์อื่น';

  @override
  String get syRecoveryKeyQr => 'คิวอาร์โค้ดของกุญแจกู้คืน';

  @override
  String get sySaveToFile => 'บันทึกลงไฟล์';

  @override
  String get sySaved => 'บันทึกแล้ว';

  @override
  String get syRecoveryKeyFileHeader =>
      'กุญแจกู้คืน LifeFlow เก็บไว้ให้ปลอดภัย ผู้ที่มีกุญแจนี้และบัญชีของคุณจะอ่านข้อมูลที่ซิงค์ของคุณได้';

  @override
  String get syNext => 'ถัดไป';

  @override
  String get syBack => 'กลับ';

  @override
  String get syConfirmKeyTitle => 'ยืนยันกุญแจกู้คืนของคุณ';

  @override
  String syConfirmKeyBody(int first, int second) {
    return 'พิมพ์คำที่ $first และ $second ของกุญแจกู้คืน';
  }

  @override
  String syWordN(int n) {
    return 'คำที่ $n';
  }

  @override
  String get syTurnOn => 'เปิดการซิงค์';

  @override
  String get syChoosePassphrase => 'เลือกวลีรหัสผ่าน';

  @override
  String get syPassphrase => 'วลีรหัสผ่าน';

  @override
  String get syRepeatPassphrase => 'พิมพ์วลีรหัสผ่านซ้ำ';

  @override
  String get syPassphraseHint =>
      'อย่างน้อย 12 ตัวอักษร คำที่ไม่เกี่ยวข้องกันสองสามคำจำง่ายแต่เดายาก';

  @override
  String get syPassphrasesDiffer => 'วลีรหัสผ่านทั้งสองไม่ตรงกัน';

  @override
  String get syJoinTitle => 'เข้าร่วมข้อมูลที่ซิงค์ของคุณ';

  @override
  String get syJoinBody => 'บัญชีนี้ซิงค์จากอุปกรณ์อื่นอยู่แล้ว ปลดล็อกข้อมูล:';

  @override
  String get syRecoveryKey => 'กุญแจกู้คืน';

  @override
  String get syRecoveryKeyHint => '24 คำ คั่นด้วยช่องว่าง';

  @override
  String get syJoinWhat => 'แล้วข้อมูลที่มีอยู่บนอุปกรณ์นี้ล่ะ';

  @override
  String get syJoinMerge => 'เพิ่มเข้าไปในข้อมูลที่ซิงค์ (แนะนำ)';

  @override
  String get syJoinMergeHint =>
      'เก็บไว้ทั้งสองส่วน: ข้อมูลของอุปกรณ์นี้และของบัญชี';

  @override
  String get syJoinReplace => 'ใช้เฉพาะข้อมูลที่ซิงค์';

  @override
  String get syJoinReplaceHint =>
      'ข้อมูลของอุปกรณ์นี้จะถูกบันทึกลงไฟล์ก่อน แล้วจึงถูกแทนที่ คุณเลิกทำได้';

  @override
  String get syJoin => 'เข้าร่วม';

  @override
  String get syTurnedOn => 'เปิดการซิงค์แล้ว';

  @override
  String get syJoined => 'อุปกรณ์นี้ซิงค์กับบัญชีของคุณแล้ว';

  @override
  String get syExportSaved => 'บันทึกข้อมูลเดิมของอุปกรณ์นี้ลงไฟล์แล้ว';

  @override
  String get syExportNotSaved =>
      'ไม่ได้บันทึกข้อมูลเดิมของอุปกรณ์นี้ลงไฟล์ คุณยังเลิกเข้าร่วมได้';

  @override
  String syProblem(String problem) {
    String _temp0 = intl.Intl.selectLogic(
      problem,
      {
        'offline':
            'เชื่อมต่อเซิร์ฟเวอร์ไม่ได้ ตรวจสอบการเชื่อมต่อแล้วลองอีกครั้ง',
        'signedOut': 'คุณออกจากระบบแล้ว เข้าสู่ระบบอีกครั้งในโปรไฟล์',
        'notYours': 'บัญชีนี้ซิงค์โปรไฟล์นี้ไม่ได้',
        'recoveryKeyNotConfirmed':
            'คำเหล่านั้นไม่ตรงกัน ตรวจสอบคำในตำแหน่งที่ระบุ',
        'recoveryKeyInvalid': 'กุญแจกู้คืนไม่ถูกต้อง',
        'wrongRecoveryKey': 'กุญแจกู้คืนนี้เปิดข้อมูลของบัญชีนี้ไม่ได้',
        'wrongPassphrase': 'วลีรหัสผ่านนี้เปิดข้อมูลของบัญชีนี้ไม่ได้',
        'passphraseTooShort': 'ใช้อย่างน้อย 12 ตัวอักษร',
        'passphraseTooCommon': 'วลีรหัสผ่านนี้พบบ่อยเกินไป เลือกวลีอื่น',
        'alreadyOn': 'เปิดการซิงค์อยู่แล้ว',
        'notOn': 'ปิดการซิงค์อยู่',
        'nothingToUndo': 'ไม่มีสิ่งที่ต้องเลิกทำ',
        'reviewGone': 'ปิดไปแล้วหรือไม่มีรายการนี้แล้ว',
        'other': 'เกิดข้อผิดพลาด ลองอีกครั้ง',
      },
    );
    return '$_temp0';
  }

  @override
  String get spSpaces => 'พื้นที่';

  @override
  String get spPersonal => 'ส่วนตัว';

  @override
  String get spNewSpace => 'พื้นที่ใหม่…';

  @override
  String get spJoinSpace => 'เข้าร่วมด้วยรหัส…';

  @override
  String spChooseSpace(String name) {
    return 'พื้นที่: $name';
  }

  @override
  String get spUnnamed => 'พื้นที่ที่แชร์';

  @override
  String spRole(String role) {
    String _temp0 = intl.Intl.selectLogic(
      role,
      {
        'owner': 'เจ้าของ',
        'editor': 'ผู้แก้ไข',
        'viewer': 'ผู้ดู',
        'other': 'สมาชิก',
      },
    );
    return '$_temp0';
  }

  @override
  String spPeople(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n คน',
    );
    return '$_temp0';
  }

  @override
  String get spViewOnly => 'ดูได้อย่างเดียว';

  @override
  String get spLeftCopy =>
      'สำเนาแบบอ่านอย่างเดียว: คุณไม่ได้อยู่ในพื้นที่นี้แล้ว';

  @override
  String get spLeftExport =>
      'คุณไม่ได้อยู่ในพื้นที่นี้แล้ว ส่งออกสำเนาแล้วลบออก';

  @override
  String spBarLabel(String name, String details) {
    return '$name, $details รายละเอียดพื้นที่';
  }

  @override
  String get spSpaceName => 'ชื่อพื้นที่';

  @override
  String get spCreate => 'สร้าง';

  @override
  String get spCreated =>
      'พื้นที่พร้อมแล้ว เชิญผู้อื่นได้จากรายละเอียดของพื้นที่';

  @override
  String get spJoinTitle => 'เข้าร่วมพื้นที่';

  @override
  String get spJoinHint => 'รหัสหรือลิงก์ lifeflow://join/ ที่คุณได้รับ';

  @override
  String get spJoinNameHint => 'ชื่อที่ผู้อื่นในพื้นที่จะรู้จักคุณ';

  @override
  String get spJoinNameNeeded =>
      'พิมพ์ชื่อของคุณ ผู้อื่นในพื้นที่จะรู้จักคุณด้วยชื่อนี้';

  @override
  String get spLook => 'ดู';

  @override
  String spInvitedAs(String role) {
    return 'คุณได้รับเชิญเป็น$role';
  }

  @override
  String get spJoinApproveNote =>
      'เจ้าของจะรับคุณเข้าหลังจากที่คุณขอ ก่อนหน้านั้นคุณจะไม่เห็นอะไรในพื้นที่';

  @override
  String get spJoinAtOnceNote => 'คุณเข้าร่วมได้ทันที';

  @override
  String get spRulesTitle => 'กฎของพื้นที่';

  @override
  String spLeaveRuleText(String rule) {
    String _temp0 = intl.Intl.selectLogic(
      rule,
      {
        'disappear': 'หากคุณออกหรือถูกลบ พื้นที่จะหายไปจากอุปกรณ์ของคุณ',
        'disappearWithExport':
            'หากคุณออกหรือถูกลบ คุณส่งออกสำเนาได้ก่อน จากนั้นพื้นที่จะหายไปจากอุปกรณ์ของคุณ',
        'keepReadOnly':
            'หากคุณออกหรือถูกลบ คุณจะเก็บสำเนาแบบอ่านอย่างเดียวของสิ่งที่มีอยู่',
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
        'ownerOnly': 'เฉพาะเจ้าของที่ส่งออกพื้นที่ได้',
        'everyMember': 'สมาชิกทุกคนส่งออกพื้นที่ได้',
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
        'approve': 'เจ้าของอนุมัติผู้ที่เข้าร่วม',
        'joinAtOnce': 'ผู้คนเข้าร่วมได้ทันทีด้วยรหัส',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String get spCannotEnforce =>
      'LifeFlow รักษากฎเหล่านี้ แต่ทุกคนในพื้นที่อ่านทุกอย่างได้ขณะอยู่ในพื้นที่ และอาจแคปหน้าจอหรือคัดลอกด้วยมือได้';

  @override
  String get spJoin => 'เข้าร่วม';

  @override
  String get spAskedToJoin => 'คุณขอเข้าร่วมแล้ว รอเจ้าของรับเข้า';

  @override
  String get spJoined => 'คุณอยู่ในพื้นที่แล้ว';

  @override
  String spProblem(String problem) {
    String _temp0 = intl.Intl.selectLogic(
      problem,
      {
        'notSignedIn': 'เข้าสู่ระบบบัญชีก่อน (โปรไฟล์)',
        'syncOff':
            'เปิดการซิงค์ก่อน (การตั้งค่า → ซิงค์) เพราะใช้เก็บกุญแจของพื้นที่ของคุณ',
        'offline':
            'เชื่อมต่อเซิร์ฟเวอร์ไม่ได้ ตรวจสอบการเชื่อมต่อแล้วลองอีกครั้ง',
        'notAllowed': 'บทบาทของคุณในพื้นที่นี้ไม่อนุญาต',
        'noSuchInvitation':
            'รหัสนี้ใช้ไม่ได้ เพราะถูกใช้แล้ว ถูกยกเลิก หรือหมดอายุ',
        'alreadyMember': 'คุณอยู่ในพื้นที่นี้แล้ว',
        'spaceFull': 'พื้นที่นี้มีสมาชิกครบ 10 คนแล้ว',
        'tooManySpaces': 'คุณอยู่ใน 10 พื้นที่แล้ว',
        'ownerMustHandOver': 'ให้ผู้อื่นเป็นเจ้าของก่อนออก',
        'changedSinceShown': 'มีบางอย่างเปลี่ยนไปตั้งแต่คุณดู ดูอีกครั้ง',
        'cannotMove': 'ย้ายสิ่งนี้ไม่ได้',
        'exportNotAllowed': 'กฎการส่งออกของพื้นที่ไม่อนุญาตให้คุณส่งออก',
        'other': 'เกิดข้อผิดพลาด ลองอีกครั้ง',
      },
    );
    return '$_temp0';
  }

  @override
  String get spDetails => 'รายละเอียดพื้นที่';

  @override
  String get spRename => 'เปลี่ยนชื่อพื้นที่';

  @override
  String get spYourName => 'ชื่อของคุณในพื้นที่นี้';

  @override
  String get spYourNameHint => 'แสดงให้สมาชิกคนอื่นเห็น';

  @override
  String get spMembers => 'สมาชิก';

  @override
  String get spWaiting => 'ขอเข้าร่วม';

  @override
  String get spApprove => 'รับเข้า';

  @override
  String get spTurnDown => 'ปฏิเสธ';

  @override
  String get spRemove => 'ลบออกจากพื้นที่';

  @override
  String spRemoveConfirm(String name) {
    return 'ลบ $name ไหม เขาจะเปิดพื้นที่ไม่ได้อีก ส่วนสิ่งที่เหลือบนอุปกรณ์ของเขาเป็นไปตามกฎการออกของพื้นที่';
  }

  @override
  String spMakeRole(String role) {
    return 'ตั้งเป็น$role';
  }

  @override
  String get spHandOver => 'ตั้งเป็นเจ้าของ';

  @override
  String spHandOverConfirm(String name) {
    return 'ตั้ง $name เป็นเจ้าของไหม คุณจะเป็นผู้แก้ไข';
  }

  @override
  String spYou(String name) {
    return '$name (คุณ)';
  }

  @override
  String get spSomeone => 'สมาชิก';

  @override
  String spMemberActions(String name) {
    return 'การดำเนินการสำหรับ $name';
  }

  @override
  String get spInvite => 'เชิญผู้อื่น';

  @override
  String get spInviteRole => 'ในฐานะ';

  @override
  String get spInviteKind => 'วิธีเข้าร่วม';

  @override
  String get spInviteApprove => 'ฉันอนุมัติผู้ที่เข้าร่วม';

  @override
  String get spInviteAtOnce => 'เข้าร่วมทันที';

  @override
  String get spInviteAtOnceWarning =>
      'ใครก็ตามที่ได้รหัสนี้ก่อนถูกใช้จะเข้าร่วมได้ ส่งให้เฉพาะคนที่ต้องการเท่านั้น';

  @override
  String get spInviteMake => 'สร้างคำเชิญ';

  @override
  String get spInviteReady => 'ส่งสิ่งนี้ให้บุคคลนั้นผ่านแอปแชตใดก็ได้';

  @override
  String get spInviteCode => 'รหัส';

  @override
  String get spInviteLink => 'ลิงก์';

  @override
  String get spCopy => 'คัดลอก';

  @override
  String get spCopied => 'คัดลอกแล้ว';

  @override
  String get spInviteQr => 'คิวอาร์โค้ดของคำเชิญ';

  @override
  String get spInviteOnce => 'สำหรับหนึ่งคน ใช้ได้ 7 วัน';

  @override
  String get spOpenInvitations => 'คำเชิญที่ยังเปิดอยู่';

  @override
  String spInvitationLine(String role, String kind, String date) {
    return '$role · $kind · ถึง $date';
  }

  @override
  String get spCancelInvitation => 'ยกเลิกคำเชิญ';

  @override
  String get spRules => 'กฎ';

  @override
  String get spRuleLeave => 'เมื่อมีคนออก';

  @override
  String spRuleLeaveOption(String rule) {
    String _temp0 = intl.Intl.selectLogic(
      rule,
      {
        'disappear': 'พื้นที่จะหายไป',
        'disappearWithExport': 'ส่งออกได้ก่อน',
        'keepReadOnly': 'เก็บสำเนาแบบอ่านอย่างเดียว',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String get spRuleExport => 'ผู้ที่ส่งออกได้';

  @override
  String spRuleExportOption(String rule) {
    String _temp0 = intl.Intl.selectLogic(
      rule,
      {
        'ownerOnly': 'เฉพาะเจ้าของ',
        'everyMember': 'สมาชิกทุกคน',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String get spRuleInvite => 'คำเชิญเริ่มต้น';

  @override
  String spRulesChanged(String name) {
    return 'เจ้าของเปลี่ยนกฎของ $name';
  }

  @override
  String get spGotIt => 'เข้าใจแล้ว';

  @override
  String get spExport => 'ส่งออกสำเนา';

  @override
  String get spExported => 'บันทึกแล้ว';

  @override
  String get spLeave => 'ออกจากพื้นที่';

  @override
  String spLeaveConfirm(String name) {
    return 'ออกจาก $name ไหม';
  }

  @override
  String get spDelete => 'ลบพื้นที่สำหรับทุกคน';

  @override
  String spDeleteConfirm(String name) {
    return 'ลบ $name สำหรับทุกคนไหม จะไม่มีใครเปิดได้อีก';
  }

  @override
  String get spForget => 'ลบสำเนานี้';

  @override
  String get spMoveTo => 'ย้ายไปพื้นที่…';

  @override
  String get spMoveOut => 'ย้ายไปส่วนตัว…';

  @override
  String get spPickSpace => 'ย้ายไปพื้นที่ไหน';

  @override
  String spMoveTitle(String name) {
    return 'ย้ายไป $name ไหม';
  }

  @override
  String spMoveBody(String name) {
    return 'ทุกคนใน $name จะเห็น:';
  }

  @override
  String get spMoveOutBody =>
      'สิ่งนี้จะออกจากพื้นที่ สำหรับคนอื่นจะเหมือนถูกลบ สิ่งที่ย้ายไป:';

  @override
  String get spMoveNotes => 'บันทึกของสิ่งนี้';

  @override
  String get spMoveDates => 'วันที่และการทำซ้ำ';

  @override
  String spMoveMore(int n) {
    return 'และอีก $n รายการ';
  }

  @override
  String get spMoveStays => 'การเตือนและการติดตามจะอยู่กับคุณ';

  @override
  String get spMove => 'ย้าย';

  @override
  String get spMoved => 'ย้ายแล้ว';

  @override
  String spCannotMove(String reason) {
    return 'ย้ายสิ่งนี้ไม่ได้: $reason';
  }

  @override
  String get spAssignedTo => 'มอบหมายให้';

  @override
  String get spNobody => 'ไม่มีใคร';

  @override
  String get spAssignedToMe => 'มอบหมายให้ฉัน';

  @override
  String spChangedBy(String name, String time) {
    return 'เปลี่ยนโดย $name, $time';
  }

  @override
  String get spSpaceDetails => 'รายละเอียด';

  @override
  String get spNoSpaces => 'รุ่นนี้ไม่มีพื้นที่';

  @override
  String get spSyncNow => 'ซิงค์ตอนนี้';

  @override
  String get navDocuments => 'เอกสาร';

  @override
  String get docNew => 'เอกสารใหม่';

  @override
  String get docNewSub => 'เอกสารย่อยใหม่';

  @override
  String get docTitleLabel => 'ชื่อเรื่อง';

  @override
  String get docUntitled => 'ไม่มีชื่อเรื่อง';

  @override
  String get docSearchHint => 'ค้นหาเอกสารและงาน';

  @override
  String get docEmpty =>
      'ยังไม่มีเอกสาร เพิ่มด้วย + แล้วพิมพ์ [[ ในเอกสารเพื่อลิงก์ไปยังอีกเอกสาร';

  @override
  String get docTrash => 'ถังขยะ';

  @override
  String get docTrashEmpty => 'ถังขยะว่างเปล่า';

  @override
  String get docLoading => 'กำลังโหลดเอกสาร';

  @override
  String get docCouldNotLoad => 'โหลดเอกสารไม่ได้';

  @override
  String docNoResults(String query) {
    return 'ไม่พบผลลัพธ์สำหรับ “$query”';
  }

  @override
  String get docResultsDocuments => 'เอกสาร';

  @override
  String get docResultsTasks => 'งาน';

  @override
  String get docMoveUnder => 'ย้ายไปไว้ใต้…';

  @override
  String get docPickParent => 'ย้ายไปไว้ใต้';

  @override
  String get docTopLevel => 'ระดับบนสุด';

  @override
  String get docHistory => 'ประวัติ';

  @override
  String get docLinkItem => 'ลิงก์ไปยังงานหรือเป้าหมาย…';

  @override
  String get docSaved => 'บันทึกแล้ว';

  @override
  String get docSaving => 'กำลังบันทึก…';

  @override
  String get docUnsaved => 'ยังไม่ได้บันทึก';

  @override
  String get docViewOnly => 'ดูได้อย่างเดียว';

  @override
  String get docTitleEdit => 'แก้ไขชื่อเรื่อง';

  @override
  String get docTitleDone => 'แก้ไขชื่อเรื่องเสร็จแล้ว';

  @override
  String get docStopReading => 'หยุดอ่านออกเสียง';

  @override
  String get docLinksMenu => 'ลิงก์ย้อนกลับและรายการที่เชื่อมโยง';

  @override
  String get docInTrash => 'เอกสารนี้อยู่ในถังขยะ กู้คืนก่อนจึงจะแก้ไขได้';

  @override
  String get docUnreadable =>
      'แสดงเอกสารนี้ไม่ได้ เพราะเขียนด้วย LifeFlow รุ่นที่ใหม่กว่า หรือเอกสารเสียหาย ประวัติอาจมีเวอร์ชันที่เปิดได้';

  @override
  String get docGone => 'ไม่มีเอกสารนี้อีกแล้ว';

  @override
  String get docBacklinks => 'ลิงก์ย้อนกลับ';

  @override
  String get docNoBacklinks => 'ยังไม่มีเอกสารที่ลิงก์มาที่นี่';

  @override
  String get docLinked => 'เชื่อมโยงแล้ว';

  @override
  String get docNoLinked => 'ไม่ได้เชื่อมโยงกับงาน กิจกรรม หรือเป้าหมาย';

  @override
  String docLinksSummary(int backlinks, int linked) {
    String _temp0 = intl.Intl.pluralLogic(
      backlinks,
      locale: localeName,
      other: '$backlinks ลิงก์ย้อนกลับ',
      zero: 'ไม่มีลิงก์ย้อนกลับ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      linked,
      locale: localeName,
      other: 'เชื่อมโยง $linked รายการ',
      zero: 'ไม่มีที่เชื่อมโยง',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get docUnlink => 'เลิกเชื่อมโยง';

  @override
  String docRevision(int version) {
    return 'เวอร์ชัน $version';
  }

  @override
  String get docReasonSave => 'บันทึกแล้ว';

  @override
  String get docReasonConflict => 'เก็บไว้จากการเปลี่ยนแปลงบนสองอุปกรณ์';

  @override
  String get docReasonRestore => 'กู้คืนเวอร์ชันก่อนหน้า';

  @override
  String docRevisionMeta(String reason, String when, String who) {
    return '$reason · $when · $who';
  }

  @override
  String get docByYou => 'คุณ';

  @override
  String docOnDevice(String who, String device) {
    return '$who บน $device';
  }

  @override
  String get docRestoreVersion => 'กู้คืนเวอร์ชันนี้';

  @override
  String get docRestored => 'กู้คืนเป็นเวอร์ชันใหม่แล้ว';

  @override
  String get docVersionUnreadable => 'แสดงเวอร์ชันนี้ไม่ได้';

  @override
  String get docLinkPickerTitle => 'ลิงก์ไปยังเอกสาร';

  @override
  String get docLinkPickerHint => 'ค้นหาเอกสาร';

  @override
  String docCreateNamed(String title) {
    return 'สร้าง “$title”';
  }

  @override
  String docLinkInTrash(String title) {
    return '“$title” อยู่ในถังขยะ กู้คืนก่อนจึงจะเปิดได้';
  }

  @override
  String get docLinkMissing => 'ลิงก์นี้ชี้ไปยังเอกสารที่ไม่มีอยู่';

  @override
  String docLinkCopied(String url) {
    return 'คัดลอกที่อยู่ $url แล้ว';
  }

  @override
  String get docAttach => 'แนบไฟล์';

  @override
  String docFileTooLarge(String size) {
    return 'ไฟล์นี้ใหญ่กว่า $size';
  }

  @override
  String get docFileNotKept => 'เก็บไฟล์ไว้ไม่ได้';

  @override
  String docFileElsewhere(String name, String size) {
    return 'อยู่บนอุปกรณ์อื่น · $name · $size';
  }

  @override
  String docFileUnreadable(String name) {
    return 'อ่านไม่ได้ · $name';
  }

  @override
  String docFileHere(String name, String size) {
    return '$name · $size';
  }

  @override
  String get docFileSaveCopy => 'บันทึกสำเนา';

  @override
  String docFileSaved(String name) {
    return 'บันทึกสำเนาของ $name แล้ว';
  }

  @override
  String docTrashed(String title) {
    return '“$title” และเอกสารย่อยอยู่ในถังขยะ';
  }

  @override
  String get docItemDocuments => 'เอกสาร';

  @override
  String get docPickItemTitle => 'ลิงก์ไปยังงานหรือเป้าหมาย';

  @override
  String get docPickItemHint => 'ค้นหางาน';

  @override
  String get docGoalsHeader => 'เป้าหมาย';

  @override
  String docItemType(String type) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'task': 'งาน',
        'event': 'กิจกรรม',
        'goal': 'เป้าหมาย',
        'other': 'รายการ',
      },
    );
    return '$_temp0';
  }

  @override
  String get docItemMissing => 'ไม่มีอีกแล้ว';

  @override
  String get docItemTrashed => 'อยู่ในถังขยะ';

  @override
  String get docItemDone => 'เสร็จแล้ว';

  @override
  String get docItemCancelled => 'ยกเลิกแล้ว';

  @override
  String get docPlaceholder => 'เขียนที่นี่ พิมพ์ [[ เพื่อลิงก์ไปยังเอกสาร';

  @override
  String get docToolParagraph => 'ข้อความ';

  @override
  String get docToolHeading1 => 'หัวข้อ 1';

  @override
  String get docToolHeading2 => 'หัวข้อ 2';

  @override
  String get docToolHeading3 => 'หัวข้อ 3';

  @override
  String get docToolBullet => 'รายการหัวข้อย่อย';

  @override
  String get docToolNumbered => 'รายการแบบมีเลข';

  @override
  String get docToolTodo => 'สิ่งที่ต้องทำ';

  @override
  String get docToolQuote => 'อ้างอิง';

  @override
  String get docToolCode => 'บล็อกโค้ด';

  @override
  String get docToolBold => 'ตัวหนา';

  @override
  String get docToolItalic => 'ตัวเอียง';

  @override
  String get docToolUnderline => 'ขีดเส้นใต้';

  @override
  String get docToolStrike => 'ขีดฆ่า';

  @override
  String get docToolInlineCode => 'โค้ด';

  @override
  String get docToolLink => 'ลิงก์ไปยังเอกสาร';

  @override
  String get docToolIndent => 'เพิ่มการเยื้อง';

  @override
  String get docToolOutdent => 'ลดการเยื้อง';

  @override
  String get docToolUndo => 'เลิกทำ';

  @override
  String get docToolRedo => 'ทำซ้ำ';

  @override
  String get docChangedElsewhere =>
      'เอกสารนี้ถูกเปลี่ยนบนอุปกรณ์อื่นด้วยขณะที่คุณเขียน ทั้งสองเวอร์ชันอยู่ในประวัติ';

  @override
  String get docOpenAgain => 'เปิดอีกครั้ง';

  @override
  String pdfOpen(String name) {
    return 'เปิด $name';
  }

  @override
  String get pdfFind => 'ค้นหาใน PDF';

  @override
  String get pdfFindHint => 'ค้นหา';

  @override
  String pdfMatchOf(int index, int count) {
    return '$index จาก $count';
  }

  @override
  String get pdfNoMatches => 'ไม่พบ';

  @override
  String pdfMatchCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'พบ $count รายการ',
    );
    return '$_temp0';
  }

  @override
  String get pdfFinding => 'กำลังค้นหา…';

  @override
  String get pdfPreviousMatch => 'ผลลัพธ์ก่อนหน้า';

  @override
  String get pdfNextMatch => 'ผลลัพธ์ถัดไป';

  @override
  String get pdfCloseFind => 'ปิดการค้นหา';

  @override
  String get pdfZoomIn => 'ขยายเข้า';

  @override
  String get pdfZoomOut => 'ย่อออก';

  @override
  String get pdfPreviousPage => 'หน้าก่อนหน้า';

  @override
  String get pdfNextPage => 'หน้าถัดไป';

  @override
  String pdfPageOf(int page, int count) {
    return 'หน้า $page จาก $count';
  }

  @override
  String get pdfCopy => 'คัดลอกข้อความที่เลือก';

  @override
  String get pdfCopied => 'คัดลอกข้อความที่เลือกแล้ว';

  @override
  String get pdfCopyNotAllowed => 'PDF นี้ไม่อนุญาตให้คัดลอกข้อความ';

  @override
  String get pdfPasswordTitle => 'รหัสผ่าน';

  @override
  String pdfPasswordPrompt(String name) {
    return '“$name” ป้องกันด้วยรหัสผ่าน';
  }

  @override
  String get pdfPasswordWrong => 'รหัสผ่านไม่ถูกต้อง ลองอีกครั้ง';

  @override
  String get pdfPasswordOpen => 'เปิด';

  @override
  String get pdfNeedsPassword => 'PDF นี้เปิดได้ด้วยรหัสผ่านเท่านั้น';

  @override
  String get pdfCannotOpen => 'เปิด PDF นี้ไม่ได้ ไฟล์อาจเสียหาย';

  @override
  String get pdfTryAgain => 'ลองอีกครั้ง';

  @override
  String get docResultsFiles => 'ในไฟล์ PDF';

  @override
  String docFileHitTitle(String name, int page) {
    return '$name หน้า $page';
  }

  @override
  String docFileHitIn(String title) {
    return 'ใน “$title”';
  }

  @override
  String get docReadAloud => 'อ่านออกเสียง';

  @override
  String get ttsPlay => 'อ่าน';

  @override
  String get ttsPause => 'หยุดชั่วคราว';

  @override
  String get ttsClose => 'หยุดอ่าน';

  @override
  String get ttsPrevious => 'ประโยคก่อนหน้า';

  @override
  String get ttsNext => 'ประโยคถัดไป';

  @override
  String ttsSentenceOf(int n, int count) {
    return 'ประโยคที่ $n จาก $count';
  }

  @override
  String get ttsSpeed => 'ความเร็ว';

  @override
  String ttsSpeedValue(String speed) {
    return '$speed×';
  }

  @override
  String get ttsVoice => 'เสียง';

  @override
  String ttsVoiceItem(String name, String locale) {
    return '$name ($locale)';
  }

  @override
  String ttsLanguage(String language) {
    String _temp0 = intl.Intl.selectLogic(
      language,
      {
        'vi': 'ภาษาเวียดนาม',
        'en': 'ภาษาอังกฤษ',
        'other': 'ภาษานี้',
      },
    );
    return '$_temp0';
  }

  @override
  String ttsNoVoiceFor(String language) {
    return 'อุปกรณ์นี้ไม่มีเสียงอ่าน$language คุณเลือกเสียงอื่นได้';
  }

  @override
  String get ttsAddVoiceWindows =>
      'วิธีเพิ่ม: การตั้งค่า Windows → เวลาและภาษา → เสียงพูด → เพิ่มเสียง';

  @override
  String get ttsAddVoiceAndroid =>
      'วิธีเพิ่ม: การตั้งค่า Android → เอาต์พุตข้อความเป็นเสียงพูด แล้วติดตั้งข้อมูลเสียงของเอนจินเสียงพูด (เช่น Speech Services by Google)';

  @override
  String get ttsNoVoices => 'อุปกรณ์นี้ไม่มีเสียงสำหรับอ่านออกเสียง';

  @override
  String get ttsNothingToRead => 'เอกสารนี้ไม่มีข้อความให้อ่าน';

  @override
  String get ttsCouldNotRead => 'เสียงหยุดทำงาน เพราะอ่านประโยคนี้ไม่ได้';

  @override
  String get ttsLoading => 'กำลังค้นหาเสียง…';

  @override
  String get aiAssistant => 'ผู้ช่วย';

  @override
  String get aiPlanMyDay => 'วางแผนวันของฉัน';

  @override
  String get aiFixConflicts => 'แก้เวลาที่ซ้อนกัน';

  @override
  String get aiPlanThisDay => 'วางแผนวันนี้กับผู้ช่วย';

  @override
  String get aiAskAssistant => 'ถามผู้ช่วย';

  @override
  String aiDayLabel(String date) {
    return 'วัน: $date';
  }

  @override
  String get aiChangeDay => 'เปลี่ยนวัน';

  @override
  String get aiYourNote => 'มีอะไรจะเพิ่มไหม (ไม่บังคับ)';

  @override
  String get aiWorking => 'ผู้ช่วยกำลังทำงาน…';

  @override
  String get aiStop => 'หยุด';

  @override
  String get aiApprove => 'อนุมัติ';

  @override
  String get aiApproveAll => 'อนุมัติทั้งหมด';

  @override
  String get aiDismiss => 'ปิด';

  @override
  String get aiRegenerate => 'สร้างใหม่';

  @override
  String get aiStatusProposed => 'เสนอแล้ว';

  @override
  String get aiStatusApplied => 'ใช้แล้ว';

  @override
  String get aiStatusStale => 'ล้าสมัย: มีบางอย่างเปลี่ยนไปแล้ว';

  @override
  String get aiStatusFailed => 'ใช้ไม่สำเร็จ';

  @override
  String get aiStatusDismissed => 'ปิดแล้ว';

  @override
  String get aiNothingChangesUntil => 'จะไม่มีอะไรเปลี่ยนจนกว่าคุณจะอนุมัติ';

  @override
  String get aiNothingToPlan =>
      'ไม่มีงานที่ยังไม่เสร็จและไม่มีเวลาให้วางแผนในวันนั้น';

  @override
  String get aiNoConflicts => 'ไม่มีเวลาซ้อนกันในวันนั้น';

  @override
  String get aiNothingPlaced => 'ผู้ช่วยไม่ได้จัดอะไรลงตาราง';

  @override
  String get aiDeclinedNoEngine => 'ตั้งค่าโมเดลก่อน: การตั้งค่า → ผู้ช่วย';

  @override
  String get aiDeclinedPrivacy =>
      'ไม่มีโมเดลที่คุณอนุญาตให้รับข้อมูลนี้ได้ จึงไม่ได้ส่งอะไร';

  @override
  String get aiDeclinedSpace => 'ผู้ช่วยทำงานในพื้นที่ส่วนตัวของคุณเท่านั้น';

  @override
  String get aiFailNotReady => 'โมเดลยังไม่พร้อม ตรวจสอบการตั้งค่า → ผู้ช่วย';

  @override
  String get aiFailUnauthorized => 'ผู้ให้บริการปฏิเสธกุญแจ';

  @override
  String get aiFailRateLimited =>
      'ผู้ให้บริการขอให้รอสักครู่ ลองอีกครั้งภายหลัง';

  @override
  String get aiFailNetwork => 'เชื่อมต่อผู้ให้บริการไม่ได้';

  @override
  String get aiFailCap =>
      'การทำรายการนี้จะเกินขีดจำกัดโทเค็นรายเดือนของคุณ จึงไม่ได้ส่ง';

  @override
  String get aiFailRefused => 'โมเดลปฏิเสธที่จะตอบ';

  @override
  String get aiFailMalformed => 'อ่านคำตอบของโมเดลไม่ได้ ลองอีกครั้ง';

  @override
  String get aiFailStopped => 'หยุดแล้ว';

  @override
  String aiFailOther(String reason) {
    return 'เกิดข้อผิดพลาด: $reason';
  }

  @override
  String aiUnplaced(String names) {
    return 'ไม่มีช่วงว่างในวันนั้นสำหรับ: $names';
  }

  @override
  String aiViaDevice(String model) {
    return 'บนอุปกรณ์นี้ · $model';
  }

  @override
  String aiViaCloud(String model) {
    return 'คลาวด์ · $model';
  }

  @override
  String get aiConsentTitle => 'ส่งไปยังโมเดลบนคลาวด์ไหม';

  @override
  String get aiConsentBody =>
      'รายการเหล่านี้เป็นข้อมูลส่วนตัว จะส่งไปยังโมเดลบนคลาวด์ก็ต่อเมื่อคุณยินยอม และใช้กับคำขอนี้เท่านั้น';

  @override
  String get aiConsentWaiting => 'รอการยินยอมจากคุณ';

  @override
  String get aiConsentLeftOut => 'ไม่ส่งเด็ดขาด (ไม่อนุญาต)';

  @override
  String get aiConsentSend => 'ส่ง';

  @override
  String get aiConsentWithout => 'ส่งโดยไม่รวมรายการเหล่านี้';

  @override
  String get aiClassPublic => 'สาธารณะ';

  @override
  String get aiClassPersonal => 'ส่วนตัว';

  @override
  String get aiClassConfidential => 'ลับ';

  @override
  String get aiClassRestricted => 'สุขภาพหรือความลับ';

  @override
  String get aiHistory => 'ประวัติ';

  @override
  String get aiNoHistory => 'ยังไม่มีการสนทนา';

  @override
  String get navArchive => 'เก็บถาวร';

  @override
  String get navTrash => 'ถังขยะ';

  @override
  String get shelfArchive => 'เก็บถาวร';

  @override
  String get shelfInside => 'ดูสิ่งที่อยู่ข้างใน';

  @override
  String get shelfUnarchive => 'เลิกเก็บถาวร';

  @override
  String shelfArchived(String title) {
    return 'เก็บถาวร “$title” แล้ว';
  }

  @override
  String shelfUnarchived(String title) {
    return '“$title” กลับมาแล้ว';
  }

  @override
  String get shelfArchiveEmpty =>
      'ไม่มีรายการที่เก็บถาวร เก็บถาวรสิ่งที่คุณทำเสร็จแล้ว เพื่อเก็บไว้โดยไม่ลบ';

  @override
  String get shelfTrashEmpty => 'ถังขยะว่างเปล่า';

  @override
  String get shelfAll => 'ทั้งหมด';

  @override
  String get shelfTasks => 'งาน';

  @override
  String get shelfLists => 'ลิสต์';

  @override
  String get shelfEvents => 'กิจกรรม';

  @override
  String get shelfDocuments => 'เอกสาร';

  @override
  String shelfContents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'และอีก $count รายการ',
    );
    return '$_temp0';
  }

  @override
  String shelfIn(String place) {
    return 'ใน $place';
  }

  @override
  String shelfWhenArchived(String date) {
    return 'เก็บถาวรเมื่อ $date';
  }

  @override
  String shelfWhenTrashed(String date) {
    return 'ย้ายไปถังขยะเมื่อ $date';
  }

  @override
  String get shelfMoveToTrash => 'ย้ายไปถังขยะ';

  @override
  String get shelfRestore => 'กู้คืน';

  @override
  String shelfRestored(String title) {
    return 'กู้คืน “$title” แล้ว';
  }

  @override
  String get shelfDeleteForever => 'ลบถาวร';

  @override
  String get shelfDeleteTitle => 'ลบถาวรไหม';

  @override
  String shelfDeleteBody(String title) {
    return '“$title” และสิ่งที่มาพร้อมกันจะถูกลบถาวรทั้งบนอุปกรณ์นี้และอุปกรณ์อื่นของคุณ ไม่สามารถเลิกทำได้';
  }

  @override
  String get shelfDeletedForever => 'ลบถาวรแล้ว';

  @override
  String get shelfEmptyTrash => 'ล้างถังขยะ';

  @override
  String shelfEmptyTrashBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count รายการ',
    );
    return '$_temp0ในถังขยะจะถูกลบถาวรทั้งบนอุปกรณ์นี้และอุปกรณ์อื่นของคุณ ไม่สามารถเลิกทำได้';
  }

  @override
  String shelfTrashEmptied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ลบถาวร $count รายการแล้ว',
    );
    return '$_temp0';
  }

  @override
  String get shelfKeepFor => 'เก็บรายการในถังขยะไว้';

  @override
  String get shelfKeepHelp => 'หลังจากนั้นจะถูกลบถาวร';

  @override
  String shelfDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days วัน',
    );
    return '$_temp0';
  }

  @override
  String get shelfNever => 'จนกว่าฉันจะล้างถังขยะ';

  @override
  String get shelfShowScheduled => 'แสดงรายการที่เก็บถาวรในปฏิทินและไทม์ไลน์';

  @override
  String get shelfShowScheduledHelp =>
      'งานและกิจกรรมที่เก็บถาวรและมีกำหนดการจะอยู่ที่เดิม ถ้าปิด จะซ่อนไว้';

  @override
  String get navAssistant => 'ผู้ช่วย';

  @override
  String get aiChatHint =>
      'ถามเกี่ยวกับแผนและเอกสารของคุณ หรือขอให้เปลี่ยนแปลง';

  @override
  String get aiChatSend => 'ส่ง';

  @override
  String get aiNewChat => 'แชตใหม่';

  @override
  String get aiChatIntro =>
      'ถามเกี่ยวกับงาน กิจกรรม และเอกสารของคุณในทุกพื้นที่ ผู้ช่วยยังเสนอการเปลี่ยนแปลงงานในพื้นที่ส่วนตัวของคุณได้ด้วย จะไม่มีอะไรเปลี่ยนจนกว่าคุณจะอนุมัติ';

  @override
  String get aiNotAvailable => 'แอปรุ่นนี้ไม่มีผู้ช่วย';

  @override
  String get aiSettingsMenu => 'การตั้งค่าผู้ช่วย';

  @override
  String get aiYou => 'คุณ';

  @override
  String get aiDeleteSession => 'ลบการสนทนา';

  @override
  String get aiSessionDeleted => 'ย้ายการสนทนาไปถังขยะแล้ว';

  @override
  String get aiAskTitle => 'ถามเกี่ยวกับเอกสารนี้';

  @override
  String get aiAskHint => 'คำถามของคุณ';

  @override
  String get aiAsk => 'ถาม';

  @override
  String get aiSettingsHint => 'โมเดลบนอุปกรณ์นี้ โมเดลบนคลาวด์ ชั่วโมงของแผน';

  @override
  String get aiLocalModels => 'โมเดลบนอุปกรณ์นี้';

  @override
  String get aiRecommended => 'แนะนำ';

  @override
  String get aiSlowHere => 'ช้าบนอุปกรณ์นี้: ไม่แนะนำ';

  @override
  String aiModelFacts(String size, String license, String memory) {
    return '$size · $license · ใช้หน่วยความจำประมาณ $memory GB';
  }

  @override
  String get aiDownload => 'ดาวน์โหลด';

  @override
  String aiDownloading(int percent) {
    return 'กำลังดาวน์โหลด… $percent%';
  }

  @override
  String get aiUse => 'ใช้';

  @override
  String get aiInUse => 'กำลังใช้';

  @override
  String get aiDelete => 'ลบ';

  @override
  String get aiOwnFile => 'ไฟล์ของคุณเอง';

  @override
  String get aiUseModelFile => 'ใช้ไฟล์โมเดล (GGUF)';

  @override
  String get aiModelFilePath => 'ตำแหน่งไฟล์ GGUF';

  @override
  String get aiSlowWarningTitle => 'โมเดลในเครื่องช้าบนโทรศัพท์';

  @override
  String get aiSlowWarningBody =>
      'บนโทรศัพท์ แม้โมเดลที่เล็กที่สุดก็ใช้เวลาโหลดประมาณ 2 นาที และใช้เวลาตอบได้ถึงหลายนาที โมเดลบนคลาวด์ที่ใช้กุญแจของคุณเองเหมาะกว่า ดาวน์โหลดต่อไหม';

  @override
  String get aiDownloadAnyway => 'ดาวน์โหลดต่อ';

  @override
  String aiDownloadBody(String size) {
    return 'จะดาวน์โหลด $size ใช้ Wi-Fi หากทำได้';
  }

  @override
  String get aiPreferred => 'ลองก่อน';

  @override
  String get aiEngineDevice => 'โมเดลบนอุปกรณ์นี้';

  @override
  String get aiEngineCloud => 'โมเดลบนคลาวด์';

  @override
  String get aiCloud => 'โมเดลบนคลาวด์';

  @override
  String get aiCloudOn => 'ใช้โมเดลบนคลาวด์';

  @override
  String get aiCloudOnHint =>
      'ปิดไว้เป็นค่าเริ่มต้น รายการส่วนตัวจะถูกส่งเมื่อคุณยินยอมเท่านั้น ข้อมูลสุขภาพจะไม่ถูกส่งเลย';

  @override
  String get aiProvider => 'ผู้ให้บริการ';

  @override
  String get aiAddress => 'ที่อยู่ (https://…)';

  @override
  String get aiKey => 'คีย์ API';

  @override
  String get aiKeySaved => 'บันทึกคีย์ของผู้ให้บริการนี้แล้ว';

  @override
  String get aiNoKey => 'ยังไม่ได้บันทึกคีย์ของผู้ให้บริการนี้';

  @override
  String get aiSaveKey => 'บันทึกคีย์';

  @override
  String get aiForgetKey => 'ลืมคีย์';

  @override
  String get aiModel => 'โมเดล';

  @override
  String get aiLoadModels => 'โหลดโมเดล';

  @override
  String get aiCap => 'ขีดจำกัดโทเค็นรายเดือน (เว้นว่าง: ไม่จำกัด)';

  @override
  String aiUsed(int count) {
    return 'เดือนนี้ใช้ไป $count โทเค็น';
  }

  @override
  String get aiHours => 'ชั่วโมงของแผนรายวัน';

  @override
  String get aiFrom => 'ตั้งแต่';

  @override
  String get aiTo => 'ถึง';

  @override
  String get aiLanguage => 'ภาษาของแผน';

  @override
  String get aiLangVi => 'Tiếng Việt';

  @override
  String get aiLangEn => 'English';

  @override
  String get aiSaved => 'บันทึกแล้ว';

  @override
  String aiModelsFailed(String reason) {
    return 'โหลดโมเดลไม่ได้: $reason';
  }

  @override
  String aiDownloadFailed(String reason) {
    return 'ดาวน์โหลดไม่สำเร็จ: $reason';
  }

  @override
  String get aiNotGguf => 'นี่ไม่ใช่ไฟล์โมเดล GGUF';

  @override
  String get extraOtherTimes => 'เวลาอื่น';

  @override
  String get extraNone => 'ไม่มีเวลาอื่น';

  @override
  String get extraAdd => 'เพิ่มเวลาอื่น…';

  @override
  String extraAddTitle(String title) {
    return 'เวลาอื่นของ $title';
  }

  @override
  String extraChangeTitle(String title) {
    return 'เปลี่ยนเวลานี้ของ $title';
  }

  @override
  String get extraChange => 'เปลี่ยนเวลานี้…';

  @override
  String get extraEditRepeat => 'แก้ไขการทำซ้ำนี้…';

  @override
  String get extraRemove => 'ลบเวลานี้';

  @override
  String get extraRemoveAll => 'ลบเวลาเหล่านี้ทั้งหมด';

  @override
  String extraRemoveTooltip(String what) {
    return 'ลบ$what';
  }

  @override
  String get extraAnother => 'เวลาอื่น';

  @override
  String get extraMove => 'ย้ายเวลานี้…';

  @override
  String get extraUndoChange => 'เลิกทำการเปลี่ยนเวลานี้';

  @override
  String aiTerms(String provider) {
    return '$provider ใช้ข้อมูลของคุณอย่างไร (ข้อกำหนด)';
  }

  @override
  String get aiTermsCopied => 'คัดลอกลิงก์แล้ว: เปิดในเบราว์เซอร์ของคุณ';

  @override
  String get calScheduleEvent => 'กำหนดเวลากิจกรรมที่นี่…';

  @override
  String get calPickEvent => 'จะกำหนดเวลากิจกรรมไหน';

  @override
  String get calFilterTitle => 'กรองตามชื่อเรื่อง';

  @override
  String get calNoTasks => 'ยังไม่มีงาน';

  @override
  String get calNoEvents =>
      'ไม่มีกิจกรรมให้กำหนดเวลา กิจกรรมที่ยกเลิกต้องเลิกยกเลิกก่อน';

  @override
  String get calNoMatch => 'ไม่พบรายการที่ตรงกัน';

  @override
  String spSpaceNow(String name) {
    return 'พื้นที่: $name';
  }

  @override
  String get spCollapse => 'ยุบพื้นที่';

  @override
  String get docToolColor => 'สีข้อความ';

  @override
  String get docToolHighlight => 'ไฮไลต์';

  @override
  String get docColorNone => 'ไม่มีสี';

  @override
  String get docHighlightNone => 'ไม่มีไฮไลต์';

  @override
  String get colRed => 'แดง';

  @override
  String get colOrange => 'ส้ม';

  @override
  String get colGreen => 'เขียว';

  @override
  String get colBlue => 'น้ำเงิน';

  @override
  String get colPurple => 'ม่วง';

  @override
  String get colGrey => 'เทา';

  @override
  String get colYellow => 'เหลือง';

  @override
  String get colPink => 'ชมพู';

  @override
  String get docKeepReading => 'อ่านต่อ';

  @override
  String get docAdd => 'เพิ่ม';

  @override
  String get language => 'ภาษา';

  @override
  String get languageSystem => 'ภาษาของระบบ';

  @override
  String get languageSystemHint =>
      'ใช้ภาษาของอุปกรณ์นี้หาก LifeFlow รองรับ และใช้ภาษาอังกฤษหากไม่รองรับ';

  @override
  String get languageChoose => 'เลือกภาษา';

  @override
  String get languageNote => 'บางส่วนของแอปยังไม่ได้แปลและยังเป็นภาษาอังกฤษ';

  @override
  String get docViewAs => 'มุมมอง';

  @override
  String get docViewList => 'รายการ';

  @override
  String get docViewGrid => 'ตาราง';

  @override
  String docSubCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เอกสารย่อย $count รายการ',
    );
    return '$_temp0';
  }

  @override
  String get docGridUp => 'ขึ้นหนึ่งระดับ';

  @override
  String get docGridFolderEmpty => 'ไม่มีเอกสารย่อยที่นี่';

  @override
  String docCardLabel(String title, String date) {
    return '$title, $date';
  }

  @override
  String get docAddPdf => 'เพิ่ม PDF';

  @override
  String get docAddPdfHint => 'เอกสารที่มีไฟล์อยู่ข้างใน';

  @override
  String docNotPdf(String name) {
    return '$name ไม่ใช่ไฟล์ PDF';
  }

  @override
  String get docPdfNotAttached => 'สร้างเอกสารแล้ว แต่ใส่ PDF ลงไปไม่ได้';

  @override
  String get docOpenLinked => 'เปิด';

  @override
  String get docPreviewEmpty => 'เอกสารนี้ว่างเปล่า';

  @override
  String get docPreviewMore => 'เอกสารยังมีต่อ';

  @override
  String get docPreviewOpenHint => 'เปิดเพื่ออ่านทั้งหมด หรืออ่านต่อที่นี่';

  @override
  String get spExpand => 'แสดงพื้นที่';

  @override
  String get calDoneReopens => 'เสร็จแล้ว · การกำหนดเวลาจะเปิดงานอีกครั้ง';

  @override
  String get calCancelledEvent => 'ยกเลิกแล้ว · เลิกยกเลิกก่อน';
}
