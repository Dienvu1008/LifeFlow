// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get profiles => '档案';

  @override
  String get couldNotLoadProfiles => '无法加载档案。';

  @override
  String get profilesOnThisDevice => '此设备上的档案';

  @override
  String get active => '当前';

  @override
  String get signInToOpen => '登录后打开';

  @override
  String get switchLabel => '切换';

  @override
  String deleteValue(Object value) {
    return '删除“$value”？';
  }

  @override
  String get cancel => '取消';

  @override
  String get deleteProfile => '删除档案';

  @override
  String get loadingProfiles => '正在加载档案';

  @override
  String deleteValue2(Object value) {
    return '删除$value';
  }

  @override
  String get appearance => '外观';

  @override
  String get system => '跟随系统';

  @override
  String get light => '浅色';

  @override
  String get dark => '深色';

  @override
  String get settings => '设置';

  @override
  String get tasks => '任务';

  @override
  String get movingATaskWithSubtasksTo => '将含子任务的任务移到回收站时';

  @override
  String get keptSubtasksMoveUpOneLevel => '保留的子任务会上移一级。';

  @override
  String get thisSettingCouldNotBeLoaded => '无法加载此设置。';

  @override
  String get askEveryTime => '每次询问';

  @override
  String get moveTheSubtasksToTheTrash => '子任务一并移到回收站';

  @override
  String get keepTheSubtasks => '保留子任务';

  @override
  String get about => '关于';

  @override
  String get openSourceLicenses => '开源许可';

  @override
  String get theLicensesOfTheSoftwareLifeflow => '构建 LifeFlow 所用软件的许可证。';

  @override
  String get calendar => '日历';

  @override
  String get theseSettingsCouldNotBeLoaded => '无法加载这些设置。';

  @override
  String get weekStartsOn => '每周起始日';

  @override
  String get monday => '星期一';

  @override
  String get sunday => '星期日';

  @override
  String get newMonthlyRepeatsInAMonth => '新的每月重复遇到没有该日期的月份时';

  @override
  String get forExampleThe31stInApril => '例如 4 月 31 日。已有的重复保持原有选择。';

  @override
  String get skipThatMonth => '跳过该月';

  @override
  String get useTheLastDayOfThe => '使用该月最后一天';

  @override
  String get mostItemsInOneView => '单个视图最多项目数';

  @override
  String settingMaxOccurrences(Object maxOccurrences) {
    return '$maxOccurrences';
  }

  @override
  String get longestRangeInDays => '最长范围（天）';

  @override
  String settingMaxWindowDays(Object maxWindowDays) {
    return '$maxWindowDays';
  }

  @override
  String get reminders => '提醒';

  @override
  String get theReminderStatusCouldNotBe => '无法读取提醒状态。';

  @override
  String get thisDeviceDoesNotShowReminders => '此设备不显示提醒。';

  @override
  String get notificationsAreOffForLifeflow => 'LifeFlow 的通知已关闭';

  @override
  String get turnLifeflowOnInYourSystem => '请在系统通知设置中开启 LifeFlow，以便显示提醒。';

  @override
  String get remindersWillNotShowUntilYou => '允许后才会显示提醒。';

  @override
  String get allow => '允许';

  @override
  String get remindersAreOn => '提醒已开启';

  @override
  String get remindersMayArriveAFewMinutes => '提醒可能会延迟几分钟';

  @override
  String get allowExactRemindersToGetThem => '允许精确提醒，即可准时收到。';

  @override
  String get save => '保存';

  @override
  String fromMinToMax(Object min, Object max) {
    return '范围：$min 至 $max';
  }

  @override
  String get account => '账号';

  @override
  String get signOut => '退出登录';

  @override
  String get signIn => '登录';

  @override
  String get signInIsNotConfiguredIn => '此版本未配置登录。';

  @override
  String get signOut2 => '退出登录？';

  @override
  String get moveYourDataToThisAccount => '将数据移到此账号？';

  @override
  String get newSpace => '新建空间';

  @override
  String get moveMyData => '移动我的数据';

  @override
  String get orUseEmail => '或使用邮箱';

  @override
  String get signingIn => '正在登录';

  @override
  String get email => '邮箱';

  @override
  String get password => '密码';

  @override
  String get yourData => '数据';

  @override
  String get exportThisProfile => '导出此档案';

  @override
  String get restoreFromAFile => '从文件恢复';

  @override
  String get undoLastRestore => '撤销上次恢复';

  @override
  String get exportThisProfile2 => '导出此档案？';

  @override
  String get exportLabel => '导出';

  @override
  String get thisFileDiffersFromThisProfile => '此文件与此档案不同';

  @override
  String restoreOnlyInFile(Object onlyInFile) {
    return '仅在文件中：$onlyInFile';
  }

  @override
  String restoreOnlyOnDevice(Object onlyOnDevice) {
    return '仅在此设备上：$onlyOnDevice';
  }

  @override
  String get overwriteEverything => '全部覆盖';

  @override
  String get merge => '合并';

  @override
  String get useTheNewerVersion => '使用较新的版本';

  @override
  String get addWhatIsOnlyInThe => '添加仅在文件中的内容';

  @override
  String get someSubtasksWouldNotFit => '部分子任务无法放入';

  @override
  String get keepThisDeviceSParents => '保留此设备上的父任务';

  @override
  String get ok => '确定';

  @override
  String get aFocusSessionIsRunning => '专注正在进行';

  @override
  String get endItFirstOnlyOneSession => '请先结束它：同一时间只能进行一个专注。';

  @override
  String get openIt => '打开';

  @override
  String get endTheSession => '结束专注？';

  @override
  String get keepGoing => '继续';

  @override
  String get pomodoro => '番茄钟';

  @override
  String get stopwatch => '秒表';

  @override
  String get countsUpUntilYouEndIt => '持续正向计时，直到结束。';

  @override
  String get start => '开始';

  @override
  String get focus => '专注';

  @override
  String get timeIsUp => '时间到';

  @override
  String get paused => '已暂停';

  @override
  String focusedValue(Object value) {
    return '已专注 $value';
  }

  @override
  String get end => '结束';

  @override
  String get cancelTheSession => '取消专注？';

  @override
  String get nothingIsRecorded => '不会记录任何内容。';

  @override
  String get keepIt => '保留';

  @override
  String get cancelIt => '取消专注';

  @override
  String get cancelSession => '取消专注';

  @override
  String get yourStopwatchIsStillRunning => '秒表仍在计时';

  @override
  String get endNow => '立即结束';

  @override
  String get resume => '继续';

  @override
  String get yourPomodoroEndedWhileLifeflowWas => 'LifeFlow 关闭期间，番茄钟已结束';

  @override
  String get discard => '放弃';

  @override
  String get countUntilNow => '计到现在';

  @override
  String get countUntilItEnded => '计到结束时';

  @override
  String get aFocusSessionCouldNotBe => '无法恢复专注';

  @override
  String get minutes => '分钟';

  @override
  String get close => '关闭';

  @override
  String get endFocus => '结束专注';

  @override
  String get changeAClosedPeriod => '修改已关闭的周期？';

  @override
  String get changeIt => '修改';

  @override
  String habitPageTitle(Object taskTitle) {
    return '习惯与目标：$taskTitle';
  }

  @override
  String get couldNotLoadThisTask => '无法加载此任务。';

  @override
  String get thisTaskNoLongerExists => '此任务已不存在。';

  @override
  String get trackAsAHabit => '作为习惯追踪';

  @override
  String get eachPeriodIsSavedAsDone => '每个周期记录为完成或未完成（设有目标时为达成）。';

  @override
  String get habitsUsuallyRepeat => '习惯通常需要重复';

  @override
  String get withoutARepeatThisHabitHas => '不重复时，此习惯只有一个周期。';

  @override
  String get everyDay => '每天';

  @override
  String get addATargetToMeasureProgress => '添加目标以衡量进度。';

  @override
  String get iTickIt => '由我勾选';

  @override
  String get fromMeasurements => '来自测量值';

  @override
  String get add => '添加';

  @override
  String get noRunningPeriod => '没有进行中的周期';

  @override
  String get addAPastValue => '添加过往数值';

  @override
  String get noEndedPeriodsYet => '还没有已结束的周期。';

  @override
  String get noMeasurementsYet => '还没有测量值。';

  @override
  String get correct => '更正…';

  @override
  String get withdraw => '撤回';

  @override
  String get theDayItCountsFor => '计入的日期';

  @override
  String get target => '目标值';

  @override
  String get loading => '正在加载';

  @override
  String get removeTarget => '移除目标值';

  @override
  String get currentStreak => '当前连续天数';

  @override
  String get last30Days => '近 30 天';

  @override
  String get allTime => '全部时间';

  @override
  String labelValue(Object label, Object value) {
    return '$label：$value';
  }

  @override
  String measurementActions(Object value, Object value2) {
    return '数值 $value（共 $value2）的操作';
  }

  @override
  String get correctTheValue => '更正数值';

  @override
  String get value2 => '数值';

  @override
  String get noteOptional => '备注（可选）';

  @override
  String get typeLabel => '类型';

  @override
  String get unit => '单位';

  @override
  String get eachPeriodCountsThe => '每个周期统计';

  @override
  String get goals => '目标';

  @override
  String get archived => '已归档';

  @override
  String get trash => '回收站';

  @override
  String get couldNotLoadTheGoals => '无法加载目标。';

  @override
  String get restore => '恢复';

  @override
  String get edit => '编辑…';

  @override
  String get markAsDone => '标记为已完成';

  @override
  String get markAsActive => '标记为进行中';

  @override
  String get archive => '归档';

  @override
  String get unarchive => '取消归档';

  @override
  String get moveToTrash => '移到回收站';

  @override
  String get thisGoalIsInTheTrash => '此目标在回收站中或已不存在。';

  @override
  String get archivedUnarchiveItToChangeIt => '已归档：取消归档后才能修改。';

  @override
  String get withMilestonesProgressCountsTheMilestones =>
      '设有里程碑时，进度按已勾选的里程碑计算。';

  @override
  String get noMilestonesWithoutThemProgressComes => '没有里程碑时，进度来自关联的任务和习惯。';

  @override
  String dueValue(Object value) {
    return '截止 $value';
  }

  @override
  String get remove => '移除';

  @override
  String get addMilestone => '添加里程碑';

  @override
  String get nothingLinkedYet => '还没有关联内容。';

  @override
  String get linkATaskOrHabit => '关联任务或习惯';

  @override
  String get linkAnEvent => '关联日程';

  @override
  String goalsForTitle(Object title) {
    return '$title 的目标';
  }

  @override
  String get noGoalsYetAddOneIn => '还没有目标。请在“目标”标签页中添加。';

  @override
  String twoPartsDot(Object value, Object value2) {
    return '$value · $value2';
  }

  @override
  String get goal => '目标';

  @override
  String get project => '项目';

  @override
  String get newGoalOrProject => '新建目标或项目';

  @override
  String get loadingGoals => '正在加载目标';

  @override
  String progressValue(Object value) {
    return '进度：$value';
  }

  @override
  String actionsForTitle(Object title) {
    return '$title 的操作';
  }

  @override
  String actionsForTheMilestoneTitle(Object title) {
    return '里程碑 $title 的操作';
  }

  @override
  String clearLabel(Object label) {
    return '清除$label';
  }

  @override
  String get title => '标题';

  @override
  String get descriptionOptional => '描述（可选）';

  @override
  String get targetDate => '目标日期';

  @override
  String get due => '截止';

  @override
  String goalTrashedKeepsItems(Object title) {
    return '“$title”已移到回收站。其任务和日程已保留。';
  }

  @override
  String eventSavedRemindersFailed(Object value) {
    return '日程已保存，但提醒未能保存：$value';
  }

  @override
  String get eventMovedToTheTrash => '日程已移到回收站。';

  @override
  String get allDayAllDayEventsNever => '全天。全天日程不算作时间重叠。';

  @override
  String get noCalendar => '无日历';

  @override
  String get undo => '撤销';

  @override
  String get locationOptional => '地点（可选）';

  @override
  String schedulePageTitle(Object taskTitle) {
    return '安排：$taskTitle';
  }

  @override
  String get removeSchedule => '移除安排';

  @override
  String get calendars => '日历';

  @override
  String get couldNotLoadTheCalendars => '无法加载日历。';

  @override
  String get noCalendarsYetEventsCanAlso => '还没有日历。日程也可以不属于任何日历。';

  @override
  String moveNameToTheTrash(Object name) {
    return '将“$name”移到回收站？';
  }

  @override
  String get itsEventsStayWithoutACalendar => '其中的日程会保留，但不再属于任何日历。';

  @override
  String get newCalendar => '新建日历';

  @override
  String editName(Object name) {
    return '编辑$name';
  }

  @override
  String get editCalendar => '编辑日历';

  @override
  String moveNameToTheTrash2(Object name) {
    return '将$name移到回收站';
  }

  @override
  String get name => '名称';

  @override
  String get timeZone => '时区';

  @override
  String get repeat => '重复';

  @override
  String get every => '每';

  @override
  String get withNoDayChosenItRepeats => '未选择日期时，按起始日的星期重复。';

  @override
  String get lastDate => '截止日期';

  @override
  String get thisDevice => '此设备';

  @override
  String get custom => '自定义…';

  @override
  String get atADateAndTime => '指定日期和时间…';

  @override
  String get addReminder => '添加提醒';

  @override
  String get setADateToBeReminded => '设置日期后，才能提前提醒。';

  @override
  String get remindBefore => '提前提醒';

  @override
  String labelTime(Object label) {
    return '$label时间';
  }

  @override
  String removeLabelTime(Object label) {
    return '移除$label时间';
  }

  @override
  String removeLabel(Object label) {
    return '移除$label';
  }

  @override
  String get number => '数量';

  @override
  String get times => '次数';

  @override
  String get search => '搜索';

  @override
  String get remindAt => '提醒时间';

  @override
  String get openNavigationMenu => '打开导航菜单';

  @override
  String storageWarningMessage(Object message) {
    return '存储警告。$message';
  }

  @override
  String restoreInBothDifferent(Object differing, Object newerInFile) {
    return '两边都有但不同：$differing（文件中较新：$newerInFile）';
  }

  @override
  String get restoreOverwriteHint => '此档案将与文件完全一致。仅存在于此设备的项目会移到回收站。';

  @override
  String get restoreMergeHint => '保留此设备的数据，并从文件中选取下面所选的内容。';

  @override
  String get restoreNewerHint => '两边都有的项目，保留最近修改的一份。';

  @override
  String get restoreUndoHint => '当前数据会保留，之后可以撤销此次恢复。';

  @override
  String focusEndQuestion(Object duration) {
    return '已专注 $duration。保存会记录工作时长，但不会完成任务。';
  }

  @override
  String get timeIsUpLower => '时间到';

  @override
  String focusBarLabel(Object what, Object time) {
    return '专注：$what，$time。打开';
  }

  @override
  String focusBarLabelPaused(Object what, Object time) {
    return '专注：$what，$time，已暂停。打开';
  }

  @override
  String focusBarText(Object time, Object what) {
    return '$time · $what';
  }

  @override
  String focusBarTextPaused(Object time, Object what) {
    return '$time · $what · 已暂停';
  }

  @override
  String focusOverdueContent(Object title, Object minutes) {
    return '$title：$minutes 分钟。要如何保存？';
  }

  @override
  String focusUnrecoverableContent(Object reason) {
    return '它按存储时的样子保留，且未记录任何内容（$reason）。可以开始新的专注。';
  }

  @override
  String get eventRepeatHint => '此处的更改会应用到该日程的每次重复。如只想更改某一次，请在日历中使用该次的操作。';

  @override
  String get closedPeriodContent => '此周期已结束，结果已保存。更改将按当时的目标值判定，并会留下记录。';

  @override
  String goalUnlink(Object item) {
    return '取消关联$item';
  }

  @override
  String get goalUnlinkItem => '项目';

  @override
  String drawerProfileLabel(Object name) {
    return '档案：$name。打开档案';
  }

  @override
  String drawerProfileLabelWithStatus(Object name, Object status) {
    return '档案：$name，$status。打开档案';
  }

  @override
  String get ovEmpty => '还没有任务。点击 + 按钮添加第一个。';

  @override
  String get ovLoading => '正在加载任务';

  @override
  String get ovLoadError => '无法加载任务。';

  @override
  String get ovNotInAList => '不在任何列表中';

  @override
  String get ovAddMenu => '添加';

  @override
  String get ovCloseAddMenu => '关闭添加菜单';

  @override
  String get ovAddTask => '添加任务';

  @override
  String get ovNewList => '新建列表';

  @override
  String get ovNewEvent => '新建日程';

  @override
  String get ovNewTask => '新建任务';

  @override
  String get ovNewSubtask => '新建子任务';

  @override
  String get ovRenameTask => '重命名任务';

  @override
  String get ovRenameList => '重命名列表';

  @override
  String get ovRename => '重命名';

  @override
  String get ovFocus => '专注…';

  @override
  String get ovSchedule => '安排…';

  @override
  String get ovHabitAndTarget => '习惯与目标…';

  @override
  String get ovGoals => '目标…';

  @override
  String get ovAddSubtask => '添加子任务';

  @override
  String get ovAddEvent => '添加日程';

  @override
  String get ovColour => '颜色…';

  @override
  String get ovMoveUp => '上移';

  @override
  String get ovMoveDown => '下移';

  @override
  String get ovIndent => '设为上一项任务的子任务';

  @override
  String get ovOutdent => '上移一级';

  @override
  String get ovMoveToList => '移到列表…';

  @override
  String get ovMoveToListTitle => '移到列表';

  @override
  String get ovNoList => '无列表';

  @override
  String get ovColourTitle => '颜色';

  @override
  String get ovNoColour => '无颜色';

  @override
  String get ovColorRed => '红色';

  @override
  String get ovColorOrange => '橙色';

  @override
  String get ovColorAmber => '琥珀色';

  @override
  String get ovColorOlive => '橄榄色';

  @override
  String get ovColorGreen => '绿色';

  @override
  String get ovColorTeal => '青绿色';

  @override
  String get ovColorCyan => '青色';

  @override
  String get ovColorBlue => '蓝色';

  @override
  String get ovColorIndigo => '靛蓝色';

  @override
  String get ovColorPurple => '紫色';

  @override
  String get ovColorPink => '粉色';

  @override
  String get ovColorBrown => '棕色';

  @override
  String ovComplete(Object title) {
    return '完成$title';
  }

  @override
  String ovMarkNotDone(Object title) {
    return '标记为未完成：$title';
  }

  @override
  String ovDoneFromMeasurements(Object title) {
    return '已按测量值完成：$title';
  }

  @override
  String ovExpand(Object title) {
    return '展开$title';
  }

  @override
  String ovCollapse(Object title) {
    return '收起$title';
  }

  @override
  String ovDragHandle(Object title) {
    return '拖动$title以移动';
  }

  @override
  String ovListTrashed(Object title) {
    return '“$title”及其任务和日程已移到回收站。';
  }

  @override
  String ovColourSwatch(Object name) {
    return '$name';
  }

  @override
  String ovEventLabel(Object title) {
    return '日程：$title';
  }

  @override
  String ovItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 项',
      one: '1 项',
      zero: '空',
    );
    return '$_temp0';
  }

  @override
  String get tlTimeline => '时间线';

  @override
  String get tlGoToToday => '回到今天';

  @override
  String get tlAllDay => '全天';

  @override
  String get tlNothingPlanned => '还没有安排。你安排的任务和日程会显示在这里。';

  @override
  String get tlNothingThisDay => '没有安排。';

  @override
  String get tlShowMonth => '显示月历';

  @override
  String get tlHideMonth => '隐藏月历';

  @override
  String get tlTruncated => '未显示全部内容';

  @override
  String get tlTruncatedHint => '项目数超过了“设置 → 日历”中的上限。';

  @override
  String get tlLoading => '正在加载时间线';

  @override
  String tlOverdue(int count) {
    return '已逾期（$count）';
  }

  @override
  String get tlShowOverdue => '显示已逾期任务';

  @override
  String get tlHideOverdue => '隐藏已逾期任务';

  @override
  String tlDayHeader(Object relative, Object date) {
    return '$relative · $date';
  }

  @override
  String get calDay => '日';

  @override
  String get calWeek => '周';

  @override
  String get calMonth => '月';

  @override
  String get calYear => '年';

  @override
  String get calGoToToday => '回到今天';

  @override
  String get calPrevious => '上一个';

  @override
  String get calNext => '下一个';

  @override
  String get calZoomIn => '放大';

  @override
  String get calZoomOut => '缩小';

  @override
  String get calShowNight => '显示夜间时段';

  @override
  String get calHideNight => '隐藏夜间时段';

  @override
  String calNightFold(Object from, Object to) {
    return '$from–$to 已隐藏。显示';
  }

  @override
  String get calOpenTimeline => '打开时间线';

  @override
  String get calMore => '更多';

  @override
  String get moreOptions => '更多选项';

  @override
  String get calManageCalendars => '管理日历';

  @override
  String get calNewEvent => '新建日程';

  @override
  String get calNewTask => '新建任务';

  @override
  String get calScheduleTask => '在此安排任务…';

  @override
  String calSlotTitle(Object date, Object time) {
    return '$date $time';
  }

  @override
  String get calPickTask => '安排哪个任务？';

  @override
  String get calNoUnscheduled => '所有未完成任务都已有安排。';

  @override
  String get calNow => '现在';

  @override
  String get calLoading => '正在加载日历';

  @override
  String get calLoadError => '无法加载日历。';

  @override
  String calDayItems(Object date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 项',
      one: '1 项',
      zero: '没有安排',
    );
    return '$date，$_temp0';
  }

  @override
  String calAllDayMore(int count) {
    return '+$count';
  }

  @override
  String get calNightHours => '夜间时段';

  @override
  String get calNightHoursHint => '在日视图和周视图中隐藏，直到你选择显示。';

  @override
  String calNightFrom(Object time) {
    return '从 $time';
  }

  @override
  String calNightTo(Object time) {
    return '到 $time';
  }

  @override
  String get navOverview => '概览';

  @override
  String get navTimeline => '时间线';

  @override
  String get navCalendar => '日历';

  @override
  String get navHabits => '习惯';

  @override
  String get navFocus => '专注';

  @override
  String get fsToday => '今天';

  @override
  String get fsLast7 => '最近 7 天';

  @override
  String get fsAllTime => '全部';

  @override
  String fsSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 次专注',
      one: '1 次专注',
      zero: '没有专注',
    );
    return '$_temp0';
  }

  @override
  String get fsLast14 => '最近 14 天';

  @override
  String get fsByTask => '按任务';

  @override
  String get fsNoTask => '无任务的专注';

  @override
  String get fsGoneTask => '已删除的任务';

  @override
  String fsLastDay(String date) {
    return '最近：$date';
  }

  @override
  String get fsEmpty => '还没有计入任何专注。用计时器按钮开始一次，结束时保存即可。';

  @override
  String get fsStart => '开始专注';

  @override
  String fsHoursMinutes(int hours, int minutes) {
    return '$hours 小时 $minutes 分钟';
  }

  @override
  String fsMinutes(int minutes) {
    return '$minutes 分钟';
  }

  @override
  String get fsLessThanMinute => '不到一分钟';

  @override
  String fsDayBar(String day, String time) {
    return '$day：$time';
  }

  @override
  String get fsTaskSection => '此任务的专注';

  @override
  String get fsTaskNone => '此任务还没有计入专注。';

  @override
  String fsTaskSummary(String time, String sessions) {
    return '$time · $sessions';
  }

  @override
  String fsTaskAverage(String time) {
    return '平均每次 $time';
  }

  @override
  String get fsRecent => '最近的专注';

  @override
  String continueWithProvider(String provider) {
    return '使用 $provider 继续';
  }

  @override
  String get createAccount => '创建账户';

  @override
  String get createAccountButton => '创建账户';

  @override
  String get forgotPassword => '忘记密码?';

  @override
  String get yourName => '你的名字';

  @override
  String get confirmPassword => '确认密码';

  @override
  String get newPassword => '新密码';

  @override
  String passwordHint(int count) {
    return '至少 $count 个字符';
  }

  @override
  String passwordTooShort(int count) {
    return '请至少使用 $count 个字符。';
  }

  @override
  String get passwordsDiffer => '两次输入的密码不一致。';

  @override
  String get enterValidEmail => '请输入有效的电子邮件地址。';

  @override
  String get emailCodeTitle => '输入验证码';

  @override
  String codeSentConfirm(String email) {
    return '我们已向 $email 发送 6 位验证码以确认新账户。如果该邮箱已有账户,则不会收到验证码:请登录或重置其密码。';
  }

  @override
  String codeSentReset(String email) {
    return '如果 $email 有账户,用于设置新密码的 6 位验证码正在发送。';
  }

  @override
  String get checkSpam => '没有收到?请查看垃圾邮件文件夹,或重新发送验证码。';

  @override
  String get emailCode => '6 位验证码';

  @override
  String get enterSixDigits => '请输入邮件中的 6 位数字。';

  @override
  String get sendNewCode => '重新发送验证码';

  @override
  String get newCodeSent => '新的验证码正在发送。';

  @override
  String get confirmAndSignIn => '确认并登录';

  @override
  String get resetPasswordTitle => '重置密码';

  @override
  String get resetPasswordIntro => '请输入账户的电子邮件。我们会发送验证码,让你设置新密码。';

  @override
  String get sendCode => '发送验证码';

  @override
  String get savePasswordAndSignIn => '保存并登录';

  @override
  String get passwordChanged => '密码已更改。你已登录。';

  @override
  String get accountCreated => '账户已创建。你已登录。';

  @override
  String get authWrongCode => '验证码错误或已过期。请重新发送。';

  @override
  String get authTooMany => '尝试次数过多。请几分钟后再试。';

  @override
  String get authWeakPassword => '此密码太弱。请使用更长的密码,包含字母和数字。';

  @override
  String get authAccountExists => '该邮箱已有账户。请登录或重置其密码。';

  @override
  String get authInvalidEmail => '无法使用此电子邮件地址。';

  @override
  String get apCompleteButton => '项目上的完成复选框';

  @override
  String get apCompleteButtonHint => '在概览、时间线和日历中。关闭后：在项目的选项菜单中标记为已完成。';

  @override
  String get itMarkCompleted => '标记为已完成';

  @override
  String get itMarkNotCompleted => '标记为未完成';

  @override
  String tpColourFromRoot(String title) {
    return '与 $title 相同';
  }

  @override
  String get placeSection => '地点';

  @override
  String get placeNameHint => '例如：A 栋';

  @override
  String get placeDetail => '详细信息';

  @override
  String get placeDetailHint => '例如：B 门，10 楼，1016 室';

  @override
  String get placePoint => '地图位置';

  @override
  String get placePointHint => '粘贴地图链接，或输入 21.0285, 105.8542';

  @override
  String placeFound(String point) {
    return '地图位置：$point';
  }

  @override
  String get placeNotFound => '这段文字中没有地图位置。请粘贴地图链接或两个数字。';

  @override
  String get placeReadShortLink => '读取这个短链接';

  @override
  String get placeShortLinkFailed => '无法读取这个短链接。请在浏览器中打开并复制完整地址。';

  @override
  String get placeAdd => '添加地点';

  @override
  String get placeEdit => '更改地点';

  @override
  String get placeRemove => '移除';

  @override
  String get placeOpenMap => '在地图中打开';

  @override
  String get linksSection => '链接';

  @override
  String get linkAdd => '添加链接';

  @override
  String get linkEdit => '更改链接';

  @override
  String get linkRemove => '移除链接';

  @override
  String get linkUrl => '网址';

  @override
  String get linkTitle => '标题（可选）';

  @override
  String get linkInvalid => '请输入网址，例如 https://example.com。';

  @override
  String get linkOpenFailed => '无法打开。';

  @override
  String get docLinkOne => '关联文档';

  @override
  String docUnlinkFrom(String title) {
    return '取消关联 $title';
  }

  @override
  String get clSection => '清单';

  @override
  String clForDate(String date) {
    return '$date 的清单';
  }

  @override
  String get clForThisTime => '这一次的清单';

  @override
  String get clAddHint => '添加一项';

  @override
  String get clAdd => '添加';

  @override
  String get clEdit => '修改此项';

  @override
  String clRemove(String text) {
    return '删除 $text';
  }

  @override
  String clTick(String text) {
    return '勾选 $text';
  }

  @override
  String clUntick(String text) {
    return '取消勾选 $text';
  }

  @override
  String clProgress(int done, int total) {
    return '$done/$total';
  }

  @override
  String get clPerTimeHint => '每一次分别勾选：请在时间线或日历中打开某一次。在这里的修改适用于每一次。';

  @override
  String get clOwnNote => '这一次有自己的清单。';

  @override
  String get clFollowNote => '任务的清单，为这一次勾选。在这里的修改只适用于这一次。';

  @override
  String get clEmptyOwn => '这一次的清单是空的。';

  @override
  String get clCopyEarlier => '复制之前某一次的清单…';

  @override
  String get clEarlierTitle => '复制哪个清单？';

  @override
  String get clNoEarlier => '还没有其他一次有自己的清单。';

  @override
  String get clAnotherTime => '另一次';

  @override
  String clItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 项',
    );
    return '$_temp0';
  }

  @override
  String get clMenu => '清单操作';

  @override
  String clTooMany(int max) {
    return '清单最多 $max 项。';
  }

  @override
  String get filesSection => '文件';

  @override
  String get filesAdd => '添加文件或图片';

  @override
  String get filesRemove => '移除文件';

  @override
  String filesAlready(String name) {
    return '$name 已在这里。';
  }

  @override
  String filesElsewhere(String size) {
    return '$size · 在另一台设备上';
  }

  @override
  String get filesElsewhereShort => '在另一台设备上';

  @override
  String get filesUnreadableShort => '无法读取';

  @override
  String get filesOnThisDevice => '文件保存在添加它的设备上；其他设备只显示名称。';

  @override
  String get tvScope => '更改适用于';

  @override
  String get tvEveryTime => '每一次';

  @override
  String get tvThisRepeat => '这个重复';

  @override
  String tvOnlyDate(String date) {
    return '仅 $date';
  }

  @override
  String get tvOnlyThisTime => '仅这一次';

  @override
  String get tvFromTask => '与任务相同';

  @override
  String get tvFromRepeat => '与这个重复的每一次相同';

  @override
  String get tvSetHere => '已在此更改';

  @override
  String get tvClear => '撤销此更改';

  @override
  String get tvChooseSubtasks => '选择子任务…';

  @override
  String get tvSubtasksTitle => '这些次的子任务';

  @override
  String get tvAllSubtasks => '全部子任务';

  @override
  String tvSomeSubtasks(int shown, int total) {
    return '子任务 $shown/$total';
  }

  @override
  String get clRepeatOwnNote => '这个重复的每一次都从这个清单开始。';

  @override
  String get clRepeatFollowNote => '任务的清单。在这里的修改适用于这个重复的每一次。';

  @override
  String get clFollowRepeatNote => '这个重复的清单，为这一次勾选。在这里的修改只适用于这一次。';

  @override
  String get lockTitle => '锁定子任务';

  @override
  String get lockHint => '它们在概览中保持原位：不能拖动或移动。';

  @override
  String get lockLock => '锁定子任务';

  @override
  String get lockUnlock => '解锁子任务';

  @override
  String subtreeCount(int done, int total) {
    return '子任务 $done/$total';
  }

  @override
  String subtreeRemove(String title) {
    return '将 $title 移出这一次';
  }

  @override
  String get timePageTitle => '这一次';

  @override
  String get timeOpenDetails => '这一次的详情';

  @override
  String get timeOpenWholeTask => '查看整个任务';

  @override
  String get timeOpenWholeEvent => '查看整个活动';

  @override
  String get timeRenameThis => '重命名这一次';

  @override
  String get timeChangePlaceThis => '更改这一次的地点';

  @override
  String get timeUndoThis => '撤销这一次的更改';

  @override
  String timeRenamedFrom(String title) {
    return '仅限这一次；活动名为 $title';
  }

  @override
  String get timeOnce => '一次';

  @override
  String get timeRepeats => '重复';

  @override
  String get timeExtra => '另一次';

  @override
  String get timeMoved => '已移动';

  @override
  String get timeCancelled => '已取消';

  @override
  String get evNotesFromEvent => '与活动相同';

  @override
  String get apWorkspace => '宽窗口的工作区';

  @override
  String get apWorkspaceHint => '侧边栏和标签页：屏幕、任务、某一次、活动和文档以标签页打开。关闭：一次一个屏幕。';

  @override
  String get wsOpenToSide => '在侧边打开';

  @override
  String get wsMoveLeft => '移到左侧窗格';

  @override
  String get wsMoveRight => '移到右侧窗格';

  @override
  String get wsCloseOthers => '关闭其他标签页';

  @override
  String get wsQuickOpenHint => '转到标签页、屏幕、任务、活动、文档或目标';

  @override
  String get wsQuickOpenNothing => '没有匹配项';

  @override
  String get wsEventGone => '此活动已不存在。';

  @override
  String get stResults => '计量任务';

  @override
  String get stSyncAssistant => '同步与助手';

  @override
  String get apCardStyle => '卡片';

  @override
  String get apCardStyleHint => '任务、活动和列表在概览和时间线中显示颜色的方式。';

  @override
  String get apCardSideBar => '侧边色条';

  @override
  String get apCardFilled => '填充';

  @override
  String get calColours => '颜色';

  @override
  String get calColoursHint => '日历和时间线中的周六和周日，以及时间线的日期标题。';

  @override
  String get calSaturday => '周六';

  @override
  String get calSunday => '周日';

  @override
  String get calDayHeaders => '时间线的日期标题';

  @override
  String get calDayHeadersHint => '跟随主题。今天、周六和周日保留各自的颜色。';

  @override
  String get calColourNone => '无（跟随主题）';

  @override
  String get cpHex => '十六进制代码';

  @override
  String get cpSample => '周六 12 · 周日 13';

  @override
  String get cpNone => '无颜色';

  @override
  String get cpUse => '使用';

  @override
  String get cpShade => '色调：饱和度和亮度';

  @override
  String get cpHue => '色相';

  @override
  String get docNewMindmap => '新建思维导图';

  @override
  String get docNewFlowchart => '新建流程图';

  @override
  String get docNewSketch => '新建草图';

  @override
  String get docNewFlashcards => '新建抽认卡';

  @override
  String docComingSoon(String what) {
    return '$what：将在后续版本中推出。';
  }

  @override
  String get tlShowGrid => '以时间网格显示';

  @override
  String get tlShowList => '以列表显示';

  @override
  String get tlSkipEmptyDays => '跳过没有项目的日子';

  @override
  String get tlShowEveryDay => '显示每一天';

  @override
  String get stLinkPreview => '链接的文档';

  @override
  String get stLinkPreviewHint => '点按链接会显示文档的开头；然后打开它或继续阅读';

  @override
  String get stLinkPreviewSheet => '在底部';

  @override
  String get stLinkPreviewPopup => '在弹出窗口中';

  @override
  String get docToolToggle => '可折叠（切换块）';

  @override
  String get docToggleOpen => '显示其中内容';

  @override
  String get docToggleClose => '隐藏其中内容';

  @override
  String docFoldedLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '还有 $count 行',
    );
    return '$_temp0';
  }

  @override
  String get addKindTask => '任务';

  @override
  String get addKindEvent => '活动';

  @override
  String get addNewSubtask => '新建子任务';

  @override
  String get addWhen => '时间';

  @override
  String get addStart => '开始';

  @override
  String get addEnd => '结束';

  @override
  String get addDue => '截止';

  @override
  String get addRepeat => '重复';

  @override
  String get addFullPage => '打开完整页面';

  @override
  String get addTitleNeeded => '请输入标题。';

  @override
  String get addStartNeeded => '请选择开始时间。';

  @override
  String addSavedNotAll(String why) {
    return '已添加，但未全部保存：$why';
  }

  @override
  String spanLabel(int n, String when) {
    return '$n. $when';
  }

  @override
  String get whenOnGrid => '在时间网格上选择';

  @override
  String get whenOnFields => '用字段选择';

  @override
  String get gridSpansHint => '点按空闲时间以添加。第一个是它本身的时间；其余是其他时间。';

  @override
  String get gridZoneFirst => '网格使用本设备的时钟：请先把时区设为本设备的时区。';

  @override
  String spanRemove(String when) {
    return '移除 $when';
  }

  @override
  String get itemTimes => '它的时间';

  @override
  String get itemTimesGrid => '网格';

  @override
  String get itemTimesList => '列表';

  @override
  String get itemTimesNone => '还没有安排时间。';

  @override
  String get calPinDocument => '在此固定文档';

  @override
  String get calPickDocument => '固定哪个文档？';

  @override
  String get calNoDocuments => '还没有文档。';

  @override
  String pinToRead(String time) {
    return '阅读时间，$time';
  }

  @override
  String get pinRemove => '取消固定';

  @override
  String get pinOpen => '打开文档';

  @override
  String get navArrange => '整理菜单';

  @override
  String get navArrangeSetting => '本设备上的顺序和显示的项目';

  @override
  String get navArrangeTitle => '整理菜单';

  @override
  String get navArrangeHint => '拖动手柄改变顺序；取消勾选即可隐藏。仅限本设备。';

  @override
  String navArrangeDrag(String name) {
    return '拖动$name';
  }

  @override
  String get navArrangeAlways => '始终显示';

  @override
  String get navArrangeReset => '恢复初始';

  @override
  String get navArrangeDone => '完成';

  @override
  String get docNewFolder => '新建文件夹';

  @override
  String get docRenameFolder => '重命名文件夹';

  @override
  String get docNotInFolder => '不在文件夹中';

  @override
  String get docMoveToFolder => '移到文件夹…';

  @override
  String get docPickFolder => '移到哪个文件夹？';

  @override
  String get docNoFolder => '无文件夹';

  @override
  String docFolderTrashed(String title) {
    return '已将“$title”及其文档移到回收站。';
  }

  @override
  String docFolderCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个文档',
      zero: '空',
    );
    return '$_temp0';
  }

  @override
  String get docFolderEmpty => '此文件夹中还没有文档。';

  @override
  String get mmUndo => '撤销';

  @override
  String get mmRedo => '重做';

  @override
  String get mmAddChild => '添加子节点';

  @override
  String get mmAddSibling => '添加同级节点';

  @override
  String get mmEdit => '编辑文字';

  @override
  String get mmDelete => '删除';

  @override
  String get mmDeleteNodeOnly => '删除节点，保留子节点';

  @override
  String get mmDuplicate => '复制分支';

  @override
  String get mmPromote => '上移一级';

  @override
  String get mmDemote => '下移一级';

  @override
  String get mmMoveUp => '上移';

  @override
  String get mmMoveDown => '下移';

  @override
  String get mmCollapse => '折叠';

  @override
  String get mmExpand => '展开';

  @override
  String get mmExpandAll => '全部展开';

  @override
  String get mmCollapseAll => '全部折叠';

  @override
  String get mmFocusBranch => '聚焦分支';

  @override
  String get mmShowWholeMap => '显示整个导图';

  @override
  String get mmFitToScreen => '适应屏幕';

  @override
  String get mmCenterRoot => '根节点居中';

  @override
  String get mmCenterSelected => '所选居中';

  @override
  String get mmZoomIn => '放大';

  @override
  String get mmZoomOut => '缩小';

  @override
  String get mmLink => '链接到其他节点';

  @override
  String get mmLinkHint => '点按要链接的节点';

  @override
  String get mmCancel => '取消';

  @override
  String get mmDone => '完成';

  @override
  String get mmSearch => '搜索';

  @override
  String get mmSearchHint => '搜索文字和备注';

  @override
  String get mmNoResults => '无结果';

  @override
  String get mmLayout => '布局';

  @override
  String get mmTheme => '主题';

  @override
  String get mmExportTitle => '导出';

  @override
  String get mmImportTitle => '导入';

  @override
  String get mmProperties => '属性';

  @override
  String get mmOutline => '大纲';

  @override
  String get mmText => '文字';

  @override
  String get mmNotes => '备注';

  @override
  String get mmTags => '标签';

  @override
  String get mmAddTag => '添加标签';

  @override
  String get mmReferences => '关联的项目';

  @override
  String get mmAddReference => '关联项目';

  @override
  String get mmRelationships => '节点间链接';

  @override
  String get mmRelationshipLabel => '标签文字';

  @override
  String get mmRemoveRelationship => '移除链接';

  @override
  String get mmReverseRelationship => '反转方向';

  @override
  String get mmBackground => '填充';

  @override
  String get mmTextColor => '文字颜色';

  @override
  String get mmShape => '形状';

  @override
  String get mmBorder => '边框';

  @override
  String get mmIcon => '图标';

  @override
  String get mmBold => '粗体';

  @override
  String get mmItalic => '斜体';

  @override
  String get mmAlignment => '对齐';

  @override
  String get mmClear => '清除';

  @override
  String get mmNoSelection => '选择一个节点以查看其属性';

  @override
  String get mmMore => '更多';

  @override
  String get mmHiddenNodes => '已隐藏';

  @override
  String get mmMissingReference => '不可用';

  @override
  String get mmMinimap => '缩略图';

  @override
  String get mmLayoutLeftToRight => '从左到右';

  @override
  String get mmLayoutRightToLeft => '从右到左';

  @override
  String get mmLayoutTopToBottom => '从上到下';

  @override
  String get mmLayoutBalanced => '两侧';

  @override
  String get mmLayoutRadial => '放射状';

  @override
  String get mmShapeRounded => '圆角';

  @override
  String get mmShapeRectangle => '矩形';

  @override
  String get mmShapeEllipse => '椭圆';

  @override
  String get mmShapePill => '胶囊';

  @override
  String get mmShapeUnderline => '下划线';

  @override
  String get mmShapeNone => '无形状';

  @override
  String get mmBorderSolid => '实线';

  @override
  String get mmBorderDashed => '虚线';

  @override
  String get mmBorderDotted => '点线';

  @override
  String get mmBorderNone => '无';

  @override
  String get mmAlignStart => '开头';

  @override
  String get mmAlignCenter => '居中';

  @override
  String get mmAlignEnd => '末尾';

  @override
  String get mmExportPng => '导出为图片 (PNG)';

  @override
  String get mmExportPdf => '导出为 PDF';

  @override
  String get mmExportSvg => '导出为 SVG';

  @override
  String get mmExportOpml => '导出为大纲 (OPML)';

  @override
  String get mmExportMarkdown => '导出为 Markdown';

  @override
  String get mmExportFailed => '无法导出思维导图。';

  @override
  String get fcCanvasLabel => '流程图画布';

  @override
  String get fcUndo => '撤销';

  @override
  String get fcRedo => '重做';

  @override
  String get fcDelete => '删除';

  @override
  String get fcDuplicate => '复制一份';

  @override
  String get fcCopy => '复制';

  @override
  String get fcCut => '剪切';

  @override
  String get fcPaste => '粘贴';

  @override
  String get fcSelectAll => '全选';

  @override
  String get fcGroup => '编组';

  @override
  String get fcUngroup => '取消编组';

  @override
  String get fcEditText => '编辑文字';

  @override
  String get fcZoomIn => '放大';

  @override
  String get fcZoomOut => '缩小';

  @override
  String get fcFitToScreen => '适应屏幕';

  @override
  String get fcActualSize => '实际大小';

  @override
  String get fcCenterOnSelection => '居中显示所选内容';

  @override
  String get fcSnapToGrid => '对齐网格';

  @override
  String get fcShowGrid => '显示网格';

  @override
  String get fcPanTool => '平移工具';

  @override
  String get fcSelectTool => '选择工具';

  @override
  String get fcAddStep => '在此添加步骤';

  @override
  String get fcPalette => '形状';

  @override
  String get fcProperties => '属性';

  @override
  String get fcText => '文字';

  @override
  String get fcNote => '备注';

  @override
  String get fcType => '类型';

  @override
  String get fcShape => '形状';

  @override
  String get fcFillColor => '填充颜色';

  @override
  String get fcLabel => '标签';

  @override
  String get fcCondition => '条件';

  @override
  String get fcRoute => '连接线';

  @override
  String get fcDirection => '箭头';

  @override
  String get fcLineStyle => '线条';

  @override
  String get fcTitle => '标题';

  @override
  String get fcNothingSelected => '未选择任何内容';

  @override
  String get fcManySelected => '已选择多个项目';

  @override
  String get fcDefaultColor => '默认';

  @override
  String get fcTextColor => '文字颜色';

  @override
  String get fcLineColor => '线条颜色';

  @override
  String get fcBold => '加粗';

  @override
  String get fcItalic => '斜体';

  @override
  String get fcFontSize => '文字大小';

  @override
  String get fcTags => '标签（用逗号分隔）';

  @override
  String get fcIcon => '图标';

  @override
  String get fcLineWidth => '线条粗细';

  @override
  String get fcResetRoute => '重置路径';

  @override
  String get fcWaypoints => '折点';

  @override
  String get fcLanes => '泳道';

  @override
  String get fcAddLane => '添加泳道';

  @override
  String get fcLaneSize => '泳道宽度';

  @override
  String get fcMoveEarlier => '上移';

  @override
  String get fcMoveLater => '下移';

  @override
  String get fcDeleteLane => '删除泳道';

  @override
  String get fcLaneOrientation => '泳道方向';

  @override
  String get fcLaneRows => '行';

  @override
  String get fcLaneColumns => '列';

  @override
  String get fcProfile => '检查';

  @override
  String get fcProfileBasic => '基本';

  @override
  String get fcProfileProcess => '流程';

  @override
  String get fcProfileStrict => '严格';

  @override
  String get fcOpenSubprocess => '打开子流程';

  @override
  String get fcCreateSubprocess => '创建子流程';

  @override
  String get fcAutoLayout => '自动布局';

  @override
  String get fcLayoutTb => '从上到下';

  @override
  String get fcLayoutBt => '从下到上';

  @override
  String get fcLayoutLr => '从左到右';

  @override
  String get fcLayoutRl => '从右到左';

  @override
  String get fcApply => '应用';

  @override
  String get fcCancel => '取消';

  @override
  String get fcSearch => '搜索';

  @override
  String get fcAllTypes => '所有类型';

  @override
  String get fcNoMatches => '无匹配项';

  @override
  String get fcPrevious => '上一个';

  @override
  String get fcNext => '下一个';

  @override
  String get fcSelectUpstream => '选择流入路径';

  @override
  String get fcSelectDownstream => '选择流出路径';

  @override
  String get fcSelectConnected => '选择相连项';

  @override
  String get fcEditLabel => '编辑标签';

  @override
  String get fcDiagnostics => '图表检查';

  @override
  String get fcNoProblems => '未发现问题。';

  @override
  String get fcMiniMap => '全局缩略图';

  @override
  String get fcTypeStart => '开始';

  @override
  String get fcTypeEnd => '结束';

  @override
  String get fcTypeProcess => '处理';

  @override
  String get fcTypeDecision => '判断';

  @override
  String get fcTypeInput => '输入';

  @override
  String get fcTypeOutput => '输出';

  @override
  String get fcTypeDocument => '文档';

  @override
  String get fcTypeDatabase => '数据库';

  @override
  String get fcTypeSubprocess => '子流程';

  @override
  String get fcTypeConnector => '连接点';

  @override
  String get fcTypeManualOperation => '人工操作';

  @override
  String get fcTypeAnnotation => '注释';

  @override
  String get fcExportPng => '导出为图片（PNG）';

  @override
  String get fcExportJson => '导出为流程图文件（JSON）';

  @override
  String get fcExportFailed => '无法导出流程图。';

  @override
  String get skToolPen => '钢笔';

  @override
  String get skToolEraser => '笔画橡皮擦';

  @override
  String get skToolSelect => '选择和变换';

  @override
  String get skToolPan => '平移';

  @override
  String get skToolShape => '形状';

  @override
  String get skToolText => '文字';

  @override
  String get skToolSticky => '便签';

  @override
  String get skToolFrame => '画框';

  @override
  String get skToolConnector => '连接线';

  @override
  String get skShapeRectangle => '矩形';

  @override
  String get skShapeRoundedRectangle => '圆角矩形';

  @override
  String get skShapeEllipse => '椭圆';

  @override
  String get skShapeTriangle => '三角形';

  @override
  String get skShapePolygon => '多边形';

  @override
  String get skShapeLine => '直线';

  @override
  String get skShapeArrow => '箭头';

  @override
  String get skShapeFreeform => '自由形状';

  @override
  String get skModeWhiteboard => '白板模式（切换到草图）';

  @override
  String get skModeSketch => '草图模式（切换到白板）';

  @override
  String skShapeTool(String kind) {
    return '形状：$kind';
  }

  @override
  String get skInsertImage => '插入图片';

  @override
  String get skFrames => '画框';

  @override
  String get skFrameSelection => '框选所选内容';

  @override
  String get skAddToFrame => '添加到所选画框';

  @override
  String get skRemoveFromFrame => '从画框中移除';

  @override
  String get skDeleteFrameWithContents => '删除画框及其内容';

  @override
  String get skFillNone => '无填充';

  @override
  String get skFillLight => '浅色填充';

  @override
  String get skFillSolid => '实心填充';

  @override
  String skFillTooltip(String fill) {
    return '形状填充：$fill';
  }

  @override
  String skPolygonSidesTooltip(int sides) {
    return '多边形边数：$sides';
  }

  @override
  String skPolygonSidesOption(int sides) {
    return '$sides 条边';
  }

  @override
  String get skRoutingStraight => '直线';

  @override
  String get skRoutingOrthogonal => '直角';

  @override
  String skRoutingTooltip(String name) {
    return '走线：$name';
  }

  @override
  String get skHeadNone => '无';

  @override
  String get skHeadArrow => '箭头';

  @override
  String get skHeadTriangle => '三角形';

  @override
  String skHeadStartTooltip(String head) {
    return '起点：$head';
  }

  @override
  String skHeadEndTooltip(String head) {
    return '终点：$head';
  }

  @override
  String get skDashSolid => '实线';

  @override
  String get skDashDashed => '虚线';

  @override
  String get skDashDotted => '点线';

  @override
  String skDashTooltip(String dash) {
    return '线条：$dash';
  }

  @override
  String get skRemoveWaypoints => '删除途经点';

  @override
  String skFontSizeTooltip(String size) {
    return '字号：$size';
  }

  @override
  String get skBold => '加粗';

  @override
  String get skAlignStart => '起始';

  @override
  String get skAlignCenter => '居中';

  @override
  String get skAlignEnd => '末尾';

  @override
  String skAlignTooltip(String align) {
    return '对齐：$align';
  }

  @override
  String get skStickyColor => '便签颜色';

  @override
  String get skBrushPen => '钢笔';

  @override
  String get skBrushPencil => '铅笔';

  @override
  String get skBrushBasic => '基本';

  @override
  String get skBrushHighlighter => '荧光笔';

  @override
  String skBrushTooltip(String type) {
    return '画笔：$type';
  }

  @override
  String skColorSwatch(String hex) {
    return '颜色 #$hex';
  }

  @override
  String skColorSwatchSelected(String hex) {
    return '颜色 #$hex，已选择';
  }

  @override
  String skBrushWidth(String width) {
    return '粗细 $width';
  }

  @override
  String skBrushOpacity(int percent) {
    return '不透明度 $percent %';
  }

  @override
  String get skUndo => '撤销';

  @override
  String get skRedo => '重做';

  @override
  String get skDeleteSelection => '删除所选内容';

  @override
  String get skDuplicate => '复制一份';

  @override
  String get skArrange => '排列';

  @override
  String get skZToFront => '置于顶层';

  @override
  String get skZForward => '上移一层';

  @override
  String get skZBackward => '下移一层';

  @override
  String get skZToBack => '置于底层';

  @override
  String get skAlignAndDistribute => '对齐与分布';

  @override
  String get skAlignLeft => '左对齐';

  @override
  String get skAlignCenterX => '水平居中对齐';

  @override
  String get skAlignRight => '右对齐';

  @override
  String get skAlignTop => '顶端对齐';

  @override
  String get skAlignMiddle => '垂直居中对齐';

  @override
  String get skAlignBottom => '底端对齐';

  @override
  String get skDistributeH => '水平分布';

  @override
  String get skDistributeV => '垂直分布';

  @override
  String get skFitToContent => '适应内容';

  @override
  String get skZoom100 => '缩放到 100 %';

  @override
  String get skLayers => '图层';

  @override
  String get skAddLayer => '添加图层';

  @override
  String skLayerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个元素',
      zero: '无元素',
    );
    return '$_temp0';
  }

  @override
  String get skHideLayer => '隐藏';

  @override
  String get skShowLayer => '显示';

  @override
  String get skLockLayer => '锁定';

  @override
  String get skUnlockLayer => '解锁';

  @override
  String get skUntitled => '未命名草图';

  @override
  String skLayerName(int number) {
    return '图层 $number';
  }

  @override
  String skFrameTitle(int number) {
    return '画框 $number';
  }

  @override
  String get skLossyTitle => '部分图片无法显示';

  @override
  String skLossyMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '缺少 $count 张图片',
    );
    return '$_temp0';
  }

  @override
  String skLossyDamaged(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 张图片已损坏',
    );
    return '$_temp0';
  }

  @override
  String skLossyBoth(String first, String second) {
    return '$first，$second';
  }

  @override
  String skLossyMessage(String parts) {
    return '$parts。它们将按原样保存（引用和损坏的数据保持不变），因此不会丢失任何内容，但仍会显示占位图。';
  }

  @override
  String get skLossyConfirm => '仍然保存';

  @override
  String get skActiveLayerMissing => '当前图层已不存在。';

  @override
  String skLayerLocked(String layer) {
    return '图层\"$layer\"已锁定。请解锁，或选择其他图层来绘制。';
  }

  @override
  String skLayerHidden(String layer) {
    return '图层\"$layer\"已隐藏。请显示它，或选择其他图层来绘制。';
  }

  @override
  String get skSelectOneFrame => '请同时选择一个画框和要添加到其中的元素。';

  @override
  String get skElementLocked => '此元素已锁定。';

  @override
  String get skImageMissing => '缺少一张图片。已保留其占位图，没有删除任何内容。';

  @override
  String get skImageDamaged => '一张图片已损坏。已保留其占位图，没有删除任何内容。';

  @override
  String skConnectorEnds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个连接线端点连接到了缺失或不支持连接线的对象；它们会绘制在最后已知的位置并予以保留。',
    );
    return '$_temp0';
  }

  @override
  String skConnectorValues(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '有 $count 个连接线样式值在此版本中不受支持；将显示默认值，保存时保留原值。',
    );
    return '$_temp0';
  }

  @override
  String get skRejNotFound => '此项目已不存在。';

  @override
  String get skRejAlreadyExists => '已存在具有此标识的项目。';

  @override
  String get skRejInsideGroup => '此元素在组内。请先取消编组。';

  @override
  String get skRejNotTopLevel => '仅适用于不在组内的元素。';

  @override
  String get skRejConnectorsTopLevel => '连接线不能放入组内。';

  @override
  String get skRejCannotAttach => '连接线只能连接到形状、文字、便签和图片。';

  @override
  String get skRejInvalidAnchor => '此点不能用来连接连接线。';

  @override
  String get skRejNoGeometry => '此元素没有可操作的轮廓。';

  @override
  String get skRejNotALine => '仅适用于直线和箭头。';

  @override
  String get skRejEndpointsCoincide => '两端不能位于同一点。';

  @override
  String get skRejNotFinite => '此位置超出画布范围。';

  @override
  String get skRejWouldFlip => '形状不能缩小到小于零。';

  @override
  String get skRejRotatedNonUniform => '已旋转的元素只能按比例调整大小。';

  @override
  String get skRejFrameNotRotatable => '画框不能旋转。';

  @override
  String get skRejNotAFrame => '请为此选择一个画框。';

  @override
  String get skRejFrameInFrame => '画框不能放入另一个画框内。';

  @override
  String get skRejAlreadyInFrame => '此元素已在画框内。';

  @override
  String get skRejNotInFrame => '此元素不在任何画框内。';

  @override
  String get skRejFrameNeedsSize => '拖动以设定画框大小。';

  @override
  String get skRejNothingSelected => '请先选择内容。';

  @override
  String get skRejNoExtent => '所选内容没有大小。';

  @override
  String get skRejGroupNeedsTwo => '请至少选择两个元素来编组。';

  @override
  String get skRejDifferentLayers => '所选元素位于不同图层。';

  @override
  String get skRejNotAGroup => '这不是一个组。';

  @override
  String get skRejNothingToDuplicate => '没有可复制的内容。';

  @override
  String get skRejAlignNeedsTwo => '请至少选择两个元素来对齐。';

  @override
  String get skRejDistributeNeedsThree => '请至少选择三个元素来分布。';

  @override
  String get skRejLastLayer => '不能删除最后一个图层。';

  @override
  String get skRejInvalid => '无法进行此更改。';

  @override
  String skImportTooLarge(String size, String limit) {
    return '图片大小为 $size MB，上限为 $limit MB。';
  }

  @override
  String get skImportType => '此文件不是 PNG、JPEG、WebP 或 GIF 图片。';

  @override
  String get skImportHeader => '无法读取图片，文件可能已损坏。';

  @override
  String skImportPixels(String width, String height, String limit) {
    return '图片为 $width x $height 像素，每边上限为 $limit 像素。';
  }

  @override
  String get skPlaceholderMissing => '缺少图片';

  @override
  String get skPlaceholderDamaged => '图片已损坏';

  @override
  String get skPlaceholderUnreadable => '无法读取图片';

  @override
  String skImageNotExported(String id) {
    return '无法绘制一张图片（$id），已改为绘制占位图。';
  }

  @override
  String get skCanvasLabel => '草图画布';

  @override
  String get skTextEditorLabel => '文字';

  @override
  String get skThisDeviceOnly => '仅在此设备上';

  @override
  String get skNeedsUpdate =>
      '此草图由更新版本的 LifeFlow 保存。请更新 LifeFlow 后再打开，内容会原样保留。';

  @override
  String get skFileMissing => '此设备上没有此草图的文件，或无法读取。';

  @override
  String get skReasonAutosave => '自动保存';

  @override
  String get skNotSavedBanner => '未保存：部分图片缺失。';

  @override
  String get skExportPng => '导出为 PNG';

  @override
  String get skExportSkch => '导出为 Sketch 文件';

  @override
  String get skExportSizeTitle => '选择尺寸';

  @override
  String skExportSize(String scale, int width, int height) {
    return '$scale× · $width × $height px';
  }

  @override
  String skExportTooBig(int limit, int side) {
    return '太大：边长超过 $side 像素或像素数据超过 $limit MB';
  }

  @override
  String get skExportEmpty => '没有可导出的内容：草图为空。';

  @override
  String get skExportFailed => '无法导出。';

  @override
  String get skExportBigTitle => '大文件';

  @override
  String skExportBigBody(int mb) {
    return '此文件约 $mb MB。它在内存中生成，可能需要一些时间。要继续吗？';
  }

  @override
  String get skExportContinue => '导出';

  @override
  String skExportFileTooBig(int limit, int mb) {
    return '太大无法导出：约 $mb MB；上限为 $limit MB。';
  }

  @override
  String get dataPreparingExport => '正在准备导出…';

  @override
  String get dataReadingFile => '正在读取文件…';

  @override
  String get dataRestoring => '正在恢复…';

  @override
  String get dataExportBigTitle => '大型导出';

  @override
  String dataExportBigBody(int mb) {
    return '此导出约 $mb MB。它会先写入此设备，再复制到你选择的位置。要继续吗？';
  }

  @override
  String dataExportOverLimit(int limit, int mb) {
    return '此导出约 $mb MB，超过恢复可接受的 $limit MB。你可以保存它，但此版本无法恢复它。要继续吗？';
  }

  @override
  String get syReviewSketch => '两台设备都修改了此绘图。显示的是较新的版本；另一个作为冲突副本保留在草图的历史记录中。';

  @override
  String get syFilesNoRoomTitle => '服务器没有空间存放绘图';

  @override
  String get syFilesNoRoomBody =>
      '服务器存储已满。草图留在此设备上等待；其他内容照常同步。永久删除的草图会在 30 天后从服务器移除，或者更大的套餐可提供更多空间。';

  @override
  String get syFilesUnreachableTitle => '绘图等待发送';

  @override
  String get syFilesUnreachableBody =>
      '无法连接服务器的文件存储。草图留在此设备上，将在下次同步时发送；其他内容已同步。';

  @override
  String get syFilesFailedTitle => '服务器未接收绘图';

  @override
  String get syFilesFailedBody => '服务器可能尚未设置文件存储。草图留在此设备上等待；其他内容照常同步。';

  @override
  String syFilesRoom(String used) {
    return '服务器上的绘图：$used';
  }

  @override
  String get syFilesRoomHint => '免费套餐总共可存放 1 GB 文件。';

  @override
  String get syFilesRoomNearlyFull => '即将用满：免费套餐总共可存放 1 GB 文件。删除不再需要的草图以腾出空间。';

  @override
  String get navGoals => '目标';

  @override
  String get navSettings => '设置';

  @override
  String get navProfiles => '档案';

  @override
  String get habitsAdd => '添加习惯';

  @override
  String get habitsNew => '新建习惯';

  @override
  String get habitsLoadError => '无法加载习惯。';

  @override
  String get habitsLoading => '正在加载习惯';

  @override
  String get habitsEmpty => '还没有习惯。点击 + 添加，或打开任务菜单并选择“习惯与目标…”。';

  @override
  String get habitsNoRepeat => '不重复';

  @override
  String habitsAddMeasurement(Object title) {
    return '为$title添加测量值';
  }

  @override
  String get resultsTitle => '由你自己勾选的已测量任务';

  @override
  String get resultsHint => '每个周期保留的结果。更改之后结束的周期会按新设置处理；已保留的结果不变。';

  @override
  String get resultsTarget => '按目标值判定';

  @override
  String get resultsTargetHint => '已达成、未达成或无数据。';

  @override
  String get resultsTick => '按勾选计算';

  @override
  String get resultsTickHint => '勾选即为完成，否则为未完成。';

  @override
  String get resultsCouldNotLoad => '无法加载此设置。';

  @override
  String get calNewAllDayEvent => '新建全天日程';

  @override
  String get apDragHandles => '拖动手柄';

  @override
  String get apDragHandlesHint => '在概览中显示。关闭后，长按某一行即可移动。';

  @override
  String get apAuto => '自动';

  @override
  String get apAlways => '始终';

  @override
  String get apNever => '从不';

  @override
  String get apFont => '字体';

  @override
  String get apFontSystem => '系统';

  @override
  String get apTextSize => '文字大小';

  @override
  String apTextSizeValue(int percent) {
    return '$percent%';
  }

  @override
  String get apTextSizeHint => '在设备文字大小的基础上调整。';

  @override
  String get tpTitle => '任务';

  @override
  String get tpGone => '此任务已不存在。';

  @override
  String get tpFocus => '专注';

  @override
  String get tpTrash => '移到回收站';

  @override
  String get tpRename => '重命名';

  @override
  String tpUnder(Object title) {
    return '$title的子任务';
  }

  @override
  String get tpList => '列表';

  @override
  String get tpColour => '颜色';

  @override
  String get tpNotes => '备注';

  @override
  String get tpNotesHint => '添加备注';

  @override
  String get tpSaveNotes => '保存备注';

  @override
  String get tpPlan => '计划';

  @override
  String get tpSchedule => '安排与提醒';

  @override
  String get tpNotScheduled => '未安排';

  @override
  String get tpNotTracked => '未追踪';

  @override
  String get tpSubtasks => '子任务';

  @override
  String get sySync => '同步';

  @override
  String get sySyncOff => '已关闭 · 数据仅保存在此设备';

  @override
  String get syUpToDate => '已同步';

  @override
  String syUpToDateAt(Object time) {
    return '$time已同步';
  }

  @override
  String get syNotSyncedYet => '尚未同步';

  @override
  String get sySyncing => '正在同步…';

  @override
  String syWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 项更改待发送',
      one: '1 项更改待发送',
    );
    return '$_temp0';
  }

  @override
  String get syOffline => '无法连接服务器 · 稍后重试';

  @override
  String get sySignedOut => '已退出登录 · 登录后可同步';

  @override
  String get syUpdateNeeded => '请更新 LifeFlow 以继续同步';

  @override
  String get syKeyChanged => '已在另一台设备上重新设置 · 请先关闭再开启同步';

  @override
  String get syWorkspaceGone => '同步副本已被删除';

  @override
  String get syNotYours => '此账号无法同步该档案';

  @override
  String get syFailed => '同步失败 · 稍后重试';

  @override
  String syReviewsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 项更改待查看',
      one: '1 项更改待查看',
    );
    return '$_temp0';
  }

  @override
  String syStatusAndReviews(Object status, Object reviews) {
    return '$status · $reviews';
  }

  @override
  String get sySyncThisProfile => '同步此档案';

  @override
  String get sySyncThisProfileHint => '使登录同一账号的各台设备上的此档案保持一致。端到端加密：服务器无法读取数据。';

  @override
  String get syNotAvailable => '此版本的 LifeFlow 不支持同步。';

  @override
  String get sySignInFirst => '请先登录账号，再同步此档案。';

  @override
  String get syLockedProfile => '已退出登录。请重新登录以同步此档案。';

  @override
  String get syOpenProfiles => '打开档案';

  @override
  String get sySyncNow => '立即同步';

  @override
  String get syWhenToSync => '同步时机';

  @override
  String get syAutomatic => '自动';

  @override
  String get syAutomaticHint => '应用打开时、更改后几秒，以及应用打开期间每隔几分钟';

  @override
  String get syOnlySyncNow => '仅在点击“立即同步”时';

  @override
  String get syOnlySyncNowHint => '点击之前不会发送或接收任何内容';

  @override
  String get syUndoJoin => '撤销加入';

  @override
  String get syUndoJoinHint => '使此设备恢复到加入前的状态。已发送的内容仍保留在其他设备上。';

  @override
  String get syUndoJoinTitle => '撤销加入？';

  @override
  String get syUndoJoinBody => '此设备将恢复为加入前的数据，并关闭同步。已发送的内容仍保留在其他设备上。';

  @override
  String get syUndo => '撤销';

  @override
  String get syUndone => '此设备已恢复到加入前的状态。';

  @override
  String get syTurnOffTitle => '关闭同步？';

  @override
  String get syTurnOffBody => '此设备将停止同步此档案。数据保留在此设备上，其他设备也会保留各自的副本。';

  @override
  String get syTurnOff => '关闭';

  @override
  String get syTurnedOff => '同步已关闭。数据保留在此设备上。';

  @override
  String get syDeleteServer => '从服务器删除我的数据';

  @override
  String get syDeleteServerHint => '删除同步副本。此设备上的数据会保留。';

  @override
  String get syDeleteServerTitle => '从服务器删除数据？';

  @override
  String get syDeleteServerBody =>
      '服务器上的加密副本将被删除，同步随之关闭。此设备保留其数据。其他设备也保留各自的数据，但无法再同步。';

  @override
  String get syDelete => '删除';

  @override
  String get syDeleted => '数据已从服务器删除。';

  @override
  String get syUpdateTitle => '更新 LifeFlow';

  @override
  String get syUpdateBody => '另一台设备使用了更新版本的 LifeFlow。此设备仍会发送更改，但更新之前无法接收较新的更改。';

  @override
  String get syKeyChangedTitle => '同步已重新设置';

  @override
  String get syKeyChangedBody => '另一台设备使用新密钥重新设置了同步。请先在此关闭同步，再用新的恢复密钥或口令重新开启。';

  @override
  String get syWorkspaceGoneTitle => '同步副本已被删除';

  @override
  String get syWorkspaceGoneBody => '此档案的同步副本已从服务器删除。请在此关闭同步。再次开启将创建新的同步副本。';

  @override
  String get syReviewsTitle => '待查看的更改';

  @override
  String get syNoReviews => '没有需要查看的内容。';

  @override
  String get syReviewChanged => '两台设备都做了更改。已保留较新的更改。';

  @override
  String get syReviewDeleted => '一台设备删除了它，另一台设备编辑了它。它连同编辑内容在回收站中：从回收站恢复即可找回。';

  @override
  String get syReviewUnreadable => '此版本的 LifeFlow 无法读取的更改。';

  @override
  String get syKeptValue => '已保留';

  @override
  String get syOtherValue => '另一项更改';

  @override
  String get syEmptyValue => '（空）';

  @override
  String get syKeepThis => '保留此项';

  @override
  String get syTakeOther => '采用另一项';

  @override
  String get syDismiss => '确定';

  @override
  String syRecordKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'task': '任务',
        'event': '日程',
        'taskList': '列表',
        'calendar': '日历',
        'schedule': '安排',
        'reminder': '提醒',
        'exception': '单次更改',
        'goal': '目标',
        'milestone': '里程碑',
        'goalLink': '目标关联',
        'focusSession': '专注',
        'periodResult': '习惯结果',
        'workspaceSettings': '设置',
        'document': '文档',
        'documentRevision': '文档版本',
        'documentLink': '文档链接',
        'aiSession': '助手会话',
        'aiMessage': '助手消息',
        'aiProposal': '助手建议',
        'sketch': '草图',
        'other': '项目',
      },
    );
    return '$_temp0';
  }

  @override
  String syRecordOf(Object kind, Object title) {
    return '$kind：$title';
  }

  @override
  String get syTurnOnTitle => '开启同步';

  @override
  String get syChecking => '正在检查账号…';

  @override
  String get syTryAgain => '重试';

  @override
  String get syProtectTitle => '要如何保护数据？';

  @override
  String get syProtectBody =>
      '数据在发送前会在此设备上加密。要在另一台设备上打开，需要下列其中之一。如果丢失，同步副本将无法打开，我们也无法打开。';

  @override
  String get syUseRecoveryKey => '恢复密钥（推荐）';

  @override
  String get syUseRecoveryKeyHint => '为你生成的 24 个单词。请抄写或保存。';

  @override
  String get syUsePassphrase => '口令';

  @override
  String get syUsePassphraseHint => '自选的一段长短语，至少 12 个字符。';

  @override
  String get syYourRecoveryKey => '你的恢复密钥';

  @override
  String get syRecoveryKeyBody => '请按顺序抄写这 24 个单词，或保存到文件，并妥善保管。同步其他设备时需要用到。';

  @override
  String get syRecoveryKeyQr => '恢复密钥二维码';

  @override
  String get sySaveToFile => '保存到文件';

  @override
  String get sySaved => '已保存。';

  @override
  String get syRecoveryKeyFileHeader =>
      'LifeFlow 恢复密钥。请妥善保管；任何人拿到它和你的账号，就能读取你同步的数据。';

  @override
  String get syNext => '下一步';

  @override
  String get syBack => '返回';

  @override
  String get syConfirmKeyTitle => '确认恢复密钥';

  @override
  String syConfirmKeyBody(int first, int second) {
    return '请输入恢复密钥的第 $first 个和第 $second 个单词。';
  }

  @override
  String syWordN(int n) {
    return '第 $n 个单词';
  }

  @override
  String get syTurnOn => '开启同步';

  @override
  String get syChoosePassphrase => '设置口令';

  @override
  String get syPassphrase => '口令';

  @override
  String get syRepeatPassphrase => '再次输入口令';

  @override
  String get syPassphraseHint => '至少 12 个字符。几个互不相关的词既好记又难猜。';

  @override
  String get syPassphrasesDiffer => '两次输入的口令不一致。';

  @override
  String get syJoinTitle => '加入已同步的数据';

  @override
  String get syJoinBody => '此账号已在另一台设备上同步。请解锁其数据：';

  @override
  String get syRecoveryKey => '恢复密钥';

  @override
  String get syRecoveryKeyHint => '24 个单词，以空格分隔';

  @override
  String get syJoinWhat => '此设备上已有的数据怎么办？';

  @override
  String get syJoinMerge => '添加到已同步的数据中（推荐）';

  @override
  String get syJoinMergeHint => '两边的数据都会保留：此设备的数据和账号中的数据。';

  @override
  String get syJoinReplace => '仅使用已同步的数据';

  @override
  String get syJoinReplaceHint => '此设备的数据会先保存到文件，然后被替换。可以撤销。';

  @override
  String get syJoin => '加入';

  @override
  String get syTurnedOn => '同步已开启。';

  @override
  String get syJoined => '此设备现已与账号同步。';

  @override
  String get syExportSaved => '此设备之前的数据已保存到文件。';

  @override
  String get syExportNotSaved => '此设备之前的数据未保存到文件。仍可撤销加入。';

  @override
  String syProblem(String problem) {
    String _temp0 = intl.Intl.selectLogic(
      problem,
      {
        'offline': '无法连接服务器。请检查网络后重试。',
        'signedOut': '已退出登录。请在“档案”中重新登录。',
        'notYours': '此账号无法同步该档案。',
        'recoveryKeyNotConfirmed': '单词不匹配。请检查对应位置的单词。',
        'recoveryKeyInvalid': '这不是有效的恢复密钥。',
        'wrongRecoveryKey': '此恢复密钥无法打开该账号的数据。',
        'wrongPassphrase': '此口令无法打开该账号的数据。',
        'passphraseTooShort': '请至少使用 12 个字符。',
        'passphraseTooCommon': '此口令太常见。请换一个。',
        'alreadyOn': '同步已开启。',
        'notOn': '同步已关闭。',
        'nothingToUndo': '没有可撤销的内容。',
        'reviewGone': '此项已关闭，或其对应项目已不存在。',
        'other': '出了点问题。请重试。',
      },
    );
    return '$_temp0';
  }

  @override
  String get spSpaces => '空间';

  @override
  String get spPersonal => '个人';

  @override
  String get spNewSpace => '新建空间…';

  @override
  String get spJoinSpace => '使用代码加入…';

  @override
  String spChooseSpace(String name) {
    return '空间：$name';
  }

  @override
  String get spUnnamed => '共享空间';

  @override
  String spRole(String role) {
    String _temp0 = intl.Intl.selectLogic(
      role,
      {
        'owner': '所有者',
        'editor': '编辑者',
        'viewer': '查看者',
        'other': '成员',
      },
    );
    return '$_temp0';
  }

  @override
  String spPeople(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 人',
      one: '1 人',
    );
    return '$_temp0';
  }

  @override
  String get spViewOnly => '仅查看';

  @override
  String get spLeftCopy => '只读副本：你已不在此空间中';

  @override
  String get spLeftExport => '你已不在此空间中。请导出副本，然后将其移除。';

  @override
  String spBarLabel(String name, String details) {
    return '$name，$details。空间详情';
  }

  @override
  String get spSpaceName => '空间名称';

  @override
  String get spCreate => '创建';

  @override
  String get spCreated => '空间已就绪。可在其详情中邀请他人。';

  @override
  String get spJoinTitle => '加入空间';

  @override
  String get spJoinHint => '收到的代码或 lifeflow://join/ 链接';

  @override
  String get spJoinNameHint => '空间中其他人如何称呼你';

  @override
  String get spJoinNameNeeded => '请输入你的名字：空间中的其他人会用它认识你。';

  @override
  String get spLook => '查看';

  @override
  String spInvitedAs(String role) {
    return '你受邀成为$role。';
  }

  @override
  String get spJoinApproveNote => '申请后需所有者批准。在此之前，你看不到空间中的任何内容。';

  @override
  String get spJoinAtOnceNote => '加入后立即进入空间。';

  @override
  String get spRulesTitle => '空间规则';

  @override
  String spLeaveRuleText(String rule) {
    String _temp0 = intl.Intl.selectLogic(
      rule,
      {
        'disappear': '如果你退出或被移除，该空间会从你的设备上消失。',
        'disappearWithExport': '如果你退出或被移除，可先导出一份副本，之后空间会从你的设备上消失。',
        'keepReadOnly': '如果你退出或被移除，会保留其中内容的只读副本。',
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
        'ownerOnly': '只有所有者可以导出空间。',
        'everyMember': '每位成员都可以导出空间。',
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
        'approve': '由所有者批准谁可以加入。',
        'joinAtOnce': '持代码即可立即加入。',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String get spCannotEnforce =>
      'LifeFlow 会遵守这些规则，但空间中的任何人在空间内都能读取所有内容，也可以截图或手动复制。';

  @override
  String get spJoin => '加入';

  @override
  String get spAskedToJoin => '已申请加入。等待所有者批准。';

  @override
  String get spJoined => '你已加入空间。';

  @override
  String spProblem(String problem) {
    String _temp0 = intl.Intl.selectLogic(
      problem,
      {
        'notSignedIn': '请先登录账号（在“档案”中）。',
        'syncOff': '请先开启同步（设置 → 同步）：它保存着空间的密钥。',
        'offline': '无法连接服务器。请检查网络后重试。',
        'notAllowed': '你在此空间中的角色不允许这样做。',
        'noSuchInvitation': '此代码无效：已被使用、已取消或已过期。',
        'alreadyMember': '你已在此空间中。',
        'spaceFull': '此空间已有 10 位成员。',
        'tooManySpaces': '你已加入 10 个空间。',
        'ownerMustHandOver': '退出前，请先将所有者转让给他人。',
        'changedSinceShown': '内容在你查看后已发生变化。请重新查看。',
        'cannotMove': '无法移动。',
        'exportNotAllowed': '空间的导出规则不允许你导出。',
        'other': '出了点问题。请重试。',
      },
    );
    return '$_temp0';
  }

  @override
  String get spDetails => '空间详情';

  @override
  String get spRename => '重命名空间';

  @override
  String get spYourName => '你在此空间中的名字';

  @override
  String get spYourNameHint => '将显示给其他成员';

  @override
  String get spMembers => '成员';

  @override
  String get spWaiting => '申请加入';

  @override
  String get spApprove => '批准';

  @override
  String get spTurnDown => '拒绝';

  @override
  String get spRemove => '移出空间';

  @override
  String spRemoveConfirm(String name) {
    return '移除$name？对方将无法再打开此空间；留在其设备上的内容按空间的退出规则处理。';
  }

  @override
  String spMakeRole(String role) {
    return '设为$role';
  }

  @override
  String get spHandOver => '设为所有者';

  @override
  String spHandOverConfirm(String name) {
    return '将$name设为所有者？你将成为编辑者。';
  }

  @override
  String spYou(String name) {
    return '$name（你）';
  }

  @override
  String get spSomeone => '某位成员';

  @override
  String spMemberActions(String name) {
    return '$name的操作';
  }

  @override
  String get spInvite => '邀请他人';

  @override
  String get spInviteRole => '身份';

  @override
  String get spInviteKind => '加入方式';

  @override
  String get spInviteApprove => '由我批准加入';

  @override
  String get spInviteAtOnce => '立即加入';

  @override
  String get spInviteAtOnceWarning => '在代码被使用之前，任何拿到它的人都能加入。请只发给对方本人。';

  @override
  String get spInviteMake => '生成邀请';

  @override
  String get spInviteReady => '通过任意通讯工具发给对方';

  @override
  String get spInviteCode => '代码';

  @override
  String get spInviteLink => '链接';

  @override
  String get spCopy => '复制';

  @override
  String get spCopied => '已复制。';

  @override
  String get spInviteQr => '邀请二维码';

  @override
  String get spInviteOnce => '限一人使用，7 天内有效。';

  @override
  String get spOpenInvitations => '未使用的邀请';

  @override
  String spInvitationLine(String role, String kind, String date) {
    return '$role · $kind · 截止 $date';
  }

  @override
  String get spCancelInvitation => '取消邀请';

  @override
  String get spRules => '规则';

  @override
  String get spRuleLeave => '有人退出时';

  @override
  String spRuleLeaveOption(String rule) {
    String _temp0 = intl.Intl.selectLogic(
      rule,
      {
        'disappear': '空间消失',
        'disappearWithExport': '可先导出',
        'keepReadOnly': '保留只读副本',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String get spRuleExport => '谁可以导出';

  @override
  String spRuleExportOption(String rule) {
    String _temp0 = intl.Intl.selectLogic(
      rule,
      {
        'ownerOnly': '仅所有者',
        'everyMember': '每位成员',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String get spRuleInvite => '邀请默认方式';

  @override
  String spRulesChanged(String name) {
    return '所有者更改了$name的规则。';
  }

  @override
  String get spGotIt => '知道了';

  @override
  String get spExport => '导出副本';

  @override
  String get spExported => '已保存。';

  @override
  String get spLeave => '退出空间';

  @override
  String spLeaveConfirm(String name) {
    return '退出$name？';
  }

  @override
  String get spDelete => '为所有人删除空间';

  @override
  String spDeleteConfirm(String name) {
    return '为所有人删除$name？任何人都将无法再打开它。';
  }

  @override
  String get spForget => '移除此副本';

  @override
  String get spMoveTo => '移到空间…';

  @override
  String get spMoveOut => '移到个人…';

  @override
  String get spPickSpace => '移到哪个空间？';

  @override
  String spMoveTitle(String name) {
    return '移到$name？';
  }

  @override
  String spMoveBody(String name) {
    return '$name中的所有人都将看到：';
  }

  @override
  String get spMoveOutBody => '它将离开此空间：对其他人来说相当于被删除。将移动：';

  @override
  String get spMoveNotes => '其备注';

  @override
  String get spMoveDates => '其日期和重复';

  @override
  String spMoveMore(int n) {
    return '另有 $n 项';
  }

  @override
  String get spMoveStays => '提醒和追踪仍留在你这里。';

  @override
  String get spMove => '移动';

  @override
  String get spMoved => '已移动。';

  @override
  String spCannotMove(String reason) {
    return '无法移动：$reason';
  }

  @override
  String get spAssignedTo => '指派给';

  @override
  String get spNobody => '无人';

  @override
  String get spAssignedToMe => '指派给我';

  @override
  String spChangedBy(String name, String time) {
    return '$name更改于$time';
  }

  @override
  String get spSpaceDetails => '详情';

  @override
  String get spNoSpaces => '此版本不支持空间。';

  @override
  String get spSyncNow => '立即同步';

  @override
  String get navDocuments => '文档';

  @override
  String get docNew => '新建文档';

  @override
  String get docNewSub => '新建子文档';

  @override
  String get docTitleLabel => '标题';

  @override
  String get docUntitled => '无标题';

  @override
  String get docSearchHint => '搜索文档和任务';

  @override
  String get docEmpty => '还没有文档。点击 + 添加，然后在其中输入 [[ 可链接到另一篇。';

  @override
  String get docTrash => '回收站';

  @override
  String get docTrashEmpty => '回收站是空的。';

  @override
  String get docLoading => '正在加载文档';

  @override
  String get docCouldNotLoad => '无法加载文档。';

  @override
  String docNoResults(String query) {
    return '未找到“$query”的相关内容。';
  }

  @override
  String get docResultsDocuments => '文档';

  @override
  String get docResultsTasks => '任务';

  @override
  String get docMoveUnder => '移到…下方';

  @override
  String get docPickParent => '移到下方';

  @override
  String get docTopLevel => '顶层';

  @override
  String get docHistory => '历史记录';

  @override
  String get docLinkItem => '链接到任务或目标…';

  @override
  String get docSaved => '已保存';

  @override
  String get docSaving => '正在保存…';

  @override
  String get docUnsaved => '尚未保存';

  @override
  String get docViewOnly => '仅查看';

  @override
  String get docTitleEdit => '编辑标题';

  @override
  String get docTitleDone => '完成标题编辑';

  @override
  String get docStopReading => '停止朗读';

  @override
  String get docLinksMenu => '反向链接和已链接项目';

  @override
  String get docInTrash => '此文档在回收站中。恢复后才能修改。';

  @override
  String get docUnreadable =>
      '无法显示此文档：它由更新版本的 LifeFlow 写入，或已损坏。其历史记录中可能有可打开的版本。';

  @override
  String get docGone => '此文档已不存在。';

  @override
  String get docBacklinks => '反向链接';

  @override
  String get docNoBacklinks => '还没有文档链接到这里。';

  @override
  String get docLinked => '已链接';

  @override
  String get docNoLinked => '未链接到任务、日程或目标。';

  @override
  String docLinksSummary(int backlinks, int linked) {
    String _temp0 = intl.Intl.pluralLogic(
      backlinks,
      locale: localeName,
      other: '$backlinks 个反向链接',
      one: '1 个反向链接',
      zero: '无反向链接',
    );
    String _temp1 = intl.Intl.pluralLogic(
      linked,
      locale: localeName,
      other: '$linked 个已链接项目',
      one: '1 个已链接项目',
      zero: '无已链接项目',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get docUnlink => '取消链接';

  @override
  String docRevision(int version) {
    return '版本 $version';
  }

  @override
  String get docReasonSave => '已保存';

  @override
  String get docReasonConflict => '两台设备同时更改时保留';

  @override
  String get docReasonRestore => '已恢复的早期版本';

  @override
  String docRevisionMeta(String reason, String when, String who) {
    return '$reason · $when · $who';
  }

  @override
  String get docByYou => '你';

  @override
  String docOnDevice(String who, String device) {
    return '$who，在$device上';
  }

  @override
  String get docRestoreVersion => '恢复此版本';

  @override
  String get docRestored => '已恢复为新版本。';

  @override
  String get docVersionUnreadable => '无法显示此版本。';

  @override
  String get docLinkPickerTitle => '链接到文档';

  @override
  String get docLinkPickerHint => '查找文档';

  @override
  String docCreateNamed(String title) {
    return '创建“$title”';
  }

  @override
  String docLinkInTrash(String title) {
    return '“$title”在回收站中。恢复后才能打开。';
  }

  @override
  String get docLinkMissing => '此链接指向的文档已不存在。';

  @override
  String docLinkCopied(String url) {
    return '已复制地址 $url';
  }

  @override
  String get docAttach => '添加附件';

  @override
  String docFileTooLarge(String size) {
    return '此文件超过 $size。';
  }

  @override
  String get docFileNotKept => '无法保存此文件。';

  @override
  String docFileElsewhere(String name, String size) {
    return '在另一台设备上 · $name · $size';
  }

  @override
  String docFileUnreadable(String name) {
    return '无法读取 · $name';
  }

  @override
  String docFileHere(String name, String size) {
    return '$name · $size';
  }

  @override
  String get docFileSaveCopy => '保存副本';

  @override
  String docFileSaved(String name) {
    return '已保存$name的副本。';
  }

  @override
  String docTrashed(String title) {
    return '“$title”及其子文档在回收站中。';
  }

  @override
  String get docItemDocuments => '文档';

  @override
  String get docPickItemTitle => '链接到任务或目标';

  @override
  String get docPickItemHint => '查找任务';

  @override
  String get docGoalsHeader => '目标';

  @override
  String docItemType(String type) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'task': '任务',
        'event': '日程',
        'goal': '目标',
        'other': '项目',
      },
    );
    return '$_temp0';
  }

  @override
  String get docItemMissing => '已不存在';

  @override
  String get docItemTrashed => '在回收站中';

  @override
  String get docItemDone => '已完成';

  @override
  String get docItemCancelled => '已取消';

  @override
  String get docPlaceholder => '在此书写。输入 [[ 可链接文档。';

  @override
  String get docToolParagraph => '正文';

  @override
  String get docToolHeading1 => '标题 1';

  @override
  String get docToolHeading2 => '标题 2';

  @override
  String get docToolHeading3 => '标题 3';

  @override
  String get docToolBullet => '项目符号列表';

  @override
  String get docToolNumbered => '编号列表';

  @override
  String get docToolTodo => '待办';

  @override
  String get docToolQuote => '引用';

  @override
  String get docToolCode => '代码块';

  @override
  String get docToolBold => '粗体';

  @override
  String get docToolItalic => '斜体';

  @override
  String get docToolUnderline => '下划线';

  @override
  String get docToolStrike => '删除线';

  @override
  String get docToolInlineCode => '代码';

  @override
  String get docToolLink => '链接到文档';

  @override
  String get docToolIndent => '增加缩进';

  @override
  String get docToolOutdent => '减少缩进';

  @override
  String get docToolUndo => '撤销';

  @override
  String get docToolRedo => '重做';

  @override
  String get docChangedElsewhere => '你书写期间，此文档也在另一台设备上被更改。两个版本都在其历史记录中。';

  @override
  String get docOpenAgain => '重新打开';

  @override
  String pdfOpen(String name) {
    return '打开$name';
  }

  @override
  String get pdfFind => '在 PDF 中查找';

  @override
  String get pdfFindHint => '查找';

  @override
  String pdfMatchOf(int index, int count) {
    return '第 $index 个，共 $count 个';
  }

  @override
  String get pdfNoMatches => '无匹配项';

  @override
  String pdfMatchCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个匹配项',
      one: '1 个匹配项',
    );
    return '$_temp0';
  }

  @override
  String get pdfFinding => '正在查找…';

  @override
  String get pdfPreviousMatch => '上一个匹配项';

  @override
  String get pdfNextMatch => '下一个匹配项';

  @override
  String get pdfCloseFind => '关闭查找';

  @override
  String get pdfZoomIn => '放大';

  @override
  String get pdfZoomOut => '缩小';

  @override
  String get pdfPreviousPage => '上一页';

  @override
  String get pdfNextPage => '下一页';

  @override
  String pdfPageOf(int page, int count) {
    return '第 $page 页，共 $count 页';
  }

  @override
  String get pdfCopy => '复制所选文字';

  @override
  String get pdfCopied => '已复制所选文字。';

  @override
  String get pdfCopyNotAllowed => '此 PDF 不允许复制文字。';

  @override
  String get pdfPasswordTitle => '密码';

  @override
  String pdfPasswordPrompt(String name) {
    return '“$name”受密码保护。';
  }

  @override
  String get pdfPasswordWrong => '密码不正确。请重试。';

  @override
  String get pdfPasswordOpen => '打开';

  @override
  String get pdfNeedsPassword => '此 PDF 需要密码才能打开。';

  @override
  String get pdfCannotOpen => '无法打开此 PDF。它可能已损坏。';

  @override
  String get pdfTryAgain => '重试';

  @override
  String get docResultsFiles => 'PDF 文件中';

  @override
  String docFileHitTitle(String name, int page) {
    return '$name，第 $page 页';
  }

  @override
  String docFileHitIn(String title) {
    return '位于“$title”';
  }

  @override
  String get docReadAloud => '朗读';

  @override
  String get ttsPlay => '朗读';

  @override
  String get ttsPause => '暂停';

  @override
  String get ttsClose => '停止朗读';

  @override
  String get ttsPrevious => '上一句';

  @override
  String get ttsNext => '下一句';

  @override
  String ttsSentenceOf(int n, int count) {
    return '第 $n 句，共 $count 句';
  }

  @override
  String get ttsSpeed => '语速';

  @override
  String ttsSpeedValue(String speed) {
    return '$speed×';
  }

  @override
  String get ttsVoice => '声音';

  @override
  String ttsVoiceItem(String name, String locale) {
    return '$name（$locale）';
  }

  @override
  String ttsLanguage(String language) {
    String _temp0 = intl.Intl.selectLogic(
      language,
      {
        'vi': '越南语',
        'en': '英语',
        'other': '此语言',
      },
    );
    return '$_temp0';
  }

  @override
  String ttsNoVoiceFor(String language) {
    return '此设备没有$language的语音。可以选择其他语音。';
  }

  @override
  String get ttsAddVoiceWindows => '添加方法：Windows 设置 → 时间和语言 → 语音 → 添加语音。';

  @override
  String get ttsAddVoiceAndroid =>
      '添加方法：Android 设置 → 文字转语音输出，然后安装语音引擎的语音数据（例如 Google 语音服务）。';

  @override
  String get ttsNoVoices => '此设备没有可用于朗读的语音。';

  @override
  String get ttsNothingToRead => '此文档中没有可朗读的文字。';

  @override
  String get ttsCouldNotRead => '朗读已停止：无法朗读这句话。';

  @override
  String get ttsLoading => '正在查找语音…';

  @override
  String get aiAssistant => '助手';

  @override
  String get aiPlanMyDay => '规划我的一天';

  @override
  String get aiFixConflicts => '解决冲突';

  @override
  String get aiPlanThisDay => '让助手规划这一天';

  @override
  String get aiAskAssistant => '询问助手';

  @override
  String aiDayLabel(String date) {
    return '日期：$date';
  }

  @override
  String get aiChangeDay => '更改日期';

  @override
  String get aiYourNote => '还有补充吗？（可选）';

  @override
  String get aiWorking => '助手正在处理…';

  @override
  String get aiStop => '停止';

  @override
  String get aiApprove => '批准';

  @override
  String get aiApproveAll => '全部批准';

  @override
  String get aiDismiss => '忽略';

  @override
  String get aiRegenerate => '重新生成';

  @override
  String get aiStatusProposed => '已建议';

  @override
  String get aiStatusApplied => '已应用';

  @override
  String get aiStatusStale => '已过期：此后内容有变化';

  @override
  String get aiStatusFailed => '无法应用';

  @override
  String get aiStatusDismissed => '已忽略';

  @override
  String get aiNothingChangesUntil => '批准之前不会有任何更改。';

  @override
  String get aiNothingToPlan => '当天没有可安排时间的未完成任务。';

  @override
  String get aiNoConflicts => '当天没有冲突。';

  @override
  String get aiNothingPlaced => '助手没有安排任何内容。';

  @override
  String get aiDeclinedNoEngine => '请先设置模型：设置 → 助手。';

  @override
  String get aiDeclinedPrivacy => '你允许的模型都不能接收这些数据，因此未发送任何内容。';

  @override
  String get aiDeclinedSpace => '助手只在你的个人空间中工作。';

  @override
  String get aiFailNotReady => '模型尚未就绪。请检查“设置 → 助手”。';

  @override
  String get aiFailUnauthorized => '服务商拒绝了该密钥。';

  @override
  String get aiFailRateLimited => '服务商要求稍等片刻。请稍后重试。';

  @override
  String get aiFailNetwork => '无法连接服务商。';

  @override
  String get aiFailCap => '这会超出每月的 token 上限，因此未发送。';

  @override
  String get aiFailRefused => '模型拒绝回答。';

  @override
  String get aiFailMalformed => '无法读取模型的回答。请重试。';

  @override
  String get aiFailStopped => '已停止。';

  @override
  String aiFailOther(String reason) {
    return '出了点问题：$reason';
  }

  @override
  String aiUnplaced(String names) {
    return '当天没有空档安排：$names';
  }

  @override
  String aiViaDevice(String model) {
    return '在此设备上 · $model';
  }

  @override
  String aiViaCloud(String model) {
    return '云端 · $model';
  }

  @override
  String get aiConsentTitle => '发送给云端模型？';

  @override
  String get aiConsentBody => '这些项目属于私密内容。只有你同意，才会发送给云端模型，且仅限本次请求。';

  @override
  String get aiConsentWaiting => '等待你的同意';

  @override
  String get aiConsentLeftOut => '绝不发送（不允许）';

  @override
  String get aiConsentSend => '发送';

  @override
  String get aiConsentWithout => '不含这些内容发送';

  @override
  String get aiClassPublic => '公开';

  @override
  String get aiClassPersonal => '个人';

  @override
  String get aiClassConfidential => '私密';

  @override
  String get aiClassRestricted => '健康或机密';

  @override
  String get aiHistory => '历史记录';

  @override
  String get aiNoHistory => '还没有对话。';

  @override
  String get navArchive => '归档';

  @override
  String get navTrash => '回收站';

  @override
  String get shelfArchive => '归档';

  @override
  String get shelfInside => '查看内容';

  @override
  String get shelfUnarchive => '取消归档';

  @override
  String shelfArchived(String title) {
    return '“$title”已归档';
  }

  @override
  String shelfUnarchived(String title) {
    return '“$title”已取消归档';
  }

  @override
  String get shelfArchiveEmpty => '没有已归档的内容。可将已处理完的内容归档：它只是被收起，不会被删除。';

  @override
  String get shelfTrashEmpty => '回收站是空的。';

  @override
  String get shelfAll => '全部';

  @override
  String get shelfTasks => '任务';

  @override
  String get shelfLists => '列表';

  @override
  String get shelfEvents => '日程';

  @override
  String get shelfDocuments => '文档';

  @override
  String shelfContents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '以及另外 $count 项',
      one: '以及另外 1 项',
    );
    return '$_temp0';
  }

  @override
  String shelfIn(String place) {
    return '位于$place';
  }

  @override
  String shelfWhenArchived(String date) {
    return '归档于$date';
  }

  @override
  String shelfWhenTrashed(String date) {
    return '删除于$date';
  }

  @override
  String get shelfMoveToTrash => '移到回收站';

  @override
  String get shelfRestore => '恢复';

  @override
  String shelfRestored(String title) {
    return '“$title”已恢复';
  }

  @override
  String get shelfDeleteForever => '永久删除';

  @override
  String get shelfDeleteTitle => '永久删除？';

  @override
  String shelfDeleteBody(String title) {
    return '“$title”及其相关内容将被永久删除，此设备和你的其他设备上都会删除。此操作无法撤销。';
  }

  @override
  String get shelfDeletedForever => '已永久删除';

  @override
  String get shelfEmptyTrash => '清空回收站';

  @override
  String shelfEmptyTrashBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 项内容',
      one: '1 项内容',
    );
    return '回收站中的 $_temp0将被永久删除，此设备和你的其他设备上都会删除。此操作无法撤销。';
  }

  @override
  String shelfTrashEmptied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已永久删除 $count 项',
      one: '已永久删除 1 项',
    );
    return '$_temp0';
  }

  @override
  String get shelfKeepFor => '回收站内容保留';

  @override
  String get shelfKeepHelp => '超过期限后将被永久删除。';

  @override
  String shelfDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days 天',
      one: '1 天',
    );
    return '$_temp0';
  }

  @override
  String get shelfNever => '直到我清空回收站';

  @override
  String get shelfShowScheduled => '在日历和时间线上显示已归档项目';

  @override
  String get shelfShowScheduledHelp => '已归档且有安排的任务和日程会保留在原位置。关闭后将隐藏。';

  @override
  String get navAssistant => '助手';

  @override
  String get aiChatHint => '询问计划和文档，或请求更改';

  @override
  String get aiChatSend => '发送';

  @override
  String get aiNewChat => '新对话';

  @override
  String get aiChatIntro => '可询问所有空间中的任务、日程和文档。助手也可以建议更改你个人空间中的任务。批准之前不会有任何更改。';

  @override
  String get aiNotAvailable => '此版本的应用不支持助手。';

  @override
  String get aiSettingsMenu => '助手设置';

  @override
  String get aiYou => '你';

  @override
  String get aiDeleteSession => '删除对话';

  @override
  String get aiSessionDeleted => '对话已移到回收站';

  @override
  String get aiAskTitle => '询问此文档';

  @override
  String get aiAskHint => '你的问题';

  @override
  String get aiAsk => '提问';

  @override
  String get aiSettingsHint => '此设备上的模型、云端模型、规划的时段';

  @override
  String get aiLocalModels => '此设备上的模型';

  @override
  String get aiRecommended => '推荐';

  @override
  String get aiSlowHere => '在此设备上较慢：不推荐';

  @override
  String aiModelFacts(String size, String license, String memory) {
    return '$size · $license · 约需 $memory GB 内存';
  }

  @override
  String get aiDownload => '下载';

  @override
  String aiDownloading(int percent) {
    return '正在下载… $percent%';
  }

  @override
  String get aiUse => '使用';

  @override
  String get aiInUse => '使用中';

  @override
  String get aiDelete => '删除';

  @override
  String get aiOwnFile => '自己的文件';

  @override
  String get aiUseModelFile => '使用模型文件（GGUF）';

  @override
  String get aiModelFilePath => 'GGUF 文件路径';

  @override
  String get aiSlowWarningTitle => '本地模型在手机上很慢';

  @override
  String get aiSlowWarningBody =>
      '在手机上，即使最小的模型也要约 2 分钟才能加载，每次回答最多需要几分钟。这里更适合使用带自己密钥的云端模型。仍要下载吗？';

  @override
  String get aiDownloadAnyway => '仍然下载';

  @override
  String aiDownloadBody(String size) {
    return '将下载 $size。建议使用 Wi-Fi。';
  }

  @override
  String get aiPreferred => '优先尝试';

  @override
  String get aiEngineDevice => '此设备上的模型';

  @override
  String get aiEngineCloud => '云端模型';

  @override
  String get aiCloud => '云端模型';

  @override
  String get aiCloudOn => '使用云端模型';

  @override
  String get aiCloudOnHint => '默认关闭。私密项目仅在你同意后发送；健康数据绝不发送。';

  @override
  String get aiProvider => '服务商';

  @override
  String get aiAddress => '地址 (https://…)';

  @override
  String get aiKey => 'API 密钥';

  @override
  String get aiKeySaved => '已保存此服务商的密钥';

  @override
  String get aiNoKey => '未保存此服务商的密钥';

  @override
  String get aiSaveKey => '保存密钥';

  @override
  String get aiForgetKey => '删除密钥';

  @override
  String get aiModel => '模型';

  @override
  String get aiLoadModels => '加载模型列表';

  @override
  String get aiCap => '每月 token 上限（留空：不限）';

  @override
  String aiUsed(int count) {
    return '本月已用 $count 个 token';
  }

  @override
  String get aiHours => '每日计划的时段';

  @override
  String get aiFrom => '从';

  @override
  String get aiTo => '到';

  @override
  String get aiLanguage => '计划语言';

  @override
  String get aiLangVi => 'Tiếng Việt';

  @override
  String get aiLangEn => 'English';

  @override
  String get aiSaved => '已保存';

  @override
  String aiModelsFailed(String reason) {
    return '无法加载模型列表：$reason';
  }

  @override
  String aiDownloadFailed(String reason) {
    return '下载失败：$reason';
  }

  @override
  String get aiNotGguf => '这不是 GGUF 模型文件。';

  @override
  String get extraOtherTimes => '其他时间';

  @override
  String get extraNone => '无其他时间';

  @override
  String get extraAdd => '添加其他时间…';

  @override
  String extraAddTitle(String title) {
    return '$title的其他时间';
  }

  @override
  String extraChangeTitle(String title) {
    return '更改$title的这个时间';
  }

  @override
  String get extraChange => '更改此时间…';

  @override
  String get extraEditRepeat => '编辑此重复…';

  @override
  String get extraRemove => '移除此时间';

  @override
  String get extraRemoveAll => '移除所有这些时间';

  @override
  String extraRemoveTooltip(String what) {
    return '移除$what';
  }

  @override
  String get extraAnother => '其他时间';

  @override
  String get extraMove => '移动此时间…';

  @override
  String get extraUndoChange => '撤销对此时间的更改';

  @override
  String aiTerms(String provider) {
    return '$provider如何使用你的数据（其条款）';
  }

  @override
  String get aiTermsCopied => '链接已复制：请在浏览器中打开';

  @override
  String get calScheduleEvent => '在此安排日程…';

  @override
  String get calPickEvent => '安排哪个日程？';

  @override
  String get calFilterTitle => '按标题筛选';

  @override
  String get calNoTasks => '还没有任务。';

  @override
  String get calNoEvents => '没有可安排的日程。已取消的日程需先取消“已取消”状态。';

  @override
  String get calNoMatch => '没有匹配项。';

  @override
  String spSpaceNow(String name) {
    return '空间：$name';
  }

  @override
  String get spCollapse => '收起空间';

  @override
  String get docToolColor => '文字颜色';

  @override
  String get docToolHighlight => '高亮';

  @override
  String get docColorNone => '无颜色';

  @override
  String get docHighlightNone => '无高亮';

  @override
  String get colRed => '红色';

  @override
  String get colOrange => '橙色';

  @override
  String get colGreen => '绿色';

  @override
  String get colBlue => '蓝色';

  @override
  String get colPurple => '紫色';

  @override
  String get colGrey => '灰色';

  @override
  String get colYellow => '黄色';

  @override
  String get colPink => '粉色';

  @override
  String get docKeepReading => '继续阅读';

  @override
  String get docAdd => '添加';

  @override
  String get language => '语言';

  @override
  String get languageSystem => '系统语言';

  @override
  String get languageSystemHint => 'LifeFlow 支持此设备的语言时使用该语言，否则使用英语。';

  @override
  String get languageChoose => '选择语言';

  @override
  String get languageNote => '应用的部分内容尚未翻译，仍显示英文。';

  @override
  String get docViewAs => '查看方式';

  @override
  String get docViewList => '列表';

  @override
  String get docViewGrid => '网格';

  @override
  String docSubCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 篇子文档',
      one: '1 篇子文档',
    );
    return '$_temp0';
  }

  @override
  String get docGridUp => '返回上一级';

  @override
  String get docGridFolderEmpty => '这里没有子文档。';

  @override
  String docCardLabel(String title, String date) {
    return '$title，$date';
  }

  @override
  String get docAddPdf => '添加 PDF';

  @override
  String get docAddPdfHint => '内含该文件的文档';

  @override
  String docNotPdf(String name) {
    return '$name 不是 PDF 文件。';
  }

  @override
  String get docPdfNotAttached => '文档已创建，但无法放入该 PDF。';

  @override
  String get docOpenLinked => '打开';

  @override
  String get docPreviewEmpty => '此文档为空。';

  @override
  String get docPreviewMore => '文档还有更多内容。';

  @override
  String get docPreviewOpenHint => '打开可阅读全部内容，也可在此继续阅读。';

  @override
  String get spExpand => '显示空间';

  @override
  String get calDoneReopens => '已完成 · 安排后将重新打开';

  @override
  String get calCancelledEvent => '已取消 · 请先取消“已取消”状态';
}
