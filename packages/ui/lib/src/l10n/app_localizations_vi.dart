// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get profiles => 'Hồ sơ';

  @override
  String get couldNotLoadProfiles => 'Không thể tải hồ sơ.';

  @override
  String get profilesOnThisDevice => 'Hồ sơ trên thiết bị này';

  @override
  String get active => 'Đang dùng';

  @override
  String get signInToOpen => 'Đăng nhập để mở';

  @override
  String get switchLabel => 'Chuyển';

  @override
  String deleteValue(Object value) {
    return 'Xóa \"$value\"?';
  }

  @override
  String get cancel => 'Hủy';

  @override
  String get deleteProfile => 'Xóa hồ sơ';

  @override
  String get loadingProfiles => 'Đang tải hồ sơ';

  @override
  String deleteValue2(Object value) {
    return 'Xóa $value';
  }

  @override
  String get appearance => 'Giao diện';

  @override
  String get system => 'Hệ thống';

  @override
  String get light => 'Sáng';

  @override
  String get dark => 'Tối';

  @override
  String get settings => 'Cài đặt';

  @override
  String get tasks => 'Công việc';

  @override
  String get movingATaskWithSubtasksTo =>
      'Khi chuyển công việc có công việc con vào thùng rác';

  @override
  String get keptSubtasksMoveUpOneLevel =>
      'Công việc con được giữ lại sẽ lên một cấp.';

  @override
  String get thisSettingCouldNotBeLoaded => 'Không thể tải cài đặt này.';

  @override
  String get askEveryTime => 'Luôn hỏi';

  @override
  String get moveTheSubtasksToTheTrash =>
      'Chuyển cả công việc con vào thùng rác';

  @override
  String get keepTheSubtasks => 'Giữ công việc con';

  @override
  String get about => 'Giới thiệu';

  @override
  String get openSourceLicenses => 'Giấy phép mã nguồn mở';

  @override
  String get theLicensesOfTheSoftwareLifeflow =>
      'Giấy phép của các phần mềm dùng để xây dựng LifeFlow.';

  @override
  String get calendar => 'Lịch';

  @override
  String get theseSettingsCouldNotBeLoaded => 'Không thể tải các cài đặt này.';

  @override
  String get weekStartsOn => 'Tuần bắt đầu vào';

  @override
  String get monday => 'Thứ Hai';

  @override
  String get sunday => 'Chủ Nhật';

  @override
  String get newMonthlyRepeatsInAMonth =>
      'Lặp hằng tháng mới trong tháng không có ngày đó';

  @override
  String get forExampleThe31stInApril =>
      'Ví dụ ngày 31 trong tháng 4. Các lặp hiện có giữ nguyên lựa chọn.';

  @override
  String get skipThatMonth => 'Bỏ qua tháng đó';

  @override
  String get useTheLastDayOfThe => 'Dùng ngày cuối tháng';

  @override
  String get mostItemsInOneView => 'Số mục tối đa trong một chế độ xem';

  @override
  String settingMaxOccurrences(Object maxOccurrences) {
    return '$maxOccurrences';
  }

  @override
  String get longestRangeInDays => 'Khoảng dài nhất (ngày)';

  @override
  String settingMaxWindowDays(Object maxWindowDays) {
    return '$maxWindowDays';
  }

  @override
  String get reminders => 'Nhắc nhở';

  @override
  String get theReminderStatusCouldNotBe =>
      'Không thể đọc trạng thái nhắc nhở.';

  @override
  String get thisDeviceDoesNotShowReminders =>
      'Thiết bị này không hiển thị nhắc nhở.';

  @override
  String get notificationsAreOffForLifeflow =>
      'Thông báo của LifeFlow đang tắt';

  @override
  String get turnLifeflowOnInYourSystem =>
      'Bật LifeFlow trong cài đặt thông báo của hệ thống để xem nhắc nhở.';

  @override
  String get remindersWillNotShowUntilYou =>
      'Nhắc nhở sẽ không hiển thị cho đến khi bạn cho phép.';

  @override
  String get allow => 'Cho phép';

  @override
  String get remindersAreOn => 'Nhắc nhở đang bật';

  @override
  String get remindersMayArriveAFewMinutes =>
      'Nhắc nhở có thể đến trễ vài phút';

  @override
  String get allowExactRemindersToGetThem =>
      'Cho phép nhắc nhở chính xác để nhận đúng từng phút.';

  @override
  String get save => 'Lưu';

  @override
  String fromMinToMax(Object min, Object max) {
    return 'Từ $min đến $max';
  }

  @override
  String get account => 'Tài khoản';

  @override
  String get signOut => 'Đăng xuất';

  @override
  String get signIn => 'Đăng nhập';

  @override
  String get signInIsNotConfiguredIn => 'Bản dựng này chưa cấu hình đăng nhập.';

  @override
  String get signOut2 => 'Đăng xuất?';

  @override
  String get moveYourDataToThisAccount =>
      'Chuyển dữ liệu của bạn sang tài khoản này?';

  @override
  String get newSpace => 'Không gian mới';

  @override
  String get moveMyData => 'Chuyển dữ liệu của tôi';

  @override
  String get orUseEmail => 'hoặc dùng email';

  @override
  String get signingIn => 'Đang đăng nhập';

  @override
  String get email => 'Email';

  @override
  String get password => 'Mật khẩu';

  @override
  String get yourData => 'Dữ liệu của bạn';

  @override
  String get exportThisProfile => 'Xuất hồ sơ này';

  @override
  String get restoreFromAFile => 'Khôi phục từ tệp';

  @override
  String get undoLastRestore => 'Hoàn tác lần khôi phục gần nhất';

  @override
  String get exportThisProfile2 => 'Xuất hồ sơ này?';

  @override
  String get exportLabel => 'Xuất';

  @override
  String get thisFileDiffersFromThisProfile =>
      'Tệp này khác với hồ sơ hiện tại';

  @override
  String restoreOnlyInFile(Object onlyInFile) {
    return 'Chỉ có trong tệp: $onlyInFile';
  }

  @override
  String restoreOnlyOnDevice(Object onlyOnDevice) {
    return 'Chỉ có trên thiết bị này: $onlyOnDevice';
  }

  @override
  String get overwriteEverything => 'Ghi đè tất cả';

  @override
  String get merge => 'Hợp nhất';

  @override
  String get useTheNewerVersion => 'Dùng phiên bản mới hơn';

  @override
  String get addWhatIsOnlyInThe => 'Thêm những gì chỉ có trong tệp';

  @override
  String get someSubtasksWouldNotFit => 'Một số công việc con sẽ không khớp';

  @override
  String get keepThisDeviceSParents => 'Giữ công việc cha của thiết bị này';

  @override
  String get ok => 'OK';

  @override
  String get aFocusSessionIsRunning => 'Một phiên tập trung đang chạy';

  @override
  String get endItFirstOnlyOneSession =>
      'Hãy kết thúc phiên đó trước: chỉ chạy được một phiên cùng lúc.';

  @override
  String get openIt => 'Mở phiên';

  @override
  String get endTheSession => 'Kết thúc phiên?';

  @override
  String get keepGoing => 'Tiếp tục';

  @override
  String get pomodoro => 'Pomodoro';

  @override
  String get stopwatch => 'Bấm giờ';

  @override
  String get countsUpUntilYouEndIt => 'Đếm lên cho đến khi bạn kết thúc.';

  @override
  String get start => 'Bắt đầu';

  @override
  String get focus => 'Tập trung';

  @override
  String get timeIsUp => 'Hết giờ';

  @override
  String get paused => 'Đã tạm dừng';

  @override
  String focusedValue(Object value) {
    return 'Đã tập trung $value';
  }

  @override
  String get end => 'Kết thúc';

  @override
  String get cancelTheSession => 'Hủy phiên?';

  @override
  String get nothingIsRecorded => 'Sẽ không có gì được ghi lại.';

  @override
  String get keepIt => 'Giữ lại';

  @override
  String get cancelIt => 'Hủy phiên';

  @override
  String get cancelSession => 'Hủy phiên';

  @override
  String get yourStopwatchIsStillRunning => 'Đồng hồ bấm giờ vẫn đang chạy';

  @override
  String get endNow => 'Kết thúc ngay';

  @override
  String get resume => 'Tiếp tục';

  @override
  String get yourPomodoroEndedWhileLifeflowWas =>
      'Pomodoro đã kết thúc khi LifeFlow đang đóng';

  @override
  String get discard => 'Bỏ';

  @override
  String get countUntilNow => 'Tính đến bây giờ';

  @override
  String get countUntilItEnded => 'Tính đến lúc kết thúc';

  @override
  String get aFocusSessionCouldNotBe =>
      'Không thể khôi phục một phiên tập trung';

  @override
  String get minutes => 'Phút';

  @override
  String get close => 'Đóng';

  @override
  String get endFocus => 'Kết thúc tập trung';

  @override
  String get changeAClosedPeriod => 'Thay đổi một giai đoạn đã đóng?';

  @override
  String get changeIt => 'Thay đổi';

  @override
  String habitPageTitle(Object taskTitle) {
    return 'Thói quen và chỉ tiêu: $taskTitle';
  }

  @override
  String get couldNotLoadThisTask => 'Không thể tải công việc này.';

  @override
  String get thisTaskNoLongerExists => 'Công việc này không còn tồn tại.';

  @override
  String get trackAsAHabit => 'Theo dõi như thói quen';

  @override
  String get eachPeriodIsSavedAsDone =>
      'Mỗi giai đoạn được lưu là đã xong hoặc bỏ lỡ (hoặc đạt, nếu có chỉ tiêu).';

  @override
  String get habitsUsuallyRepeat => 'Thói quen thường lặp lại';

  @override
  String get withoutARepeatThisHabitHas =>
      'Nếu không lặp, thói quen này chỉ có một giai đoạn.';

  @override
  String get everyDay => 'Mỗi ngày';

  @override
  String get addATargetToMeasureProgress => 'Thêm chỉ tiêu để đo tiến độ.';

  @override
  String get iTickIt => 'Tôi tự đánh dấu';

  @override
  String get fromMeasurements => 'Từ các số đo';

  @override
  String get add => 'Thêm';

  @override
  String get noRunningPeriod => 'Không có giai đoạn đang chạy';

  @override
  String get addAPastValue => 'Thêm giá trị trong quá khứ';

  @override
  String get noEndedPeriodsYet => 'Chưa có giai đoạn nào kết thúc.';

  @override
  String get noMeasurementsYet => 'Chưa có số đo nào.';

  @override
  String get correct => 'Sửa…';

  @override
  String get withdraw => 'Rút lại';

  @override
  String get theDayItCountsFor => 'Ngày được tính';

  @override
  String get target => 'Chỉ tiêu';

  @override
  String get loading => 'Đang tải';

  @override
  String get removeTarget => 'Xóa chỉ tiêu';

  @override
  String get currentStreak => 'Chuỗi hiện tại';

  @override
  String get last30Days => '30 ngày qua';

  @override
  String get allTime => 'Từ trước đến nay';

  @override
  String labelValue(Object label, Object value) {
    return '$label: $value';
  }

  @override
  String measurementActions(Object value, Object value2) {
    return 'Thao tác cho giá trị $value của $value2';
  }

  @override
  String get correctTheValue => 'Sửa giá trị';

  @override
  String get value2 => 'Giá trị';

  @override
  String get noteOptional => 'Ghi chú (không bắt buộc)';

  @override
  String get typeLabel => 'Loại';

  @override
  String get unit => 'Đơn vị';

  @override
  String get eachPeriodCountsThe => 'Mỗi giai đoạn tính';

  @override
  String get goals => 'Mục tiêu';

  @override
  String get archived => 'Đã lưu trữ';

  @override
  String get trash => 'Thùng rác';

  @override
  String get couldNotLoadTheGoals => 'Không thể tải các mục tiêu.';

  @override
  String get restore => 'Khôi phục';

  @override
  String get edit => 'Sửa…';

  @override
  String get markAsDone => 'Đánh dấu đã xong';

  @override
  String get markAsActive => 'Đánh dấu đang thực hiện';

  @override
  String get archive => 'Lưu trữ';

  @override
  String get unarchive => 'Bỏ lưu trữ';

  @override
  String get moveToTrash => 'Chuyển vào thùng rác';

  @override
  String get thisGoalIsInTheTrash =>
      'Mục tiêu này đang ở trong thùng rác hoặc không còn tồn tại.';

  @override
  String get archivedUnarchiveItToChangeIt =>
      'Đã lưu trữ: hãy bỏ lưu trữ để thay đổi.';

  @override
  String get withMilestonesProgressCountsTheMilestones =>
      'Khi có cột mốc, tiến độ được tính theo các cột mốc bạn đã đánh dấu.';

  @override
  String get noMilestonesWithoutThemProgressComes =>
      'Chưa có cột mốc. Nếu không có, tiến độ lấy từ các công việc và thói quen đã liên kết.';

  @override
  String dueValue(Object value) {
    return 'Hạn $value';
  }

  @override
  String get remove => 'Xóa';

  @override
  String get addMilestone => 'Thêm cột mốc';

  @override
  String get nothingLinkedYet => 'Chưa liên kết gì.';

  @override
  String get linkATaskOrHabit => 'Liên kết công việc hoặc thói quen';

  @override
  String get linkAnEvent => 'Liên kết sự kiện';

  @override
  String goalsForTitle(Object title) {
    return 'Mục tiêu của $title';
  }

  @override
  String get noGoalsYetAddOneIn => 'Chưa có mục tiêu. Hãy thêm ở tab Mục tiêu.';

  @override
  String twoPartsDot(Object value, Object value2) {
    return '$value · $value2';
  }

  @override
  String get goal => 'Mục tiêu';

  @override
  String get project => 'Dự án';

  @override
  String get newGoalOrProject => 'Mục tiêu hoặc dự án mới';

  @override
  String get loadingGoals => 'Đang tải mục tiêu';

  @override
  String progressValue(Object value) {
    return 'Tiến độ: $value';
  }

  @override
  String actionsForTitle(Object title) {
    return 'Thao tác cho $title';
  }

  @override
  String actionsForTheMilestoneTitle(Object title) {
    return 'Thao tác cho cột mốc $title';
  }

  @override
  String clearLabel(Object label) {
    return 'Xóa $label';
  }

  @override
  String get title => 'Tiêu đề';

  @override
  String get descriptionOptional => 'Mô tả (không bắt buộc)';

  @override
  String get targetDate => 'Ngày mục tiêu';

  @override
  String get due => 'Hạn';

  @override
  String goalTrashedKeepsItems(Object title) {
    return 'Đã chuyển \"$title\" vào thùng rác. Các công việc và sự kiện của mục tiêu vẫn được giữ.';
  }

  @override
  String eventSavedRemindersFailed(Object value) {
    return 'Đã lưu sự kiện nhưng chưa lưu được nhắc nhở: $value';
  }

  @override
  String get eventMovedToTheTrash => 'Đã chuyển sự kiện vào thùng rác.';

  @override
  String get allDayAllDayEventsNever =>
      'Cả ngày. Sự kiện cả ngày không bao giờ được tính là trùng giờ.';

  @override
  String get noCalendar => 'Không có lịch';

  @override
  String get undo => 'Hoàn tác';

  @override
  String get locationOptional => 'Địa điểm (không bắt buộc)';

  @override
  String schedulePageTitle(Object taskTitle) {
    return 'Lịch trình: $taskTitle';
  }

  @override
  String get removeSchedule => 'Xóa lịch trình';

  @override
  String get calendars => 'Lịch';

  @override
  String get couldNotLoadTheCalendars => 'Không thể tải danh sách lịch.';

  @override
  String get noCalendarsYetEventsCanAlso =>
      'Chưa có lịch nào. Sự kiện cũng có thể không thuộc lịch nào.';

  @override
  String moveNameToTheTrash(Object name) {
    return 'Chuyển \"$name\" vào thùng rác?';
  }

  @override
  String get itsEventsStayWithoutACalendar =>
      'Các sự kiện của lịch vẫn được giữ, nhưng không thuộc lịch nào.';

  @override
  String get newCalendar => 'Lịch mới';

  @override
  String editName(Object name) {
    return 'Sửa $name';
  }

  @override
  String get editCalendar => 'Sửa lịch';

  @override
  String moveNameToTheTrash2(Object name) {
    return 'Chuyển $name vào thùng rác';
  }

  @override
  String get name => 'Tên';

  @override
  String get timeZone => 'Múi giờ';

  @override
  String get repeat => 'Lặp lại';

  @override
  String get every => 'Mỗi';

  @override
  String get withNoDayChosenItRepeats =>
      'Nếu không chọn ngày, sẽ lặp vào thứ của ngày bắt đầu.';

  @override
  String get lastDate => 'Ngày cuối';

  @override
  String get thisDevice => 'Thiết bị này';

  @override
  String get custom => 'Tùy chỉnh…';

  @override
  String get atADateAndTime => 'Vào ngày và giờ…';

  @override
  String get addReminder => 'Thêm nhắc nhở';

  @override
  String get setADateToBeReminded => 'Đặt một ngày để được nhắc trước đó.';

  @override
  String get remindBefore => 'Nhắc trước';

  @override
  String labelTime(Object label) {
    return 'Giờ $label';
  }

  @override
  String removeLabelTime(Object label) {
    return 'Xóa giờ $label';
  }

  @override
  String removeLabel(Object label) {
    return 'Xóa $label';
  }

  @override
  String get number => 'Số';

  @override
  String get times => 'Lần';

  @override
  String get search => 'Tìm kiếm';

  @override
  String get remindAt => 'Nhắc lúc';

  @override
  String get openNavigationMenu => 'Mở menu điều hướng';

  @override
  String storageWarningMessage(Object message) {
    return 'Cảnh báo bộ nhớ. $message';
  }

  @override
  String restoreInBothDifferent(Object differing, Object newerInFile) {
    return 'Có ở cả hai nhưng khác nhau: $differing (mới hơn trong tệp: $newerInFile)';
  }

  @override
  String get restoreOverwriteHint =>
      'Hồ sơ này sẽ giống hệt tệp. Các mục chỉ có trên thiết bị này sẽ được chuyển vào thùng rác.';

  @override
  String get restoreMergeHint =>
      'Giữ dữ liệu của thiết bị này và lấy từ tệp những gì bạn chọn bên dưới.';

  @override
  String get restoreNewerHint =>
      'Với các mục có ở cả hai, giữ mục được thay đổi gần nhất.';

  @override
  String get restoreUndoHint =>
      'Dữ liệu hiện tại được giữ lại, nên sau đó bạn có thể hoàn tác lần khôi phục này.';

  @override
  String focusEndQuestion(Object duration) {
    return 'Đã tập trung $duration. Lưu sẽ ghi lại thời gian bạn đã làm việc, không đánh dấu hoàn thành công việc.';
  }

  @override
  String get timeIsUpLower => 'hết giờ';

  @override
  String focusBarLabel(Object what, Object time) {
    return 'Tập trung: $what, $time. Mở';
  }

  @override
  String focusBarLabelPaused(Object what, Object time) {
    return 'Tập trung: $what, $time, đã tạm dừng. Mở';
  }

  @override
  String focusBarText(Object time, Object what) {
    return '$time · $what';
  }

  @override
  String focusBarTextPaused(Object time, Object what) {
    return '$time · $what · tạm dừng';
  }

  @override
  String focusOverdueContent(Object title, Object minutes) {
    return '$title: $minutes phút. Bạn muốn lưu như thế nào?';
  }

  @override
  String focusUnrecoverableContent(Object reason) {
    return 'Phiên được giữ nguyên như đã lưu và chưa ghi lại gì cho phiên ($reason). Bạn có thể bắt đầu phiên mới.';
  }

  @override
  String get eventRepeatHint =>
      'Thay đổi ở đây áp dụng cho mọi lần sự kiện này lặp lại. Để chỉ đổi một lần, hãy dùng thao tác của lần đó trong lịch.';

  @override
  String get closedPeriodContent =>
      'Giai đoạn này đã kết thúc và kết quả đã được lưu. Thay đổi sẽ được đánh giá theo chỉ tiêu của giai đoạn đó và được ghi lại.';

  @override
  String goalUnlink(Object item) {
    return 'Hủy liên kết $item';
  }

  @override
  String get goalUnlinkItem => 'mục';

  @override
  String drawerProfileLabel(Object name) {
    return 'Hồ sơ: $name. Mở hồ sơ';
  }

  @override
  String drawerProfileLabelWithStatus(Object name, Object status) {
    return 'Hồ sơ: $name, $status. Mở hồ sơ';
  }

  @override
  String get ovEmpty =>
      'Chưa có công việc nào. Dùng nút + để thêm công việc đầu tiên.';

  @override
  String get ovLoading => 'Đang tải công việc';

  @override
  String get ovLoadError => 'Không thể tải công việc.';

  @override
  String get ovNotInAList => 'Không thuộc danh sách nào';

  @override
  String get ovAddMenu => 'Thêm';

  @override
  String get ovCloseAddMenu => 'Đóng menu thêm';

  @override
  String get ovAddTask => 'Thêm công việc';

  @override
  String get ovNewList => 'Danh sách mới';

  @override
  String get ovNewEvent => 'Sự kiện mới';

  @override
  String get ovNewTask => 'Công việc mới';

  @override
  String get ovNewSubtask => 'Công việc con mới';

  @override
  String get ovRenameTask => 'Đổi tên công việc';

  @override
  String get ovRenameList => 'Đổi tên danh sách';

  @override
  String get ovRename => 'Đổi tên';

  @override
  String get ovFocus => 'Tập trung…';

  @override
  String get ovSchedule => 'Lịch trình…';

  @override
  String get ovHabitAndTarget => 'Thói quen và chỉ tiêu…';

  @override
  String get ovGoals => 'Mục tiêu…';

  @override
  String get ovAddSubtask => 'Thêm công việc con';

  @override
  String get ovAddEvent => 'Thêm sự kiện';

  @override
  String get ovColour => 'Màu…';

  @override
  String get ovMoveUp => 'Di chuyển lên';

  @override
  String get ovMoveDown => 'Di chuyển xuống';

  @override
  String get ovIndent => 'Đặt làm công việc con của công việc phía trên';

  @override
  String get ovOutdent => 'Đưa lên một cấp';

  @override
  String get ovMoveToList => 'Chuyển đến danh sách…';

  @override
  String get ovMoveToListTitle => 'Chuyển đến danh sách';

  @override
  String get ovNoList => 'Không có danh sách';

  @override
  String get ovColourTitle => 'Màu';

  @override
  String get ovNoColour => 'Không có màu';

  @override
  String get ovColorRed => 'Đỏ';

  @override
  String get ovColorOrange => 'Cam';

  @override
  String get ovColorAmber => 'Hổ phách';

  @override
  String get ovColorOlive => 'Ô liu';

  @override
  String get ovColorGreen => 'Xanh lá';

  @override
  String get ovColorTeal => 'Xanh mòng két';

  @override
  String get ovColorCyan => 'Lục lam';

  @override
  String get ovColorBlue => 'Xanh dương';

  @override
  String get ovColorIndigo => 'Chàm';

  @override
  String get ovColorPurple => 'Tím';

  @override
  String get ovColorPink => 'Hồng';

  @override
  String get ovColorBrown => 'Nâu';

  @override
  String ovComplete(Object title) {
    return 'Hoàn thành $title';
  }

  @override
  String ovMarkNotDone(Object title) {
    return 'Đánh dấu chưa xong: $title';
  }

  @override
  String ovDoneFromMeasurements(Object title) {
    return 'Đã xong theo số đo: $title';
  }

  @override
  String ovExpand(Object title) {
    return 'Mở rộng $title';
  }

  @override
  String ovCollapse(Object title) {
    return 'Thu gọn $title';
  }

  @override
  String ovDragHandle(Object title) {
    return 'Kéo $title để di chuyển';
  }

  @override
  String ovListTrashed(Object title) {
    return 'Đã chuyển \"$title\" vào thùng rác cùng các công việc và sự kiện của danh sách.';
  }

  @override
  String ovColourSwatch(Object name) {
    return '$name';
  }

  @override
  String ovEventLabel(Object title) {
    return 'Sự kiện: $title';
  }

  @override
  String ovItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mục',
      one: '1 mục',
      zero: 'Trống',
    );
    return '$_temp0';
  }

  @override
  String get tlTimeline => 'Dòng thời gian';

  @override
  String get tlGoToToday => 'Đến hôm nay';

  @override
  String get tlAllDay => 'Cả ngày';

  @override
  String get tlNothingPlanned =>
      'Chưa có gì được lên kế hoạch. Các công việc và sự kiện bạn lên lịch sẽ hiện ở đây.';

  @override
  String get tlNothingThisDay => 'Chưa có kế hoạch.';

  @override
  String get tlShowMonth => 'Hiện lịch tháng';

  @override
  String get tlHideMonth => 'Ẩn lịch tháng';

  @override
  String get tlTruncated => 'Chưa hiển thị toàn bộ';

  @override
  String get tlTruncatedHint =>
      'Có nhiều mục hơn giới hạn trong Cài đặt → Lịch.';

  @override
  String get tlLoading => 'Đang tải dòng thời gian';

  @override
  String tlOverdue(int count) {
    return 'Quá hạn ($count)';
  }

  @override
  String get tlShowOverdue => 'Hiện các công việc quá hạn';

  @override
  String get tlHideOverdue => 'Ẩn các công việc quá hạn';

  @override
  String tlDayHeader(Object relative, Object date) {
    return '$relative · $date';
  }

  @override
  String get calDay => 'Ngày';

  @override
  String get calWeek => 'Tuần';

  @override
  String get calMonth => 'Tháng';

  @override
  String get calYear => 'Năm';

  @override
  String get calGoToToday => 'Đến hôm nay';

  @override
  String get calPrevious => 'Trước';

  @override
  String get calNext => 'Sau';

  @override
  String get calZoomIn => 'Phóng to';

  @override
  String get calZoomOut => 'Thu nhỏ';

  @override
  String get calShowNight => 'Hiện các giờ ban đêm';

  @override
  String get calHideNight => 'Ẩn các giờ ban đêm';

  @override
  String calNightFold(Object from, Object to) {
    return 'Đã ẩn $from–$to. Hiện';
  }

  @override
  String get calOpenTimeline => 'Mở Dòng thời gian';

  @override
  String get calMore => 'Thêm';

  @override
  String get moreOptions => 'Tùy chọn khác';

  @override
  String get calManageCalendars => 'Quản lý lịch';

  @override
  String get calNewEvent => 'Sự kiện mới';

  @override
  String get calNewTask => 'Công việc mới';

  @override
  String get calScheduleTask => 'Lên lịch công việc tại đây…';

  @override
  String calSlotTitle(Object date, Object time) {
    return '$date lúc $time';
  }

  @override
  String get calPickTask => 'Lên lịch cho công việc nào?';

  @override
  String get calNoUnscheduled =>
      'Mọi công việc chưa xong đều đã có lịch trình.';

  @override
  String get calNow => 'Bây giờ';

  @override
  String get calLoading => 'Đang tải lịch';

  @override
  String get calLoadError => 'Không thể tải lịch.';

  @override
  String calDayItems(Object date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mục',
      one: '1 mục',
      zero: 'chưa có kế hoạch',
    );
    return '$date, $_temp0';
  }

  @override
  String calAllDayMore(int count) {
    return '+$count';
  }

  @override
  String get calNightHours => 'Giờ ban đêm';

  @override
  String get calNightHoursHint =>
      'Được ẩn trong lưới ngày và tuần cho đến khi bạn hiện chúng.';

  @override
  String calNightFrom(Object time) {
    return 'Từ $time';
  }

  @override
  String calNightTo(Object time) {
    return 'Đến $time';
  }

  @override
  String get navOverview => 'Tổng quan';

  @override
  String get navTimeline => 'Dòng thời gian';

  @override
  String get navCalendar => 'Lịch';

  @override
  String get navHabits => 'Thói quen';

  @override
  String get navFocus => 'Tập trung';

  @override
  String get fsToday => 'Hôm nay';

  @override
  String get fsLast7 => '7 ngày qua';

  @override
  String get fsAllTime => 'Toàn bộ';

  @override
  String fsSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count phiên',
      zero: 'Chưa có phiên nào',
    );
    return '$_temp0';
  }

  @override
  String get fsLast14 => '14 ngày qua';

  @override
  String get fsByTask => 'Theo công việc';

  @override
  String get fsNoTask => 'Tập trung không gắn công việc';

  @override
  String get fsGoneTask => 'Một công việc đã xóa';

  @override
  String fsLastDay(String date) {
    return 'Gần nhất: $date';
  }

  @override
  String get fsEmpty =>
      'Chưa có phiên tập trung nào được tính. Hãy bắt đầu bằng nút hẹn giờ và lưu lại khi kết thúc.';

  @override
  String get fsStart => 'Bắt đầu tập trung';

  @override
  String fsHoursMinutes(int hours, int minutes) {
    return '$hours giờ $minutes phút';
  }

  @override
  String fsMinutes(int minutes) {
    return '$minutes phút';
  }

  @override
  String get fsLessThanMinute => 'Chưa đến một phút';

  @override
  String fsDayBar(String day, String time) {
    return '$day: $time';
  }

  @override
  String get fsTaskSection => 'Tập trung cho công việc này';

  @override
  String get fsTaskNone =>
      'Chưa có phiên tập trung nào được tính cho công việc này.';

  @override
  String fsTaskSummary(String time, String sessions) {
    return '$time · $sessions';
  }

  @override
  String fsTaskAverage(String time) {
    return 'Trung bình $time mỗi phiên';
  }

  @override
  String get fsRecent => 'Các phiên gần đây';

  @override
  String continueWithProvider(String provider) {
    return 'Tiếp tục với $provider';
  }

  @override
  String get createAccount => 'Tạo tài khoản';

  @override
  String get createAccountButton => 'Tạo tài khoản';

  @override
  String get forgotPassword => 'Quên mật khẩu?';

  @override
  String get yourName => 'Tên của bạn';

  @override
  String get confirmPassword => 'Nhập lại mật khẩu';

  @override
  String get newPassword => 'Mật khẩu mới';

  @override
  String passwordHint(int count) {
    return 'Ít nhất $count ký tự';
  }

  @override
  String passwordTooShort(int count) {
    return 'Hãy dùng ít nhất $count ký tự.';
  }

  @override
  String get passwordsDiffer => 'Hai mật khẩu không giống nhau.';

  @override
  String get enterValidEmail => 'Hãy nhập một địa chỉ email hợp lệ.';

  @override
  String get emailCodeTitle => 'Nhập mã';

  @override
  String codeSentConfirm(String email) {
    return 'Chúng tôi đã gửi mã 6 số tới $email để xác nhận tài khoản mới. Nếu email này đã có tài khoản thì sẽ không có mã: hãy đăng nhập, hoặc đặt lại mật khẩu.';
  }

  @override
  String codeSentReset(String email) {
    return 'Nếu $email có tài khoản, một mã 6 số để chọn mật khẩu mới đang được gửi tới.';
  }

  @override
  String get checkSpam =>
      'Chưa thấy? Hãy xem thư mục thư rác, hoặc gửi mã mới.';

  @override
  String get emailCode => 'Mã 6 số';

  @override
  String get enterSixDigits => 'Hãy nhập 6 chữ số trong email.';

  @override
  String get sendNewCode => 'Gửi mã mới';

  @override
  String get newCodeSent => 'Mã mới đang được gửi tới.';

  @override
  String get confirmAndSignIn => 'Xác nhận và đăng nhập';

  @override
  String get resetPasswordTitle => 'Đặt lại mật khẩu';

  @override
  String get resetPasswordIntro =>
      'Nhập email của tài khoản. Chúng tôi sẽ gửi mã để bạn chọn mật khẩu mới.';

  @override
  String get sendCode => 'Gửi mã';

  @override
  String get savePasswordAndSignIn => 'Lưu và đăng nhập';

  @override
  String get passwordChanged => 'Đã đổi mật khẩu. Bạn đã đăng nhập.';

  @override
  String get accountCreated => 'Đã tạo tài khoản. Bạn đã đăng nhập.';

  @override
  String get authWrongCode => 'Mã sai hoặc đã hết hạn. Hãy gửi mã mới.';

  @override
  String get authTooMany => 'Quá nhiều lần thử. Hãy thử lại sau vài phút.';

  @override
  String get authWeakPassword =>
      'Mật khẩu này quá yếu. Hãy dùng mật khẩu dài hơn, có cả chữ và số.';

  @override
  String get authAccountExists =>
      'Email này đã có tài khoản. Hãy đăng nhập, hoặc đặt lại mật khẩu.';

  @override
  String get authInvalidEmail => 'Không dùng được địa chỉ email này.';

  @override
  String get apCompleteButton => 'Ô hoàn thành trên các mục';

  @override
  String get apCompleteButtonHint =>
      'Trên Tổng quan, Dòng thời gian và Lịch. Tắt: đánh dấu hoàn thành trong menu tuỳ chọn của mục.';

  @override
  String get itMarkCompleted => 'Đánh dấu đã hoàn thành';

  @override
  String get itMarkNotCompleted => 'Đánh dấu chưa hoàn thành';

  @override
  String tpColourFromRoot(String title) {
    return 'Theo $title';
  }

  @override
  String get placeSection => 'Địa điểm';

  @override
  String get placeNameHint => 'Ví dụ: Toà nhà A';

  @override
  String get placeDetail => 'Thông tin bổ sung';

  @override
  String get placeDetailHint => 'Ví dụ: cổng B, tầng 10, phòng 1016';

  @override
  String get placePoint => 'Vị trí trên bản đồ';

  @override
  String get placePointHint => 'Dán link bản đồ, hoặc gõ 21.0285, 105.8542';

  @override
  String placeFound(String point) {
    return 'Trên bản đồ tại $point';
  }

  @override
  String get placeNotFound =>
      'Không thấy vị trí nào trong nội dung này. Hãy dán link bản đồ hoặc hai con số.';

  @override
  String get placeReadShortLink => 'Đọc link rút gọn này';

  @override
  String get placeShortLinkFailed =>
      'Không đọc được link rút gọn này. Hãy mở nó trong trình duyệt và sao chép địa chỉ đầy đủ.';

  @override
  String get placeAdd => 'Thêm địa điểm';

  @override
  String get placeEdit => 'Sửa địa điểm';

  @override
  String get placeRemove => 'Xoá';

  @override
  String get placeOpenMap => 'Mở bản đồ';

  @override
  String get linksSection => 'Liên kết';

  @override
  String get linkAdd => 'Thêm liên kết';

  @override
  String get linkEdit => 'Sửa liên kết';

  @override
  String get linkRemove => 'Xoá liên kết';

  @override
  String get linkUrl => 'Địa chỉ web';

  @override
  String get linkTitle => 'Tiêu đề (không bắt buộc)';

  @override
  String get linkInvalid =>
      'Hãy nhập một địa chỉ web, ví dụ https://example.com.';

  @override
  String get linkOpenFailed => 'Không mở được.';

  @override
  String get docLinkOne => 'Gắn tài liệu';

  @override
  String docUnlinkFrom(String title) {
    return 'Bỏ gắn $title';
  }

  @override
  String get clSection => 'Danh sách kiểm';

  @override
  String clForDate(String date) {
    return 'Danh sách kiểm cho $date';
  }

  @override
  String get clForThisTime => 'Danh sách kiểm cho lần này';

  @override
  String get clAddHint => 'Thêm một mục';

  @override
  String get clAdd => 'Thêm';

  @override
  String get clEdit => 'Sửa mục';

  @override
  String clRemove(String text) {
    return 'Xóa $text';
  }

  @override
  String clTick(String text) {
    return 'Đánh dấu $text';
  }

  @override
  String clUntick(String text) {
    return 'Bỏ đánh dấu $text';
  }

  @override
  String clProgress(int done, int total) {
    return '$done/$total';
  }

  @override
  String get clPerTimeHint =>
      'Đánh dấu riêng cho từng lần: mở một lần trên Dòng thời gian hoặc Lịch. Thay đổi ở đây áp dụng cho mọi lần.';

  @override
  String get clOwnNote => 'Lần này có danh sách riêng.';

  @override
  String get clFollowNote =>
      'Danh sách của công việc, đánh dấu cho lần này. Thay đổi ở đây chỉ cho lần này.';

  @override
  String get clEmptyOwn => 'Lần này danh sách trống.';

  @override
  String get clCopyEarlier => 'Chép danh sách của một lần trước…';

  @override
  String get clEarlierTitle => 'Chép danh sách nào?';

  @override
  String get clNoEarlier => 'Chưa có lần nào khác có danh sách riêng.';

  @override
  String get clAnotherTime => 'Một lần khác';

  @override
  String clItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mục',
    );
    return '$_temp0';
  }

  @override
  String get clMenu => 'Thao tác danh sách kiểm';

  @override
  String clTooMany(int max) {
    return 'Danh sách kiểm có tối đa $max mục.';
  }

  @override
  String get filesSection => 'Tệp';

  @override
  String get filesAdd => 'Thêm tệp hoặc ảnh';

  @override
  String get filesRemove => 'Gỡ tệp';

  @override
  String filesAlready(String name) {
    return '$name đã có ở đây.';
  }

  @override
  String filesElsewhere(String size) {
    return '$size · trên thiết bị khác';
  }

  @override
  String get filesElsewhereShort => 'Trên thiết bị khác';

  @override
  String get filesUnreadableShort => 'Không đọc được';

  @override
  String get filesOnThisDevice =>
      'Tệp nằm trên thiết bị đã thêm nó; các thiết bị khác chỉ thấy tên.';

  @override
  String get tvScope => 'Thay đổi áp dụng cho';

  @override
  String get tvEveryTime => 'Mọi lần';

  @override
  String get tvThisRepeat => 'Lần lặp này';

  @override
  String tvOnlyDate(String date) {
    return 'Chỉ $date';
  }

  @override
  String get tvOnlyThisTime => 'Chỉ lần này';

  @override
  String get tvFromTask => 'Theo công việc';

  @override
  String get tvFromRepeat => 'Theo mọi lần của lần lặp này';

  @override
  String get tvSetHere => 'Đã đổi ở đây';

  @override
  String get tvClear => 'Bỏ thay đổi này';

  @override
  String get tvChooseSubtasks => 'Chọn công việc con…';

  @override
  String get tvSubtasksTitle => 'Công việc con của những lần này';

  @override
  String get tvAllSubtasks => 'Mọi công việc con';

  @override
  String tvSomeSubtasks(int shown, int total) {
    return '$shown/$total công việc con';
  }

  @override
  String get clRepeatOwnNote =>
      'Mọi lần của lần lặp này bắt đầu từ danh sách này.';

  @override
  String get clRepeatFollowNote =>
      'Danh sách của công việc. Thay đổi ở đây áp dụng cho mọi lần của lần lặp này.';

  @override
  String get clFollowRepeatNote =>
      'Danh sách của lần lặp này, đánh dấu cho lần này. Thay đổi ở đây chỉ cho lần này.';

  @override
  String get lockTitle => 'Khóa công việc con';

  @override
  String get lockHint =>
      'Chúng giữ nguyên chỗ trong Tổng quan: không kéo thả, không di chuyển.';

  @override
  String get lockLock => 'Khóa công việc con';

  @override
  String get lockUnlock => 'Mở khóa công việc con';

  @override
  String subtreeCount(int done, int total) {
    return '$done/$total công việc con';
  }

  @override
  String subtreeRemove(String title) {
    return 'Bỏ $title khỏi lần này';
  }

  @override
  String get timePageTitle => 'Lần này';

  @override
  String get timeOpenDetails => 'Chi tiết lần này';

  @override
  String get timeOpenWholeTask => 'Xem toàn bộ công việc';

  @override
  String get timeOpenWholeEvent => 'Xem toàn bộ sự kiện';

  @override
  String get timeRenameThis => 'Đổi tên lần này';

  @override
  String get timeChangePlaceThis => 'Đổi địa điểm lần này';

  @override
  String get timeUndoThis => 'Bỏ các thay đổi của lần này';

  @override
  String timeRenamedFrom(String title) {
    return 'Chỉ cho lần này; sự kiện tên là $title';
  }

  @override
  String get timeOnce => 'Một lần';

  @override
  String get timeRepeats => 'Lặp lại';

  @override
  String get timeExtra => 'Lần thêm';

  @override
  String get timeMoved => 'Đã dời';

  @override
  String get timeCancelled => 'Đã hủy';

  @override
  String get evNotesFromEvent => 'Theo sự kiện';

  @override
  String get apWorkspace => 'Không gian làm việc trên màn hình rộng';

  @override
  String get apWorkspaceHint =>
      'Thanh bên và các tab: màn hình, công việc, lần, sự kiện và tài liệu mở thành tab. Tắt: mỗi lúc một màn hình.';

  @override
  String get wsOpenToSide => 'Mở sang bên cạnh';

  @override
  String get wsMoveLeft => 'Chuyển sang khung bên trái';

  @override
  String get wsMoveRight => 'Chuyển sang khung bên phải';

  @override
  String get wsCloseOthers => 'Đóng các tab khác';

  @override
  String get wsQuickOpenHint =>
      'Đến một tab, màn hình, công việc, sự kiện, tài liệu hoặc mục tiêu';

  @override
  String get wsQuickOpenNothing => 'Không có gì khớp';

  @override
  String get wsEventGone => 'Sự kiện này không còn nữa.';

  @override
  String get stResults => 'Công việc đo lường';

  @override
  String get stSyncAssistant => 'Đồng bộ và trợ lý';

  @override
  String get apCardStyle => 'Thẻ';

  @override
  String get apCardStyleHint =>
      'Cách công việc, sự kiện và danh sách hiện màu của chúng ở Tổng quan và Dòng thời gian.';

  @override
  String get apCardSideBar => 'Dải màu bên cạnh';

  @override
  String get apCardFilled => 'Nền màu';

  @override
  String get calColours => 'Màu';

  @override
  String get calColoursHint =>
      'Thứ 7 và chủ nhật trong lịch và trên Dòng thời gian, và tiêu đề ngày của Dòng thời gian.';

  @override
  String get calSaturday => 'Thứ 7';

  @override
  String get calSunday => 'Chủ nhật';

  @override
  String get calDayHeaders => 'Tiêu đề ngày trên Dòng thời gian';

  @override
  String get calDayHeadersHint =>
      'Theo giao diện. Hôm nay, thứ 7 và chủ nhật giữ màu riêng.';

  @override
  String get calColourNone => 'Không (theo giao diện)';

  @override
  String get cpHex => 'Mã hex';

  @override
  String get cpSample => 'T7 12 · CN 13';

  @override
  String get cpNone => 'Không màu';

  @override
  String get cpUse => 'Dùng';

  @override
  String get cpShade => 'Sắc độ: độ bão hòa và độ sáng';

  @override
  String get cpHue => 'Màu sắc';

  @override
  String get docNewMindmap => 'Sơ đồ tư duy mới';

  @override
  String get docNewFlowchart => 'Lưu đồ mới';

  @override
  String get docNewSketch => 'Bản vẽ mới';

  @override
  String get docNewFlashcards => 'Thẻ ghi nhớ mới';

  @override
  String docComingSoon(String what) {
    return '$what: đang được phát triển, sẽ có trong phiên bản sau.';
  }

  @override
  String get tlShowGrid => 'Xem dạng lưới thời gian';

  @override
  String get tlShowList => 'Xem dạng danh sách';

  @override
  String get tlSkipEmptyDays => 'Bỏ qua ngày trống';

  @override
  String get tlShowEveryDay => 'Hiện mọi ngày';

  @override
  String get stLinkPreview => 'Tài liệu được liên kết';

  @override
  String get stLinkPreviewHint =>
      'Chạm vào liên kết sẽ hiện phần đầu tài liệu; rồi mở nó hoặc đọc tiếp';

  @override
  String get stLinkPreviewSheet => 'Ở dưới cùng';

  @override
  String get stLinkPreviewPopup => 'Trong cửa sổ nổi';

  @override
  String get docToolToggle => 'Thu gọn được (toggle)';

  @override
  String get docToggleOpen => 'Hiện nội dung bên trong';

  @override
  String get docToggleClose => 'Ẩn nội dung bên trong';

  @override
  String docFoldedLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'thêm $count dòng',
    );
    return '$_temp0';
  }

  @override
  String get addKindTask => 'Công việc';

  @override
  String get addKindEvent => 'Sự kiện';

  @override
  String get addNewSubtask => 'Công việc con mới';

  @override
  String get addWhen => 'Thời gian';

  @override
  String get addStart => 'Bắt đầu';

  @override
  String get addEnd => 'Kết thúc';

  @override
  String get addDue => 'Hạn chót';

  @override
  String get addRepeat => 'Lặp lại';

  @override
  String get addFullPage => 'Mở trang đầy đủ';

  @override
  String get addTitleNeeded => 'Hãy nhập tên.';

  @override
  String get addStartNeeded => 'Hãy chọn lúc bắt đầu.';

  @override
  String addSavedNotAll(String why) {
    return 'Đã thêm, nhưng chưa lưu được hết: $why';
  }

  @override
  String spanLabel(int n, String when) {
    return '$n. $when';
  }

  @override
  String get whenOnGrid => 'Chọn trên lưới thời gian';

  @override
  String get whenOnFields => 'Chọn bằng các ô';

  @override
  String get gridSpansHint =>
      'Chạm vào một khoảng trống để thêm. Khoảng đầu là thời gian chính; các khoảng sau là các lần khác.';

  @override
  String get gridZoneFirst =>
      'Lưới dùng giờ của máy này: hãy đặt múi giờ về múi giờ của máy trước.';

  @override
  String spanRemove(String when) {
    return 'Bỏ $when';
  }

  @override
  String get itemTimes => 'Các khoảng thời gian';

  @override
  String get itemTimesGrid => 'Lưới';

  @override
  String get itemTimesList => 'Danh sách';

  @override
  String get itemTimesNone => 'Chưa có thời gian nào được lên kế hoạch.';

  @override
  String get calPinDocument => 'Ghim tài liệu vào đây';

  @override
  String get calPickDocument => 'Ghim tài liệu nào?';

  @override
  String get calNoDocuments => 'Chưa có tài liệu nào.';

  @override
  String pinToRead(String time) {
    return 'Để đọc, $time';
  }

  @override
  String get pinRemove => 'Bỏ ghim';

  @override
  String get pinOpen => 'Mở tài liệu';

  @override
  String get navArrange => 'Sắp xếp menu';

  @override
  String get navArrangeSetting => 'Thứ tự và các mục hiển thị, trên máy này';

  @override
  String get navArrangeTitle => 'Sắp xếp menu';

  @override
  String get navArrangeHint =>
      'Kéo tay nắm để đổi thứ tự; bỏ chọn để ẩn. Chỉ trên máy này.';

  @override
  String navArrangeDrag(String name) {
    return 'Kéo $name';
  }

  @override
  String get navArrangeAlways => 'Luôn hiển thị';

  @override
  String get navArrangeReset => 'Như ban đầu';

  @override
  String get navArrangeDone => 'Xong';

  @override
  String get docNewFolder => 'Thư mục mới';

  @override
  String get docRenameFolder => 'Đổi tên thư mục';

  @override
  String get docNotInFolder => 'Không thuộc thư mục';

  @override
  String get docMoveToFolder => 'Chuyển vào thư mục…';

  @override
  String get docPickFolder => 'Chuyển vào thư mục nào?';

  @override
  String get docNoFolder => 'Không thư mục';

  @override
  String docFolderTrashed(String title) {
    return 'Đã chuyển \"$title\" cùng các tài liệu của nó vào thùng rác.';
  }

  @override
  String docFolderCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tài liệu',
      zero: 'Trống',
    );
    return '$_temp0';
  }

  @override
  String get docFolderEmpty => 'Thư mục này chưa có tài liệu nào.';

  @override
  String get mmUndo => 'Hoàn tác';

  @override
  String get mmRedo => 'Làm lại';

  @override
  String get mmAddChild => 'Thêm nhánh con';

  @override
  String get mmAddSibling => 'Thêm nhánh cùng cấp';

  @override
  String get mmEdit => 'Sửa chữ';

  @override
  String get mmDelete => 'Xoá';

  @override
  String get mmDeleteNodeOnly => 'Xoá nút, giữ nhánh con';

  @override
  String get mmDuplicate => 'Nhân bản nhánh';

  @override
  String get mmPromote => 'Lên một cấp';

  @override
  String get mmDemote => 'Xuống một cấp';

  @override
  String get mmMoveUp => 'Lên trên';

  @override
  String get mmMoveDown => 'Xuống dưới';

  @override
  String get mmCollapse => 'Thu gọn';

  @override
  String get mmExpand => 'Mở rộng';

  @override
  String get mmExpandAll => 'Mở rộng tất cả';

  @override
  String get mmCollapseAll => 'Thu gọn tất cả';

  @override
  String get mmFocusBranch => 'Chỉ xem nhánh này';

  @override
  String get mmShowWholeMap => 'Xem cả bản đồ';

  @override
  String get mmFitToScreen => 'Vừa màn hình';

  @override
  String get mmCenterRoot => 'Đưa gốc vào giữa';

  @override
  String get mmCenterSelected => 'Đưa nút đã chọn vào giữa';

  @override
  String get mmZoomIn => 'Phóng to';

  @override
  String get mmZoomOut => 'Thu nhỏ';

  @override
  String get mmLink => 'Nối với nút khác';

  @override
  String get mmLinkHint => 'Chạm vào nút muốn nối tới';

  @override
  String get mmCancel => 'Huỷ';

  @override
  String get mmDone => 'Xong';

  @override
  String get mmSearch => 'Tìm';

  @override
  String get mmSearchHint => 'Tìm trong chữ và ghi chú';

  @override
  String get mmNoResults => 'Không tìm thấy';

  @override
  String get mmLayout => 'Bố cục';

  @override
  String get mmTheme => 'Giao diện';

  @override
  String get mmExportTitle => 'Xuất';

  @override
  String get mmImportTitle => 'Nhập';

  @override
  String get mmProperties => 'Thuộc tính';

  @override
  String get mmOutline => 'Dàn ý';

  @override
  String get mmText => 'Chữ';

  @override
  String get mmNotes => 'Ghi chú';

  @override
  String get mmTags => 'Thẻ';

  @override
  String get mmAddTag => 'Thêm thẻ';

  @override
  String get mmReferences => 'Liên kết tới mục';

  @override
  String get mmAddReference => 'Liên kết một mục';

  @override
  String get mmRelationships => 'Liên kết giữa các nút';

  @override
  String get mmRelationshipLabel => 'Nhãn';

  @override
  String get mmRemoveRelationship => 'Bỏ liên kết';

  @override
  String get mmReverseRelationship => 'Đảo chiều';

  @override
  String get mmBackground => 'Màu nền';

  @override
  String get mmTextColor => 'Màu chữ';

  @override
  String get mmShape => 'Hình dạng';

  @override
  String get mmBorder => 'Viền';

  @override
  String get mmIcon => 'Biểu tượng';

  @override
  String get mmBold => 'Đậm';

  @override
  String get mmItalic => 'Nghiêng';

  @override
  String get mmAlignment => 'Căn lề';

  @override
  String get mmClear => 'Xoá định dạng';

  @override
  String get mmNoSelection => 'Chọn một nút để xem thuộc tính';

  @override
  String get mmMore => 'Thêm';

  @override
  String get mmHiddenNodes => 'đang ẩn';

  @override
  String get mmMissingReference => 'Không có sẵn';

  @override
  String get mmMinimap => 'Bản đồ thu nhỏ';

  @override
  String get mmLayoutLeftToRight => 'Trái sang phải';

  @override
  String get mmLayoutRightToLeft => 'Phải sang trái';

  @override
  String get mmLayoutTopToBottom => 'Trên xuống dưới';

  @override
  String get mmLayoutBalanced => 'Hai bên';

  @override
  String get mmLayoutRadial => 'Toả tròn';

  @override
  String get mmShapeRounded => 'Bo góc';

  @override
  String get mmShapeRectangle => 'Chữ nhật';

  @override
  String get mmShapeEllipse => 'Elip';

  @override
  String get mmShapePill => 'Viên thuốc';

  @override
  String get mmShapeUnderline => 'Gạch chân';

  @override
  String get mmShapeNone => 'Không có hình';

  @override
  String get mmBorderSolid => 'Liền';

  @override
  String get mmBorderDashed => 'Gạch';

  @override
  String get mmBorderDotted => 'Chấm';

  @override
  String get mmBorderNone => 'Không';

  @override
  String get mmAlignStart => 'Đầu';

  @override
  String get mmAlignCenter => 'Giữa';

  @override
  String get mmAlignEnd => 'Cuối';

  @override
  String get mmExportPng => 'Xuất thành ảnh (PNG)';

  @override
  String get mmExportPdf => 'Xuất thành PDF';

  @override
  String get mmExportSvg => 'Xuất thành SVG';

  @override
  String get mmExportOpml => 'Xuất thành dàn ý (OPML)';

  @override
  String get mmExportMarkdown => 'Xuất thành Markdown';

  @override
  String get mmExportFailed => 'Không xuất được sơ đồ tư duy.';

  @override
  String get fcCanvasLabel => 'Khung vẽ lưu đồ';

  @override
  String get fcUndo => 'Hoàn tác';

  @override
  String get fcRedo => 'Làm lại';

  @override
  String get fcDelete => 'Xóa';

  @override
  String get fcDuplicate => 'Nhân bản';

  @override
  String get fcCopy => 'Sao chép';

  @override
  String get fcCut => 'Cắt';

  @override
  String get fcPaste => 'Dán';

  @override
  String get fcSelectAll => 'Chọn tất cả';

  @override
  String get fcGroup => 'Nhóm lại';

  @override
  String get fcUngroup => 'Bỏ nhóm';

  @override
  String get fcEditText => 'Sửa chữ';

  @override
  String get fcZoomIn => 'Phóng to';

  @override
  String get fcZoomOut => 'Thu nhỏ';

  @override
  String get fcFitToScreen => 'Vừa màn hình';

  @override
  String get fcActualSize => 'Kích thước thật';

  @override
  String get fcCenterOnSelection => 'Đưa phần chọn vào giữa';

  @override
  String get fcSnapToGrid => 'Bám theo lưới';

  @override
  String get fcShowGrid => 'Hiện lưới';

  @override
  String get fcPanTool => 'Công cụ kéo khung nhìn';

  @override
  String get fcSelectTool => 'Công cụ chọn';

  @override
  String get fcAddStep => 'Thêm bước tại đây';

  @override
  String get fcPalette => 'Hình';

  @override
  String get fcProperties => 'Thuộc tính';

  @override
  String get fcText => 'Chữ';

  @override
  String get fcNote => 'Ghi chú';

  @override
  String get fcType => 'Loại';

  @override
  String get fcShape => 'Hình dạng';

  @override
  String get fcFillColor => 'Màu nền';

  @override
  String get fcLabel => 'Nhãn';

  @override
  String get fcCondition => 'Điều kiện';

  @override
  String get fcRoute => 'Đường nối';

  @override
  String get fcDirection => 'Mũi tên';

  @override
  String get fcLineStyle => 'Kiểu đường';

  @override
  String get fcTitle => 'Tiêu đề';

  @override
  String get fcNothingSelected => 'Chưa chọn gì';

  @override
  String get fcManySelected => 'Đã chọn nhiều mục';

  @override
  String get fcDefaultColor => 'Mặc định';

  @override
  String get fcTextColor => 'Màu chữ';

  @override
  String get fcLineColor => 'Màu đường';

  @override
  String get fcBold => 'Đậm';

  @override
  String get fcItalic => 'Nghiêng';

  @override
  String get fcFontSize => 'Cỡ chữ';

  @override
  String get fcTags => 'Thẻ (cách nhau bằng dấu phẩy)';

  @override
  String get fcIcon => 'Biểu tượng';

  @override
  String get fcLineWidth => 'Độ dày đường';

  @override
  String get fcResetRoute => 'Đặt lại đường đi';

  @override
  String get fcWaypoints => 'Điểm uốn';

  @override
  String get fcLanes => 'Làn bơi';

  @override
  String get fcAddLane => 'Thêm làn';

  @override
  String get fcLaneSize => 'Độ rộng làn';

  @override
  String get fcMoveEarlier => 'Chuyển lên';

  @override
  String get fcMoveLater => 'Chuyển xuống';

  @override
  String get fcDeleteLane => 'Xóa làn';

  @override
  String get fcLaneOrientation => 'Hướng làn';

  @override
  String get fcLaneRows => 'Hàng';

  @override
  String get fcLaneColumns => 'Cột';

  @override
  String get fcProfile => 'Mức kiểm tra';

  @override
  String get fcProfileBasic => 'Cơ bản';

  @override
  String get fcProfileProcess => 'Quy trình';

  @override
  String get fcProfileStrict => 'Nghiêm ngặt';

  @override
  String get fcOpenSubprocess => 'Mở quy trình con';

  @override
  String get fcCreateSubprocess => 'Tạo quy trình con';

  @override
  String get fcAutoLayout => 'Tự sắp xếp';

  @override
  String get fcLayoutTb => 'Từ trên xuống';

  @override
  String get fcLayoutBt => 'Từ dưới lên';

  @override
  String get fcLayoutLr => 'Từ trái sang phải';

  @override
  String get fcLayoutRl => 'Từ phải sang trái';

  @override
  String get fcApply => 'Áp dụng';

  @override
  String get fcCancel => 'Hủy';

  @override
  String get fcSearch => 'Tìm kiếm';

  @override
  String get fcAllTypes => 'Mọi loại';

  @override
  String get fcNoMatches => 'Không tìm thấy';

  @override
  String get fcPrevious => 'Trước';

  @override
  String get fcNext => 'Tiếp';

  @override
  String get fcSelectUpstream => 'Chọn đường đi vào';

  @override
  String get fcSelectDownstream => 'Chọn đường đi ra';

  @override
  String get fcSelectConnected => 'Chọn các bước nối với nó';

  @override
  String get fcEditLabel => 'Sửa nhãn';

  @override
  String get fcDiagnostics => 'Kiểm tra lưu đồ';

  @override
  String get fcNoProblems => 'Không có vấn đề nào.';

  @override
  String get fcMiniMap => 'Bản đồ tổng quan';

  @override
  String get fcTypeStart => 'Bắt đầu';

  @override
  String get fcTypeEnd => 'Kết thúc';

  @override
  String get fcTypeProcess => 'Xử lý';

  @override
  String get fcTypeDecision => 'Quyết định';

  @override
  String get fcTypeInput => 'Đầu vào';

  @override
  String get fcTypeOutput => 'Đầu ra';

  @override
  String get fcTypeDocument => 'Tài liệu';

  @override
  String get fcTypeDatabase => 'Cơ sở dữ liệu';

  @override
  String get fcTypeSubprocess => 'Quy trình con';

  @override
  String get fcTypeConnector => 'Điểm nối';

  @override
  String get fcTypeManualOperation => 'Thao tác thủ công';

  @override
  String get fcTypeAnnotation => 'Chú thích';

  @override
  String get fcExportPng => 'Xuất thành ảnh (PNG)';

  @override
  String get fcExportJson => 'Xuất thành tệp lưu đồ (JSON)';

  @override
  String get fcExportFailed => 'Không xuất được lưu đồ.';

  @override
  String get skToolPen => 'Bút';

  @override
  String get skToolEraser => 'Tẩy nét vẽ';

  @override
  String get skToolSelect => 'Chọn và biến đổi';

  @override
  String get skToolPan => 'Kéo khung nhìn';

  @override
  String get skToolShape => 'Hình';

  @override
  String get skToolText => 'Chữ';

  @override
  String get skToolSticky => 'Giấy ghi chú';

  @override
  String get skToolFrame => 'Khung';

  @override
  String get skToolConnector => 'Đường nối';

  @override
  String get skShapeRectangle => 'Hình chữ nhật';

  @override
  String get skShapeRoundedRectangle => 'Chữ nhật bo góc';

  @override
  String get skShapeEllipse => 'Hình elip';

  @override
  String get skShapeTriangle => 'Hình tam giác';

  @override
  String get skShapePolygon => 'Đa giác';

  @override
  String get skShapeLine => 'Đường thẳng';

  @override
  String get skShapeArrow => 'Mũi tên';

  @override
  String get skShapeFreeform => 'Tự do';

  @override
  String get skModeWhiteboard => 'Chế độ bảng trắng (chuyển sang Phác thảo)';

  @override
  String get skModeSketch => 'Chế độ phác thảo (chuyển sang Bảng trắng)';

  @override
  String skShapeTool(String kind) {
    return 'Hình: $kind';
  }

  @override
  String get skInsertImage => 'Chèn ảnh';

  @override
  String get skFrames => 'Khung';

  @override
  String get skFrameSelection => 'Đóng khung phần đã chọn';

  @override
  String get skAddToFrame => 'Thêm vào khung đã chọn';

  @override
  String get skRemoveFromFrame => 'Bỏ khỏi khung';

  @override
  String get skDeleteFrameWithContents => 'Xóa khung cùng nội dung';

  @override
  String get skFillNone => 'Không tô';

  @override
  String get skFillLight => 'Tô nhạt';

  @override
  String get skFillSolid => 'Tô đặc';

  @override
  String skFillTooltip(String fill) {
    return 'Tô hình: $fill';
  }

  @override
  String skPolygonSidesTooltip(int sides) {
    return 'Số cạnh đa giác: $sides';
  }

  @override
  String skPolygonSidesOption(int sides) {
    return '$sides cạnh';
  }

  @override
  String get skRoutingStraight => 'Thẳng';

  @override
  String get skRoutingOrthogonal => 'Vuông góc';

  @override
  String skRoutingTooltip(String name) {
    return 'Kiểu đi dây: $name';
  }

  @override
  String get skHeadNone => 'Không';

  @override
  String get skHeadArrow => 'Mũi tên';

  @override
  String get skHeadTriangle => 'Tam giác';

  @override
  String skHeadStartTooltip(String head) {
    return 'Đầu: $head';
  }

  @override
  String skHeadEndTooltip(String head) {
    return 'Cuối: $head';
  }

  @override
  String get skDashSolid => 'Liền';

  @override
  String get skDashDashed => 'Nét đứt';

  @override
  String get skDashDotted => 'Nét chấm';

  @override
  String skDashTooltip(String dash) {
    return 'Đường: $dash';
  }

  @override
  String get skRemoveWaypoints => 'Xóa điểm uốn';

  @override
  String skFontSizeTooltip(String size) {
    return 'Cỡ chữ: $size';
  }

  @override
  String get skBold => 'Đậm';

  @override
  String get skAlignStart => 'Đầu dòng';

  @override
  String get skAlignCenter => 'Giữa';

  @override
  String get skAlignEnd => 'Cuối dòng';

  @override
  String skAlignTooltip(String align) {
    return 'Căn lề: $align';
  }

  @override
  String get skStickyColor => 'Màu giấy ghi chú';

  @override
  String get skBrushPen => 'Bút';

  @override
  String get skBrushPencil => 'Bút chì';

  @override
  String get skBrushBasic => 'Cơ bản';

  @override
  String get skBrushHighlighter => 'Bút dạ quang';

  @override
  String skBrushTooltip(String type) {
    return 'Nét vẽ: $type';
  }

  @override
  String skColorSwatch(String hex) {
    return 'Màu #$hex';
  }

  @override
  String skColorSwatchSelected(String hex) {
    return 'Màu #$hex, đang chọn';
  }

  @override
  String skBrushWidth(String width) {
    return 'Độ dày $width';
  }

  @override
  String skBrushOpacity(int percent) {
    return 'Độ mờ đục $percent %';
  }

  @override
  String get skUndo => 'Hoàn tác';

  @override
  String get skRedo => 'Làm lại';

  @override
  String get skDeleteSelection => 'Xóa phần đã chọn';

  @override
  String get skDuplicate => 'Nhân bản';

  @override
  String get skArrange => 'Sắp xếp lớp';

  @override
  String get skZToFront => 'Đưa lên trên cùng';

  @override
  String get skZForward => 'Đưa lên một lớp';

  @override
  String get skZBackward => 'Đưa xuống một lớp';

  @override
  String get skZToBack => 'Đưa xuống dưới cùng';

  @override
  String get skAlignAndDistribute => 'Căn chỉnh và phân bố';

  @override
  String get skAlignLeft => 'Căn trái';

  @override
  String get skAlignCenterX => 'Căn giữa theo chiều ngang';

  @override
  String get skAlignRight => 'Căn phải';

  @override
  String get skAlignTop => 'Căn trên';

  @override
  String get skAlignMiddle => 'Căn giữa theo chiều dọc';

  @override
  String get skAlignBottom => 'Căn dưới';

  @override
  String get skDistributeH => 'Phân bố đều theo chiều ngang';

  @override
  String get skDistributeV => 'Phân bố đều theo chiều dọc';

  @override
  String get skFitToContent => 'Vừa nội dung';

  @override
  String get skZoom100 => 'Phóng về 100 %';

  @override
  String get skLayers => 'Lớp';

  @override
  String get skAddLayer => 'Thêm lớp';

  @override
  String skLayerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count đối tượng',
      zero: 'Chưa có đối tượng',
    );
    return '$_temp0';
  }

  @override
  String get skHideLayer => 'Ẩn';

  @override
  String get skShowLayer => 'Hiện';

  @override
  String get skLockLayer => 'Khóa';

  @override
  String get skUnlockLayer => 'Mở khóa';

  @override
  String get skUntitled => 'Bản phác thảo chưa đặt tên';

  @override
  String skLayerName(int number) {
    return 'Lớp $number';
  }

  @override
  String skFrameTitle(int number) {
    return 'Khung $number';
  }

  @override
  String get skLossyTitle => 'Một số ảnh không hiển thị được';

  @override
  String skLossyMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Thiếu $count ảnh',
    );
    return '$_temp0';
  }

  @override
  String skLossyDamaged(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ảnh bị hỏng',
    );
    return '$_temp0';
  }

  @override
  String skLossyBoth(String first, String second) {
    return '$first và $second';
  }

  @override
  String skLossyMessage(String parts) {
    return '$parts. Chúng được lưu nguyên như hiện có (tham chiếu và dữ liệu hỏng giữ nguyên), nên không mất gì, nhưng vẫn hiện khung giữ chỗ.';
  }

  @override
  String get skLossyConfirm => 'Vẫn lưu';

  @override
  String get skActiveLayerMissing => 'Lớp đang dùng không còn nữa.';

  @override
  String skLayerLocked(String layer) {
    return 'Lớp \"$layer\" đang bị khóa. Hãy mở khóa hoặc chọn lớp khác để vẽ.';
  }

  @override
  String skLayerHidden(String layer) {
    return 'Lớp \"$layer\" đang bị ẩn. Hãy hiện lớp này hoặc chọn lớp khác để vẽ.';
  }

  @override
  String get skSelectOneFrame =>
      'Hãy chọn một khung cùng các đối tượng cần thêm vào khung đó.';

  @override
  String get skElementLocked => 'Đối tượng này đang bị khóa.';

  @override
  String get skImageMissing =>
      'Thiếu một ảnh. Khung giữ chỗ được giữ lại; không có gì bị xóa.';

  @override
  String get skImageDamaged =>
      'Một ảnh bị hỏng. Khung giữ chỗ được giữ lại; không có gì bị xóa.';

  @override
  String skConnectorEnds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count đầu đường nối gắn vào đối tượng đã mất hoặc không nhận được đường nối; chúng được vẽ ở vị trí cuối cùng đã biết và được giữ lại.',
    );
    return '$_temp0';
  }

  @override
  String skConnectorValues(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count giá trị kiểu đường nối không được phiên bản này hỗ trợ; hiện giá trị mặc định và giữ nguyên bản gốc khi lưu.',
    );
    return '$_temp0';
  }

  @override
  String get skRejNotFound => 'Mục này không còn nữa.';

  @override
  String get skRejAlreadyExists => 'Đã có một mục với mã định danh này.';

  @override
  String get skRejInsideGroup =>
      'Đối tượng này nằm trong một nhóm. Hãy bỏ nhóm trước.';

  @override
  String get skRejNotTopLevel =>
      'Việc này chỉ áp dụng cho đối tượng không nằm trong nhóm.';

  @override
  String get skRejConnectorsTopLevel =>
      'Không thể đặt đường nối vào trong nhóm.';

  @override
  String get skRejCannotAttach =>
      'Đường nối chỉ gắn được vào hình, chữ, giấy ghi chú và ảnh.';

  @override
  String get skRejInvalidAnchor => 'Không thể dùng điểm này để gắn đường nối.';

  @override
  String get skRejNoGeometry =>
      'Đối tượng này không có đường viền để thao tác.';

  @override
  String get skRejNotALine =>
      'Việc này chỉ áp dụng cho đường thẳng và mũi tên.';

  @override
  String get skRejEndpointsCoincide => 'Hai đầu không thể nằm cùng một điểm.';

  @override
  String get skRejNotFinite => 'Vị trí này nằm ngoài khung vẽ.';

  @override
  String get skRejWouldFlip => 'Không thể thu nhỏ hình nhỏ hơn không.';

  @override
  String get skRejRotatedNonUniform =>
      'Đối tượng đã xoay chỉ có thể đổi cỡ theo tỉ lệ.';

  @override
  String get skRejFrameNotRotatable => 'Không thể xoay khung.';

  @override
  String get skRejNotAFrame => 'Hãy chọn một khung cho việc này.';

  @override
  String get skRejFrameInFrame => 'Không thể đặt khung vào trong khung khác.';

  @override
  String get skRejAlreadyInFrame => 'Đối tượng này đã ở trong khung.';

  @override
  String get skRejNotInFrame => 'Đối tượng này không nằm trong khung nào.';

  @override
  String get skRejFrameNeedsSize => 'Hãy kéo để đặt kích thước cho khung.';

  @override
  String get skRejNothingSelected => 'Hãy chọn một thứ trước.';

  @override
  String get skRejNoExtent => 'Phần đã chọn không có kích thước.';

  @override
  String get skRejGroupNeedsTwo => 'Hãy chọn ít nhất hai đối tượng để nhóm.';

  @override
  String get skRejDifferentLayers =>
      'Các đối tượng đã chọn nằm ở các lớp khác nhau.';

  @override
  String get skRejNotAGroup => 'Đây không phải là một nhóm.';

  @override
  String get skRejNothingToDuplicate => 'Không có gì để nhân bản.';

  @override
  String get skRejAlignNeedsTwo =>
      'Hãy chọn ít nhất hai đối tượng để căn chỉnh.';

  @override
  String get skRejDistributeNeedsThree =>
      'Hãy chọn ít nhất ba đối tượng để phân bố.';

  @override
  String get skRejLastLayer => 'Không thể xóa lớp cuối cùng.';

  @override
  String get skRejInvalid => 'Không thực hiện được thay đổi này.';

  @override
  String skImportTooLarge(String size, String limit) {
    return 'Ảnh nặng $size MB; giới hạn là $limit MB.';
  }

  @override
  String get skImportType => 'Tệp này không phải ảnh PNG, JPEG, WebP hay GIF.';

  @override
  String get skImportHeader => 'Không đọc được ảnh; tệp có thể đã hỏng.';

  @override
  String skImportPixels(String width, String height, String limit) {
    return 'Ảnh có kích thước $width x $height điểm ảnh; giới hạn là $limit điểm ảnh mỗi cạnh.';
  }

  @override
  String get skPlaceholderMissing => 'Thiếu ảnh';

  @override
  String get skPlaceholderDamaged => 'Ảnh bị hỏng';

  @override
  String get skPlaceholderUnreadable => 'Không đọc được ảnh';

  @override
  String skImageNotExported(String id) {
    return 'Không vẽ được một ảnh ($id); đã vẽ khung giữ chỗ thay thế.';
  }

  @override
  String get skCanvasLabel => 'Khung vẽ phác thảo';

  @override
  String get skTextEditorLabel => 'Chữ';

  @override
  String get skThisDeviceOnly => 'Chỉ trên thiết bị này';

  @override
  String get skNeedsUpdate =>
      'Bản phác thảo này được lưu bởi phiên bản LifeFlow mới hơn. Hãy cập nhật LifeFlow để mở; nó được giữ nguyên.';

  @override
  String get skFileMissing =>
      'Tệp của bản phác thảo này không có trên thiết bị này hoặc không đọc được.';

  @override
  String get skReasonAutosave => 'Tự động lưu';

  @override
  String get skNotSavedBanner => 'Chưa lưu: một số ảnh bị thiếu.';

  @override
  String get skExportPng => 'Xuất ra PNG';

  @override
  String get skExportSkch => 'Xuất ra tệp Sketch';

  @override
  String get skExportSizeTitle => 'Chọn kích thước';

  @override
  String skExportSize(String scale, int width, int height) {
    return '$scale× · $width × $height px';
  }

  @override
  String skExportTooBig(int limit, int side) {
    return 'Quá lớn: vượt $side px mỗi cạnh hoặc $limit MB điểm ảnh';
  }

  @override
  String get skExportEmpty => 'Không có gì để xuất: bản phác thảo đang trống.';

  @override
  String get skExportFailed => 'Không thể xuất được.';

  @override
  String get skExportBigTitle => 'Một tệp lớn';

  @override
  String skExportBigBody(int mb) {
    return 'Tệp này khoảng $mb MB. Nó được tạo trong bộ nhớ và có thể mất một lúc. Tiếp tục?';
  }

  @override
  String get skExportContinue => 'Xuất';

  @override
  String skExportFileTooBig(int limit, int mb) {
    return 'Quá lớn để xuất: khoảng $mb MB; tối đa $limit MB.';
  }

  @override
  String get dataPreparingExport => 'Đang chuẩn bị bản xuất…';

  @override
  String get dataReadingFile => 'Đang đọc tệp…';

  @override
  String get dataRestoring => 'Đang khôi phục…';

  @override
  String get dataExportBigTitle => 'Bản xuất lớn';

  @override
  String dataExportBigBody(int mb) {
    return 'Bản xuất này khoảng $mb MB. Nó được ghi trên thiết bị này trước, rồi sao chép tới nơi bạn chọn. Tiếp tục?';
  }

  @override
  String dataExportOverLimit(int limit, int mb) {
    return 'Bản xuất này khoảng $mb MB, vượt mức $limit MB mà việc khôi phục nhận. Bạn vẫn lưu được, nhưng phiên bản này không khôi phục được nó. Tiếp tục?';
  }

  @override
  String get syReviewSketch =>
      'Cả hai thiết bị đều sửa bản vẽ này. Bản mới hơn đang được hiển thị; bản kia được giữ trong Lịch sử của bản phác thảo dưới dạng bản xung đột.';

  @override
  String get syFilesNoRoomTitle => 'Máy chủ hết chỗ cho bản vẽ';

  @override
  String get syFilesNoRoomBody =>
      'Bộ nhớ của máy chủ đã đầy. Các bản phác thảo ở lại trên thiết bị này và chờ; mọi thứ khác vẫn đồng bộ. Bản phác thảo đã xóa hẳn sẽ rời máy chủ sau 30 ngày, hoặc một gói lớn hơn cho thêm chỗ.';

  @override
  String get syFilesUnreachableTitle => 'Bản vẽ đang chờ gửi';

  @override
  String get syFilesUnreachableBody =>
      'Không kết nối được tới kho tệp của máy chủ. Các bản phác thảo ở lại trên thiết bị này và được gửi ở lần đồng bộ sau; mọi thứ khác đã đồng bộ.';

  @override
  String get syFilesFailedTitle => 'Máy chủ không nhận bản vẽ';

  @override
  String get syFilesFailedBody =>
      'Có thể máy chủ chưa được thiết lập cho tệp. Các bản phác thảo ở lại trên thiết bị này và chờ; mọi thứ khác vẫn đồng bộ.';

  @override
  String syFilesRoom(String used) {
    return 'Bản vẽ trên máy chủ: $used';
  }

  @override
  String get syFilesRoomHint => 'Gói miễn phí chứa tổng cộng 1 GB tệp.';

  @override
  String get syFilesRoomNearlyFull =>
      'Sắp đầy: gói miễn phí chứa tổng cộng 1 GB tệp. Hãy xóa những bản phác thảo không còn cần để có thêm chỗ.';

  @override
  String get navGoals => 'Mục tiêu';

  @override
  String get navSettings => 'Cài đặt';

  @override
  String get navProfiles => 'Hồ sơ';

  @override
  String get habitsAdd => 'Thêm thói quen';

  @override
  String get habitsNew => 'Thói quen mới';

  @override
  String get habitsLoadError => 'Không thể tải các thói quen.';

  @override
  String get habitsLoading => 'Đang tải thói quen';

  @override
  String get habitsEmpty =>
      'Chưa có thói quen nào. Thêm bằng nút +, hoặc mở menu của một công việc và chọn \"Thói quen và chỉ tiêu…\".';

  @override
  String get habitsNoRepeat => 'Không lặp';

  @override
  String habitsAddMeasurement(Object title) {
    return 'Thêm số đo cho $title';
  }

  @override
  String get resultsTitle => 'Công việc có số đo do bạn tự đánh dấu';

  @override
  String get resultsHint =>
      'Kết quả được giữ cho mỗi giai đoạn. Các giai đoạn kết thúc sau khi thay đổi sẽ theo thay đổi đó; kết quả đã giữ vẫn nguyên.';

  @override
  String get resultsTarget => 'Đánh giá theo chỉ tiêu';

  @override
  String get resultsTargetHint => 'Đạt, không đạt hoặc chưa có dữ liệu.';

  @override
  String get resultsTick => 'Tính theo đánh dấu';

  @override
  String get resultsTickHint =>
      'Đã xong khi được đánh dấu, nếu không là bỏ lỡ.';

  @override
  String get resultsCouldNotLoad => 'Không thể tải cài đặt này.';

  @override
  String get calNewAllDayEvent => 'Sự kiện cả ngày mới';

  @override
  String get apDragHandles => 'Tay kéo';

  @override
  String get apDragHandlesHint =>
      'Trong Tổng quan. Nếu tắt, hãy nhấn giữ một dòng để di chuyển.';

  @override
  String get apAuto => 'Tự động';

  @override
  String get apAlways => 'Luôn bật';

  @override
  String get apNever => 'Không bao giờ';

  @override
  String get apFont => 'Phông chữ';

  @override
  String get apFontSystem => 'Hệ thống';

  @override
  String get apTextSize => 'Cỡ chữ';

  @override
  String apTextSizeValue(int percent) {
    return '$percent%';
  }

  @override
  String get apTextSizeHint => 'Cộng thêm vào cỡ chữ của thiết bị.';

  @override
  String get tpTitle => 'Công việc';

  @override
  String get tpGone => 'Công việc này không còn tồn tại.';

  @override
  String get tpFocus => 'Tập trung';

  @override
  String get tpTrash => 'Chuyển vào thùng rác';

  @override
  String get tpRename => 'Đổi tên';

  @override
  String tpUnder(Object title) {
    return 'Công việc con của $title';
  }

  @override
  String get tpList => 'Danh sách';

  @override
  String get tpColour => 'Màu';

  @override
  String get tpNotes => 'Ghi chú';

  @override
  String get tpNotesHint => 'Thêm ghi chú';

  @override
  String get tpSaveNotes => 'Lưu ghi chú';

  @override
  String get tpPlan => 'Kế hoạch';

  @override
  String get tpSchedule => 'Lịch trình và nhắc nhở';

  @override
  String get tpNotScheduled => 'Chưa lên lịch';

  @override
  String get tpNotTracked => 'Chưa theo dõi';

  @override
  String get tpSubtasks => 'Công việc con';

  @override
  String get sySync => 'Đồng bộ';

  @override
  String get sySyncOff => 'Tắt · dữ liệu chỉ lưu trên thiết bị này';

  @override
  String get syUpToDate => 'Đã đồng bộ';

  @override
  String syUpToDateAt(Object time) {
    return 'Đã đồng bộ $time';
  }

  @override
  String get syNotSyncedYet => 'Chưa đồng bộ';

  @override
  String get sySyncing => 'Đang đồng bộ…';

  @override
  String syWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count thay đổi chờ gửi',
      one: '1 thay đổi chờ gửi',
    );
    return '$_temp0';
  }

  @override
  String get syOffline => 'Không kết nối được máy chủ · sẽ thử lại';

  @override
  String get sySignedOut => 'Đã đăng xuất · đăng nhập để đồng bộ';

  @override
  String get syUpdateNeeded => 'Cập nhật LifeFlow để tiếp tục đồng bộ';

  @override
  String get syKeyChanged =>
      'Đã thiết lập lại trên thiết bị khác · hãy tắt rồi bật lại đồng bộ';

  @override
  String get syWorkspaceGone => 'Bản đồng bộ đã bị xóa';

  @override
  String get syNotYours => 'Tài khoản này không thể đồng bộ hồ sơ này';

  @override
  String get syFailed => 'Đồng bộ thất bại · sẽ thử lại';

  @override
  String syReviewsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count thay đổi cần xem lại',
      one: '1 thay đổi cần xem lại',
    );
    return '$_temp0';
  }

  @override
  String syStatusAndReviews(Object status, Object reviews) {
    return '$status · $reviews';
  }

  @override
  String get sySyncThisProfile => 'Đồng bộ hồ sơ này';

  @override
  String get sySyncThisProfileHint =>
      'Giữ hồ sơ này giống nhau trên các thiết bị của bạn đã đăng nhập tài khoản này. Mã hóa đầu cuối: máy chủ không thể đọc dữ liệu của bạn.';

  @override
  String get syNotAvailable => 'Bản LifeFlow này không hỗ trợ đồng bộ.';

  @override
  String get sySignInFirst => 'Hãy đăng nhập tài khoản để đồng bộ hồ sơ này.';

  @override
  String get syLockedProfile =>
      'Đã đăng xuất. Hãy đăng nhập lại để đồng bộ hồ sơ này.';

  @override
  String get syOpenProfiles => 'Mở Hồ sơ';

  @override
  String get sySyncNow => 'Đồng bộ ngay';

  @override
  String get syWhenToSync => 'Thời điểm đồng bộ';

  @override
  String get syAutomatic => 'Tự động';

  @override
  String get syAutomaticHint =>
      'Khi mở ứng dụng, vài giây sau mỗi thay đổi và cứ vài phút một lần khi ứng dụng đang mở';

  @override
  String get syOnlySyncNow => 'Chỉ khi tôi nhấn “Đồng bộ ngay”';

  @override
  String get syOnlySyncNowHint => 'Không gửi hay nhận gì cho đến khi bạn nhấn';

  @override
  String get syUndoJoin => 'Hoàn tác tham gia';

  @override
  String get syUndoJoinHint =>
      'Đưa thiết bị này về như trước khi tham gia. Những gì đã gửi vẫn còn trên các thiết bị khác của bạn.';

  @override
  String get syUndoJoinTitle => 'Hoàn tác tham gia?';

  @override
  String get syUndoJoinBody =>
      'Thiết bị này sẽ quay về dữ liệu trước khi tham gia và đồng bộ sẽ tắt. Những gì đã gửi vẫn còn trên các thiết bị khác của bạn.';

  @override
  String get syUndo => 'Hoàn tác';

  @override
  String get syUndone => 'Thiết bị này đã trở về như trước khi tham gia.';

  @override
  String get syTurnOffTitle => 'Tắt đồng bộ?';

  @override
  String get syTurnOffBody =>
      'Thiết bị này sẽ ngừng đồng bộ hồ sơ này. Dữ liệu vẫn còn ở đây và các thiết bị khác giữ bản sao của chúng.';

  @override
  String get syTurnOff => 'Tắt';

  @override
  String get syTurnedOff =>
      'Đồng bộ đã tắt. Dữ liệu vẫn còn trên thiết bị này.';

  @override
  String get syDeleteServer => 'Xóa dữ liệu của tôi khỏi máy chủ';

  @override
  String get syDeleteServerHint =>
      'Xóa bản đồng bộ. Dữ liệu trên thiết bị này vẫn còn.';

  @override
  String get syDeleteServerTitle => 'Xóa dữ liệu của bạn khỏi máy chủ?';

  @override
  String get syDeleteServerBody =>
      'Bản sao đã mã hóa trên máy chủ sẽ bị xóa và đồng bộ sẽ tắt. Thiết bị này vẫn giữ dữ liệu. Các thiết bị khác vẫn giữ dữ liệu của chúng nhưng không thể đồng bộ nữa.';

  @override
  String get syDelete => 'Xóa';

  @override
  String get syDeleted => 'Dữ liệu của bạn đã được xóa khỏi máy chủ.';

  @override
  String get syUpdateTitle => 'Cập nhật LifeFlow';

  @override
  String get syUpdateBody =>
      'Một thiết bị khác đang dùng LifeFlow mới hơn. Thiết bị này vẫn gửi các thay đổi của mình nhưng chưa nhận được thay đổi mới hơn cho đến khi bạn cập nhật.';

  @override
  String get syKeyChangedTitle => 'Đồng bộ đã được thiết lập lại';

  @override
  String get syKeyChangedBody =>
      'Một thiết bị khác đã thiết lập lại đồng bộ với khóa mới. Hãy tắt đồng bộ ở đây, rồi bật lại bằng khóa khôi phục hoặc cụm mật khẩu mới.';

  @override
  String get syWorkspaceGoneTitle => 'Bản đồng bộ đã bị xóa';

  @override
  String get syWorkspaceGoneBody =>
      'Bản đồng bộ của hồ sơ này đã bị xóa khỏi máy chủ. Hãy tắt đồng bộ ở đây. Bật lại sẽ tạo một bản đồng bộ mới.';

  @override
  String get syReviewsTitle => 'Thay đổi cần xem lại';

  @override
  String get syNoReviews => 'Không có gì cần xem lại.';

  @override
  String get syReviewChanged =>
      'Được thay đổi trên hai thiết bị. Thay đổi mới hơn đã được giữ.';

  @override
  String get syReviewDeleted =>
      'Bị xóa trên một thiết bị và được sửa trên thiết bị khác. Mục này nằm trong thùng rác cùng các chỉnh sửa: hãy khôi phục từ thùng rác để lấy lại.';

  @override
  String get syReviewUnreadable =>
      'Một thay đổi mà phiên bản LifeFlow này không đọc được.';

  @override
  String get syKeptValue => 'Đã giữ';

  @override
  String get syOtherValue => 'Thay đổi còn lại';

  @override
  String get syEmptyValue => '(trống)';

  @override
  String get syKeepThis => 'Giữ bản này';

  @override
  String get syTakeOther => 'Lấy bản còn lại';

  @override
  String get syDismiss => 'OK';

  @override
  String syRecordKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'task': 'Công việc',
        'event': 'Sự kiện',
        'taskList': 'Danh sách',
        'calendar': 'Lịch',
        'schedule': 'Lịch trình',
        'reminder': 'Nhắc nhở',
        'exception': 'Thay đổi cho một lần lặp',
        'goal': 'Mục tiêu',
        'milestone': 'Cột mốc',
        'goalLink': 'Liên kết mục tiêu',
        'focusSession': 'Phiên tập trung',
        'periodResult': 'Kết quả thói quen',
        'workspaceSettings': 'Cài đặt',
        'document': 'Tài liệu',
        'documentRevision': 'Phiên bản tài liệu',
        'documentLink': 'Liên kết tài liệu',
        'aiSession': 'Phiên Trợ lý',
        'aiMessage': 'Tin nhắn Trợ lý',
        'aiProposal': 'Đề xuất của Trợ lý',
        'sketch': 'Bản phác thảo',
        'other': 'Mục',
      },
    );
    return '$_temp0';
  }

  @override
  String syRecordOf(Object kind, Object title) {
    return '$kind: $title';
  }

  @override
  String get syTurnOnTitle => 'Bật đồng bộ';

  @override
  String get syChecking => 'Đang kiểm tra tài khoản…';

  @override
  String get syTryAgain => 'Thử lại';

  @override
  String get syProtectTitle => 'Bạn muốn bảo vệ dữ liệu bằng cách nào?';

  @override
  String get syProtectBody =>
      'Dữ liệu được mã hóa trên thiết bị này trước khi gửi đi. Để mở trên thiết bị khác, bạn cần một trong các cách sau. Nếu mất, bản đồng bộ sẽ không thể mở được, kể cả bởi chúng tôi.';

  @override
  String get syUseRecoveryKey => 'Khóa khôi phục (khuyên dùng)';

  @override
  String get syUseRecoveryKeyHint =>
      '24 từ, được tạo sẵn cho bạn. Hãy chép lại hoặc lưu lại.';

  @override
  String get syUsePassphrase => 'Cụm mật khẩu';

  @override
  String get syUsePassphraseHint =>
      'Một cụm từ dài do bạn chọn, tối thiểu 12 ký tự.';

  @override
  String get syYourRecoveryKey => 'Khóa khôi phục của bạn';

  @override
  String get syRecoveryKeyBody =>
      'Hãy chép 24 từ này theo đúng thứ tự, hoặc lưu vào tệp, và cất ở nơi an toàn. Bạn cần chúng để đồng bộ thiết bị khác.';

  @override
  String get syRecoveryKeyQr => 'Mã QR của khóa khôi phục';

  @override
  String get sySaveToFile => 'Lưu vào tệp';

  @override
  String get sySaved => 'Đã lưu.';

  @override
  String get syRecoveryKeyFileHeader =>
      'Khóa khôi phục LifeFlow. Hãy giữ an toàn; bất kỳ ai có khóa này và tài khoản của bạn đều có thể đọc dữ liệu đã đồng bộ.';

  @override
  String get syNext => 'Tiếp';

  @override
  String get syBack => 'Quay lại';

  @override
  String get syConfirmKeyTitle => 'Xác nhận khóa khôi phục';

  @override
  String syConfirmKeyBody(int first, int second) {
    return 'Nhập từ thứ $first và thứ $second của khóa khôi phục.';
  }

  @override
  String syWordN(int n) {
    return 'Từ $n';
  }

  @override
  String get syTurnOn => 'Bật đồng bộ';

  @override
  String get syChoosePassphrase => 'Chọn cụm mật khẩu';

  @override
  String get syPassphrase => 'Cụm mật khẩu';

  @override
  String get syRepeatPassphrase => 'Nhập lại cụm mật khẩu';

  @override
  String get syPassphraseHint =>
      'Tối thiểu 12 ký tự. Vài từ không liên quan đến nhau thì dễ nhớ nhưng khó đoán.';

  @override
  String get syPassphrasesDiffer => 'Hai cụm mật khẩu không giống nhau.';

  @override
  String get syJoinTitle => 'Tham gia dữ liệu đồng bộ';

  @override
  String get syJoinBody =>
      'Tài khoản này đã đồng bộ từ một thiết bị khác. Hãy mở khóa dữ liệu:';

  @override
  String get syRecoveryKey => 'Khóa khôi phục';

  @override
  String get syRecoveryKeyHint => '24 từ, cách nhau bằng dấu cách';

  @override
  String get syJoinWhat => 'Còn dữ liệu đang có trên thiết bị này?';

  @override
  String get syJoinMerge => 'Thêm vào dữ liệu đồng bộ (khuyên dùng)';

  @override
  String get syJoinMergeHint =>
      'Giữ cả hai: dữ liệu của thiết bị này và của tài khoản.';

  @override
  String get syJoinReplace => 'Chỉ dùng dữ liệu đồng bộ';

  @override
  String get syJoinReplaceHint =>
      'Dữ liệu của thiết bị này được lưu vào một tệp trước, rồi bị thay thế. Bạn có thể hoàn tác.';

  @override
  String get syJoin => 'Tham gia';

  @override
  String get syTurnedOn => 'Đồng bộ đã bật.';

  @override
  String get syJoined => 'Thiết bị này giờ đã đồng bộ với tài khoản của bạn.';

  @override
  String get syExportSaved =>
      'Dữ liệu trước đó của thiết bị này đã được lưu vào một tệp.';

  @override
  String get syExportNotSaved =>
      'Dữ liệu trước đó của thiết bị này chưa được lưu vào tệp. Bạn vẫn có thể hoàn tác việc tham gia.';

  @override
  String syProblem(String problem) {
    String _temp0 = intl.Intl.selectLogic(
      problem,
      {
        'offline':
            'Không kết nối được máy chủ. Hãy kiểm tra kết nối rồi thử lại.',
        'signedOut': 'Bạn đã đăng xuất. Hãy đăng nhập lại trong Hồ sơ.',
        'notYours': 'Tài khoản này không thể đồng bộ hồ sơ này.',
        'recoveryKeyNotConfirmed':
            'Các từ không khớp. Hãy kiểm tra các từ ở những vị trí đó.',
        'recoveryKeyInvalid': 'Khóa khôi phục không hợp lệ.',
        'wrongRecoveryKey':
            'Khóa khôi phục này không mở được dữ liệu của tài khoản.',
        'wrongPassphrase':
            'Cụm mật khẩu này không mở được dữ liệu của tài khoản.',
        'passphraseTooShort': 'Hãy dùng ít nhất 12 ký tự.',
        'passphraseTooCommon':
            'Cụm mật khẩu này quá phổ biến. Hãy chọn cụm khác.',
        'alreadyOn': 'Đồng bộ đã bật.',
        'notOn': 'Đồng bộ đang tắt.',
        'nothingToUndo': 'Không có gì để hoàn tác.',
        'reviewGone': 'Mục này đã được đóng hoặc không còn tồn tại.',
        'other': 'Đã xảy ra lỗi. Hãy thử lại.',
      },
    );
    return '$_temp0';
  }

  @override
  String get spSpaces => 'Không gian';

  @override
  String get spPersonal => 'Cá nhân';

  @override
  String get spNewSpace => 'Không gian mới…';

  @override
  String get spJoinSpace => 'Tham gia bằng mã…';

  @override
  String spChooseSpace(String name) {
    return 'Không gian: $name';
  }

  @override
  String get spUnnamed => 'Một không gian chung';

  @override
  String spRole(String role) {
    String _temp0 = intl.Intl.selectLogic(
      role,
      {
        'owner': 'Chủ sở hữu',
        'editor': 'Người chỉnh sửa',
        'viewer': 'Người xem',
        'other': 'Thành viên',
      },
    );
    return '$_temp0';
  }

  @override
  String spPeople(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n người',
      one: '1 người',
    );
    return '$_temp0';
  }

  @override
  String get spViewOnly => 'Chỉ xem';

  @override
  String get spLeftCopy =>
      'Bản sao chỉ đọc: bạn không còn ở trong không gian này';

  @override
  String get spLeftExport =>
      'Bạn không còn ở trong không gian này. Hãy xuất một bản sao, rồi xóa nó.';

  @override
  String spBarLabel(String name, String details) {
    return '$name, $details. Chi tiết không gian';
  }

  @override
  String get spSpaceName => 'Tên không gian';

  @override
  String get spCreate => 'Tạo';

  @override
  String get spCreated =>
      'Không gian đã sẵn sàng. Hãy mời người khác từ phần chi tiết.';

  @override
  String get spJoinTitle => 'Tham gia không gian';

  @override
  String get spJoinHint =>
      'Mã hoặc liên kết lifeflow://join/ bạn được cung cấp';

  @override
  String get spJoinNameHint =>
      'Tên để những người khác trong không gian nhận ra bạn';

  @override
  String get spJoinNameNeeded =>
      'Hãy nhập tên của bạn: những người khác trong không gian sẽ nhận ra bạn qua tên này.';

  @override
  String get spLook => 'Xem';

  @override
  String spInvitedAs(String role) {
    return 'Bạn được mời với vai trò $role.';
  }

  @override
  String get spJoinApproveNote =>
      'Chủ sở hữu sẽ cho phép bạn vào sau khi bạn gửi yêu cầu. Trước đó bạn không thấy gì của không gian.';

  @override
  String get spJoinAtOnceNote => 'Bạn vào ngay khi tham gia.';

  @override
  String get spRulesTitle => 'Quy tắc của không gian';

  @override
  String spLeaveRuleText(String rule) {
    String _temp0 = intl.Intl.selectLogic(
      rule,
      {
        'disappear':
            'Nếu bạn rời đi hoặc bị xóa, không gian sẽ biến mất khỏi các thiết bị của bạn.',
        'disappearWithExport':
            'Nếu bạn rời đi hoặc bị xóa, bạn có thể xuất một bản sao trước; sau đó không gian biến mất khỏi các thiết bị của bạn.',
        'keepReadOnly':
            'Nếu bạn rời đi hoặc bị xóa, bạn giữ một bản sao chỉ đọc của nội dung trong đó.',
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
        'ownerOnly': 'Chỉ chủ sở hữu có thể xuất không gian.',
        'everyMember': 'Mọi thành viên đều có thể xuất không gian.',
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
        'approve': 'Chủ sở hữu duyệt người tham gia.',
        'joinAtOnce': 'Mọi người tham gia ngay bằng mã.',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String get spCannotEnforce =>
      'LifeFlow giữ các quy tắc này, nhưng bất kỳ ai trong không gian đều đọc được mọi thứ khi còn ở trong đó, và có thể chụp màn hình hoặc chép lại bằng tay.';

  @override
  String get spJoin => 'Tham gia';

  @override
  String get spAskedToJoin =>
      'Bạn đã gửi yêu cầu tham gia. Chủ sở hữu sẽ cho phép bạn vào.';

  @override
  String get spJoined => 'Bạn đã vào không gian.';

  @override
  String spProblem(String problem) {
    String _temp0 = intl.Intl.selectLogic(
      problem,
      {
        'notSignedIn': 'Hãy đăng nhập tài khoản trước (Hồ sơ).',
        'syncOff':
            'Hãy bật đồng bộ trước (Cài đặt → Đồng bộ): đồng bộ giữ khóa của các không gian.',
        'offline':
            'Không kết nối được máy chủ. Hãy kiểm tra kết nối rồi thử lại.',
        'notAllowed':
            'Vai trò của bạn trong không gian này không cho phép việc đó.',
        'noSuchInvitation':
            'Mã không hợp lệ: đã được dùng, bị hủy hoặc đã hết hạn.',
        'alreadyMember': 'Bạn đã ở trong không gian này.',
        'spaceFull': 'Không gian này đã đủ 10 thành viên.',
        'tooManySpaces': 'Bạn đã ở trong 10 không gian.',
        'ownerMustHandOver':
            'Hãy chuyển quyền chủ sở hữu cho người khác trước khi rời đi.',
        'changedSinceShown': 'Có thay đổi kể từ lúc bạn xem. Hãy xem lại.',
        'cannotMove': 'Không thể chuyển mục này.',
        'exportNotAllowed':
            'Quy tắc xuất của không gian không cho phép bạn xuất.',
        'other': 'Đã xảy ra lỗi. Hãy thử lại.',
      },
    );
    return '$_temp0';
  }

  @override
  String get spDetails => 'Chi tiết không gian';

  @override
  String get spRename => 'Đổi tên không gian';

  @override
  String get spYourName => 'Tên của bạn trong không gian này';

  @override
  String get spYourNameHint => 'Hiển thị cho các thành viên khác';

  @override
  String get spMembers => 'Thành viên';

  @override
  String get spWaiting => 'Yêu cầu tham gia';

  @override
  String get spApprove => 'Cho vào';

  @override
  String get spTurnDown => 'Từ chối';

  @override
  String get spRemove => 'Xóa khỏi không gian';

  @override
  String spRemoveConfirm(String name) {
    return 'Xóa $name? Họ không thể mở không gian nữa; những gì còn lại trên thiết bị của họ theo quy tắc khi rời đi của không gian.';
  }

  @override
  String spMakeRole(String role) {
    return 'Đặt làm $role';
  }

  @override
  String get spHandOver => 'Đặt làm chủ sở hữu';

  @override
  String spHandOverConfirm(String name) {
    return 'Đặt $name làm chủ sở hữu? Bạn sẽ trở thành người chỉnh sửa.';
  }

  @override
  String spYou(String name) {
    return '$name (bạn)';
  }

  @override
  String get spSomeone => 'Một thành viên';

  @override
  String spMemberActions(String name) {
    return 'Thao tác cho $name';
  }

  @override
  String get spInvite => 'Mời người khác';

  @override
  String get spInviteRole => 'Vai trò';

  @override
  String get spInviteKind => 'Cách tham gia';

  @override
  String get spInviteApprove => 'Tôi duyệt người tham gia';

  @override
  String get spInviteAtOnce => 'Tham gia ngay';

  @override
  String get spInviteAtOnceWarning =>
      'Bất kỳ ai nhận được mã này trước khi nó được dùng đều có thể tham gia. Chỉ gửi cho đúng người.';

  @override
  String get spInviteMake => 'Tạo lời mời';

  @override
  String get spInviteReady =>
      'Gửi nội dung này cho người đó, qua bất kỳ ứng dụng nhắn tin nào';

  @override
  String get spInviteCode => 'Mã';

  @override
  String get spInviteLink => 'Liên kết';

  @override
  String get spCopy => 'Sao chép';

  @override
  String get spCopied => 'Đã sao chép.';

  @override
  String get spInviteQr => 'Mã QR của lời mời';

  @override
  String get spInviteOnce => 'Dành cho một người, có hiệu lực 7 ngày.';

  @override
  String get spOpenInvitations => 'Lời mời đang mở';

  @override
  String spInvitationLine(String role, String kind, String date) {
    return '$role · $kind · đến $date';
  }

  @override
  String get spCancelInvitation => 'Hủy lời mời';

  @override
  String get spRules => 'Quy tắc';

  @override
  String get spRuleLeave => 'Khi có người rời đi';

  @override
  String spRuleLeaveOption(String rule) {
    String _temp0 = intl.Intl.selectLogic(
      rule,
      {
        'disappear': 'Không gian biến mất',
        'disappearWithExport': 'Có thể xuất trước',
        'keepReadOnly': 'Giữ bản sao chỉ đọc',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String get spRuleExport => 'Ai có thể xuất';

  @override
  String spRuleExportOption(String rule) {
    String _temp0 = intl.Intl.selectLogic(
      rule,
      {
        'ownerOnly': 'Chỉ chủ sở hữu',
        'everyMember': 'Mọi thành viên',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String get spRuleInvite => 'Lời mời mặc định';

  @override
  String spRulesChanged(String name) {
    return 'Chủ sở hữu đã thay đổi quy tắc của $name.';
  }

  @override
  String get spGotIt => 'Đã hiểu';

  @override
  String get spExport => 'Xuất một bản sao';

  @override
  String get spExported => 'Đã lưu.';

  @override
  String get spLeave => 'Rời không gian';

  @override
  String spLeaveConfirm(String name) {
    return 'Rời $name?';
  }

  @override
  String get spDelete => 'Xóa không gian cho mọi người';

  @override
  String spDeleteConfirm(String name) {
    return 'Xóa $name cho mọi người? Sẽ không ai mở được nữa.';
  }

  @override
  String get spForget => 'Xóa bản sao này';

  @override
  String get spMoveTo => 'Chuyển đến không gian…';

  @override
  String get spMoveOut => 'Chuyển về Cá nhân…';

  @override
  String get spPickSpace => 'Chuyển đến không gian nào?';

  @override
  String spMoveTitle(String name) {
    return 'Chuyển đến $name?';
  }

  @override
  String spMoveBody(String name) {
    return 'Mọi người trong $name sẽ thấy:';
  }

  @override
  String get spMoveOutBody =>
      'Mục này rời khỏi không gian: với những người khác, nó giống như bị xóa. Sẽ được chuyển:';

  @override
  String get spMoveNotes => 'Ghi chú của mục';

  @override
  String get spMoveDates => 'Ngày và lặp lại của mục';

  @override
  String spMoveMore(int n) {
    return 'và $n mục khác';
  }

  @override
  String get spMoveStays => 'Nhắc nhở và theo dõi vẫn ở lại với bạn.';

  @override
  String get spMove => 'Chuyển';

  @override
  String get spMoved => 'Đã chuyển.';

  @override
  String spCannotMove(String reason) {
    return 'Không thể chuyển: $reason';
  }

  @override
  String get spAssignedTo => 'Giao cho';

  @override
  String get spNobody => 'Không ai';

  @override
  String get spAssignedToMe => 'Giao cho tôi';

  @override
  String spChangedBy(String name, String time) {
    return 'Được $name thay đổi, $time';
  }

  @override
  String get spSpaceDetails => 'Chi tiết';

  @override
  String get spNoSpaces => 'Bản dựng này không hỗ trợ không gian.';

  @override
  String get spSyncNow => 'Đồng bộ ngay';

  @override
  String get navDocuments => 'Tài liệu';

  @override
  String get docNew => 'Tài liệu mới';

  @override
  String get docNewSub => 'Tài liệu con mới';

  @override
  String get docTitleLabel => 'Tiêu đề';

  @override
  String get docUntitled => 'Chưa đặt tên';

  @override
  String get docSearchHint => 'Tìm tài liệu và công việc';

  @override
  String get docEmpty =>
      'Chưa có tài liệu nào. Thêm bằng nút +, rồi gõ [[ trong tài liệu để liên kết với tài liệu khác.';

  @override
  String get docTrash => 'Thùng rác';

  @override
  String get docTrashEmpty => 'Thùng rác trống.';

  @override
  String get docLoading => 'Đang tải tài liệu';

  @override
  String get docCouldNotLoad => 'Không thể tải các tài liệu.';

  @override
  String docNoResults(String query) {
    return 'Không tìm thấy kết quả cho “$query”.';
  }

  @override
  String get docResultsDocuments => 'Tài liệu';

  @override
  String get docResultsTasks => 'Công việc';

  @override
  String get docMoveUnder => 'Chuyển vào dưới…';

  @override
  String get docPickParent => 'Chuyển vào dưới';

  @override
  String get docTopLevel => 'Ở cấp trên cùng';

  @override
  String get docHistory => 'Lịch sử';

  @override
  String get docLinkItem => 'Liên kết với công việc hoặc mục tiêu…';

  @override
  String get docSaved => 'Đã lưu';

  @override
  String get docSaving => 'Đang lưu…';

  @override
  String get docUnsaved => 'Chưa lưu';

  @override
  String get docViewOnly => 'Chỉ xem';

  @override
  String get docTitleEdit => 'Sửa tiêu đề';

  @override
  String get docTitleDone => 'Xong tiêu đề';

  @override
  String get docStopReading => 'Dừng đọc to';

  @override
  String get docLinksMenu => 'Liên kết ngược và các mục đã liên kết';

  @override
  String get docInTrash =>
      'Tài liệu này đang ở trong thùng rác. Hãy khôi phục để chỉnh sửa.';

  @override
  String get docUnreadable =>
      'Không thể hiển thị tài liệu này: nó được tạo bởi phiên bản LifeFlow mới hơn hoặc đã bị hỏng. Lịch sử của tài liệu có thể có một phiên bản mở được.';

  @override
  String get docGone => 'Tài liệu này không còn ở đây.';

  @override
  String get docBacklinks => 'Liên kết ngược';

  @override
  String get docNoBacklinks => 'Chưa có tài liệu nào liên kết đến đây.';

  @override
  String get docLinked => 'Đã liên kết';

  @override
  String get docNoLinked =>
      'Chưa liên kết với công việc, sự kiện hay mục tiêu nào.';

  @override
  String docLinksSummary(int backlinks, int linked) {
    String _temp0 = intl.Intl.pluralLogic(
      backlinks,
      locale: localeName,
      other: '$backlinks liên kết ngược',
      one: '1 liên kết ngược',
      zero: 'Không có liên kết ngược',
    );
    String _temp1 = intl.Intl.pluralLogic(
      linked,
      locale: localeName,
      other: '$linked đã liên kết',
      one: '1 đã liên kết',
      zero: 'chưa liên kết gì',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get docUnlink => 'Hủy liên kết';

  @override
  String docRevision(int version) {
    return 'Phiên bản $version';
  }

  @override
  String get docReasonSave => 'Đã lưu';

  @override
  String get docReasonConflict => 'Được giữ lại từ thay đổi trên hai thiết bị';

  @override
  String get docReasonRestore => 'Đã khôi phục một phiên bản trước';

  @override
  String docRevisionMeta(String reason, String when, String who) {
    return '$reason · $when · $who';
  }

  @override
  String get docByYou => 'bạn';

  @override
  String docOnDevice(String who, String device) {
    return '$who, trên $device';
  }

  @override
  String get docRestoreVersion => 'Khôi phục phiên bản này';

  @override
  String get docRestored => 'Đã khôi phục thành phiên bản mới.';

  @override
  String get docVersionUnreadable => 'Không thể hiển thị phiên bản này.';

  @override
  String get docLinkPickerTitle => 'Liên kết với tài liệu';

  @override
  String get docLinkPickerHint => 'Tìm tài liệu';

  @override
  String docCreateNamed(String title) {
    return 'Tạo “$title”';
  }

  @override
  String docLinkInTrash(String title) {
    return '“$title” đang ở trong thùng rác. Hãy khôi phục để mở.';
  }

  @override
  String get docLinkMissing =>
      'Liên kết này trỏ đến một tài liệu không còn ở đây.';

  @override
  String docLinkCopied(String url) {
    return 'Đã sao chép địa chỉ $url';
  }

  @override
  String get docAttach => 'Đính kèm tệp';

  @override
  String docFileTooLarge(String size) {
    return 'Tệp này lớn hơn $size.';
  }

  @override
  String get docFileNotKept => 'Không thể lưu giữ tệp.';

  @override
  String docFileElsewhere(String name, String size) {
    return 'Trên thiết bị khác · $name · $size';
  }

  @override
  String docFileUnreadable(String name) {
    return 'Không đọc được · $name';
  }

  @override
  String docFileHere(String name, String size) {
    return '$name · $size';
  }

  @override
  String get docFileSaveCopy => 'Lưu một bản sao';

  @override
  String docFileSaved(String name) {
    return 'Đã lưu một bản sao của $name.';
  }

  @override
  String docTrashed(String title) {
    return '“$title” và các tài liệu con của nó đang ở trong thùng rác.';
  }

  @override
  String get docItemDocuments => 'Tài liệu';

  @override
  String get docPickItemTitle => 'Liên kết với công việc hoặc mục tiêu';

  @override
  String get docPickItemHint => 'Tìm công việc';

  @override
  String get docGoalsHeader => 'Mục tiêu';

  @override
  String docItemType(String type) {
    String _temp0 = intl.Intl.selectLogic(
      type,
      {
        'task': 'Công việc',
        'event': 'Sự kiện',
        'goal': 'Mục tiêu',
        'other': 'Mục',
      },
    );
    return '$_temp0';
  }

  @override
  String get docItemMissing => 'Không còn ở đây';

  @override
  String get docItemTrashed => 'Trong thùng rác';

  @override
  String get docItemDone => 'Đã xong';

  @override
  String get docItemCancelled => 'Đã hủy';

  @override
  String get docPlaceholder => 'Viết ở đây. Gõ [[ để liên kết với tài liệu.';

  @override
  String get docToolParagraph => 'Văn bản';

  @override
  String get docToolHeading1 => 'Tiêu đề 1';

  @override
  String get docToolHeading2 => 'Tiêu đề 2';

  @override
  String get docToolHeading3 => 'Tiêu đề 3';

  @override
  String get docToolBullet => 'Danh sách dấu đầu dòng';

  @override
  String get docToolNumbered => 'Danh sách đánh số';

  @override
  String get docToolTodo => 'Việc cần làm';

  @override
  String get docToolQuote => 'Trích dẫn';

  @override
  String get docToolCode => 'Khối mã';

  @override
  String get docToolBold => 'In đậm';

  @override
  String get docToolItalic => 'In nghiêng';

  @override
  String get docToolUnderline => 'Gạch chân';

  @override
  String get docToolStrike => 'Gạch ngang';

  @override
  String get docToolInlineCode => 'Mã';

  @override
  String get docToolLink => 'Liên kết với tài liệu';

  @override
  String get docToolIndent => 'Thụt vào';

  @override
  String get docToolOutdent => 'Thụt ra';

  @override
  String get docToolUndo => 'Hoàn tác';

  @override
  String get docToolRedo => 'Làm lại';

  @override
  String get docChangedElsewhere =>
      'Tài liệu này cũng đã thay đổi trên thiết bị khác khi bạn đang viết. Cả hai phiên bản đều có trong lịch sử.';

  @override
  String get docOpenAgain => 'Mở lại';

  @override
  String pdfOpen(String name) {
    return 'Mở $name';
  }

  @override
  String get pdfFind => 'Tìm trong PDF';

  @override
  String get pdfFindHint => 'Tìm';

  @override
  String pdfMatchOf(int index, int count) {
    return '$index/$count';
  }

  @override
  String get pdfNoMatches => 'Không có kết quả';

  @override
  String pdfMatchCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kết quả',
      one: '1 kết quả',
    );
    return '$_temp0';
  }

  @override
  String get pdfFinding => 'Đang tìm…';

  @override
  String get pdfPreviousMatch => 'Kết quả trước';

  @override
  String get pdfNextMatch => 'Kết quả sau';

  @override
  String get pdfCloseFind => 'Đóng tìm kiếm';

  @override
  String get pdfZoomIn => 'Phóng to';

  @override
  String get pdfZoomOut => 'Thu nhỏ';

  @override
  String get pdfPreviousPage => 'Trang trước';

  @override
  String get pdfNextPage => 'Trang sau';

  @override
  String pdfPageOf(int page, int count) {
    return 'Trang $page/$count';
  }

  @override
  String get pdfCopy => 'Sao chép văn bản đã chọn';

  @override
  String get pdfCopied => 'Đã sao chép văn bản đã chọn.';

  @override
  String get pdfCopyNotAllowed => 'PDF này không cho phép sao chép văn bản.';

  @override
  String get pdfPasswordTitle => 'Mật khẩu';

  @override
  String pdfPasswordPrompt(String name) {
    return '“$name” được bảo vệ bằng mật khẩu.';
  }

  @override
  String get pdfPasswordWrong => 'Mật khẩu không đúng. Hãy thử lại.';

  @override
  String get pdfPasswordOpen => 'Mở';

  @override
  String get pdfNeedsPassword => 'PDF này chỉ mở được bằng mật khẩu.';

  @override
  String get pdfCannotOpen => 'Không thể mở PDF này. Tệp có thể đã bị hỏng.';

  @override
  String get pdfTryAgain => 'Thử lại';

  @override
  String get docResultsFiles => 'Trong tệp PDF';

  @override
  String docFileHitTitle(String name, int page) {
    return '$name, trang $page';
  }

  @override
  String docFileHitIn(String title) {
    return 'Trong “$title”';
  }

  @override
  String get docReadAloud => 'Đọc to';

  @override
  String get ttsPlay => 'Đọc';

  @override
  String get ttsPause => 'Tạm dừng';

  @override
  String get ttsClose => 'Dừng đọc';

  @override
  String get ttsPrevious => 'Câu trước';

  @override
  String get ttsNext => 'Câu sau';

  @override
  String ttsSentenceOf(int n, int count) {
    return 'Câu $n/$count';
  }

  @override
  String get ttsSpeed => 'Tốc độ';

  @override
  String ttsSpeedValue(String speed) {
    return '$speed×';
  }

  @override
  String get ttsVoice => 'Giọng đọc';

  @override
  String ttsVoiceItem(String name, String locale) {
    return '$name ($locale)';
  }

  @override
  String ttsLanguage(String language) {
    String _temp0 = intl.Intl.selectLogic(
      language,
      {
        'vi': 'tiếng Việt',
        'en': 'tiếng Anh',
        'other': 'ngôn ngữ này',
      },
    );
    return '$_temp0';
  }

  @override
  String ttsNoVoiceFor(String language) {
    return 'Thiết bị này không có giọng đọc $language. Bạn có thể chọn giọng khác.';
  }

  @override
  String get ttsAddVoiceWindows =>
      'Để thêm: Cài đặt Windows → Thời gian & ngôn ngữ → Giọng nói → Thêm giọng nói.';

  @override
  String get ttsAddVoiceAndroid =>
      'Để thêm: Cài đặt Android → Đầu ra chuyển văn bản thành giọng nói, rồi cài dữ liệu giọng của công cụ đọc (ví dụ Dịch vụ giọng nói của Google).';

  @override
  String get ttsNoVoices => 'Thiết bị này không có giọng đọc nào.';

  @override
  String get ttsNothingToRead => 'Tài liệu này không có văn bản để đọc.';

  @override
  String get ttsCouldNotRead => 'Giọng đọc đã dừng: không đọc được câu này.';

  @override
  String get ttsLoading => 'Đang tìm giọng đọc…';

  @override
  String get aiAssistant => 'Trợ lý';

  @override
  String get aiPlanMyDay => 'Lên kế hoạch cho ngày';

  @override
  String get aiFixConflicts => 'Giải quyết xung đột';

  @override
  String get aiPlanThisDay => 'Lên kế hoạch cho ngày này với Trợ lý';

  @override
  String get aiAskAssistant => 'Hỏi Trợ lý';

  @override
  String aiDayLabel(String date) {
    return 'Ngày: $date';
  }

  @override
  String get aiChangeDay => 'Đổi ngày';

  @override
  String get aiYourNote => 'Muốn thêm gì không? (không bắt buộc)';

  @override
  String get aiWorking => 'Trợ lý đang làm việc…';

  @override
  String get aiStop => 'Dừng';

  @override
  String get aiApprove => 'Chấp nhận';

  @override
  String get aiApproveAll => 'Chấp nhận tất cả';

  @override
  String get aiDismiss => 'Bỏ qua';

  @override
  String get aiRegenerate => 'Tạo lại';

  @override
  String get aiStatusProposed => 'Đã đề xuất';

  @override
  String get aiStatusApplied => 'Đã áp dụng';

  @override
  String get aiStatusStale => 'Đã cũ: có thay đổi kể từ đó';

  @override
  String get aiStatusFailed => 'Không áp dụng được';

  @override
  String get aiStatusDismissed => 'Đã bỏ qua';

  @override
  String get aiNothingChangesUntil =>
      'Sẽ không có gì thay đổi cho đến khi bạn chấp nhận.';

  @override
  String get aiNothingToPlan =>
      'Không có công việc chưa xong nào chưa có giờ để lên kế hoạch cho ngày đó.';

  @override
  String get aiNoConflicts => 'Ngày đó không có xung đột.';

  @override
  String get aiNothingPlaced => 'Trợ lý không sắp xếp gì.';

  @override
  String get aiDeclinedNoEngine =>
      'Hãy thiết lập mô hình trước: Cài đặt → Trợ lý.';

  @override
  String get aiDeclinedPrivacy =>
      'Không có mô hình nào bạn cho phép được nhận dữ liệu này, nên chưa gửi gì.';

  @override
  String get aiDeclinedSpace =>
      'Trợ lý chỉ làm việc trong không gian Cá nhân của bạn.';

  @override
  String get aiFailNotReady =>
      'Mô hình chưa sẵn sàng. Hãy kiểm tra Cài đặt → Trợ lý.';

  @override
  String get aiFailUnauthorized => 'Nhà cung cấp đã từ chối khóa.';

  @override
  String get aiFailRateLimited =>
      'Nhà cung cấp yêu cầu chờ một lát. Hãy thử lại sau.';

  @override
  String get aiFailNetwork => 'Không kết nối được với nhà cung cấp.';

  @override
  String get aiFailCap =>
      'Yêu cầu này sẽ vượt giới hạn token hằng tháng của bạn nên chưa được gửi.';

  @override
  String get aiFailRefused => 'Mô hình từ chối trả lời.';

  @override
  String get aiFailMalformed =>
      'Không đọc được câu trả lời của mô hình. Hãy thử lại.';

  @override
  String get aiFailStopped => 'Đã dừng.';

  @override
  String aiFailOther(String reason) {
    return 'Đã xảy ra lỗi: $reason';
  }

  @override
  String aiUnplaced(String names) {
    return 'Ngày đó không còn chỗ cho: $names';
  }

  @override
  String aiViaDevice(String model) {
    return 'Trên thiết bị này · $model';
  }

  @override
  String aiViaCloud(String model) {
    return 'Đám mây · $model';
  }

  @override
  String get aiConsentTitle => 'Gửi đến mô hình đám mây?';

  @override
  String get aiConsentBody =>
      'Các mục này là riêng tư. Chúng chỉ được gửi đến mô hình đám mây nếu bạn đồng ý, và chỉ cho yêu cầu này.';

  @override
  String get aiConsentWaiting => 'Đang chờ bạn đồng ý';

  @override
  String get aiConsentLeftOut => 'Không bao giờ gửi (không được phép)';

  @override
  String get aiConsentSend => 'Gửi';

  @override
  String get aiConsentWithout => 'Gửi không kèm các mục này';

  @override
  String get aiClassPublic => 'Công khai';

  @override
  String get aiClassPersonal => 'Cá nhân';

  @override
  String get aiClassConfidential => 'Riêng tư';

  @override
  String get aiClassRestricted => 'Sức khỏe hoặc bí mật';

  @override
  String get aiHistory => 'Lịch sử';

  @override
  String get aiNoHistory => 'Chưa có cuộc trò chuyện nào.';

  @override
  String get navArchive => 'Lưu trữ';

  @override
  String get navTrash => 'Thùng rác';

  @override
  String get shelfArchive => 'Lưu trữ';

  @override
  String get shelfInside => 'Xem bên trong';

  @override
  String get shelfUnarchive => 'Bỏ lưu trữ';

  @override
  String shelfArchived(String title) {
    return 'Đã lưu trữ “$title”';
  }

  @override
  String shelfUnarchived(String title) {
    return '“$title” đã được đưa lại';
  }

  @override
  String get shelfArchiveEmpty =>
      'Chưa có gì được lưu trữ. Hãy lưu trữ những gì đã xong: chúng được cất đi chứ không bị xóa.';

  @override
  String get shelfTrashEmpty => 'Thùng rác trống.';

  @override
  String get shelfAll => 'Tất cả';

  @override
  String get shelfTasks => 'Công việc';

  @override
  String get shelfLists => 'Danh sách';

  @override
  String get shelfEvents => 'Sự kiện';

  @override
  String get shelfDocuments => 'Tài liệu';

  @override
  String shelfContents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'và $count mục nữa',
      one: 'và 1 mục nữa',
    );
    return '$_temp0';
  }

  @override
  String shelfIn(String place) {
    return 'trong $place';
  }

  @override
  String shelfWhenArchived(String date) {
    return 'Đã lưu trữ $date';
  }

  @override
  String shelfWhenTrashed(String date) {
    return 'Đã chuyển vào thùng rác $date';
  }

  @override
  String get shelfMoveToTrash => 'Chuyển vào thùng rác';

  @override
  String get shelfRestore => 'Khôi phục';

  @override
  String shelfRestored(String title) {
    return 'Đã khôi phục “$title”';
  }

  @override
  String get shelfDeleteForever => 'Xóa vĩnh viễn';

  @override
  String get shelfDeleteTitle => 'Xóa vĩnh viễn?';

  @override
  String shelfDeleteBody(String title) {
    return '“$title” và những gì đi kèm sẽ bị xóa vĩnh viễn, trên thiết bị này và các thiết bị khác của bạn. Không thể hoàn tác.';
  }

  @override
  String get shelfDeletedForever => 'Đã xóa vĩnh viễn';

  @override
  String get shelfEmptyTrash => 'Dọn thùng rác';

  @override
  String shelfEmptyTrashBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mục',
      one: '1 mục',
    );
    return '$_temp0 trong thùng rác sẽ bị xóa vĩnh viễn, trên thiết bị này và các thiết bị khác của bạn. Không thể hoàn tác.';
  }

  @override
  String shelfTrashEmptied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã xóa vĩnh viễn $count mục',
      one: 'Đã xóa vĩnh viễn 1 mục',
    );
    return '$_temp0';
  }

  @override
  String get shelfKeepFor => 'Giữ các mục trong thùng rác trong';

  @override
  String get shelfKeepHelp => 'Sau thời gian đó, chúng sẽ bị xóa vĩnh viễn.';

  @override
  String shelfDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days ngày',
      one: '1 ngày',
    );
    return '$_temp0';
  }

  @override
  String get shelfNever => 'Cho đến khi tôi dọn thùng rác';

  @override
  String get shelfShowScheduled =>
      'Hiện các mục đã lưu trữ trên Lịch và Dòng thời gian';

  @override
  String get shelfShowScheduledHelp =>
      'Công việc và sự kiện đã lưu trữ có lịch trình vẫn giữ vị trí ở đó. Khi tắt: chúng bị ẩn.';

  @override
  String get navAssistant => 'Trợ lý';

  @override
  String get aiChatHint =>
      'Hỏi về kế hoạch và tài liệu của bạn, hoặc yêu cầu thay đổi';

  @override
  String get aiChatSend => 'Gửi';

  @override
  String get aiNewChat => 'Cuộc trò chuyện mới';

  @override
  String get aiChatIntro =>
      'Hỏi về công việc, sự kiện và tài liệu trong mọi không gian của bạn. Trợ lý cũng có thể đề xuất thay đổi cho các công việc trong không gian Cá nhân. Sẽ không có gì thay đổi cho đến khi bạn chấp nhận.';

  @override
  String get aiNotAvailable => 'Phiên bản ứng dụng này không có Trợ lý.';

  @override
  String get aiSettingsMenu => 'Cài đặt Trợ lý';

  @override
  String get aiYou => 'Bạn';

  @override
  String get aiDeleteSession => 'Xóa cuộc trò chuyện';

  @override
  String get aiSessionDeleted => 'Đã chuyển cuộc trò chuyện vào thùng rác';

  @override
  String get aiAskTitle => 'Hỏi về tài liệu này';

  @override
  String get aiAskHint => 'Câu hỏi của bạn';

  @override
  String get aiAsk => 'Hỏi';

  @override
  String get aiSettingsHint =>
      'Mô hình trên thiết bị này, mô hình đám mây, giờ làm việc của kế hoạch';

  @override
  String get aiLocalModels => 'Mô hình trên thiết bị này';

  @override
  String get aiRecommended => 'Khuyên dùng';

  @override
  String get aiSlowHere => 'Chậm trên thiết bị này: không khuyên dùng';

  @override
  String aiModelFacts(String size, String license, String memory) {
    return '$size · $license · khoảng $memory GB bộ nhớ';
  }

  @override
  String get aiDownload => 'Tải xuống';

  @override
  String aiDownloading(int percent) {
    return 'Đang tải xuống… $percent%';
  }

  @override
  String get aiUse => 'Dùng';

  @override
  String get aiInUse => 'Đang dùng';

  @override
  String get aiDelete => 'Xóa';

  @override
  String get aiOwnFile => 'Tệp của riêng bạn';

  @override
  String get aiUseModelFile => 'Dùng tệp mô hình (GGUF)';

  @override
  String get aiModelFilePath => 'Đường dẫn tệp GGUF';

  @override
  String get aiSlowWarningTitle => 'Mô hình cục bộ chạy chậm trên điện thoại';

  @override
  String get aiSlowWarningBody =>
      'Trên điện thoại, ngay cả mô hình nhỏ nhất cũng mất khoảng 2 phút để tải và đến vài phút cho mỗi câu trả lời. Mô hình đám mây với khóa của riêng bạn sẽ phù hợp hơn. Vẫn tải xuống?';

  @override
  String get aiDownloadAnyway => 'Vẫn tải xuống';

  @override
  String aiDownloadBody(String size) {
    return 'Sẽ tải xuống $size. Nên dùng Wi-Fi nếu có thể.';
  }

  @override
  String get aiPreferred => 'Thử trước';

  @override
  String get aiEngineDevice => 'Mô hình trên thiết bị này';

  @override
  String get aiEngineCloud => 'Mô hình đám mây';

  @override
  String get aiCloud => 'Mô hình đám mây';

  @override
  String get aiCloudOn => 'Dùng mô hình đám mây';

  @override
  String get aiCloudOnHint =>
      'Mặc định tắt. Các mục riêng tư chỉ được gửi khi bạn đồng ý; dữ liệu sức khỏe thì không bao giờ.';

  @override
  String get aiProvider => 'Nhà cung cấp';

  @override
  String get aiAddress => 'Địa chỉ (https://…)';

  @override
  String get aiKey => 'Khóa API';

  @override
  String get aiKeySaved => 'Đã lưu khóa cho nhà cung cấp này';

  @override
  String get aiNoKey => 'Chưa lưu khóa cho nhà cung cấp này';

  @override
  String get aiSaveKey => 'Lưu khóa';

  @override
  String get aiForgetKey => 'Xóa khóa';

  @override
  String get aiModel => 'Mô hình';

  @override
  String get aiLoadModels => 'Tải danh sách mô hình';

  @override
  String get aiCap => 'Giới hạn token hằng tháng (để trống: không giới hạn)';

  @override
  String aiUsed(int count) {
    return 'Đã dùng $count token trong tháng này';
  }

  @override
  String get aiHours => 'Giờ của kế hoạch ngày';

  @override
  String get aiFrom => 'Từ';

  @override
  String get aiTo => 'Đến';

  @override
  String get aiLanguage => 'Ngôn ngữ của kế hoạch';

  @override
  String get aiLangVi => 'Tiếng Việt';

  @override
  String get aiLangEn => 'English';

  @override
  String get aiSaved => 'Đã lưu';

  @override
  String aiModelsFailed(String reason) {
    return 'Không tải được danh sách mô hình: $reason';
  }

  @override
  String aiDownloadFailed(String reason) {
    return 'Tải xuống thất bại: $reason';
  }

  @override
  String get aiNotGguf => 'Đây không phải tệp mô hình GGUF.';

  @override
  String get extraOtherTimes => 'Thời điểm khác';

  @override
  String get extraNone => 'Không có thời điểm khác';

  @override
  String get extraAdd => 'Thêm thời điểm khác…';

  @override
  String extraAddTitle(String title) {
    return 'Thời điểm khác cho $title';
  }

  @override
  String extraChangeTitle(String title) {
    return 'Đổi thời điểm này của $title';
  }

  @override
  String get extraChange => 'Đổi thời điểm này…';

  @override
  String get extraEditRepeat => 'Sửa lặp lại này…';

  @override
  String get extraRemove => 'Xóa thời điểm này';

  @override
  String get extraRemoveAll => 'Xóa tất cả các thời điểm này';

  @override
  String extraRemoveTooltip(String what) {
    return 'Xóa $what';
  }

  @override
  String get extraAnother => 'Thời điểm khác';

  @override
  String get extraMove => 'Chuyển thời điểm này…';

  @override
  String get extraUndoChange => 'Hoàn tác thay đổi của thời điểm này';

  @override
  String aiTerms(String provider) {
    return 'Cách $provider sử dụng dữ liệu của bạn (điều khoản)';
  }

  @override
  String get aiTermsCopied => 'Đã sao chép liên kết: hãy mở trong trình duyệt';

  @override
  String get calScheduleEvent => 'Lên lịch sự kiện tại đây…';

  @override
  String get calPickEvent => 'Lên lịch cho sự kiện nào?';

  @override
  String get calFilterTitle => 'Lọc theo tiêu đề';

  @override
  String get calNoTasks => 'Chưa có công việc nào.';

  @override
  String get calNoEvents =>
      'Không có sự kiện nào để lên lịch. Sự kiện đã hủy phải được bỏ hủy trước.';

  @override
  String get calNoMatch => 'Không có kết quả phù hợp.';

  @override
  String spSpaceNow(String name) {
    return 'Không gian: $name';
  }

  @override
  String get spCollapse => 'Thu gọn các không gian';

  @override
  String get docToolColor => 'Màu chữ';

  @override
  String get docToolHighlight => 'Tô sáng';

  @override
  String get docColorNone => 'Không có màu';

  @override
  String get docHighlightNone => 'Không tô sáng';

  @override
  String get colRed => 'Đỏ';

  @override
  String get colOrange => 'Cam';

  @override
  String get colGreen => 'Xanh lá';

  @override
  String get colBlue => 'Xanh dương';

  @override
  String get colPurple => 'Tím';

  @override
  String get colGrey => 'Xám';

  @override
  String get colYellow => 'Vàng';

  @override
  String get colPink => 'Hồng';

  @override
  String get docKeepReading => 'Đọc tiếp';

  @override
  String get docAdd => 'Thêm';

  @override
  String get language => 'Ngôn ngữ';

  @override
  String get languageSystem => 'Ngôn ngữ hệ thống';

  @override
  String get languageSystemHint =>
      'Dùng ngôn ngữ của thiết bị này nếu LifeFlow hỗ trợ, nếu không sẽ dùng tiếng Anh.';

  @override
  String get languageChoose => 'Chọn ngôn ngữ';

  @override
  String get languageNote =>
      'Một số phần của ứng dụng chưa được dịch và vẫn hiển thị bằng tiếng Anh.';

  @override
  String get docViewAs => 'Xem dạng';

  @override
  String get docViewList => 'Danh sách';

  @override
  String get docViewGrid => 'Lưới';

  @override
  String docSubCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tài liệu con',
      one: '1 tài liệu con',
    );
    return '$_temp0';
  }

  @override
  String get docGridUp => 'Lên một cấp';

  @override
  String get docGridFolderEmpty => 'Ở đây không có tài liệu con nào.';

  @override
  String docCardLabel(String title, String date) {
    return '$title, $date';
  }

  @override
  String get docAddPdf => 'Thêm PDF';

  @override
  String get docAddPdfHint => 'Một tài liệu chứa tệp này';

  @override
  String docNotPdf(String name) {
    return '$name không phải tệp PDF.';
  }

  @override
  String get docPdfNotAttached =>
      'Đã tạo tài liệu nhưng không thể đưa PDF vào.';

  @override
  String get docOpenLinked => 'Mở';

  @override
  String get docPreviewEmpty => 'Tài liệu này trống.';

  @override
  String get docPreviewMore => 'Tài liệu còn tiếp.';

  @override
  String get docPreviewOpenHint => 'Mở để đọc toàn bộ, hoặc đọc tiếp tại đây.';

  @override
  String get spExpand => 'Hiện các không gian';

  @override
  String get calDoneReopens => 'Đã xong · lên lịch sẽ mở lại công việc';

  @override
  String get calCancelledEvent => 'Đã hủy · hãy bỏ hủy trước';
}
