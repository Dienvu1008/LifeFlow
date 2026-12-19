// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get profiles => '프로필';

  @override
  String get couldNotLoadProfiles => '프로필을 불러오지 못했어요.';

  @override
  String get profilesOnThisDevice => '이 기기의 프로필';

  @override
  String get active => '사용 중';

  @override
  String get signInToOpen => '로그인해서 열기';

  @override
  String get switchLabel => '전환';

  @override
  String deleteValue(Object value) {
    return '\"$value\"을(를) 삭제할까요?';
  }

  @override
  String get cancel => '취소';

  @override
  String get deleteProfile => '프로필 삭제';

  @override
  String get loadingProfiles => '프로필 불러오는 중';

  @override
  String deleteValue2(Object value) {
    return '$value 삭제';
  }

  @override
  String get appearance => '화면 설정';

  @override
  String get system => '시스템';

  @override
  String get light => '라이트';

  @override
  String get dark => '다크';

  @override
  String get settings => '설정';

  @override
  String get tasks => '할 일';

  @override
  String get movingATaskWithSubtasksTo => '하위 할 일이 있는 할 일을 휴지통으로 옮길 때';

  @override
  String get keptSubtasksMoveUpOneLevel => '남긴 하위 할 일은 한 단계 위로 올라가요.';

  @override
  String get thisSettingCouldNotBeLoaded => '이 설정을 불러오지 못했어요.';

  @override
  String get askEveryTime => '매번 묻기';

  @override
  String get moveTheSubtasksToTheTrash => '하위 할 일도 휴지통으로 옮기기';

  @override
  String get keepTheSubtasks => '하위 할 일 남기기';

  @override
  String get about => '정보';

  @override
  String get openSourceLicenses => '오픈소스 라이선스';

  @override
  String get theLicensesOfTheSoftwareLifeflow =>
      'LifeFlow를 만드는 데 쓰인 소프트웨어의 라이선스예요.';

  @override
  String get calendar => '캘린더';

  @override
  String get theseSettingsCouldNotBeLoaded => '이 설정들을 불러오지 못했어요.';

  @override
  String get weekStartsOn => '한 주의 시작 요일';

  @override
  String get monday => '월요일';

  @override
  String get sunday => '일요일';

  @override
  String get newMonthlyRepeatsInAMonth => '해당 날짜가 없는 달의 새 매월 반복';

  @override
  String get forExampleThe31stInApril => '예: 4월의 31일. 기존 반복은 선택을 유지해요.';

  @override
  String get skipThatMonth => '그달 건너뛰기';

  @override
  String get useTheLastDayOfThe => '그달의 마지막 날 사용';

  @override
  String get mostItemsInOneView => '한 화면의 최대 항목 수';

  @override
  String settingMaxOccurrences(Object maxOccurrences) {
    return '$maxOccurrences';
  }

  @override
  String get longestRangeInDays => '최대 범위(일)';

  @override
  String settingMaxWindowDays(Object maxWindowDays) {
    return '$maxWindowDays';
  }

  @override
  String get reminders => '리마인더';

  @override
  String get theReminderStatusCouldNotBe => '리마인더 상태를 확인하지 못했어요.';

  @override
  String get thisDeviceDoesNotShowReminders => '이 기기에서는 리마인더가 표시되지 않아요.';

  @override
  String get notificationsAreOffForLifeflow => 'LifeFlow 알림이 꺼져 있어요';

  @override
  String get turnLifeflowOnInYourSystem =>
      '리마인더를 보려면 시스템 알림 설정에서 LifeFlow를 켜 주세요.';

  @override
  String get remindersWillNotShowUntilYou => '허용하기 전에는 리마인더가 표시되지 않아요.';

  @override
  String get allow => '허용';

  @override
  String get remindersAreOn => '리마인더가 켜져 있어요';

  @override
  String get remindersMayArriveAFewMinutes => '리마인더가 몇 분 늦게 올 수 있어요';

  @override
  String get allowExactRemindersToGetThem => '정확한 알람을 허용하면 정시에 받을 수 있어요.';

  @override
  String get save => '저장';

  @override
  String fromMinToMax(Object min, Object max) {
    return '$min부터 $max까지';
  }

  @override
  String get account => '계정';

  @override
  String get signOut => '로그아웃';

  @override
  String get signIn => '로그인';

  @override
  String get signInIsNotConfiguredIn => '이 빌드에는 로그인이 설정되어 있지 않아요.';

  @override
  String get signOut2 => '로그아웃할까요?';

  @override
  String get moveYourDataToThisAccount => '내 데이터를 이 계정으로 옮길까요?';

  @override
  String get newSpace => '새 스페이스';

  @override
  String get moveMyData => '내 데이터 옮기기';

  @override
  String get orUseEmail => '또는 이메일 사용';

  @override
  String get signingIn => '로그인하는 중';

  @override
  String get email => '이메일';

  @override
  String get password => '비밀번호';

  @override
  String get yourData => '내 데이터';

  @override
  String get exportThisProfile => '이 프로필 내보내기';

  @override
  String get restoreFromAFile => '파일에서 복원';

  @override
  String get undoLastRestore => '마지막 복원 취소';

  @override
  String get exportThisProfile2 => '이 프로필을 내보낼까요?';

  @override
  String get exportLabel => '내보내기';

  @override
  String get thisFileDiffersFromThisProfile => '이 파일은 이 프로필과 달라요';

  @override
  String restoreOnlyInFile(Object onlyInFile) {
    return '파일에만 있음: $onlyInFile';
  }

  @override
  String restoreOnlyOnDevice(Object onlyOnDevice) {
    return '이 기기에만 있음: $onlyOnDevice';
  }

  @override
  String get overwriteEverything => '모두 덮어쓰기';

  @override
  String get merge => '병합';

  @override
  String get useTheNewerVersion => '최신 버전 사용';

  @override
  String get addWhatIsOnlyInThe => '파일에만 있는 항목 추가';

  @override
  String get someSubtasksWouldNotFit => '일부 하위 할 일이 들어갈 수 없어요';

  @override
  String get keepThisDeviceSParents => '이 기기의 상위 항목 유지';

  @override
  String get ok => '확인';

  @override
  String get aFocusSessionIsRunning => '집중 세션이 진행 중이에요';

  @override
  String get endItFirstOnlyOneSession => '먼저 종료해 주세요. 세션은 한 번에 하나만 실행할 수 있어요.';

  @override
  String get openIt => '열기';

  @override
  String get endTheSession => '세션을 종료할까요?';

  @override
  String get keepGoing => '계속하기';

  @override
  String get pomodoro => '포모도로';

  @override
  String get stopwatch => '스톱워치';

  @override
  String get countsUpUntilYouEndIt => '종료할 때까지 시간을 세요.';

  @override
  String get start => '시작';

  @override
  String get focus => '집중';

  @override
  String get timeIsUp => '시간이 다 됐어요';

  @override
  String get paused => '일시정지됨';

  @override
  String focusedValue(Object value) {
    return '$value 집중';
  }

  @override
  String get end => '종료';

  @override
  String get cancelTheSession => '세션을 취소할까요?';

  @override
  String get nothingIsRecorded => '아무것도 기록되지 않아요.';

  @override
  String get keepIt => '유지';

  @override
  String get cancelIt => '취소하기';

  @override
  String get cancelSession => '세션 취소';

  @override
  String get yourStopwatchIsStillRunning => '스톱워치가 아직 실행 중이에요';

  @override
  String get endNow => '지금 종료';

  @override
  String get resume => '다시 시작';

  @override
  String get yourPomodoroEndedWhileLifeflowWas =>
      'LifeFlow가 닫혀 있는 동안 포모도로가 끝났어요';

  @override
  String get discard => '버리기';

  @override
  String get countUntilNow => '지금까지 계산';

  @override
  String get countUntilItEnded => '끝난 시점까지 계산';

  @override
  String get aFocusSessionCouldNotBe => '집중 세션을 복구하지 못했어요';

  @override
  String get minutes => '분';

  @override
  String get close => '닫기';

  @override
  String get endFocus => '집중 종료';

  @override
  String get changeAClosedPeriod => '마감된 기간을 변경할까요?';

  @override
  String get changeIt => '변경';

  @override
  String habitPageTitle(Object taskTitle) {
    return '습관과 목표: $taskTitle';
  }

  @override
  String get couldNotLoadThisTask => '이 할 일을 불러오지 못했어요.';

  @override
  String get thisTaskNoLongerExists => '이 할 일은 더 이상 없어요.';

  @override
  String get trackAsAHabit => '습관으로 추적';

  @override
  String get eachPeriodIsSavedAsDone => '각 기간은 완료 또는 놓침(목표가 있으면 달성)으로 저장돼요.';

  @override
  String get habitsUsuallyRepeat => '습관은 보통 반복해요';

  @override
  String get withoutARepeatThisHabitHas => '반복이 없으면 이 습관은 기간이 하나예요.';

  @override
  String get everyDay => '매일';

  @override
  String get addATargetToMeasureProgress => '목표치를 추가해 진행 상황을 측정하세요.';

  @override
  String get iTickIt => '직접 체크';

  @override
  String get fromMeasurements => '측정값으로';

  @override
  String get add => '추가';

  @override
  String get noRunningPeriod => '진행 중인 기간 없음';

  @override
  String get addAPastValue => '지난 값 추가';

  @override
  String get noEndedPeriodsYet => '끝난 기간이 아직 없어요.';

  @override
  String get noMeasurementsYet => '측정값이 아직 없어요.';

  @override
  String get correct => '수정…';

  @override
  String get withdraw => '철회';

  @override
  String get theDayItCountsFor => '반영되는 날';

  @override
  String get target => '목표치';

  @override
  String get loading => '불러오는 중';

  @override
  String get removeTarget => '목표치 삭제';

  @override
  String get currentStreak => '현재 연속 기록';

  @override
  String get last30Days => '최근 30일';

  @override
  String get allTime => '전체 기간';

  @override
  String labelValue(Object label, Object value) {
    return '$label: $value';
  }

  @override
  String measurementActions(Object value, Object value2) {
    return '$value2의 값 $value에 대한 작업';
  }

  @override
  String get correctTheValue => '값 수정';

  @override
  String get value2 => '값';

  @override
  String get noteOptional => '메모(선택)';

  @override
  String get typeLabel => '유형';

  @override
  String get unit => '단위';

  @override
  String get eachPeriodCountsThe => '각 기간에 반영되는 값:';

  @override
  String get goals => '목표';

  @override
  String get archived => '보관됨';

  @override
  String get trash => '휴지통';

  @override
  String get couldNotLoadTheGoals => '목표를 불러오지 못했어요.';

  @override
  String get restore => '복원';

  @override
  String get edit => '편집…';

  @override
  String get markAsDone => '완료로 표시';

  @override
  String get markAsActive => '진행 중으로 표시';

  @override
  String get archive => '보관';

  @override
  String get unarchive => '보관 해제';

  @override
  String get moveToTrash => '휴지통으로 이동';

  @override
  String get thisGoalIsInTheTrash => '이 목표는 휴지통에 있거나 더 이상 없어요.';

  @override
  String get archivedUnarchiveItToChangeIt => '보관됨: 변경하려면 보관을 해제하세요.';

  @override
  String get withMilestonesProgressCountsTheMilestones =>
      '마일스톤이 있으면 체크한 마일스톤을 기준으로 진행률을 계산해요.';

  @override
  String get noMilestonesWithoutThemProgressComes =>
      '마일스톤이 없어요. 없으면 연결된 할 일과 습관으로 진행률을 계산해요.';

  @override
  String dueValue(Object value) {
    return '기한 $value';
  }

  @override
  String get remove => '삭제';

  @override
  String get addMilestone => '마일스톤 추가';

  @override
  String get nothingLinkedYet => '연결된 항목이 아직 없어요.';

  @override
  String get linkATaskOrHabit => '할 일 또는 습관 연결';

  @override
  String get linkAnEvent => '이벤트 연결';

  @override
  String goalsForTitle(Object title) {
    return '$title의 목표';
  }

  @override
  String get noGoalsYetAddOneIn => '목표가 아직 없어요. 목표 탭에서 추가하세요.';

  @override
  String twoPartsDot(Object value, Object value2) {
    return '$value · $value2';
  }

  @override
  String get goal => '목표';

  @override
  String get project => '프로젝트';

  @override
  String get newGoalOrProject => '새 목표 또는 프로젝트';

  @override
  String get loadingGoals => '목표 불러오는 중';

  @override
  String progressValue(Object value) {
    return '진행률: $value';
  }

  @override
  String actionsForTitle(Object title) {
    return '$title 작업';
  }

  @override
  String actionsForTheMilestoneTitle(Object title) {
    return '마일스톤 $title 작업';
  }

  @override
  String clearLabel(Object label) {
    return '$label 지우기';
  }

  @override
  String get title => '제목';

  @override
  String get descriptionOptional => '설명(선택)';

  @override
  String get targetDate => '목표 날짜';

  @override
  String get due => '기한';

  @override
  String goalTrashedKeepsItems(Object title) {
    return '\"$title\"을(를) 휴지통으로 옮겼어요. 연결된 할 일과 이벤트는 그대로 두었어요.';
  }

  @override
  String eventSavedRemindersFailed(Object value) {
    return '이벤트는 저장했지만 리마인더는 저장하지 못했어요: $value';
  }

  @override
  String get eventMovedToTheTrash => '이벤트를 휴지통으로 옮겼어요.';

  @override
  String get allDayAllDayEventsNever => '하루 종일. 하루 종일 이벤트는 겹치는 것으로 보지 않아요.';

  @override
  String get noCalendar => '캘린더 없음';

  @override
  String get undo => '실행 취소';

  @override
  String get locationOptional => '장소(선택)';

  @override
  String schedulePageTitle(Object taskTitle) {
    return '일정: $taskTitle';
  }

  @override
  String get removeSchedule => '일정 삭제';

  @override
  String get calendars => '캘린더';

  @override
  String get couldNotLoadTheCalendars => '캘린더를 불러오지 못했어요.';

  @override
  String get noCalendarsYetEventsCanAlso =>
      '캘린더가 아직 없어요. 이벤트는 캘린더 없이도 만들 수 있어요.';

  @override
  String moveNameToTheTrash(Object name) {
    return '\"$name\"을(를) 휴지통으로 옮길까요?';
  }

  @override
  String get itsEventsStayWithoutACalendar => '이벤트는 캘린더 없이 남아요.';

  @override
  String get newCalendar => '새 캘린더';

  @override
  String editName(Object name) {
    return '$name 편집';
  }

  @override
  String get editCalendar => '캘린더 편집';

  @override
  String moveNameToTheTrash2(Object name) {
    return '$name 휴지통으로 이동';
  }

  @override
  String get name => '이름';

  @override
  String get timeZone => '시간대';

  @override
  String get repeat => '반복';

  @override
  String get every => '간격';

  @override
  String get withNoDayChosenItRepeats => '요일을 고르지 않으면 시작일의 요일에 반복해요.';

  @override
  String get lastDate => '마지막 날짜';

  @override
  String get thisDevice => '이 기기';

  @override
  String get custom => '직접 설정…';

  @override
  String get atADateAndTime => '날짜와 시간 지정…';

  @override
  String get addReminder => '리마인더 추가';

  @override
  String get setADateToBeReminded => '날짜를 지정하면 그 전에 알려드려요.';

  @override
  String get remindBefore => '미리 알림';

  @override
  String labelTime(Object label) {
    return '$label 시간';
  }

  @override
  String removeLabelTime(Object label) {
    return '$label 시간 삭제';
  }

  @override
  String removeLabel(Object label) {
    return '$label 삭제';
  }

  @override
  String get number => '숫자';

  @override
  String get times => '횟수';

  @override
  String get search => '검색';

  @override
  String get remindAt => '알림 시각';

  @override
  String get openNavigationMenu => '탐색 메뉴 열기';

  @override
  String storageWarningMessage(Object message) {
    return '저장소 경고. $message';
  }

  @override
  String restoreInBothDifferent(Object differing, Object newerInFile) {
    return '둘 다 있지만 다름: $differing(파일이 더 최신: $newerInFile)';
  }

  @override
  String get restoreOverwriteHint =>
      '이 프로필이 파일과 똑같이 바뀌어요. 이 기기에만 있는 항목은 휴지통으로 이동해요.';

  @override
  String get restoreMergeHint => '이 기기의 데이터를 유지하고, 아래에서 고른 항목만 파일에서 가져와요.';

  @override
  String get restoreNewerHint => '양쪽에 있는 항목은 가장 최근에 변경한 쪽을 유지해요.';

  @override
  String get restoreUndoHint => '현재 데이터는 보관되므로 나중에 이 복원을 취소할 수 있어요.';

  @override
  String focusEndQuestion(Object duration) {
    return '$duration 동안 집중했어요. 저장하면 작업한 시간이 기록되며, 할 일은 완료되지 않아요.';
  }

  @override
  String get timeIsUpLower => '시간이 다 됐어요';

  @override
  String focusBarLabel(Object what, Object time) {
    return '집중: $what, $time. 열기';
  }

  @override
  String focusBarLabelPaused(Object what, Object time) {
    return '집중: $what, $time, 일시정지됨. 열기';
  }

  @override
  String focusBarText(Object time, Object what) {
    return '$time · $what';
  }

  @override
  String focusBarTextPaused(Object time, Object what) {
    return '$time · $what · 일시정지됨';
  }

  @override
  String focusOverdueContent(Object title, Object minutes) {
    return '$title: $minutes분. 어떻게 저장할까요?';
  }

  @override
  String focusUnrecoverableContent(Object reason) {
    return '저장된 상태 그대로 두었고 기록된 내용은 없어요($reason). 새 세션을 시작할 수 있어요.';
  }

  @override
  String get eventRepeatHint =>
      '여기서 바꾸면 이 이벤트가 반복되는 모든 때에 적용돼요. 한 번만 바꾸려면 캘린더에서 해당 항목의 메뉴를 사용하세요.';

  @override
  String get closedPeriodContent =>
      '이 기간은 끝났고 결과가 저장되어 있어요. 변경 사항은 당시의 목표치로 판정되며, 변경 내역이 기록돼요.';

  @override
  String goalUnlink(Object item) {
    return '$item 연결 해제';
  }

  @override
  String get goalUnlinkItem => '항목';

  @override
  String drawerProfileLabel(Object name) {
    return '프로필: $name. 프로필 열기';
  }

  @override
  String drawerProfileLabelWithStatus(Object name, Object status) {
    return '프로필: $name, $status. 프로필 열기';
  }

  @override
  String get ovEmpty => '할 일이 아직 없어요. + 버튼으로 첫 할 일을 추가해 보세요.';

  @override
  String get ovLoading => '할 일 불러오는 중';

  @override
  String get ovLoadError => '할 일을 불러오지 못했어요.';

  @override
  String get ovNotInAList => '목록 없음';

  @override
  String get ovAddMenu => '추가';

  @override
  String get ovCloseAddMenu => '추가 메뉴 닫기';

  @override
  String get ovAddTask => '할 일 추가';

  @override
  String get ovNewList => '새 목록';

  @override
  String get ovNewEvent => '새 이벤트';

  @override
  String get ovNewTask => '새 할 일';

  @override
  String get ovNewSubtask => '새 하위 할 일';

  @override
  String get ovRenameTask => '할 일 이름 변경';

  @override
  String get ovRenameList => '목록 이름 변경';

  @override
  String get ovRename => '이름 변경';

  @override
  String get ovFocus => '집중…';

  @override
  String get ovSchedule => '일정…';

  @override
  String get ovHabitAndTarget => '습관과 목표…';

  @override
  String get ovGoals => '목표…';

  @override
  String get ovAddSubtask => '하위 할 일 추가';

  @override
  String get ovAddEvent => '이벤트 추가';

  @override
  String get ovColour => '색상…';

  @override
  String get ovMoveUp => '위로 이동';

  @override
  String get ovMoveDown => '아래로 이동';

  @override
  String get ovIndent => '위 할 일의 하위 할 일로 만들기';

  @override
  String get ovOutdent => '한 단계 위로 이동';

  @override
  String get ovMoveToList => '목록으로 이동…';

  @override
  String get ovMoveToListTitle => '목록으로 이동';

  @override
  String get ovNoList => '목록 없음';

  @override
  String get ovColourTitle => '색상';

  @override
  String get ovNoColour => '색상 없음';

  @override
  String get ovColorRed => '빨강';

  @override
  String get ovColorOrange => '주황';

  @override
  String get ovColorAmber => '호박색';

  @override
  String get ovColorOlive => '올리브';

  @override
  String get ovColorGreen => '초록';

  @override
  String get ovColorTeal => '청록';

  @override
  String get ovColorCyan => '시안';

  @override
  String get ovColorBlue => '파랑';

  @override
  String get ovColorIndigo => '남색';

  @override
  String get ovColorPurple => '보라';

  @override
  String get ovColorPink => '분홍';

  @override
  String get ovColorBrown => '갈색';

  @override
  String ovComplete(Object title) {
    return '$title 완료';
  }

  @override
  String ovMarkNotDone(Object title) {
    return '미완료로 표시: $title';
  }

  @override
  String ovDoneFromMeasurements(Object title) {
    return '측정값으로 완료됨: $title';
  }

  @override
  String ovExpand(Object title) {
    return '$title 펼치기';
  }

  @override
  String ovCollapse(Object title) {
    return '$title 접기';
  }

  @override
  String ovDragHandle(Object title) {
    return '$title을(를) 끌어서 이동';
  }

  @override
  String ovListTrashed(Object title) {
    return '\"$title\"을(를) 할 일, 이벤트와 함께 휴지통으로 옮겼어요.';
  }

  @override
  String ovColourSwatch(Object name) {
    return '$name';
  }

  @override
  String ovEventLabel(Object title) {
    return '이벤트: $title';
  }

  @override
  String ovItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '항목 $count개',
      one: '항목 1개',
      zero: '비어 있음',
    );
    return '$_temp0';
  }

  @override
  String get tlTimeline => '타임라인';

  @override
  String get tlGoToToday => '오늘로 이동';

  @override
  String get tlAllDay => '하루 종일';

  @override
  String get tlNothingPlanned => '계획된 항목이 아직 없어요. 계획한 할 일과 이벤트가 여기에 표시돼요.';

  @override
  String get tlNothingThisDay => '계획된 항목이 없어요.';

  @override
  String get tlShowMonth => '월간 캘린더 보기';

  @override
  String get tlHideMonth => '월간 캘린더 숨기기';

  @override
  String get tlTruncated => '일부만 표시돼요';

  @override
  String get tlTruncatedHint => '설정 → 캘린더에서 정한 한도보다 항목이 많아요.';

  @override
  String get tlLoading => '타임라인 불러오는 중';

  @override
  String tlOverdue(int count) {
    return '기한 지남 ($count)';
  }

  @override
  String get tlShowOverdue => '기한 지난 할 일 보기';

  @override
  String get tlHideOverdue => '기한 지난 할 일 숨기기';

  @override
  String tlDayHeader(Object relative, Object date) {
    return '$relative · $date';
  }

  @override
  String get calDay => '일';

  @override
  String get calWeek => '주';

  @override
  String get calMonth => '월';

  @override
  String get calYear => '연';

  @override
  String get calGoToToday => '오늘로 이동';

  @override
  String get calPrevious => '이전';

  @override
  String get calNext => '다음';

  @override
  String get calZoomIn => '확대';

  @override
  String get calZoomOut => '축소';

  @override
  String get calShowNight => '야간 시간 보기';

  @override
  String get calHideNight => '야간 시간 숨기기';

  @override
  String calNightFold(Object from, Object to) {
    return '$from–$to 숨김. 보기';
  }

  @override
  String get calOpenTimeline => '타임라인 열기';

  @override
  String get calMore => '더보기';

  @override
  String get moreOptions => '옵션 더보기';

  @override
  String get calManageCalendars => '캘린더 관리';

  @override
  String get calNewEvent => '새 이벤트';

  @override
  String get calNewTask => '새 할 일';

  @override
  String get calScheduleTask => '여기에 할 일 일정 잡기…';

  @override
  String calSlotTitle(Object date, Object time) {
    return '$date $time';
  }

  @override
  String get calPickTask => '어떤 할 일의 일정을 잡을까요?';

  @override
  String get calNoUnscheduled => '미완료 할 일에 모두 일정이 있어요.';

  @override
  String get calNow => '지금';

  @override
  String get calLoading => '캘린더 불러오는 중';

  @override
  String get calLoadError => '캘린더를 불러오지 못했어요.';

  @override
  String calDayItems(Object date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '항목 $count개',
      one: '항목 1개',
      zero: '계획된 항목 없음',
    );
    return '$date, $_temp0';
  }

  @override
  String calAllDayMore(int count) {
    return '+$count';
  }

  @override
  String get calNightHours => '야간 시간';

  @override
  String get calNightHoursHint => '보기를 켜기 전까지 일간·주간 보기에서 숨겨져요.';

  @override
  String calNightFrom(Object time) {
    return '$time부터';
  }

  @override
  String calNightTo(Object time) {
    return '$time까지';
  }

  @override
  String get navOverview => '개요';

  @override
  String get navTimeline => '타임라인';

  @override
  String get navCalendar => '캘린더';

  @override
  String get navHabits => '습관';

  @override
  String get navFocus => '집중';

  @override
  String get fsToday => '오늘';

  @override
  String get fsLast7 => '최근 7일';

  @override
  String get fsAllTime => '전체';

  @override
  String fsSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count회',
      zero: '세션 없음',
    );
    return '$_temp0';
  }

  @override
  String get fsLast14 => '최근 14일';

  @override
  String get fsByTask => '작업별';

  @override
  String get fsNoTask => '작업 없는 집중';

  @override
  String get fsGoneTask => '삭제된 작업';

  @override
  String fsLastDay(String date) {
    return '마지막: $date';
  }

  @override
  String get fsEmpty => '아직 기록된 집중 세션이 없습니다. 타이머 버튼으로 시작하고 끝나면 저장하세요.';

  @override
  String get fsStart => '집중 세션 시작';

  @override
  String fsHoursMinutes(int hours, int minutes) {
    return '$hours시간 $minutes분';
  }

  @override
  String fsMinutes(int minutes) {
    return '$minutes분';
  }

  @override
  String get fsLessThanMinute => '1분 미만';

  @override
  String fsDayBar(String day, String time) {
    return '$day: $time';
  }

  @override
  String get fsTaskSection => '이 작업의 집중';

  @override
  String get fsTaskNone => '이 작업에 기록된 집중이 아직 없습니다.';

  @override
  String fsTaskSummary(String time, String sessions) {
    return '$time · $sessions';
  }

  @override
  String fsTaskAverage(String time) {
    return '세션당 평균 $time';
  }

  @override
  String get fsRecent => '최근 세션';

  @override
  String continueWithProvider(String provider) {
    return '$provider(으)로 계속하기';
  }

  @override
  String get createAccount => '계정 만들기';

  @override
  String get createAccountButton => '계정 만들기';

  @override
  String get forgotPassword => '비밀번호를 잊으셨나요?';

  @override
  String get yourName => '이름';

  @override
  String get confirmPassword => '비밀번호 확인';

  @override
  String get newPassword => '새 비밀번호';

  @override
  String passwordHint(int count) {
    return '$count자 이상';
  }

  @override
  String passwordTooShort(int count) {
    return '$count자 이상 사용하세요.';
  }

  @override
  String get passwordsDiffer => '두 비밀번호가 같지 않습니다.';

  @override
  String get enterValidEmail => '올바른 이메일 주소를 입력하세요.';

  @override
  String get emailCodeTitle => '코드 입력';

  @override
  String codeSentConfirm(String email) {
    return '새 계정을 확인하기 위한 6자리 코드를 $email(으)로 보냈습니다. 이 이메일에 이미 계정이 있으면 코드가 오지 않습니다. 로그인하거나 비밀번호를 재설정하세요.';
  }

  @override
  String codeSentReset(String email) {
    return '$email에 계정이 있으면 새 비밀번호를 정할 6자리 코드가 전송 중입니다.';
  }

  @override
  String get checkSpam => '보이지 않나요? 스팸함을 확인하거나 새 코드를 보내세요.';

  @override
  String get emailCode => '6자리 코드';

  @override
  String get enterSixDigits => '이메일의 6자리 숫자를 입력하세요.';

  @override
  String get sendNewCode => '새 코드 보내기';

  @override
  String get newCodeSent => '새 코드를 보냈습니다.';

  @override
  String get confirmAndSignIn => '확인하고 로그인';

  @override
  String get resetPasswordTitle => '비밀번호 재설정';

  @override
  String get resetPasswordIntro => '계정의 이메일을 입력하세요. 새 비밀번호를 정할 코드를 보내 드립니다.';

  @override
  String get sendCode => '코드 보내기';

  @override
  String get savePasswordAndSignIn => '저장하고 로그인';

  @override
  String get passwordChanged => '비밀번호를 변경했습니다. 로그인되었습니다.';

  @override
  String get accountCreated => '계정을 만들었습니다. 로그인되었습니다.';

  @override
  String get authWrongCode => '코드가 틀렸거나 만료되었습니다. 새 코드를 보내세요.';

  @override
  String get authTooMany => '시도가 너무 많습니다. 몇 분 후에 다시 시도하세요.';

  @override
  String get authWeakPassword => '비밀번호가 너무 약합니다. 문자와 숫자를 넣어 더 길게 만드세요.';

  @override
  String get authAccountExists => '이 이메일로 된 계정이 이미 있습니다. 로그인하거나 비밀번호를 재설정하세요.';

  @override
  String get authInvalidEmail => '이 이메일 주소는 사용할 수 없습니다.';

  @override
  String get apCompleteButton => '항목의 완료 체크박스';

  @override
  String get apCompleteButtonHint =>
      '개요, 타임라인, 캘린더에서. 끄면: 항목의 옵션 메뉴에서 완료로 표시합니다.';

  @override
  String get itMarkCompleted => '완료로 표시';

  @override
  String get itMarkNotCompleted => '미완료로 표시';

  @override
  String tpColourFromRoot(String title) {
    return '$title와(과) 같음';
  }

  @override
  String get placeSection => '장소';

  @override
  String get placeNameHint => '예: A동';

  @override
  String get placeDetail => '상세 정보';

  @override
  String get placeDetailHint => '예: B 게이트, 10층, 1016호';

  @override
  String get placePoint => '지도 위치';

  @override
  String get placePointHint => '지도 링크를 붙여 넣거나 21.0285, 105.8542를 입력하세요';

  @override
  String placeFound(String point) {
    return '지도 위치: $point';
  }

  @override
  String get placeNotFound => '이 텍스트에 지도 위치가 없습니다. 지도 링크나 숫자 두 개를 붙여 넣으세요.';

  @override
  String get placeReadShortLink => '이 짧은 링크 읽기';

  @override
  String get placeShortLinkFailed =>
      '짧은 링크를 읽을 수 없습니다. 브라우저에서 열어 전체 주소를 복사하세요.';

  @override
  String get placeAdd => '장소 추가';

  @override
  String get placeEdit => '장소 변경';

  @override
  String get placeRemove => '삭제';

  @override
  String get placeOpenMap => '지도에서 열기';

  @override
  String get linksSection => '링크';

  @override
  String get linkAdd => '링크 추가';

  @override
  String get linkEdit => '링크 변경';

  @override
  String get linkRemove => '링크 삭제';

  @override
  String get linkUrl => '웹 주소';

  @override
  String get linkTitle => '제목 (선택)';

  @override
  String get linkInvalid => 'https://example.com 같은 웹 주소를 입력하세요.';

  @override
  String get linkOpenFailed => '열 수 없습니다.';

  @override
  String get docLinkOne => '문서 연결';

  @override
  String docUnlinkFrom(String title) {
    return '$title 연결 해제';
  }

  @override
  String get clSection => '체크리스트';

  @override
  String clForDate(String date) {
    return '$date 체크리스트';
  }

  @override
  String get clForThisTime => '이번 회차 체크리스트';

  @override
  String get clAddHint => '항목 추가';

  @override
  String get clAdd => '추가';

  @override
  String get clEdit => '항목 변경';

  @override
  String clRemove(String text) {
    return '$text 삭제';
  }

  @override
  String clTick(String text) {
    return '$text 체크';
  }

  @override
  String clUntick(String text) {
    return '$text 체크 해제';
  }

  @override
  String clProgress(int done, int total) {
    return '$done/$total';
  }

  @override
  String get clPerTimeHint =>
      '회차마다 따로 체크합니다. 타임라인이나 캘린더에서 회차를 여세요. 여기서 바꾸면 모든 회차에 적용됩니다.';

  @override
  String get clOwnNote => '이번 회차에는 별도의 목록이 있습니다.';

  @override
  String get clFollowNote => '할 일의 목록을 이번 회차용으로 체크합니다. 여기서 바꾸면 이번 회차에만 적용됩니다.';

  @override
  String get clEmptyOwn => '이번 회차 목록이 비어 있습니다.';

  @override
  String get clCopyEarlier => '이전 회차의 목록 복사…';

  @override
  String get clEarlierTitle => '어떤 목록을 복사할까요?';

  @override
  String get clNoEarlier => '아직 별도의 목록이 있는 다른 회차가 없습니다.';

  @override
  String get clAnotherTime => '다른 회차';

  @override
  String clItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개 항목',
    );
    return '$_temp0';
  }

  @override
  String get clMenu => '체크리스트 작업';

  @override
  String clTooMany(int max) {
    return '체크리스트 항목은 최대 $max개입니다.';
  }

  @override
  String get filesSection => '파일';

  @override
  String get filesAdd => '파일 또는 사진 추가';

  @override
  String get filesRemove => '파일 제거';

  @override
  String filesAlready(String name) {
    return '$name은(는) 이미 있습니다.';
  }

  @override
  String filesElsewhere(String size) {
    return '$size · 다른 기기에 있음';
  }

  @override
  String get filesElsewhereShort => '다른 기기에 있음';

  @override
  String get filesUnreadableShort => '읽을 수 없음';

  @override
  String get filesOnThisDevice => '파일은 추가한 기기에 남습니다. 다른 기기에는 이름만 표시됩니다.';

  @override
  String get tvScope => '변경 적용 대상';

  @override
  String get tvEveryTime => '모든 회차';

  @override
  String get tvThisRepeat => '이 반복';

  @override
  String tvOnlyDate(String date) {
    return '$date만';
  }

  @override
  String get tvOnlyThisTime => '이번 회차만';

  @override
  String get tvFromTask => '할 일과 같음';

  @override
  String get tvFromRepeat => '이 반복의 모든 회차와 같음';

  @override
  String get tvSetHere => '여기서 변경됨';

  @override
  String get tvClear => '이 변경 취소';

  @override
  String get tvChooseSubtasks => '하위 할 일 선택…';

  @override
  String get tvSubtasksTitle => '이 회차들의 하위 할 일';

  @override
  String get tvAllSubtasks => '모든 하위 할 일';

  @override
  String tvSomeSubtasks(int shown, int total) {
    return '하위 할 일 $shown/$total';
  }

  @override
  String get clRepeatOwnNote => '이 반복의 모든 회차는 이 목록에서 시작합니다.';

  @override
  String get clRepeatFollowNote => '할 일의 목록입니다. 여기서 바꾸면 이 반복의 모든 회차에 적용됩니다.';

  @override
  String get clFollowRepeatNote =>
      '이 반복의 목록을 이번 회차용으로 체크합니다. 여기서 바꾸면 이번 회차에만 적용됩니다.';

  @override
  String get lockTitle => '하위 할 일 잠금';

  @override
  String get lockHint => '개요에서 자리가 고정됩니다. 끌거나 옮길 수 없습니다.';

  @override
  String get lockLock => '하위 할 일 잠금';

  @override
  String get lockUnlock => '하위 할 일 잠금 해제';

  @override
  String subtreeCount(int done, int total) {
    return '하위 할 일 $done/$total';
  }

  @override
  String subtreeRemove(String title) {
    return '$title을(를) 이번 회차에서 빼기';
  }

  @override
  String get timePageTitle => '이번 회차';

  @override
  String get timeOpenDetails => '이번 회차 자세히';

  @override
  String get timeOpenWholeTask => '할 일 전체 보기';

  @override
  String get timeOpenWholeEvent => '일정 전체 보기';

  @override
  String get timeRenameThis => '이번 회차 이름 바꾸기';

  @override
  String get timeChangePlaceThis => '이번 회차 장소 바꾸기';

  @override
  String get timeUndoThis => '이번 회차의 변경 취소';

  @override
  String timeRenamedFrom(String title) {
    return '이번 회차에만 적용됩니다. 일정 이름은 $title';
  }

  @override
  String get timeOnce => '한 번';

  @override
  String get timeRepeats => '반복';

  @override
  String get timeExtra => '다른 회차';

  @override
  String get timeMoved => '옮겨짐';

  @override
  String get timeCancelled => '취소됨';

  @override
  String get evNotesFromEvent => '일정과 같음';

  @override
  String get apWorkspace => '넓은 창의 작업 공간';

  @override
  String get apWorkspaceHint =>
      '사이드바와 탭: 화면, 할 일, 회차, 일정, 문서가 탭으로 열립니다. 끄면: 한 번에 한 화면.';

  @override
  String get wsOpenToSide => '옆에 열기';

  @override
  String get wsMoveLeft => '왼쪽 창으로 이동';

  @override
  String get wsMoveRight => '오른쪽 창으로 이동';

  @override
  String get wsCloseOthers => '다른 탭 닫기';

  @override
  String get wsQuickOpenHint => '탭, 화면, 할 일, 일정, 문서 또는 목표로 이동';

  @override
  String get wsQuickOpenNothing => '일치하는 항목 없음';

  @override
  String get wsEventGone => '이 일정은 더 이상 없습니다.';

  @override
  String get stResults => '측정하는 할 일';

  @override
  String get stSyncAssistant => '동기화 및 도우미';

  @override
  String get apCardStyle => '카드';

  @override
  String get apCardStyleHint => '개요와 타임라인에서 할 일, 일정, 목록이 색을 보여 주는 방식.';

  @override
  String get apCardSideBar => '옆 막대';

  @override
  String get apCardFilled => '채우기';

  @override
  String get calColours => '색';

  @override
  String get calColoursHint => '캘린더와 타임라인의 토요일·일요일, 타임라인의 날짜 제목.';

  @override
  String get calSaturday => '토요일';

  @override
  String get calSunday => '일요일';

  @override
  String get calDayHeaders => '타임라인의 날짜 제목';

  @override
  String get calDayHeadersHint => '테마대로. 오늘, 토요일, 일요일은 각자의 색.';

  @override
  String get calColourNone => '없음(테마대로)';

  @override
  String get cpHex => '16진 코드';

  @override
  String get cpSample => '토 12 · 일 13';

  @override
  String get cpNone => '색 없음';

  @override
  String get cpUse => '사용';

  @override
  String get cpShade => '명암: 채도와 밝기';

  @override
  String get cpHue => '색조';

  @override
  String get docNewMindmap => '새 마인드맵';

  @override
  String get docNewFlowchart => '새 순서도';

  @override
  String get docNewSketch => '새 스케치';

  @override
  String get docNewFlashcards => '새 플래시카드';

  @override
  String docComingSoon(String what) {
    return '$what: 이후 버전에서 제공됩니다.';
  }

  @override
  String get tlShowGrid => '시간 격자로 보기';

  @override
  String get tlShowList => '목록으로 보기';

  @override
  String get tlSkipEmptyDays => '항목 없는 날 건너뛰기';

  @override
  String get tlShowEveryDay => '모든 날 보기';

  @override
  String get stLinkPreview => '링크된 문서';

  @override
  String get stLinkPreviewHint => '링크를 누르면 문서의 앞부분이 보입니다. 그다음 열거나 계속 읽습니다';

  @override
  String get stLinkPreviewSheet => '아래쪽에';

  @override
  String get stLinkPreviewPopup => '팝업으로';

  @override
  String get docToolToggle => '접을 수 있게 (토글)';

  @override
  String get docToggleOpen => '안의 내용 보기';

  @override
  String get docToggleClose => '안의 내용 숨기기';

  @override
  String docFoldedLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count줄 더',
    );
    return '$_temp0';
  }

  @override
  String get addKindTask => '할 일';

  @override
  String get addKindEvent => '일정';

  @override
  String get addNewSubtask => '새 하위 할 일';

  @override
  String get addWhen => '언제';

  @override
  String get addStart => '시작';

  @override
  String get addEnd => '종료';

  @override
  String get addDue => '마감';

  @override
  String get addRepeat => '반복';

  @override
  String get addFullPage => '전체 페이지 열기';

  @override
  String get addTitleNeeded => '제목을 입력하세요.';

  @override
  String get addStartNeeded => '시작 시간을 고르세요.';

  @override
  String addSavedNotAll(String why) {
    return '추가했지만 일부는 저장되지 않았습니다: $why';
  }

  @override
  String spanLabel(int n, String when) {
    return '$n. $when';
  }

  @override
  String get whenOnGrid => '시간 격자에서 고르기';

  @override
  String get whenOnFields => '입력란으로 고르기';

  @override
  String get gridSpansHint => '빈 시간을 눌러 추가하세요. 첫 번째가 그 시간이고, 나머지는 다른 시간입니다.';

  @override
  String get gridZoneFirst => '격자는 이 기기의 시계를 씁니다. 먼저 시간대를 이 기기의 시간대로 맞추세요.';

  @override
  String spanRemove(String when) {
    return '$when 빼기';
  }

  @override
  String get itemTimes => '시간들';

  @override
  String get itemTimesGrid => '격자';

  @override
  String get itemTimesList => '목록';

  @override
  String get itemTimesNone => '아직 계획된 시간이 없습니다.';

  @override
  String get calPinDocument => '여기에 문서 고정';

  @override
  String get calPickDocument => '어떤 문서를 고정할까요?';

  @override
  String get calNoDocuments => '아직 문서가 없습니다.';

  @override
  String pinToRead(String time) {
    return '읽을 시간, $time';
  }

  @override
  String get pinRemove => '고정 해제';

  @override
  String get pinOpen => '문서 열기';

  @override
  String get navArrange => '메뉴 정렬';

  @override
  String get navArrangeSetting => '이 기기에서의 순서와 표시 항목';

  @override
  String get navArrangeTitle => '메뉴 정렬';

  @override
  String get navArrangeHint => '핸들을 끌어 순서를 바꾸고, 선택을 해제하면 숨깁니다. 이 기기에서만.';

  @override
  String navArrangeDrag(String name) {
    return '$name 끌기';
  }

  @override
  String get navArrangeAlways => '항상 표시';

  @override
  String get navArrangeReset => '처음처럼';

  @override
  String get navArrangeDone => '완료';

  @override
  String get docNewFolder => '새 폴더';

  @override
  String get docRenameFolder => '폴더 이름 바꾸기';

  @override
  String get docNotInFolder => '폴더 없음';

  @override
  String get docMoveToFolder => '폴더로 이동…';

  @override
  String get docPickFolder => '어느 폴더로 옮길까요?';

  @override
  String get docNoFolder => '폴더 없음';

  @override
  String docFolderTrashed(String title) {
    return '\"$title\"을(를) 문서와 함께 휴지통으로 옮겼습니다.';
  }

  @override
  String docFolderCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '문서 $count개',
      zero: '비어 있음',
    );
    return '$_temp0';
  }

  @override
  String get docFolderEmpty => '이 폴더에는 아직 문서가 없습니다.';

  @override
  String get mmUndo => '실행 취소';

  @override
  String get mmRedo => '다시 실행';

  @override
  String get mmAddChild => '하위 항목 추가';

  @override
  String get mmAddSibling => '같은 수준 추가';

  @override
  String get mmEdit => '텍스트 편집';

  @override
  String get mmDelete => '삭제';

  @override
  String get mmDeleteNodeOnly => '노드 삭제, 하위 항목 유지';

  @override
  String get mmDuplicate => '가지 복제';

  @override
  String get mmPromote => '한 단계 위로';

  @override
  String get mmDemote => '한 단계 아래로';

  @override
  String get mmMoveUp => '위로 이동';

  @override
  String get mmMoveDown => '아래로 이동';

  @override
  String get mmCollapse => '접기';

  @override
  String get mmExpand => '펼치기';

  @override
  String get mmExpandAll => '모두 펼치기';

  @override
  String get mmCollapseAll => '모두 접기';

  @override
  String get mmFocusBranch => '가지에 집중';

  @override
  String get mmShowWholeMap => '전체 맵 보기';

  @override
  String get mmFitToScreen => '화면에 맞추기';

  @override
  String get mmCenterRoot => '루트를 가운데로';

  @override
  String get mmCenterSelected => '선택 항목을 가운데로';

  @override
  String get mmZoomIn => '확대';

  @override
  String get mmZoomOut => '축소';

  @override
  String get mmLink => '다른 노드에 연결';

  @override
  String get mmLinkHint => '연결할 노드를 누르세요';

  @override
  String get mmCancel => '취소';

  @override
  String get mmDone => '완료';

  @override
  String get mmSearch => '검색';

  @override
  String get mmSearchHint => '텍스트와 메모 검색';

  @override
  String get mmNoResults => '결과 없음';

  @override
  String get mmLayout => '레이아웃';

  @override
  String get mmTheme => '테마';

  @override
  String get mmExportTitle => '내보내기';

  @override
  String get mmImportTitle => '가져오기';

  @override
  String get mmProperties => '속성';

  @override
  String get mmOutline => '개요';

  @override
  String get mmText => '텍스트';

  @override
  String get mmNotes => '메모';

  @override
  String get mmTags => '태그';

  @override
  String get mmAddTag => '태그 추가';

  @override
  String get mmReferences => '항목 링크';

  @override
  String get mmAddReference => '항목 연결';

  @override
  String get mmRelationships => '노드 간 연결';

  @override
  String get mmRelationshipLabel => '레이블';

  @override
  String get mmRemoveRelationship => '연결 제거';

  @override
  String get mmReverseRelationship => '방향 바꾸기';

  @override
  String get mmBackground => '채우기';

  @override
  String get mmTextColor => '글자 색';

  @override
  String get mmShape => '모양';

  @override
  String get mmBorder => '테두리';

  @override
  String get mmIcon => '아이콘';

  @override
  String get mmBold => '굵게';

  @override
  String get mmItalic => '기울임꼴';

  @override
  String get mmAlignment => '정렬';

  @override
  String get mmClear => '지우기';

  @override
  String get mmNoSelection => '노드를 선택하면 속성이 보입니다';

  @override
  String get mmMore => '더 보기';

  @override
  String get mmHiddenNodes => '숨김';

  @override
  String get mmMissingReference => '사용할 수 없음';

  @override
  String get mmMinimap => '미니맵';

  @override
  String get mmLayoutLeftToRight => '왼쪽에서 오른쪽';

  @override
  String get mmLayoutRightToLeft => '오른쪽에서 왼쪽';

  @override
  String get mmLayoutTopToBottom => '위에서 아래';

  @override
  String get mmLayoutBalanced => '양쪽';

  @override
  String get mmLayoutRadial => '방사형';

  @override
  String get mmShapeRounded => '둥근 모서리';

  @override
  String get mmShapeRectangle => '직사각형';

  @override
  String get mmShapeEllipse => '타원';

  @override
  String get mmShapePill => '알약';

  @override
  String get mmShapeUnderline => '밑줄';

  @override
  String get mmShapeNone => '모양 없음';

  @override
  String get mmBorderSolid => '실선';

  @override
  String get mmBorderDashed => '파선';

  @override
  String get mmBorderDotted => '점선';

  @override
  String get mmBorderNone => '없음';

  @override
  String get mmAlignStart => '시작';

  @override
  String get mmAlignCenter => '가운데';

  @override
  String get mmAlignEnd => '끝';

  @override
  String get mmExportPng => '이미지로 내보내기 (PNG)';

  @override
  String get mmExportPdf => 'PDF로 내보내기';

  @override
  String get mmExportSvg => 'SVG로 내보내기';

  @override
  String get mmExportOpml => '개요로 내보내기 (OPML)';

  @override
  String get mmExportMarkdown => 'Markdown으로 내보내기';

  @override
  String get mmExportFailed => '마인드맵을 내보낼 수 없습니다.';

  @override
  String get fcCanvasLabel => '순서도 캔버스';

  @override
  String get fcUndo => '실행 취소';

  @override
  String get fcRedo => '다시 실행';

  @override
  String get fcDelete => '삭제';

  @override
  String get fcDuplicate => '복제';

  @override
  String get fcCopy => '복사';

  @override
  String get fcCut => '잘라내기';

  @override
  String get fcPaste => '붙여넣기';

  @override
  String get fcSelectAll => '모두 선택';

  @override
  String get fcGroup => '그룹화';

  @override
  String get fcUngroup => '그룹 해제';

  @override
  String get fcEditText => '텍스트 편집';

  @override
  String get fcZoomIn => '확대';

  @override
  String get fcZoomOut => '축소';

  @override
  String get fcFitToScreen => '화면에 맞추기';

  @override
  String get fcActualSize => '실제 크기';

  @override
  String get fcCenterOnSelection => '선택 항목을 가운데로';

  @override
  String get fcSnapToGrid => '격자에 맞추기';

  @override
  String get fcShowGrid => '격자 표시';

  @override
  String get fcPanTool => '이동 도구';

  @override
  String get fcSelectTool => '선택 도구';

  @override
  String get fcAddStep => '여기에 단계 추가';

  @override
  String get fcPalette => '도형';

  @override
  String get fcProperties => '속성';

  @override
  String get fcText => '텍스트';

  @override
  String get fcNote => '메모';

  @override
  String get fcType => '유형';

  @override
  String get fcShape => '모양';

  @override
  String get fcFillColor => '채우기 색';

  @override
  String get fcLabel => '레이블';

  @override
  String get fcCondition => '조건';

  @override
  String get fcRoute => '연결선';

  @override
  String get fcDirection => '화살표';

  @override
  String get fcLineStyle => '선';

  @override
  String get fcTitle => '제목';

  @override
  String get fcNothingSelected => '선택된 항목 없음';

  @override
  String get fcManySelected => '여러 항목 선택됨';

  @override
  String get fcDefaultColor => '기본값';

  @override
  String get fcTextColor => '글자 색';

  @override
  String get fcLineColor => '선 색';

  @override
  String get fcBold => '굵게';

  @override
  String get fcItalic => '기울임꼴';

  @override
  String get fcFontSize => '글자 크기';

  @override
  String get fcTags => '태그(쉼표로 구분)';

  @override
  String get fcIcon => '아이콘';

  @override
  String get fcLineWidth => '선 두께';

  @override
  String get fcResetRoute => '경로 초기화';

  @override
  String get fcWaypoints => '꺾임점';

  @override
  String get fcLanes => '스윔레인';

  @override
  String get fcAddLane => '레인 추가';

  @override
  String get fcLaneSize => '레인 너비';

  @override
  String get fcMoveEarlier => '위로 이동';

  @override
  String get fcMoveLater => '아래로 이동';

  @override
  String get fcDeleteLane => '레인 삭제';

  @override
  String get fcLaneOrientation => '레인 방향';

  @override
  String get fcLaneRows => '행';

  @override
  String get fcLaneColumns => '열';

  @override
  String get fcProfile => '검사';

  @override
  String get fcProfileBasic => '기본';

  @override
  String get fcProfileProcess => '프로세스';

  @override
  String get fcProfileStrict => '엄격';

  @override
  String get fcOpenSubprocess => '하위 프로세스 열기';

  @override
  String get fcCreateSubprocess => '하위 프로세스 만들기';

  @override
  String get fcAutoLayout => '자동 배치';

  @override
  String get fcLayoutTb => '위에서 아래로';

  @override
  String get fcLayoutBt => '아래에서 위로';

  @override
  String get fcLayoutLr => '왼쪽에서 오른쪽으로';

  @override
  String get fcLayoutRl => '오른쪽에서 왼쪽으로';

  @override
  String get fcApply => '적용';

  @override
  String get fcCancel => '취소';

  @override
  String get fcSearch => '검색';

  @override
  String get fcAllTypes => '모든 유형';

  @override
  String get fcNoMatches => '일치 항목 없음';

  @override
  String get fcPrevious => '이전';

  @override
  String get fcNext => '다음';

  @override
  String get fcSelectUpstream => '들어오는 경로 선택';

  @override
  String get fcSelectDownstream => '나가는 경로 선택';

  @override
  String get fcSelectConnected => '연결된 항목 선택';

  @override
  String get fcEditLabel => '레이블 편집';

  @override
  String get fcDiagnostics => '다이어그램 검사';

  @override
  String get fcNoProblems => '문제가 없습니다.';

  @override
  String get fcMiniMap => '전체 보기 지도';

  @override
  String get fcTypeStart => '시작';

  @override
  String get fcTypeEnd => '끝';

  @override
  String get fcTypeProcess => '처리';

  @override
  String get fcTypeDecision => '판단';

  @override
  String get fcTypeInput => '입력';

  @override
  String get fcTypeOutput => '출력';

  @override
  String get fcTypeDocument => '문서';

  @override
  String get fcTypeDatabase => '데이터베이스';

  @override
  String get fcTypeSubprocess => '하위 프로세스';

  @override
  String get fcTypeConnector => '연결자';

  @override
  String get fcTypeManualOperation => '수작업';

  @override
  String get fcTypeAnnotation => '주석';

  @override
  String get fcExportPng => '이미지로 내보내기(PNG)';

  @override
  String get fcExportJson => '순서도 파일로 내보내기(JSON)';

  @override
  String get fcExportFailed => '순서도를 내보낼 수 없습니다.';

  @override
  String get skToolPen => '펜';

  @override
  String get skToolEraser => '획 지우개';

  @override
  String get skToolSelect => '선택 및 변형';

  @override
  String get skToolPan => '이동';

  @override
  String get skToolShape => '도형';

  @override
  String get skToolText => '텍스트';

  @override
  String get skToolSticky => '스티커 메모';

  @override
  String get skToolFrame => '프레임';

  @override
  String get skToolConnector => '연결선';

  @override
  String get skShapeRectangle => '직사각형';

  @override
  String get skShapeRoundedRectangle => '둥근 직사각형';

  @override
  String get skShapeEllipse => '타원';

  @override
  String get skShapeTriangle => '삼각형';

  @override
  String get skShapePolygon => '다각형';

  @override
  String get skShapeLine => '선';

  @override
  String get skShapeArrow => '화살표';

  @override
  String get skShapeFreeform => '자유형';

  @override
  String get skModeWhiteboard => '화이트보드 모드(스케치로 전환)';

  @override
  String get skModeSketch => '스케치 모드(화이트보드로 전환)';

  @override
  String skShapeTool(String kind) {
    return '도형: $kind';
  }

  @override
  String get skInsertImage => '이미지 삽입';

  @override
  String get skFrames => '프레임';

  @override
  String get skFrameSelection => '선택 항목 프레임으로 묶기';

  @override
  String get skAddToFrame => '선택한 프레임에 추가';

  @override
  String get skRemoveFromFrame => '프레임에서 제거';

  @override
  String get skDeleteFrameWithContents => '프레임과 내용 삭제';

  @override
  String get skFillNone => '채우기 없음';

  @override
  String get skFillLight => '연한 채우기';

  @override
  String get skFillSolid => '채우기';

  @override
  String skFillTooltip(String fill) {
    return '도형 채우기: $fill';
  }

  @override
  String skPolygonSidesTooltip(int sides) {
    return '다각형 변 수: $sides';
  }

  @override
  String skPolygonSidesOption(int sides) {
    return '$sides변';
  }

  @override
  String get skRoutingStraight => '직선';

  @override
  String get skRoutingOrthogonal => '직각';

  @override
  String skRoutingTooltip(String name) {
    return '경로: $name';
  }

  @override
  String get skHeadNone => '없음';

  @override
  String get skHeadArrow => '화살표';

  @override
  String get skHeadTriangle => '삼각형';

  @override
  String skHeadStartTooltip(String head) {
    return '시작: $head';
  }

  @override
  String skHeadEndTooltip(String head) {
    return '끝: $head';
  }

  @override
  String get skDashSolid => '실선';

  @override
  String get skDashDashed => '파선';

  @override
  String get skDashDotted => '점선';

  @override
  String skDashTooltip(String dash) {
    return '선: $dash';
  }

  @override
  String get skRemoveWaypoints => '경유점 제거';

  @override
  String skFontSizeTooltip(String size) {
    return '글꼴 크기: $size';
  }

  @override
  String get skBold => '굵게';

  @override
  String get skAlignStart => '시작';

  @override
  String get skAlignCenter => '가운데';

  @override
  String get skAlignEnd => '끝';

  @override
  String skAlignTooltip(String align) {
    return '정렬: $align';
  }

  @override
  String get skStickyColor => '스티커 메모 색';

  @override
  String get skBrushPen => '펜';

  @override
  String get skBrushPencil => '연필';

  @override
  String get skBrushBasic => '기본';

  @override
  String get skBrushHighlighter => '형광펜';

  @override
  String skBrushTooltip(String type) {
    return '브러시: $type';
  }

  @override
  String skColorSwatch(String hex) {
    return '색상 #$hex';
  }

  @override
  String skColorSwatchSelected(String hex) {
    return '색상 #$hex, 선택됨';
  }

  @override
  String skBrushWidth(String width) {
    return '두께 $width';
  }

  @override
  String skBrushOpacity(int percent) {
    return '불투명도 $percent %';
  }

  @override
  String get skUndo => '실행 취소';

  @override
  String get skRedo => '다시 실행';

  @override
  String get skDeleteSelection => '선택 항목 삭제';

  @override
  String get skDuplicate => '복제';

  @override
  String get skArrange => '정렬';

  @override
  String get skZToFront => '맨 앞으로';

  @override
  String get skZForward => '앞으로';

  @override
  String get skZBackward => '뒤로';

  @override
  String get skZToBack => '맨 뒤로';

  @override
  String get skAlignAndDistribute => '정렬 및 분배';

  @override
  String get skAlignLeft => '왼쪽 맞춤';

  @override
  String get skAlignCenterX => '가로 가운데 맞춤';

  @override
  String get skAlignRight => '오른쪽 맞춤';

  @override
  String get skAlignTop => '위쪽 맞춤';

  @override
  String get skAlignMiddle => '세로 가운데 맞춤';

  @override
  String get skAlignBottom => '아래쪽 맞춤';

  @override
  String get skDistributeH => '가로 간격 균등 분배';

  @override
  String get skDistributeV => '세로 간격 균등 분배';

  @override
  String get skFitToContent => '내용에 맞추기';

  @override
  String get skZoom100 => '100 %로 확대/축소';

  @override
  String get skLayers => '레이어';

  @override
  String get skAddLayer => '레이어 추가';

  @override
  String skLayerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '요소 $count개',
      zero: '요소 없음',
    );
    return '$_temp0';
  }

  @override
  String get skHideLayer => '숨기기';

  @override
  String get skShowLayer => '표시';

  @override
  String get skLockLayer => '잠금';

  @override
  String get skUnlockLayer => '잠금 해제';

  @override
  String get skUntitled => '제목 없는 스케치';

  @override
  String skLayerName(int number) {
    return '레이어 $number';
  }

  @override
  String skFrameTitle(int number) {
    return '프레임 $number';
  }

  @override
  String get skLossyTitle => '일부 이미지를 표시할 수 없습니다';

  @override
  String skLossyMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '이미지 $count개가 없습니다',
    );
    return '$_temp0';
  }

  @override
  String skLossyDamaged(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '이미지 $count개가 손상되었습니다',
    );
    return '$_temp0';
  }

  @override
  String skLossyBoth(String first, String second) {
    return '$first, $second';
  }

  @override
  String skLossyMessage(String parts) {
    return '$parts. 그대로 저장되므로(참조와 손상된 데이터는 바뀌지 않음) 잃는 것은 없지만 계속 대체 표시로 보입니다.';
  }

  @override
  String get skLossyConfirm => '그래도 저장';

  @override
  String get skActiveLayerMissing => '활성 레이어가 더 이상 없습니다.';

  @override
  String skLayerLocked(String layer) {
    return '\"$layer\" 레이어가 잠겨 있습니다. 잠금을 해제하거나 다른 레이어를 선택해 그리세요.';
  }

  @override
  String skLayerHidden(String layer) {
    return '\"$layer\" 레이어가 숨겨져 있습니다. 표시하거나 다른 레이어를 선택해 그리세요.';
  }

  @override
  String get skSelectOneFrame => '프레임 하나와 거기에 추가할 요소를 함께 선택하세요.';

  @override
  String get skElementLocked => '이 요소는 잠겨 있습니다.';

  @override
  String get skImageMissing => '이미지가 없습니다. 대체 표시는 유지되며 아무것도 삭제되지 않았습니다.';

  @override
  String get skImageDamaged => '이미지가 손상되었습니다. 대체 표시는 유지되며 아무것도 삭제되지 않았습니다.';

  @override
  String skConnectorEnds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '연결선 끝 $count개가 없거나 연결선을 받을 수 없는 개체에 붙어 있습니다. 마지막으로 알려진 위치에 그려지고 그대로 유지됩니다.',
    );
    return '$_temp0';
  }

  @override
  String skConnectorValues(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '연결선 스타일 값 $count개는 이 버전에서 지원되지 않습니다. 기본값이 표시되고 저장할 때 원래 값이 유지됩니다.',
    );
    return '$_temp0';
  }

  @override
  String get skRejNotFound => '이 항목은 더 이상 없습니다.';

  @override
  String get skRejAlreadyExists => '같은 ID의 항목이 이미 있습니다.';

  @override
  String get skRejInsideGroup => '이 요소는 그룹 안에 있습니다. 먼저 그룹을 해제하세요.';

  @override
  String get skRejNotTopLevel => '그룹 안에 있지 않은 요소에서만 사용할 수 있습니다.';

  @override
  String get skRejConnectorsTopLevel => '연결선은 그룹 안에 넣을 수 없습니다.';

  @override
  String get skRejCannotAttach => '연결선은 도형, 텍스트, 스티커 메모, 이미지에만 붙일 수 있습니다.';

  @override
  String get skRejInvalidAnchor => '이 지점에는 연결선을 붙일 수 없습니다.';

  @override
  String get skRejNoGeometry => '이 요소에는 사용할 윤곽이 없습니다.';

  @override
  String get skRejNotALine => '직선과 화살표에서만 사용할 수 있습니다.';

  @override
  String get skRejEndpointsCoincide => '두 끝을 같은 지점에 둘 수 없습니다.';

  @override
  String get skRejNotFinite => '이 위치는 캔버스 밖입니다.';

  @override
  String get skRejWouldFlip => '도형을 0보다 작게 만들 수 없습니다.';

  @override
  String get skRejRotatedNonUniform => '회전된 요소는 비율을 유지한 채로만 크기를 바꿀 수 있습니다.';

  @override
  String get skRejFrameNotRotatable => '프레임은 회전할 수 없습니다.';

  @override
  String get skRejNotAFrame => '이 작업에는 프레임을 선택하세요.';

  @override
  String get skRejFrameInFrame => '프레임을 다른 프레임 안에 넣을 수 없습니다.';

  @override
  String get skRejAlreadyInFrame => '이 요소는 이미 프레임 안에 있습니다.';

  @override
  String get skRejNotInFrame => '이 요소는 프레임 안에 없습니다.';

  @override
  String get skRejFrameNeedsSize => '드래그하여 프레임 크기를 정하세요.';

  @override
  String get skRejNothingSelected => '먼저 항목을 선택하세요.';

  @override
  String get skRejNoExtent => '선택 항목에 크기가 없습니다.';

  @override
  String get skRejGroupNeedsTwo => '그룹으로 묶으려면 요소를 두 개 이상 선택하세요.';

  @override
  String get skRejDifferentLayers => '선택한 요소가 서로 다른 레이어에 있습니다.';

  @override
  String get skRejNotAGroup => '그룹이 아닙니다.';

  @override
  String get skRejNothingToDuplicate => '복제할 항목이 없습니다.';

  @override
  String get skRejAlignNeedsTwo => '정렬하려면 요소를 두 개 이상 선택하세요.';

  @override
  String get skRejDistributeNeedsThree => '분배하려면 요소를 세 개 이상 선택하세요.';

  @override
  String get skRejLastLayer => '마지막 레이어는 삭제할 수 없습니다.';

  @override
  String get skRejInvalid => '이 변경을 할 수 없습니다.';

  @override
  String skImportTooLarge(String size, String limit) {
    return '이미지 크기는 ${size}MB이며 한도는 ${limit}MB입니다.';
  }

  @override
  String get skImportType => '이 파일은 PNG, JPEG, WebP, GIF 이미지가 아닙니다.';

  @override
  String get skImportHeader => '이미지를 읽을 수 없습니다. 파일이 손상되었을 수 있습니다.';

  @override
  String skImportPixels(String width, String height, String limit) {
    return '이미지는 $width x $height픽셀이며 한 변의 한도는 $limit픽셀입니다.';
  }

  @override
  String get skPlaceholderMissing => '이미지 없음';

  @override
  String get skPlaceholderDamaged => '이미지 손상됨';

  @override
  String get skPlaceholderUnreadable => '이미지를 읽을 수 없음';

  @override
  String skImageNotExported(String id) {
    return '이미지를 그릴 수 없어($id) 대체 표시를 그렸습니다.';
  }

  @override
  String get skCanvasLabel => '스케치 캔버스';

  @override
  String get skTextEditorLabel => '텍스트';

  @override
  String get skThisDeviceOnly => '이 기기에만 있음';

  @override
  String get skNeedsUpdate =>
      '이 스케치는 더 새로운 LifeFlow 버전에서 저장되었습니다. 열려면 LifeFlow를 업데이트하세요. 내용은 그대로 보관됩니다.';

  @override
  String get skFileMissing => '이 스케치의 파일이 이 기기에 없거나 읽을 수 없습니다.';

  @override
  String get skReasonAutosave => '자동 저장됨';

  @override
  String get skNotSavedBanner => '저장되지 않음: 일부 이미지가 없습니다.';

  @override
  String get skExportPng => 'PNG로 내보내기';

  @override
  String get skExportSkch => 'Sketch 파일로 내보내기';

  @override
  String get skExportSizeTitle => '크기 선택';

  @override
  String skExportSize(String scale, int width, int height) {
    return '$scale× · $width × $height px';
  }

  @override
  String skExportTooBig(int limit, int side) {
    return '너무 큼: 한 변 ${side}px 또는 픽셀 ${limit}MB 초과';
  }

  @override
  String get skExportEmpty => '내보낼 내용이 없습니다: 스케치가 비어 있습니다.';

  @override
  String get skExportFailed => '내보내지 못했습니다.';

  @override
  String get skExportBigTitle => '큰 파일';

  @override
  String skExportBigBody(int mb) {
    return '이 파일은 약 ${mb}MB입니다. 메모리에서 만들어지므로 시간이 걸릴 수 있습니다. 계속할까요?';
  }

  @override
  String get skExportContinue => '내보내기';

  @override
  String skExportFileTooBig(int limit, int mb) {
    return '내보내기에는 너무 큼: 약 ${mb}MB, 최대 ${limit}MB.';
  }

  @override
  String get dataPreparingExport => '내보내기를 준비하는 중…';

  @override
  String get dataReadingFile => '파일을 읽는 중…';

  @override
  String get dataRestoring => '복원하는 중…';

  @override
  String get dataExportBigTitle => '큰 내보내기';

  @override
  String dataExportBigBody(int mb) {
    return '이 내보내기는 약 ${mb}MB입니다. 먼저 이 기기에 기록한 뒤 선택한 위치로 복사합니다. 계속할까요?';
  }

  @override
  String dataExportOverLimit(int limit, int mb) {
    return '이 내보내기는 약 ${mb}MB로 복원이 받는 ${limit}MB를 넘습니다. 저장은 할 수 있지만 이 버전에서는 복원할 수 없습니다. 계속할까요?';
  }

  @override
  String get syReviewSketch =>
      '두 기기 모두 이 그림을 변경했습니다. 최신 그림이 표시되고, 다른 하나는 충돌 사본으로 스케치 기록에 보관됩니다.';

  @override
  String get syFilesNoRoomTitle => '서버에 그림을 저장할 공간이 없습니다';

  @override
  String get syFilesNoRoomBody =>
      '서버 저장 공간이 가득 찼습니다. 스케치는 이 기기에 남아 대기하며, 나머지는 모두 동기화됩니다. 영구 삭제한 스케치는 30일 후 서버에서 사라지며, 더 큰 요금제를 쓰면 공간이 늘어납니다.';

  @override
  String get syFilesUnreachableTitle => '그림이 전송을 기다리고 있습니다';

  @override
  String get syFilesUnreachableBody =>
      '서버의 파일 저장소에 연결할 수 없었습니다. 스케치는 이 기기에 남아 다음 동기화 때 전송되며, 나머지는 모두 동기화되었습니다.';

  @override
  String get syFilesFailedTitle => '서버가 그림을 받지 않았습니다';

  @override
  String get syFilesFailedBody =>
      '아직 파일용으로 설정되지 않았을 수 있습니다. 스케치는 이 기기에 남아 대기하며, 나머지는 모두 동기화됩니다.';

  @override
  String syFilesRoom(String used) {
    return '서버의 그림: $used';
  }

  @override
  String get syFilesRoomHint => '무료 요금제는 파일을 모두 합쳐 1GB까지 저장합니다.';

  @override
  String get syFilesRoomNearlyFull =>
      '거의 가득 참: 무료 요금제는 파일을 모두 합쳐 1GB까지 저장합니다. 더 이상 필요 없는 스케치를 삭제해 공간을 확보하세요.';

  @override
  String get navGoals => '목표';

  @override
  String get navSettings => '설정';

  @override
  String get navProfiles => '프로필';

  @override
  String get habitsAdd => '습관 추가';

  @override
  String get habitsNew => '새 습관';

  @override
  String get habitsLoadError => '습관을 불러오지 못했어요.';

  @override
  String get habitsLoading => '습관 불러오는 중';

  @override
  String get habitsEmpty =>
      '습관이 아직 없어요. +로 추가하거나, 할 일 메뉴에서 \"습관과 목표…\"를 선택하세요.';

  @override
  String get habitsNoRepeat => '반복 없음';

  @override
  String habitsAddMeasurement(Object title) {
    return '$title의 측정값 추가';
  }

  @override
  String get resultsTitle => '직접 체크하는 측정 할 일';

  @override
  String get resultsHint =>
      '각 기간에 남는 결과예요. 변경 후에 끝나는 기간부터 적용되며, 이미 남은 결과는 그대로예요.';

  @override
  String get resultsTarget => '목표치로 판정';

  @override
  String get resultsTargetHint => '달성, 미달성 또는 데이터 없음.';

  @override
  String get resultsTick => '체크로 계산';

  @override
  String get resultsTickHint => '체크하면 완료, 아니면 놓침.';

  @override
  String get resultsCouldNotLoad => '이 설정을 불러오지 못했어요.';

  @override
  String get calNewAllDayEvent => '새 하루 종일 이벤트';

  @override
  String get apDragHandles => '끌기 핸들';

  @override
  String get apDragHandlesHint => '개요에서 사용해요. 끄면 행을 길게 눌러 이동해요.';

  @override
  String get apAuto => '자동';

  @override
  String get apAlways => '항상';

  @override
  String get apNever => '사용 안 함';

  @override
  String get apFont => '글꼴';

  @override
  String get apFontSystem => '시스템';

  @override
  String get apTextSize => '글자 크기';

  @override
  String apTextSizeValue(int percent) {
    return '$percent%';
  }

  @override
  String get apTextSizeHint => '기기의 글자 크기에 추가로 적용돼요.';

  @override
  String get tpTitle => '할 일';

  @override
  String get tpGone => '이 할 일은 더 이상 없어요.';

  @override
  String get tpFocus => '집중';

  @override
  String get tpTrash => '휴지통으로 이동';

  @override
  String get tpRename => '이름 변경';

  @override
  String tpUnder(Object title) {
    return '$title의 하위 할 일';
  }

  @override
  String get tpList => '목록';

  @override
  String get tpColour => '색상';

  @override
  String get tpNotes => '메모';

  @override
  String get tpNotesHint => '메모 추가';

  @override
  String get tpSaveNotes => '메모 저장';

  @override
  String get tpPlan => '계획';

  @override
  String get tpSchedule => '일정 및 리마인더';

  @override
  String get tpNotScheduled => '일정 없음';

  @override
  String get tpNotTracked => '추적 안 함';

  @override
  String get tpSubtasks => '하위 할 일';

  @override
  String get sySync => '동기화';

  @override
  String get sySyncOff => '꺼짐 · 데이터는 이 기기에만 있어요';

  @override
  String get syUpToDate => '동기화됨';

  @override
  String syUpToDateAt(Object time) {
    return '$time 동기화됨';
  }

  @override
  String get syNotSyncedYet => '아직 동기화되지 않았어요';

  @override
  String get sySyncing => '동기화하는 중…';

  @override
  String syWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '보낼 변경 $count건',
      one: '보낼 변경 1건',
    );
    return '$_temp0';
  }

  @override
  String get syOffline => '서버에 연결할 수 없어요 · 다시 시도할게요';

  @override
  String get sySignedOut => '로그아웃됨 · 동기화하려면 로그인하세요';

  @override
  String get syUpdateNeeded => '동기화를 계속하려면 LifeFlow를 업데이트하세요';

  @override
  String get syKeyChanged => '다른 기기에서 다시 설정됨 · 동기화를 껐다 켜세요';

  @override
  String get syWorkspaceGone => '동기화된 사본이 삭제되었어요';

  @override
  String get syNotYours => '이 계정으로는 이 프로필을 동기화할 수 없어요';

  @override
  String get syFailed => '동기화 실패 · 다시 시도할게요';

  @override
  String syReviewsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '검토할 변경 $count건',
      one: '검토할 변경 1건',
    );
    return '$_temp0';
  }

  @override
  String syStatusAndReviews(Object status, Object reviews) {
    return '$status · $reviews';
  }

  @override
  String get sySyncThisProfile => '이 프로필 동기화';

  @override
  String get sySyncThisProfileHint =>
      '이 계정으로 로그인한 기기들에서 이 프로필을 똑같이 유지해요. 종단 간 암호화로 서버는 데이터를 읽을 수 없어요.';

  @override
  String get syNotAvailable => '이 LifeFlow 빌드에서는 동기화를 사용할 수 없어요.';

  @override
  String get sySignInFirst => '이 프로필을 동기화하려면 계정에 로그인하세요.';

  @override
  String get syLockedProfile => '로그아웃되었어요. 이 프로필을 동기화하려면 다시 로그인하세요.';

  @override
  String get syOpenProfiles => '프로필 열기';

  @override
  String get sySyncNow => '지금 동기화';

  @override
  String get syWhenToSync => '동기화 시점';

  @override
  String get syAutomatic => '자동';

  @override
  String get syAutomaticHint => '앱을 열 때, 변경 몇 초 후, 앱이 열려 있는 동안 몇 분마다';

  @override
  String get syOnlySyncNow => '“지금 동기화”를 누를 때만';

  @override
  String get syOnlySyncNowHint => '누르기 전에는 아무것도 보내거나 받지 않아요';

  @override
  String get syUndoJoin => '참여 취소';

  @override
  String get syUndoJoinHint => '이 기기를 참여하기 전 상태로 되돌려요. 이미 보낸 내용은 다른 기기에 남아요.';

  @override
  String get syUndoJoinTitle => '참여를 취소할까요?';

  @override
  String get syUndoJoinBody =>
      '이 기기는 참여하기 전의 데이터로 돌아가고 동기화가 꺼져요. 이미 보낸 내용은 다른 기기에 남아요.';

  @override
  String get syUndo => '되돌리기';

  @override
  String get syUndone => '이 기기를 참여하기 전 상태로 되돌렸어요.';

  @override
  String get syTurnOffTitle => '동기화를 끌까요?';

  @override
  String get syTurnOffBody =>
      '이 기기는 이 프로필을 더 이상 동기화하지 않아요. 데이터는 여기에 남고, 다른 기기도 각자의 사본을 유지해요.';

  @override
  String get syTurnOff => '끄기';

  @override
  String get syTurnedOff => '동기화가 꺼졌어요. 데이터는 이 기기에 남아 있어요.';

  @override
  String get syDeleteServer => '서버에서 내 데이터 삭제';

  @override
  String get syDeleteServerHint => '동기화된 사본을 삭제해요. 이 기기의 데이터는 그대로예요.';

  @override
  String get syDeleteServerTitle => '서버에서 내 데이터를 삭제할까요?';

  @override
  String get syDeleteServerBody =>
      '서버의 암호화된 사본이 삭제되고 동기화가 꺼져요. 이 기기는 데이터를 유지해요. 다른 기기도 데이터는 유지하지만 더 이상 동기화할 수 없어요.';

  @override
  String get syDelete => '삭제';

  @override
  String get syDeleted => '서버에서 내 데이터를 삭제했어요.';

  @override
  String get syUpdateTitle => 'LifeFlow 업데이트';

  @override
  String get syUpdateBody =>
      '다른 기기가 더 최신 LifeFlow를 사용하고 있어요. 이 기기는 변경 사항을 계속 보내지만, 업데이트하기 전에는 최신 변경 사항을 받을 수 없어요.';

  @override
  String get syKeyChangedTitle => '동기화가 다시 설정되었어요';

  @override
  String get syKeyChangedBody =>
      '다른 기기에서 새 키로 동기화를 다시 설정했어요. 여기서 동기화를 끄고, 새 복구 키나 암호문으로 다시 켜세요.';

  @override
  String get syWorkspaceGoneTitle => '동기화된 사본이 삭제되었어요';

  @override
  String get syWorkspaceGoneBody =>
      '이 프로필의 동기화된 사본이 서버에서 삭제되었어요. 여기서 동기화를 끄세요. 다시 켜면 새 동기화 사본이 만들어져요.';

  @override
  String get syReviewsTitle => '검토할 변경';

  @override
  String get syNoReviews => '검토할 항목이 없어요.';

  @override
  String get syReviewChanged => '두 기기에서 변경되었어요. 더 최근 변경을 유지했어요.';

  @override
  String get syReviewDeleted =>
      '한 기기에서 삭제하고 다른 기기에서 편집했어요. 편집 내용과 함께 휴지통에 있어요. 되살리려면 휴지통에서 복원하세요.';

  @override
  String get syReviewUnreadable => '이 버전의 LifeFlow에서 읽을 수 없는 변경이에요.';

  @override
  String get syKeptValue => '유지됨';

  @override
  String get syOtherValue => '다른 변경';

  @override
  String get syEmptyValue => '(비어 있음)';

  @override
  String get syKeepThis => '이걸 유지';

  @override
  String get syTakeOther => '다른 걸 사용';

  @override
  String get syDismiss => '확인';

  @override
  String syRecordKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'task': '할 일',
        'event': '이벤트',
        'taskList': '목록',
        'calendar': '캘린더',
        'schedule': '일정',
        'reminder': '리마인더',
        'exception': '한 번의 변경',
        'goal': '목표',
        'milestone': '마일스톤',
        'goalLink': '목표 연결',
        'focusSession': '집중 세션',
        'periodResult': '습관 결과',
        'workspaceSettings': '설정',
        'document': '문서',
        'documentRevision': '문서 버전',
        'documentLink': '문서 링크',
        'aiSession': '어시스턴트 세션',
        'aiMessage': '어시스턴트 메시지',
        'aiProposal': '어시스턴트 제안',
        'sketch': '스케치',
        'other': '항목',
      },
    );
    return '$_temp0';
  }

  @override
  String syRecordOf(Object kind, Object title) {
    return '$kind: $title';
  }

  @override
  String get syTurnOnTitle => '동기화 켜기';

  @override
  String get syChecking => '계정을 확인하는 중…';

  @override
  String get syTryAgain => '다시 시도';

  @override
  String get syProtectTitle => '데이터를 어떻게 보호할까요?';

  @override
  String get syProtectBody =>
      '데이터는 전송되기 전에 이 기기에서 암호화돼요. 다른 기기에서 열려면 아래 중 하나가 필요해요. 잃어버리면 동기화된 사본을 열 수 없어요. 저희도 열 수 없어요.';

  @override
  String get syUseRecoveryKey => '복구 키(권장)';

  @override
  String get syUseRecoveryKeyHint => '자동으로 만들어지는 24개 단어예요. 적어 두거나 저장하세요.';

  @override
  String get syUsePassphrase => '암호문';

  @override
  String get syUsePassphraseHint => '직접 정하는 긴 문장으로, 12자 이상이에요.';

  @override
  String get syYourRecoveryKey => '내 복구 키';

  @override
  String get syRecoveryKeyBody =>
      '이 24개 단어를 순서대로 적거나 파일로 저장해서 안전한 곳에 보관하세요. 다른 기기를 동기화할 때 필요해요.';

  @override
  String get syRecoveryKeyQr => '복구 키 QR 코드';

  @override
  String get sySaveToFile => '파일로 저장';

  @override
  String get sySaved => '저장했어요.';

  @override
  String get syRecoveryKeyFileHeader =>
      'LifeFlow 복구 키. 안전하게 보관하세요. 이 키와 계정이 있으면 누구나 동기화된 데이터를 읽을 수 있어요.';

  @override
  String get syNext => '다음';

  @override
  String get syBack => '뒤로';

  @override
  String get syConfirmKeyTitle => '복구 키 확인';

  @override
  String syConfirmKeyBody(int first, int second) {
    return '복구 키의 $first번째와 $second번째 단어를 입력하세요.';
  }

  @override
  String syWordN(int n) {
    return '$n번째 단어';
  }

  @override
  String get syTurnOn => '동기화 켜기';

  @override
  String get syChoosePassphrase => '암호문 정하기';

  @override
  String get syPassphrase => '암호문';

  @override
  String get syRepeatPassphrase => '암호문 다시 입력';

  @override
  String get syPassphraseHint =>
      '12자 이상이어야 해요. 관련 없는 단어 몇 개를 조합하면 기억하기 쉽고 추측하기 어려워요.';

  @override
  String get syPassphrasesDiffer => '두 암호문이 같지 않아요.';

  @override
  String get syJoinTitle => '동기화된 데이터에 참여';

  @override
  String get syJoinBody => '이 계정은 이미 다른 기기에서 동기화하고 있어요. 데이터를 잠금 해제하세요:';

  @override
  String get syRecoveryKey => '복구 키';

  @override
  String get syRecoveryKeyHint => '공백으로 구분된 24개 단어';

  @override
  String get syJoinWhat => '이 기기에 이미 있는 데이터는 어떻게 할까요?';

  @override
  String get syJoinMerge => '동기화된 데이터에 추가(권장)';

  @override
  String get syJoinMergeHint => '이 기기의 데이터와 계정의 데이터를 모두 유지해요.';

  @override
  String get syJoinReplace => '동기화된 데이터만 사용';

  @override
  String get syJoinReplaceHint => '이 기기의 데이터를 먼저 파일로 저장한 뒤 교체해요. 되돌릴 수 있어요.';

  @override
  String get syJoin => '참여';

  @override
  String get syTurnedOn => '동기화가 켜졌어요.';

  @override
  String get syJoined => '이제 이 기기가 계정과 동기화돼요.';

  @override
  String get syExportSaved => '이 기기의 이전 데이터를 파일로 저장했어요.';

  @override
  String get syExportNotSaved =>
      '이 기기의 이전 데이터를 파일로 저장하지 못했어요. 참여는 여전히 취소할 수 있어요.';

  @override
  String syProblem(String problem) {
    String _temp0 = intl.Intl.selectLogic(
      problem,
      {
        'offline': '서버에 연결할 수 없어요. 연결을 확인하고 다시 시도하세요.',
        'signedOut': '로그아웃되었어요. 프로필에서 다시 로그인하세요.',
        'notYours': '이 계정으로는 이 프로필을 동기화할 수 없어요.',
        'recoveryKeyNotConfirmed': '단어가 일치하지 않아요. 해당 위치의 단어를 확인하세요.',
        'recoveryKeyInvalid': '올바른 복구 키가 아니에요.',
        'wrongRecoveryKey': '이 복구 키로는 이 계정의 데이터를 열 수 없어요.',
        'wrongPassphrase': '이 암호문으로는 이 계정의 데이터를 열 수 없어요.',
        'passphraseTooShort': '12자 이상으로 입력하세요.',
        'passphraseTooCommon': '너무 흔한 암호문이에요. 다른 것을 선택하세요.',
        'alreadyOn': '동기화가 이미 켜져 있어요.',
        'notOn': '동기화가 꺼져 있어요.',
        'nothingToUndo': '되돌릴 내용이 없어요.',
        'reviewGone': '이미 처리되었거나 해당 항목이 없어요.',
        'other': '문제가 발생했어요. 다시 시도하세요.',
      },
    );
    return '$_temp0';
  }

  @override
  String get spSpaces => '스페이스';

  @override
  String get spPersonal => '개인';

  @override
  String get spNewSpace => '새 스페이스…';

  @override
  String get spJoinSpace => '코드로 참여…';

  @override
  String spChooseSpace(String name) {
    return '스페이스: $name';
  }

  @override
  String get spUnnamed => '공유 스페이스';

  @override
  String spRole(String role) {
    String _temp0 = intl.Intl.selectLogic(
      role,
      {
        'owner': '소유자',
        'editor': '편집자',
        'viewer': '뷰어',
        'other': '멤버',
      },
    );
    return '$_temp0';
  }

  @override
  String spPeople(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n명',
      one: '1명',
    );
    return '$_temp0';
  }

  @override
  String get spViewOnly => '보기 전용';

  @override
  String get spLeftCopy => '읽기 전용 사본: 더 이상 이 스페이스의 멤버가 아니에요';

  @override
  String get spLeftExport => '더 이상 이 스페이스의 멤버가 아니에요. 사본을 내보낸 뒤 삭제하세요.';

  @override
  String spBarLabel(String name, String details) {
    return '$name, $details. 스페이스 상세 정보';
  }

  @override
  String get spSpaceName => '스페이스 이름';

  @override
  String get spCreate => '만들기';

  @override
  String get spCreated => '스페이스가 준비되었어요. 상세 정보에서 누군가를 초대하세요.';

  @override
  String get spJoinTitle => '스페이스 참여';

  @override
  String get spJoinHint => '받은 코드 또는 lifeflow://join/ 링크';

  @override
  String get spJoinNameHint => '스페이스의 다른 사람들에게 보일 이름';

  @override
  String get spJoinNameNeeded => '이름을 입력하세요. 스페이스의 다른 사람들이 이 이름으로 알아봐요.';

  @override
  String get spLook => '확인';

  @override
  String spInvitedAs(String role) {
    return '$role(으)로 초대되었어요.';
  }

  @override
  String get spJoinApproveNote =>
      '참여를 요청하면 소유자가 승인해요. 그때까지는 스페이스의 내용이 보이지 않아요.';

  @override
  String get spJoinAtOnceNote => '참여하면 바로 들어가요.';

  @override
  String get spRulesTitle => '스페이스 규칙';

  @override
  String spLeaveRuleText(String rule) {
    String _temp0 = intl.Intl.selectLogic(
      rule,
      {
        'disappear': '나가거나 제거되면 스페이스가 내 기기에서 사라져요.',
        'disappearWithExport':
            '나가거나 제거되면 먼저 사본을 내보낼 수 있어요. 그 후 스페이스가 내 기기에서 사라져요.',
        'keepReadOnly': '나가거나 제거되어도 있던 내용의 읽기 전용 사본이 남아요.',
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
        'ownerOnly': '소유자만 스페이스를 내보낼 수 있어요.',
        'everyMember': '모든 멤버가 스페이스를 내보낼 수 있어요.',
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
        'approve': '소유자가 참여자를 승인해요.',
        'joinAtOnce': '코드로 바로 참여해요.',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String get spCannotEnforce =>
      'LifeFlow는 이 규칙을 지키지만, 스페이스에 있는 동안은 누구나 모든 내용을 읽을 수 있고 스크린샷을 찍거나 직접 복사할 수 있어요.';

  @override
  String get spJoin => '참여';

  @override
  String get spAskedToJoin => '참여를 요청했어요. 소유자가 승인하면 들어갈 수 있어요.';

  @override
  String get spJoined => '스페이스에 참여했어요.';

  @override
  String spProblem(String problem) {
    String _temp0 = intl.Intl.selectLogic(
      problem,
      {
        'notSignedIn': '먼저 계정에 로그인하세요(프로필).',
        'syncOff': '먼저 동기화를 켜세요(설정 → 동기화). 스페이스의 키를 함께 전달해요.',
        'offline': '서버에 연결할 수 없어요. 연결을 확인하고 다시 시도하세요.',
        'notAllowed': '이 스페이스에서의 역할로는 할 수 없어요.',
        'noSuchInvitation': '올바르지 않은 코드예요. 이미 사용되었거나 취소되었거나 만료되었어요.',
        'alreadyMember': '이미 이 스페이스의 멤버예요.',
        'spaceFull': '이 스페이스는 이미 멤버가 10명이에요.',
        'tooManySpaces': '이미 10개의 스페이스에 참여하고 있어요.',
        'ownerMustHandOver': '나가기 전에 다른 사람을 소유자로 지정하세요.',
        'changedSinceShown': '보는 사이에 내용이 바뀌었어요. 다시 확인하세요.',
        'cannotMove': '이동할 수 없어요.',
        'exportNotAllowed': '스페이스의 내보내기 규칙상 내보낼 수 없어요.',
        'other': '문제가 발생했어요. 다시 시도하세요.',
      },
    );
    return '$_temp0';
  }

  @override
  String get spDetails => '스페이스 상세 정보';

  @override
  String get spRename => '스페이스 이름 변경';

  @override
  String get spYourName => '이 스페이스에서의 내 이름';

  @override
  String get spYourNameHint => '다른 멤버에게 표시돼요';

  @override
  String get spMembers => '멤버';

  @override
  String get spWaiting => '참여 요청';

  @override
  String get spApprove => '승인';

  @override
  String get spTurnDown => '거절';

  @override
  String get spRemove => '스페이스에서 제거';

  @override
  String spRemoveConfirm(String name) {
    return '$name님을 제거할까요? 더 이상 스페이스를 열 수 없어요. 기기에 남는 내용은 스페이스의 나가기 규칙을 따라요.';
  }

  @override
  String spMakeRole(String role) {
    return '$role(으)로 변경';
  }

  @override
  String get spHandOver => '소유자로 지정';

  @override
  String spHandOverConfirm(String name) {
    return '$name님을 소유자로 지정할까요? 나는 편집자가 돼요.';
  }

  @override
  String spYou(String name) {
    return '$name(나)';
  }

  @override
  String get spSomeone => '멤버';

  @override
  String spMemberActions(String name) {
    return '$name 작업';
  }

  @override
  String get spInvite => '초대하기';

  @override
  String get spInviteRole => '역할';

  @override
  String get spInviteKind => '참여 방식';

  @override
  String get spInviteApprove => '참여자를 직접 승인';

  @override
  String get spInviteAtOnce => '바로 참여';

  @override
  String get spInviteAtOnceWarning =>
      '코드가 사용되기 전에 이 코드를 받은 사람은 누구나 참여할 수 있어요. 초대할 사람에게만 보내세요.';

  @override
  String get spInviteMake => '초대 만들기';

  @override
  String get spInviteReady => '메신저 등으로 이 초대를 보내세요';

  @override
  String get spInviteCode => '코드';

  @override
  String get spInviteLink => '링크';

  @override
  String get spCopy => '복사';

  @override
  String get spCopied => '복사했어요.';

  @override
  String get spInviteQr => '초대 QR 코드';

  @override
  String get spInviteOnce => '한 명만 사용할 수 있고 7일간 유효해요.';

  @override
  String get spOpenInvitations => '진행 중인 초대';

  @override
  String spInvitationLine(String role, String kind, String date) {
    return '$role · $kind · $date까지';
  }

  @override
  String get spCancelInvitation => '초대 취소';

  @override
  String get spRules => '규칙';

  @override
  String get spRuleLeave => '누군가 나갈 때';

  @override
  String spRuleLeaveOption(String rule) {
    String _temp0 = intl.Intl.selectLogic(
      rule,
      {
        'disappear': '스페이스가 사라짐',
        'disappearWithExport': '먼저 내보내기 가능',
        'keepReadOnly': '읽기 전용 사본 유지',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String get spRuleExport => '내보낼 수 있는 사람';

  @override
  String spRuleExportOption(String rule) {
    String _temp0 = intl.Intl.selectLogic(
      rule,
      {
        'ownerOnly': '소유자만',
        'everyMember': '모든 멤버',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String get spRuleInvite => '기본 초대 방식';

  @override
  String spRulesChanged(String name) {
    return '소유자가 $name의 규칙을 변경했어요.';
  }

  @override
  String get spGotIt => '확인했어요';

  @override
  String get spExport => '사본 내보내기';

  @override
  String get spExported => '저장했어요.';

  @override
  String get spLeave => '스페이스 나가기';

  @override
  String spLeaveConfirm(String name) {
    return '$name에서 나갈까요?';
  }

  @override
  String get spDelete => '모두를 위해 스페이스 삭제';

  @override
  String spDeleteConfirm(String name) {
    return '모두를 위해 $name을(를) 삭제할까요? 더 이상 아무도 열 수 없어요.';
  }

  @override
  String get spForget => '이 사본 삭제';

  @override
  String get spMoveTo => '스페이스로 이동…';

  @override
  String get spMoveOut => '개인으로 이동…';

  @override
  String get spPickSpace => '어느 스페이스로 이동할까요?';

  @override
  String spMoveTitle(String name) {
    return '$name(으)로 이동할까요?';
  }

  @override
  String spMoveBody(String name) {
    return '$name의 모든 멤버에게 다음이 보여요:';
  }

  @override
  String get spMoveOutBody => '스페이스에서 나가요. 다른 멤버에게는 삭제된 것과 같아요. 이동하는 항목:';

  @override
  String get spMoveNotes => '메모';

  @override
  String get spMoveDates => '날짜와 반복';

  @override
  String spMoveMore(int n) {
    return '외 $n개';
  }

  @override
  String get spMoveStays => '리마인더와 추적 기록은 내게 남아요.';

  @override
  String get spMove => '이동';

  @override
  String get spMoved => '이동했어요.';

  @override
  String spCannotMove(String reason) {
    return '이동할 수 없어요: $reason';
  }

  @override
  String get spAssignedTo => '담당자';

  @override
  String get spNobody => '없음';

  @override
  String get spAssignedToMe => '내게 할당됨';

  @override
  String spChangedBy(String name, String time) {
    return '$name 변경, $time';
  }

  @override
  String get spSpaceDetails => '상세 정보';

  @override
  String get spNoSpaces => '이 빌드에서는 스페이스를 사용할 수 없어요.';

  @override
  String get spSyncNow => '지금 동기화';

  @override
  String get navDocuments => '문서';

  @override
  String get docNew => '새 문서';

  @override
  String get docNewSub => '새 하위 문서';

  @override
  String get docTitleLabel => '제목';

  @override
  String get docUntitled => '제목 없음';

  @override
  String get docSearchHint => '문서와 할 일 검색';

  @override
  String get docEmpty => '문서가 아직 없어요. +로 추가한 뒤 문서에서 [[를 입력해 다른 문서를 연결하세요.';

  @override
  String get docTrash => '휴지통';

  @override
  String get docTrashEmpty => '휴지통이 비어 있어요.';

  @override
  String get docLoading => '문서 불러오는 중';

  @override
  String get docCouldNotLoad => '문서를 불러오지 못했어요.';

  @override
  String docNoResults(String query) {
    return '“$query”에 대한 결과가 없어요.';
  }

  @override
  String get docResultsDocuments => '문서';

  @override
  String get docResultsTasks => '할 일';

  @override
  String get docMoveUnder => '하위로 이동…';

  @override
  String get docPickParent => '하위로 이동';

  @override
  String get docTopLevel => '최상위';

  @override
  String get docHistory => '기록';

  @override
  String get docLinkItem => '할 일 또는 목표에 연결…';

  @override
  String get docSaved => '저장됨';

  @override
  String get docSaving => '저장하는 중…';

  @override
  String get docUnsaved => '아직 저장되지 않음';

  @override
  String get docViewOnly => '보기 전용';

  @override
  String get docTitleEdit => '제목 편집';

  @override
  String get docTitleDone => '제목 편집 완료';

  @override
  String get docStopReading => '소리 내어 읽기 중지';

  @override
  String get docLinksMenu => '백링크와 연결된 항목';

  @override
  String get docInTrash => '이 문서는 휴지통에 있어요. 변경하려면 복원하세요.';

  @override
  String get docUnreadable =>
      '이 문서를 표시할 수 없어요. 더 최신 버전의 LifeFlow에서 작성되었거나 손상되었어요. 기록에 열리는 버전이 있을 수 있어요.';

  @override
  String get docGone => '이 문서는 더 이상 없어요.';

  @override
  String get docBacklinks => '백링크';

  @override
  String get docNoBacklinks => '이 문서를 가리키는 문서 링크가 아직 없어요.';

  @override
  String get docLinked => '연결됨';

  @override
  String get docNoLinked => '할 일, 이벤트, 목표에 연결되지 않았어요.';

  @override
  String docLinksSummary(int backlinks, int linked) {
    String _temp0 = intl.Intl.pluralLogic(
      backlinks,
      locale: localeName,
      other: '백링크 $backlinks개',
      one: '백링크 1개',
      zero: '백링크 없음',
    );
    String _temp1 = intl.Intl.pluralLogic(
      linked,
      locale: localeName,
      other: '연결 $linked개',
      one: '연결 1개',
      zero: '연결된 항목 없음',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get docUnlink => '연결 해제';

  @override
  String docRevision(int version) {
    return '버전 $version';
  }

  @override
  String get docReasonSave => '저장됨';

  @override
  String get docReasonConflict => '두 기기의 변경에서 보존됨';

  @override
  String get docReasonRestore => '이전 버전 복원됨';

  @override
  String docRevisionMeta(String reason, String when, String who) {
    return '$reason · $when · $who';
  }

  @override
  String get docByYou => '나';

  @override
  String docOnDevice(String who, String device) {
    return '$who, $device';
  }

  @override
  String get docRestoreVersion => '이 버전 복원';

  @override
  String get docRestored => '새 버전으로 복원했어요.';

  @override
  String get docVersionUnreadable => '이 버전을 표시할 수 없어요.';

  @override
  String get docLinkPickerTitle => '문서에 연결';

  @override
  String get docLinkPickerHint => '문서 찾기';

  @override
  String docCreateNamed(String title) {
    return '“$title” 만들기';
  }

  @override
  String docLinkInTrash(String title) {
    return '“$title”은(는) 휴지통에 있어요. 열려면 복원하세요.';
  }

  @override
  String get docLinkMissing => '이 링크가 가리키는 문서가 없어요.';

  @override
  String docLinkCopied(String url) {
    return '주소를 복사했어요: $url';
  }

  @override
  String get docAttach => '파일 첨부';

  @override
  String docFileTooLarge(String size) {
    return '이 파일이 $size보다 커요.';
  }

  @override
  String get docFileNotKept => '파일을 보관하지 못했어요.';

  @override
  String docFileElsewhere(String name, String size) {
    return '다른 기기에 있음 · $name · $size';
  }

  @override
  String docFileUnreadable(String name) {
    return '읽을 수 없음 · $name';
  }

  @override
  String docFileHere(String name, String size) {
    return '$name · $size';
  }

  @override
  String get docFileSaveCopy => '사본 저장';

  @override
  String docFileSaved(String name) {
    return '$name의 사본을 저장했어요.';
  }

  @override
  String docTrashed(String title) {
    return '“$title”과(와) 하위 문서가 휴지통에 있어요.';
  }

  @override
  String get docItemDocuments => '문서';

  @override
  String get docPickItemTitle => '할 일 또는 목표에 연결';

  @override
  String get docPickItemHint => '할 일 찾기';

  @override
  String get docGoalsHeader => '목표';

  @override
  String docItemType(String type) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'task': '할 일',
        'event': '이벤트',
        'goal': '목표',
        'other': '항목',
      },
    );
    return '$_temp0';
  }

  @override
  String get docItemMissing => '더 이상 없음';

  @override
  String get docItemTrashed => '휴지통에 있음';

  @override
  String get docItemDone => '완료';

  @override
  String get docItemCancelled => '취소됨';

  @override
  String get docPlaceholder => '여기에 입력하세요. [[를 입력하면 문서를 연결해요.';

  @override
  String get docToolParagraph => '텍스트';

  @override
  String get docToolHeading1 => '제목 1';

  @override
  String get docToolHeading2 => '제목 2';

  @override
  String get docToolHeading3 => '제목 3';

  @override
  String get docToolBullet => '글머리 기호 목록';

  @override
  String get docToolNumbered => '번호 목록';

  @override
  String get docToolTodo => '체크리스트';

  @override
  String get docToolQuote => '인용';

  @override
  String get docToolCode => '코드 블록';

  @override
  String get docToolBold => '굵게';

  @override
  String get docToolItalic => '기울임';

  @override
  String get docToolUnderline => '밑줄';

  @override
  String get docToolStrike => '취소선';

  @override
  String get docToolInlineCode => '코드';

  @override
  String get docToolLink => '문서에 연결';

  @override
  String get docToolIndent => '들여쓰기';

  @override
  String get docToolOutdent => '내어쓰기';

  @override
  String get docToolUndo => '실행 취소';

  @override
  String get docToolRedo => '다시 실행';

  @override
  String get docChangedElsewhere =>
      '작성하는 동안 다른 기기에서도 이 문서가 변경되었어요. 두 버전 모두 기록에 있어요.';

  @override
  String get docOpenAgain => '다시 열기';

  @override
  String pdfOpen(String name) {
    return '$name 열기';
  }

  @override
  String get pdfFind => 'PDF에서 찾기';

  @override
  String get pdfFindHint => '찾기';

  @override
  String pdfMatchOf(int index, int count) {
    return '$index/$count';
  }

  @override
  String get pdfNoMatches => '일치하는 항목 없음';

  @override
  String pdfMatchCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개 일치',
      one: '1개 일치',
    );
    return '$_temp0';
  }

  @override
  String get pdfFinding => '찾는 중…';

  @override
  String get pdfPreviousMatch => '이전 항목';

  @override
  String get pdfNextMatch => '다음 항목';

  @override
  String get pdfCloseFind => '찾기 닫기';

  @override
  String get pdfZoomIn => '확대';

  @override
  String get pdfZoomOut => '축소';

  @override
  String get pdfPreviousPage => '이전 페이지';

  @override
  String get pdfNextPage => '다음 페이지';

  @override
  String pdfPageOf(int page, int count) {
    return '$count페이지 중 $page페이지';
  }

  @override
  String get pdfCopy => '선택한 텍스트 복사';

  @override
  String get pdfCopied => '선택한 텍스트를 복사했어요.';

  @override
  String get pdfCopyNotAllowed => '이 PDF는 텍스트 복사를 허용하지 않아요.';

  @override
  String get pdfPasswordTitle => '비밀번호';

  @override
  String pdfPasswordPrompt(String name) {
    return '“$name”은(는) 비밀번호로 보호되어 있어요.';
  }

  @override
  String get pdfPasswordWrong => '비밀번호가 맞지 않아요. 다시 시도하세요.';

  @override
  String get pdfPasswordOpen => '열기';

  @override
  String get pdfNeedsPassword => '이 PDF는 비밀번호가 있어야 열 수 있어요.';

  @override
  String get pdfCannotOpen => '이 PDF를 열 수 없어요. 손상되었을 수 있어요.';

  @override
  String get pdfTryAgain => '다시 시도';

  @override
  String get docResultsFiles => 'PDF 파일';

  @override
  String docFileHitTitle(String name, int page) {
    return '$name, $page페이지';
  }

  @override
  String docFileHitIn(String title) {
    return '“$title”에서';
  }

  @override
  String get docReadAloud => '소리 내어 읽기';

  @override
  String get ttsPlay => '읽기';

  @override
  String get ttsPause => '일시정지';

  @override
  String get ttsClose => '읽기 중지';

  @override
  String get ttsPrevious => '이전 문장';

  @override
  String get ttsNext => '다음 문장';

  @override
  String ttsSentenceOf(int n, int count) {
    return '$count개 문장 중 $n번째';
  }

  @override
  String get ttsSpeed => '속도';

  @override
  String ttsSpeedValue(String speed) {
    return '$speed×';
  }

  @override
  String get ttsVoice => '음성';

  @override
  String ttsVoiceItem(String name, String locale) {
    return '$name ($locale)';
  }

  @override
  String ttsLanguage(String language) {
    String _temp0 = intl.Intl.selectLogic(
      language,
      {
        'vi': '베트남어',
        'en': '영어',
        'other': '이 언어',
      },
    );
    return '$_temp0';
  }

  @override
  String ttsNoVoiceFor(String language) {
    return '이 기기에는 $language 음성이 없어요. 다른 음성을 선택할 수 있어요.';
  }

  @override
  String get ttsAddVoiceWindows =>
      '추가하려면 Windows 설정 → 시간 및 언어 → 음성 → 음성 추가로 이동하세요.';

  @override
  String get ttsAddVoiceAndroid =>
      '추가하려면 Android 설정 → 텍스트 음성 변환 출력에서 음성 엔진(예: Google 음성 서비스)의 음성 데이터를 설치하세요.';

  @override
  String get ttsNoVoices => '이 기기에는 소리 내어 읽을 음성이 없어요.';

  @override
  String get ttsNothingToRead => '이 문서에는 읽을 텍스트가 없어요.';

  @override
  String get ttsCouldNotRead => '음성이 멈췄어요. 이 문장을 읽지 못했어요.';

  @override
  String get ttsLoading => '음성을 찾는 중…';

  @override
  String get aiAssistant => '어시스턴트';

  @override
  String get aiPlanMyDay => '하루 계획하기';

  @override
  String get aiFixConflicts => '충돌 해결';

  @override
  String get aiPlanThisDay => '어시스턴트와 이 날 계획하기';

  @override
  String get aiAskAssistant => '어시스턴트에게 질문';

  @override
  String aiDayLabel(String date) {
    return '날짜: $date';
  }

  @override
  String get aiChangeDay => '날짜 변경';

  @override
  String get aiYourNote => '덧붙일 내용이 있나요? (선택)';

  @override
  String get aiWorking => '어시스턴트가 작업 중이에요…';

  @override
  String get aiStop => '중지';

  @override
  String get aiApprove => '승인';

  @override
  String get aiApproveAll => '모두 승인';

  @override
  String get aiDismiss => '닫기';

  @override
  String get aiRegenerate => '다시 생성';

  @override
  String get aiStatusProposed => '제안됨';

  @override
  String get aiStatusApplied => '적용됨';

  @override
  String get aiStatusStale => '오래됨: 이후에 변경된 내용이 있어요';

  @override
  String get aiStatusFailed => '적용하지 못했어요';

  @override
  String get aiStatusDismissed => '닫음';

  @override
  String get aiNothingChangesUntil => '승인하기 전에는 아무것도 바뀌지 않아요.';

  @override
  String get aiNothingToPlan => '그날 시간이 정해지지 않은 미완료 할 일이 없어요.';

  @override
  String get aiNoConflicts => '그날은 충돌이 없어요.';

  @override
  String get aiNothingPlaced => '어시스턴트가 배치한 항목이 없어요.';

  @override
  String get aiDeclinedNoEngine => '먼저 모델을 설정하세요: 설정 → 어시스턴트.';

  @override
  String get aiDeclinedPrivacy => '이 데이터를 받도록 허용한 모델이 없어서 아무것도 보내지 않았어요.';

  @override
  String get aiDeclinedSpace => '어시스턴트는 내 개인 스페이스에서만 작동해요.';

  @override
  String get aiFailNotReady => '모델이 준비되지 않았어요. 설정 → 어시스턴트를 확인하세요.';

  @override
  String get aiFailUnauthorized => '제공업체가 키를 거부했어요.';

  @override
  String get aiFailRateLimited => '제공업체가 잠시 기다려 달라고 해요. 나중에 다시 시도하세요.';

  @override
  String get aiFailNetwork => '제공업체에 연결되지 않아요.';

  @override
  String get aiFailCap => '월간 토큰 한도를 넘게 되므로 보내지 않았어요.';

  @override
  String get aiFailRefused => '모델이 답변을 거부했어요.';

  @override
  String get aiFailMalformed => '모델의 답변을 읽을 수 없어요. 다시 시도하세요.';

  @override
  String get aiFailStopped => '중지됨.';

  @override
  String aiFailOther(String reason) {
    return '문제가 발생했어요: $reason';
  }

  @override
  String aiUnplaced(String names) {
    return '그날 들어갈 자리가 없어요: $names';
  }

  @override
  String aiViaDevice(String model) {
    return '이 기기 · $model';
  }

  @override
  String aiViaCloud(String model) {
    return '클라우드 · $model';
  }

  @override
  String get aiConsentTitle => '클라우드 모델로 보낼까요?';

  @override
  String get aiConsentBody =>
      '이 항목들은 비공개예요. 동의하는 경우에만, 이번 요청에 한해 클라우드 모델로 보내요.';

  @override
  String get aiConsentWaiting => '동의 대기 중';

  @override
  String get aiConsentLeftOut => '보내지 않음(허용되지 않음)';

  @override
  String get aiConsentSend => '보내기';

  @override
  String get aiConsentWithout => '이 항목 제외하고 보내기';

  @override
  String get aiClassPublic => '공개';

  @override
  String get aiClassPersonal => '개인';

  @override
  String get aiClassConfidential => '비공개';

  @override
  String get aiClassRestricted => '건강 또는 기밀';

  @override
  String get aiHistory => '기록';

  @override
  String get aiNoHistory => '대화가 아직 없어요.';

  @override
  String get navArchive => '보관함';

  @override
  String get navTrash => '휴지통';

  @override
  String get shelfArchive => '보관';

  @override
  String get shelfInside => '안에 든 항목 보기';

  @override
  String get shelfUnarchive => '보관 해제';

  @override
  String shelfArchived(String title) {
    return '“$title”을(를) 보관했어요';
  }

  @override
  String shelfUnarchived(String title) {
    return '“$title”을(를) 되돌렸어요';
  }

  @override
  String get shelfArchiveEmpty =>
      '보관된 항목이 없어요. 끝난 항목을 보관하세요. 삭제되지 않고 따로 치워 둬요.';

  @override
  String get shelfTrashEmpty => '휴지통이 비어 있어요.';

  @override
  String get shelfAll => '전체';

  @override
  String get shelfTasks => '할 일';

  @override
  String get shelfLists => '목록';

  @override
  String get shelfEvents => '이벤트';

  @override
  String get shelfDocuments => '문서';

  @override
  String shelfContents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '외 $count개',
      one: '외 1개',
    );
    return '$_temp0';
  }

  @override
  String shelfIn(String place) {
    return '$place에 있음';
  }

  @override
  String shelfWhenArchived(String date) {
    return '$date 보관됨';
  }

  @override
  String shelfWhenTrashed(String date) {
    return '$date 휴지통으로 이동됨';
  }

  @override
  String get shelfMoveToTrash => '휴지통으로 이동';

  @override
  String get shelfRestore => '복원';

  @override
  String shelfRestored(String title) {
    return '“$title”을(를) 복원했어요';
  }

  @override
  String get shelfDeleteForever => '영구 삭제';

  @override
  String get shelfDeleteTitle => '영구 삭제할까요?';

  @override
  String shelfDeleteBody(String title) {
    return '“$title”과(와) 딸린 항목이 이 기기와 다른 기기에서 영구 삭제돼요. 되돌릴 수 없어요.';
  }

  @override
  String get shelfDeletedForever => '영구 삭제했어요';

  @override
  String get shelfEmptyTrash => '휴지통 비우기';

  @override
  String shelfEmptyTrashBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '항목 $count개가',
      one: '항목 1개가',
    );
    return '휴지통의 $_temp0 이 기기와 다른 기기에서 영구 삭제돼요. 되돌릴 수 없어요.';
  }

  @override
  String shelfTrashEmptied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '항목 $count개를 영구 삭제했어요',
      one: '항목 1개를 영구 삭제했어요',
    );
    return '$_temp0';
  }

  @override
  String get shelfKeepFor => '휴지통 항목 보관 기간';

  @override
  String get shelfKeepHelp => '이 기간이 지나면 영구 삭제돼요.';

  @override
  String shelfDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days일',
      one: '1일',
    );
    return '$_temp0';
  }

  @override
  String get shelfNever => '휴지통을 비울 때까지';

  @override
  String get shelfShowScheduled => '캘린더와 타임라인에 보관된 항목 표시';

  @override
  String get shelfShowScheduledHelp =>
      '일정이 있는 보관된 할 일과 이벤트가 그 자리에 그대로 표시돼요. 끄면 숨겨져요.';

  @override
  String get navAssistant => '어시스턴트';

  @override
  String get aiChatHint => '계획과 문서에 대해 묻거나 변경을 요청하세요';

  @override
  String get aiChatSend => '보내기';

  @override
  String get aiNewChat => '새 대화';

  @override
  String get aiChatIntro =>
      '모든 스페이스의 할 일, 이벤트, 문서에 대해 물어보세요. 어시스턴트는 개인 스페이스의 할 일에 대한 변경도 제안할 수 있어요. 승인하기 전에는 아무것도 바뀌지 않아요.';

  @override
  String get aiNotAvailable => '이 버전의 앱에서는 어시스턴트를 사용할 수 없어요.';

  @override
  String get aiSettingsMenu => '어시스턴트 설정';

  @override
  String get aiYou => '나';

  @override
  String get aiDeleteSession => '대화 삭제';

  @override
  String get aiSessionDeleted => '대화를 휴지통으로 옮겼어요';

  @override
  String get aiAskTitle => '이 문서에 대해 질문';

  @override
  String get aiAskHint => '질문';

  @override
  String get aiAsk => '질문';

  @override
  String get aiSettingsHint => '이 기기의 모델, 클라우드 모델, 계획 시간대';

  @override
  String get aiLocalModels => '이 기기의 모델';

  @override
  String get aiRecommended => '추천';

  @override
  String get aiSlowHere => '이 기기에서는 느려요: 권장하지 않아요';

  @override
  String aiModelFacts(String size, String license, String memory) {
    return '$size · $license · 메모리 약 ${memory}GB';
  }

  @override
  String get aiDownload => '다운로드';

  @override
  String aiDownloading(int percent) {
    return '다운로드하는 중… $percent%';
  }

  @override
  String get aiUse => '사용';

  @override
  String get aiInUse => '사용 중';

  @override
  String get aiDelete => '삭제';

  @override
  String get aiOwnFile => '내 파일';

  @override
  String get aiUseModelFile => '모델 파일(GGUF) 사용';

  @override
  String get aiModelFilePath => 'GGUF 파일 경로';

  @override
  String get aiSlowWarningTitle => '휴대폰에서는 로컬 모델이 느려요';

  @override
  String get aiSlowWarningBody =>
      '휴대폰에서는 가장 작은 모델도 불러오는 데 약 2분, 답변마다 최대 몇 분이 걸려요. 여기서는 내 키로 쓰는 클라우드 모델이 더 잘 맞아요. 그래도 다운로드할까요?';

  @override
  String get aiDownloadAnyway => '그래도 다운로드';

  @override
  String aiDownloadBody(String size) {
    return '$size를 다운로드해요. 가능하면 Wi-Fi를 사용하세요.';
  }

  @override
  String get aiPreferred => '먼저 시도';

  @override
  String get aiEngineDevice => '이 기기의 모델';

  @override
  String get aiEngineCloud => '클라우드 모델';

  @override
  String get aiCloud => '클라우드 모델';

  @override
  String get aiCloudOn => '클라우드 모델 사용';

  @override
  String get aiCloudOnHint =>
      '기본값은 꺼짐이에요. 비공개 항목은 동의한 경우에만 보내며, 건강 데이터는 절대 보내지 않아요.';

  @override
  String get aiProvider => '제공업체';

  @override
  String get aiAddress => '주소(https://…)';

  @override
  String get aiKey => 'API 키';

  @override
  String get aiKeySaved => '이 제공업체의 키가 저장되어 있어요';

  @override
  String get aiNoKey => '이 제공업체의 키가 저장되어 있지 않아요';

  @override
  String get aiSaveKey => '키 저장';

  @override
  String get aiForgetKey => '키 삭제';

  @override
  String get aiModel => '모델';

  @override
  String get aiLoadModels => '모델 불러오기';

  @override
  String get aiCap => '월간 토큰 한도(비우면 제한 없음)';

  @override
  String aiUsed(int count) {
    return '이번 달 토큰 $count개 사용';
  }

  @override
  String get aiHours => '하루 계획 시간대';

  @override
  String get aiFrom => '시작';

  @override
  String get aiTo => '종료';

  @override
  String get aiLanguage => '계획 언어';

  @override
  String get aiLangVi => 'Tiếng Việt';

  @override
  String get aiLangEn => 'English';

  @override
  String get aiSaved => '저장됨';

  @override
  String aiModelsFailed(String reason) {
    return '모델을 불러오지 못했어요: $reason';
  }

  @override
  String aiDownloadFailed(String reason) {
    return '다운로드하지 못했어요: $reason';
  }

  @override
  String get aiNotGguf => 'GGUF 모델 파일이 아니에요.';

  @override
  String get extraOtherTimes => '다른 시간';

  @override
  String get extraNone => '다른 시간 없음';

  @override
  String get extraAdd => '다른 시간 추가…';

  @override
  String extraAddTitle(String title) {
    return '$title의 다른 시간';
  }

  @override
  String extraChangeTitle(String title) {
    return '$title의 이 시간 변경';
  }

  @override
  String get extraChange => '이 시간 변경…';

  @override
  String get extraEditRepeat => '이 반복 편집…';

  @override
  String get extraRemove => '이 시간 삭제';

  @override
  String get extraRemoveAll => '이 시간 모두 삭제';

  @override
  String extraRemoveTooltip(String what) {
    return '$what 삭제';
  }

  @override
  String get extraAnother => '다른 시간';

  @override
  String get extraMove => '이 시간 이동…';

  @override
  String get extraUndoChange => '이 시간의 변경 취소';

  @override
  String aiTerms(String provider) {
    return '$provider의 데이터 사용 방식(이용약관)';
  }

  @override
  String get aiTermsCopied => '링크를 복사했어요. 브라우저에서 여세요';

  @override
  String get calScheduleEvent => '여기에 이벤트 일정 잡기…';

  @override
  String get calPickEvent => '어떤 이벤트의 일정을 잡을까요?';

  @override
  String get calFilterTitle => '제목으로 필터링';

  @override
  String get calNoTasks => '할 일이 아직 없어요.';

  @override
  String get calNoEvents => '일정을 잡을 이벤트가 없어요. 취소된 이벤트는 먼저 취소를 해제해야 해요.';

  @override
  String get calNoMatch => '일치하는 항목이 없어요.';

  @override
  String spSpaceNow(String name) {
    return '스페이스: $name';
  }

  @override
  String get spCollapse => '스페이스 접기';

  @override
  String get docToolColor => '글자 색';

  @override
  String get docToolHighlight => '하이라이트';

  @override
  String get docColorNone => '색상 없음';

  @override
  String get docHighlightNone => '하이라이트 없음';

  @override
  String get colRed => '빨강';

  @override
  String get colOrange => '주황';

  @override
  String get colGreen => '초록';

  @override
  String get colBlue => '파랑';

  @override
  String get colPurple => '보라';

  @override
  String get colGrey => '회색';

  @override
  String get colYellow => '노랑';

  @override
  String get colPink => '분홍';

  @override
  String get docKeepReading => '계속 읽기';

  @override
  String get docAdd => '추가';

  @override
  String get language => '언어';

  @override
  String get languageSystem => '시스템 언어';

  @override
  String get languageSystemHint =>
      'LifeFlow가 지원하면 이 기기의 언어를 사용하고, 지원하지 않으면 영어를 사용해요.';

  @override
  String get languageChoose => '언어 선택';

  @override
  String get languageNote => '앱의 일부는 아직 번역되지 않아 영어로 표시돼요.';

  @override
  String get docViewAs => '보기 방식';

  @override
  String get docViewList => '목록';

  @override
  String get docViewGrid => '격자';

  @override
  String docSubCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '하위 문서 $count개',
      one: '하위 문서 1개',
    );
    return '$_temp0';
  }

  @override
  String get docGridUp => '한 단계 위로';

  @override
  String get docGridFolderEmpty => '여기에는 하위 문서가 없어요.';

  @override
  String docCardLabel(String title, String date) {
    return '$title, $date';
  }

  @override
  String get docAddPdf => 'PDF 추가';

  @override
  String get docAddPdfHint => '파일이 들어 있는 문서';

  @override
  String docNotPdf(String name) {
    return '$name은(는) PDF 파일이 아니에요.';
  }

  @override
  String get docPdfNotAttached => '문서는 만들었지만 PDF를 넣지 못했어요.';

  @override
  String get docOpenLinked => '열기';

  @override
  String get docPreviewEmpty => '이 문서는 비어 있어요.';

  @override
  String get docPreviewMore => '문서가 이어져요.';

  @override
  String get docPreviewOpenHint => '전체를 읽으려면 문서를 열거나 여기서 계속 읽으세요.';

  @override
  String get spExpand => '스페이스 펼치기';

  @override
  String get calDoneReopens => '완료됨 · 일정을 잡으면 다시 열려요';

  @override
  String get calCancelledEvent => '취소됨 · 먼저 취소를 해제하세요';
}
